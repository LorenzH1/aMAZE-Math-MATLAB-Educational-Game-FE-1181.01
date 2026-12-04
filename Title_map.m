
disp("Welcome to aMAZE Math - Created by Lorenz H. & Calvin T.");
disp("The goal of our game is to navigate the player through this maze to collect keys which will unlock the exit (stairs) to complete the game.");
disp("As you play, try to complete the game in the least amount of time with the best accuracy to show your math and maze problem solving skills!");
disp("To collect the keys and to exit the maze, an assortment of math problems must be answered correctly in the Command Window when prompted to.");
disp("When you answer a question correctly, not only do you claim the key, but you will also be rewarded with a random power up that can either help or prolong the amount of time it takes to complete the game (they are also really fun!)");
disp("Information on the power up that you recieve can be found in the Command Window");
disp("To move the player, use wasd keys on the keyboard.");
disp("If you need to take a break from playing, press 'p' to bring up the pause screen and the timer will be momentarily paused.");
disp("When you complete the game and wish to play again, press 'r' to replay the game.")
disp("Hopefully our game will help you find math aMAZing just as much as we do!");


play(titleMusic)
blank_sprite = 1;
player_sprite = 64;
exit_sprite = 195;

wall_top_left_corner_sprite = 433;
wall_top_middle_sprite = 434;
wall_top_right_corner_sprite = 435;
wall_mid_left_corner_sprite = 465;
wall_mid_middle_sprite = 466;
wall_mid_right_corner_sprite = 467;
wall_bot_left_corner_sprite = 497;
wall_bot_middle_sprite = 498;
wall_bot_right_corner_sprite = 499;
wall_left_sprite = 465;
wall_right_sprite = 467;
blue_block_sprite = 169;
blue_side_sprite = 173;
blue_part = 174;
red_part = 391;
red_side = 456;
red_k = 394;
bl = blue_block_sprite;
bs = blue_side_sprite;
bp = blue_part;
cobble = 20;


title_map = ones(12, 21);

title_map(1, :) = wall_top_middle_sprite;
title_map(12, :) = wall_bot_middle_sprite;
title_map(:, 1) = wall_left_sprite;
title_map(:, 21) = wall_right_sprite;
title_map(1,1) = wall_top_left_corner_sprite;
title_map(1,21) = wall_top_right_corner_sprite;
title_map(12,1) = wall_bot_left_corner_sprite;
title_map(12,21) = wall_bot_right_corner_sprite;
title_map(7, :) = cobble;
title_map(1:4, 5) = bl;
title_map(1:4, 6) = bs;
title_map(1:4, 4) = bs;
title_map(5,3:7) = bp;
title_map(9,3:7) = bp;
title_map(6:8, 8) = bp;
title_map(6:8, 2) = bp;
title_map(3:12, 17) = red_part;
title_map(3:12, 18) = red_side;
title_map(3:12, 19) = red_part;
title_map(5:9, 16) = red_part;
title_map(4,13:15) = red_side;
title_map(10,13:15) = red_k;
title_map(5,13:15) = red_k;
title_map(9,13:15) = red_side;
title_map(5, 14) = red_part;
title_map(9, 14) = red_part;
title_map(6, 15) = red_k;
title_map(8, 15) = red_side;

pause_screen = ones(12, 21);
pick_scene
drawScene(game_scene, pause_bg, title_map)
screen_bg = pause_bg;
screen_fg = title_map;
start_clouds
txtHandle1 = text(260, 850, 'Press anywhere', 'Color', 'cyan', 'FontSize', 10, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
txtHandle2 = text(555, 850, 'to continue', 'Color', 'cyan', 'FontSize', 10, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
titleHandle = text(345, 790, 'aMAZE Math', ...
    'Color', [1.0, 0.9, 0.0], ...    
    'FontSize', 20, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
shadowHandle1 = text(347, 788, 'aMAZE Math', ...
    'Color', [0.05, 0.05, 0.05], ...  
    'FontSize', 20, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
shadowHandle2 = text(349, 788, 'aMAZE Math', ...
    'Color', [0.005, 0.005, 0.005], ...  
    'FontSize', 20, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');

blink_active = true;
step_count = 0;
startTime = tic; 
while blink_active && toc(startTime) < 5
    step_count = step_count + 1;
    if mod(step_count, 2) == 0
        set(txtHandle1, 'color',[1, 0.4, 0.4],'Visible', 'on');
        set(txtHandle2, 'color',[1, 0.4, 0.4],'Visible', 'on');
    else
        set(txtHandle1, 'color', 'cyan','Visible','on');
        set(txtHandle2, 'color','cyan','Visible', 'on');
    end
    pause(0.6);
end
set(txtHandle1, 'Visible', 'on', 'Color', 'cyan');
set(txtHandle2, 'Visible', 'on', 'Color', [1, 0.4, 0.4]); 
drawnow;

waiting_for_click = true;
while waiting_for_click
    [row, col, button] = getMouseInput(game_scene); 
    if ~isempty(button) || ~isempty(row)
        waiting_for_click = false; 
        pause(0.3)
        play(clickSound)
        gameStatus = "online";
        delete(txtHandle1);
        delete(txtHandle2);
        delete(titleHandle);
        delete(shadowHandle1);
        delete(shadowHandle2);
    end
end
stop_clouds