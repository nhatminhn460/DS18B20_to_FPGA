library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity giaima_24h is
port
(
    i : in std_logic_vector(1 downto 0);
    o : out std_logic_vector(3 downto 0)
);
end giaima_24h;

architecture arch of giaima_24h is
begin
    o <= "0001" when i = "00" else
         "0010" when i = "01" else
         "0100" when i = "10" else
         "1000";
end arch;