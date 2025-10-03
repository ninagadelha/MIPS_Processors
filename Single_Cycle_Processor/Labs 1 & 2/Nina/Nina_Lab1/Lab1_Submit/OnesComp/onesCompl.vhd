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

entity onesCompl is
generic(N: integer := 32);

port(
input	: in std_logic_vector(N-1 downto 0);
output	: out std_logic_vector(N-1 downto 0));

end onesCompl;

architecture components of onesCompl is

component invg is
port(
i_A	: in std_logic;
o_F	: out std_logic);
end component;

begin
G_NBit_MUX:for i in 0 to N-1 generate
notgate:invg port map(
i_A => input(i),
o_F => output(i));

end generate G_NBit_MUX;
end components;