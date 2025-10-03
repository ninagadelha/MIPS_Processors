-- Quartus Prime VHDL Template
-- Single-port RAM with single read/write address

-- Command to load dmem.hex to ram signal in mem.vhl:
-- "mem load -infile dmem.hex -format hex /tb_dmem/dmem/ram"

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_dmem is
end tb_dmem;

architecture behavior of tb_dmem is

    component mem
        generic (
            DATA_WIDTH : natural := 32;
            ADDR_WIDTH : natural := 10
        );
        port (
            clk  : in  STD_LOGIC;
            addr : in  STD_LOGIC_VECTOR(ADDR_WIDTH-1 downto 0);
            data : in  STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
            we   : in  STD_LOGIC := '1';
            q    : out STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0)
        );
    end component;

    signal s_CLK  : STD_LOGIC := '0';
    signal s_ADDR : STD_LOGIC_VECTOR(9 downto 0);  -- 10-bit Address
    signal s_DATA : STD_LOGIC_VECTOR(31 downto 0);
    signal s_WE   : STD_LOGIC := '0';
    signal s_Q    : STD_LOGIC_VECTOR(31 downto 0);

    constant CLK_PERIOD : time := 100 ns;

begin

    -- Memory Module (dmem)
    dmem: mem
        generic map (
            DATA_WIDTH => 32,
            ADDR_WIDTH => 10
        )
        port map (
            clk  => s_CLK,
            addr => s_ADDR,
            data => s_DATA,
            we   => s_WE,
            q    => s_Q
        );

    -- Clock Process
    P_CLK: process
    begin
        while true loop
            s_CLK <= '0';
            wait for CLK_PERIOD / 2;
            s_CLK <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;

    -- Test Process
    P_TB: process
    begin
        -- (1) Read the initial 10 values stored in memory
	-- (2) Write the same values to new addresses (starting at 0x100)
        report "Reading Initial Values from Memory";
        for i in 0 to 9 loop
            s_WE   <= '0';
            s_ADDR <= std_logic_vector(to_unsigned(i, 10));
            wait for CLK_PERIOD;
            report "Read from Address " & integer'image(i) & " : " & integer'image(to_integer(signed(s_Q)));

	    s_WE   <= '1';
            s_ADDR <= std_logic_vector(to_unsigned(16#100# + i, 10)); -- Start at 0x100
            s_DATA <= s_Q;  -- Write the previously read value
	    wait for CLK_PERIOD;
        end loop;

        -- (3) Read the values back to verify the write operation
        report "Verifying Written Values";
        for i in 0 to 9 loop
            s_WE   <= '0';
            s_ADDR <= std_logic_vector(to_unsigned(16#100# + i, 10));
            wait for CLK_PERIOD;
            report "Read from Address 0x" & integer'image(16#100# + i) & " : " & integer'image(to_integer(signed(s_Q)));
        end loop;
        wait;
    end process;

end behavior;
