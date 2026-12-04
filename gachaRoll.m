function [pu, allIcons] = gachaRoll(excludeNames, tries)

if nargin < 1
    excludeNames = strings(0);
end
if nargin < 2
    tries = 2;                       
end

powerUps = struct('name',   {"Inverted", "Key Reset", "Shuffle", "blindness", "Torch", "Teleport", "X-Ray", "Ghost", "Icy Floors", "Grappling Hook"}, ...
    'weight', {50, 60, 80, 50, 70, 30, 5, 5, 15, 5}, ...     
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