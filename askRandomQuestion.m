function [isCorrect, numTries] = askRandomQuestion(questionBank)
% %%%%%%%%%%%%%%%%%%%%
% Author: Lorenz Henry
% Course: Fundamentals of Engineering 1 - ENGR 1181.1
% Description: Picks one random question from the question
% the player until they answer correctly. Counts how many tries
% it took.
% Function Call: [isCorrect, numTries] = askRandomQuestion(questionBank)
% Input Arguments:
% questionBank - A structure array where each element has a .prompt
% (string shown to the player) and a .answer (correct answer to the
% question)
% Output Arguments:
%   isCorrect - boolean, starts false then true once the player answers
%   correctly.
%   numTries - number of attempts the player used until they put in the
%   right answer.
% Text and Figure Displays:
%   - The question prompt (via input)
%   - "Wrong, try again." after each incorrect answer
%   - Command Window is cleared (clc) after the correct answer is inputted.
%   - No figures are displayed.
% Contributors: Calvin Tang - Put function into separate file for better
% organization.
% If you used AI: Lorenz used MATLAB Copilot Chat to learn how to build the
% questionBank as a structured array and to pick a random element with
% randi(numel(questionBank)).
% Chat Link: No chat link since MATLAB does not retain chat history (refer
% to AI Disclosure and Appendix Document).
% %%%%%%%%%%%%%%%%%%%%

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