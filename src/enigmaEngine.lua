local enigmaEngine = {}
local tools = require("tools.tools")
local json = require("tools.dkjson")

local ROTOR_LENGTH = 26

local DEFAULT_CONFIGS = {
    using = {
        plugboard = "plugBoardA",
        reflector = "reflectorA",
        rotorsPosition = {         
            rotorA = 1
        },
        rotors = {
            "rotorA",
        }
    },
    plugboards = {
        plugBoardA = {
            a = "v"
        }
    },
    rotors = {
        rotorA = {
            {"J", 6},
            {"P", 8},
            {"G", 16},
            {"V", 23},
            {"O", 7},
            {"U", 2},
            {"M", 9},
            {"F", 24},
            {"Y", 12},
            {"Q", 18},
            {"B", 26},
            {"E", 4},
            {"N", 14},
            {"H", 15},
            {"Z", 17},
            {"R", 20},
            {"D", 5},
            {"K", 3},
            {"A", 22},
            {"S", 1},
            {"X", 11},
            {"L", 10},
            {"I", 13},
            {"C", 19},
            {"T", 21},
            {"W", 25}
        },
        rotorB = {
            {"N", 8},
            {"Z", 6},
            {"J", 5},
            {"H", 20},
            {"G", 18},
            {"R", 21},
            {"C", 4},
            {"X", 17},
            {"M", 26},
            {"Y", 2},
            {"S", 11},
            {"W", 15},
            {"B", 1},
            {"O", 14},
            {"U", 16},
            {"F", 13},
            {"A", 12},
            {"I", 10},
            {"V", 19},
            {"L", 3},
            {"P", 25},
            {"E", 24},
            {"K", 9},
            {"Q", 23},
            {"D", 7},
            {"T", 22}
        }
    },
    reflectors = {
        reflectorA = {
            {"A", "N"},
            {"B", "O"},
            {"C", "P"},
            {"D", "Q"},
            {"E", "R"},
            {"F", "S"},
            {"G", "T"},
            {"H", "U"},
            {"I", "V"},
            {"J", "W"},
            {"K", "X"},
            {"L", "Y"},
            {"M", "Z"}
        }
    }
}

local configsFile = io.open("enigmaconfigs.json", "r")
local configs = {}

if configsFile then
    configs = configsFile:read("*a")
    configs = json.decode(configs)
else
    configsFile = io.open("enigmaconfigs.json", "w")
    configsFile:write(json.encode(DEFAULT_CONFIGS, { indent = true }))
    configs = DEFAULT_CONFIGS
end

function enigmaEngine:plugBoard(char)
    if tools:array_key_exists(configs.plugboards[configs.using.plugboard], char) then
        return configs.plugboards[configs.using.plugboard][char]
    else
        return char
    end
end

function enigmaEngine:rotors(char)
    local previusRotorReachMax = false
    local previusRotorPosition
    local previusRotorEntry
    local nextCharPosition
    if char == " " then
        return " "
    end
    local charPosition = tools:charToNum(char)
    --FirstRotorsPass, forward
    for key, rotorName in ipairs(configs.using.rotors) do
        
        --Verify if is a valid rotor
        if not tools:array_key_exists(configs.rotors, rotorName) then
            return "Rotors name invalid"
        end

        if not tools:array_key_exists(configs.rotors[rotorName], charPosition) then
            return "Rotors configs invalid"
        end
        --endVerify

        --if i'am the first rotor or previus rotor position reach max(26) then increase one rotor position
        if key == 1 or previusRotorReachMax then 
            configs.using.rotorsPosition[rotorName] = configs.using.rotorsPosition[rotorName] + 1
            previusRotorReachMax = false
        end
        --endif

        --if rotor position is greater or equal to 26+1 then change rotor position to 1
        if configs.using.rotorsPosition[rotorName] >= ROTOR_LENGTH + 1 then
            configs.using.rotorsPosition[rotorName] = 1    
            previusRotorReachMax = true
        end
        --endif

        --if i'am the first rotor then 
        if key == 1 then 
            rotorEntry = charPosition + (configs.using.rotorsPosition[rotorName] - 1)
        --else i'am the second++ rotor then
        else
            rotorEntry = previusRotorEntry - (configs.using.rotorsPosition[rotorName] - previusRotorPosition)
        end
        --endif

        rotorEntry = tools:keepInRange(rotorEntry, ROTOR_LENGTH)

        rotorExit = configs.rotors[rotorName][rotorEntry][2] - (configs.using.rotorsPosition[rotorName] - 1)
        rotorExit = tools:keepInRange(rotorExit, ROTOR_LENGTH)

        previusRotorEntry = rotorEntry
        previusRotorPosition = configs.using.rotorsPosition[rotorName]
    end
    --endFirstRotorsPass

    reflectorExit = enigmaEngine:reflector(rotorExit)
    
    --SecondRotorsPass, backward
    for key=#configs.using.rotors, 1, -1 do
        local rotorName = configs.using.rotors[key]
        --if i'am the first rotor then
        if key == #configs.using.rotors then 
            rotorEntry = reflectorExit + (configs.using.rotorsPosition[rotorName] - 1)
            rotorEntry = tools:keepInRange(rotorEntry, ROTOR_LENGTH)
            --loop to discover the index of the array
            for key, value in ipairs(configs.rotors[rotorName]) do
                if value[2] ==  rotorEntry then
                    rotorExit = key
                end
            end
        --else i'am the second++ rotor then
        else
            rotorEntry = previusRotorEntry - configs.using.rotorsPosition[rotorName]
            rotorEntry = tools:keepInRange(rotorEntry, ROTOR_LENGTH)
            rotorExit = configs.rotors[rotorName][rotorEntry][1]
        end
        --endif

        rotorExit = tools:keepInRange(rotorExit - (configs.using.rotorsPosition[rotorName] - 1), ROTOR_LENGTH)
        rotorExit = tools:numToChar(rotorExit)
    end
    --endSecondRotorsPass

    configsFile = io.open("enigmaconfigs.json", "w")
    configsFile:write(json.encode(configs, {indent = true}))
    configsFile:close()
    return rotorExit
end

function enigmaEngine:reflector(reflectorEntry)
    for key, value in ipairs(configs.reflectors[configs.using.reflector]) do
        for i=1, 2, 1 do
            if tools:charToNum(value[i]) == reflectorEntry then
                return tools:charToNum(value[3 - i])
            end
        end
    end
    print("There is no letter on position "..reflectorEntry.."!\nErrorCode:1404")
    os.exit(1404)
end

function enigmaEngine:getRotorsPosition()
    return tools:concat(configs.using.rotorsPosition, configs.using.rotors, " | ")
end

function enigmaEngine:use(module, names)
    local returnMsg = "Is not a valid "..module.." name"

    if names[1] == nil then 
        return "at least one "..module.." to work"
    end

    if not isValidModule(module) then
        return "Invaid module type"
    end

    if module == "reflector" or module == "plugboard" then 

        if not isValidModuleName(module.."s", names[1]) then
            return "\""..names[1].. "\" "..returnMsg
        end

        configs.using[module] = names
        returnMsg = "Now using: \""..names[1].."\" as "..module

    else -- else if module == "rotors"

        configs.using.rotors = {}
        configs.using.rotorsPosition = {}
        for key, value in ipairs(names) do
            if not isValidModuleName(module, value) then
                return "\""..value.."\" "..returnMsg
            end
            configs.using.rotorsPosition[value] = 1
            configs.using.rotors[key] = value
        end

        returnMsg = "Now using: \""..table.concat(names, ", ").."\" as "..module
    end
    configsFile = io.open("enigmaconfigs.json", "w")
    configsFile:write(json.encode(configs, {indent = true}))
    configsFile:close()
    return returnMsg
end

function isValidModule(module)
    if module == "rotors" or module == "reflector" or module == "plugboard" then 
        return true
    else
        return false
    end
end

function isValidModuleName(module, moduleName)
    if tools:array_key_exists(configs[module], moduleName) then 
        return true
    else
        return false
    end
end

return enigmaEngine