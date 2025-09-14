library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity decoder is
port 
(
    so_gma  : in  std_logic_vector(3 downto 0);
    ena, dp : in  std_logic;
    sseg    : out std_logic_vector(7 downto 0)
);
end decoder;

architecture Behavioral of decoder is
    signal ss7 : std_logic_vector(6 downto 0);
    signal ss8 : std_logic_vector(7 downto 0);
begin
    ss8 <= dp & ss7;
    sseg <= ss8 when ena = '0' else x"FF";  --sseg : .abcdefg

    process(so_gma)
    begin
        case so_gma is
            -- anode chung: abcdefg
            when "0000" => ss7 <= "0000001"; -- 0
            when "0001" => ss7 <= "1001111"; -- 1
            when "0010" => ss7 <= "0010010"; -- 2
            when "0011" => ss7 <= "0000110"; -- 3
            when "0100" => ss7 <= "1001100"; -- 4
            when "0101" => ss7 <= "0100100"; -- 5
            when "0110" => ss7 <= "0100000"; -- 6
            when "0111" => ss7 <= "0001111"; -- 7
            when "1000" => ss7 <= "0000000"; -- 8
            when "1001" => ss7 <= "0000100"; -- 9
            when others => ss7 <= "1111111"; -- tắt hết
        end case;
    end process;
end Behavioral;