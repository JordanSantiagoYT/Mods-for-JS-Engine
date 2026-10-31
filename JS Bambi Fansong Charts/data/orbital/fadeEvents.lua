function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Orbital\n\nSong by Caystel\n\nChart by Jordan Santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenY('creditTween', 'Credits', 260, (240/curBpm), 'expoOut')
end

function onStepHit()
	if curStep == 32 then
		doTweenAlpha('fadeIntro', 'flash', 0, (480/curBpm), 'linear')
		doTweenY('creditTween', 'Credits', -420, (240/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (240/curBpm), 'linear')
	end
	if curStep == 64 or curStep == 576 or curStep == 704 or curStep == 1216 or curStep == 1728 then
		cameraFlash('camOther', 'ffffff', 0.7)
	end
	if curStep == 700 then
		doTweenAlpha('fadeIntro', 'flash', 1, (50/curBpm), 'linear')
	end
	if curStep == 704 then
		setProperty('flash.alpha', 0)
		addGrayscaleEffect('camGame')
		addGrayscaleEffect('camHUD')
		addVCREffect('camGame')
		addVCREffect('camHUD')
	end
	if curStep == 1216 then
		clearEffects('camHUD')
		clearEffects('camGame')
	end
	if curStep == 1728 then
		setProperty('flash.alpha', 1)
	end
end