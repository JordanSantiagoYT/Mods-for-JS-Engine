--credits to BFDI 26 for this code (i just edited it)

dadY = 0
function onCreatePost()
	dadY = getProperty('oppSprite.y')
end
function onUpdatePost(elapsed)
	setProperty('oppSprite.y', getProperty('oppSprite.y') + 2 * math.cos(curDecBeat / 32 * math.pi) * elapsed * 60 * playbackRate)
end