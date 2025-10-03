-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mips_processor.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: Top-level entity for the simplified MIPS processor.
--
--
-- NOTES:
-- 2/20-21/25::Created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity mips_processor is
    port (
        i_clk        : in  std_logic;				-- System clock
        i_rst        : in  std_logic;				-- Reset for the datapath
	i_alu_src    : in  std_logic;				-- Selects ALU source (immediate or register)
	i_nadd_sub   : in  std_logic;				-- Selects addition ('0') or subtraction ('1')
	i_ext_type   : in  std_logic;				-- Selects extension type for immediate (0 = Zero, 1 = Sign)
	i_load_en    : in  std_logic;				-- Selects datapath immediate source (0 = extended immediate, 1 = loaded memory value)
        i_mem_wr     : in  std_logic;				-- Memory write enable ('1' enables a write operation)
	i_rs_addr    : in  std_logic_vector(4 downto 0);	-- Source register address
        i_rt_addr    : in  std_logic_vector(4 downto 0);	-- Second register address
        i_rd_addr    : in  std_logic_vector(4 downto 0);	-- Destination register address
        i_imm16      : in  std_logic_vector(15 downto 0);	-- 16-bit immediate value
        o_result     : out std_logic_vector(31 downto 0)	-- 32-bit final result (either ALU result or memory output)
    );
end mips_processor;

architecture Structural of mips_processor is

    component mips_extender is
        port (
            i_Imm      : in  std_logic_vector(15 downto 0);
            i_ExtType  : in  std_logic;
            o_Extended : out std_logic_vector(31 downto 0)
        );
    end component;

    component mips_reg_file is
        port (
            i_CLK      : in   std_logic;
            i_RST      : in   std_logic;
            i_RS       : in   std_logic_vector(4 downto 0);
            i_RT       : in   std_logic_vector(4 downto 0);
            i_RD       : in   std_logic_vector(4 downto 0);
            i_RD_DATA  : in   std_logic_vector(31 downto 0);
            o_RS_DATA  : out  std_logic_vector(31 downto 0);
	    o_RT_DATA  : out  std_logic_vector(31 downto 0)
        );
    end component;

    component ALU_with_Immediate is
        generic (
            N : integer := 32
        );
        port (
            i_A         : in  std_logic_vector(N-1 downto 0);
            i_B         : in  std_logic_vector(N-1 downto 0); 
            i_Imm       : in  std_logic_vector(N-1 downto 0); 
            i_ALUSrc    : in  std_logic; 
            i_nAdd_Sub  : in  std_logic; 
            o_C         : out std_logic_vector(N-1 downto 0);
            o_carry_out : out std_logic
        );
    end component;

    component mem is
        generic (
            DATA_WIDTH : natural := 32;
            ADDR_WIDTH : natural := 10
        );
        port (
            clk  : in  std_logic;
            addr : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
            data : in  std_logic_vector(DATA_WIDTH-1 downto 0);
            we   : in  std_logic;
            q    : out std_logic_vector(DATA_WIDTH-1 downto 0)
        );
    end component;

    component mux2t1_N is
        generic (
            N : integer := 32
        );
        port (
            i_S  : in  std_logic;
            i_D0 : in  std_logic_vector(N-1 downto 0);
            i_D1 : in  std_logic_vector(N-1 downto 0);
            o_O  : out std_logic_vector(N-1 downto 0)
        );
    end component;

    signal s_extended_imm : std_logic_vector(31 downto 0);
    signal s_alu_result   : std_logic_vector(31 downto 0);
    signal s_mem_out      : std_logic_vector(31 downto 0);
    signal s_mux_out	  : std_logic_vector(31 downto 0);
    signal s_rs_data      : std_logic_vector(31 downto 0);
    signal s_rt_data      : std_logic_vector(31 downto 0);
    
begin

    -- Extends the 16-bit immediate (imm16) to 32 bits.
    ext : mips_extender
        port map (
            i_Imm      => i_imm16,
            i_ExtType  => i_ext_type,
            o_Extended => s_extended_imm
        );

    -- The Register files
    reg : mips_reg_file
        port map (
            i_CLK      => i_clk,
            i_RST      => i_rst,
            i_RS       => i_rs_addr,
            i_RT       => i_rt_addr,
            i_RD       => i_rd_addr,
	    i_RD_DATA  => s_mux_out,
	    o_RS_DATA  => s_rs_data,
	    o_RT_DATA  => s_rt_data
        );

    -- The ALU
    alu : ALU_with_Immediate
        port map (
	    i_A		=> s_rs_data,
	    i_B		=> s_rt_data,
	    i_Imm	=> s_extended_imm,
            i_ALUSrc    => i_alu_src,
            i_nAdd_Sub  => i_nadd_sub,
            o_C		=> s_alu_result
        );

    -- The memory uses the lower 10 bits of the ALU result as its address.
    -- The ALU result is also used as the write data.
    dmem : mem
        generic map (
            DATA_WIDTH => 32,

            ADDR_WIDTH => 10
        )
        port map (
            clk  => i_clk,
            addr => s_alu_result(11 downto 2),
            data => s_rt_data,
            we   => i_mem_wr,
            q    => s_mem_out
        );


    -- Mux to select between the alu result and the loaded memory value
    -- The selected value is fed to the reg file as its write input
    mux : mux2t1_N
        generic map (
            N => 32
        )
        port map (
            i_S  => i_load_en,
            i_D0 => s_alu_result,
            i_D1 => s_mem_out,
            o_O  => s_mux_out
        );

    -- Tie the datapath result directly to the processor output.
    o_result <= s_alu_result;

end Structural;
