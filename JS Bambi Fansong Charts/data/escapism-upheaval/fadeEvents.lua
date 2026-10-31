function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Fallen//Escapism (Upheaval's Section)\n\nSong by FaloIsReal\n\nChart by Jordan Santiago\n\nOpponent Sprites by Xaura404\n\nBackground from Hortas Edition V3", 1250, 0, 740)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 32)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('dad.alpha', 0)
	setProperty('camZoomingDecay', 2.5)
	setProperty('ytWatermark.alpha', 0)

    	require("mods.JS Bambi Fansong Charts.scripts.ShaderHandler")
    	initShaderHandler()
    	initLuaShader("chromSplit")
    	initLuaShader("glow")
    	initLuaShader("gray")
	addShadersOnCamera("camHUD",  {"gray", "chromSplit", "glow"})
	addShadersOnCamera("camGame", {"gray", "chromSplit", "glow"})
	setShaderValue('gray', 'grayIntensity', 1)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 12, 'linear')
end

bopLength = 8
function onStepHit()
	if curStep == 256 then
		cameraFlash('camOther', 'ffffff', 0.7)
		setProperty('dad.alpha', 1)
		doTweenY('creditTween', 'Credits', 220, (240/curBpm), 'expoOut')
		setProperty('flash.alpha', 0)
		setShaderValue('gray', 'grayIntensity', 0)
		effectsAllowed = true
	end
	if curStep == 320 then
		doTweenY('creditTween', 'Credits', -480, (240/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (240/curBpm), 'linear')
	end
	if curStep == 512 then
		--setShaderValue('gray', 'grayIntensity', 0)
		effectsAllowed = false
	end
	if curStep == 768 then
		bopLength = 16
		effectsAllowed = true
	end
	if curStep == 1024 then
		effectsAllowed = false
		bopLength = 8
	end
	if curStep == 1280 then
		doTweenAlpha('fadeOut', 'flash', 1, (240/curBpm) * 2.4, 'linear')
	end

	if effectsAllowed then
		if curStep % bopLength == (bopLength/2) then
			setShaderValue('glow', 'glowIntensity', 0.25)
			doTweenShaderValue("glowOut", "glow", "glowIntensity", 0, (15/curBpm) * (bopLength/2), 'sineOut')
			setShaderValue('chromSplit', 'aberration', 0.03)
			doTweenShaderValue("chromOut", "chromSplit", "aberration", 0, (15/curBpm) * (bopLength/2), 'quadOut')
		end
	end
end