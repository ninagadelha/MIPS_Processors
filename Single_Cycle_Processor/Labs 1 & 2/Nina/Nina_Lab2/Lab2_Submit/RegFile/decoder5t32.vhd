-------------------------------------------------------------------------
-- Joseph Zambreno
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- tb_dffg.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a simple VHDL testbench for the
-- edge-triggered flip-flop with parallel access and reset.
--
--
-- NOTES:
-- 8/19/16 by JAZ::Design created.
-- 11/25/19 by H3:Changed name to avoid name conflict with Quartus
--          primitives.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity decoder5t32 is
port(
input	: in std_logic_vector(4 downto 0);
output	: out std_logic_vector(31 downto 0));
end decoder5t32;

architecture dataflow of decoder5t32 is

begin

with input select

output <= "00000000000000000000000000000001" when "00000",
	  "00000000000000000000000000000010" when "00001";

end dataflow;