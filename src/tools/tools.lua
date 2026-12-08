local tools = {}

function tools:array_key_exists(table, key)
    return table[key] ~= nil
end

function tools:concat(arrayToConcat, list, divider) 
    returnMsg = ""
    for i=#list, 1, -1 do
        returnMsg = returnMsg .. arrayToConcat[list[i]] .. divider
    end
    return string.sub(returnMsg, 1, #returnMsg-#divider)
end

function tools:keepInRange(toKeep, range)
    if toKeep > range then
        return toKeep-range
    elseif toKeep < 1 then
        return toKeep+range
    else
        return toKeep
    end
end

function tools:charToNum(char)
    if char == "A" then return 1
    elseif char == "B" then return 2
    elseif char == "C" then return 3
    elseif char == "D" then return 4
    elseif char == "E" then return 5
    elseif char == "F" then return 6
    elseif char == "G" then return 7
    elseif char == "H" then return 8         
    elseif char == "I" then return 9         
    elseif char == "J" then return 10         
    elseif char == "K" then return 11         
    elseif char == "L" then return 12         
    elseif char == "M" then return 13         
    elseif char == "N" then return 14         
    elseif char == "O" then return 15         
    elseif char == "P" then return 16         
    elseif char == "Q" then return 17         
    elseif char == "R" then return 18         
    elseif char == "S" then return 19         
    elseif char == "T" then return 20         
    elseif char == "U" then return 21         
    elseif char == "V" then return 22         
    elseif char == "W" then return 23         
    elseif char == "X" then return 24         
    elseif char == "Y" then return 25         
    elseif char == "Z" then return 26
    else return char .. " Is not a valid caracter."
    end
end

function tools:numToChar(entryNum)
    if entryNum == 1 then return "A"
    elseif entryNum == 2  then return "B"
    elseif entryNum == 3  then return "C"
    elseif entryNum == 4  then return "D"
    elseif entryNum == 5  then return "E"
    elseif entryNum == 6  then return "F"
    elseif entryNum == 7  then return "G"
    elseif entryNum == 8  then return "H"        
    elseif entryNum == 9  then return "I"        
    elseif entryNum == 10 then return "J"         
    elseif entryNum == 11 then return "K"         
    elseif entryNum == 12 then return "L"         
    elseif entryNum == 13 then return "M"         
    elseif entryNum == 14 then return "N"         
    elseif entryNum == 15 then return "O"         
    elseif entryNum == 16 then return "P"         
    elseif entryNum == 17 then return "Q"         
    elseif entryNum == 18 then return "R"         
    elseif entryNum == 19 then return "S"         
    elseif entryNum == 20 then return "T"         
    elseif entryNum == 21 then return "U"         
    elseif entryNum == 22 then return "V"         
    elseif entryNum == 23 then return "W"         
    elseif entryNum == 24 then return "X"         
    elseif entryNum == 25 then return "Y"         
    elseif entryNum == 26 then return "Z"
    else return entryNum.." Is not a valid Number."
    end
end

return tools