library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity do_nd_ds18b20_ht7d is
port
(
    clk     : in std_logic;
    ds18b20 : inout std_logic;
    btn0    : in std_logic;
    led     : out std_logic_vector(3 downto 0);
    sseg    : out std_logic_vector(7 downto 0);
    anode   : out std_logic_vector(3 downto 0)
);
end do_nd_ds18b20_ht7d;

architecture arch of do_nd_ds18b20_ht7d is

signal dc_4led  : std_logic_vector(3 downto 0);       -- cham led nhan biet có cam bien khong
signal ena_4led : std_logic_vector(3 downto 0);       -- dieu khien led hien thi
signal nhiet_do : std_logic_vector(11 downto 0);

signal ndo_ng   : std_logic_vector(7 downto 0);
signal ndo_tp   : std_logic_vector(3 downto 0);

signal nd_dv    : std_logic_vector(3 downto 0);
signal nd_ch    : std_logic_vector(3 downto 0);
signal nd_tr    : std_logic_vector(3 downto 0);

signal rst      : std_logic;
signal ds_pre   : std_logic;
signal ena1khz  : std_logic;

begin

    rst <= btn0;
    dc_4led <= "1111" when ds_pre = '0' else "0000";  -- den sang la khong thay cam bien
    
    ena_4led(3) <= '1';
    ena_4led(2) <= '1' when nd_tr = "0000" else '0';
    ena_4led(1 downto 0) <= "00";

    ndo_ng <= nhiet_do(11 downto 4);
    ndo_tp <= nhiet_do(3 downto 0);
    led <= ndo_tp;

    ic1 : entity work.ds18b20_control port map
    (
        clk => clk,
        rst => rst,
        ds18b20 => ds18b20,
        nhiet_do => nhiet_do,
        ds_pre => ds_pre
    );
    ic2 : entity work.chia_10ena port map
    (
        clk => clk,
        ena1khz => ena1khz
    );
    ic3 : entity work.hextobcd_8bit port map
    (
        sohex8bit => ndo_ng,
        donvi => nd_dv,
        chuc => nd_ch,
        tram => nd_tr
    );
    ic4 : entity work.gm_ht_4led port map
    (
        clk => clk,
        ena1khz => ena1khz,
        led70 => nd_dv,
        led71 => nd_ch,
        led72 => nd_tr,
        led73 => x"1",
        anode => anode,
        sseg => sseg,
        dc_4led => dc_4led,
        ena_4led => ena_4led
    );
end arch;