-------------------------------------------------------------------------
-- Nina Gadelha
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the vhdl code to implement a Data Hazard Logic Unit for our hardware scheduled pipeline processor
--
-- NOTES:
-- 9/5/2024 by H3::Created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;

entity tb_AllHazardLogic is
end tb_AllHazardLogic;

architecture mixed of tb_AllHazardLogic is

component AllHazardLogic
port(
rs_InstExt_IDEX		: in std_logic_vector(4 downto 0);
rt_InstExt_IDEX 	: in std_logic_vector(4 downto 0);
regWrite_EXMEM		: in std_logic;
regWrite_MEMWB		: in std_logic;
s_IN3count		: in std_logic;
s_EXMEM_dst		: in std_logic_vector(4 downto 0);
s_MEMWB_dst		: in std_logic_vector(4 downto 0);
s_loadOp		: in std_logic;
s_opCode		: in std_logic_vector(5 downto 0);
f_ALU_MEMtoEX_A		: out std_logic;
f_ALU_MEMtoEX_B		: out std_logic;
f_ALU_WBtoEX_A		: out std_logic;
f_ALU_WBtoEX_B		: out std_logic;
f_load_WBtoEX_A		: out std_logic;
f_load_WBtoEX_B		: out std_logic;
s_stall_flush		: out std_logic;
s_OUT3count		: out std_logic;
s_flushID		: out std_logic);

end component;

signal rs_InstExt_IDEX			: std_logic_vector(4 downto 0);
signal rt_InstExt_IDEX 			: std_logic_vector(4 downto 0);
signal regWrite_EXMEM			: std_logic;
signal regWrite_MEMWB			: std_logic;
signal s_IN3count			: std_logic;
signal s_EXMEM_dst			: std_logic_vector(4 downto 0);
signal s_MEMWB_dst			: std_logic_vector(4 downto 0);
signal s_loadOp				: std_logic;
signal s_opCode				: std_logic_vector(5 downto 0);
signal f_ALU_MEMtoEX_A			: std_logic;
signal f_ALU_MEMtoEX_B			: std_logic;
signal f_ALU_WBtoEX_A			: std_logic;
signal f_ALU_WBtoEX_B			: std_logic;
signal f_load_WBtoEX_A			: std_logic;
signal f_load_WBtoEX_B			: std_logic;
signal s_stall_flush			: std_logic;
signal s_OUT3count			: std_logic;
signal s_flushID			: std_logic;

begin

DUT: AllHazardLogic
port map(
rs_InstExt_IDEX => rs_InstExt_IDEX,
rt_InstExt_IDEX => rt_InstExt_IDEX,
regWrite_EXMEM => regWrite_EXMEM,
regWrite_MEMWB => regWrite_MEMWB,
s_IN3count => s_IN3count,
s_EXMEM_dst => s_EXMEM_dst,
s_MEMWB_dst => s_MEMWB_dst,
s_loadOp => s_loadOp,
s_opCode => s_opCode,
f_ALU_MEMtoEX_A => f_ALU_MEMtoEX_A,
f_ALU_MEMtoEX_B => f_ALU_MEMtoEX_B,
f_ALU_WBtoEX_A => f_ALU_WBtoEX_A,
f_ALU_WBtoEX_B => f_ALU_WBtoEX_B,
f_load_WBtoEX_A => f_load_WBtoEX_A,
f_load_WBtoEX_B => f_load_WBtoEX_B,
s_stall_flush => s_stall_flush,
s_OUT3count => s_OUT3count,
s_flushID => s_flushID);

  -- Stimulus process
  stim_proc: process
  begin
    -- Global reset
  wait for 20 ns;



--from EX/MEM to EX
s_loadOp <= '0';
regWrite_EXMEM <= '1';
s_EXMEM_dst <= "00010";
rs_InstExt_IDEX <= "00010";
rt_InstExt_IDEX <= "00011";
wait for 20 ns;
--f_ALU_MEMtoEX_A and s_stall_flush = 1

s_loadOp <= '0';
regWrite_EXMEM <= '1';
s_EXMEM_dst <= "00011";
rs_InstExt_IDEX <= "00010";
rt_InstExt_IDEX <= "00011";
wait for 20 ns;
--f_ALU_MEMtoEX_B and s_stall_flush = 1



--from MEM/WB to EX
regWrite_EXMEM <= '0';
regWrite_MEMWB <= '1';
s_MEMWB_dst <= "00011";
rt_InstExt_IDEX <= "00011";
wait for 20 ns;
--f_ALU_WBtoEX_B = 1

regWrite_EXMEM <= '0';
regWrite_MEMWB <= '1';
s_MEMWB_dst <= "00011";
rs_InstExt_IDEX <= "00011";
rt_InstExt_IDEX <= "00010";
wait for 20 ns;
--f_ALU_WBtoEX_A = 1



--load use hazard stall
s_loadOp <= '0';
regWrite_EXMEM <= '1';
s_EXMEM_dst <= "00100";
rs_InstExt_IDEX <= "00100";
rt_InstExt_IDEX <= "00001";
wait for 20 ns;
--s_stall_flush = 1 and f_ALU_MEMtoEX_A = 1

s_loadOp <= '0';
regWrite_EXMEM <= '1';
s_EXMEM_dst <= "00100";
rs_InstExt_IDEX <= "00001";
rt_InstExt_IDEX <= "00100";
wait for 20 ns;
--s_stall_flush = 1 and f_ALU_MEMtoEX_B = 1



--load forward from WB
s_loadOp <= '1';
regWrite_MEMWB <= '1';
s_MEMWB_dst <= "00101";
rs_InstExt_IDEX <= "00101";
wait for 20 ns;
--f_load_WBtoEX_A = 1

s_loadOp <= '1';
regWrite_MEMWB <= '1';
s_MEMWB_dst <= "00101";
rt_InstExt_IDEX <= "00101";
rs_InstExt_IDEX <= "00100";
wait for 20 ns;
--f_load_WBtoEX_B = 1



--branch control hazard
regWrite_MEMWB <= '0';
s_loadOp <= '1';
s_IN3count <= '0';
s_opCode <= "000100";
wait for 20 ns;
--s_flushID = 1
--s_stall_flush = 1
--s_OUT3count = 1



--no hazards
s_IN3count <= '1';
s_opCode <= "000000";
regWrite_EXMEM <= '0';
regWrite_MEMWB <= '0';
wait for 20 ns;
--all signals = 0



--trick case
s_loadOp <= '0';
regWrite_EXMEM <= '1';
s_EXMEM_dst <= "00000";
rs_InstExt_IDEX <= "00000";
rt_InstExt_IDEX <= "00000";
wait for 20 ns;
--s_stall_flush and f_... = 0



--trick case
s_loadOp <= '0';
regWrite_EXMEM <= '1';
s_EXMEM_dst <= "11111";
rs_InstExt_IDEX <= "01010";
rt_InstExt_IDEX <= "01111";
wait for 20 ns;
--s_stall_flush and f_... = 0

wait;
end process;
end mixed;