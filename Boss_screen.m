
stop(t)                                  % the game timer waits while the player reads
bossGuide = figure('Name', 'Boss fight: scroll to zoom, close this window to start', ...
    'NumberTitle', 'off', 'MenuBar', 'none', 'ToolBar', 'figure', ...
    'Color', [0.1 0.1 0.1], 'WindowState', 'maximized');
image(imread('Bossi.png'));
axis image off
zoom on
waitfor(bossGuide);                      % waits here until the window is closed
start(t)    

if exist('bossTimer', 'var') && isvalid(bossTimer)
    stop(bossTimer);
    delete(bossTimer);
end
disp("pressed f then toggle mouse to aim, either pressed f again or left click to shoot fireball at the selected area ")

play(boss)
boss.StopFcn = @(src, ~) play(src);

arenaRows = num_rows;          % change these two numbers if you want a bigger arena
arenaCols = num_cols;


bossRows = 2:7;
bossCols = 4:18;



bgLegend = containers.Map( ...
    {'.','a','h','H','L','#','n','M','P','W','O'}, ...
    [1089 1090 1091 1092 1093 1025 1218 1222 1221 1123 1127]);


fgLegend = containers.Map( ...
    {'.','*','o','^','E','C','c','+','x','F','s'}, ...
    [blank_sprite 757 756 23 472 468 473 470 469 335 759]);


% ---- background art (21 columns x 12 rows) ----
bgArt = [ ...
    "n##HaaaHhhhhhHaaaH##n" ; ...   % row 1
    "##HaHhhh##n##hhhaaHn#" ; ...   % row 2
    "#H.ahh#n#####n#hhH.H#" ; ...   % row 3
    "H..ah#MP#####PM#ha..H" ; ...   % row 4
    "...ahn#PW###WP#nha..." ; ...   % row 5
    "L.Hah###n###n###ha..L" ; ...   % row 6
    "#O.ahh####n####hhaHO#" ; ...   % row 7
    "#nL..h###h#h###h..L##" ; ...   % row 8
    "n##LHh#hhh#hhh#hHL##n" ; ...   % row 9
    "###nLhhh.hhh.hhhL##n#" ; ...   % row 10
    "nnnnnnnnnnnnnnnnnnnnn" ; ...   % row 11
    "...aahhHHHHHHHhhaa..." ...   % row 12
    ];


fgArt = [ ...
    "....................." ; ...   % row 1
    "....................." ; ...   % row 2
    "....................." ; ...   % row 3
    "....................." ; ...   % row 4
    "....................." ; ...   % row 5
    "....................." ; ...   % row 6
    "....................." ; ...   % row 7
    "....................." ; ...   % row 8
    "....................." ; ...   % row 9
    "....................." ; ...   % row 10
    "....................." ; ...   % row 11
    "....................." ...   % row 12
    ];

% ---- body mask (X = counts as boss) ----
maskArt = [ ...
    "....................." ; ...   % row 1
    "........XXXXX........" ; ...   % row 2
    "......XXXXXXXXX......" ; ...   % row 3
    ".....XXXXXXXXXXX....." ; ...   % row 4
    ".....XXXXXXXXXXX....." ; ...   % row 5
    ".....XXXXXXXXXXX....." ; ...   % row 6
    "......XXXXXXXXX......" ; ...   % row 7
    "......XXX.X.XXX......" ; ...   % row 8
    "......X...X...X......" ; ...   % row 9
    "....................." ; ...   % row 10
    "....................." ; ...   % row 11
    "....................." ...   % row 12
    ];

% ---- build the matrices from the art ----
assert(numel(bgArt) == arenaRows && all(strlength(bgArt) == arenaCols), ...
    'Boss_design: the art must be %d rows x %d columns', arenaRows, arenaCols);



fallKeyActive  = false;
landedKeys     = false(arenaRows, arenaCols);
fallKeyRow     = 1;
fallKeyCol     = 1;
keysLeftToDrop = 100;  

bossBackground = zeros(arenaRows, arenaCols);
bossForeground = zeros(arenaRows, arenaCols);
bossMask       = false(arenaRows, arenaCols);
for row_i = 1:arenaRows
    bgRow   = char(bgArt(row_i));
    fgRow   = char(fgArt(row_i));
    maskRow = char(maskArt(row_i));
    for col_i = 1:arenaCols
        bossBackground(row_i, col_i) = bgLegend(bgRow(col_i));
        bossForeground(row_i, col_i) = fgLegend(fgRow(col_i));
        bossMask(row_i, col_i)       = (maskRow(col_i) == 'X');
    end
end



bossBackground(12, 1:21) = 1190; 

bossClock      = tic;
bobAmp         = 1;            % vertical bob amplitude (cells)
bobPeriod      = 1.6;          % vertical bob cycle time (seconds)
swayAmp        = 2;            % horizontal sway amplitude (cells)
swayPeriod     = 2.4;          % horizontal sway cycle time (seconds)
bossForceDraw  = true;
bossLastOffset = [NaN NaN];

% Base scenery without the boss mask cells so it doesn't leave ghost copies
sceneBg = bossBackground;
sceneFg = bossForeground;
sceneFg(bossMask) = blank_sprite;

% Extract coordinates and sprites from maskArt / bossMask
[monsterR, monsterC] = find(bossMask);
monsterBg = zeros(arenaRows, arenaCols);
monsterFg = repmat(blank_sprite, arenaRows, arenaCols);

for idx = 1:numel(monsterR)
    r = monsterR(idx);
    c = monsterC(idx);
    monsterBg(r, c) = bossBackground(r, c);
    monsterFg(r, c) = blank_sprite;   % keeps foreground clear of dotted markings
end

    % Use a distinct boss sprite if desired, or keep foreground sprite if set
    if bossForeground(r, c) ~= blank_sprite
        monsterFg(r, c) = bossForeground(r, c);
    else
        monsterFg(r, c) = 1; % 'E' sprite from fgLegend as default boss body
    end


rockMask    = false(arenaRows, arenaCols);
bossDamage  = false(arenaRows, arenaCols);
bossOverlay = zeros(arenaRows, arenaCols);

bossBeam = zeros(arenaRows, arenaCols);     % laser sprites (over the monster, under the player)
bossWarn = zeros(arenaRows, arenaCols);     % warning tiles (background layer)



bossBeamLvl  = zeros(arenaRows, arenaCols); % brightness level of each beam cell (0, 1, 2 or 3)
levelColors  = [1217 1093 1026];            % level 1 = dark purple edge, 2 = light purple, 3 = white core

% ---- boss attack settings (tune these) ----
atkCount     = 2;                           % how many lasers
atkState     = zeros(1, atkCount);          % 0 = waiting, 1 = warning
atkWait      = [5 9];                       % key presses before each laser's first attack
atkWarn      = zeros(1, atkCount);
atkCol       = [11 11];
atkWarnTicks = 4;                           % key presses of warning (bigger = easier)
atkWaitMin   = 6;                           % key presses between attacks, random per laser
atkWaitMax   = 10;








bossRows = 2:7;
bossCols = 4:18;





bossForeground(12, 1:21) = cobble;

bossPlayerRow = arenaRows - 1;           % near the bottom
bossPlayerCol = round(arenaCols / 2);    % middle
rockets = 3;

                    % how many keys will fall in total (tune this)

cellsToWin   = 20;                       % tune this: how many explosion cells kill the boss
bossDefeated = false;
trailSprite     = 336;
explosionSprite = 336;
bossFight = true;

bossAnimOn = true;
bossTimer = timer( ...
    "ExecutionMode", "fixedRate", ...
    "Period", 0.08, ...
    "TimerFcn", @(src, ~) bossTick(src));
start(bossTimer);

while bossFight
    % ---- draw the arena ----
  
    bossShownFg = bossForeground;
    sceneBg = bossBackground;
    sceneFg = bossForeground;
    sceneFg(bossMask) = blank_sprite;
    
    bossForceDraw = true;
    Bossdraw;
    key = getKeyboardInput(game_scene);

    if strcmp(key, 'p')
        bossAnimOn = false;                 % NEW: boss timer goes quiet
        pause(boss)

    % ---- pause (unchanged, just moved above the movement checks) ----
    if strcmp(key, 'p')
       
        pause(mainMusic)
        PauseMusic.StopFcn = @(src, ~) play(src);
        play(PauseMusic)
        tx.Visible = "off";
        pauseStart = tic;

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
        resume(boss)
        nearLoud.StopFcn  = @(src, ~) play(src);
        nearQuiet.StopFcn = @(src, ~) play(src);
        start(t);
        pausedFor = toc(pauseStart);
        pausedFor = toc(pauseStart);
        bossForceDraw = true;               % NEW: redraw the arena right away
        bossAnimOn = true;                  % NEW: boss timer wakes up again
    end
    end

    % ---- movement and firing ----
    if strcmp(key, 'a') && bossPlayerCol > 1
        bossPlayerCol = bossPlayerCol - 1;
    elseif strcmp(key, 'd') && bossPlayerCol < arenaCols
        bossPlayerCol = bossPlayerCol + 1;
    elseif strcmp(key, 'f') && rockets > 0
        play(firec)
   
        [fireRow, fireCol] = getMouseInput(game_scene);

        exRows = max(1, fireRow - 1):min(arenaRows, fireRow + 1);
        exCols = max(1, fireCol - 1):min(arenaCols, fireCol + 1);
        bossForeground(exRows, exCols) = explosionSprite;

        exMask = false(arenaRows, arenaCols);
        exMask(exRows, exCols) = true;
        bossDamage(exMask & bossMask) = true;

        


        inArena = fireRow >= 1 && fireRow <= arenaRows && fireCol >= 1 && fireCol <= arenaCols;
        steps = max(abs(fireRow - bossPlayerRow), abs(fireCol - bossPlayerCol));

        if inArena && steps > 0
            rockets = rockets - 1;
            play(fire)
            disp("fireballs left: " + rockets)

            pathRows = round(linspace(bossPlayerRow, fireRow, steps + 1));
            pathCols = round(linspace(bossPlayerCol, fireCol, steps + 1));

            % the rocket flies, leaving a trail
            trailFg = bossForeground;
            for k = 2:steps + 1
                trailFg(pathRows(k), pathCols(k)) = trailSprite;
                trailFg(bossPlayerRow, bossPlayerCol) = player_sprite;
                trailFg(landedKeys) = y_key_sprite;
                drawScene(game_scene, bossBackground, trailFg)
                pause(0.04)
            end

            % explosion: a 3x3 block around the click, kept inside the arena
            exRows = max(1, fireRow - 1):min(arenaRows, fireRow + 1);
            exCols = max(1, fireCol - 1):min(arenaCols, fireCol + 1);
            bossForeground(exRows, exCols) = explosionSprite;

            hitCells = nnz(bossDamage & bossMask);
            disp("boss area hit: " + hitCells + " of " + cellsToWin)
            if hitCells >= cellsToWin
                bossDefeated = true;
                bossFight = false;
            
            
            end
        end
    end

    % ---- out of rockets and nothing left that could give more ----
    if bossDefeated && ~fallKeyActive  && ~any(landedKeys(:))
        bossFight = false;
    end

    % ---- falling key: spawn it, drop it one row, land on the player's row ----
    % (skipped when the fight is over, or when the key press was only 'p')
    
    if bossFight && ~strcmp(key, 'p')
        boss.StopFcn = '';
        if bossFight && ~strcmp(key, 'p')
            Boss_attack
        end
        
        if fallKeyActive
            fallKeyRow = fallKeyRow + 1;
            if fallKeyRow >= bossPlayerRow
                landedKeys(bossPlayerRow, fallKeyCol) = true;      % lands and stays
                fallKeyActive = false;
            end
        elseif keysLeftToDrop > 0 && rand < 0.3
            fallKeyActive  = true;
            fallKeyRow     = 1;
            fallKeyCol     = randi(arenaCols);
            keysLeftToDrop = keysLeftToDrop - 1;
        end
    end

    % ---- pickup: the player stands on a landed key ----
    if bossFight && landedKeys(bossPlayerRow, bossPlayerCol)
        landedKeys(bossPlayerRow, bossPlayerCol) = false;
        [~, tries] = askRandomQuestion(questionBank);
        numAttempts = numAttempts + tries;
        numCorrect = numCorrect + 1;
        showAccuracy(numCorrect, numAttempts);
        rockets = rockets + 1;
        disp("fireballs: " + rockets)
    end
    
    
    
end
Bossdraw
bossAnimOn = false;
if exist('bossTimer', 'var') && isvalid(bossTimer)
    stop(bossTimer);
    delete(bossTimer);
end

drawScene(game_scene, bossBackground, bossForeground)       % show the last explosion
pause(1.5)

