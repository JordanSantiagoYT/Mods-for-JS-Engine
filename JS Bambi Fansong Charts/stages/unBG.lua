function onCreate()
	makeLuaSprite('bg', 'Hyhpatronbe background', -2000, -800);
	setScrollFactor('bg', 0.2, 0.2);
	scaleObject('bg', 5, 5);
	addLuaSprite('bg', false);
	addGlitchEffect('bg', 2,5,0.1)
        setProperty('bg.antialiasing',false)

	makeLuaSprite('oppSprite', 'Japanese warrior', 800, -500);
	scaleObject('oppSprite', 1.75, 1.75);
	addLuaSprite('oppSprite', false);
	
	makeLuaSprite('plat', 'azureBG/ThanosGround', 900, 700);
	setLuaSpriteScrollFactor('plat', 1, 1);
	scaleObject('plat', 0.6, 0.6);
	setProperty('plat.color', getColorFromHex('ffff4a'))
	addLuaSprite('plat', false);

	setProperty('dad.healthColorArray', {255, 255, 0})
end