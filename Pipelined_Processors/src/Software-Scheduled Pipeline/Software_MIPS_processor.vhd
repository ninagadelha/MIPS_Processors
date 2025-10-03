-------------------------------------------------------------------------
-- Henry Duwe (Skeleton Code)
-- Gavin Bunker (Toplevel and Subcomponent Implementation/Troubleshooting/Debugging)
-- Nina Gadelha (Subcomponent Implementation/Troubleshooting/Debugging)
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- Software_MIPS_processor.vhd (software-scheduled pipeline)
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a MIPS_Processor
--
--
-- 01/29/2019 by H3::Skeleton Code created.
-- 3/29/25::Implemented
-- 3/30/25::Troubleshooting/Debugging
-- 4/11/25::Altered from single-cycle processor to pipelined processor
-- 4/18-28/25::More pipeline processor changes/debugging
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.ALL;

library work;
use work.MIPS_types.all;

entity Software_MIPS_processor is
  generic(N : integer := DATA_WIDTH); -- An unused generic to make it combatible with provided testing framework
  port(iCLK            : in std_logic;
       iRST            : in std_logic;
       iInstLd         : in std_logic;
       iInstAddr       : in std_logic_vector(31 downto 0); -- Only bits [11..2] are used (word addressing)
       iInstExt        : in std_logic_vector(31 downto 0);
       oALUOut         : out std_logic_vector(31 downto 0);
       oOvfl 	       : out std_logic
       );
end  Software_MIPS_processor;

architecture structure of Software_MIPS_processor is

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

     o_pcWrite     : out std_logic;
     o_jOb	   : out std_logic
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

component Nbit_Register is
  Generic (N : integer := 32);
  Port (
    i_CLK : in  STD_LOGIC;
    i_RST : in  STD_LOGIC;
    i_WE  : in  STD_LOGIC;
    i_D   : in  STD_LOGIC_VECTOR(N-1 downto 0);
    o_Q   : out STD_LOGIC_VECTOR(N-1 downto 0)
  );
end component;

component dffg is -- Used as a 1-bit register
  Port (
    i_CLK : in  STD_LOGIC;
    i_RST : in  STD_LOGIC;
    i_WE  : in  STD_LOGIC;
    i_D   : in  STD_LOGIC;
    o_Q   : out STD_LOGIC
  );
end component;

component equal_nbit is
  Generic (N : integer := 32);
  Port (
    i_A     : in  std_logic_vector(N-1 downto 0);
    i_B     : in  std_logic_vector(N-1 downto 0);
    o_Equal : out std_logic
  );
end component;

component FullAdder_N is
  generic(N : integer := 32);
  port(
    i_X        : in  std_logic_vector(N-1 downto 0);
    i_Y        : in  std_logic_vector(N-1 downto 0);
    i_C        : in  std_logic;
    o_S        : out std_logic_vector(N-1 downto 0);
    o_C        : out std_logic;
    o_Overflow : out std_logic
  );
end component;

-- Clock for Register File
signal s_CLK : std_logic;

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
signal s_jOb      : std_logic;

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
-- signal s_Ovfl      : std_logic; (Declared in required signals below)

-- ID stage 0 detection output
signal s_zero      : std_logic;

-- Mem_Data and load_handler outputs
signal s_memData  : std_logic_vector(31 downto 0);
signal s_loadData : std_logic_vector(31 downto 0);

-- RegFile data MUX outputs
signal s_jalDataMUX  : std_logic_vector(31 downto 0);
signal s_memDataMUX  : std_logic_vector(31 downto 0);

-- PC jOb mux output
signal s_jOb_muxout  : std_logic_vector(31 downto 0);

-- IF stage PC+4 signal
signal s_nextAddy_ID : std_logic_vector(31 downto 0);

-- PC and fetchLogic outputs
signal s_PC4       : std_logic_vector(31 downto 0);
signal s_nextAddy  : std_logic_vector(31 downto 0);
signal s_PC        : std_logic_vector(31 downto 0);

-- Constants
constant c_31 : std_logic_vector(4 downto 0) := "11111";  -- For jal addy MUX
constant c_1  : std_logic := '1';  -- For Pipeline Register WE's

--Pipeline Register datapath signals
signal r_InstExt_IFID    : std_logic_vector(31 downto 0);
signal r_InstExt_IDEX    : std_logic_vector(31 downto 0);
signal r_InstExt_EXMEM   : std_logic_vector(31 downto 0);
signal r_InstExt_MEMWB   : std_logic_vector(31 downto 0);
signal r_PC_IFID         : std_logic_vector(31 downto 0);
signal r_rsData_IDEX     : std_logic_vector(31 downto 0);
signal r_rtData_IDEX     : std_logic_vector(31 downto 0);
signal r_rtData_EXMEM    : std_logic_vector(31 downto 0);
signal r_Imm_IDEX        : std_logic_vector(31 downto 0);
signal r_Ovfl_EXMEM      : std_logic;
signal r_Ovfl_MEMWB      : std_logic;
signal r_ALUOut_EXMEM    : std_logic_vector(31 downto 0);
signal r_ALUOut_MEMWB    : std_logic_vector(31 downto 0);
signal r_PC4_IDEX        : std_logic_vector(31 downto 0);
signal r_PC4_EXMEM       : std_logic_vector(31 downto 0);
signal r_PC4_MEMWB       : std_logic_vector(31 downto 0);
signal r_loadData_MEMWB  : std_logic_vector(31 downto 0);

--Pipeline Register control signals
signal r_jal_IDEX       : std_logic;
signal r_jal_EXMEM      : std_logic;
signal r_jal_MEMWB      : std_logic;
signal r_regWrite_IDEX  : std_logic;
signal r_regWrite_EXMEM : std_logic;
signal r_regWrite_MEMWB : std_logic;
signal r_loadOp_IDEX    : std_logic;
signal r_loadOp_EXMEM   : std_logic;
signal r_loadOp_MEMWB   : std_logic;
signal r_memWrite_IDEX  : std_logic;
signal r_memWrite_EXMEM : std_logic;
signal r_lb_IDEX        : std_logic;
signal r_lb_EXMEM       : std_logic;
signal r_lw_IDEX        : std_logic;
signal r_lw_EXMEM       : std_logic;
signal r_srcALU_IDEX    : std_logic;
signal r_opALU_IDEX     : std_logic_vector(3 downto 0);
signal r_sign_IDEX      : std_logic;
signal r_sign_EXMEM     : std_logic;
signal r_regDst_IDEX    : std_logic;
signal r_regDst_EXMEM   : std_logic;
signal r_regDst_MEMWB   : std_logic;

--Required non-functional signals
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
     i_opCode       => r_instExt_IFID(31 downto 26),
     i_functionCode => r_instExt_IFID(5 downto 0),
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
     o_pcWrite      => s_pcWrite,		
     o_jOb	    => s_jOb
  );

-- Immediate Extension
mips_ext_inst : MIPS_Ext
  port map (
     i_ExtOp => s_sign,
     i_Imm   => r_instExt_IFID(15 downto 0),
     o_Imm   => s_Imm
  );

-- 5-bit MUX for jal register selection
mux_jalReg : mux2t1_N
  generic map (N => 5)
  port map (
     i_S  => r_jal_MEMWB,
     i_D0 => r_InstExt_MEMWB(15 downto 11),
     i_D1 => c_31,
     o_O  => s_jalRegMUX
  );

-- 5-bit MUX for register destination selection
mux_regDst : mux2t1_N
  generic map (N => 5)
  port map (
     i_S  => r_regDst_MEMWB,
     i_D0 => r_InstExt_MEMWB(20 downto 16),
     i_D1 => s_jalRegMUX,
     o_O  => s_regDstMUX
  );

-- Register File
s_CLK <= not iCLK; -- Clock on negative edge to reduce data hazards
reg_file : MIPS_RegFile
  port map (
     i_CLK    => s_CLK,
     i_RST    => iRST,
     i_rs     => r_instExt_IFID(25 downto 21),
     i_rt     => r_instExt_IFID(20 downto 16),
     i_rd     => s_regDstMUX,
     i_rdData => s_memDataMUX,
     i_wr     => r_regWrite_MEMWB,
     o_rsData => s_rsData,
     o_rtData => s_rtData
  );

-- ALU
alu : MIPS_ALU
  port map (
     i_A      => r_rsData_IDEX,
     i_B      => r_rtData_IDEX,
     i_ALUSrc => r_srcALU_IDEX,
     i_ALUOp  => r_opALU_IDEX,
     i_Shamt  => r_instExt_IDEX(10 downto 6),
     i_Imm    => r_Imm_IDEX,
     o_Result => s_ALUResult,
     o_CarryOut => s_CarryOut,
     o_Ovfl   => s_Ovfl
  );

-- Data Memory
Dmem : Mem_Data
  port map (
     i_CLK  => iCLK,
     i_Addr => r_ALUOut_EXMEM(11 downto 2),
     i_Wr   => r_memWrite_EXMEM,
     i_Data => r_rtData_EXMEM,
     o_Data => s_memData
  );

-- Load Handler
load_handler_inst : load_handler
  port map (
     i_Mem => s_memData,
     i_lb  => r_lb_EXMEM,
     i_lw  => r_lw_EXMEM,
     i_sign=> r_sign_EXMEM,
     i_pt  => r_ALUOut_EXMEM(1 downto 0),
     o_Data=> s_loadData
  );

-- 32-bit MUX for register file jal data selection
mux_jalData : mux2t1_N
  port map (
     i_S  => r_jal_MEMWB,
     i_D0 => r_ALUOut_MEMWB,
     i_D1 => r_PC4_MEMWB,
     o_O  => s_jalDataMUX
  );

-- 32-bit MUX for register file memory data selection
mux_memData : mux2t1_N
  port map (
     i_S  => r_loadOp_MEMWB,
     i_D0 => s_jalDataMUX,
     i_D1 => r_loadData_MEMWB,
     o_O  => s_memDataMUX
  );

-- Fetch Logic
fetch_logic : fetchLogic
  port map (
     i_zero       => s_zero,
     i_jr         => s_rsData,
     i_jumpAddy   => r_instExt_IFID(25 downto 0),
     i_branchAddy => s_Imm,
     i_jump       => s_jump,
     i_jrSel      => s_jr,
     i_branch     => s_branch,
     i_PC         => r_PC_IFID,
     o_PC4        => s_PC4,
     o_nextAddy   => s_nextAddy
  );

-- Program Counter
pc_inst : PC
  port map (
     i_CLK  => iCLK,
     i_RST  => iRST,
     i_WE   => s_pcWrite,
     i_addy => s_jOb_muxout,
     o_addy => s_PC
  );

-- MUX for jump/link instruction memory ddressing
mux_jOb : mux2t1_N
  generic map (N => 32)
  port map (
     i_S  => s_jOb,
     i_D0 => s_nextAddy_ID,
     i_D1 => s_nextAddy,
     o_O  => s_jOb_muxout
  );

-- Top-level outputs
oALUOut <= s_ALUResult;
oOvfl   <= s_Ovfl;

-- ID stage 0 detection
ID_Zero_Flag : equal_nbit
  generic map (N => 32)
  port map (
    i_A     => s_rsData,
    i_B     => s_rtData,
    o_Equal => s_zero
  );

-- IF stage PC+4 adder
ID_PCplus4 : FullAdder_N
  generic map (N => 32)
  port map (
    i_X        => s_PC,
    i_Y        => x"00000004",
    i_C        => '0',
    o_S        => s_nextAddy_ID
  );

--Pipeline Datapath Registers
InstExt_IFID : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_InstExt,
    o_Q    => r_InstExt_IFID
  );

InstExt_IDEX : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_InstExt_IFID,
    o_Q    => r_InstExt_IDEX
  );

InstExt_EXMEM : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_InstExt_IDEX,
    o_Q    => r_InstExt_EXMEM
  );

InstExt_MEMWB : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_InstExt_EXMEM,
    o_Q    => r_InstExt_MEMWB
  );

PC_IFID : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_PC,
    o_Q    => r_PC_IFID
  );

rsData_IDEX : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_rsData,
    o_Q    => r_rsData_IDEX
  );

rtData_IDEX : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_rtData,
    o_Q    => r_rtData_IDEX
  );

rtData_EXMEM : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_rtData_IDEX,
    o_Q    => r_rtData_EXMEM
  );

Imm_IDEX : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_Imm,
    o_Q    => r_Imm_IDEX
  );

Ovfl_EXMEM : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_Ovfl,
    o_Q    => r_Ovfl_EXMEM
  );

Ovfl_MEMWB : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_Ovfl_EXMEM,
    o_Q    => r_Ovfl_MEMWB
  );

ALUOut_EXMEM : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_ALUResult,
    o_Q    => r_ALUOut_EXMEM
  );

ALUOut_MEMWB : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_ALUOut_EXMEM,
    o_Q    => r_ALUOut_MEMWB
  );

PC4_IDEX : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_PC4,
    o_Q    => r_PC4_IDEX
  );

PC4_EXMEM : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_PC4_IDEX,
    o_Q    => r_PC4_EXMEM
  );

PC4_MEMWB : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_PC4_EXMEM,
    o_Q    => r_PC4_MEMWB
  );

loadData_MEMWB : Nbit_Register
  generic map (N => 32)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_loadData,
    o_Q    => r_loadData_MEMWB
  );

--Pipeline Control Registers
jal_IDEX : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_jal,
    o_Q    => r_jal_IDEX
  );

jal_EXMEM : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_jal_IDEX,
    o_Q    => r_jal_EXMEM
  );

jal_MEMWB : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_jal_EXMEM,
    o_Q    => r_jal_MEMWB
  );

regWrite_IDEX : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_regWrite,
    o_Q    => r_regWrite_IDEX
  );

regWrite_EXMEM : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_regWrite_IDEX,
    o_Q    => r_regWrite_EXMEM
  );

regWrite_MEMWB : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_regWrite_EXMEM,
    o_Q    => r_regWrite_MEMWB
  );

loadOp_IDEX : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_loadOp,
    o_Q    => r_loadOp_IDEX
  );

loadOp_EXMEM : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_loadOp_IDEX,
    o_Q    => r_loadOp_EXMEM
  );

loadOp_MEMWB : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_loadOp_EXMEM,
    o_Q    => r_loadOp_MEMWB
  );

memWrite_IDEX : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_memWrite,		--never goes high
    o_Q    => r_memWrite_IDEX
  );

memWrite_EXMEM : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_memWrite_IDEX,
    o_Q    => r_memWrite_EXMEM
  );

lb_IDEX : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_lb,
    o_Q    => r_lb_IDEX
  );

lb_EXMEM : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_lb_IDEX,
    o_Q    => r_lb_EXMEM
  );

lw_IDEX : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_lw,
    o_Q    => r_lw_IDEX
  );

lw_EXMEM : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_lw_IDEX,
    o_Q    => r_lw_EXMEM
  );

srcALU_IDEX : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_srcALU,
    o_Q    => r_srcALU_IDEX
  );

opALU_IDEX : Nbit_Register
  generic map (N => 4)
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_opALU,
    o_Q    => r_opALU_IDEX
  );

sign_IDEX : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_sign,
    o_Q    => r_sign_IDEX
  );

sign_EXMEM : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_sign_IDEX,
    o_Q    => r_sign_EXMEM
  );

regDst_IDEX : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => s_regDst,
    o_Q    => r_regDst_IDEX
  );

regDst_EXMEM : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_regDst_IDEX,
    o_Q    => r_regDst_EXMEM
  );

regDst_MEMWB : dffg
  port map (
    i_CLK  => iCLK,
    i_RST  => iRST,
    i_WE   => c_1,
    i_D    => r_regDst_EXMEM,
    o_Q    => r_regDst_MEMWB
  );

-- Required signal assignments
s_DMemWr 	<= r_memWrite_EXMEM;	--1 cycle later (MEM/WB)
s_DMemAddr 	<= r_ALUOut_EXMEM; 	--1 cycle later (MEM/WB)
s_DMemData  	<= r_rtData_EXMEM; 	--1 cycle later (MEM/WB)
s_DMemOut 	<= s_memData;
s_RegWr 	<= r_regWrite_MEMWB;
s_RegWrAddr 	<= s_regDstMUX;
s_RegWrData 	<= s_memDataMUX;
s_NextInstAddr 	<= s_PC;
s_Inst 		<= s_instExt;
s_Halt 		<= not s_pcWrite;

end structure;
