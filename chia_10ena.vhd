library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity chia_10ena is
    port
    (
        clk     : in  std_logic;             -- clock he thong (50 MHz)
        ena5hz  : out std_logic;  
        ena1khz : out std_logic   
    );
end chia_10ena;

architecture arch of chia_10ena is
    constant F_CLK    : integer := 50000000; -- clock he thong (50 MHz)
    constant F_EN1K   : integer := 1000;     -- 1 kHz
    constant F_EN5    : integer := 5;        -- 5 Hz

    constant CNT_MAX1K : integer := F_CLK / F_EN1K; -- 50,000
    constant CNT_MAX5  : integer := F_CLK / F_EN5;  -- 10,000,000

    signal cnt1k : integer range 0 to CNT_MAX1K-1 := 0;
    signal cnt5  : integer range 0 to CNT_MAX5-1  := 0;

    signal ena1khz_r : std_logic := '0';
    signal ena5hz_r  : std_logic := '0';
begin

    process(clk)
    begin
        if rising_edge(clk) then
            -- Bo chia 1 kHz
            if cnt1k = CNT_MAX1K-1 then
                cnt1k     <= 0;
                ena1khz_r <= '1';
            else
                cnt1k     <= cnt1k + 1;
                ena1khz_r <= '0';
            end if;

            -- Bo chia 5 Hz
            if cnt5 = CNT_MAX5-1 then
                cnt5     <= 0;
                ena5hz_r <= '1';
            else
                cnt5     <= cnt5 + 1;
                ena5hz_r <= '0';
            end if;
        end if;
    end process;

    ena1khz <= ena1khz_r;
    ena5hz  <= ena5hz_r;
end arch;