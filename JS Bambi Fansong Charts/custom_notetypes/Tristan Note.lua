local noteColors = {'FF130F', 'FFFFFF', '800A08'}

function onCreatePost()
	local gch = getColorFromHex
	--Iterate over all notes
	for i = 0, getProperty('unspawnNotes.length')-1 do
		--Check if the note is an Blammed Note
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Tristan Note' then
			setPropertyFromGroup("unspawnNotes", i, "rgbShader", {
				r = gch(noteColors[1]),
				g = gch(noteColors[2]),
				b = gch(noteColors[3])
			})
		end
	end
end