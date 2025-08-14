library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity movement_controller is
    Port (
        clk_game   : in std_logic;
        reset      : in std_logic;
        direction  : in std_logic_vector(3 downto 0); 
        pacman_x   : out integer range 0 to 31;
        pacman_y   : out integer range 0 to 31
    );
end movement_controller;

architecture Behavioral of movement_controller is
	constant START_X : integer range 0 to 31 := 15;
	constant START_Y : integer range 0 to 31 := 24;

	signal tile_x    : integer range 0 to 31 := 0;
	signal tile_y    : integer range 0 to 31 := 0;
	signal is_wall   : std_logic_vector(4 downto 0);
	signal is_point  : std_logic;
	
	signal x : integer range 0 to 31 := 0;
    signal y : integer range 0 to 31 := 0;
	 
	 signal ate_point : std_logic;

begin

    lvl_controller: entity work.level_controller
        port map (
            tile_x   => tile_x,
            tile_y   => tile_y,
			is_wall  => is_wall,
			is_point => is_point,
			eat_point => ate_point
        );

    process(clk_game, reset)
    begin
        if (reset = '1' or (x = 0 and y = 0)) then
            x <= START_X;
            y <= START_Y;
			tile_x <= x;
			tile_y <= y;
        elsif rising_edge(clk_game) then
			

			
            -- Vertical Movement (UP/DOWN)
            case direction(1 downto 0) is
                when "00" => -- UP
                    if (is_wall(1) = '0') then
                        y <= y - 1;
                    end if;
                when "01" => -- DOWN
                    if (is_wall(3) = '0') then
                        y <= y + 1;
                    end if;
                when others => null;
            end case;

            -- Horizontal Movement (LEFT/RIGHT)
            case direction(3 downto 2) is
                when "10" => -- LEFT
                    if (is_wall(4) = '0') then
                        x <= x - 1;
                    end if;
                when "11" => -- RIGHT
                    if (is_wall(2) = '0') then
                        x <= x + 1;
                    end if;
                when others => null;
            end case;
--			
		tile_x <= x;
			tile_y <= y;
        end if;
    end process;

    pacman_x <= x;
    pacman_y <= y;


end Behavioral;