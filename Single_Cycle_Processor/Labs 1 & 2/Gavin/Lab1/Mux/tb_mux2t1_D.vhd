-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
-- tb_mux2t1.vhd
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
entity tb_mux2t1_D is
  generic(gCLK_HPER   : time := 10 ns);   -- Generic for half of the clock cycle period
end tb_mux2t1_D;

architecture mixed of tb_mux2t1_D is

-- Define the total clock period time
constant cCLK_PER  : time := gCLK_HPER * 2;

-- We will be instantiating our design under test (DUT), so we need to specify its
-- component interface.
-- TODO: change component declaration as needed.
component mux2t1_D is
  port(i_S           	: in std_logic;
    i_D0 		: in std_logic;
    i_D1 		: in std_logic;
    o_O 		: out std_logic);
end component;

-- Create signals for all of the inputs and outputs of the file that you are testing
-- := '0' or := (others => '0') just make all the signals start at an initial value of zero
-- TODO: change input and output signals as needed.
signal s_S	: std_logic := '0';
signal s_D0	: std_logic := '0';
signal s_D1	: std_logic := '0';
signal s_O 	: std_logic;

begin

  -- TODO: Actually instantiate the component to test and wire all signals to the corresponding
  -- input or output. Note that DUT0 is just the name of the instance that can be seen 
  -- during simulation. What follows DUT0 is the entity name that will be used to find
  -- the appropriate library component during simulation loading.
  DUT0: mux2t1_D
  port map(
            i_S     => s_S,
            i_D0    => s_D0,
            i_D1    => s_D1,
            o_O     => s_O);
  --You can also do the above port map in one line using the below format: http://www.ics.uci.edu/~jmoorkan/vhdlref/compinst.html

  
  --This first process is to setup the test bench
  i_S: process
  begin
    s_S <= '1';
    wait for cCLK_PER * 4;
    s_S <= '0';
    wait for cCLK_PER * 4;
  end process;

 i_D0: process
  begin
    s_D0 <= '1';
    wait for cCLK_PER * 2;
    s_D0 <= '0';
    wait for cCLK_PER * 2;
  end process;

 i_D1: process
  begin
    s_D1 <= '1';
    wait for cCLK_PER;
    s_D1 <= '0';
    wait for cCLK_PER;
  end process;
  
  -- Assign inputs for each test case.
  -- TODO: add test cases as needed.
  P_TEST_CASES: process
  begin
    wait for gCLK_HPER/2; -- for waveform clarity, I prefer not to change inputs on clk edges

    wait;
  end process;

end mixed;