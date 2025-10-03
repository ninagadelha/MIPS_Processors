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

entity bitWidthExtender is
port(
signVal	: in std_logic;
input	: in std_logic_vector(15 downto 0);
output	: out std_logic_vector(31 downto 0));
end bitWidthExtender;

architecture mixed of bitWidthExtender is
begin

process(input, signVal)
begin
if signVal = '0' then
  output <= (31 downto 16 => '0') & input(15 downto 0);
else
  output <= (31 downto 16 => input(15)) & input(15 downto 0);
end if;
end process;

end mixed;