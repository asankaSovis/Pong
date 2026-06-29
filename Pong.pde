/**
 * @brief Recreation of the classic Pong game for Processing.
 *
 * This sketch sets up the display, handles player input, renders game objects,
 * and updates game logic including scoring and win detection.
 *
 * @details
 * - Main Processing sketch file for project.
 *
 * @file Pong.pde
 * @author Asanka Sovis (Skeptic Studios)
 * @version 1.0
 * @license MIT license
 * @date 29/06/2026
 */

// Main game state variables for the two paddles and the ball
Paddle player_one = null;
Paddle player_two = null;

Ball ball = null;

// Whether the game is currently paused and the winning score threshold
boolean pause = true;
int over = 10;

/**
 * @brief Initialize the sketch state.
 *
 * Sets up the background, frame rate, font, and objects.
 */
void setup() {
    // Set the window size and frame rate
    size(1000, 600);
    frameRate(60);

    PFont font = loadFont("font.vlw");
    textFont(font); // Use the custom font for score and messages

    rectMode(CENTER); // Draw rectangles from their center points

    // Setup the two players
    player_one = new Paddle("1", 100, height / 2, 0, height, 10, 100);
    player_two = new Paddle("2", width - 100, height / 2, 0, height, 10, 100);

    // Setup the ball
    ball = new Ball(width / 2, height / 2, 10, 10, width, height);
    ball.reset();
}

/**
 * @brief Render a single frame of the game.
 *
 * Draws the backgrounds and updates the physics.
 */
void draw() {
    background(0);      // Clear the display to black
    backgroundDraw();   // Draw the playfield and UI

    render();           // Draw the ball and paddles

    if (!pause) {
        update();       // Move the ball and apply game logic only when unpaused
    }

    // saveFrame("./export/export-######.png");
}

/**
 * @brief Handle keyboard input for paddle movement and game control.
 *
 * Handles key presses to control the two paddles and game state.
 */
void keyPressed() {
    // Move the left paddle with W/S
    if (key == 'w') {
        player_one.up();
    }
    if (key == 's') {
        player_one.dn();
    }

    // Move the right paddle with P/L
    if (key == 'p') {
        player_two.up();
    }
    if (key == 'l') {
        player_two.dn();
    }

    // Reset game if R is pressed
    if (key == 'r') {
        reset();
    }

    // Toggle pause with the space bar
    if (key == ' ') {
        if ((player_one.score(0) > over) || (player_two.score(0) > over)) {
            reset();
        }

        pause = !pause;
    }
}

/**
 * @brief Toggle pause state when the mouse is pressed.
 *
 * Pause or continue if the mouse is pressed.
 */
void mousePressed() {
    // Clicking toggles pause, and also restarts the game after a win
    if ((player_one.score(0) > over) || (player_two.score(0) > over)) {
        reset();
    }

    pause = !pause;
}

/**
 * @brief Draw the background items.
 *
 * Draw the center line, scores, and paused/game over overlays.
 */
void backgroundDraw() {
    fill(255); // Set colour to white

    rect(width / 2, height / 2, 5, height); // Center line

    // Setup text parameters
    textAlign(CENTER, CENTER);
    textSize(32);

    // Two player scores
    text(player_one.score(0), 50, 100);
    text(player_two.score(0), width - 50, 100);

    // Only draw if paused
    if (pause) {
        if ((player_one.score(0) > over) || (player_two.score(0) > over)) {
            // If either player has reached over, print game over text
            String p = "1";
            if (player_two.score(0) > over) {
                p = "2";
            }

            text("GAME   OVER\n   PLAYER " + p + "      HAS  WON\n   CLICK OR PRESS   SPACE TO START", width / 2, 400);
        } else {
            // Else print instructions
            text("PO  NG\n   CLICK OR PRESS   SPACE TO START", width / 2, 400);
        }
    }
}

/**
 * @brief Reset the game.
 *
 * Draw the center line, scores, and paused/game over overlays.
 */
void reset() {
    // Reset the ball and both paddles, including their scores
    ball.reset();

    player_one.reset();
    player_two.reset();
}

/**
 * @brief Render the frame.
 *
 * Render the ball and both paddles.
 */
void render() {
    // Render the ball and paddles
    ball.render();

    player_one.render();
    player_two.render();
}

/**
 * @brief Update the physics..
 *
 * Update game logic, apply scoring, and detect game-over conditions.
 */
void update() {
    // Update at half the framerate
    if (frameCount % 2 == 0) {
        // Update the ball and check for score
        int upd = ball.update();

        // If there's a score, give correct score to player
        // If either has reached over, stop the game
        // Reset the ball
        if (upd > 0) {
            if (upd == 1) { player_one.score(1); }
            if (upd == 2) { player_two.score(1); }

            if ((player_one.score(0) > over) || (player_two.score(0) > over)) {
                pause = true;
            }

            ball.reset();
        }
    }
}