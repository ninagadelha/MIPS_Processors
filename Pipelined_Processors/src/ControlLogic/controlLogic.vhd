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

entity controlLogic is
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
o_jOb		: out std_logic);			--1 when jump or branch instr
end controlLogic;

architecture mixed of controlLogic is
begin

process(i_opCode, i_functionCode)
begin
			--setting initial values (all 0s)
o_srcALU <= '0';
o_opALU <= (others => '0');
o_memWrite <= '0';
o_loadOp <= '0';
o_regWrite <= '0';
o_regDst <= '0';	
o_branch <= "00";
o_sign <= '0';	
o_jump <= '0';	
o_jal <= '0';	
o_jr <= '0';	
o_lw <= '0';		
o_lb <= '0';
o_pcWrite <= '0';	
o_jOb <= '0';

case i_opCode is
when "000000" =>	--when opcode = 000000, the instruction is an R-type --> begin R-type instruction encoding

case i_functionCode is
when "100000" =>	--function code for 'add' instruction
	o_srcALU <= '0';
	o_opALU <= "0000";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100001" =>	--function code for 'addu' instruction
	o_srcALU <= '0';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100100" =>	--function code for 'and' instruction
	o_srcALU <= '0';
	o_opALU <= "0101";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100111" =>	--function code for 'nor' instruction
	o_srcALU <= '0';
	o_opALU <= "1000";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100110" =>	--function code for 'xor' instruction
	o_srcALU <= '0';
	o_opALU <= "0111";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100101" =>	--function code for 'or' instruction
	o_srcALU <= '0';
	o_opALU <= "0110";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "101010" =>	--function code for 'slt' instruction 
	o_srcALU <= '0';
	o_opALU <= "0100";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "000000" =>	--function code for 'sll' instruction
	o_srcALU <= '0';
	o_opALU <= "1001";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "000010" =>	--function code for 'srl' instruction
	o_srcALU <= '0';
	o_opALU <= "1010";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "000011" =>	--function code for 'sra' instruction
	o_srcALU <= '0';
	o_opALU <= "1011";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100010" =>	--function code for 'sub' instruction
	o_srcALU <= '0';
	o_opALU <= "0010";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100011" =>	--function code for 'subu' instruction
	o_srcALU <= '0';
	o_opALU <= "0011";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "001000" =>	--function code for 'jr' instruction
	o_srcALU <= '0';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '0';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '1';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '1';

when "000100" =>	--function code for 'sllv' instruction
	o_srcALU <= '0';		
	o_opALU <= "1100";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "000110" =>	--function code for 'srlv' instruction
	o_srcALU <= '0';		
	o_opALU <= "1101";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "000111" =>	--function code for 'srav' instruction
	o_srcALU <= '0';		
	o_opALU <= "1110";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

--added for MIPS (.s) files to pass
when "001100" =>	--function code for 'syscall' instruction
	o_srcALU <= '0';		
	o_opALU <= "0000";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '0';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when others => null;
end case;		--end R-type instruction encoding


			--begin I-type instruction encoding
when "001000" =>	--function code for 'addi' instruction
	o_srcALU <= '1';
	o_opALU <= "0000";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '1';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "001001" =>	--function code for 'addiu' instruction
	o_srcALU <= '1';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '1';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "001100" =>	--function code for 'andi' instruction
	o_srcALU <= '1';
	o_opALU <= "0101";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "001111" =>	--function code for 'lui' instruction
	o_srcALU <= '1';			
	o_opALU <= "1111";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';							
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';		
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100011" =>	--function code for 'lw' instruction
	o_srcALU <= '1';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '1';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '1';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "001110" =>	--function code for 'xori' instruction
	o_srcALU <= '1';
	o_opALU <= "0111";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "001101" =>	--function code for 'ori' instruction
	o_srcALU <= '1';
	o_opALU <= "0110";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "001010" =>	--function code for 'slti' instruction
	o_srcALU <= '1';
	o_opALU <= "0100";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '1';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "101011" =>	--function code for 'sw' instruction
	o_srcALU <= '1';
	o_opALU <= "0001";
	o_memWrite <= '1';
	o_loadOp <= '0';
	o_regWrite <= '0';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '1';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "000100" =>	--function code for 'beq' instruction
	o_srcALU <= '0';
	o_opALU <= "0011";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '0';
	o_regDst <= '0';
	o_branch <= "01";
	o_sign <= '1';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '1';

when "000101" =>	--function code for 'bne' instruction
	o_srcALU <= '0';
	o_opALU <= "0011";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '0';
	o_regDst <= '0';
	o_branch <= "11";
	o_sign <= '1';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '1';

when "000010" =>	--function code for 'j' instruction
	o_srcALU <= '0';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '0';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '1';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '1';

when "000011" =>	--function code for 'jal' instruction
	o_srcALU <= '0';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '1';
	o_regDst <= '1';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '1';		
	o_jal <= '1';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '1';

when "100000" =>	--function code for 'lb' instruction
	o_srcALU <= '1';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '1';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '1';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '1';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100001" =>	--function code for 'lh' instruction
	o_srcALU <= '1';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '1';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '1';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100100" =>	--function code for 'lbu' instruction
	o_srcALU <= '1';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '1';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '1';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "100101" =>	--function code for 'lhu' instruction
	o_srcALU <= '1';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '1';
	o_regWrite <= '1';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '1';
	o_jOb <= '0';

when "010100" =>	--function code for 'halt' instruction
	o_srcALU <= '0';
	o_opALU <= "0001";
	o_memWrite <= '0';
	o_loadOp <= '0';
	o_regWrite <= '0';
	o_regDst <= '0';
	o_branch <= "00";
	o_sign <= '0';
	o_jump <= '0';
	o_jal <= '0';
	o_jr <= '0';
	o_lw <= '0';
	o_lb <= '0';
	o_pcWrite <= '0';
	o_jOb <= '0';

when others => null;

end case;
end process;
end mixed;


