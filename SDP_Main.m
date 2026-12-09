%% SDP: aMAZE Math - Lorenz and Calvin - Group H1 - FUND ENGR 1181.01
clear;
clc;
close all;

blank_sprite                 = 1;
player_sprite                = 64;
exit_sprite                  = 195;
wall_top_left_corner_sprite  = 433;
wall_top_middle_sprite       = 434;
wall_top_right_corner_sprite = 435;
wall_mid_left_corner_sprite  = 465;
wall_mid_middle_sprite       = 466;
wall_mid_right_corner_sprite = 467;
wall_bot_left_corner_sprite  = 497;
wall_bot_middle_sprite       = 498;
wall_bot_right_corner_sprite = 499;
y_key_sprite                 = 753;
b_key_sprite                 = 754;
r_key_sprite                 = 755;
tile = 17;
normalTile = 17;
iceTile = 1156; 
% Stores the arithmetic questions and their corresponding correct answers
% for the player to solve.
questionBank = struct('prompt', {"What is 2 + 3? ", "What is 7 - 4? ", "What is 3 * 2? ", "What is 8 / 2? ", "What is 5 - 10? ", "What is 1 + 1? ", "What is 7 * 7? ", "What is 100/10? ", "What is 2/5 - 1/2? ", "What is 39 + 137? "}, ...
    'answer', {5, 3, 6, 4, -5, 2, 49, 10, -1/10, 176});
gameStatus = "offline";
game_scene = simpleGameEngine('color_pack.png',16,16,5,[102,106,109]);stepNumber = 1;
Sound_setup
playAgain = true;
while playAgain
    backgorund_list
    pick_scene
    Title_map
    titleMusic.StopFcn = '';
    stop(titleMusic)
    Pause_screen
    start_timer
    play(mainMusic)
    xrayStart = tic;
% Variables used to track, calculate, and display the accuracy which the
% player has in solving the arithmetic problems in the game.
numCorrect = 0;
numAttempts = 0;
% Track which foreground objects (Keys or exit) the player has already
% collected.
yKeyCollected_1 = false;
yKeyCollected_2 = false;
bKeyCollected_1 = false;
bKeyCollected_2 = false;
rKeyCollected_1 = false;
rKeyCollected_2 = false;
exitCollected = false;






xrayActive = false;
ghostActive = false;
iceActive = false;
tile = normalTile;
gameClock = tic;
hookCharges = 0;
blindActive = false;
invertActive = false;
% Creates the game scene by using the referenced 'retro_pack.png' file to
% source the sprites used in our game. It also sets the size, zoom, and
% background color of the game scene.
% Builds the maze layout using sprite IDs.
% This becomes the static background of our game.
world = [blank_sprite blank_sprite blank_sprite wall_bot_middle_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite;
         blank_sprite wall_bot_middle_sprite wall_bot_right_corner_sprite blank_sprite wall_bot_left_corner_sprite wall_bot_middle_sprite blank_sprite blank_sprite blank_sprite blank_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_bot_middle_sprite blank_sprite;
         wall_mid_right_corner_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite wall_mid_left_corner_sprite blank_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite wall_mid_left_corner_sprite;
         wall_mid_right_corner_sprite blank_sprite wall_top_left_corner_sprite blank_sprite wall_top_right_corner_sprite blank_sprite wall_mid_left_corner_sprite blank_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_top_left_corner_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_right_corner_sprite blank_sprite wall_top_left_corner_sprite blank_sprite wall_top_right_corner_sprite blank_sprite wall_mid_left_corner_sprite;
         wall_mid_right_corner_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite wall_mid_left_corner_sprite blank_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_mid_left_corner_sprite blank_sprite blank_sprite blank_sprite blank_sprite wall_mid_left_corner_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_mid_left_corner_sprite;
         wall_mid_right_corner_sprite blank_sprite wall_bot_left_corner_sprite blank_sprite wall_bot_right_corner_sprite blank_sprite wall_bot_left_corner_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_top_left_corner_sprite blank_sprite wall_top_right_corner_sprite wall_bot_middle_sprite wall_bot_middle_sprite wall_bot_right_corner_sprite blank_sprite wall_bot_left_corner_sprite wall_bot_middle_sprite wall_bot_right_corner_sprite blank_sprite wall_mid_left_corner_sprite;
         wall_mid_right_corner_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite wall_mid_left_corner_sprite;
         blank_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_right_corner_sprite blank_sprite wall_top_left_corner_sprite blank_sprite wall_top_right_corner_sprite blank_sprite wall_bot_left_corner_sprite blank_sprite wall_bot_right_corner_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_right_corner_sprite blank_sprite wall_top_left_corner_sprite wall_top_middle_sprite wall_top_right_corner_sprite blank_sprite wall_mid_left_corner_sprite;
         blank_sprite blank_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_mid_left_corner_sprite blank_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_mid_left_corner_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_mid_left_corner_sprite;
         blank_sprite blank_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_bot_left_corner_sprite blank_sprite wall_bot_right_corner_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_mid_left_corner_sprite blank_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_mid_left_corner_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite wall_mid_left_corner_sprite;
         blank_sprite blank_sprite blank_sprite wall_mid_right_corner_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite blank_sprite wall_mid_left_corner_sprite;
         blank_sprite blank_sprite blank_sprite blank_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite wall_top_middle_sprite blank_sprite];
% Copies the world to the background so collectible items can be removed
% later.
background = world;
[num_rows,num_cols] = size(background);
% Foreground contains the moving objects: the player, keys, and exit
% sprites.
foreground = blank_sprite * ones(size(background));
% Starting row and column positions for the player and collectible sprites.
player_row = 7;
player_col = 11;
exit_row = 2;
exit_col = 4;
y_key_row_1 = 9;
y_key_col_1 = 7;
y_key_row_2 = 9;
y_key_col_2 = 18;
b_key_row_1 = 5;
b_key_col_1 = 18;
b_key_row_2 = 9;
b_key_col_2 = 13;
r_key_row_1 = 5;
r_key_col_1 = 13;
r_key_row_2 = 5;
r_key_col_2 = 4;
keySpots = [y_key_row_1 y_key_col_1;
    y_key_row_2 y_key_col_2;
    b_key_row_1 b_key_col_1;
    b_key_row_2 b_key_col_2;
    r_key_row_1 r_key_col_1;
    r_key_row_2 r_key_col_2];
% Places the interactive sprites on the foreground layer.
foreground(:,:) = blank_sprite;
foreground(exit_row,exit_col) = exit_sprite;
foreground(y_key_row_1,y_key_col_1) = y_key_sprite;
foreground(y_key_row_2,y_key_col_2) = y_key_sprite;
foreground(b_key_row_1,b_key_col_1) = b_key_sprite;
foreground(b_key_row_2,b_key_col_2) = b_key_sprite;
foreground(r_key_row_1,r_key_col_1) = r_key_sprite;
foreground(r_key_row_2,r_key_col_2) = r_key_sprite;
foreground(player_row,player_col) = player_sprite;
% The main game loop.
% Each iteration reads the keyboard input, updates the player position
% based on the keyboard input, checks for collisions, and redraws the scene
% to update it.
walkable = [blank_sprite y_key_sprite b_key_sprite r_key_sprite];
insideMaze = false(size(background));
insideMaze(3:7, 2:4) = true;
insideMaze(3:11, 5:6) = true;
insideMaze(7:11, 7:10) = true;
insideMaze(3:11, 11:20) = true;
lastStep = tic;
stepGap = 0.10;
   
if gameStatus == "online"
    visionRadius = 1;
    shownForeground = foreground;
    floorSpots = (background == blank_sprite) & (foreground == blank_sprite);
    shownForeground(floorSpots) = tile;
    
    [visibleBackground, visibleForeground] = visionObscured(background, shownForeground, player_row, player_col, visionRadius, blank_sprite, player_sprite);
    drawScene(game_scene, visibleBackground, visibleForeground)
    
end
    for move = 1:1000
    key = getKeyboardInput(game_scene);
    old_row = player_row;
    old_col = player_col;
    candidate_row = player_row;
    candidate_col = player_col;
    if invertActive
        if strcmp(key,'w'),      key = 's';
        elseif strcmp(key,'s'),  key = 'w';
        elseif strcmp(key,'a'),  key = 'd';
        elseif strcmp(key,'d'),  key = 'a';
        end
    end
    if strcmp(key,'w')
        
        candidate_row = player_row - 1;
    elseif strcmp(key,'s')
        candidate_row = player_row + 1;
    elseif strcmp(key,'a')
        candidate_col = player_col - 1;
    elseif strcmp(key,'d')
        candidate_col = player_col + 1;
    end
    if strcmp(key, 'p')
        disp("Pressed h to open Game Index")
        pause(mainMusic)
        PauseMusic.StopFcn = @(src, ~) play(src); 
        play(PauseMusic)
        tx.Visible = "off";
        pauseStart = tic;
        boss.StopFcn = '';
        stop(boss)
        
        set(pause_text, "Visible", "on");
        blinkTimer = timer("ExecutionMode", "fixedRate", "Period", 0.5, ...
            "TimerFcn", @(~,~) blinkText(pause_text(1)));
        start(blinkTimer);
        nearLoud.StopFcn = '';
        nearQuiet.StopFcn = '';
        stop(nearLoud)
        stop(nearQuiet)
        
        
       
        pick_scene
        drawScene(game_scene, pause_bg, pause_fg);
        screen_bg = pause_bg;
        screen_fg = pause_fg;
        start_clouds
        stop(t);
        key = getKeyboardInput(game_scene);

       
        while ~strcmp(key, 'p')
            if strcmp(key, 'h')
            
                guideFig = figure('Name', 'Power-ups: scroll to zoom, double-click to reset', ...
                    'NumberTitle', 'off', 'MenuBar', 'none', 'ToolBar', 'figure', ...
                    'Color', [0.1 0.1 0.1], 'WindowState', 'maximized');
                tiledlayout(2, 2, 'TileSpacing', 'none', 'Padding', 'none');
                for guidePage = 1:3
                    nexttile
                    image(imread("PowerUps" + guidePage + ".png"));
                    axis image off
                end
                zoom on
                waitfor(guideFig);
            end
            
            key = getKeyboardInput(game_scene);
        end
        set(pause_text, "Visible", "off");
        game_scene.background_color = [102 106 109]; 
        stop(blinkTimer);
        delete(blinkTimer);
        stop_clouds
        tx.Visible = "on";
        PauseMusic.StopFcn = '';
        stop(PauseMusic)
        resume(mainMusic)
        nearLoud.StopFcn  = @(src, ~) play(src);
        nearQuiet.StopFcn = @(src, ~) play(src);
        start(t);
        pausedFor = toc(pauseStart);
        if xrayActive,  xrayEndTime  = xrayEndTime  + pausedFor; end
        if ghostActive, ghostEndTime = ghostEndTime + pausedFor; end
        if blindActive, blindEndTime = blindEndTime + pausedFor; end
        if invertActive, invertEndTime = invertEndTime + pausedFor; end
    end
    if strcmp(key, 'g') && hookCharges > 0
        shownForeground = foreground;
        floorSpots = (background == blank_sprite) & (foreground == blank_sprite);
        shownForeground(floorSpots) = tile;
        [aimBackground, aimForeground] = visionObscured(background, shownForeground, player_row, player_col, max(num_rows, num_cols), blank_sprite, player_sprite);
        drawScene(game_scene, aimBackground, aimForeground)
        
        [clickRow, clickCol] = getMouseInput(game_scene);
        inMap = clickRow >= 1 && clickRow <= num_rows && clickCol >= 1 && clickCol <= num_cols;
        validTarget = inMap ...
            && insideMaze(clickRow, clickCol) ...
            && Collisions(background, clickRow, clickCol, walkable) ...
            && ~(clickRow == player_row && clickCol == player_col);
        if validTarget
            hookCharges = hookCharges - 1;
            play(grab)
            if player_row == exit_row && player_col == exit_col && ~exitCollected
                foreground(player_row,player_col) = exit_sprite;
            else
                foreground(player_row,player_col) = blank_sprite;
            end
            % pull one cell at a time toward the click
            while player_row ~= clickRow || player_col ~= clickCol
                player_row = player_row + sign(clickRow - player_row);
                player_col = player_col + sign(clickCol - player_col);
                shownForeground = foreground;
                floorSpots = (background == blank_sprite) & (foreground == blank_sprite);
                shownForeground(floorSpots) = tile;
                [visibleBackground, visibleForeground] = visionObscured(background, shownForeground, player_row, player_col, visionRadius, blank_sprite, player_sprite);
                drawScene(game_scene, visibleBackground, visibleForeground)
                pause(0.05)
            end
            candidate_row = player_row;      % stops the normal movement code
            candidate_col = player_col;      % from snapping the player back
        end
    end
    canGhost = ghostActive && candidate_row >= 1 && candidate_row <= size(insideMaze,1) && candidate_col >= 1 && candidate_col <= size(insideMaze,2) && insideMaze(candidate_row, candidate_col);
    if Collisions(background, candidate_row, candidate_col, walkable) || canGhost
       if candidate_row ~= player_row || candidate_col ~= player_col
           if toc(lastStep) > stepGap
               stop(footsteps(stepNumber))
               play(footsteps(stepNumber))
               stepNumber = 3 - stepNumber;
               lastStep = tic;
           end
       end
       step_row = candidate_row - player_row;      % direction of this move
       step_col = candidate_col - player_col;
       player_row = candidate_row;
       player_col = candidate_col;
       if iceActive && (step_row ~= 0 || step_col ~= 0)
           slide_row = player_row + step_row;      % the cell one step further
           slide_col = player_col + step_col;
           if slide_row >= 1 && slide_row <= num_rows && slide_col >= 1 && slide_col <= num_cols ...
                   && Collisions(background, slide_row, slide_col, walkable)
               player_row = slide_row;
               player_col = slide_col;
           end
       end
   end
   dist = Inf;     
   if ~yKeyCollected_1
       dist = min(dist, max(abs(player_row - y_key_row_1), abs(player_col - y_key_col_1)));
   end
   if ~yKeyCollected_2
       dist = min(dist, max(abs(player_row - y_key_row_2), abs(player_col - y_key_col_2)));
   end
   if ~bKeyCollected_1
       dist = min(dist, max(abs(player_row - b_key_row_1), abs(player_col - b_key_col_1)));
   end
   if ~bKeyCollected_2
       dist = min(dist, max(abs(player_row - b_key_row_2), abs(player_col - b_key_col_2)));
   end
   if ~rKeyCollected_1
       dist = min(dist, max(abs(player_row - r_key_row_1), abs(player_col - r_key_col_1)));
   end
   if ~rKeyCollected_2
       dist = min(dist, max(abs(player_row - r_key_row_2), abs(player_col - r_key_col_2)));
   end             
   if dist <= 1                              
       if ~isplaying(nearLoud)
           nearQuiet.StopFcn = '';
           stop(nearQuiet)
           nearQuiet.StopFcn = @(src, ~) play(src);
           play(nearLoud)
       end
   elseif dist <= 2                          % far: quiet and slow
       if ~isplaying(nearQuiet)
           nearLoud.StopFcn = '';
           stop(nearLoud)
           nearLoud.StopFcn = @(src, ~) play(src);
           play(nearQuiet)
       end
   else                                      % out of range: silence
       nearLoud.StopFcn = '';
       nearQuiet.StopFcn = '';
       stop(nearLoud)
       stop(nearQuiet)
       nearLoud.StopFcn = @(src, ~) play(src);
       nearQuiet.StopFcn = @(src, ~) play(src);
   end
    % If condition for collecting the yellow key sprite (1 of 2) by
    % solving one random math question.
    if player_row == y_key_row_1 && player_col == y_key_col_1 && ~yKeyCollected_1
        [~,tries] = askRandomQuestion(questionBank);
        numAttempts = numAttempts + tries;
        numCorrect = numCorrect + 1;
        showAccuracy(numCorrect, numAttempts);
        Apply
        showAccuracy(numCorrect, numAttempts);
      
        background(y_key_row_1,y_key_col_1) = blank_sprite;
        yKeyCollected_1 = true;
    end
    % If condition for collecting the yellow key sprite (2 of 2) by
    % solving one random math question.
    if player_row == y_key_row_2 && player_col == y_key_col_2 && ~yKeyCollected_2
        [~,tries] = askRandomQuestion(questionBank);
        numAttempts = numAttempts + tries;
        numCorrect = numCorrect + 1;
        showAccuracy(numCorrect, numAttempts);
        Apply
        background(y_key_row_2,y_key_col_2) = blank_sprite;
        yKeyCollected_2 = true;
    end
    % If condition for collecting the blue key sprite (1 of 2) by solving 
    % one random math question.
    if player_row == b_key_row_1 && player_col == b_key_col_1 && ~bKeyCollected_1
        [~,tries] = askRandomQuestion(questionBank);
        numAttempts = numAttempts + tries;
        numCorrect = numCorrect + 1;
        showAccuracy(numCorrect, numAttempts);
        Apply
        background(b_key_row_1,b_key_col_1) = blank_sprite;
        bKeyCollected_1 = true;
    end
    % If condition for collecting the blue key sprite (2 of 2) by solving 
    % one random math question.
    if player_row == b_key_row_2 && player_col == b_key_col_2 && ~bKeyCollected_2
        [~,tries] = askRandomQuestion(questionBank);
        numAttempts = numAttempts + tries;
        numCorrect = numCorrect + 1;
        showAccuracy(numCorrect, numAttempts);
        Apply
        background(b_key_row_2,b_key_col_2) = blank_sprite;
        bKeyCollected_2 = true;
    end
    % If condition for collecting the red key sprite (1 of 2) by solving
    % one random math question.
    if player_row == r_key_row_1 && player_col == r_key_col_1 && ~rKeyCollected_1
        [~,tries] = askRandomQuestion(questionBank);
        numAttempts = numAttempts + tries;
        numCorrect = numCorrect + 1;
        showAccuracy(numCorrect, numAttempts);
       
        Apply
        background(r_key_row_1,r_key_col_1) = blank_sprite;
        rKeyCollected_1 = true;
    end
    % If condition for collecting the red key sprite (2 of 2) by solving
    % one random math question.
    if player_row == r_key_row_2 && player_col == r_key_col_2 && ~rKeyCollected_2
        [~,tries] = askRandomQuestion(questionBank);
        numAttempts = numAttempts + tries;
        numCorrect = numCorrect + 1;
        showAccuracy(numCorrect, numAttempts);
        Apply
        background(r_key_row_2,r_key_col_2) = blank_sprite;
        rKeyCollected_2 = true;
    end
    % If condition for player interaction with the exit sprite where all
    % conditions met then the player has to answer three back-to-back math
    % questions to exit the maze. If those conditions are not met, then
    % player is reminded to collect the three keys first.
    if player_row == exit_row && player_col == exit_col && yKeyCollected_1 && yKeyCollected_2 && bKeyCollected_1 && bKeyCollected_2 && rKeyCollected_1 && rKeyCollected_2 && ~exitCollected
        tries = askThreeQuestions(questionBank);
        numAttempts = numAttempts + tries;
        numCorrect = numCorrect + 3;
        
        showAccuracy(numCorrect, numAttempts);
        background(exit_row,exit_col) = blank_sprite;
        exitCollected = true;

        mainMusic.StopFcn = '';
        stop(mainMusic)
        Boss_screen





    elseif player_row == exit_row && player_col == exit_col && ~yKeyCollected_1 && ~yKeyCollected_2 && ~bKeyCollected_1 && ~bKeyCollected_2 && ~rKeyCollected_1 && ~rKeyCollected_2
        disp("Collect all the keys first.")
    end
    
    % Restores the previous player cell to a blank sprite, the new cell to
    % represent the current position of the player sprite, and updates all
    % elements of the scene.
    if old_row == exit_row && old_col == exit_col && ~exitCollected
        foreground(old_row,old_col) = exit_sprite;
    else
        foreground(old_row,old_col) = blank_sprite;
    end
    
    % Sets the the player's visible area to a 3-by-3 square and calls the
    % visionObscured function.
    
    
    % Updates all the sprite elements of the scene.
    if exitCollected
        break
    end
    shownForeground = foreground;
    floorSpots = (background == blank_sprite) & (foreground == blank_sprite);
    shownForeground(floorSpots) = tile;
    if xrayActive && toc(gameClock) > xrayEndTime
        visionRadius = visionRadius - 10;
        xrayActive = false;
    end
    if blindActive && toc(gameClock) > blindEndTime
       visionRadius = visionRadius + 10;
       blindActive = false;
    end
    if ghostActive && toc(gameClock) > ghostEndTime && any(background(player_row, player_col) == walkable)
        ghostActive = false;
    end
    if invertActive && toc(gameClock) > invertEndTime
        invertActive = false;
    end
    
    [visibleBackground, visibleForeground] = visionObscured(background, shownForeground, player_row, player_col, visionRadius, blank_sprite, player_sprite);
    drawScene(game_scene, visibleBackground, visibleForeground)
    
    end
   
   
    boss.StopFcn = '';
    stop(boss)
    Game_end
    
    key = getKeyboardInput(game_scene);
    while ~strcmp(key, 'r') && ~strcmp(key, 'escape')
        key = getKeyboardInput(game_scene);  
        
    end
    delete(time_text);
    stop_clouds
    EndMusic.StopFcn = '';
    stop(EndMusic)
    if strcmp(key, 'escape')
        playAgain = false; 
    end                       
end
