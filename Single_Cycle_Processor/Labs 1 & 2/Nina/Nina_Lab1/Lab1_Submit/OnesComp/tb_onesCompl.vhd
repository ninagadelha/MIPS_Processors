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
use IEEE.std_logic_textio.all;  
library std;
use std.env.all;               
use std.textio.all; 

entity tb_onesCompl is
  generic(gCLK_HPER   : time := 10 ns);   
end tb_onesCompl;

architecture mixed of tb_onesCompl is

constant cCLK_PER	: time := gCLK_HPER * 2;
constant width		: integer :=32;

component onesCompl is
generic(N : integer :=32);
port(
input	: in std_logic_vector(N-1 downto 0);
output	: out std_logic_vector(N-1 downto 0));
end component;

signal CLK, reset	: std_logic := '0';

signal s_iA	: std_logic_vector(width-1 downto 0);
signal s_oF	: std_logic_vector(width-1 downto 0);

begin
DUTO: onesCompl
port map(
input => s_iA,
output => s_oF);

TestCases: process
begin

wait for gCLK_HPER/2;

s_iA <= "11111111111111111111111111111111";
wait for gCLK_HPER*2;

s_iA <= "00000000000000000000000000000000";
wait for gCLK_HPER*2;

s_iA <= "10101010101010101010101010101010";
wait for gCLK_HPER*2;

wait;
end process;

end mixed;

