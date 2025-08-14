library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pacman_top is
    Port (
        clk      : in std_logic;  -- 50MHz base clock
        hsync    : out std_logic;
        vsync    : out std_logic;
        red      : out std_logic_vector(3 downto 0);
        green    : out std_logic_vector(3 downto 0);
        blue     : out std_logic_vector(3 downto 0);
        btn_up   : in std_logic;
        btn_down : in std_logic;
        btn_left : in std_logic;
        btn_right: in std_logic;
		  master_reset : in std_logic
    );
end pacman_top;

architecture Behavioral of pacman_top is

    signal clk_25MHz : std_logic;
    signal game_clk  : std_logic;
    signal pacman_x  : integer range 0 to 31 := 1;
    signal pacman_y  : integer range 0 to 23 := 1;
    signal sw : std_logic_vector(3 downto 0);

    signal ghost1_x_out, ghost1_y_out : integer range 0 to 31;
    signal ghost2_x_out, ghost2_y_out : integer range 0 to 31;

begin

    sw(0) <= btn_up;
    sw(1) <= btn_down;
    sw(2) <= btn_left;
    sw(3) <= btn_right;

    -- Clock Divider
    clkdiv_inst: entity work.clock_divider
        port map (
            clk_50mhz => clk,
            clk_25mhz => clk_25MHz,
            clk_game  => game_clk,
            reset     => master_reset
        );

    -- Movement Controller
    move_inst: entity work.movement_controller
        port map (
            clk_game  => game_clk,
            reset     => master_reset,
            direction => sw,
            pacman_x  => pacman_x,
            pacman_y  => pacman_y
        );

    -- VGA Controller
    vga_inst: entity work.vga_controller
        port map (
            clk_25MHz => clk_25MHz,
            pacman_x  => pacman_x,
            pacman_y  => pacman_y,
            hsync     => hsync,
            vsync     => vsync,
            red       => red,
            green     => green,
            blue      => blue,
            reset     => master_reset

        );

end Behavioral;
