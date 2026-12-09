% %%%%%%%%%%%%%%%%%%%%
% Author: Calvin Tang
% Course: Fundamentals of Engineering 1 - ENGR 1181.1
% Description: Picks one random power-up for the gacha system using
% weighted odds. Each power-up has a weight, and a larger weight means a
% bigger chance. The weights of "good" and "bad" power-ups are adjusted by
% how many tries the player needed to answer the question, so accurate
% players get better luck. Power-ups listed in excludeNames can't be picked,
% which keeps a bonus roll from repeating the first reward.
% Function Call: [pu, allIcons] = gachaRoll(excludeNames, tries)
% Input Arguments:
%   excludeNames - string array of power-up names that must not be picked.
%   Optional, defaults to an empty list (nothing skipped).
%   tries - number of attempts the player used on the last question.
%   Optional, defaults to 2 (neutral luck). 1 try boosts good power-ups and
%   lowers bad ones, 3 or more tries does the opposite.
% Output Arguments:
%   pu - structure with the picked power-up's .name, .weight, .icon, and
%   .kind ("good" or "bad"). Empty ([]) if every power-up was excluded.
%   allIcons - row vector of the icon sprite numbers of every power-up,
%   used for the random flashing icons in the gacha animation.
% Text and Figure Displays:
%   - None. This function only picks a power-up.
%   - No figures are displayed.
% Contributors: Lorenz Henry - Wrote the math questions whose number of
% tries feeds the luck system.
% If you used AI: (fill in honestly, see note below)

function [pu, allIcons] = gachaRoll(excludeNames, tries)

if nargin < 1
    excludeNames = strings(0);
end
if nargin < 2
    tries = 2;                       
end

powerUps = struct('name',   {"Inverted", "Key Reset", "Shuffle", "blindness", "Torch", "Teleport", "X-Ray", "Ghost", "Icy Floors", "Grappling Hook"}, ...
    'weight', {0, 0, 0, 00, 70, 30, 5, 5, 15, 30}, ...     
    'icon',   {692, 309, 285, 281, 336, 181, 249, 220, 243, 190}, ...
    'kind',   {"bad", "bad", "bad", "bad", "good", "bad", "good", "good", "bad", "good"});
allIcons = [powerUps.icon];

weights = [powerUps.weight];
isBad = [powerUps.kind] == "bad";

if tries == 1                       
    goodMult = 1.5;  badMult = 0.5;
elseif tries == 2
    goodMult = 1;    badMult = 1;
else                                 
    goodMult = 0.5;  badMult = 1.5;
end

weights(~isBad) = weights(~isBad) * goodMult;
weights(isBad)  = weights(isBad)  * badMult;
weights(ismember([powerUps.name], excludeNames)) = 0;    

if sum(weights) == 0
    pu = [];                        
    return
end

roll = rand * sum(weights);
idx = find(roll < cumsum(weights), 1);
pu = powerUps(idx);
end