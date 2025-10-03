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

entity Nbit_onesCompl is
generic(N: integer := 32);

port(
input	: in std_logic_vector(N-1 downto 0);
output	: out std_logic_vector(N-1 downto 0));

end Nbit_onesCompl;

architecture mixed of Nbit_onesCompl is

begin
onesComp : for i in 0 to n-1 generate
output(i) <= NOT input(i);
end generate onesComp;

end mixed;