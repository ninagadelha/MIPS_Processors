-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


--  tb_decoder_5to32.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a
-- 5to32 bit decoder
--
--
-- NOTES:
-- 2/20/25::Design created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;

entity tb_decoder_5to32 is
    generic (
        gCLK_HPER : time := 50 ns  -- Clock half-period (not used, but included for consistency)
    );
end tb_decoder_5to32;

architecture behavior of tb_decoder_5to32 is

    -- Component Declaration for Decoder
    component decoder_5to32
        Port (
            i_SEL : in  STD_LOGIC_VECTOR(4 downto 0);
            o_OUT : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    -- Testbench Signals
    signal s_SEL : STD_LOGIC_VECTOR(4 downto 0);
    signal s_OUT : STD_LOGIC_VECTOR(31 downto 0);

begin

    -- Instantiate the DUT (Device Under Test)
    DUT: decoder_5to32
        port map (
            i_SEL => s_SEL,
            o_OUT => s_OUT
        );

    -- Test Process
    P_TB: process
    begin
        -- Apply different register addresses and observe one-hot output
        s_SEL <= "00000"; wait for 50 ns;
        s_SEL <= "00001"; wait for 50 ns;
        s_SEL <= "00010"; wait for 50 ns;
        s_SEL <= "00011"; wait for 50 ns;
        s_SEL <= "00100"; wait for 50 ns;
        s_SEL <= "00101"; wait for 50 ns;
        s_SEL <= "00110"; wait for 50 ns;
        s_SEL <= "00111"; wait for 50 ns;
        s_SEL <= "01000"; wait for 50 ns;
        s_SEL <= "01001"; wait for 50 ns;
        s_SEL <= "01010"; wait for 50 ns;
        s_SEL <= "01011"; wait for 50 ns;
        s_SEL <= "01100"; wait for 50 ns;
        s_SEL <= "01101"; wait for 50 ns;
        s_SEL <= "01110"; wait for 50 ns;
        s_SEL <= "01111"; wait for 50 ns;
        s_SEL <= "10000"; wait for 50 ns;
        s_SEL <= "10001"; wait for 50 ns;
        s_SEL <= "10010"; wait for 50 ns;
        s_SEL <= "10011"; wait for 50 ns;
        s_SEL <= "10100"; wait for 50 ns;
        s_SEL <= "10101"; wait for 50 ns;
        s_SEL <= "10110"; wait for 50 ns;
        s_SEL <= "10111"; wait for 50 ns;
        s_SEL <= "11000"; wait for 50 ns;
        s_SEL <= "11001"; wait for 50 ns;
        s_SEL <= "11010"; wait for 50 ns;
        s_SEL <= "11011"; wait for 50 ns;
        s_SEL <= "11100"; wait for 50 ns;
        s_SEL <= "11101"; wait for 50 ns;
        s_SEL <= "11110"; wait for 50 ns;
        s_SEL <= "11111"; wait for 50 ns;

        -- Finish simulation
        wait;
    end process;
  
end behavior;
