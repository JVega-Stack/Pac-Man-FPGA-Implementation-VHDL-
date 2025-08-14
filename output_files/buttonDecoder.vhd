library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity button_direction_encoder is
    Port (
        btn_up    : in std_logic;
        btn_down  : in std_logic;
        btn_left  : in std_logic;
        btn_right : in std_logic;
        direction : out std_logic_vector(1 downto 0)
    );
end button_direction_encoder;

architecture Behavioral of button_direction_encoder is
begin
    process(btn_up, btn_down, btn_left, btn_right)
    begin
        if btn_up = '1' then
            direction <= "00"; -- UP
        elsif btn_down = '1' then
            direction <= "01"; -- DOWN
        elsif btn_left = '1' then
            direction <= "10"; -- LEFT
        elsif btn_right = '1' then
            direction <= "11"; -- RIGHT
        
        end if;
    end process;
end Behavioral;
