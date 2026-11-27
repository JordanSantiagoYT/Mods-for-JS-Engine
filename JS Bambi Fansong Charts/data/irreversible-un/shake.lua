shake = 0.0
shakeAmt = 0.003
maxShake = 0.015
function opponentNoteHit()
	if shake < maxShake then
		shake = shake + shakeAmt;
	else shake = maxShake;
	end
end
function onUpdatePost(elapsed)
	if shake > 0.005 then
		triggerEvent('Screen Shake', '0.05, '..shake, '0.05, '..shake)
	end
	shake = 0
end