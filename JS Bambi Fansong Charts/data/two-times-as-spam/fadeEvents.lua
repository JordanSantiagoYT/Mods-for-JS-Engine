function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Two Times as Spam\n\nSong by novyxEcho\n\nChart by Jordan Santiago\n\nOpponent based off Angel_.official122", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	setProperty('camHUD.alpha', 0.001)
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	--doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 16, 'expoIn')
end

function onStepHit()
	if curStep == 256 then
		doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 16, 'expoIn')
	end
	if curStep == 512 then
		cameraFlash('camOther', 'ffffff', 0.7)
		setProperty('camHUD.alpha', 1)
		setProperty('flash.alpha', 0)
		doTweenY('creditTween', 'Credits', 260, (1920/curBpm), 'expoOut')
	end
	if curStep == 768 then
		doTweenY('creditTween', 'Credits', -420, (1920/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (1920/curBpm), 'linear')
	end
	if curStep == 2496 then
		doTweenAlpha('fadeEvent1', 'flash', 0.8, (240/curBpm) * 2, 'linear')
	end
	if curStep == 2528 then
		doTweenAlpha('fadeEvent2', 'flash', 0, (240/curBpm) * 2, 'linear')
	end
	if curStep == 4672 then
		doTweenAlpha('fadeEvent3', 'flash', 1, (240/curBpm) * 3.8, 'expoIn')
	end
	if curStep == 4736 then
		cameraFlash('camOther', 'ffffff', 0.7)
		setProperty('flash.alpha', 0)
	end
	if curStep == 6784 then
		cameraFlash('camOther', 'ffffff', 0.7)
	end
	if curStep == 7040 then
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 22, 'expoIn')
	end
end