local newJS = false

function onCreatePost()
	luaDebugMode = true
    addHaxeLibrary('Std')
    addHaxeLibrary('Note')
	addHaxeLibrary('Math')
    runHaxeCode([[
        shag = new Character(game.dad.x - 200, game.dad.y + 20, 'blueshaggy', false);
        game.add(shag);
        game.variables.set('shag',shag);
		shag.scale.set(0.9, 0.9);

		bfB = new Character(game.boyfriend.x + 360, game.boyfriend.y + 40, 'bf-b', true);
		game.add(bfB);
		game.variables.set('bfB',bfB);
    ]]);

	jsVersionSplit = stringSplit(jsVersion, '.')
	newJS = not (#jsVersionSplit < 1 or tonumber(jsVersionSplit[2]) < 51 and not stringEndsWith(jsVersionSplit[3], 'nightly1'))

	for i = 0, getProperty('unspawnNotes.length')-1 do
		type = getPropertyFromGroup('unspawnNotes', i, 'noteType')
		--Check if the note is an Blammed Note
		if type == 'Player 2' then
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
			setPropertyFromGroup('unspawnNotes', i, 'noMissAnimation', true)
		end
	end
end

local function poseOf(direction)
	return 'game.singAnimations['..direction..']'
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
	if noteType == 'Player 2' or noteType == 'Both Players' then
		runHaxeCode([[
			var animToPlay:String = ]]..poseOf(direction)..[[;
			shag.playAnim(animToPlay, true);
			shag.holdTimer = 0;
		]])
	end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
	if noteType == 'Player 2' or noteType == 'Both Players' then
		runHaxeCode([[
			var animToPlay:String = ]]..poseOf(direction)..[[;
			bfB.playAnim(animToPlay, true);
			bfB.holdTimer = 0;
		]])
	end
end

function onBeatHit()
    runHaxeCode([[
		for (char in [shag, bfB])
			if (]]..curBeat..[[ % char.danceEveryNumBeats == 0 && char.animation.curAnim != null && !StringTools.startsWith(char.animation.curAnim.name, 'sing') && !char.stunned)
			{
				char.dance();
			}
    ]])
end

function onUpdatePost(elapsed)
		runHaxeCode([[
			for (char in [bfB])
				if(char.holdTimer > Conductor.stepCrochet * (0.0011 / FlxG.sound.music.pitch) * char.singDuration && StringTools.startsWith(char.animation.curAnim.name, 'sing') && !StringTools.endsWith(char.animation.curAnim.name, 'miss')) {
					char.dance();
				} else char.holdTimer += ]]..elapsed..[[;
		]])
end