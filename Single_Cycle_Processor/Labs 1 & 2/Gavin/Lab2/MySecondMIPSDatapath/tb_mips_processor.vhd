-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- tb_mips_processor.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: Top-level entity for the simplified MIPS processor.
--
--
-- NOTES:
-- 2/20-21/25::Created.
-------------------------------------------------------------------------

-- Command to load dmem.hex to ram signal in mem.vhl:
-- "mem load -infile dmem.hex -format hex /tb_mips_processor/DUT/dmem/ram"

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_mips_processor is
end tb_mips_processor;

architecture behavior of tb_mips_processor is

    component mips_processor is
        port (
            i_clk        : in  std_logic;	
            i_rst        : in  std_logic;		
	        i_alu_src    : in  std_logic;		
	        i_nadd_sub   : in  std_logic;		
	        i_ext_type   : in  std_logic;	
	        i_load_en    : in  std_logic;		
            i_mem_wr     : in  std_logic;			
	        i_rs_addr    : in  std_logic_vector(4 downto 0);	
            i_rt_addr    : in  std_logic_vector(4 downto 0);	
            i_rd_addr    : in  std_logic_vector(4 downto 0);	
            i_imm16      : in  std_logic_vector(15 downto 0);
            o_result     : out std_logic_vector(31 downto 0)	
        );
    end component;

    signal i_clk      : std_logic := '0';
    signal i_rst      : std_logic := '1';
    signal i_alu_src  : std_logic := '0';
    signal i_nadd_sub : std_logic := '0';
    signal i_ext_type : std_logic := '0';
    signal i_load_en  : std_logic := '0';
    signal i_mem_wr   : std_logic := '0';
    signal i_rs_addr  : std_logic_vector(4 downto 0) := (others => '0');
    signal i_rt_addr  : std_logic_vector(4 downto 0) := (others => '0');
    signal i_rd_addr  : std_logic_vector(4 downto 0) := (others => '0');
    signal i_imm16    : std_logic_vector(15 downto 0) := (others => '0');
    signal o_result   : std_logic_vector(31 downto 0);

begin

    DUT: mips_processor
        port map (
            i_clk       => i_clk,
            i_rst       => i_rst,
            i_alu_src   => i_alu_src,
            i_nadd_sub  => i_nadd_sub,
            i_ext_type  => i_ext_type,
            i_load_en   => i_load_en,
            i_mem_wr    => i_mem_wr,
            i_rs_addr   => i_rs_addr,
            i_rt_addr   => i_rt_addr,
            i_rd_addr   => i_rd_addr,
            i_imm16     => i_imm16,
            o_result    => o_result
        );

    -- Clock Process
    clk_proc : process
    begin
        while True loop
            i_clk <= '0';
            wait for 50 ns;
            i_clk <= '1';
            wait for 50 ns;
        end loop;
        wait;
    end process;

    -- Test Process
    test_proc: process
    begin
        -- Assert reset, then deassert.
        i_rst <= '1';
        wait for 100 ns;
        i_rst <= '0';
        wait for 100 ns;

        -- Instruction 1: addi $25, $0, 0
        -- $25 = $0 + 0    (i_rd_addr = "11001", i_rs_addr = "00000")
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';  -- use extended immediate
        i_mem_wr   <= '0';
        i_rs_addr  <= "00000";  -- $0
        i_rt_addr  <= "00000";  -- not used
        i_rd_addr  <= "11001";  -- $25
        i_imm16    <= x"0000";
        wait for 100 ns;

        -- Instruction 2: addi $26, $0, 256
        -- $26 = $0 + 256    (i_rd_addr = "11010")
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '0';
        i_rs_addr  <= "00000";  -- $0
        i_rt_addr  <= "00000";
        i_rd_addr  <= "11010";  -- $26
        i_imm16    <= x"0100";  -- 256
        wait for 100 ns;

        -- Instruction 3: lw $1, 0($25)
        -- Load from address = ($25 + 0) into $1.
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '1';  -- select loaded memory value
        i_mem_wr   <= '0';
        i_rs_addr  <= "11001";  -- $25 base address
        i_rt_addr  <= "00000";
        i_rd_addr  <= "00001";  -- $1
        i_imm16    <= x"0000";  -- offset 0
        wait for 100 ns;

        -- Instruction 4: lw $2, 4($25)
        -- Load from address = ($25 + 4) into $2.
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '1';
        i_mem_wr   <= '0';
        i_rs_addr  <= "11001";  -- $25 base address
        i_rt_addr  <= "00000";
        i_rd_addr  <= "00010";  -- $2
        i_imm16    <= x"0004";  -- offset 4
        wait for 100 ns;

        -- Instruction 5: add $1, $1, $2
        -- $1 = $1 + $2  (register operation)
        i_alu_src  <= '0';   -- register mode
        i_nadd_sub <= '0';
        i_ext_type <= '1';   -- don't care
        i_load_en  <= '0';
        i_mem_wr   <= '0';
        i_rs_addr  <= "00001";  -- $1
        i_rt_addr  <= "00010";  -- $2
        i_rd_addr  <= "00001";  -- destination $1
        i_imm16    <= x"0000";
        wait for 100 ns;

        -- Instruction 6: sw $1, 0($26)
        -- Store $1 into memory at address = ($26 + 0)
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';  -- use extended immediate for effective address
        i_mem_wr   <= '1';  -- enable write
        i_rs_addr  <= "11010";  -- $26 base address
        i_rt_addr  <= "00001";  -- $1 (data to store)
        i_rd_addr  <= "00000";  -- not used
        i_imm16    <= x"0000";  -- offset 0
        wait for 100 ns;

        -- Instruction 7: lw $2, 8($25)
        -- Load from address = ($25 + 8) into $2.
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '1';  -- load memory value
        i_mem_wr   <= '0';
        i_rs_addr  <= "11001";  -- $25 base address
        i_rt_addr  <= "00000";
        i_rd_addr  <= "00010";  -- $2
        i_imm16    <= x"0008";  -- offset 8
        wait for 100 ns;

        -- Instruction 8: add $1, $1, $2
        -- $1 = $1 + $2
        i_alu_src  <= '0';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '0';
        i_rs_addr  <= "00001";  -- $1
        i_rt_addr  <= "00010";  -- $2
        i_rd_addr  <= "00001";  -- $1
        i_imm16    <= x"0000";
        wait for 100 ns;

        -- Instruction 9: sw $1, 4($26)
        -- Store $1 into memory at address = ($26 + 4)
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '1';
        i_rs_addr  <= "11010";  -- $26 base address
        i_rt_addr  <= "00001";  -- $1 (data)
        i_rd_addr  <= "00000";
        i_imm16    <= x"0004";  -- offset 4
        wait for 100 ns;

        -- Instruction 10: lw $2, 12($25)
        -- Load from address = ($25 + 12) into $2.
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '1';
        i_mem_wr   <= '0';
        i_rs_addr  <= "11001";  -- $25 base address
        i_rt_addr  <= "00000";
        i_rd_addr  <= "00010";  -- $2
        i_imm16    <= x"000C";  -- offset 12
        wait for 100 ns;

        -- Instruction 11: add $1, $1, $2
        -- $1 = $1 + $2
        i_alu_src  <= '0';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '0';
        i_rs_addr  <= "00001";  -- $1
        i_rt_addr  <= "00010";  -- $2
        i_rd_addr  <= "00001";  -- $1
        i_imm16    <= x"0000";
        wait for 100 ns;

        -- Instruction 12: sw $1, 8($26)
        -- Store $1 into memory at address = ($26 + 8)
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '1';
        i_rs_addr  <= "11010";  -- $26 base address
        i_rt_addr  <= "00001";  -- $1 (data)
        i_rd_addr  <= "00000";
        i_imm16    <= x"0008";  -- offset 8
        wait for 100 ns;

        -- Instruction 13: lw $2, 16($25)
        -- Load from address = ($25 + 16) into $2.
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '1';
        i_mem_wr   <= '0';
        i_rs_addr  <= "11001";  -- $25 base address
        i_rt_addr  <= "00000";
        i_rd_addr  <= "00010";  -- $2
        i_imm16    <= x"0010";  -- offset 16
        wait for 100 ns;

        -- Instruction 14: add $1, $1, $2
        -- $1 = $1 + $2
        i_alu_src  <= '0';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '0';
        i_rs_addr  <= "00001";  -- $1
        i_rt_addr  <= "00010";  -- $2
        i_rd_addr  <= "00001";  -- $1
        i_imm16    <= x"0000";
        wait for 100 ns;

        -- Instruction 15: sw $1, 12($26)
        -- Store $1 into memory at address = ($26 + 12)
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '1';
        i_rs_addr  <= "11010";  -- $26 base address
        i_rt_addr  <= "00001";  -- $1 (data)
        i_rd_addr  <= "00000";
        i_imm16    <= x"000C";  -- offset 12
        wait for 100 ns;

        -- Instruction 16: lw $2, 20($25)
        -- Load from address = ($25 + 20) into $2.
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '1';
        i_mem_wr   <= '0';
        i_rs_addr  <= "11001";  -- $25 base address
        i_rt_addr  <= "00000";
        i_rd_addr  <= "00010";  -- $2
        i_imm16    <= x"0014";  -- offset 20
        wait for 100 ns;

        -- Instruction 17: add $1, $1, $2
        -- $1 = $1 + $2
        i_alu_src  <= '0';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '0';
        i_rs_addr  <= "00001";  -- $1
        i_rt_addr  <= "00010";  -- $2
        i_rd_addr  <= "00001";  -- $1
        i_imm16    <= x"0000";
        wait for 100 ns;

        -- Instruction 18: sw $1, 16($26)
        -- Store $1 into memory at address = ($26 + 16)
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '1';
        i_rs_addr  <= "11010";  -- $26 base address
        i_rt_addr  <= "00001";  -- $1 (data)
        i_rd_addr  <= "00000";
        i_imm16    <= x"0010";  -- offset 16
        wait for 100 ns;

        -- Instruction 19: lw $2, 24($25)
        -- Load from address = ($25 + 24) into $2.
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '1';
        i_mem_wr   <= '0';
        i_rs_addr  <= "11001";  -- $25 base address
        i_rt_addr  <= "00000";
        i_rd_addr  <= "00010";  -- $2
        i_imm16    <= x"0018";  -- offset 24
        wait for 100 ns;

        -- Instruction 20: add $1, $1, $2
        -- $1 = $1 + $2
        i_alu_src  <= '0';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '0';
        i_rs_addr  <= "00001";  -- $1
        i_rt_addr  <= "00010";  -- $2
        i_rd_addr  <= "00001";  -- $1
        i_imm16    <= x"0000";
        wait for 100 ns;

        -- Instruction 21: addi $27, $0, 512
        -- $27 = $0 + 512    (i_rd_addr = "11011")
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';
        i_load_en  <= '0';
        i_mem_wr   <= '0';
        i_rs_addr  <= "00000";  -- $0
        i_rt_addr  <= "00000";
        i_rd_addr  <= "11011";  -- $27
        i_imm16    <= x"0200";  -- 512
        wait for 100 ns;

        -- Instruction 22: sw $1, -4($27)
        -- Store $1 into memory at address = ($27 + (-4))
        i_alu_src  <= '1';
        i_nadd_sub <= '0';
        i_ext_type <= '1';  -- sign extend negative immediate
        i_load_en  <= '0';
        i_mem_wr   <= '1';
        i_rs_addr  <= "11011";  -- $27 base address
        i_rt_addr  <= "00001";  -- $1 (data to store)
        i_rd_addr  <= "00000";
        i_imm16    <= x"FFFC";  -- -4 in two's complement
        wait for 100 ns;
        
        wait;
    end process;

end behavior;


