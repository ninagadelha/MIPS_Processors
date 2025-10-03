-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
-- tb_AddSub_N.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for the tb_AddSub_N unit.
--              
-- 2/6/25::Design created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_textio.all;
library std;
use std.textio.all;

entity tb_AddSub_N is
  generic(gCLK_HPER   : time := 10 ns;   -- Generic for half of the clock cycle period
  		N : integer := 32);
end tb_AddSub_N;

architecture mixed of tb_AddSub_N is

constant cCLK_PER  : time := gCLK_HPER * 2;

component AddSub_N is
    generic(N : integer := 32);
    port(
      i_A         : in  std_logic_vector(N-1 downto 0);
      i_B         : in  std_logic_vector(N-1 downto 0);
      i_nAdd_Sub  : in  std_logic;  			-- 0 => Add, 1 => Sub
      o_S         : out std_logic_vector(N-1 downto 0);
      o_C         : out std_logic
    );
  end component;

  signal s_nAddSub : std_logic := '0';
  signal s_A       : std_logic_vector(N-1 downto 0) := (others => '0');
  signal s_B       : std_logic_vector(N-1 downto 0) := (others => '0');
  signal s_S       : std_logic_vector(N-1 downto 0);
  signal s_Cout    : std_logic;

begin

DUT0: AddSub_N
    generic map(
      N => N  -- Pass down generic if needed, else use default
    )
    port map(
      i_A        => s_A,
      i_B        => s_B,
      i_nAdd_Sub => s_nAddSub,
      o_S        => s_S,
      o_C        => s_Cout
    );
  
P_TEST_CASES: process
  begin
    -- Test Case 1: Add two small positive numbers
    -- Example: 0x0000000A (decimal 10) + 0x00000005 (decimal 5)
    s_nAddSub <= '0';             -- 0 => Add
    s_A       <= x"0000000A";
    s_B       <= x"00000005";
    wait for gCLK_HPER;

    -- Test Case 2: Subtract two small positive numbers
    -- Example: 10 - 5
    s_nAddSub <= '1';             -- 1 => Sub
    s_A       <= x"0000000A";
    s_B       <= x"00000005";
    wait for gCLK_HPER;

    -- Test Case 3: Add with potential positive overflow
    -- Example: 0x7FFFFFFF (+2147483647) + 0x00000001 (+1)
    -- Result should be 0x80000000 (-2147483648 in 2's complement).
    s_nAddSub <= '0';             
    s_A       <= x"7FFFFFFF";
    s_B       <= x"00000001";
    wait for gCLK_HPER;

    -- Test Case 4: Subtraction resulting in a negative value
    -- Example: 5 - 10 = -5
    -- i_A = 5, i_B = 10 => result is 0xFFFFFFFB in 2's complement for 32-bit.
    s_nAddSub <= '1';
    s_A       <= x"00000005";
    s_B       <= x"0000000A";
    wait for gCLK_HPER;

    -- Test Case 5: Subtract two negative numbers
    -- Example: (-2) - (-4) => (-2) + 4 => +2
    -- In 32-bit 2's complement: -2 = 0xFFFFFFFE, -4 = 0xFFFFFFFC
    s_nAddSub <= '1';
    s_A       <= x"FFFFFFFE";  -- -2
    s_B       <= x"FFFFFFFC";  -- -4 => so -2 - (-4) = +2
    wait for gCLK_HPER;

    wait; -- End simulation
  end process;


end mixed;