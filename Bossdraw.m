
bd_t   = toc(bossClock);
bossDr = round(bobAmp  * sin(2*pi*bd_t / bobPeriod));
bossDc = round(swayAmp * sin(2*pi*bd_t / swayPeriod));

if ~bossForceDraw && isequal([bossDr bossDc], bossLastOffset)
    return                      % nothing moved, nothing to redraw
end
bossForceDraw  = false;
bossLastOffset = [bossDr bossDc];

% ---- start from the still scenery, then paste the monster on top ----
frameBg = sceneBg;
frameFg = sceneFg;
for bd_k = 1:numel(monsterR)
    bd_mr = monsterR(bd_k);                 % cell inside the monster art
    bd_mc = monsterC(bd_k);
    bd_sr = bd_mr + bossDr;                 % where it lands on the screen
    bd_sc = bd_mc + bossDc;

    if bd_sr >= 1 && bd_sr <= arenaRows - 2 && bd_sc >= 1 && bd_sc <= arenaCols
        if ~rockMask(bd_sr, bd_sc)          % rocks are in front of the monster
            if monsterBg(bd_mr, bd_mc) ~= 0
                frameBg(bd_sr, bd_sc) = monsterBg(bd_mr, bd_mc);
            end
            if monsterFg(bd_mr, bd_mc) ~= blank_sprite
                frameFg(bd_sr, bd_sc) = monsterFg(bd_mr, bd_mc);
            end
            if bossDamage(bd_mr, bd_mc)     % burn marks travel with the monster
                frameFg(bd_sr, bd_sc) = explosionSprite;
            end
        end
    end
end

frameFg(landedKeys) = y_key_sprite;
if fallKeyActive
    frameBg(bossWarn > 0) = bossWarn(bossWarn > 0);   % warning tiles sit under the player
    bd_b = bossBeam > 0;
    frameFg(bd_b) = bossBeam(bd_b); 
    frameFg(fallKeyRow, fallKeyCol) = y_key_sprite;
end
frameFg(bossPlayerRow, bossPlayerCol) = player_sprite;
bd_o = bossOverlay > 0;                     % rocket trail and blast
frameFg(bd_o) = bossOverlay(bd_o);

drawScene(game_scene, frameBg, frameFg)