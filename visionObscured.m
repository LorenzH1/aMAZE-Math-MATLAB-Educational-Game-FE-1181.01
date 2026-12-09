function [visibleBackground, visibleForeground] = visionObscured(background, foreground, player_row, player_col, visionRadius, blank_sprite, player_sprite)
[num_rows, num_cols] = size(background);
visibleBackground = blank_sprite * ones(num_rows, num_cols);
visibleForeground = blank_sprite * ones(num_rows, num_cols);

for r = 1:num_rows
    for c = 1:num_cols
       
        if abs(r - player_row) <= visionRadius && abs(c - player_col) <= visionRadius
            visibleBackground(r, c) = background(r, c);
            visibleForeground(r, c) = foreground(r, c);
        end
    end
end
visibleForeground(player_row,player_col) = player_sprite;
end