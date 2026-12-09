sfx = struct();

[y, fs] = audioread(fullfile("sounds", "title_music.mp3"));
y = y * 0.1;
titleMusic = audioplayer(y, fs);
titleMusic.StopFcn = @(src, ~) play(src);

[y, fs] = audioread(fullfile("sounds", "click_sound.mp3"));
y = y * 0.1;
clickSound = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "main_game.mp3"));
y = y * 0.1;
mainMusic = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "Pause.mp3"));
PauseMusic = audioplayer(y, fs);
PauseMusic.StopFcn = @(src, ~) play(src);

[y, fs] = audioread(fullfile("sounds", "end.mp3"));
EndMusic = audioplayer(y, fs);
EndMusic.StopFcn = @(src, ~) play(src);


[y, fs] = audioread(fullfile("sounds", "stepl.mp3"));
y = y * 1;
footsteps(1) = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "stepr.mp3"));
y = y * 0.9;
footsteps(2) = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "key_collected.mp3"));
y = y * 1.5;
Keycollected = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "key_detection.mp3"));
nearQuiet = audioplayer(y * 0.3, fs * 0.55);
nearQuiet.StopFcn = @(src, ~) play(src);
nearLoud = audioplayer(y*0, fs * 1.25);        
nearLoud.StopFcn = @(src, ~) play(src);

[y, fs] = audioread(fullfile("sounds", "gacha.mp3"));
y = y * 1;
gacha = audioplayer(y, fs);
gacha.StopFcn = @(src, ~) play(src);


[y, fs] = audioread(fullfile("sounds", "Wining.mp3"));
y = y * 1;
wining = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "portal.mp3"));
y = y * 1;
portal = audioplayer(y, fs);


[y, fs] = audioread(fullfile("sounds", "torch.mp3"));
y = y * 1;
torch = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "x-ray.mp3"));
y = y * 1;
xray = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "ghost.mp3"));
y = y * 1;
ghost = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "Freeze.mp3"));
y = y * 1;
Freeze = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "Grab.mp3"));
y = y * 1;
grab = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "blind.mp3"));
y = y * 1;
blind = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "shuffle.mp3"));
y = y * 1;
shuffle = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "evil.mp3"));
y = y * 1;
evil = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "dizzy.mp3"));
y = y * 1;
dizzy = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "boss.mp3"));
y = y * 0.6;
boss = audioplayer(y, fs);
boss.StopFcn = @(src, ~) play(src);

[y, fs] = audioread(fullfile("sounds", "fire.mp3"));
y = y * 3;
fire = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "firec.mp3"));
y = y * 3;
firec = audioplayer(y, fs);

[y, fs] = audioread(fullfile("sounds", "beam.mp3"));
startIdx = max(1, round(2 * fs) + 1);
endIdx   = min(size(y, 1), round(6 * fs));
y = y(startIdx:endIdx, :) * 3;
beam = audioplayer(y, fs);
sfx.beam = beam;