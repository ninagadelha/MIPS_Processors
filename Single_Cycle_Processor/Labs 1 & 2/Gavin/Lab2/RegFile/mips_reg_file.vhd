-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


--  mips_reg_file.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a
-- 32 register file for a mips ISA.
--
--
-- NOTES:
-- 2/20/25::Design created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity mips_reg_file is
    Port (
        i_CLK      : in  STD_LOGIC;                 -- Clock input
        i_RST      : in  STD_LOGIC;                 -- Reset input
        i_RS       : in  STD_LOGIC_VECTOR(4 downto 0); -- Read register 1 address
        i_RT       : in  STD_LOGIC_VECTOR(4 downto 0); -- Read register 2 address
        i_RD       : in  STD_LOGIC_VECTOR(4 downto 0); -- Write register address
        i_RD_DATA  : in  STD_LOGIC_VECTOR(31 downto 0); -- rd write data input
        o_RS_DATA  : out STD_LOGIC_VECTOR(31 downto 0); -- rs read data output
        o_RT_DATA  : out STD_LOGIC_VECTOR(31 downto 0)  -- rt read data output
    );
end mips_reg_file;

architecture structural of mips_reg_file is

    component decoder_5to32
        Port (
            i_SEL : in  STD_LOGIC_VECTOR(4 downto 0);
            o_OUT : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    component Nbit_Register
        Generic (N : integer := 32);
        Port (
            i_CLK : in  STD_LOGIC;
            i_RST : in  STD_LOGIC;
            i_WE  : in  STD_LOGIC;
            i_D   : in  STD_LOGIC_VECTOR(31 downto 0);
            o_Q   : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    component mux_32to1
        Port (
            i_SEL : in  STD_LOGIC_VECTOR(4 downto 0);
            i_IN  : in  STD_LOGIC_VECTOR(1023 downto 0);
            o_OUT : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal s_WE_REG    : STD_LOGIC_VECTOR(31 downto 0);  -- Write enable signals for registers
    signal s_REGS      : STD_LOGIC_VECTOR(1023 downto 0); -- Concatenated register outputs

begin

    -- Decoder for write enable / rd select
    DECODER: decoder_5to32
        port map (
            i_SEL => i_RD,
            o_OUT => s_WE_REG
        );

    -- Generate 31 (not $0) normal registers
    GEN_REGS: for i in 1 to 31 generate
        REG: Nbit_Register
            generic map (N => 32)
            port map (
                i_CLK => i_CLK,
                i_RST => i_RST,
                i_WE  => s_WE_REG(i),
                i_D   => i_RD_DATA,
                o_Q   => s_REGS(i*32+31 downto i*32) -- Each register contributes 32 bits out of 1024 total
            );
    end generate;

    -- Register $0
    s_REGS(31 downto 0) <= (others => '0');

    -- rs / rt select mux's
    MUX_RS: mux_32to1
        port map (
            i_SEL => i_RS,
            i_IN  => s_REGS,
            o_OUT => o_RS_DATA
        );

    MUX_RT: mux_32to1
        port map (
            i_SEL => i_RT,
            i_IN  => s_REGS,
            o_OUT => o_RT_DATA
        );

end structural;
