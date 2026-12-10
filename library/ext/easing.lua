---@meta ext.easing

--- Easing is an adaptation of [Robert Penner's Easing Equations](https://code.google.com/archive/p/tweener/) to lua. It provides a variety of functions you can use to smoothly shift from one value to another, similarly to math.lerp(), except instead of shifting with a constant rate of change they accelerate into the full speed ("ease in") and/or slow to a stop ("ease out"). Combined with functions like [Routine.loop()](https://docs.codehaus.moe/#/reference/Routine), you can use this module to make movements and animations that feel more natural and dynamic.
---
--- You can preview the different equations as curves [here.](https://easings.net/) (Note that this website does not feature curves corresponding to easing.lua's outIn functions.)
--- 
--- These functions also serve as a basis for the 'transition.EASING_****' constants in the Transition module.
local easing = {}

--- Linearly shifts from startValue to startValue + change, just like math.lerp(). If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.linear(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a quadratic ease into the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inQuad(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a quadratic ease out of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outQuad(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with both a quadratic ease into the movement AND out of it. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inOutQuad(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with inverted quadratic eases on both ends of the movement; this results in movement that starts and stops at the greatest rate of change and slows to a stop halfway through. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outInQuad(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a cubic ease into the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inCubic(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a cubic ease out of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outCubic(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with both a cubic ease into the movement AND out of it. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inOutCubic(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with inverted cubic eases on both ends of the movement; this results in movement that starts and stops at the greatest rate of change and slows to a stop halfway through. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outInCubic(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a quartic ease into the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inQuart(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a quartic ease out of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outQuart(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with both a quartic ease into the movement AND out of it. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inOutQuart(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with inverted quartic eases on both ends of the movement; this results in movement that starts and stops at the greatest rate of change and slows to a stop halfway through. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outInQuart(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a quintic ease into the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inQuint(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a quintic ease out of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outQuint(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with both a quintic ease into the movement AND out of it. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inOutQuint(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with inverted quintic eases on both ends of the movement; this results in movement that starts and stops at the greatest rate of change and slows to a stop halfway through. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outInQuint(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a sine ease into the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inSine(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a sine ease out of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outSine(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with both a sine ease into the movement AND out of it. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inOutSine(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with inverted sine eases on both ends of the movement; this results in movement that starts and stops at the greatest rate of change and slows to a stop halfway through. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outInSine(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a exponential ease into the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inExpo(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a exponential ease out of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outExpo(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with both a exponential ease into the movement AND out of it. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inOutExpo(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with inverted exponential eases on both ends of the movement; this results in movement that starts and stops at the greatest rate of change and slows to a stop halfway through. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outInExpo(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a circular ease into the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inCirc(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a circular ease out of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outCirc(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with both a circular ease into the movement AND out of it. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inOutCirc(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with inverted circular eases on both ends of the movement; this results in movement that starts and stops at the greatest rate of change and slows to a stop halfway through. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outInCirc(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with a wobbly ease into the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change. Optionally, you may specify the intensity (amplitude) and frequency (period) of the wobbles.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@param amplitude number?
---@param period number?
---@return number output
function easing.inElastic(elapsedTime,startValue,change,duration,amplitude,period) end

--- Shifts from startValue to startValue + change with a wobbly ease out of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change. Optionally, you may specify the intensity (amplitude) and frequency (period) of the wobbles.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@param amplitude number?
---@param period number?
---@return number output
function easing.outElastic(elapsedTime,startValue,change,duration,amplitude,period) end

--- Shifts from startValue to startValue + change with both a wobbly ease into the movement AND out of it. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change. Optionally, you may specify the intensity (amplitude) and frequency (period) of the wobbles.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@param amplitude number?
---@param period number?
---@return number output
function easing.inOutElastic(elapsedTime,startValue,change,duration,amplitude,period) end

--- Shifts from startValue to startValue + change with inverted wobbly eases on both ends of the movement. If elapsedTime is equal to duration, the return value is equal to startValue + change. Optionally, you may specify the intensity (amplitude) and frequency (period) of the wobbles.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@param amplitude number?
---@param period number?
---@return number output
function easing.outInElastic(elapsedTime,startValue,change,duration,amplitude,period) end

--- Shifts from startValue to startValue + change that "leans" back in anticipation at the start of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change. Optionally, you may specify the strength (?) of the anticipation (defaults to 1.70158).
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@param strength number?
---@return number output
function easing.inBack(elapsedTime,startValue,change,duration,strength) end

--- Shifts from startValue to startValue + change with some overshoot at the end of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change. Optionally, you may specify the strength (?) of the overshoot (defaults to 1.70158).
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@param strength number?
---@return number output
function easing.outBack(elapsedTime,startValue,change,duration,strength) end

--- Shifts from startValue to startValue + change that both anticipates into the movement AND overshoots at the end of it. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change. Optionally, you may specify the strength (?) of the eases (defaults to 1.70158).
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@param strength number?
---@return number output
function easing.inOutBack(elapsedTime,startValue,change,duration,strength) end

--- Shifts from startValue to startValue + change with inverted back eases on both ends of the movement. If elapsedTime is equal to duration, the return value is equal to startValue + change. Optionally, you may specify the strength (?) of the eases (defaults to 1.70158).
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@param strength number?
---@return number output
function easing.outInBack(elapsedTime,startValue,change,duration,strength) end

--- Shifts from startValue to startValue + change with increasingly large bounces away from startValue. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inBounce(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with decreasingly small bounces away from startValue + change. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outBounce(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with bounces on both ends of the movement. If elapsedTime is 0, the return value is equal to startValue. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.inOutBounce(elapsedTime,startValue,change,duration) end

--- Shifts from startValue to startValue + change with inverted bouncing eases on both ends of the movement. If elapsedTime is equal to duration, the return value is equal to startValue + change.
---@param elapsedTime number
---@param startValue number
---@param change number
---@param duration number
---@return number output
function easing.outInBounce(elapsedTime,startValue,change,duration) end

return easing