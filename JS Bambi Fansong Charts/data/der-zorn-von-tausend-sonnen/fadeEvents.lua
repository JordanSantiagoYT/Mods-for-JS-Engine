function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Der Zorn Von Tausend Sonnen\n\nSong by Blokbrine\n\nChart by Jordan Santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 2, 'linear')
end

function onStepHit()
	if curStep == 256 then
		cameraFlash('camOther', 'ffffff', 0.5)
		doTweenY('creditTween', 'Credits', 260, (480/curBpm), 'expoOut')
	end
	if curStep == 320 then
		doTweenY('creditTween', 'Credits', -420, (480/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (480/curBpm), 'linear')
	end
	if curStep == 752 then
		for i=0, 7 do
			if i < 4 then
				noteTweenX('opStrumX'..i, i, -200, sectionTime(2), 'expoInOut')
			else noteTweenX('bfStrumBack'..i, i, 415 + (110 * (i%4)), sectionTime(2), 'expoInOut')
			end
		end
	end
	if curStep == 1020 then
		for i=0, 7 do
			if i < 4 then
				noteTweenX('oppStrumBack'..i, i, _G['defaultOpponentStrumX'..i], sectionTime(0.25), 'expoOut')
			else noteTweenX('bfStrumBack'..i, i, _G['defaultPlayerStrumX'..i-4], sectionTime(0.25), 'expoOut')
			end
		end
	end
	if curStep == 1312 then
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 2, 'linear')
	end
end

function sectionTime(sex)
	return (240/curBpm) * sex
end