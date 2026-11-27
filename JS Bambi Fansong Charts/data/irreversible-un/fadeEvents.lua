function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Irreversible (UN's Section)\n\nSong by ZEN master 808\n\nChart by Jordan Santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 40)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 28, 'linear')
end

function onStepHit()
	if curStep == 512 then
		setProperty('flash.alpha', 0)
		doTweenY('creditTween', 'Credits', 260, (720/curBpm), 'expoOut')
	end
	if curStep == 640 then
		doTweenY('creditTween', 'Credits', -420, (720/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (720/curBpm), 'linear')
	end
	if curStep == 2560 then
		cameraFlash('camOther', 'ffffff', 0.7)
	end
	if curStep == 6272 then
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 16, 'linear')
	end
end