-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


--  Nbit_Register.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of n edge-triggered
-- flip-flops with parallel access and reset to create an n-bit register.
--
--
-- NOTES:
-- 2/20/25::Design created.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity Nbit_Register is
    Generic (N : integer := 32);  -- Default width is 32-bit
    Port (
        i_CLK : in  STD_LOGIC;                 -- Clock signal
        i_RST : in  STD_LOGIC;                 -- Reset signal
        i_WE  : in  STD_LOGIC;                 -- Write enable signal
        i_D   : in  STD_LOGIC_VECTOR(N-1 downto 0);  -- Input data (N bits)
        o_Q   : out STD_LOGIC_VECTOR(N-1 downto 0)   -- Output data (N bits)
    );
end Nbit_Register;

architecture structural of Nbit_Register is

    component dffg
        Port (
            i_CLK : in  STD_LOGIC;
            i_RST : in  STD_LOGIC;
            i_WE  : in  STD_LOGIC;
            i_D   : in  STD_LOGIC;
            o_Q   : out STD_LOGIC
        );
    end component;

begin

    -- Generate N instances of the flip-flop for an N-bit register
    gen_reg: for i in 0 to N-1 generate
        flipflop: dffg
        port map (
            i_CLK => i_CLK,
            i_RST => i_RST,
            i_WE  => i_WE,
            i_D   => i_D(i),          -- Connect each bit of input to the flip-flop
            o_Q   => o_Q(i)           -- Connect each bit of output to the corresponding flip-flop
        );
    end generate;

end structural;
