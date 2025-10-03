-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- tb_barrel_shifter.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a barrel
-- shifter
--
--
-- NOTES:
-- 03/06/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_barrel_shifter is
end tb_barrel_shifter;

architecture behavior of tb_barrel_shifter is

    component barrel_shifter is
        Port (
            i_A     : in  std_logic_vector(31 downto 0);
            i_Shamt : in  std_logic_vector(4 downto 0);
            i_Arith : in  std_logic;  -- '1' for arithmetic shift (do not set to 1 for left shift)
            i_Left  : in  std_logic;  -- '1' for left shift, '0' for right shift
            o_Y     : out std_logic_vector(31 downto 0)
        );
    end component;

    signal s_A     : std_logic_vector(31 downto 0);
    signal s_Shamt : std_logic_vector(4 downto 0);
    signal s_Arith : std_logic;
    signal s_Left  : std_logic;
    signal s_Y     : std_logic_vector(31 downto 0);

begin

    DUT: barrel_shifter
        port map (
            i_A     => s_A,
            i_Shamt => s_Shamt,
            i_Arith => s_Arith,
            i_Left  => s_Left,
            o_Y     => s_Y
        );

    -- Test Process
    p_tb: process
    begin
        -- 1) Right Logical Shift by 1
        s_A     <= x"00000002";    -- Testing MSB with a 0
        s_Shamt <= "00001";
        s_Arith <= '0';
        s_Left  <= '0';
        wait for 100 ns;

        -- 2) Right Logical Shift by 2
        s_A     <= x"80000004";    -- Testing MSB with a 1
        s_Shamt <= "00010";
        s_Arith <= '0';
        s_Left  <= '0';
        wait for 100 ns;

        -- 3) Right Arithmetic Shift by 4
        s_A     <= x"80000010";    -- Testing MSB with a 1
        s_Shamt <= "00100";
        s_Arith <= '1';
        s_Left  <= '0';
        wait for 100 ns;

        -- 4) Right Arithmetic Shift by 8
        s_A     <= x"00000100";    -- Testing MSB with a 0
        s_Shamt <= "01000";
        s_Arith <= '1';
        s_Left  <= '0';
        wait for 100 ns;

        -- 5) Left Shift by 16
        s_A     <= x"00008001";	  -- Testing with LSB at 1 to ensure no sign extension occurs
        s_Shamt <= "10000";
        s_Arith <= '0';
        s_Left  <= '1';
        wait for 100 ns;

        -- 6) Left Shift by 12
        s_A     <= x"00008001";	  -- Testing with LSB at 1 to ensure no sign extension occurs
        s_Shamt <= "01100";
        s_Arith <= '1';		  -- Testing with improper signal config
        s_Left  <= '1';
        wait for 100 ns;

	-- 7) Max Shamt test
	s_A     <= x"80000001";
        s_Shamt <= "11111";
        s_Arith <= '0';
        s_Left  <= '0';
        wait for 100 ns;

	-- 8) Debugging test
	s_A     <= x"F0F0F0F0";
        s_Shamt <= "00010";
        s_Arith <= '0';
        s_Left  <= '1';
        wait for 100 ns;

        wait;
    end process p_tb;

end behavior;

