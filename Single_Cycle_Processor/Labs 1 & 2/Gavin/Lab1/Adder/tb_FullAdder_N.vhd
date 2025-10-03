-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
-- tb_FullAdder_N.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for the mux2t1 unit.
--              
-- 2/6/25::Design created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_textio.all;  -- For logic types I/O
library std;
use std.textio.all;             -- For basic I/O

-- Usually name your testbench similar to below for clarity tb_<name>
-- TODO: change all instances of tb_TPU_MV_Element to reflect the new testbench.
entity tb_FullAdder_N is
  generic(gCLK_HPER   : time := 10 ns;   -- Generic for half of the clock cycle period
  		N : integer := 32);
end tb_FullAdder_N;

architecture mixed of tb_FullAdder_N is

-- Define the total clock period time
constant cCLK_PER  : time := gCLK_HPER * 2;

-- We will be instantiating our design under test (DUT), so we need to specify its
-- component interface.
-- TODO: change component declaration as needed.
component FullAdder_N is
    port(i_X          : in std_logic_vector(N-1 downto 0);
       i_Y         : in std_logic_vector(N-1 downto 0);
       i_C         : in std_logic;
       o_S          : out std_logic_vector(N-1 downto 0);
	o_C		: out std_logic);
end component;

-- Create signals for all of the inputs and outputs of the file that you are testing
-- := '0' or := (others => '0') just make all the signals start at an initial value of zero
-- TODO: change input and output signals as needed.
signal s_Cin	: std_logic := '0';
signal s_X	: std_logic_vector(N-1 downto 0) := x"0000000A";
signal s_Y	: std_logic_vector(N-1 downto 0) := x"00000005";
signal s_S 	: std_logic_vector(N-1 downto 0);
signal s_Cout 	: std_logic;

begin

  -- TODO: Actually instantiate the component to test and wire all signals to the corresponding
  -- input or output. Note that DUT0 is just the name of the instance that can be seen 
  -- during simulation. What follows DUT0 is the entity name that will be used to find
  -- the appropriate library component during simulation loading.
  DUT0: FullAdder_N
  port map(
            i_C     => s_Cin,
            i_X    => s_X,
            i_Y    => s_Y,
            o_S     => s_S,
		o_C     => s_Cout);
  --You can also do the above port map in one line using the below format: http://www.ics.uci.edu/~jmoorkan/vhdlref/compinst.html

  
  --This first process is to setup the test bench
  
  -- Assign inputs for each test case.
  -- TODO: add test cases as needed.
    P_TEST_CASES: process
  begin
    -- Test Case 1: Adding 0x0000000A (10) + 0x00000005 (5) 
    s_Cin <= '0';
    s_X   <= x"0000000A";  -- 10
    s_Y   <= x"00000005";  -- 5
    wait for gCLK_HPER;

    -- Test Case 2: Signed Overflow Test (0x7FFFFFFF + 0x00000001)
    s_Cin <= '0';
    s_X   <= x"7FFFFFFF";  -- Largest positive number in two's complement (2147483647)
    s_Y   <= x"00000001";  -- 1
    wait for gCLK_HPER;

    -- Test Case 3: Adding -2147483648 (0x80000000) and -1 (0xFFFFFFFF)
    s_Cin <= '0';
    s_X   <= x"80000000";  -- Largest negative number (-2147483648)
    s_Y   <= x"FFFFFFFF";  -- -1
    wait for gCLK_HPER;

    wait; -- End simulation
  end process;


end mixed;