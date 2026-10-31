function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Affliction\n\nSong by ruxin8486\n\nChart by Jordan Santiago\n\nOpponent Sprites by MrLambiLOL", 1250, 0, 720)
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
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 29, 'linear')
end

canBop = false
function onStepHit()
	if curStep == 512 or curStep == 2048 or curStep == 3584 then
		setProperty('flash.alpha', 0)
		cameraFlash('camOther', 'ffffff', 0.7)
	end
	if curStep == 1024 then
		doTweenY('creditTween', 'Credits', 260, (480/curBpm), 'expoOut')
	end
	if curStep == 1120 then
		doTweenY('creditTween', 'Credits', -420, (480/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (480/curBpm), 'linear')
	end
	if curStep == 1536 or curStep == 3072 then
		cameraFlash('camOther', 'ffffff', 0.7)
		setShaderValue('glow', 'glowIntensity', 0.25)
	end
	if curStep == 2048 then
		setShaderValue('glow', 'glowIntensity', 0)
	end
	if curStep == 3072 then canBop = true end
	if curStep == 3582 then canBop = false end
	if curStep == 3840 then
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 16, 'linear')
	end
	if canBop then
		if curStep % 8 == 0 then
			setShaderValue('glow', 'glowIntensity', 0.5)
			doTweenShaderValue("glowOut", "glow", "glowIntensity", 0, 100/curBpm, 'sineOut')
			setShaderValue('chromSplit', 'aberration', 0.03)
			doTweenShaderValue("chromOut", "chromSplit", "aberration", 0, 100/curBpm, 'quadOut')
		end
	end
end