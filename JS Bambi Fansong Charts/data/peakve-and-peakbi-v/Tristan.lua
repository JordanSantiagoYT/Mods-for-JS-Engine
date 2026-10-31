local newJS = false

function onCreatePost()
	luaDebugMode = true
    addHaxeLibrary('Std')
    addHaxeLibrary('Note')
	addHaxeLibrary('Math')
    addHaxeLibrary('EKData')
    runHaxeCode([[
            tristan = new Character(300, 550, 'tristan', false);
            game.add(tristan);
            game.variables.set('tristan',tristan);
			tristan.alpha = 0;

            peakstan = new Character(-420, 480, 'peakstan', false);
            game.add(peakstan);
            game.variables.set('peakstan',peakstan);
    ]]);

	for i = 0, getProperty('unspawnNotes.length')-1 do
		--Check if the note is an Blammed Note
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Tristan Note' then
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
			setPropertyFromGroup('unspawnNotes', i, 'noMissAnimation', true)
		end
	end

	jsVersionSplit = stringSplit(jsVersion, '.')
	newJS = not (#jsVersionSplit < 1 or tonumber(jsVersionSplit[2]) < 51 and not stringEndsWith(jsVersionSplit[3], 'nightly1'))
end
function onBeatHit()
    runHaxeCode([[
	for (char in [tristan, peakstan])
		if (]]..curBeat..[[ % char.danceEveryNumBeats == 0 && char.animation.curAnim != null && !StringTools.startsWith(char.animation.curAnim.name, 'sing') && !char.stunned)
		{
				char.dance();
		}
    ]])
end
function opponentNoteHit(id, direction, noteType, isSustainNote)
	if noteType == 'Tristan Note' then
		runHaxeCode([[
			var animToPlay:String = game.singAnimations[Std.int(Math.abs(]]..direction..[[))];
			if (tristan.alpha > 0) {
				tristan.playAnim(animToPlay, true);
				tristan.holdTimer = 0;
			}
			else if (peakstan.alpha > 0) {
				peakstan.playAnim(animToPlay, true);
				peakstan.holdTimer = 0;
			}
		]])
	end
end

function onUpdatePost(elapsed)
	if not newJS then
		runHaxeCode([[
		for (char in [tristan, peakstan])
				if(char.holdTimer > Conductor.stepCrochet * (0.0011 / FlxG.sound.music.pitch) * char.singDuration && StringTools.startsWith(char.animation.curAnim.name, 'sing') && !StringTools.endsWith(char.animation.curAnim.name, 'miss')) {
				char.dance();
			} else char.holdTimer += ]]..elapsed..[[;
		]])
	end
end