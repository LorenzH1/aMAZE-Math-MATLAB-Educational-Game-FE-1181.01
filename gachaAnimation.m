

figure(game_scene.my_figure);
drawnow

flashes = 6;
segment = round(3 * gacha.SampleRate);
gacha.StopFcn = @(src, ~) play(src, [1 segment]);
play(gacha, [1 segment]);

for i = 1:flashes

    if i < flashes
        icon = allIcons(randi(numel(allIcons)));   
    else
        
        icon = pu.icon;                           
    end
    

    shownForeground = foreground;
    floorSpots = (background == blank_sprite) & (foreground == blank_sprite);
    shownForeground(floorSpots) = tile;
    [visibleBackground, visibleForeground] = visionObscured(background, shownForeground, player_row, player_col, visionRadius, blank_sprite, icon);
    drawScene(game_scene, visibleBackground, visibleForeground)

    pause(0.1 + 0.1*i)      
end
gacha.StopFcn = '';
stop(gacha)
pause(0.5) 
play(wining)
