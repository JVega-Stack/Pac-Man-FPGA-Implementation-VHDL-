library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ghost_sprite_rom is
    Port (
        row    : in integer range 0 to 7;
        column : in integer range 0 to 7;
        pixel  : out std_logic
    );
end ghost_sprite_rom;

architecture Behavioral of ghost_sprite_rom is
    type rom_array is array (0 to 7) of std_logic_vector(7 downto 0);
    constant ghost_rom : rom_array := (
        "00111100",  -- ..████..
        "01111110",  -- .██████.
        "11111111",  -- ████████
        "11111111",  -- ████████
        "11011011",  -- ██░██░██  (eyes)
        "11111111",  -- ████████
        "10101010",  -- █░█░█░█
        "11111111"   -- ████████
    );
begin
    pixel <= ghost_rom(row)(7 - column); -- horizontal flip for proper display
end Behavioral;
