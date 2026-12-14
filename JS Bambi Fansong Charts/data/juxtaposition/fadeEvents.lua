function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Juxtaposition\n\nSong by TTOT923\n\nChart by Jordan Santiago\n\nOpponent Sprites by Enzo Polis", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 16, 'linear')
end

function onStepHit()
	if curStep == 384 then
		setProperty('flash.alpha', 0)
		doTweenY('creditTween', 'Credits', 260, (480/curBpm), 'expoOut')
	end
	if curStep == 448 then
		doTweenY('creditTween', 'Credits', -420, (480/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (480/curBpm), 'linear')
	end
	if curStep == 832 then
		doTweenAlpha('whoa', 'flash', 0.7, (720/curBpm))
	end
	if curStep == 880 then
		doTweenAlpha('whoa2', 'flash', 0.0, (240/curBpm))
	end
	if curStep == 1408 then
		doTweenAlpha('talkSection', 'flash', 0.5, (120/curBpm))
	end
	if curStep == 1664 then
		doTweenAlpha('talkSectionEnd', 'flash', 0, (120/curBpm))
	end
	if curStep == 2944 then
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 24, 'linear')
	end
end