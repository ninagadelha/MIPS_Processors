-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- MIPS_ALU.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a Mips ALU
--
--
-- NOTES:
-- 3/12/25::Created.
-- 3/23-27/25::Debugging.
-- 3/29/25:: Added lui support
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity MIPS_ALU is
    Port (
        i_A 	    : in  std_logic_vector(31 downto 0);
        i_B         : in  std_logic_vector(31 downto 0);
        i_Imm       : in  std_logic_vector(31 downto 0);
        i_ALUSrc    : in  std_logic;
	i_ALUOp     : in  std_logic_vector(3 downto 0);
	i_Shamt     : in  std_logic_vector(4 downto 0);
        o_Zero      : out std_logic;
        o_CarryOut  : out std_logic;
	o_Ovfl      : out std_logic;
	o_Result    : out std_logic_vector(31 downto 0)
    );
end MIPS_ALU;

architecture structural of MIPS_ALU is

     ----- Component declarations -----
     component andg2
       port(i_A          : in  std_logic;
            i_B          : in  std_logic;
            o_F          : out std_logic);
     end component;

     component invg
       port(i_A          : in  std_logic;
            o_F          : out std_logic);
     end component;

     component mux2t1_N
       generic(N : integer := 32);
       port(i_S          : in  std_logic;
            i_D0         : in  std_logic_vector(N-1 downto 0);
            i_D1         : in  std_logic_vector(N-1 downto 0);
            o_O          : out std_logic_vector(N-1 downto 0));
     end component;

     component org2
       port(i_A          : in  std_logic;
            i_B          : in  std_logic;
            o_F          : out std_logic);
     end component;

     component xorg2
       port(i_A          : in std_logic;
            i_B          : in std_logic;
            o_F          : out std_logic);
     end component;

     component ALU_Logic
         port (
             i_ALUOp   : in  std_logic_vector(3 downto 0);
             o_OutMUX  : out std_logic_vector(2 downto 0);
             o_SftMUX  : out std_logic;
             o_SubFlag : out std_logic;
             o_OvflEn  : out std_logic;
             o_sra     : out std_logic;
             o_sll     : out std_logic;
             o_lui     : out std_logic
         );
     end component;

     component ALU_with_Immediate
         Generic (N : integer := 32);
         Port (
             i_A         : in  STD_LOGIC_VECTOR(N-1 downto 0); -- First register
             i_B         : in  STD_LOGIC_VECTOR(N-1 downto 0); -- Second register
             i_Imm       : in  STD_LOGIC_VECTOR(N-1 downto 0); -- Immediate value
             i_ALUSrc    : in  STD_LOGIC; -- 0 = use B, 1 = use Immediate
             i_nAdd_Sub  : in  STD_LOGIC; -- 0 = Addition, 1 = Subtraction
             o_C         : out STD_LOGIC_VECTOR(N-1 downto 0); -- ALU result
             o_carry_out : out STD_LOGIC; -- Carry output
             o_overflow    : out STD_LOGIC -- Overflow signal (XOR of last two carry bits)
         );
     end component;

     component barrel_shifter
         Port (
             i_A     : in  std_logic_vector(31 downto 0);
             i_Shamt : in  std_logic_vector(4 downto 0);
             i_Arith : in  std_logic;  -- '1' for arithmetic shift (do not set to 1 for left shift)
             i_Left  : in  std_logic;  -- '1' for left shift, '0' for right shift
             o_Y     : out std_logic_vector(31 downto 0)
         );
     end component;

	----- Internal signal declarations -----
	-- ALU_Logic outputs
	signal s_sub_flag   : std_logic;
	signal s_ovfl_en    : std_logic;
	signal s_out_mux    : std_logic_vector(2 downto 0);
	signal s_sra        : std_logic;
	signal s_sll        : std_logic;
	signal s_sft_mux    : std_logic;
        signal s_lui        : std_logic;

	-- MUX_Shift output
	signal s_shift_sel  : std_logic_vector(4 downto 0);

	-- Barrel shifter output
	signal s_barrel_out : std_logic_vector(31 downto 0);

	-- ALU_with_immediate outputs
	signal s_alu_result : std_logic_vector(31 downto 0);
	signal s_carry_out  : std_logic;
	signal s_overflow   : std_logic;

	-- MUX_Imm output
	signal s_imm_mux_out : std_logic_vector(31 downto 0);

	-- Bitwise operations results
	signal s_and32_out  : std_logic_vector(31 downto 0);
	signal s_or32_out   : std_logic_vector(31 downto 0);
	signal s_xor32_out  : std_logic_vector(31 downto 0);
	signal s_nor32_out  : std_logic_vector(31 downto 0);

	-- Output Mux stage signals and output
	signal s_mux_stage1_0, s_mux_stage1_1, s_mux_stage1_2, s_mux_stage1_3 : std_logic_vector(31 downto 0);
	signal s_mux_stage2_0, s_mux_stage2_1 : std_logic_vector(31 downto 0);
	signal s_mux_out    : std_logic_vector(31 downto 0);

	-- SLT signal
	signal s_slt_signal : std_logic_vector(31 downto 0);

	-- Constant zero
	constant s_ZERO32 : std_logic_vector(31 downto 0) := (others => '0');

	-- NOR_Zero tree signals and output
	signal s_stage1   : std_logic_vector(15 downto 0);
	signal s_stage2   : std_logic_vector(7 downto 0);
	signal s_stage3   : std_logic_vector(3 downto 0);
	signal s_stage4   : std_logic_vector(1 downto 0);
	signal s_stage5   : std_logic;
	signal s_nor_zero : std_logic;

	-- Intermediate vector for NOR_32
	signal s_or_for_nor : std_logic_vector(31 downto 0);
	
	-- AND_Ovfl output
	signal s_and_ovfl : std_logic;

       -- MUX_lui signals
       signal s_lui_mux_sel : std_logic_vector(4 downto 0);
       constant s_16_5bit   : std_logic_vector(4 downto 0) := "10000"; -- Value 16


begin

-- ALU_Logic
ALULogic : ALU_Logic
    port map (
        i_ALUOp   => i_ALUOp,
        o_SubFlag => s_sub_flag,
        o_OvflEn  => s_ovfl_en,
        o_OutMUX  => s_out_mux,
        o_sra     => s_sra,
        o_sll     => s_sll,
        o_SftMUX  => s_sft_mux,
        o_lui     => s_lui
    );

-- MUX_Shift
MUX_Shift : mux2t1_N
    generic map ( N => 5 )
    port map (
        i_S  => s_sft_mux,
        i_D0 => i_Shamt,
        i_D1 => i_A(4 downto 0),
        o_O  => s_shift_sel
    );

-- LUI MUX: select between shift amount (Shamt[4..0] or A[4:0]) and constant 16
MUX_LUI : mux2t1_N
    generic map ( N => 5 )
    port map (
        i_S  => s_lui,
        i_D0 => s_shift_sel,
        i_D1 => s_16_5bit,
        o_O  => s_lui_mux_sel
    );


-- barrel_shifter
barrelShifter : barrel_shifter
    port map (
        i_Arith => s_sra,
        i_Left  => s_sll,
        i_A     => s_imm_mux_out,
        i_Shamt => s_lui_mux_sel,
        o_Y     => s_barrel_out
    );


-- ALU_with_immediate
ALU_with_Imm : ALU_with_immediate
    port map (
        i_A        => i_A,
        i_B        => i_B,
        i_Imm      => i_Imm,
        i_ALUSrc   => i_ALUSrc,
        i_nAdd_Sub => s_sub_flag,
        o_carry_out=> s_carry_out,
        o_C        => s_alu_result,
        o_overflow => s_overflow
    );

-- MUX_Imm
MUX_Imm : mux2t1_N
    generic map ( N => 32 )
    port map (
        i_S  => i_ALUSrc,
        i_D0 => i_B,
        i_D1 => i_Imm,
        o_O  => s_imm_mux_out
    );

-- Bitwise AND using a generate loop
and32: for i in 0 to 31 generate
    AND_32_inst : andg2
        port map (
            i_A => i_A(i),
            i_B => s_imm_mux_out(i),
            o_F => s_and32_out(i)
        );
end generate;

-- Bitwise OR using a generate loop
or32: for i in 0 to 31 generate
    OR_32_inst : org2
        port map (
            i_A => i_A(i),
            i_B => s_imm_mux_out(i),
            o_F => s_or32_out(i)
        );
end generate;

-- Bitwise XOR using a generate loop
xor32: for i in 0 to 31 generate
    XOR_32_inst : xorg2
        port map (
            i_A => i_A(i),
            i_B => s_imm_mux_out(i),
            o_F => s_xor32_out(i)
        );
end generate;

-- Bitwise NOR - OR the bits then invert each bit
or_nor32: for i in 0 to 31 generate
    OR_NOR_inst : org2
        port map (
            i_A => i_A(i),
            i_B => s_imm_mux_out(i),
            o_F => s_or_for_nor(i)
        );
end generate;

inv_nor32: for i in 0 to 31 generate
    INV_NOR_inst : invg
        port map (
            i_A => s_or_for_nor(i),
            o_F => s_nor32_out(i)
        );
end generate;

-- SLT Signal (s_alu_result[31] at bit 0 and set bits 31 to 1 to 0)
s_slt_signal <= s_ZERO32(31 downto 1) & (s_alu_result(31) xor s_overflow);

-- MUX_Output (8t1 MUX using 3 stages of 2t1 MUX's)
mux_stage1_0 : mux2t1_N
  generic map(N => 32)
  port map(
    i_S  => s_out_mux(0),
    i_D0 => s_alu_result,
    i_D1 => s_slt_signal,
    o_O  => s_mux_stage1_0
  );

mux_stage1_1 : mux2t1_N
  generic map(N => 32)
  port map(
    i_S  => s_out_mux(0),
    i_D0 => s_and32_out,
    i_D1 => s_or32_out,
    o_O  => s_mux_stage1_1
  );

mux_stage1_2 : mux2t1_N
  generic map(N => 32)
  port map(
    i_S  => s_out_mux(0),
    i_D0 => s_xor32_out,
    i_D1 => s_nor32_out,
    o_O  => s_mux_stage1_2
  );

mux_stage1_3 : mux2t1_N
  generic map(N => 32)
  port map(
    i_S  => s_out_mux(0),
    i_D0 => s_barrel_out,
    i_D1 => s_ZERO32,
    o_O  => s_mux_stage1_3
  );

mux_stage2_0 : mux2t1_N
  generic map(N => 32)
  port map(
    i_S  => s_out_mux(1),
    i_D0 => s_mux_stage1_0,
    i_D1 => s_mux_stage1_1,
    o_O  => s_mux_stage2_0
  );

mux_stage2_1 : mux2t1_N
  generic map(N => 32)
  port map(
    i_S  => s_out_mux(1),
    i_D0 => s_mux_stage1_2,
    i_D1 => s_mux_stage1_3,
    o_O  => s_mux_stage2_1
  );

mux_stage3 : mux2t1_N
  generic map(N => 32)
  port map(
    i_S  => s_out_mux(2),
    i_D0 => s_mux_stage2_0,
    i_D1 => s_mux_stage2_1,
    o_O  => s_mux_out
  );


-- AND_Ovfl
AND_OVFL : andg2
    port map (
        i_A => s_overflow,
        i_B => s_ovfl_en,
        o_F => s_and_ovfl
    );

-- NOR_Zero (32t1 NOR using 5 stages of 2t1 OR's and a NOR)
gen_stage1: for i in 0 to 15 generate
    OR_stage1 : org2
        port map (
            i_A => s_alu_result(2*i), -- Evens
            i_B => s_alu_result(2*i+1), -- Odds
            o_F => s_stage1(i)
        );
end generate;

gen_stage2: for i in 0 to 7 generate
    OR_stage2 : org2
        port map (
            i_A => s_stage1(2*i), -- Evens
            i_B => s_stage1(2*i+1), -- Odds
            o_F => s_stage2(i)
        );
end generate;

gen_stage3: for i in 0 to 3 generate
    OR_stage3 : org2
        port map (
            i_A => s_stage2(2*i), -- Evens
            i_B => s_stage2(2*i+1), -- Odds
            o_F => s_stage3(i)
        );
end generate;

gen_stage4: for i in 0 to 1 generate
    OR_stage4 : org2
        port map (
            i_A => s_stage3(2*i), -- Evens
            i_B => s_stage3(2*i+1), -- Odds
            o_F => s_stage4(i)
        );
end generate;

OR_stage5 : org2
    port map (
        i_A => s_stage4(0),
        i_B => s_stage4(1),
        o_F => s_stage5
    );

INV_NOR_zero : invg
    port map (
        i_A => s_stage5,
        o_F => s_nor_zero
    );

-- MIPS_ALU Outputs
o_Zero     <= s_nor_zero;
o_CarryOut <= s_carry_out;
o_Ovfl     <= s_and_ovfl;
o_Result   <= s_mux_out;

end structural;
