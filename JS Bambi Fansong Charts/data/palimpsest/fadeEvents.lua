function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Palimpsest\n\nSong by YourFellaLuke\n\nChart by Jordan Santiago", 1250, 0, 260)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setProperty('Credits.alpha', 0)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	makeLuaSprite('coolFlash', 'GrayFlash', 0, 0);
	addLuaSprite('coolFlash', true);
	setLuaSpriteScrollFactor('coolFlash', 0, 0)
	setProperty('coolFlash.alpha', 0)
	setObjectCamera('coolFlash', 'camHUD')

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
	doTweenAlpha('creditTween', 'Credits', 1, (240/curBpm) * 7, 'linear')
end

canBop = false
bopSpeed = 16
bopInd = 8
function onStepHit()
	if curStep == 128 then
		cameraFlash('camOther', 'ffffff', 0.7)
		setObjectCamera('flash', 'camGame')
		setProperty('Credits.alpha', 0)
		setProperty('ytWatermark.alpha', 0.5)
	end
	if curStep == 192 then
		doTweenAlpha('fadeIn', 'flash', 0, (240/curBpm) * 4, 'linear')
	end
	if curStep == 256 or curStep == 640 or curStep == 1024 or curStep == 1792 then
		canBop = true
	end
	if curStep == 512 or curStep == 1008 or curStep == 1536 or curStep == 2304 then
		canBop = false
	end
	if curStep == 512 or curStep == 1280 then
		bopInd = 4
		bopSpeed = 8
	end
	if curStep == 1008 or curStep == 2048 then
		bopInd = 8
		bopSpeed = 16
	end
	if curStep >= 1408 and curStep < 1536 then
		if curStep == 1408 then setProperty('coolFlash.color', getColorFromHex('31B0D1')) end
		if curStep == 1472 then setProperty('coolFlash.color', getColorFromHex('25BF37')) end
		if curStep % 8 == 4 then
			setProperty('coolFlash.alpha', 0.6)
			doTweenAlpha('cyanOut', 'coolFlash', 0, (90/curBpm), 'sineOut')
		end
	end
	if curStep == 2304 then
		setObjectCamera('flash', 'camOther')
		setProperty('flash.alpha', 1)
	end
	if canBop then
		if curStep % bopSpeed == bopInd then
			setShaderValue('glow', 'glowIntensity', 0.25)
			doTweenShaderValue("glowOut", "glow", "glowIntensity", 0, 90/curBpm, 'sineOut')
			setShaderValue('chromSplit', 'aberration', 0.03)
			doTweenShaderValue("chromOut", "chromSplit", "aberration", 0, 90/curBpm, 'quadOut')
		end
	end
end