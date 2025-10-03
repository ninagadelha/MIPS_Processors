-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- tb_dmem.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the vhdl code to implement a fullAdder using structural VHDL
--
-- NOTES:
-- 9/5/2024 by H3::Created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;

entity tb_dmem is
generic (gCLK_HPER : time := 50 ns);
end tb_dmem;

architecture mixed of tb_dmem is

constant cCLK_PER : time := gCLK_HPER*2;
constant width : integer := 32;
constant DATA_WIDTH : natural := 32;
constant ADDR_WIDTH : natural := 10;

component mem is
generic(
DATA_WIDTH : natural := 32;
ADDR_WIDTH : natural := 10);

port(
clk	: in std_logic;
addr	: in std_logic_vector((ADDR_WIDTH-1) downto 0);
data	: in std_logic_vector((DATA_WIDTH-1) downto 0);
we	: in std_logic := '1';
q	: out std_logic_vector((DATA_WIDTH-1) downto 0));
end component;

signal s_clk	: std_logic;
signal s_addr	: std_logic_vector((ADDR_WIDTH-1) downto 0);
signal s_data	: std_logic_vector((DATA_WIDTH-1) downto 0);
signal s_we	: std_logic;
signal s_q	: std_logic_vector((DATA_WIDTH-1) downto 0);

begin

dmem : mem
port map(
clk => s_clk,
addr => s_addr,
data => s_data,
we => s_we,
q => s_q);

clocking : process
begin

s_clk <= '0';
wait for gCLK_HPER;
s_clk <= '1';
wait for gCLK_HPER;
end process;


testCases : process
begin

s_we <= '0';
s_addr <= "0000000000";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100000000";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000000001";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100000001";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000000010";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100000010";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000000011";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100000011";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000000100";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100000100";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000000101";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100000101";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000000110";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100000110";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000000111";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100000111";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000001000";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100001000";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000001001";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100001001";
wait for cCLK_PER;

s_we <= '0';
s_addr <= "0000001010";
wait for cCLK_PER;
s_data <= s_q;
s_we <= '1';
s_addr <= "0100001010";
wait for cCLK_PER;

wait;
end process;

end mixed;