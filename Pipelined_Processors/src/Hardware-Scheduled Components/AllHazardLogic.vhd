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

entity AllHazardLogic is
port(
rs_InstExt_IDEX		: in std_logic_vector(4 downto 0);
rt_InstExt_IDEX 	: in std_logic_vector(4 downto 0);
regWrite_EXMEM		: in std_logic;
regWrite_MEMWB		: in std_logic;
EX_dst			: in std_logic_vector(4 downto 0);
s_EXMEM_dst		: in std_logic_vector(4 downto 0);
s_MEMWB_dst		: in std_logic_vector(4 downto 0);
s_loadOp		: in std_logic;
s_opCode		: in std_logic_vector(5 downto 0);
s_functionCode		: in std_logic_vector(5 downto 0);			
f_ALU_MEMtoEX_A		: out std_logic;
f_ALU_MEMtoEX_B		: out std_logic;
f_ALU_WBtoEX_A		: out std_logic;
f_ALU_WBtoEX_B		: out std_logic;
f_load_WBtoEX_A		: out std_logic;
f_load_WBtoEX_B		: out std_logic;
s_stall_flush		: out std_logic;
s_flushID		: out std_logic;
rs_InstExt_IFID 	: in std_logic_vector(4 downto 0);
rt_InstExt_IFID 	: in std_logic_vector(4 downto 0);
rs_InstExt_EXMEM	: in std_logic_vector(4 downto 0);
rt_InstExt_EXMEM 	: in std_logic_vector(4 downto 0);
s_sw			: in std_logic;
s_branch		: in std_logic_vector(1 downto 0);
s_jr			: in std_logic;
wb_addOne		: in std_logic_vector(4 downto 0)
);

end AllHazardLogic;

architecture mixed of AllHazardLogic is

begin

--forward from EX/MEM to EX
f_ALU_MEMtoEX_A <= '1' when (s_loadOp = '0' and regWrite_EXMEM = '1'and s_EXMEM_dst /= "00000" and s_EXMEM_dst = rs_InstExt_IDEX) else '0';	
f_ALU_MEMtoEX_B <= '1' when (s_loadOp = '0' and regWrite_EXMEM = '1'and s_EXMEM_dst /= "00000" and s_EXMEM_dst = rt_InstExt_IDEX) else '0';

--forward from MEM/WB to EX
f_ALU_WBtoEX_A <= '1' when (s_loadOp = '0' and regWrite_MEMWB = '1'and s_MEMWB_dst /= "00000" and s_MEMWB_dst = rs_InstExt_IDEX) else '0';	
f_ALU_WBtoEX_B <= '1' when (s_loadOp = '0' and regWrite_MEMWB = '1'and s_MEMWB_dst /= "00000" and s_MEMWB_dst = rt_InstExt_IDEX) else '0';		
	
--load-use forwards from MEM/WB					
f_load_WBtoEX_A <= '1' when (s_loadOp = '1' and regWrite_MEMWB = '1'and s_MEMWB_dst /= "00000" and s_MEMWB_dst = rs_InstExt_IDEX) else '0';
f_load_WBtoEX_B <= '1' when (s_loadOp = '1' and regWrite_MEMWB = '1'and s_MEMWB_dst /= "00000" and s_MEMWB_dst = rt_InstExt_IDEX) else '0';

s_stall_flush <= '1' when 
    -- load-use hazard
    (s_loadOp = '1' and regWrite_EXMEM = '1' and s_EXMEM_dst /= "00000" and 
     (s_EXMEM_dst = rs_InstExt_IDEX or s_EXMEM_dst = rt_InstExt_IDEX)) or

    -- sw address hazard
      (s_sw = '1' and ((rt_InstExt_IFID = s_EXMEM_dst) or (rt_InstExt_IFID = s_MEMWB_dst) or (rt_InstExt_IFID = EX_dst) or (rt_InstExt_IFID = wb_addOne))) or

    -- beq/bne
    (s_branch /= "00" and ((rs_InstExt_IFID = s_EXMEM_dst) or (rs_InstExt_IFID = s_MEMWB_dst) or (rs_InstExt_IFID = s_EXMEM_dst) or (EX_dst = rt_InstExt_IFID))) or
    (s_branch /= "00" and ((rt_InstExt_IFID = s_EXMEM_dst) or (rt_InstExt_IFID = s_MEMWB_dst) or (rt_InstExt_IFID = s_EXMEM_dst) or (EX_dst = rt_InstExt_IFID))) or

    -- jr
    (s_jr = '1' and ((rs_InstExt_IFID = s_EXMEM_dst) or (rs_InstExt_IFID = s_MEMWB_dst)))
else '0';

process (s_opCode, s_functionCode)

begin 

    case s_opCode is
        when "000000" =>
            case s_functionCode is
                when "001000" =>             		   -- jr
                    s_flushID <= '1';
                when others =>
                    s_flushID <= '0';
            end case;
        when "000101" | "000100" | "000010" | "000011" =>  -- bne, beq, j, jal
            s_flushID <= '1';
        when others =>
            s_flushID <= '0';
    end case;
end process;

end mixed;
