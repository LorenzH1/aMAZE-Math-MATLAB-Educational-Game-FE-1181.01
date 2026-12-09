% %%%%%%%%%%%%%%%%%%%%
% Author: Calvin Tang
% Course: Fundamentals of Engineering 1 - ENGR 1181.1
% Description: Script that runs when the player collects a key. It rolls
% one power-up (or two on a 15% bonus roll) using gachaRoll, plays the
% gacha animation, and then applies the effect of each power-up that was
% rolled (teleport, torch, X-ray, ghost, ice, grappling hook, blindness,
% shuffle, key reset, inverted controls). Because it is a script, it uses
% and changes the variables of the main game directly.
% Script Call: Apply (called from each key pickup block in SDP_Main.m)
% Variables Used (must already exist):
%   tries - attempts used on the question just answered.
%   gameClock, player_row, player_col, background, foreground,
%   insideMaze, blank_sprite, game_scene, visionRadius, and the sound
%   players (portal, torch, xray, ghost, Freeze, blind, shuffle).
% Variables Changed:
%   player_row, player_col, foreground, visionRadius, tile, hookCharges,
%   and the effect flags and end times (xrayActive, ghostActive,
%   iceActive, blindActive, invertActive, and their EndTime variables).
%   Also the key positions and collected flags (Shuffle and Key Reset).
% Functions and Scripts Called:
%   gachaRoll, gachaAnimation, powerup_shuffle, powerup_resetkeys
% Text and Figure Displays:
%   - A luck message based on tries, "BONUS REWARD!" on a bonus roll, and
%   a name and description line for each power-up.
%   - The gacha animation (flashing icons) on the game scene.
% Contributors: Lorenz Henry - Wrote the key pickup blocks and the
% question functions that call this script.
% %%%%%%%%%%%%%%%%%%%%


if tries == 1
    disp("First try! Your luck is boosted.")
elseif tries >= 3
    disp("It took " + tries + " tries. Your luck is worse.")
else
    disp("Second try. Neutral luck.")
end

bonusChance = 0.01;                          
numRewards = 1 + (rand < bonusChance);       
usedNames = strings(0);

for rewardNum = 1:numRewards
    [pu, allIcons] = gachaRoll(usedNames, tries);
    if isempty(pu)
        break                                % nothing different left to give
    end
    usedNames(end+1) = pu.name;
    if rewardNum == 2
        disp("BONUS ROLL!")
    end

gachaAnimation

if pu.name == "Teleport"
    disp("You got Portal Gun Jr's marble")
    disp("Opens a portal that teleports you to a random place on the map")
    play(portal)
    foreground(player_row, player_col) = blank_sprite;
   
    openCells = find((background == blank_sprite) & (foreground == blank_sprite) & insideMaze);
    spot = openCells(randi(numel(openCells)));
    [player_row, player_col] = ind2sub(size(background), spot);
end


if pu.name == "Torch"
    disp("You got the eternal flame")
    disp("You have aquire the ability to bend fire, to bad the flame can only enlighten your way")
    play(torch)
    visionRadius = visionRadius + 1;
end

if pu.name == "X-Ray"
        disp("You got X-ray Vision")
        disp("You can use this ability to become a doctor, only if there wasn't a time limit ")
        play(xray,[1 round(0.4 * fs)])
        xrayActive = true;
        visionRadius = visionRadius + 10;
        xrayEndTime = toc(gameClock) + 7; 
end

if pu.name == "Ghost"
    disp("You died")
    disp("You have die, only to be bring back alive, moves through wall while your still dead")
    play(ghost)
    ghostActive = true;
    ghostEndTime = toc(gameClock) + 5;
end

if pu.name == "Icy Floors"
    disp("You got an Ice Spirit")
    disp("Dont get cold feet now, it might be slippery but there is way to win. (You now slip 2 square instead of 1 since the ice spirit freezes the floor around you.")
    play(Freeze)
    iceActive = true;
    visionRadius = visionRadius + 1;
    tile = iceTile;
end

if pu.name == "Grappling Hook"
    disp("You got batman Grappling Hook")
    disp("Pressed g to aim the Grappling Hook, then pressed a valid location you want to grabble too(cancel and refund if target location not valid)")
    hookCharges = hookCharges + 1;
    disp("Hook charges: " + hookCharges)
end

if pu.name == "blindness"
    disp("You got a flash bomb")
    play(blind)
    blindActive = true;
    visionRadius = visionRadius -10;
    blindEndTime = toc(gameClock) + 5;
end

if pu.name == "Shuffle"
    play(shuffle)
    disp("Bad luck shuffle")
    disp("The keys have moved!")
    powerup_shuffle
     
end
if pu.name == "Key Reset"
    play(evil)
    disp("The evil spirit traps you")
    disp("Key Reset! The keys you collected are back on the map. To escaped the evil spirit, you need to increase your luck by answering more correct question")
    powerup_resetkeys
end
if pu.name == "Inverted"
    play(dizzy)
    disp("You got fatigue??")
    disp("A rock fell on your head, lucky you got no concussion.Inverted controls!")
    invertActive = true;
    invertEndTime = toc(gameClock) + 8;      % a second hit restarts the 8 seconds
end
end