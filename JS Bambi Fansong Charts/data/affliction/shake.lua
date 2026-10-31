shake = 0.0
shakeAmt = 0.0
maxShake = 0.02
function opponentNoteHit()
	if shakeAmt == 0 then return end

	if shake < maxShake then
		shake = shake + shakeAmt;
	else shake = maxShake;
	end
end
function onUpdatePost(elapsed)
	if shake > 0.003 then
		triggerEvent('Screen Shake', '0.05, '..shake, '0.05, '..shake)
	end
	shake = 0
end

function onStepHit()
	if curStep == 1536 or curStep == 3072 then
		shakeAmt = 0.001
	end
	if curStep == 2048 or curStep == 3584 then
		shakeAmt = 0
	end
end