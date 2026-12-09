function numTries = askThreeQuestions(questionBank)
numTries = 0;

for q = 1:3
    [~,tries] = askRandomQuestion(questionBank);
    numTries = numTries + tries;
end
end