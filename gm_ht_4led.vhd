library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity gm_ht_4led is
port
(
    ena1khz  : in std_logic;
    clk      : in std_logic;
    led70    : in std_logic_vector(3 downto 0);
    led71    : in std_logic_vector(3 downto 0);
    led72    : in std_logic_vector(3 downto 0);
    led73    : in std_logic_vector(3 downto 0);
    dc_4led  : in std_logic_vector(3 downto 0);
    ena_4led : in std_logic_vector(3 downto 0);
    sseg     : out std_logic_vector(7 downto 0);
    anode    : out std_logic_vector(3 downto 0)
);
end gm_ht_4led;

architecture arch of gm_ht_4led is
    signal s2b : std_logic_vector(1 downto 0);
    signal so_gma : std_logic_vector(3 downto 0);
    signal ena_dc, ena_led : std_logic;
begin
    ic1 : entity work.dem_2bit port map
    (
        ena1khz => ena1khz,
        clk => clk,
        q => s2b
    );
    ic2 : entity work.dahop_4dc port map
    (
        s => s2b,
        i4 => dc_4led,
        o => ena_dc
    );
    ic3 : entity work.dahop_4ena port map
    (
        s => s2b,
        i4 => ena_4led,
        o => ena_led
    );
    ic4 : entity work.mux4to1 port map
    (
        s => s2b,
        i0 => led70,
        i1 => led71,
        i2 => led72,
        i3 => led73,
        o => so_gma
    );
    ic5 : entity work.giaima_24h port map
    (
        i => s2b,
        o => anode
    );
    ic6 : entity work.decoder port map
    (
        so_gma => so_gma,
        ena => ena_led,
        dp => ena_dc,
        sseg => sseg
    );
end arch;