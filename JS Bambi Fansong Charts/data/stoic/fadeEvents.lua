function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Stoic\n\nSong by WankhasFluxReal\n\nChart by Jordan Santiago\n\nOpponent Sprites by Xaura404", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	setProperty('gfSpeed', 4)

    	require("mods.JS Bambi Fansong Charts.scripts.ShaderHandler")
    	initShaderHandler()
    	initLuaShader("chromSplit")
    	initLuaShader("glow")
	addShadersOnCamera("camHUD",  {"chromSplit", "glow"})
	addShadersOnCamera("camGame", {"chromSplit", "glow"})

	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 48, 'linear')
end

canEffect = false
bopSpeed = 32
bopInd = 16
function onStepHit()
	if curStep == 1024 then
		setProperty('flash.alpha', 0)
		cameraFlash('camOther', 'ffffff', 0.7)
		doTweenY('creditTween', 'Credits', 260, (720/curBpm), 'expoOut')
	end
	if curStep == 1152 then
		doTweenY('creditTween', 'Credits', -420, (720/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (720/curBpm), 'linear')
	end
	if curStep == 1984 then
		doTweenAlpha('whoa', 'flash', 1, (960/curBpm), 'linear')
	end
	if curStep == 2048 then
		doTweenAlpha('whoa2', 'flash', 0, (1920/curBpm), 'linear')
	end
	if curStep == 2560 or curStep == 5632 then
		canEffect = true
	end
	if curStep == 3968 then
		doTweenAlpha('whoa3', 'flash', 1, (1920/curBpm), 'linear')
	end
	if curStep == 4096 then
		canEffect = false
		doTweenAlpha('whoa4', 'flash', 0, (240/curBpm) * 32, 'linear')
	end
	if curStep == 5584 then
		doTweenAlpha('whoa5', 'flash', 1, (700/curBpm), 'linear')
	end
	if curStep == 5632 then
		cameraFlash('camOther', 'ffffff', 0.7)
		setProperty('flash.alpha', 0)
	end
	if curStep == 7680 then
		canEffect = false
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 56, 'linear')
	end
	if canEffect then
		if curStep % bopSpeed == bopInd then
			setShaderValue('glow', 'glowIntensity', 0.25)
			doTweenShaderValue("glowOut", "glow", "glowIntensity", 0, 180/curBpm, 'sineOut')
			setShaderValue('chromSplit', 'aberration', 0.03)
			doTweenShaderValue("chromOut", "chromSplit", "aberration", 0, 180/curBpm, 'quadOut')
		end
	end
end