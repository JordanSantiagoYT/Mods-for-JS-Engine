function onCreate()
	initLuaShader('TransparentOutline');
	setSpriteShader('dad', 'TransparentOutline');
	setShaderBool('dad', 'invert', true)
	setProperty('dad.healthColorArray', {0, 200, 0})
end

function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "evergreen\n\nsong by blokbrine\n\nchart by jordan santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	setProperty('dad.alpha', 0)

	addGrayscaleEffect('camHUD')
	addGrayscaleEffect('camGame')
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 12, 'linear')
end

function onStepHit()
	if curStep == 252 then
		doTweenAlpha('f', 'flash', 1, (30/curBpm))
	end
	if curStep == 256 then
		cameraFlash('camOther', 'ffffff', 0.7)
		clearEffects('camHUD')
		clearEffects('camGame')
		setProperty('dad.alpha', 1)
		setProperty('flash.alpha', 0)
		doTweenY('creditTween', 'Credits', 260, (480/curBpm), 'expoOut')
	end
	if curStep == 304 then
		doTweenY('creditTween', 'Credits', -420, (240/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (240/curBpm), 'linear')
	end
	if curStep == 1536 then
		cameraFlash('camOther', 'ffffff', 0.7)
		addGrayscaleEffect('camHUD')
		addGrayscaleEffect('camGame')
	end
	if curStep == 1792 then
		doTweenAlpha('f2', 'flash', 1, (180/curBpm))
	end
	if curStep == 1808 then
		cameraFlash('camOther', 'ffffff', 0.7)
		clearEffects('camHUD')
		clearEffects('camGame')
		setProperty('flash.alpha', 0)
	end
	if curStep == 2576 then
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 4, 'linear')
	end
end