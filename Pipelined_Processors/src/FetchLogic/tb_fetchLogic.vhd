-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- 
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the vhdl code to implement a fullAdder using structural VHDL
--
-- NOTES:
-- 9/5/2024 by H3::Created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.ALL;

entity tb_fetchLogic is
end tb_fetchLogic;

architecture mixed of tb_fetchLogic is

constant n : integer := 32;

component fetchLogic
port(
i_PC		: in std_logic_vector(31 downto 0);	--PC input
i_branch	: in std_logic_vector(1 downto 0);	--if branch instruction is present
i_branchAddy	: in std_logic_vector(31 downto 0); 	--branch addy
i_jump		: in std_logic;				--determines if j or jal
i_jumpAddy	: in std_logic_vector(25 downto 0);	--jump addy
i_jr		: in std_logic_vector(31 downto 0);	--jump register addy
i_jrSel		: in std_logic;				--selects jump register
i_zero		: in std_logic;				 
o_PC4		: out std_logic_vector(31 downto 0);	--PC+4 output
o_nextAddy	: out std_logic_vector(31 downto 0));	--next address 
end component;

signal s_PC		: std_logic_vector(31 downto 0);
signal s_branch		: std_logic_vector(1 downto 0);
signal s_branchAddy	: std_logic_vector(31 downto 0);
signal s_jump		: std_logic;
signal s_jumpAddy	: std_logic_vector(25 downto 0);
signal s_jr		: std_logic_vector(31 downto 0);
signal s_jrSel		: std_logic;
signal s_zero		: std_logic;
signal s_PC4		: std_logic_vector(31 downto 0);
signal s_nextAddy	: std_logic_vector(31 downto 0);

begin

DUT0: fetchLogic
port map(
i_PC => s_PC,
i_branch => s_branch,
i_branchAddy => s_branchAddy,
i_jump => s_jump,
i_jumpAddy => s_jumpAddy,
i_jr => s_jr,
i_jrSel => s_jrSel,
i_zero => s_zero,
o_PC4 => s_PC4,
o_nextAddy => s_nextAddy);

testing : process
begin

s_PC <= x"00000000";	--initial PC addy value
s_branch <= "00";
s_branchAddy <= x"00000000";
s_jump <= '0';
s_jumpAddy <= "00000000000000000000000000";
s_jr <= x"00000000";
s_jrSel <= '0';
s_zero <= '0';

--Test PC+4 and PC+8
wait for 100 ns;

--Test NOT BEQ
s_PC <= x"00004000";	
s_branch <= "01";
s_branchAddy <= x"12345678";
s_jump <= '0';		
s_jumpAddy <= "00000000000000000000000000";
s_jr <= x"00000000";
s_jrSel <= '0';
s_zero <= '0';			--s_zero=0 if no branch for beq
wait for 100 ns;

--Test BEQ
s_PC <= x"00004000";	
s_branch <= "01";
s_branchAddy <= x"12345678";
s_jump <= '0';		
s_jumpAddy <= "00000000000000000000000000";
s_jr <= x"00000000";
s_jrSel <= '0';
s_zero <= '1';			--s_zero=1 if branch for beq
wait for 100 ns;

--Test NOT BNE
s_PC <= x"00008000";	
s_branch <= "11";
s_branchAddy <= x"56781234";
s_jump <= '0';		
s_jumpAddy <= "00000000000000000000000000";
s_jr <= x"00000000";
s_jrSel <= '0';
s_zero <= '1';			--s_zero=1 if not branch for bne
wait for 100 ns;

--Test BNE
s_PC <= x"00008000";	
s_branch <= "11";
s_branchAddy <= x"56781234";
s_jump <= '0';		
s_jumpAddy <= "00000000000000000000000000";
s_jr <= x"00000000";
s_jrSel <= '0';
s_zero <= '0';			--s_zer0=0 if branch for bne
wait for 100 ns;

--Test jal
s_PC <= x"00004000";	
s_branch <= "00";
s_jump <= '1';
s_jumpAddy <= "00" & x"654321";
wait for 100 ns;

--Test Jump
s_branch <= "00";		--disable branch
s_jump <= '1';			--enable jump
s_jumpAddy <= "00" & x"123456";	--jump addy		
wait for 100 ns;

--Test Jr
s_jrSel <= '1';			--enable jr
s_jr <= x"87654321";		--jump reg addy
wait for 100 ns;

--Test PC+8
s_PC <= x"00000004";
wait for 100 ns;


wait for 100 ns;

end process;
end mixed;