-------------------------------------------------------------------------
-- Gavin Bunker
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- 
-------------------------------------------------------------------------
-- DESCRIPTION: Testbench for four-stage pipeline registers (IF/ID, ID/EX, EX/MEM, MEM/WB)
-- stall and loop functions
-- NOTES:
-- 4/28/2024::Created
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_flushAndStall is
end entity;

architecture tb of tb_flushAndStall is
  -- Clock signal
  signal clk        : std_logic := '0';
  -- Global reset
  signal rst        : std_logic := '1';

  -- Unused instruction fetch signals
  signal instLd     : std_logic := '0';
  signal instAddr   : std_logic_vector(31 downto 0) := (others => '0');
  signal instExt    : std_logic_vector(31 downto 0) := (others => '0');

  -- Pipeline-register test signals
  signal i_RegD_Input    : std_logic_vector(31 downto 0) := (others=>'0');
  signal o_RegQ_IFID     : std_logic_vector(31 downto 0);
  signal o_RegQ_IDEX     : std_logic_vector(31 downto 0);
  signal o_RegQ_EXMEM    : std_logic_vector(31 downto 0);
  signal o_RegQ_MEMWB    : std_logic_vector(31 downto 0);

  -- Stall (WE) signals: '1'=enabled, '0'=stall
  signal s_RegWE_IFID    : std_logic := '1';
  signal s_RegWE_IDEX    : std_logic := '1';
  signal s_RegWE_EXMEM   : std_logic := '1';
  signal s_RegWE_MEMWB   : std_logic := '1';

  -- Flush (RST) signals: '1'=flush, '0'=normal
  signal s_RegRST_IFID   : std_logic := '0';
  signal s_RegRST_IDEX   : std_logic := '0';
  signal s_RegRST_EXMEM  : std_logic := '0';
  signal s_RegRST_MEMWB  : std_logic := '0';

  component MIPS_processor
    generic (N : integer := 32);
    port(
      iCLK            : in  std_logic;
      iRST            : in  std_logic;
      iInstLd         : in  std_logic;
      iInstAddr       : in  std_logic_vector(31 downto 0);
      iInstExt        : in  std_logic_vector(31 downto 0);
      oALUOut         : out std_logic_vector(31 downto 0);
      oOvfl           : out std_logic;
      i_RegD_Input    : in  std_logic_vector(31 downto 0);
      o_RegQ_IFID     : out std_logic_vector(31 downto 0);
      o_RegQ_IDEX     : out std_logic_vector(31 downto 0);
      o_RegQ_EXMEM    : out std_logic_vector(31 downto 0);
      o_RegQ_MEMWB    : out std_logic_vector(31 downto 0);
      s_RegWE_IFID    : in  std_logic;
      s_RegWE_IDEX    : in  std_logic;
      s_RegWE_EXMEM   : in  std_logic;
      s_RegWE_MEMWB   : in  std_logic;
      s_RegRST_IFID   : in  std_logic;
      s_RegRST_IDEX   : in  std_logic;
      s_RegRST_EXMEM  : in  std_logic;
      s_RegRST_MEMWB  : in  std_logic
    );
  end component;

begin
  -- Clock generation: 10 ns period
  clk_gen : process
  begin
    clk <= '0';
    wait for 10 ns;
    clk <= '1';
    wait for 10 ns;
  end process clk_gen;

  -- Instantiate DUT
  DUT: MIPS_processor
    port map(
      iCLK         => clk,
      iRST         => rst,
      iInstLd      => instLd,
      iInstAddr    => instAddr,
      iInstExt     => instExt,
      i_RegD_Input => i_RegD_Input,
      o_RegQ_IFID  => o_RegQ_IFID,
      o_RegQ_IDEX  => o_RegQ_IDEX,
      o_RegQ_EXMEM => o_RegQ_EXMEM,
      o_RegQ_MEMWB => o_RegQ_MEMWB,
      s_RegWE_IFID => s_RegWE_IFID,
      s_RegWE_IDEX => s_RegWE_IDEX,
      s_RegWE_EXMEM=> s_RegWE_EXMEM,
      s_RegWE_MEMWB=> s_RegWE_MEMWB,
      s_RegRST_IFID=> s_RegRST_IFID,
      s_RegRST_IDEX=> s_RegRST_IDEX,
      s_RegRST_EXMEM=> s_RegRST_EXMEM,
      s_RegRST_MEMWB=> s_RegRST_MEMWB
    );

  -- Stimulus process
  stim_proc: process
  begin
    -- Global reset
    rst <= '1'; wait for 15 ns;
    rst <= '0'; wait for 5 ns;

    -- Cycle 1
    i_RegD_Input <= x"00000001";
    wait for 20 ns;

    -- Cycle 2
    i_RegD_Input <= x"00000002";
    wait for 20 ns;

    -- Cycle 3
    i_RegD_Input <= x"00000003";
    wait for 20 ns;

    -- Cycle 4
    i_RegD_Input <= x"00000004";
    wait for 20 ns;
    i_RegD_Input <= x"00000000";

    --Wait for cycle 4 to reach end
    wait for 60 ns;

    -- Cycle 5
    i_RegD_Input <= x"00000005";
    wait for 20 ns;
    i_RegD_Input <= x"00000000";

    -- Test stall on IF/ID
    s_RegWE_IFID <= '0'; wait for 20 ns;
    s_RegWE_IFID <= '1'; 

    -- Test stall on ID/EX
    s_RegWE_IDEX <= '0'; wait for 20 ns;
    s_RegWE_IDEX <= '1';

    -- Test stall on EX/MEM
    s_RegWE_EXMEM <= '0'; wait for 20 ns;
    s_RegWE_EXMEM <= '1';

    -- Test stall on MEM/WB
    s_RegWE_MEMWB <= '0'; wait for 20 ns;
    s_RegWE_MEMWB <= '1';

    -- Cycle 6
    i_RegD_Input <= x"00000006";
    wait for 20 ns;
    i_RegD_Input <= x"00000000";

    -- Test flush on IF/ID
    s_RegRST_IFID <= '1'; wait for 20 ns;
    s_RegRST_IFID <= '0';

    -- Cycle 7
    i_RegD_Input <= x"00000007";
    wait for 20 ns;
    i_RegD_Input <= x"00000000";
    wait for 20 ns;

    -- Test flush on ID/EX
    s_RegRST_IDEX <= '1'; wait for 20 ns;
    s_RegRST_IDEX <= '0';

    -- Cycle 8
    i_RegD_Input <= x"00000008";
    wait for 20 ns;
    i_RegD_Input <= x"00000000";
    wait for 40 ns;

    -- Test flush on EX/MEM
    s_RegRST_EXMEM <= '1'; wait for 20 ns;
    s_RegRST_EXMEM <= '0';

    -- Cycle 9
    i_RegD_Input <= x"00000009";
    wait for 20 ns;
    i_RegD_Input <= x"00000000";
    wait for 60 ns;

    -- Test flush on MEM/WB
    s_RegRST_MEMWB <= '1'; wait for 20 ns;
    s_RegRST_MEMWB <= '0';

    report "All tests completed successfully." severity note;
    wait;
  end process stim_proc;

end architecture tb;
