clc
clear

sprites = simpleGameEngine('pixil-frame-0.png', 16, 16, 6, [1,1,1]); %load in sprites
wantToPlay = true; % variable that will let game run infinitley
intro(sprites); % intro scenes

while (wantToPlay)
    beginScene(sprites); % play beginning scenes
    [x, y, button] = getMouseInput(sprites); % mouse inputs
    
    if button == 1
        if x == 7 && y == 4
            wantToPlay = gameOver(sprites, wantToPlay);
        elseif x == 4 && y == 1
            lRoom(sprites);
            wantToPlay = true;
        elseif x == 4 && y == 7
            rRoom(sprites);
            wantToPlay = true;
        elseif x == 1 && y == 4
            upRoom(sprites);
            [r,c,btn] = getMouseInput(sprites);
            
            if r == 1 && c == 4
                finalScene(sprites);
            end
     
            
        end
     
    end
 
end % end main method

% USER FUCTION: gameStart - how to start the game
function intro(sprites)
    drawScene(sprites, [1  1  1  1  1  1  1; ...
                        1  1  1  1  1  1  1; ...
                        1  1  1  1  1  1  1; ...
                        1  1  1  10 1  1  1; ...
                        1  1  1  1  1  1  1; ...
                        1  1  1  1  1  1  1; ...
                        1  1  1  1  1  1  1; ...
                        1  1  1  1  1  1  1])
    xlabel("Press on the screen to continue");
    title({"You are a knight. Tasked by your king to explore", "the abandoned dungeon rumored to hold a dragon."});
    
    [~, ~, button] = getMouseInput(sprites);
    if button == 1
        beginScene(sprites);
    end
end 
   
function beginScene(sprites)
    title("You open your eyes and begin exploring.") 
        % main place where you spawn
        % sprite numbers
            % basic wall = 15
            % wall w/ torch = 16
            % blank = 1
            % door = 17
            % heart = 20
            % left arrow = 95
            % right arrow = 96
            % up arrow = 93
            % player = 2
        drawScene(sprites, [15 15 16 93 16 15 15; ...
                            15 1  1  1  1  1  15; ...
                            16 1  1  1  1  1  16; ...
                            95 1  1  10 1  1  96; ...
                            16 1  1  1  1  1  16; ...
                            15 1  1  1  1  1  15; ...
                            15 15 16 17 16 15 15; ...
                            20 20 20 1  1  1  1]);
        xlabel({'Press on an arrow to explore that room', 'or press the door to exit.'});
end

function lRoom(sprites)
    drawScene(sprites, [15 15 15 16 15 15 15; ...
                        15 30 1  1  1  1  15; ...
                        15 1  1  1  1  1  16; ...
                        16 1  1  1  10 1  96; ...
                        15 1  1  1  1  1  16; ...
                        15 1  1  1  1  1  15; ...
                        15 15 15 16 15 15 15; ...
                        20 20 20 1  1  1  1]);
    title('There''s nothing here but a skeleton');
    xlabel('Press the arrow to go back');
    
    [x, y, btn] = getMouseInput(sprites);
    if btn == 1 && x == 4 && y == 7
        beginScene(sprites);
    end
end

function rRoom(sprites)
    drawScene(sprites, [15 15 15 16 15 15 15; ...
                        15 1  1  1  1  1  15; ...
                        16 1  1  1  1  1  15; ...
                        95 1  10 1  1  1  16; ...
                        16 1  1  1  29  1 15; ...
                        15 1  1  1  1  1  15; ...
                        15 15 15 16 15 15 15; ...
                        20 20 20 1  1  1  1]);
    title('There''s nothing here but a skeleton');
    xlabel('Press the arrow to go back');
    [x, y, btn] = getMouseInput(sprites);
    if btn == 1 && x == 4 && y == 1
        beginScene(sprites);
    end
end

function upRoom(sprites)
    drawScene(sprites, [15 15 16 15 16 15 15; ...
                        15 1  1  1  1  1  15; ...
                        16 1  1  28  1  1 16; ...
                        15 1  1  20  1  1  15; ...
                        16 1  1  1  1  1  16; ...
                        15 1  1  10  1  1  15; ...
                        15 15 16 94 16 15 15; ...
                        20 20 20 1  1  98 100]);
    title('Oh No! An enemy!')
    pause(1.0);
    xlabel({'To fight an enemy press the roll button to roll the dice', 'To leave the room press the arrow'});
    
    playerHealth = 3;
    enemyHealth = 1;

    [x, y, btn] = getMouseInput(sprites);
    if btn == 1
        if x == 7 && y == 4
            beginScene(sprites);
        end

        if x == 8 && y == 6 || y == 7
            fprintf('button is working');
            playerHealth = fight(sprites, playerHealth, enemyHealth);
            
            if playerHealth == 2
                drawScene(sprites, [15 15 16 15 16 15 15; ...
                            15 1  1  1  1  1  15; ...
                            16 1  1  1  1  1 16; ...
                            15 1  1  1  1  1  15; ...
                            16 1  1  1  1  1  16; ...
                            15 1  1  10  1  1  15; ...
                            15 15 16 94 16 15 15; ...
                            20 20 18 1  1  98 100]);
            elseif playerHealth == 1
                drawScene(sprites, [15 15 16 15 16 15 15; ...
                            15 1  1  1  1  1  15; ...
                            16 1  1  1  1  1 16; ...
                            15 1  1  1  1  1  15; ...
                            16 1  1  1  1  1  16; ...
                            15 1  1  10  1  1  15; ...
                            15 15 16 94 16 15 15; ...
                            20 18 18 1  1  98 100]);
            end
        end
    end
end

function finalScene(sprites)
    drawScene(sprites, [15 15 16 17 16 15 15; ...
                        15 26 22 25 23 25 15; ...
                        15 26 23 31 32 22 15; ...
                        15 25 24 41 42 23 15; ...
                        15 24 1  1  1  24 15; ...
                        15 1  24 10  1  1  15; ...
                        15 15 16 15 16 15 15;...
                        20 20 20 1  1  98 100]);
    title('The Dragon! Fight it to escape');
    xlabel('Press the roll button to roll the dice');

    [x, y, button] = getMouseInput(sprites);
    if button == 1 && x == 1 && y == 4
        gameOver(sprites, wantToPlay);
    end
end

function [playerHealth] = fight(sprites, playerHealth, enemyHealth)
    playerRoll = randi(6,1);
    enemyRoll = randi(6,1);

    fprintf('\nYou rolled a: %i', playerRoll);
    fprintf('\nYour enemy rolled a: %i', enemyRoll);

    if playerRoll == enemyRoll
        title('You...tied? No one takes damage.');
        xlabel({'Press the roll button to roll the dice', 'To leave the room press the arrow'});
        fight(sprites, playerHealth, enemyHealth);
    elseif playerRoll < enemyRoll
        title({'You rolled lower than your enemy. You lose a heart.', 'Try again'});
        xlabel({'Press the roll button to roll the dice', 'To leave the room press the arrow'});
        playerHealth = playerHealth - 1;
        fprintf('\nyour health: %i', playerHealth);
        fight(sprites, playerHealth, enemyHealth);
    else 
        title({'You rolled higher than your enemy. You win!'});
        xlabel('To proceed to the next room press the up arrow');
        enemyHealth = enemyHealth - 1;
        fprintf('\nenemy health %i', enemyHealth)
        drawScene(sprites, [15 15 16 93 16 15 15; ...
                            15 1  1  1  1  1  15; ...
                            16 1  1  1  1  1 16; ...
                            15 1  1  1  1  1  15; ...
                            16 1  1  1  1  1  16; ...
                            15 1  1  10  1  1  15; ...
                            15 15 16 94 16 15 15; ...
                            20 20 20 1  1  98 100]);
    end
end

function wantToPlay = gameOver(sprites, wantToPlay)
    % Letters to Index 
        % GAME OVER = 67 61 73 65 1 75 82 65 78
        % PLAY AGAIN = 76 72 61 85 1 61 67 61 69 74
        % YES = 85 65 79        NO = 74 75
    drawScene(sprites, [1  1  1  1  1  1  1  1  1  1  1  1  1; ...
                        1  1  67 61 73 65 1  75 82 65 78 1  1; ...
                        1  76 72 61 85 1  61 67 61 69 74 89 1; ...
                        1  1  1  1  91 1  1  1  1  92 1  1  1; ...
                        1  1  1  85 65 79 1  1  74 75 1  1  1; ...
                        1  1  1  1  1  1  1  1  1  1  1  1  1]);
    % if a person clicks the yes or no button take them to a different scene
    [r,c,yn] = getMouseInput(sprites);
    if yn == 1
        if c == 5 && r == 4
            wantToPlay = true;
        elseif c == 10 && r == 4
            wantToPlay = false;
            endScene(sprites);
        end
    end
end

function endScene(sprites)
    drawScene(sprites, [80 68 61 74 71 1 85 75 81]);  
end