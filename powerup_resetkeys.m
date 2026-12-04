rows = [y_key_row_1 y_key_row_2 b_key_row_1 b_key_row_2 r_key_row_1 r_key_row_2];
cols = [y_key_col_1 y_key_col_2 b_key_col_1 b_key_col_2 r_key_col_1 r_key_col_2];
spr  = [y_key_sprite y_key_sprite b_key_sprite b_key_sprite r_key_sprite r_key_sprite];
got  = [yKeyCollected_1 yKeyCollected_2 bKeyCollected_1 bKeyCollected_2 rKeyCollected_1 rKeyCollected_2];

underPlayer = (rows == player_row) & (cols == player_col);   
idx = find(~underPlayer);                                     

if ~any(got(idx))
    disp("Lucky! You had no keys to lose.")
else
   
    stillOut = idx(~got(idx));
    foreground(sub2ind(size(foreground), rows(stillOut), cols(stillOut))) = blank_sprite;

    freeSpots = find(~(keySpots(:,1) == player_row & keySpots(:,2) == player_col));
    pick = freeSpots(randperm(numel(freeSpots), numel(idx)));

    rows(idx) = keySpots(pick, 1)';
    cols(idx) = keySpots(pick, 2)';
    got(idx)  = false;

    foreground(sub2ind(size(foreground), rows(idx), cols(idx))) = spr(idx);

    y_key_row_1 = rows(1);  y_key_col_1 = cols(1);  yKeyCollected_1 = got(1);
    y_key_row_2 = rows(2);  y_key_col_2 = cols(2);  yKeyCollected_2 = got(2);
    b_key_row_1 = rows(3);  b_key_col_1 = cols(3);  bKeyCollected_1 = got(3);
    b_key_row_2 = rows(4);  b_key_col_2 = cols(4);  bKeyCollected_2 = got(4);
    r_key_row_1 = rows(5);  r_key_col_1 = cols(5);  rKeyCollected_1 = got(5);
    r_key_row_2 = rows(6);  r_key_col_2 = cols(6);  rKeyCollected_2 = got(6);
end