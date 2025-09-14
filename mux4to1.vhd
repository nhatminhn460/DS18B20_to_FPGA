library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mux4to1 is
port
(
    s  : in std_logic_vector(1 downto 0);
    i0 : in std_logic_vector(3 downto 0);
    i1 : in std_logic_vector(3 downto 0);
    i2 : in std_logic_vector(3 downto 0);
    i3 : in std_logic_vector(3 downto 0);
    o  : out std_logic_vector(3 downto 0)
);
end mux4to1;

architecture arch of mux4to1 is
begin
    o <= i0 when s = "00" else
         i1 when s = "01" else
         i2 when s = "10" else
         i3;
end arch;