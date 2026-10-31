local expungedColor = {'008300', 'FFFFFF', '004000'}

function onCreatePost()
	luaDebugMode = true
	makeLuaSprite('flash', '', 0, 0);
	makeGraphic('flash', 1280, 720, '000000')
	addLuaSprite('flash', true);
	setLuaSpriteScrollFactor('flash', 0, 0)
	setProperty('flash.scale.x', 2)
	setProperty('flash.scale.y', 2)
	setProperty('flash.alpha', 1)
	setObjectCamera('flash', 'camOther')

	makeLuaText('Credits', "Destruction [REDUX]\n\nSong by Riff71112\n\nChart by Jordan Santiago\n\nExpunged Sprites by Xaura404", 1250, 0, 720)
	setTextAlignment('Credits', 'Center')
	addLuaText('Credits')
	setTextSize('Credits', 36)
	setObjectCamera('Credits', 'camOther')
	setTextBorder('Credits', 3, '000000')

	local gch = getColorFromHex
	doMultiColors({gch(expungedColor[1]), getIconColor('dad')})
	--Iterate over all notes
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Expunged Sing' then
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
			setPropertyFromGroup('unspawnNotes', i, 'noMissAnimation', true)
			setPropertyFromGroup("unspawnNotes", i, "rgbShader", {
				r = gch(expungedColor[1]),
				g = gch(expungedColor[2]),
				b = gch(expungedColor[3])
			})
		end
	end

	setProperty('camZoomingDecay', 2.5)
	setProperty('ytWatermark.alpha', 0)
end

function onSongStart()
	doTweenAlpha('fadeIntro', 'flash', 0, (240/curBpm) * 8, 'linear')
end

function onStepHit()
	if curStep == 144 then
		setProperty('flash.alpha', 0)
		cameraFlash('camOther', 'ffffff', 0.7)
		doTweenY('creditTween', 'Credits', 260, (240/curBpm), 'expoOut')
	end
	if curStep == 192 then
		doTweenY('creditTween', 'Credits', -420, (240/curBpm), 'expoIn')
		doTweenAlpha('ytWatermarkIn', 'ytWatermark', 0.5, (240/curBpm), 'linear')
	end
	if curStep == 528 then
		cameraFlash('camOther', '000000', 1)
		addVCREffect('camHUD')
		addVCREffect('camGame')
	end
	if curStep == 624 then
		addBlockedGlitchEffect('camHUD')
		addBlockedGlitchEffect('camGame')
	end
	if curStep == 640 then
		doTweenAlpha('fade', 'flash', 1, (240/curBpm), 'expoIn')
	end
	if curStep == 656 then
		clearEffects('camHUD')
		clearEffects('camGame')
	end
	if curStep == 688 then
		doTweenAlpha('fadeAgain', 'flash', 0.5, (720/curBpm), 'expoOut')
	end
	if curStep == 768 then
		doTweenAlpha('fadeAgain2', 'flash', 0, (240/curBpm), 'quartOut')
	end
	if curStep == 976 then
		doTweenAlpha('fadeOutro', 'flash', 1, (240/curBpm) * 6, 'linear')
	end
end

function rgbToHex(array)
	return string.format('%.2x%.2x%.2x', array[1], array[2], array[3])
end

function getIconColor(chr)
	return getColorFromHex(rgbToHex(getProperty(chr .. ".healthColorArray")))
end

function doMultiColors(colors)
	colorTable = {}
	for i=1, #colors do
		table.insert(colorTable, colors[i])
	end
	colorTable = turnArrayIntoString(colorTable)
	runHaxeCode([[
		function splitColors(colors:Dynamic):Array<Int>
		{
			var arr = [];
			var steps = game.healthBarBG.height / colors.length;

			for (col in colors)
				for (i in 0...steps)
					arr.push(col);

			return arr;
		}

		//put your health bar colors here.
		var colorArr = ]]..colorTable..[[;

		game.healthBar.createGradientBar(splitColors(colorArr), []]..getIconColor('boyfriend')..[[], 1, 90);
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