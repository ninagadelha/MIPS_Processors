-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- equal_nbit.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a simple equal (ALU zero flag) detector
--
--
-- NOTES:
-- 4/18/25::Created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity equal_nbit is
    generic (N : integer := 32);
    Port (
        i_A     : in  std_logic_vector(N-1 downto 0);
        i_B     : in  std_logic_vector(N-1 downto 0);
        o_Equal : out std_logic
    );
end equal_nbit;

architecture Structural of equal_nbit is
    signal s_xnor_bits : std_logic_vector(N-1 downto 0);
	signal comp : std_logic_vector(N downto 0);
begin

comp(0) <= '1';

    -- Bitwise XNOR (if bit is the same, set to 1)
    gen_xnor: for i in 0 to N-1 generate
        s_xnor_bits(i) <= i_A(i) xnor i_B(i);
    end generate;

    -- Bitwise XNOR (if bit is the same, set to 1)
    s_xnor: for i in 1 to N generate
        comp(i) <= s_xnor_bits(i-1) and comp(i-1);
    end generate;

	o_Equal <= comp(N);

    -- Final AND of all bits (if all bits are the same, set to 1)
    --process(i_A, i_B)
        --variable v_result : std_logic := '1';
    --begin
        --for i in 0 to N-1 loop
            --v_result := v_result and s_xnor_bits(i);
        --end loop;
        --o_Equal <= v_result;
    --end process;

end Structural;
