

atkFire = false(1, atkCount);

% ---- 1. advance every laser by one key press ----
for atkI = 1:atkCount
    if atkState(atkI) == 0                                   % waiting
        atkWait(atkI) = atkWait(atkI) - 1;
        if atkWait(atkI) <= 0
            if rand < 0.5
                atkCol(atkI) = bossPlayerCol;                % aim at the player
            else
                atkCol(atkI) = randi(arenaCols);             % or somewhere random
            end
            atkCol(atkI)   = min(max(atkCol(atkI), 3), arenaCols - 2);   % keep all 5 columns inside
            atkWarn(atkI)  = atkWarnTicks;
            atkState(atkI) = 1;
        end
    else                                                     % warning
        atkWarn(atkI) = atkWarn(atkI) - 1;
        if atkWarn(atkI) <= 0
            atkFire(atkI) = true;
        end
    end
end

% ---- 2. rebuild the warning marks (lasers that are warning but not firing yet) ----
bossWarn(:) = 0;
for atkI = 1:atkCount
    if atkState(atkI) == 1 && ~atkFire(atkI)
        atkZone = atkCol(atkI)-2:atkCol(atkI)+2;
        bossWarn(1, atkZone) = 1222;                         % danger marks at the top ...
        bossWarn(bossPlayerRow, atkZone) = 1222;             % ... and under the player's feet
    end
end

% ---- 3. fire every laser that reached the end of its warning ----
if any(atkFire)
    
    bossAnimOn = false;                                      % this script draws every frame itself
    beamLevels = [1 2 3 2 1];    % edge, inner, core, inner, edge

    if exist('sfx', 'var') && isfield(sfx, 'beam')
        playSfx(sfx, "beam");
    else
        stop(beam);
        play(beam);
    end


    for atkRow = 1:bossPlayerRow                             % the beams grow downward together
        for atkI = find(atkFire)
            atkZone = atkCol(atkI)-2:atkCol(atkI)+2;
            bossBeamLvl(atkRow, atkZone) = max(bossBeamLvl(atkRow, atkZone), beamLevels);   % overlaps keep the brighter value
        end
        atkOn = bossBeamLvl(atkRow, :) > 0;
        bossBeam(atkRow, atkOn) = levelColors(bossBeamLvl(atkRow, atkOn));
        bossForceDraw = true;
        Bossdraw
        pause(0.03)
    end
    pause(0.3)                                               % hold the full beams

    for atkStep = 1:2                                        % the beams narrow: dim edges go first
        bossBeamLvl(bossBeamLvl <= atkStep) = 0;
        bossBeam(:) = 0;
        atkOn = bossBeamLvl > 0;
        bossBeam(atkOn) = levelColors(bossBeamLvl(atkOn));
        bossForceDraw = true;
        Bossdraw
        pause(0.08)
    end
    bossBeamLvl(:) = 0;                                      % cores last
    bossBeam(:) = 0;
    bossForceDraw = true;
    Bossdraw

    for atkI = find(atkFire)
        atkState(atkI) = 0;
        atkWait(atkI)  = randi([atkWaitMin atkWaitMax]);     % this laser waits a new random time
    end
    bossAnimOn = true;
    for atkI = find(atkFire)
        hitPlayer = abs(bossPlayerCol - atkCol(atkI)) <= 2;
        if hitPlayer
            Boss_heal
        end
        atkState(atkI) = 0;
        atkWait(atkI)  = randi([atkWaitMin atkWaitMax]);     % this laser waits a new random time
    end
end
