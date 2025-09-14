library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity hextobcd_8bit is
    port (
        sohex8bit : in  std_logic_vector(7 downto 0);
        donvi     : out std_logic_vector(3 downto 0);
        chuc      : out std_logic_vector(3 downto 0);
        tram      : out std_logic_vector(3 downto 0)
    );
end hextobcd_8bit;

architecture arch of hextobcd_8bit is
begin
    process(sohex8bit)
        variable bcd_hex : std_logic_vector(19 downto 0);
        variable i       : integer range 0 to 7;
    begin
        -- Khởi tạo: 12 bit BCD = 0, nối thêm 8 bit dữ liệu
        bcd_hex := (others => '0');
        bcd_hex(7 downto 0) := sohex8bit;

        -- Thuật toán Double Dabble
        for i in 0 to 7 loop
            -- Cộng 3 nếu nibble >= 5
            if unsigned(bcd_hex(11 downto 8)) >= 5 then
                bcd_hex(11 downto 8) := std_logic_vector(unsigned(bcd_hex(11 downto 8)) + 3);
            end if;
            if unsigned(bcd_hex(15 downto 12)) >= 5 then
                bcd_hex(15 downto 12) := std_logic_vector(unsigned(bcd_hex(15 downto 12)) + 3);
            end if;
            if unsigned(bcd_hex(19 downto 16)) >= 5 then
                bcd_hex(19 downto 16) := std_logic_vector(unsigned(bcd_hex(19 downto 16)) + 3);
            end if;

            -- Dịch trái 1 bit
            bcd_hex := bcd_hex(18 downto 0) & '0';
        end loop;

        -- Gán ra output
        donvi <= bcd_hex(11 downto 8);
        chuc  <= bcd_hex(15 downto 12);
        tram  <= bcd_hex(19 downto 16);
    end process;
end arch;