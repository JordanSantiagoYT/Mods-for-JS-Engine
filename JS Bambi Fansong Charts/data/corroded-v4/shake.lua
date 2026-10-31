shake = 0.0
shakeAmt = 0.0
maxShake = 0.02
function opponentNoteHit()
	if shake < maxShake then
		shake = shake + shakeAmt;
	else shake = maxShake;
	end
end
function onUpdatePost(elapsed)
	if shake > 0.01 then
		triggerEvent('Screen Shake', '0.05, '..shake, '0.05, '..shake)
	end
	shake = 0
end

function onStepHit()
	if curStep == 1024 then
		shakeAmt = 0.005
	end
end