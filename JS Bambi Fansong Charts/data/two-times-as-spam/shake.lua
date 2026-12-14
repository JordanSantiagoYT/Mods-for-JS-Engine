shake = 0.0
shakeAmt = 0.0
maxShake = 0.025
bfShake = false
function opponentNoteSkip()
	if shake < maxShake then
		shake = shake + shakeAmt;
	else shake = maxShake;
	end
end
function opponentNoteHit()
	if shake < maxShake then
		shake = shake + shakeAmt;
	else shake = maxShake;
	end
end
function goodNoteSkip()
	if not bfShake then return end

	if shake < maxShake then
		shake = shake + shakeAmt;
	else shake = maxShake;
	end
end
function goodNoteHit()
	if not bfShake then return end

	if shake < maxShake then
		shake = shake + shakeAmt;
	else shake = maxShake;
	end
end
function onUpdatePost(elapsed)
	if shake > 0.001 then
		triggerEvent('Screen Shake', '0.05, '..shake, '0.05, '..shake)
	end
	shake = 0
end
function onBeatHit()
	if curBeat == 1180 then
		bfShake = true
		shakeAmt = 0.005
	end
end