healCount = 6;                                   % how many burned cells to repair (tune this)

burnedIdx = find(bossDamage & bossMask);         % burned cells that are on the body
if isempty(burnedIdx)
    disp("boss has nothing to heal")
else
    healPick = burnedIdx(randperm(numel(burnedIdx), min(healCount, numel(burnedIdx))));
    bossDamage(healPick) = false;                % flames go out
    bossForeground(healPick) = blank_sprite;     % undo explosion progress on healed cells
    disp("boss healed " + numel(healPick) + " cells, burned now: " + nnz(bossDamage & bossMask))
end

bossForceDraw = true;                            % show the healed boss right away
Bossdraw