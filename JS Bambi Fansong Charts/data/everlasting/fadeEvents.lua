function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Everlasting\n\nSong by I_SitOnEggdoG\n\nChart by Jordan Santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 7, 'linear')
end

function onStepHit()
	if curStep == 128 then
		setProperty('flash.alpha', 0)
		cameraFlash('camOther', 'ffffff', 0.7)
		doTweenY('creditTween', 'Credits', 260, (240/curBpm), 'expoOut')
	end
	if curStep == 176 then
		doTweenY('creditTween', 'Credits', -420, (240/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (240/curBpm), 'linear')
	end
	if curStep == 896 then
		setObjectCamera('flash', 'camGame')
		doTweenAlpha('fadeOut1', 'flash', 1, (240/curBpm), 'linear')
	end
	if curStep == 928 then
		doTweenAlpha('fadeIn2', 'flash', 0, (240/curBpm) * 6, 'expoIn')
	end
	if curStep == 1024 then
		setProperty('flash.alpha', 0)
		setObjectCamera('flash', 'camOther')
		cameraFlash('camOther', 'ffffff', 0.7)
	end
	if curStep == 1792 then
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 8, 'linear')
	end
end