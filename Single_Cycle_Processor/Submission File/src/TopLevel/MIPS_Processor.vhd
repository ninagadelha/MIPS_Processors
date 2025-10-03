-------------------------------------------------------------------------
-- Henry Duwe (Skeleton Code)
-- Gavin Bunker (Toplevel and Subcomponent Implementation/Troubleshooting/Debugging)
-- Nina Gadelha (Subcomponent Implementation/Troubleshooting/Debugging)
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- MIPS_Processor.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a MIPS_Processor
--
--
-- 01/29/2019 by H3::Skeleton Code created.
-- 3/29/25::Implemented
-- 3/30/25::Troubleshooting/Debugging
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.ALL;

library work;
use work.MIPS_types.all;

entity MIPS_Processor is
  generic(N : integer := DATA_WIDTH); -- An unused generic to make it combatible with provided testing framework
  port(iCLK            : in std_logic;
       iRST            : in std_logic;
       iInstLd         : in std_logic;
       iInstAddr       : in std_logic_vector(31 downto 0); -- Only bits [11..2] are used (word addressing)
       iInstExt        : in std_logic_vector(31 downto 0);
       oALUOut         : out std_logic_vector(31 downto 0);
       oOvfl 	       : out std_logic
       );
end  MIPS_Processor;

architecture structure of MIPS_Processor is

component Mem_Inst is
  Port(
     i_CLK       : in  std_logic;
     i_InstLd    : in  std_logic;
     i_InstAddr  : in  std_logic_vector(9 downto 0);
     i_InstExt   : in  std_logic_vector(31 downto 0);
     i_ReadAddr  : in  std_logic_vector(9 downto 0);
     o_InstExt   : out std_logic_vector(31 downto 0)
  );
end component;

component controlLogic is
  Port(
     i_opCode      : in  std_logic_vector(5 downto 0);
     i_functionCode: in  std_logic_vector(5 downto 0);
     o_regDst      : out std_logic;
     o_jal         : out std_logic;
     o_regWrite    : out std_logic;
     o_loadOp      : out std_logic;
     o_memWrite    : out std_logic;
     o_lb          : out std_logic;
     o_lw          : out std_logic;
     o_srcALU      : out std_logic;
     o_opALU       : out std_logic_vector(3 downto 0);
     o_sign        : out std_logic;
     o_jump        : out std_logic;
     o_jr          : out std_logic;
     o_branch      : out std_logic_vector(1 downto 0);
     o_pcWrite     : out std_logic
  );
end component;

component MIPS_Ext is
  Port(
     i_ExtOp : in  std_logic;
     i_Imm   : in  std_logic_vector(15 downto 0);
     o_Imm   : out std_logic_vector(31 downto 0)
  );
end component;

component mux2t1_N is
  generic (N : integer := 32);
  Port(
     i_S : in  std_logic;
     i_D0: in  std_logic_vector(N-1 downto 0);
     i_D1: in  std_logic_vector(N-1 downto 0);
     o_O : out std_logic_vector(N-1 downto 0)
  );
end component;

component MIPS_RegFile is
  Port(
     i_CLK    : in  std_logic;
     i_RST    : in  std_logic;
     i_rs     : in  std_logic_vector(4 downto 0);
     i_rt     : in  std_logic_vector(4 downto 0);
     i_rd     : in  std_logic_vector(4 downto 0);
     i_rdData : in  std_logic_vector(31 downto 0);
     i_wr     : in  std_logic;
     o_rsData : out std_logic_vector(31 downto 0);
     o_rtData : out std_logic_vector(31 downto 0)
  );
end component;

component MIPS_ALU is
  Port(
     i_A      : in  std_logic_vector(31 downto 0);
     i_B      : in  std_logic_vector(31 downto 0);
     i_ALUSrc : in  std_logic;
     i_ALUOp  : in  std_logic_vector(3 downto 0);
     i_Shamt  : in  std_logic_vector(4 downto 0);
     i_Imm    : in  std_logic_vector(31 downto 0);
     o_Result : out std_logic_vector(31 downto 0);
     o_CarryOut: out std_logic;
     o_Ovfl   : out std_logic;
     o_zero   : out std_logic
  );
end component;

component Mem_Data is
  Port(
     i_CLK  : in  std_logic;
     i_Addr : in  std_logic_vector(9 downto 0);
     i_Wr   : in  std_logic;
     i_Data : in  std_logic_vector(31 downto 0);
     o_Data : out std_logic_vector(31 downto 0)
  );
end component;

component load_handler is
  Port(
     i_Mem : in  std_logic_vector(31 downto 0);
     i_lb  : in  std_logic;
     i_lw  : in  std_logic;
     i_sign: in  std_logic;
     i_pt  : in  std_logic_vector(1 downto 0);
     o_Data: out std_logic_vector(31 downto 0)
  );
end component;

component fetchLogic is
  Port(
     i_zero       : in  std_logic;
     i_jr         : in  std_logic_vector(31 downto 0);
     i_jumpAddy   : in  std_logic_vector(25 downto 0);
     i_branchAddy : in  std_logic_vector(31 downto 0);	--15
     i_jump       : in  std_logic;
     i_jrSel      : in  std_logic;
     i_branch     : in  std_logic_vector(1 downto 0);
     i_PC         : in  std_logic_vector(31 downto 0);
     o_PC4        : out std_logic_vector(31 downto 0);
     o_nextAddy        : out std_logic_vector(31 downto 0)
  );
end component;

component PC is
  Port(
     i_CLK  : in  std_logic;
     i_RST  : in  std_logic;
     i_WE   : in  std_logic;
     i_addy : in  std_logic_vector(31 downto 0);
     o_addy : out std_logic_vector(31 downto 0)
  );
end component;

-- Mem_Inst output
signal s_instExt      : std_logic_vector(31 downto 0);

-- controlLogic outputs
signal s_regDst   : std_logic;
signal s_jal      : std_logic;
signal s_regWrite : std_logic;
signal s_loadOp   : std_logic;
signal s_memWrite : std_logic;
signal s_lb       : std_logic;
signal s_lw       : std_logic;
signal s_srcALU   : std_logic;
signal s_opALU    : std_logic_vector(3 downto 0);
signal s_sign     : std_logic;
signal s_jump     : std_logic;
signal s_jr       : std_logic;
signal s_pcWrite  : std_logic;
signal s_branch   : std_logic_vector(1 downto 0);

-- MIPS_Ext output
signal s_Imm      : std_logic_vector(31 downto 0);

-- Regfile write MUX outputs
signal s_jalRegMUX : std_logic_vector(4 downto 0);
signal s_regDstMUX : std_logic_vector(4 downto 0);

-- MIPS_RegFile outputs
signal s_rsData : std_logic_vector(31 downto 0);
signal s_rtData : std_logic_vector(31 downto 0);

-- MIPS_ALU outputs
signal s_ALUResult : std_logic_vector(31 downto 0);
signal s_CarryOut  : std_logic;
-- signal s_Ovfl      : std_logic; (Required signal below)
signal s_zero      : std_logic;

-- Mem_Data and load_handler outputs
signal s_memData  : std_logic_vector(31 downto 0);
signal s_loadData : std_logic_vector(31 downto 0);

-- RegFile data MUX outputs
signal s_jalDataMUX  : std_logic_vector(31 downto 0);
signal s_memDataMUX  : std_logic_vector(31 downto 0);

-- PC and fetchLogic outputs
signal s_PC4  : std_logic_vector(31 downto 0);
signal s_nextAddy  : std_logic_vector(31 downto 0);
signal s_PC   : std_logic_vector(31 downto 0);

-- Constant for jal addy MUX
constant c_31 : std_logic_vector(4 downto 0) := "11111";

  -- Required data memory signals
  signal s_DMemWr       : std_logic; -- TODO: use this signal as the final active high data memory write enable signal (DONE)
  signal s_DMemAddr     : std_logic_vector(31 downto 0); -- TODO: use this signal as the final data memory address input (DONE)
  signal s_DMemData     : std_logic_vector(31 downto 0); -- TODO: use this signal as the final data memory data input (DONE)
  signal s_DMemOut      : std_logic_vector(31 downto 0); -- TODO: use this signal as the data memory output (DONE)
 
  -- Required register file signals 
  signal s_RegWr        : std_logic; -- TODO: use this signal as the final active high write enable input to the register file (DONE)
  signal s_RegWrAddr    : std_logic_vector(4 downto 0); -- TODO: use this signal as the final destination register address input (DONE)
  signal s_RegWrData    : std_logic_vector(31 downto 0); -- TODO: use this signal as the final data memory data input (DONE)

  -- Required instruction memory signals
  signal s_IMemAddr     : std_logic_vector(31 downto 0); -- Do not assign this signal, assign to s_NextInstAddr instead
  signal s_NextInstAddr : std_logic_vector(31 downto 0); -- TODO: use this signal as your intended final instruction memory address input. (DONE)
  signal s_Inst         : std_logic_vector(31 downto 0); -- TODO: use this signal as the instruction signal (DONE)

  -- Required halt signal -- for simulation
  signal s_Halt         : std_logic;  -- TODO: this signal indicates to the simulation that intended program execution has completed. (Opcode: 01 0100) (DONE)

  -- Required overflow signal -- for overflow exception detection
  signal s_Ovfl         : std_logic;  -- TODO: this signal indicates an overflow exception would have been initiated (DONE)

begin

  -- TODO: This is required to be your final input to your instruction memory. (DONE - I am assuming that "this" refers to the iInstLd signal inputting to the Mem_Inst i_InstLd port)
with iInstLd select
    s_IMemAddr <= s_NextInstAddr when '0',
      iInstAddr when others;

-- Instruction Memory
Imem : Mem_Inst
  port map (
     i_CLK       => iCLK,
     i_InstLd    => iInstLd,
     i_InstAddr  => iInstAddr(11 downto 2),
     i_InstExt   => iInstExt,
     i_ReadAddr  => s_PC(11 downto 2),
     o_InstExt   => s_instExt
  );

-- Control Logic
control_logic : controlLogic
  port map (
     i_opCode       => s_instExt(31 downto 26),
     i_functionCode => s_instExt(5 downto 0),
     o_regDst       => s_regDst,
     o_jal          => s_jal,
     o_regWrite     => s_regWrite,
     o_loadOp       => s_loadOp,
     o_memWrite     => s_memWrite,
     o_lb           => s_lb,
     o_lw           => s_lw,
     o_srcALU       => s_srcALU,
     o_opALU        => s_opALU,
     o_sign         => s_sign,
     o_jump         => s_jump,
     o_jr           => s_jr,
     o_branch       => s_branch,
     o_pcWrite      => s_pcWrite
  );

-- Immediate Extension
mips_ext_inst : MIPS_Ext
  port map (
     i_ExtOp => s_sign,
     i_Imm   => s_instExt(15 downto 0),
     o_Imm   => s_Imm
  );

-- 5-bit MUX for jal register selection
mux_jalReg : mux2t1_N
  generic map (N => 5)
  port map (
     i_S  => s_jal,
     i_D0 => s_instExt(15 downto 11),
     i_D1 => c_31,
     o_O  => s_jalRegMUX
  );

-- 5-bit MUX for register destination selection
mux_regDst : mux2t1_N
  generic map (N => 5)
  port map (
     i_S  => s_regDst,
     i_D0 => s_instExt(20 downto 16),
     i_D1 => s_jalRegMUX,
     o_O  => s_regDstMUX
  );

-- Register File
reg_file : MIPS_RegFile
  port map (
     i_CLK    => iCLK,
     i_RST    => iRST,
     i_rs     => s_instExt(25 downto 21),
     i_rt     => s_instExt(20 downto 16),
     i_rd     => s_regDstMUX,
     i_rdData => s_memDataMUX,
     i_wr     => s_regWrite,
     o_rsData => s_rsData,
     o_rtData => s_rtData
  );

-- IALU
alu : MIPS_ALU
  port map (
     i_A      => s_rsData,
     i_B      => s_rtData,
     i_ALUSrc => s_srcALU,
     i_ALUOp  => s_opALU,
     i_Shamt  => s_instExt(10 downto 6),
     i_Imm    => s_Imm,
     o_Result => s_ALUResult,
     o_CarryOut => s_CarryOut,
     o_Ovfl   => s_Ovfl,
     o_zero   => s_zero
  );

-- Data Memory
Dmem : Mem_Data
  port map (
     i_CLK  => iCLK,
     i_Addr => s_ALUResult(11 downto 2),
     i_Wr   => s_memWrite,
     i_Data => s_rtData,
     o_Data => s_memData
  );

-- Load Handler
load_handler_inst : load_handler
  port map (
     i_Mem => s_memData,
     i_lb  => s_lb,
     i_lw  => s_lw,
     i_sign=> s_sign,
     i_pt  => s_ALUResult(1 downto 0),
     o_Data=> s_loadData
  );

-- 32-bit MUX for register file jal data selection
mux_jalData : mux2t1_N
  port map (
     i_S  => s_jal,
     i_D0 => s_ALUResult,
     i_D1 => s_PC4,		--was s_PC8
     o_O  => s_jalDataMUX
  );

-- 32-bit MUX for register file memory data selection
mux_memData : mux2t1_N
  port map (
     i_S  => s_loadOp,
     i_D0 => s_jalDataMUX,
     i_D1 => s_loadData,
     o_O  => s_memDataMUX
  );

-- Fetch Logic
fetch_logic : fetchLogic
  port map (
     i_zero       => s_zero,
     i_jr         => s_rsData,
     i_jumpAddy   => s_instExt(25 downto 0),
     i_branchAddy => s_Imm,	--s_instExt(15 to 0)
     i_jump       => s_jump,
     i_jrSel      => s_jr,
     i_branch     => s_branch,
     i_PC         => s_PC,
     o_PC4        => s_PC4,
     o_nextAddy   => s_nextAddy
  );

-- Program Counter
pc_inst : PC
  port map (
     i_CLK  => iCLK,
     i_RST  => iRST,
     i_WE   => s_pcWrite,
     i_addy => s_nextAddy,
     o_addy => s_PC
  );

-- Top-level outputs
oALUOut <= s_ALUResult;
oOvfl   <= s_Ovfl;

-- Required signal assignments
s_DMemWr 	<= s_memWrite;
s_DMemAddr 	<= s_ALUResult;
s_DMemData  	<= s_rtData;
s_DMemOut 	<= s_memData;
s_RegWr 	<= s_regWrite;
s_RegWrAddr 	<= s_regDstMUX;
s_RegWrData 	<= s_memDataMUX;
s_NextInstAddr 	<= s_PC;
s_Inst 		<= s_instExt;
s_Halt 		<= not s_pcWrite;

end structure;
