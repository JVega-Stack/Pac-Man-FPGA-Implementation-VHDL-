library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity start_screen is
    Port (
        clk        : in  STD_LOGIC;
        x          : in  INTEGER range 0 to 31;
        y          : in  INTEGER range 0 to 31;
        pixel_on   : out STD_LOGIC
    );
end start_screen;

architecture Behavioral of start_screen is
    type screen_array is array(0 to 31) of STD_LOGIC_VECTOR(31 downto 0);

    constant screen_data : screen_array := (
        0  => "00000000000000000000000000000000",
        1  => "00000000000000000000000000000000",
        2  => "01111101111101111101111101111100",
        3  => "00010001000101000100010000000100",  -- S T A
        4  => "00010001111101111100010001111100",  -- T T A
        5  => "00010000100101000100010001000000",  -- A R A
        6  => "00010001000101000100010001111100",  -- R T
        7  => "00000000000000000000000000000000",  -- T
        8  => "00001111101111101111101111100000",
        9  => "00000000101010101000100000100000",  -- G A M
        10 => "00001111101010101111101110100000",  -- A A A
        11 => "00000000101010101000101000100000",  -- M M M
        12 => "00001111101010101000101111100000",  -- E E E
        13 => "00000000000000000000000000000000",  -- E
        others => (others => '0')
    );
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if x >= 0 and x <= 31 and y >= 0 and y <= 31 then
                pixel_on <= screen_data(y)(x);
            else
                pixel_on <= '0';
            end if;
        end if;
    end process;
end Behavioral;

	 
