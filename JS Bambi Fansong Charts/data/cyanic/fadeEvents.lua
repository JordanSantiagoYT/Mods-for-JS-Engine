function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Cyanic\n\nSong by ruxin8486\n\nChart by Jordan Santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 40)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	makeLuaSprite('coolCyan', 'CyanThing', 0, 0);
	addLuaSprite('coolCyan', true);
	setLuaSpriteScrollFactor('coolCyan', 0, 0)
	setProperty('coolCyan.alpha', 0)
	setObjectCamera('coolCyan', 'camHUD')
	
	doBotShit = not getProperty('cpuControlled')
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
	doTweenAlpha('flTw', 'flash', 0, (240/curBpm) * 28, 'linear')
end

canBop = false
bopSpeed = 8
function onStepHit()
	if curStep == 480 or curStep == 488 or curStep == 496 or curStep == 500 or curStep == 504 or curStep == 506 or curStep == 508 or curStep == 510 then
		setProperty('flash.alpha', 0)
	end
	if curStep == 484 or curStep == 492 or curStep == 498 or curStep == 502 or curStep == 505 or curStep == 507 or curStep == 509 or curStep == 511 then
		setProperty('flash.alpha', 1)
	end
	if curStep == 512 then
		cameraFlash('camOther', 'ffffff', 0.7)
		setProperty('flash.alpha', 0)
		doTweenY('creditTween', 'Credits', 250, (480/curBpm), 'expoOut')
	end
	if curStep == 576 then
		doTweenY('creditTween', 'Credits', -420, (480/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (480/curBpm), 'linear')
	end
	if curStep == 768 or curStep == 1280 or curStep == 2048 then
		canBop = true
		cameraFlash('camOther', 'ffffff', (90/curBpm))
	end
	if curStep == 1012 or curStep == 1518 or curStep == 2542 then
		canBop = false
	end
	if curStep == 2688 then
		doTweenAlpha('fadeOut', 'flash', 1, (240/curBpm) * 24)
	end
	if canBop then
		if curStep % bopSpeed == 0 then
			if curStep % 16 == 8 then
				setProperty('coolCyan.alpha', 0.5)
				doTweenAlpha('cyanOut', 'coolCyan', 0, (120/curBpm), 'sineOut')
			end
			setShaderValue('glow', 'glowIntensity', 0.25)
			doTweenShaderValue("glowOut", "glow", "glowIntensity", 0, 90/curBpm, 'sineOut')
			setShaderValue('chromSplit', 'aberration', 0.03)
			doTweenShaderValue("chromOut", "chromSplit", "aberration", 0, 90/curBpm, 'quadOut')
		end
	end
end