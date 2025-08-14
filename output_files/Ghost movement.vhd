library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ghost_movement_controller is
    Port (
        clk_game  : in std_logic;
        reset     : in std_logic;
        ghost_x   : out integer range 0 to 31;
        ghost_y   : out integer range 0 to 31
    );
end ghost_movement_controller;

architecture Behavioral of ghost_movement_controller is
    type direction_type is (UP, DOWN, LEFT, RIGHT);
    signal direction : direction_type := RIGHT;

    signal x : integer range 0 to 31 := 15;
    signal y : integer range 0 to 31 := 15;

    signal tile_x : integer range 0 to 31;
    signal tile_y : integer range 0 to 31;
    signal is_wall : std_logic_vector(4 downto 0);
	 signal ate_point : std_logic;


begin

    -- Level controller instance
    lvl_controller: entity work.level_controller
        port map (
            tile_x   => tile_x,
            tile_y   => tile_y,
            is_wall  => is_wall,
            is_point => open,
				eat_point => ate_point
        );

    -- Ghost movement process
    process(clk_game, reset)
    begin
        if reset = '1' then
            x <= 15;  -- Reset position to the middle of the screen
            y <= 15;
            direction <= RIGHT;
        elsif rising_edge(clk_game) then
            case direction is
                when UP =>
                    if is_wall(1) = '0' then  -- No wall upwards
                        y <= y - 1;  -- Move up
                    else
                        direction <= DOWN;  -- Change direction if blocked
                    end if;
                when DOWN =>
                    if is_wall(3) = '0' then  -- No wall downwards
                        y <= y + 1;  -- Move down
                    else
                        direction <= UP;  -- Change direction if blocked
                    end if;
                when LEFT =>
                    if is_wall(4) = '0' then  -- No wall to the left
                        x <= x - 1;  -- Move left
                    else
                        direction <= RIGHT;  -- Change direction if blocked
                    end if;
                when RIGHT =>
                    if is_wall(2) = '0' then  -- No wall to the right
                        x <= x + 1;  -- Move right
                    else
                        direction <= LEFT;  -- Change direction if blocked
                    end if;
            end case;
        end if;
    end process;

    -- Assign the calculated ghost position to the output ports
    tile_x <= x;
    tile_y <= y;
    ghost_x <= x;
    ghost_y <= y;

end Behavioral;
