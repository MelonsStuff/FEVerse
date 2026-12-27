-- hi
local FEManager = {}
local makefolder = makefolder
local isfolder = isfolder
local isfile = isfile
local writefile = writefile

FEManager.EnsureFolder = function(path)
if not isfolder(path) then
makefolder(path)
return print(path.." doesn't exist, making it now.")
else
print(path.." already exists.")
end
end

FEManager.DownloadFile = function(Directory, FileName, Link, Force)
local Path = Directory..FileName
if isfile(Path) and not Force then
print(FileName.." already exists.")
return
end
local Success, Data = pcall(game.HttpGet, game, Link)
if not Success or type(Data) ~= "string" or #Data == 0 then
warn("failed to download "..FileName..": "..tostring(Data))
return
end
writefile(Path, Data)
print(FileName.." downloaded.")
end

FEManager.RedownloadFile = function(Directory, FileName, Link)
print("redownloading "..FileName)
FEManager.DownloadFile(Directory, FileName, Link, true)
end

return FEManager
