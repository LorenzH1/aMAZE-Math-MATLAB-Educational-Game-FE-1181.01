function showAccuracy(numCorrect, numAttempts)
% %%%%%%%%%%%%%%%%%%%%
% Author: Lorenz Henry
% Course: Fundamentals of Engineering 1 - ENGR 1181.1
% Description: Calculates the player's accuracy as a percentage value
% where the correct answers are divided by total attempts, then the updated
% value is printed into the Command Window.
% Function Call: showAccuracy(numCorrect, numAttempts)
% Input Arguments:
%   numCorrect - number of questions answered correctly
%   numAttempts - total number of attempts made (must be > 0)
% Output Arguments:
%   None
% Text and Figure Displays
%   - "Accuracy: XX %" printed to the Command Window
%   - No figures are displayed
% Contributors: Calvin Tang - Put function into separate file for better
% organization.
% If you used AI: No AI was used for this function.
% %%%%%%%%%%%%%%%%%%%%

    accuracy = (numCorrect / numAttempts) * 100;
    disp("Accuracy: " + accuracy + " %")
end
