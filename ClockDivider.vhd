library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_divider is
    Port (
        clk_50mhz : in  std_logic;
        reset     : in  std_logic;
        clk_25mhz : out std_logic;
        clk_game  : out std_logic
    );
end clock_divider;

architecture Behavioral of clock_divider is
    signal pixel_clk      : std_logic := '0';
    signal game_clk       : std_logic := '0';
    signal game_counter   : unsigned(24 downto 0) := (others => '0');  -- 25-bit counter

    constant GAME_TOGGLE : unsigned(24 downto 0) := to_unsigned(12_500_000, 25); -- 0.5s (2Hz) at 25MHz
begin

    -- Pixel clock: divide 50MHz by 2 → 25MHz
    process(clk_50mhz)
    begin
        if rising_edge(clk_50mhz) then
            pixel_clk <= not pixel_clk;
        end if;
    end process;

    clk_25mhz <= pixel_clk;

    -- Game clock: count 25MHz cycles to toggle every 0.5s
    process(pixel_clk, reset)
    begin
        if reset = '1' then
            game_counter <= (others => '0');
            game_clk     <= '0';
        elsif rising_edge(pixel_clk) then
            if game_counter = GAME_TOGGLE then
                game_counter <= (others => '0');
                game_clk     <= not game_clk;
            else
                game_counter <= game_counter + 1;
            end if;
        end if;
    end process;

    clk_game <= game_clk;
end Behavioral;
