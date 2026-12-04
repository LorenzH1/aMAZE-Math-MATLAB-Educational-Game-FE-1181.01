function ok = Collisions(background, row, col, walkable)
[num_rows, num_cols] = size(background);
inside = row >= 1 && row <= num_rows && col >= 1 && col <= num_cols;
ok = inside && ismember(background(row, col), walkable);
end


