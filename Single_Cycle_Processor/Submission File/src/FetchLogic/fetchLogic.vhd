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

entity fetchLogic is
	generic (n : integer := 32);
port(
i_PC		: in std_logic_vector(n-1 downto 0);	--PC input
i_branch	: in std_logic_vector(1 downto 0);	--if branch instruction is present
i_branchAddy	: in std_logic_vector(31 downto 0);	--branch addy
i_jump		: in std_logic;				--determines if j or jal
i_jumpAddy	: in std_logic_vector(25 downto 0);	--jump addy
i_jr		: in std_logic_vector(n-1 downto 0);	--jump register addy
i_jrSel		: in std_logic;				--selects jump register
i_zero		: in std_logic;				--if i_zero=1 --> branch on beq, no branch on bne; if i_zero=0 --> branch on bne, no branch on beq
o_PC4		: out std_logic_vector(n-1 downto 0);	--PC+4 output
o_nextAddy	: out std_logic_vector(n-1 downto 0));	--next address (output)
end fetchLogic;

architecture mixed of fetchLogic is

component mux2t1_N is
  generic(N : integer := 32); 
port(
i_S          : in std_logic;
i_D0         : in std_logic_vector(N-1 downto 0);
i_D1         : in std_logic_vector(N-1 downto 0);
o_O          : out std_logic_vector(N-1 downto 0));
end component;

component MIPS_Ext is
port(
i_Imm	: in std_logic_vector(15 downto 0);
i_ExtOp	: in std_logic;
o_Imm	: out std_logic_vector(31 downto 0));
end component;

component FullAdder_N is
  generic(N : integer := 32); 
port(
i_C		: in std_logic;
i_X		: in std_logic_vector(n-1 downto 0);
i_Y		: in std_logic_vector(n-1 downto 0);
o_S		: out std_logic_vector(n-1 downto 0);
o_C		: out std_logic);
end component;

signal s_ifBranch		: std_logic;				--if branch determiner sig
signal s_branchPC		: std_logic_vector(n-1 downto 0);	--PC+4 + braqnch addy sig
signal s_branchOrPC		: std_logic_vector(n-1 downto 0);	--pc+4 or banch addy determiner sig
signal s_shiftedBranchAddy	: std_logic_vector(n-1 downto 0);	--shifted branch addy sig (left shift by 2)
signal s_jOrPc			: std_logic_vector(n-1 downto 0);	--PC or jump sig
signal s_jPC			: std_logic_vector(n-1 downto 0);	--PC(31 to 28) + jump add(27 to 0) sig
signal s_shiftedJAddy		: std_logic_vector(n-1 downto 0);	--shifted jump addu sig
signal s_PC4			: std_logic_vector(n-1 downto 0);	--PC+4 sig
signal s_branchAddy32bit	: std_logic_vector(n-1 downto 0);	--full branch address 
signal s_25downto0		: std_logic_vector(25 downto 0);	--used for jump addy calculation/shift
signal s_alwaysZero		: std_logic :=  '0';			--used for branching logic
signal s_CLK			: std_logic;

constant s_ZER032 : std_logic_vector(31 downto 0) := (others => '0');	--all 32 bits are 0

begin

--PC+4
AdderPC4 : FullAdder_N
port map(
i_C => '0',		--0 carry
i_X => i_PC,		--pc addy
i_Y => x"00000004",	--+4
o_S => s_PC4);		--pc addy+4

o_PC4 <= s_PC4;
-- sll 2, zero extend
s_shiftedBranchAddy <= i_branchAddy(29 downto 0) & s_ZER032(1 downto 0);

--PC+4 + branch addy
PC4PlusBranch : FullAdder_N
port map(
i_C => '0',			--0 carry
i_X => s_PC4,			--pc addy+4
i_Y => s_shiftedBranchAddy,	--0 extended branch addy after (2, logical, left) shift
o_S => s_branchPC);		--pc+4 + branch addy

-- new jump addy calculated
-- sll 2, zero extend
s_jPC <= s_ZER032(31 downto 28) & i_jumpAddy(25 downto 0) & s_ZER032(1 downto 0);

--check if we need to branch (bne = '11' and beq = '01'), if s_ifBranch = 1, we branch
s_ifBranch <= i_branch(0) AND ((NOT i_branch(1) AND i_zero) OR (i_branch(1) AND NOT i_zero));		

SelectBranch : mux2t1_N
port map(
i_S => s_ifBranch,	--determines if we branch or not	
i_D0 => s_PC4,		--PC+4 
i_D1 => s_branchPC,	--branch target addy
o_O => s_branchOrPC);	--PC+4 or branchAddy

SelectJump : mux2t1_N
port map(
i_S => i_jump,		--determines if we jump or not
i_D0 => s_branchOrPC,	--PC+4 or branchAddy
i_D1 => s_jPC,		--jumpAddy
o_O => s_jOrPC);	--final jumpAddy target

SelectJR : mux2t1_N
port map(
i_S => i_jrSel,		--determines if we use jr or not
i_D0 => s_jOrPC,	--jumpAddy from 'SelectJump'
i_D1 => i_jr,		--jump reg addy
o_O => o_nextAddy);	--output addy of PC

end mixed;
