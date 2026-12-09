%timer

tx = text(1400, 70, "00:00", "FontSize", 20, "Color", "white");
tx.UserData = 0;    

t = timer("ExecutionMode", "fixedRate", "Period", 1, ...
    "TimerFcn", @(~,~) set(tx, "UserData", tx.UserData + 1, ...
    "String", sprintf("%02d:%02d", floor((tx.UserData+1)/60), mod(tx.UserData+1, 60))));

start(t);
