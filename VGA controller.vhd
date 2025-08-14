library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga_controller is
    Port (
        clk_25MHz : in std_logic;
        pacman_x  : in integer range 0 to 31;
        pacman_y  : in integer range 0 to 31;
        hsync     : out std_logic;
        vsync     : out std_logic;
        red       : out std_logic_vector (3 downto 0);
        green     : out std_logic_vector (3 downto 0);
        blue      : out std_logic_vector (3 downto 0);
		  reset 		: in std_logic
    );
end vga_controller;

architecture Behavioral of vga_controller is

	signal tile_x   : integer range 0 to 31 := 0;
	signal tile_y   : integer range 0 to 31 := 0;
	signal is_wall  : std_logic_vector(4 downto 0);
	signal is_point : std_logic;
	
    signal h_count  : integer range 0 to 799 := 0;
    signal v_count  : integer range 0 to 524 := 0;
	 
	  -- NEW: Sprite ROM signals
signal sprite_row : integer range 0 to 7;
signal sprite_col : integer range 0 to 7;
signal pixel_on   : std_logic;

--ghost implementation
signal ghost1_x : integer range 0 to 31 := 15;
signal ghost1_y : integer range 0 to 31 := 15;
signal ghost2_x : integer range 0 to 31 := 17;
signal ghost2_y : integer range 0 to 31 := 15;

signal ghost_sprite_row : integer range 0 to 7;
signal ghost_sprite_col : integer range 0 to 7;
signal ghost_pixel_on   : std_logic;

signal ate_point : std_logic;

signal start_pixel : std_logic;



begin

    lvl_controller: entity work.level_controller
        port map (
            tile_x   => tile_x,
            tile_y   => tile_y,
			is_wall  => is_wall,
			is_point => is_point,
			eat_point => ate_point
        );
		  

-- Instantiate the ROM module
start_rom_inst : entity work.start_screen
    port map (
        clk      => clk_25MHz,
        x        => tile_x, -- 0 to 31
        y        => tile_y, -- 0 to 31
        pixel_on => start_pixel
    );			
			
			      
        

				
		  
		  -- NEW: Sprite ROM instance
pacman_sprite: entity work.pacman_sprite_rom
    port map (
        row    => sprite_row,
        column => sprite_col,
        pixel  => pixel_on
    );
	 
	 --ghost sprite rom instance
	 
ghost_sprite: entity work.ghost_sprite_rom
    port map (
        row    => ghost_sprite_row,
        column => ghost_sprite_col,
        pixel  => ghost_pixel_on
    );

    -- Pixel counters
    process(clk_25MHz)
    begin
        if rising_edge(clk_25MHz) then
            if h_count = 799 then
                h_count <= 0;
                if v_count = 524 then
                    v_count <= 0;
                else
                    v_count <= v_count + 1;
                end if;
            else
                h_count <= h_count + 1;
            end if;
        end if;
    end process;

    -- Sync signals
    hsync <= '0' when (h_count >= 656 and h_count < 752) else '1';
    vsync <= '0' when (v_count >= 490 and v_count < 492) else '1';

    -- Rendering logic
process(h_count, v_count, pacman_x, pacman_y, reset)
begin
    if (h_count < 640 and v_count < 480) then
        tile_x <= h_count / 15;
        tile_y <= v_count / 15;

        if reset = '1' then
            -- START SCREEN rendering
            if start_pixel = '1' then
                red   <= "1111";
                green <= "1111";
                blue  <= "0000"; -- white text
            else
                red   <= "0000";
                green <= "0000";
                blue  <= "0000"; -- black background
            end if;

        else
            -- === GAME RENDERING ===

            -- Draw Pac-Man
            if (tile_x = pacman_x and tile_y = pacman_y) then
                if (h_count mod 15 < 15 and v_count mod 15 < 15) then
                    sprite_row <= (v_count mod 15) / 2;
                    sprite_col <= (h_count mod 15) / 2;

                    if pixel_on = '1' then
                        red   <= "1111";
                        green <= "1111";
                        blue  <= "0000";
                    else
                        red   <= "0000";
                        green <= "0000";
                        blue  <= "0000";
                    end if;
                else
                    red   <= "0000";
                    green <= "0000";
                    blue  <= "0000";
                end if;

            -- Draw Ghost 1
            elsif (tile_x = ghost1_x and tile_y = ghost1_y) then
                if (h_count mod 15 < 15 and v_count mod 15 < 15) then
                    ghost_sprite_row <= (v_count mod 15) / 2;
                    ghost_sprite_col <= (h_count mod 15) / 2;

                    if ghost_pixel_on = '1' then
                        red   <= "1111";
                        green <= "0000";
                        blue  <= "1111";
                    else
                        red   <= "0000";
                        green <= "0000";
                        blue  <= "0000";
                    end if;
                else
                    red   <= "0000";
                    green <= "0000";
                    blue  <= "0000";
                end if;

            -- Draw Ghost 2
            elsif (tile_x = ghost2_x and tile_y = ghost2_y) then
                if (h_count mod 15 < 15 and v_count mod 15 < 15) then
                    ghost_sprite_row <= (v_count mod 15) / 2;
                    ghost_sprite_col <= (h_count mod 15) / 2;

                    if ghost_pixel_on = '1' then
                        red   <= "0000";
                        green <= "1111";
                        blue  <= "1111";
                    else
                        red   <= "0000";
                        green <= "0000";
                        blue  <= "0000";
                    end if;
                else
                    red   <= "0000";
                    green <= "0000";
                    blue  <= "0000";
                end if;

            -- Draw wall
            elsif (is_wall(0) = '1') then
                red   <= "0000";
                green <= "0000";
                blue  <= "1111";

            -- Draw point
            elsif (is_point = '1') and
                ((h_count mod 15 = 6) or (h_count mod 15 = 7) or (h_count mod 15 = 8) or (h_count mod 15 = 9)) and
                ((v_count mod 15 = 6) or (v_count mod 15 = 7) or (v_count mod 15 = 8) or (v_count mod 15 = 9)) then
                red   <= "1111";
                green <= "1111";
                blue  <= "0000";

            else
                red   <= "0000";
                green <= "0000";
                blue  <= "0000";
            end if;
        end if;
    else
        red   <= "0000";
        green <= "0000";
        blue  <= "0000";
    end if;
end process;
end Behavioral;