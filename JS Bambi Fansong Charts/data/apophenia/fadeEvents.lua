function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Apophenia\n\nSong by YourFellaLuke\n\nChart by Jordan Santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)

    	require("mods.JS Bambi Fansong Charts.scripts.ShaderHandler")
    	initShaderHandler()
    	initLuaShader("chromSplit")
    	initLuaShader("glow")
	addShadersOnCamera("camHUD",  {"chromSplit", "glow"})
	addShadersOnCamera("camGame", {"chromSplit", "glow"})

	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 7, 'linear')
end

canBop = false
function onStepHit()
	if curStep == 128 then
		cameraFlash('camOther', 'ffffff', 0.7)
		setProperty('flash.alpha', 0.7)
		doTweenY('creditTween', 'Credits', 260, (720/curBpm), 'expoOut')
		doTweenAlpha('fadeIn2', 'flash', 0, (240/curBpm) * 6, 'expoIn')
	end
	if curStep == 224 then
		doTweenY('creditTween', 'Credits', -420, (480/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (480/curBpm), 'linear')
	end
	if curStep == 256 or curStep == 2432 then
		cameraFlash('camOther', 'ffffff', 0.7)
		canBop = true
	end
	if curStep == 496 or curStep == 752 or curStep == 1008 or curStep == 1280 or curStep == 2048 or curStep == 2672 or curStep == 3200 then
		canBop = false
	end
	if curStep == 512 or curStep == 768 or curStep == 1024 or curStep == 1536 or curStep == 2688 then
		canBop = true
	end
	if curStep == 2304 then
		setObjectCamera('flash', 'camGame')
		doTweenAlpha('lol1', 'flash', 1, (120/curBpm))
	end
	if curStep == 2336 then
		doTweenAlpha('lol2', 'flash', 0, (240/curBpm) * 6, 'expoIn')
	end
	if curStep == 2432 then
		setObjectCamera('flash', 'camOther')
		setProperty('flash.alpha', 0)
		cameraFlash('camOther', 'ffffff', 0.7)
	end
	if curStep == 3584 then
		doTweenAlpha('fadeOut', 'flash', 1, (240/curBpm) * 8, 'quadIn')
	end

	if canBop then
		if curStep % 16 == 8 then
			setShaderValue('glow', 'glowIntensity', 0.5)
			doTweenShaderValue("glowOut", "glow", "glowIntensity", 0, 100/curBpm, 'sineOut')
			setShaderValue('chromSplit', 'aberration', 0.03)
			doTweenShaderValue("chromOut", "chromSplit", "aberration", 0, 100/curBpm, 'quadOut')
		end
	end
end