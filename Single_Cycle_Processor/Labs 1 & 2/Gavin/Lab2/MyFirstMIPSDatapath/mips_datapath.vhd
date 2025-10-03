-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mips_datapath.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a basic
-- mips datapath
--
--
-- NOTES:
-- 2/20/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity mips_datapath is
    Port (
        i_CLK      : in  STD_LOGIC;
        i_RST      : in  STD_LOGIC;
        i_ALUSrc   : in  STD_LOGIC;
        i_nAdd_Sub : in  STD_LOGIC;
        i_RS       : in  STD_LOGIC_VECTOR(4 downto 0);
        i_RT       : in  STD_LOGIC_VECTOR(4 downto 0);
        i_RD       : in  STD_LOGIC_VECTOR(4 downto 0);
        i_Imm      : in  STD_LOGIC_VECTOR(31 downto 0);
        o_Result   : out STD_LOGIC_VECTOR(31 downto 0)
    );
end mips_datapath;

architecture structural of mips_datapath is

    component mips_reg_file
        Port (
            i_CLK      : in  STD_LOGIC;
            i_RST      : in  STD_LOGIC;
            i_RS       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RT       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RD       : in  STD_LOGIC_VECTOR(4 downto 0);
            i_RD_DATA  : in  STD_LOGIC_VECTOR(31 downto 0);
            o_RS_DATA  : out STD_LOGIC_VECTOR(31 downto 0);
            o_RT_DATA  : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    component ALU_with_Immediate
        Generic (N : integer := 32);
        Port (
            i_A         : in  STD_LOGIC_VECTOR(N-1 downto 0);
            i_B         : in  STD_LOGIC_VECTOR(N-1 downto 0);
            i_Imm       : in  STD_LOGIC_VECTOR(N-1 downto 0);
            i_ALUSrc    : in  STD_LOGIC;
            i_nAdd_Sub  : in  STD_LOGIC;
            o_C         : out STD_LOGIC_VECTOR(N-1 downto 0);
	    o_carry_out : out STD_LOGIC
        );
    end component;

    signal s_RS_DATA   : STD_LOGIC_VECTOR(31 downto 0);
    signal s_RT_DATA   : STD_LOGIC_VECTOR(31 downto 0);
    signal s_ALU_OUT   : STD_LOGIC_VECTOR(31 downto 0);

begin

    -- Register File
    REG_FILE: mips_reg_file
        port map (
            i_CLK     => i_CLK,
            i_RST     => i_RST,
            i_RS      => i_RS,
            i_RT      => i_RT,
            i_RD      => i_RD,
            i_RD_DATA => s_ALU_OUT,
            o_RS_DATA => s_RS_DATA,
            o_RT_DATA => s_RT_DATA
        );

    -- ALU
    ALU_CORE: ALU_with_Immediate
        port map (
            i_A        => s_RS_DATA,
            i_B        => s_RT_DATA,
            i_Imm      => i_Imm,
            i_ALUSrc   => i_ALUSrc,
            i_nAdd_Sub => i_nAdd_Sub,
            o_C        => s_ALU_OUT
	    -- Not using the o_carry_out signal
        );

    -- Output the ALU result
    o_Result <= s_ALU_OUT;

end structural;
