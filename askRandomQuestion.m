function [isCorrect, numTries] = askRandomQuestion(questionBank)
idx = randi(numel(questionBank));
isCorrect = false;
numTries = 0;

while ~isCorrect
    numTries = numTries + 1;
    userAnswer = input(questionBank(idx).prompt);

    if userAnswer == questionBank(idx).answer
        isCorrect = true;
        clc;
    else
        disp("Wrong, try again.")
    end
end
end