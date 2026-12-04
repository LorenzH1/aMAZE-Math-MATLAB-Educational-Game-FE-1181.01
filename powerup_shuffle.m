rows = [y_key_row_1 y_key_row_2 b_key_row_1 b_key_row_2 r_key_row_1 r_key_row_2];
cols = [y_key_col_1 y_key_col_2 b_key_col_1 b_key_col_2 r_key_col_1 r_key_col_2];
spr  = [y_key_sprite y_key_sprite b_key_sprite b_key_sprite r_key_sprite r_key_sprite];
got  = [yKeyCollected_1 yKeyCollected_2 bKeyCollected_1 bKeyCollected_2 rKeyCollected_1 rKeyCollected_2];

underPlayer = (rows == player_row) & (cols == player_col);   % key being picked up right now
idx = find(~got & ~underPlayer);                              % keys that will move

if isempty(idx)
    disp("No keys left to move.")
else
    spotRows = keySpots(:,1);
    spotCols = keySpots(:,2);
    freeSpots = find(~(spotRows == player_row & spotCols == player_col));   % not under the player

    newRows = rows;  newCols = cols;
    for attempt = 1:20                          % retry until at least one key really moves
        pick = freeSpots(randperm(numel(freeSpots), numel(idx)));
        newRows(idx) = spotRows(pick(:))';
        newCols(idx) = spotCols(pick(:))';
        if any(newRows(idx) ~= rows(idx) | newCols(idx) ~= cols(idx))
            break
        end
    end

    foreground(sub2ind(size(foreground), rows(idx), cols(idx))) = blank_sprite;       % erase old spots
    foreground(sub2ind(size(foreground), newRows(idx), newCols(idx))) = spr(idx);     % draw new spots

    y_key_row_1 = newRows(1);  y_key_col_1 = newCols(1);
    y_key_row_2 = newRows(2);  y_key_col_2 = newCols(2);
    b_key_row_1 = newRows(3);  b_key_col_1 = newCols(3);
    b_key_row_2 = newRows(4);  b_key_col_2 = newCols(4);
    r_key_row_1 = newRows(5);  r_key_col_1 = newCols(5);
    r_key_row_2 = newRows(6);  r_key_col_2 = newCols(6);
end