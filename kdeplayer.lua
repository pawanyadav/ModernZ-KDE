-- ModernZ KDE Edition V1.3. Playback helpers for mpv on Linux.
local utils=require "mp.utils"
local cfg={smart_tracks=true,pause_minimized=true,folder_queue=true,max_next=150}
require("mp.options").read_options(cfg,"kdeplayer")
local saved, loaded, paused_here, generation=nil,false,false,0
local function get(k,default) return mp.get_property_native(k,default) end
local function set(k,v) return mp.set_property_native(k,v) end
local function note(s) mp.osd_message(s,2) end
local function local_video()
    local path=mp.get_property("path","")
    local v=get("current-tracks/video")
    if path=="" or path:find("://",1,true) or not v or v.image or v.albumart then return end
    if path:sub(1,1)~="/" then path=utils.join_path(mp.get_property("working-directory","."),path) end
    return path
end
local function sync_pause()
    if not cfg.pause_minimized or not loaded or not get("vid") or get("vid")=="no" then return end
    if get("window-minimized",false) then
        if not get("pause") and not get("eof-reached") then
            paused_here=true
            set("pause",true)
        end
    elseif paused_here then
        paused_here=false
        if get("pause") and not get("eof-reached") then set("pause",false) end
    end
end
mp.observe_property("window-minimized","bool",sync_pause)
local function lang(t)
    local code=(t.lang or ""):lower():match("^[a-z]+")
    local names={hin="hi",eng="en",jpn="ja",hi="hi",en="en",ja="ja"}
    if names[code] then return names[code] end
    if code and code~="und" then return code end
    local name=(t.title or ""):lower()
    for _,v in ipairs({{"hindi","hi"},{"english","en"},{"japanese","ja"}}) do
        if name:find("%f[%a]"..v[1].."%f[%A]") then return v[2] end
    end
end
local function best(kind,order)
    local choice,score
    for _,t in ipairs(get("track-list",{})) do
        if t.type==kind then
            local rank=order[lang(t)]
            if rank then
                local s=rank*10+(t.default and 0 or 1)
                if t.commentary or t.visual_impaired or (t.title or ""):lower():find("commentary",1,true) then s=s+100 end
                if kind=="sub" and t.forced then s=s+3 end
                if not score or s<score then choice,score=t,s end
            end
        end
    end
    return choice
end
local function tracks()
    if not cfg.smart_tracks or not local_video() then return end
    local a=best("audio",{hi=1,en=2,ja=3})
    if a and get("aid")~="no" and get("aid")~=a.id then set("aid",a.id) end
    local l=a and lang(a)
    if l=="hi" then
        set("sid","no")
    elseif l=="en" or l=="ja" then
        local sub=best("sub",{en=1})
        if sub then set("sid",sub.id) end
    end
end
local ext={}
for e in ("mkv mp4 m4v avi mov webm wmv mpg mpeg ts m2ts mts flv ogv 3gp vob"):gmatch("%S+") do ext[e]=true end
local function natural(n)
    return n:lower():gsub("%d+",function(d)
        local v=d:gsub("^0+","")
        return string.format("%05d",#v)..v
    end)
end
local function folder_queue()
    local path=local_video()
    if not cfg.folder_queue or not path or get("playlist-count",0)~=1 then return end
    local item=get("playlist/0",{})
    if item["playlist-path"] or item["playlist-path-abs"] then return end
    local dir,base=utils.split_path(path)
    if not ext[base:lower():match("%.([%w]+)$")] then return end
    local rows={}
    for _,name in ipairs(utils.readdir(dir,"files") or {}) do
        if name:sub(1,1)~="." and ext[name:lower():match("%.([%w]+)$")] then
            rows[#rows+1]={name=name,key=natural(name)}
        end
    end
    table.sort(rows,function(a,b)
        if a.key==b.key then return a.name<b.name end
        return a.key<b.key
    end)
    for i,r in ipairs(rows) do
        if r.name==base then
            for j=i+1,math.min(#rows,i+cfg.max_next) do
                mp.commandv("loadfile",utils.join_path(dir,rows[j].name),"append")
            end
            return
        end
    end
end
local function pip_geometry()
    local a=mp.get_property_number("video-params/aspect",1.77)
    if mp.get_property_number("video-params/rotate",0)%180==90 and a>0 then a=1/a end
    return a<1 and "216x384-24-40" or "384x216-24-40"
end
local function place()
    set("fullscreen",false)
    set("window-maximized",false)
    set("ontop",true)
    mp.set_property("geometry",pip_geometry())
end
local function pip()
    if saved then
        local prev=saved
        saved=nil
        mp.set_property("geometry",prev.geometry)
        set("ontop",prev.pin)
        set("window-maximized",prev.max)
        set("fullscreen",prev.fs)
        note("Normal window")
    elseif loaded and get("current-tracks/video") then
        saved={geometry=mp.get_property("geometry","550x320+50%+50%"),pin=get("ontop",false),
            max=get("window-maximized",false),fs=get("fullscreen",false)}
        place()
        note("Mini player  •  Ctrl+p to restore")
    end
end
mp.add_key_binding("Ctrl+p","mini-player",pip)
-- Make Shift+Q quit normally too.
mp.add_key_binding("Q","quit-without-position",function() mp.commandv("quit") end)
mp.add_key_binding("Ctrl+r","start-over",function()
    if loaded and get("seekable") then
        mp.commandv("seek","0","absolute+exact")
        if not get("window-minimized") then set("pause",false) end
        note("Playing from the beginning")
    end
end)
mp.add_key_binding("Ctrl+g","folder-queue",function()
    cfg.folder_queue=not cfg.folder_queue
    if cfg.folder_queue then folder_queue() end
    note(cfg.folder_queue and "Folder queue on" or "Folder queue off  •  current list retained")
end)
mp.add_key_binding("Ctrl+e","finish-time",function()
    local t=get("time-remaining")
    if not t then return note("End time unavailable") end
    local left=math.max(0,math.floor(t/math.max(get("speed",1),0.01)))
    note(string.format("Ends at %s  •  %dh %02dm left",os.date("%I:%M %p",os.time()+left),math.floor(left/3600),math.floor(left/60)%60))
end)
mp.register_event("file-loaded",function()
    generation=generation+1
    local id=generation
    loaded=true
    sync_pause()
    tracks()
    mp.add_timeout(0.35,function()
        if generation~=id or not loaded then return end
        if saved then
            saved.geometry=pip_geometry():find("^216") and "320x558+50%+50%" or "550x320+50%+50%"
            place()
        end
        folder_queue()
    end)
end)
mp.register_event("end-file",function()
    generation=generation+1
    loaded=false
    paused_here=false
end)
