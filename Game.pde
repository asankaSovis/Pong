/**
 * @brief Contain supporting classes for the Pong game: Paddle and Ball.
 *
 * This is a support file that holds the two important classes for the
 * core logic of the game: Paddle and Ball.
 *
 * @details
 * - Supporting file for classes.
 *
 * @file Game.pde
 * @author Asanka Sovis (Skeptic Studios)
 * @version 1.0
 * @license MIT license
 * @date 29/06/2026
 */

/**
 * @class Paddle
 * @brief Represents a player paddle and its movement behavior.
 *
 * This class represents the player as a paddle with all of its
 * controls and features.
 */
public class Paddle {
    // Unique id for debugging or player reference
    private String id;

    // Starting position of the paddle
    private int start_x, start_y;

    // Current paddle coordinates
    private int x, y;

    // Paddle dimensions
    private int width, height;

    // Allowed vertical movement bounds
    private int up_x, dn_x;

    // Player score attached to this paddle
    private int score = 0;
    
    // Speed at which the paddle moves per input
    private int SPEED = 10;
    
    /**
     * @brief Construct a new Paddle object.
     * 
     * @param id Player identifier string.
     * @param x Starting horizontal position.
     * @param y Starting vertical position.
     * @param up_x Upper movement bound.
     * @param dn_x Lower movement bound.
     * @param width Paddle width.
     * @param height Paddle height.
     */
    public Paddle(String id, int x, int y, int up_x, int dn_x, int width, int height) {
        this.id = id;
        this.start_x = x; this.start_y = y;
        this.x = x; this.y = y;
        this.up_x = up_x; this.dn_x = dn_x;
        this.width = width; this.height = height;
    }

    /**
     * @brief Return ID.
     *
     * Returns the ID of the paddle.
     * @return ID.
     */
    public String id() {
        return id;
    }
    
    /**
     * @brief Draw the paddle on the screen.
     *
     * Draws the paddle on the screen as a white rectangle.
     */
    public void render() {
        // Draw the paddle as a white rectangle
        fill(255);
        rect(this.x, this.y, this.width, this.height);
    }

    /**
     * @brief Reset the paddle to its start position and clear score.
     *
     * Resets the paddle to its start position and clears the score.
     */
    public void reset() {
        // Return the paddle to the starting position and clear its score
        this.x = this.start_x; this.y = this.start_y;
        score = 0;
    }

    /**
     * @brief Move the paddle upward.
     *
     * Moves the paddle up by the speed.
     */
    public void up() {
        // Move the paddle upward, constrained by the top boundary
        if (this.y > up_x) {
            this.y -= SPEED;
        }
    }

    /**
     * @brief Move the paddle downward.
     *
     * Moves the paddle down by the speed.
     */
    public void dn() {
        // Move the paddle downward, constrained by the bottom boundary
        if (this.y < dn_x) {
            this.y += SPEED;
        }
    }

    /**
     * @brief Modify the paddle's score.
     *
     * Accepts a number as input and adds it to the score and returns it.
     * @param sc Score delta to add.
     * @return Updated score value.
     */
    public int score(int sc) {
        // Adjust and return the current score
        this.score += sc;

        return this.score;
    }
}

/**
 * @class Ball
 * @brief Represents the game ball with motion and collision behavior.
 *
 * This class represents the ball with its motion and the collision
 * behaviours.
 */
public class Ball {
    // Ball starting location and current location
    private int start_x, start_y;
    private int x, y;

    // Ball size
    private int width, height;

    // Ball velocity components
    private int speed_x, speed_y;

    // Game window dimensions for collision bounds
    private int window_w, window_h;

    // Number of paddle hits, used to increase ball speed gradually
    private int hits = 0;

    /**
     * @brief Construct a new Ball object.
     *
     * @param x Starting horizontal position.
     * @param y Starting vertical position.
     * @param width Ball width.
     * @param height Ball height.
     * @param window_w Window width for bounds.
     * @param window_h Window height for bounds.
     */
    public Ball(int x, int y, int width, int height, int window_w, int window_h) {
        this.start_x = x; this.start_y = y;
        this.x = x; this.y = y;
        this.width = width; this.height = height;
        this.window_w = window_w; this.window_h = window_h;

        // Randomize initial direction for the serve
        this.speed_x = 2 - (4 * round(random(0, 1))); this.speed_y = 2 - (4 * round(random(0, 1)));
    }

    /**
     * @brief Reset the ball to the center of the field.
     *
     * Re-center the ball for a new point.
     */
    public void reset() {
        // Re-center the ball for a new point
        this.x = start_x; this.y = start_y;
    }

    /**
     * @brief Draw the ball on the screen.
     *
     * Draw the ball as a white square on the screen.
     */
    public void render() {
        // Draw the ball as a white square
        fill(255);
        rect(this.x, this.y, this.width, this.height);
    }

    /**
     * @brief Update ball position and handle collisions.
     *
     * Update the ball position and handle collisions.
     * @return 0 if play continues, 1 if left side scores, 2 if right side scores.
     */
    public int update() {
        // Move the ball according to its speed
        this.x += this.speed_x; this.y += this.speed_y;

        // Bounce off the top or bottom walls
        if ((this.y <= this.height / 2) || (this.y >= this.window_h - (this.height / 2))) {
            this.speed_y = -(this.speed_y);
        }

        // Check for paddle collisions
        if (((this.x <= player_one.x) && (this.y >= (player_one.y - (player_one.height / 2))) && (this.y <= (player_one.y + (player_one.height / 2))))
        ||  ((this.x >= player_two.x) && (this.y >= (player_two.y - (player_two.height / 2))) && (this.y <= (player_two.y + (player_two.height / 2))))) {
            int speed_offset = 0;
            int speed_max = 0;

            if (this.x <= player_one.x) {
                speed_offset = this.y - player_one.y;
                speed_max = player_one.height / 2;
            } else {
                speed_offset = this.y - player_two.y;
                speed_max = player_two.height / 2;
            }

            // Adjust vertical velocity based on where the ball hits the paddle
            this.speed_y = speed_offset * 5 / speed_max;
            this.speed_x = -(this.speed_x);
            hits++;

            // Increase horizontal speed slightly every few hits
            if (hits % 4 == 0) {
                this.speed_x += (this.speed_x / abs(this.speed_x));

                if (this.speed_y == 0) {
                    this.speed_y = 1 - (2 * round(random(0, 1)));
                }
            }
        } else {
            // If the ball misses a paddle, return the scoring player
            if (this.x < player_one.x) {
                return 2;
            } else if (this.x > player_two.x) {
                return 1;
            }
        }

        // Return 0 when gameplay continues
        return 0;
    }
}