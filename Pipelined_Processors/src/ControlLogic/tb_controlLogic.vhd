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

entity tb_controlLogic is
	generic(gCLK_HPER : time := 50 ns);
end tb_controlLogic;

architecture mixed of tb_controlLogic is

constant s_opWidth : integer := 6;
constant s_functionWidth : integer := 6;
constant cCLK_PER : time := gCLK_HPER*2;

signal s_CLK : std_logic := '0';

signal s_opCode		: std_logic_vector(s_opWidth-1 downto 0);
signal s_functionCode	: std_logic_vector(s_functionWidth-1 downto 0);
signal s_srcALU		: std_logic;
signal s_opALU		: std_logic_vector(3 downto 0);
signal s_memWrite	: std_logic;
signal s_loadOp		: std_logic;
signal s_regWrite	: std_logic;
signal s_regDst		: std_logic;
signal s_branch		: std_logic_vector(1 downto 0);
signal s_sign 		: std_logic;
signal s_jump		: std_logic;
signal s_jal		: std_logic;
signal s_jr		: std_logic;
signal s_lw		: std_logic;
signal s_lb		: std_logic;
signal s_pcWrite	: std_logic;
signal s_jOb		: std_logic;

component controlLogic 
port(
i_opCode 	: in std_logic_vector(5 downto 0);
i_functionCode 	: in std_logic_vector(5 downto 0);
o_srcALU	: out std_logic;
o_opALU		: out std_logic_vector(3 downto 0);
o_memWrite	: out std_logic;
o_loadOp	: out std_logic; 			--o_memReg
o_regWrite	: out std_logic;
o_regDst	: out std_logic;
o_branch	: out std_logic_vector(1 downto 0);
o_sign		: out std_logic;
o_jump		: out std_logic;
o_jal		: out std_logic;
o_jr		: out std_logic;
o_lw		: out std_logic;
o_lb		: out std_logic;
o_pcWrite	: out std_logic;
o_jOb		: out std_logic);
end component;

begin
DUT0: controlLogic
port map(
i_opCode => s_opCode,
i_functionCode => s_functionCode,
o_srcALU => s_srcALU,
o_opALU => s_opALU,
o_memWrite => s_memWrite,
o_loadOp => s_loadOp,
o_regWrite => s_regWrite,
o_regDst => s_regDst,
o_branch => s_branch,
o_sign => s_sign,
o_jump => s_jump,
o_jal => s_jal,
o_jr => s_jr,
o_lw => s_lw,
o_lb => s_lb,
o_pcWrite => s_pcWrite,
o_jOb => s_jOb);

clocking: process
begin
s_CLK <= '0';
wait for gCLK_HPER;
s_CLK <= '1';
wait for gCLK_HPER;
end process;

testing: process
begin

--testing r type instructions
s_opCode 	<= "000000";

--add
s_functionCode 	<= "100000";
wait for cCLK_PER;

--addu
s_functionCode 	<= "100001";
wait for cCLK_PER;

--and
s_functionCode 	<= "100100";
wait for cCLK_PER;

--nor
s_functionCode 	<= "100111";
wait for cCLK_PER;

--xor
s_functionCode 	<= "100110";
wait for cCLK_PER;

--or
s_functionCode 	<= "100101";
wait for cCLK_PER;

--slt
s_functionCode 	<= "101010";
wait for cCLK_PER;

--sll
s_functionCode 	<= "000000";
wait for cCLK_PER;

--srl
s_functionCode 	<= "000010";
wait for cCLK_PER;

--sra
s_functionCode 	<= "000011";
wait for cCLK_PER;

--sub
s_functionCode 	<= "100010";
wait for cCLK_PER;

--subu
s_functionCode 	<= "100011";
wait for cCLK_PER;

--jr
s_functionCode 	<= "001000";
wait for cCLK_PER;

--sllv
s_functionCode 	<= "000100";
wait for cCLK_PER;

--srlv
s_functionCode 	<= "000110";
wait for cCLK_PER;

--srav
s_functionCode 	<= "000111";
wait for cCLK_PER;

--testing i type instructions

--addi
s_opCode 	<= "001000";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--addiu
s_opCode 	<= "001001";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--andi
s_opCode 	<= "001100";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--lui
s_opCode 	<= "001111";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--lw
s_opCode 	<= "100011";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--xori
s_opCode 	<= "001110";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--ori
s_opCode 	<= "001101";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--slti
s_opCode 	<= "001010";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--sw
s_opCode 	<= "101011";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--beq
s_opCode 	<= "000100";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--bne
s_opCode 	<= "000101";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--j
s_opCode 	<= "000010";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--jal
s_opCode 	<= "000011";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--lb
s_opCode 	<= "100000";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--lh
s_opCode 	<= "100001";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--lbu
s_opCode 	<= "100100";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--lhu
s_opCode 	<= "100101";
s_functionCode 	<= "000000";
wait for cCLK_PER;

--halt
s_opCode 	<= "010100";
s_functionCode 	<= "000000";
wait for cCLK_PER;

wait;
end process;

end mixed;