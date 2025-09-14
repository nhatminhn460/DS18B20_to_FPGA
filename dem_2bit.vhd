library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity dem_2bit is
port
(
    clk     : in std_logic;
    ena1khz : in std_logic;
    q       : out std_logic_vector(1 downto 0)
);
end dem_2bit;

architecture arch of dem_2bit is
    signal q_r, q_n : unsigned(1 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            q_r <= q_n;
        end if;
    end process;
    q_n <= q_r + 1 when ena1khz = '1' else q_r;
    q <= std_logic_vector(q_r);
end arch; 