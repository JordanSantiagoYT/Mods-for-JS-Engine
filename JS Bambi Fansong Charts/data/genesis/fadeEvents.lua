function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Genesis\n\nSong by Monroe14\n\nChart by Jordan Santiago", 1250, 0, 720)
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
	doTweenAlpha('fadeIn', 'flash', 0, (240/curBpm) * 7, 'linear')
end

canBop = false
bopSpeed = 16
bopInd = 8
function onStepHit()
	if curStep == 120 then
		doTweenAlpha('fadeLol', 'flash', 1, (110/curBpm), 'linear')
	end
	if curStep == 128 then
		cameraFlash('camOther', 'ffffff', 0.7)
		doTweenY('creditTween', 'Credits', 260, (480/curBpm), 'expoOut')
		setProperty('flash.alpha', 0)
	end
	if curStep == 128 or curStep == 384 or curStep == 1792 or curStep == 2048 then
		canBop = true
	end
	if curStep == 352 or curStep == 1408 or curStep == 2016 or curStep == 3072 then canBop = false end
	if curStep == 384 or curStep == 2048 then
		cameraFlash('camOther', 'ffffff', 0.7)
		bopSpeed = 32
		bopInd = 16
	end
	if curStep == 1152 then
		doTweenAlpha('fadeWhat', 'flash', 0.8, (240/curBpm), 'quadOut')
	end
	if curStep == 1168 then
		doTweenAlpha('fadeWhat', 'flash', 0, (240/curBpm), 'quadIn')
	end
	if curStep == 1408 then
		bopSpeed = 16
		bopInd = 8
		doTweenAlpha('okbyebf', 'boyfriend', 0, (240/curBpm) * 4)
	end
	if curStep == 1472 then
		doTweenAlpha('ohhibf', 'boyfriend', 1, (240/curBpm) * 4)
	end
	if curStep == 1776 then
		noteTweenX('opp0', 0, -200, 0.8, 'quartInOut')
		noteTweenX('opp1', 1, -200, 0.9, 'quartInOut')
		noteTweenX('opp2', 2, -200, 1.0, 'quartInOut')
		noteTweenX('opp3', 3, -200, 1.1, 'quartInOut')
		noteTweenX('bfStrumX', 4, 415, 1.3, 'expoOut')
		noteTweenX('bfStrumX1', 5, 525, 1.4, 'expoOut')
		noteTweenX('bfStrumX2', 6, 635, 1.5, 'expoOut')
		noteTweenX('bfStrumX3', 7, 745, 1.6, 'expoOut')
	end
	if curStep == 2040 or curStep == 3072 then
		noteTweenX('oppStrumBack0', 0, defaultOpponentStrumX0, 0.6, 'expoOut')
		noteTweenX('oppStrumBack1', 1, defaultOpponentStrumX1, 0.6, 'expoOut')
		noteTweenX('oppStrumBack2', 2, defaultOpponentStrumX2, 0.6, 'expoOut')
		noteTweenX('oppStrumBack3', 3, defaultOpponentStrumX3, 0.6, 'expoOut')
		noteTweenX('bfStrumBack0', 4, defaultPlayerStrumX0, 0.6, 'expoOut')
		noteTweenX('bfStrumBack1', 5, defaultPlayerStrumX1, 0.6, 'expoOut')
		noteTweenX('bfStrumBack2', 6, defaultPlayerStrumX2, 0.6, 'expoOut')
		noteTweenX('bfStrumBack3', 7, defaultPlayerStrumX3, 0.6, 'expoOut')
	end
	if curStep == 2560 then
		noteTweenX('oppStrumX0', 0, 415, 1.3, 'expoOut')
		noteTweenX('oppStrumX1', 1, 525, 1.4, 'expoOut')
		noteTweenX('oppStrumX2', 2, 635, 1.5, 'expoOut')
		noteTweenX('oppStrumX3', 3, 745, 1.6, 'expoOut')
		noteTweenX('bfStrumX', 4, 1400, 0.8, 'quartInOut')
		noteTweenX('bfStrumX1', 5, 1400, 0.9, 'quartInOut')
		noteTweenX('bfStrumX2', 6, 1400, 1.0, 'quartInOut')
		noteTweenX('bfStrumX3', 7, 1400, 1.1, 'quartInOut')
	end
	if curStep == 192 then
		doTweenY('creditTween', 'Credits', -420, (480/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (480/curBpm), 'linear')
	end
	if curStep == 2304 then
		doTweenAlpha('fadeOops', 'flash', 0.9, (240/curBpm) * 1.5, 'expoOut')
	end
	if curStep == 2336 then
		doTweenAlpha('fadeOops2', 'flash', 0, (240/curBpm) * 2, 'expoIn')
	end
	if curStep == 3840 then
		setObjectCamera('flash', 'camGame')
		setProperty('flash.alpha', 1)
	end
	if curStep == 3904 then
		setObjectCamera('flash', 'camOther')
		cameraFlash('camOther', 'ffffff', 0.7)
		setProperty('flash.alpha', 0)
		doTweenAlpha('fadeOut', 'flash', 1, (240/curBpm) * 32, 'linear')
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