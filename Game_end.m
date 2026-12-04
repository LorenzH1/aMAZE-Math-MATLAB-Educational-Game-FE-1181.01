play(EndMusic)
stop(t)
finalTime = tx.UserData;
finalText = sprintf("%02d:%02d", floor(finalTime/60), mod(finalTime, 60));
disp("finalTime " + finalText)

time_text = text(345, 790, "Time: " + finalText, ...
    'Color', [1.0, 0.9, 0.0], ...
    'FontSize', 20, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');

delete(tx);
game_end = ones(12, 21);
game_end(1, :) = wall_top_middle_sprite;
game_end(12, :) = wall_bot_middle_sprite;
game_end(:, 1) = wall_left_sprite;
game_end(:, 21) = wall_right_sprite;
game_end(1,1) = wall_top_left_corner_sprite;
game_end(1,21) = wall_top_right_corner_sprite;
game_end(12,1) = wall_bot_left_corner_sprite;
game_end(12,21) = wall_bot_right_corner_sprite;
pause_screen(7, :) = cobble;
game_end(7, :) = cobble;

game_end(6,15) = player_sprite;
game_end(6,14) = 309;
game_end(6,13) = 243;
game_end(6,12) = 275;
game_end(6,11) = 309;
game_end(6,10) = 243;
game_end(6,9) = 275;

pick_scene
drawScene(game_scene, pause_bg, game_end);
screen_bg = pause_bg;
screen_fg = game_end;
start_clouds
