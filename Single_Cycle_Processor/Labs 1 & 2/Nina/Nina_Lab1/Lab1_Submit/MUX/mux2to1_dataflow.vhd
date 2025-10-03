-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mux2t1_N.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: structural 2-to-1 mux
--
--
-- NOTES:
-- 9/2/2024 by H3::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux2to1_dataflow is
port(
i_d0	: in std_logic;
i_d1	: in std_logic;
i_s	: in std_logic;
o_O	: out std_logic);

end mux2to1_dataflow;

architecture selection of mux2to1_dataflow is
begin

o_O <= i_d0 when (i_s = '0') else
	i_d1;

end selection;