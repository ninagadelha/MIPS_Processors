-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


--  tb_mux_32to1.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a
-- 32to1 bit multiplexor
--
--
-- NOTES:
-- 2/20/25::Design created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_mux_32to1 is
    generic (
        gCLK_HPER : time := 50 ns
    );
end tb_mux_32to1;

architecture behavior of tb_mux_32to1 is

    -- Component Declaration
    component mux_32to1
        Port (
            i_SEL : in  STD_LOGIC_VECTOR(4 downto 0);
            i_IN  : in  STD_LOGIC_VECTOR(1023 downto 0);
            o_OUT : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    -- Signals
    signal s_SEL : STD_LOGIC_VECTOR(4 downto 0);
    signal s_IN  : STD_LOGIC_VECTOR(1023 downto 0);
    signal s_OUT : STD_LOGIC_VECTOR(31 downto 0);

begin

    -- Instantiate the DUT
    DUT: mux_32to1
        port map (
            i_SEL => s_SEL,
            i_IN  => s_IN,
            o_OUT => s_OUT
        );

    -- Testbench Process
    P_TB: process
    begin
        -- Initialize input with test patterns
        s_IN <= (others => '0');
        s_IN(31 downto 0)    <= X"AAAAAAAA";
        s_IN(63 downto 32)   <= X"BBBBBBBB";
        s_IN(95 downto 64)   <= X"CCCCCCCC";
        s_IN(127 downto 96)  <= X"DDDDDDDD";
        s_IN(159 downto 128) <= X"EEEEEEEE";
        s_IN(191 downto 160) <= X"FFFFFFFF";

        -- Test various selection values
        s_SEL <= "00000"; wait for 50 ns;  -- Expect AAAAAAAA
        s_SEL <= "00001"; wait for 50 ns;  -- Expect BBBBBBBB
        s_SEL <= "00010"; wait for 50 ns;  -- Expect CCCCCCCC
        s_SEL <= "00011"; wait for 50 ns;  -- Expect DDDDDDDD
        s_SEL <= "00100"; wait for 50 ns;  -- Expect EEEEEEEE
        s_SEL <= "00101"; wait for 50 ns;  -- Expect FFFFFFFF
        s_SEL <= "11111"; wait for 50 ns;  -- Expect 00000000 (default case)

        wait;
    end process;
  
end behavior;
