-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- tb_fullAdder.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: tb_mux2to1
--
-- NOTES:
-- 9/5/2024 by H3::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_textio.all;  
library std;
use std.env.all;               
use std.textio.all;           

entity tb_mux2to1 is
  generic(gCLK_HPER   : time := 10 ns);   
end tb_mux2to1;

architecture mixed of tb_mux2to1 is

constant cCLK_PER  : time := gCLK_HPER * 2;

component mux2to1_structural is
port(
i_d0	: in std_logic;
i_d1	: in std_logic;
i_s	: in std_logic;
o_O	: out std_logic);

end component;

signal CLK, reset	: std_logic := '0';

signal s_id0	: std_logic;
signal s_id1	: std_logic;
signal s_is	: std_logic;
signal s_oO	: std_logic;

begin

DUTO: mux2to1_structural

port map(
i_d0 => s_id0,
i_d1 => s_id1,
i_s => s_is,
o_O => s_oO);

TestCases: process
begin

wait for gCLK_HPER/2;

s_id0 <= '0';
s_id1 <= '0';
s_is <= '0';
wait for gCLK_HPER*2;

s_id0 <= '0';
s_id1 <= '0';
s_is <= '1';
wait for gCLK_HPER*2;

s_id0 <= '0';
s_id1 <= '1';
s_is <= '0';
wait for gCLK_HPER*2;

s_id0 <= '0';
s_id1 <= '1';
s_is <= '1';
wait for gCLK_HPER*2;

s_id0 <= '1';
s_id1 <= '0';
s_is <= '0';
wait for gCLK_HPER*2;

s_id0 <= '1';
s_id1 <= '0';
s_is <= '1';
wait for gCLK_HPER*2;

s_id0 <= '1';
s_id1 <= '1';
s_is <= '0';
wait for gCLK_HPER*2;

s_id0 <= '1';
s_id1 <= '1';
s_is <= '1';
wait for gCLK_HPER*2;

wait;
end process;

end mixed;


