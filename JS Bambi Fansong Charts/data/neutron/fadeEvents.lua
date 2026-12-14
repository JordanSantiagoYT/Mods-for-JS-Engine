function onCreatePost()
	luaDebugMode = true
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1, 1, '000000')
	addLuaSprite('flash', true);
	setScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 3840)
	setProperty('flash.scale.y', 2160)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camGame')

	makeLuaText('Credits', "Neutron\n\nSong by v.simpie\n\nChart by Jordan Santiago", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	setProperty('camZoomingDecay', 2.5)
	doMultiColors({'0xFFE86ACB', getIconColor('boyfriend')},{'0xFF496199', getIconColor('dad')})
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 4, 'linear')
end

function onStepHit()
	if curStep == 256 then
		cameraFlash('camOther', 'ffffff', 0.7)
		setProperty('camHUD.alpha', 1)
		setProperty('flash.alpha', 0)
		doTweenY('creditTween', 'Credits', 260, (240/curBpm), 'expoOut')
	end
	if curStep == 304 then
		doTweenY('creditTween', 'Credits', -420, (240/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (240/curBpm), 'linear')
	end
	if curStep == 1792 then
		setObjectCamera('flash', 'camOther')
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm), 'linear')
	end
end

function rgbToHex(array)
	return string.format('%.2x%.2x%.2x', array[1], array[2], array[3])
end

function getIconColor(chr)
	return getColorFromHex(rgbToHex(getProperty(chr .. ".healthColorArray")))
end

function doMultiColors(bfColors, opColors)
	colorTable = {}
	colorTableOp = {}
	for i=1, #bfColors do
		table.insert(colorTable, bfColors[i])
	end
	if opColors ~= nil then
		for i=1, #opColors do
			table.insert(colorTableOp, opColors[i])
		end
	end
	colorTable = turnArrayIntoString(colorTable)
	colorTableOp = turnArrayIntoString(colorTableOp)
	runHaxeCode([[
		function splitColors(colors:Dynamic):Array<Int>
		{
			var arr = [];
			var steps = game.healthBar.height / colors.length;

			for (col in colors)
				for (i in 0...steps)
					arr.push(col);

			return arr;
		}

		//put your health bar colors here.
		var colorArr = ]]..colorTable..[[;
		var opColorArr = ]]..colorTableOp..[[;

		game.healthBar.createGradientBar(splitColors(opColorArr), splitColors(colorArr), 1, 90);
		game.healthBar.updateBar();
	]])
end

--lua arrays use {}, haxe arrays use [], converts them to be used with hscript
function turnArrayIntoString(arr)
    local str = '['
    for i, v in ipairs(arr) do 
        str = str.."" .. v .. ""  -- Add quotes for strings
        if i < #arr then
            str = str .. ", "  -- Add commas between elements
        end
    end
    str = str..']'
    return str
end