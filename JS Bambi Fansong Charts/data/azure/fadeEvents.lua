function onCreatePost()
	makeLuaSprite('sunset','sky_sunset',-680,-130)
	addLuaSprite('sunset',false)
	setLuaSpriteScrollFactor('sunset', 0.1, 0.1)
	setProperty('sunset.alpha', 1)
	setObjectOrder('sunset', 4)

	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaSprite('davebg','davebg',-320,-300)
	addLuaSprite('davebg',false)
	setProperty('davebg.alpha', 0)
	setObjectOrder('davebg', getObjectOrder('gfGroup') - 1)

	makeLuaText('Credits', "Azure\n\nSong by kubixdaboi424\n\nChart by Jordan Santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	tweenColors('0xffff8fb2')
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 6, 'linear')
end

function onStepHit()
	if curStep == 256 then
		setProperty('flash.alpha', 0)
		doTweenY('creditTween', 'Credits', 260, (240/curBpm), 'expoOut')
	end
	if curStep == 304 then
		doTweenY('creditTween', 'Credits', -420, (240/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (240/curBpm), 'linear')
	end
	if curStep == 1020 then
		setObjectCamera('flash', 'camGame')
		setProperty('flash.alpha', 1)
	end
	if curStep == 1024 or curStep == 1312 then
		cameraFlash('camGame', 'ffffff', 1.5)
		setProperty('flash.alpha', 0)
	end
	if curStep == 1280 then
		setObjectCamera('flash', 'camOther')
		setProperty('flash.alpha', 1)
	end
	if curStep == 1311 then
		tweenColors('0xffffffff')
		setProperty('davebg.alpha', 1)
	end
	if curStep == 1312 then setProperty('ytWatermark.alpha', 0) end
	if curStep == 1824 then
		cameraFlash('camGame', 'ffffff', 1.5)
		tweenColors('0xffff8fb2')
		setProperty('davebg.alpha', 0)
		setProperty('ytWatermark.alpha', 0.5)
	end
	if curStep == 2080 then
		cameraFlash('camGame', 'ffffff', 2)
	end
	if curStep == 2336 then
		cameraFlash('camOther', 'ffffff', (240/curBpm))
		setProperty('flash.alpha', 1)
	end
end

function tweenColors(color)
	doTweenColor('MoldyGH', 'whatsup', color, 0.001, 'linear')
	doTweenColor('h', 'thehills', color, 0.001, 'linear')
	doTweenColor('g', 'gates', color, 0.001, 'linear')
	doTweenColor('grpun', 'ground', color, 0.001, 'linear')
   	doTweenColor('boyfriendColorTween', 'boyfriendGroup', color, 0.001, 'linear')
    	doTweenColor('dadColorTween', 'dadGroup', color, 0.001, 'linear')
    	doTweenColor('gfColorTween', 'gfGroup',color, 0.001, 'linear')
end