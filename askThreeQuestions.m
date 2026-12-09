function numTries = askThreeQuestions(questionBank)
% %%%%%%%%%%%%%%%%%%%%
% Author: Lorenz Henry
% Course: Fundamentals of Engineering 1 - ENGR 1181.1
% Description: Asks the player three random questions in a row and returns
% the total number of tries attempted in total.
% Function Call: numTries = askThreeQuestions(questionBank)
% Input Arguments:
% questionBank - A structure array where each element has a .prompt
% (string shown to the player) and a .answer (correct answer to the
% question)
% Output Arguments:
%   numTries - total attempts across the three questions
% Text and Figure Displays:
%   - Displays come from askRandomQuestion (prompt, "Wrong, try again.")
%   - No figures are displayed
% Contributors: Calvin Tang - Put function into separate file for better
% organization.
% If you used AI: No AI was used for this function.
% %%%%%%%%%%%%%%%%%%%%

    numTries = 0;

    for q = 1:3
        [~,tries] = askRandomQuestion(questionBank);
        numTries = numTries + tries;
    end
end