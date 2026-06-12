--[[
WORLD MATH LIBRARY

- Created by VLADBG_1221 (Roblox)
- ModuleScript providing extended math utilities
- You can just simply copy paste the code into your projects

- May contain minor edge-case bugs, but core functions were tested
- Some implementations prioritize readability and easy modification over minimal code size
- Designed to be extendable and safe for editing

Thanks for using WorldMath
]]





-- module
local WorldMath_Library = {}

																												-- CONVERTING (Vector2, Vector3, CFrame) --                       *You give 3 numbers, it converts to transform value

------------------------------------------
-- CONVERT TO Vector2 --
------------------------------------------
function WorldMath_Library.ConvertToVector2(X, Y)
	local Vector2Value = Vector2.new(X, Y)

	return Vector2Value
end



------------------------------------------
-- CONVERT TO Vector3 --
------------------------------------------
function WorldMath_Library.ConvertToVector3(X, Y, Z)
	local Vector3Value = Vector3.new(X, Y, Z)

	return Vector3Value
end



------------------------------------------
-- CONVERT TO CFrame --
------------------------------------------
function WorldMath_Library.ConvertToCFrame(X, Y, Z)
	local CFrameValue = CFrame.new(X, Y, Z)

	return CFrameValue
end

-----------------------------------------------------
-- CONVERT TO CFrameAngles --
-----------------------------------------------------
function WorldMath_Library.ConvertToCFrameAngles(X, Y, Z)
	local CFrameAnglesValue = CFrame.Angles(math.rad(X), math.rad(Y), math.rad(Z))

	return CFrameAnglesValue
end

																													-- CHANGING POSITIONS/SIZE --

-------------------------------------------------------------------------------
-- DECREASE/INCREASE Vector3 BY ANY NUM --														*First value is boolean, set true of increase, false if decrease. Fifth value is a number that changes the size
-------------------------------------------------------------------------------
function WorldMath_Library.ChangeVector3(IncreaseOrDecrease, Vector3Value: Vector3, num)
	local ChangeValue = nil
	
	if IncreaseOrDecrease == true then
		ChangeValue = Vector3.new(Vector3Value.X * num, Vector3Value.Y * num, Vector3Value.Z * num)
	else
		ChangeValue = Vector3.new(Vector3Value.X / num, Vector3Value.Y / num, Vector3Value.Z / num)
	end

	return ChangeValue
end



---------------------------------------------
-- UNIFORM Vector3 BY X --
---------------------------------------------
function WorldMath_Library.UniformSizeByX(value: Vector3)
	local Vector3Value = Vector3.new(value.X, value.X, value.X)
	
	return Vector3Value
end

---------------------------------------------
-- UNIFORM Vector3 BY Y --
---------------------------------------------
function WorldMath_Library.UniformSizeByY(value: Vector3)
	local Vector3Value = Vector3.new(value.Y, value.Y, value.Y)

	return Vector3Value
end

---------------------------------------------
-- UNIFORM Vector3 BY Z --
---------------------------------------------
function WorldMath_Library.UniformSizeByZ(value: Vector3)
	local Vector3Value = Vector3.new(value.Z, value.Z, value.Z)

	return Vector3Value
end

--------------------------------------------------
-- UNIFORM Vector3 BY NUM --
--------------------------------------------------
function WorldMath_Library.UniformSizeByNum(num)
	local Vector3Value = Vector3.new(num, num, num)

	return Vector3Value
end

--------------------------------------------------------
-- UNIFORM Vector3 RANDOMLY --
--------------------------------------------------------
function WorldMath_Library.UniformSizeRandomly(fromNum, toNum)
	local value = math.random(fromNum, toNum)
	local Vector3Value = Vector3.new(value, value, value)

	return Vector3Value
end


return WorldMath_Library