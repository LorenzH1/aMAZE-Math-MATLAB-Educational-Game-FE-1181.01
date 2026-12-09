function bossTick(src)
try
    if evalin('base', 'exist(''bossAnimOn'', ''var'') && bossAnimOn')
        evalin('base', 'Bossdraw');
    end
catch err
    disp("Boss animation stopped: " + getReport(err, 'extended'))
    stop(src)
end
end