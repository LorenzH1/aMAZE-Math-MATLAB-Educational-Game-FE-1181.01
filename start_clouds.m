cloud_white = 1026;                          % white tile from your palette
cloud_layer = blank_sprite * ones(12,21);

shape = [0 1 1 0;
    1 1 1 1;
    1 1 1 1];
[sr, sc] = size(shape);

for k = 1:randi([2 4])                       % 2 to 4 clouds
    r0 = randi([1, 5 - sr + 1]);             % rows 1 to 5 only
    c0 = randi([1, 21 - sc + 1]);
    block = cloud_layer(r0:r0+sr-1, c0:c0+sc-1);
    block(shape == 1) = cloud_white;
    cloud_layer(r0:r0+sr-1, c0:c0+sc-1) = block;
end

moveClouds()                                 
cloudTimer = timer("ExecutionMode", "fixedRate", "Period", 0.5, ...
    "TimerFcn", @(~,~) moveClouds());
start(cloudTimer);