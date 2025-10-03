-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


--  tb_mips_reg_file.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a
-- 32 register file for a mips ISA
--
--
-- NOTES:
-- 2/20/25::Design created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_mips_reg_file is
end tb_mips_reg_file;

architecture behavior of tb_mips_reg_file is

    component mips_reg_file
        Port (
            i_CLK      : in  STD_LOGIC;
            i_RST      : in  STD_LOGIC;
            i_RS       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RT       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RD       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RD_DATA  : in  STD_LOGIC_VECTOR(31 downto 0);
            o_RS_DATA  : out STD_LOGIC_VECTOR(31 downto 0);
            o_RT_DATA  : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal s_CLK     : STD_LOGIC := '0';
    signal s_RST     : STD_LOGIC := '1';
    signal s_RS      : STD_LOGIC_VECTOR(4 downto 0);
    signal s_RT      : STD_LOGIC_VECTOR(4 downto 0);
    signal s_RD      : STD_LOGIC_VECTOR(4 downto 0);
    signal s_RD_DATA : STD_LOGIC_VECTOR(31 downto 0);
    signal s_RS_DATA : STD_LOGIC_VECTOR(31 downto 0);
    signal s_RT_DATA : STD_LOGIC_VECTOR(31 downto 0);

    constant gCLK_HPER : time := 50 ns;
begin

    DUT: mips_reg_file
        port map (
            i_CLK     => s_CLK,
            i_RST     => s_RST,
            i_RS      => s_RS,
            i_RT      => s_RT,
            i_RD      => s_RD,
            i_RD_DATA => s_RD_DATA,
            o_RS_DATA => s_RS_DATA,
            o_RT_DATA => s_RT_DATA
        );

    -- Clock Process
    P_CLK: process
    begin
        while true loop
            s_CLK <= '0';
            wait for gCLK_HPER;
            s_CLK <= '1';
            wait for gCLK_HPER;
        end loop;
    end process;

    -- Test Process
    P_TB: process
    begin
        -- Reset the reg's
        s_RST <= '1';
        wait for gCLK_HPER * 2;
        s_RST <= '0';

        -- Write to reg 1
        s_RD  <= "00001"; -- $1
        s_RD_DATA  <= X"AAAAAAAA"; 
        wait for gCLK_HPER * 2;

        -- Write to reg 2
        s_RD  <= "00010"; -- $2
        s_RD_DATA  <= X"BBBBBBBB";
        wait for gCLK_HPER * 2;

        -- Disable write
        s_RD  <= "00000"; -- $0, except that you cannot write to $0 so it does not write

        -- Read from $1 and $2
        s_RS  <= "00001"; -- Read $1
        s_RT  <= "00010"; -- Read $2
        wait for gCLK_HPER * 2;

        -- Read from Register $0 (should always be zero, and not change from setting RD_DATA to it)
        s_RS  <= "00000"; -- Read $0
        wait for gCLK_HPER * 2;

        wait;
    end process;

end behavior;
