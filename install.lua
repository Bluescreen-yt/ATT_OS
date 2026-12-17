local user = "ErikBarker"
local repo = "ATT_OS"
local branch = "main"

local ignore = {
        ["devnotes"] = true,
        [".gitIgnore"] = true,
        [".gitKeep"] = true
}

local apiUrl = "https://api.github.com" .. user .. "/" .. repo .. "/git/trees/" .. branch .. "?recursive=1"

local headers = {["User-Agent"]="CC-Tweaked-Installer-ATTOS"}
local res, err= http.get(apiUrl, headers);

if not res then
    printError("Failed to connect to github api. Check if repo is public.")
    printError(tostring(err))
    return
end

local data = textutils.unserialiseJSON(res.readall())
res.close()

if not data or not data.tree then
    printError("Could not parse data")
    return
end

for _, item in ipairs(data.tree) do
    if item.type == "blob" then
        local filename = fs.getName(item.path)
        -- Skip ignored filenames or anything inside a devnotes folder
        if not ignore[filename] and not item.path:match("^devnotes") then
            local rawUrl = "https://raw.githubusercontent.com" .. user .. "/" .. repo .. "/" .. branch .. "/" .. item.path
            local dir = fs.getDir(item.path)
            if dir ~= "" and not fs.exists(dir) then
                fs.makeDir(dir)
            end
            print("Downloading: " .. item.path)
            shell.run("wget", rawUrl, item.path)
        end
    end
end

print("Installation complete!")