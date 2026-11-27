function onCreatePost()
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Egotistical\n\nSong by mooniemooni8166\n\nChart by Jordan Santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 40)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 14, 'linear')
end

function onStepHit()
	if curStep == 256 then
		setProperty('flash.alpha', 0)
		doTweenY('creditTween', 'Credits', 260, (240/curBpm), 'expoOut')
	end
	if curStep == 288 then
		doTweenY('creditTween', 'Credits', -420, (240/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (240/curBpm), 'linear')
	end
	if curStep == 1272 or curStep == 1784 then
		doTweenAlpha('fadeInThing', 'flash', 1, (60/curBpm), 'linear')
	end
	if curStep == 1276 or curStep == 1788 then
		doTweenAlpha('fadeInThing2', 'flash', 0, (60/curBpm), 'expoIn')
	end
	if curStep == 1920 then
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 8, 'linear')
	end
end