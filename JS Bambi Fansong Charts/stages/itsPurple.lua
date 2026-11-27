function onCreate()
	setProperty('dad.healthColorArray', {131, 23, 255})
	setProperty('boyfriend.healthColorArray', {157, 71, 255})
end

function onCreatePost()
	makeLuaSprite('bg', 'teogBG/SmallNoise', -840, -1160);
	setLuaSpriteScrollFactor('bg', 0.15, 0.15);
	scaleObject('bg', 48, 48)
	setProperty('bg.alpha', 1)
	addLuaSprite('bg', false);

    	doTweenColor('dadColorTween', 'dad', '0xff8317ff', 0.01, 'quadInOut')
    	doTweenColor('bfColorTween', 'boyfriend', '0xff9d47ff', 0.01, 'quadInOut')
	runHaxeCode([[
		game.iconP2.changeIcon('bambi-purple');
		game.iconP1.changeIcon('bf-purple');
	]])

	setSpriteShader("bg", "PurpleFlow")
end
function onUpdate(elapsed)
	setShaderFloat('bg', 'iTime', getSongPosition()/800)
end