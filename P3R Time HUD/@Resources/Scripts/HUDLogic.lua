-- Add holidays as "MM-DD" strings (e.g., "01-01", "12-25", "12-30", "12-31")
local Holidays = {
    ["01-01"] = true,
    ["04-09"] = true,
    ["05-01"] = true,
    ["06-12"] = true,
    ["11-01"] = true,
    ["11-30"] = true,
    ["12-08"] = true,
    ["12-10"] = true,
    ["12-25"] = true,
    ["12-30"] = true,
    ["12-31"] = true
}

local currentStatusPng = "weekday_blue.png"
local currentTimeOfDay = "Daytime"
local currentMoonFile = "moon0.png"

function Initialize()
    Update()
end

function Update()
    local hour = tonumber(SKIN:GetMeasure("MeasureHour"):GetStringValue()) or 0
    local dow = tonumber(SKIN:GetMeasure("MeasureDayOfWeek"):GetStringValue()) or 0 -- 0=Sun, 6=Sat
    local md = SKIN:GetMeasure("MeasureMonthDay"):GetStringValue() or ""
    local dayNum = tonumber(os.date("%d")) or 1

    local isHoliday = Holidays[md] == true
    local isWeekend = (dow == 0 or dow == 6)
    local isDarkHour = (hour == 0) -- 12:00 AM to 12:59 AM

    -- 1 & 4. Determine Status PNG, Time-of-Day text, and Pink/Green stroke colors
    if isDarkHour then
        currentStatusPng = "dark hour.png"
        currentTimeOfDay = "Dark Hour"
        SKIN:Bang("!SetOption", "MeterTimeOfDay", "FontColor", SKIN:GetVariable("LightGreen"))
        SKIN:Bang("!SetOption", "MeterTimeOfDay", "OutlineColor", SKIN:GetVariable("DarkGreen"))
    elseif isHoliday then
        currentStatusPng = "holiday_blue.png"
        currentTimeOfDay = "Holiday"
        SKIN:Bang("!SetOption", "MeterTimeOfDay", "FontColor", SKIN:GetVariable("LightPink"))
        SKIN:Bang("!SetOption", "MeterTimeOfDay", "OutlineColor", SKIN:GetVariable("DarkPink"))
    elseif isWeekend then
        currentStatusPng = "weekend_blue.png"
        currentTimeOfDay = "Weekend"
        SKIN:Bang("!SetOption", "MeterTimeOfDay", "FontColor", SKIN:GetVariable("LightPink"))
        SKIN:Bang("!SetOption", "MeterTimeOfDay", "OutlineColor", SKIN:GetVariable("DarkPink"))
    else
        currentStatusPng = "weekday_blue.png"
        SKIN:Bang("!SetOption", "MeterTimeOfDay", "FontColor", SKIN:GetVariable("LightPink"))
        SKIN:Bang("!SetOption", "MeterTimeOfDay", "OutlineColor", SKIN:GetVariable("DarkPink"))

        if hour >= 6 and hour < 15 then
            currentTimeOfDay = "Daytime"
        elseif hour >= 15 and hour < 18 then
            currentTimeOfDay = "After School"
        else
            currentTimeOfDay = "Evening"
        end
    end

    -- Approximate 8-phase lunar cycle (0..7)
    local moonIndex = math.floor(((dayNum % 29.5) / 29.5) * 8) % 8
    currentMoonFile = "moon" .. tostring(moonIndex) .. ".png"

    return currentStatusPng
end

function GetTimeOfDayText()
    return currentTimeOfDay
end

function GetMoonFile()
    return currentMoonFile
end