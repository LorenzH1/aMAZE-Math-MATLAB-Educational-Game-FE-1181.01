



wall_top_left_corner_sprite  = 433;
wall_top_middle_sprite       = 434;
wall_top_right_corner_sprite = 435;
wall_mid_left_corner_sprite  = 465;
wall_mid_middle_sprite       = 466;
wall_mid_right_corner_sprite = 467;
wall_bot_left_corner_sprite  = 497;
wall_bot_middle_sprite       = 498;
wall_bot_right_corner_sprite = 499;
wall_left_sprite = 465;
wall_right_sprite = 467;


white = 1025;
black = 1026;
brown = 1052;




blank_sprite = 1;
dirt2 = 2;
dirt3 = 3;
dirt4 = 4;
dirt5 = 5;
dirtbg = 1024;
cobble = 20;
tree = 36;


pause_screen = ones(12, 21);
pause_screen(8, :) = wall_top_middle_sprite;
pause_screen(12, :) = wall_bot_middle_sprite;
pause_screen(8:12, 1) = wall_left_sprite;
pause_screen(8:12, 21) = wall_right_sprite;
pause_screen(8,1) = wall_top_left_corner_sprite;
pause_screen(8,21) = wall_top_right_corner_sprite;
pause_screen(12,1) = wall_bot_left_corner_sprite;
pause_screen(12,21) = wall_bot_right_corner_sprite;
pause_screen(7, :) = cobble;
numTrees = randi([2 16]);                 % random amount, from 2 to 6
cols = randperm(21, numTrees);           % that many different columns
pause_screen(6, cols) = tree;

pause_fg = pause_screen;                
 

pause_text(1) = text(260, 850, 'Press p to continue', 'Color', 'cyan', 'FontSize', 10, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

set(pause_text, "Visible", "on"); 



    set(pause_text, "Visible", "off");   

   