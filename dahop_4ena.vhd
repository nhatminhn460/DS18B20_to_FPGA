library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity dahop_4ena is
port 
(
    s  : in std_logic_vector(1 downto 0);
    i4 : in std_logic_vector(3 downto 0);
    o  : out std_logic
);
end dahop_4ena;

architecture arch of dahop_4ena is
begin
    process(s, i4)
    begin
        case s is
            when "00" => o <= i4(0);
            when "01" => o <= i4(1);
            when "10" => o <= i4(2);
            when others => o <= i4(3);
        end case;
    end process;
end arch;