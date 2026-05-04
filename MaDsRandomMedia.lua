local addonName, addonTable = ...

-- Ensure LibSharedMedia is available
local LSM = LibStub("LibSharedMedia-3.0", true)
if not LSM then
    print("MaDsRandomMedia: LibSharedMedia-3.0 is not loaded. Ensure an addon providing it is enabled.")
    return
end

-- Define the sound pools
-- AUTO-GENERATED SOUNDS START
local soundCategories = {
}
-- AUTO-GENERATED SOUNDS END

-- Register all categories with a real fallback path so they populate UI dropdowns correctly.
-- Many addons use pairs() to build dropdowns, so the key MUST exist in the table.
for categoryName, sounds in pairs(soundCategories) do
    if #sounds > 0 then
        LSM:Register("sound", categoryName, sounds[1])
    end
end

-- Hook LSM:Fetch to dynamically return a random sound whenever an addon requests it for playback.
local old_Fetch = LSM.Fetch
LSM.Fetch = function(self, mediatype, key, noDefault)
    if mediatype == "sound" and soundCategories[key] and #soundCategories[key] > 0 then
        local sounds = soundCategories[key]
        return sounds[math.random(1, #sounds)]
    end
    -- Proceed with the standard Fetch behavior for everything else
    return old_Fetch(self, mediatype, key, noDefault)
end

print("MaDsRandomMedia: Loaded successfully. (Categories Hook Active)")
