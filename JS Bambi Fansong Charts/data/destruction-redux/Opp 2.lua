local newJS = false

function onCreatePost()
    addHaxeLibrary('Std')
    addHaxeLibrary('Note')
	addHaxeLibrary('Math')
    addHaxeLibrary('EKData')
    runHaxeCode([[
            expunged = new Character(-150, 100, 'expunged-cheating', false);
            game.addBehindDad(expunged);
            game.variables.set('expunged',expunged);
		expunged.scale.set(0.9, 0.9);
    ]]);

	jsVersionSplit = stringSplit(jsVersion, '.')
	newJS = not (#jsVersionSplit < 1 or tonumber(jsVersionSplit[2]) < 51 and not stringEndsWith(jsVersionSplit[3], 'nightly1'))
end
function onBeatHit()
    runHaxeCode([[
	if (]]..curBeat..[[ % expunged.danceEveryNumBeats == 0 && expunged.animation.curAnim != null && !StringTools.startsWith(expunged.animation.curAnim.name, 'sing') && !expunged.stunned)
	{
			expunged.dance();
	}
    ]])
end
function opponentNoteHit(id, direction, noteType, isSustainNote)
	if noteType == 'Expunged Sing' then
		runHaxeCode([[
			var animToPlay:String = game.singAnimations[Std.int(Math.abs(]]..direction..[[))];
			expunged.playAnim(animToPlay, true);
			expunged.holdTimer = 0;
		]])
	end
end

function onUpdatePost(elapsed)
	if not newJS then
		runHaxeCode([[
			if(expunged.holdTimer > Conductor.stepCrochet * (0.0011 / FlxG.sound.music.pitch) * expunged.singDuration && StringTools.startsWith(expunged.animation.curAnim.name, 'sing') && !StringTools.endsWith(expunged.animation.curAnim.name, 'miss')) {
				expunged.dance();
			} else expunged.holdTimer += ]]..elapsed..[[;
		]])
	end
end