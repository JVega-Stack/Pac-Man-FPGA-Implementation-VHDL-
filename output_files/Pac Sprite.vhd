library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pacman_sprite_rom is
    Port (
        row    : in integer range 0 to 7;
        column : in integer range 0 to 7;
        pixel  : out std_logic
    );
end pacman_sprite_rom;

architecture Behavioral of pacman_sprite_rom is
    type sprite_array is array (0 to 7) of std_logic_vector(7 downto 0);
    constant sprite_data : sprite_array := (
    "00011000",
    "00111100",
    "01111110",
    "01111000",
    "01111110",
    "00111100",
    "00011000",
    "00000000"
);
begin
    process(row, column)
    begin
        if row >= 0 and row <= 7 and column >= 0 and column <= 7 then
            pixel <= sprite_data(row)(7 - column);  -- MSB is leftmost
        else
            pixel <= '0';
        end if;
    end process;
end Behavioral;

