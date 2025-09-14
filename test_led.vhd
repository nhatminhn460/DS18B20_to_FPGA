library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
use IEEE.NUMERIC_STD.ALL; 
entity test_led is port 
( 
    clk   : in std_logic; 
    anode : out std_logic_vector(3 downto 0); 
    sseg  : out std_logic_vector(7 downto 0) 
); 
end test_led; 

architecture arch of test_led is 
    signal ena1khz : std_logic; 
    signal dc_8led : std_logic_vector(3 downto 0) := "0000"; 
    signal ena_8led : std_logic_vector(3 downto 0) := "0000"; 
    signal led70 : std_logic_vector(3 downto 0) := "0100"; 
    signal led71 : std_logic_vector(3 downto 0) := "0010"; 
    signal led72 : std_logic_vector(3 downto 0) := "0001"; 
    signal led73 : std_logic_vector(3 downto 0) := "1000"; 
begin 
    ic1 : entity work.chia_10ena port map
    (
        clk => clk,
        ena1khz => ena1khz
    );
    ic2 : entity work.gm_ht_4led port map
    (
        ena1khz => ena1khz,
        clk => clk,
        led70 => led70,
        led71 => led71,
        led72 => led72,
        led73 => led73,
        dc_8led => dc_8led,
        ena_8led => ena_8led,
        sseg => sseg,
        anode => anode
    );
end arch;