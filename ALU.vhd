	library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU is
  generic (
    N_BITS: integer := 32;
	 n_bits2: integer:=5
  );
  port (
    a, b: in std_logic_vector(N_BITS - 1 downto 0);
    alu_op: in std_logic_vector(3 downto 0);
    shamt: in std_logic_vector(n_bits2 -1 downto 0);
    z, lt, ge: out std_logic;
	 alu_out: out std_logic_vector(n_bits-1 downto 0)
  );
end ALU;

architecture behavioral of ALU is
  signal a_ext, b_ext: std_logic_vector(N_BITS downto 0);
  signal suma: std_logic_vector(N_BITS - 1 downto 0);
  signal signo: std_logic;
  constant ceros: std_logic_vector(N_BITS - 2 downto 0) := (others => '0');
begin

  i1: entity work.ExtensionSignoALU
    generic map (N_BITS => N_BITS)
    port map (
      a      => a,
      b      => b,
      alu_op => alu_op,
      a_ext  => a_ext,
      b_ext  => b_ext
    );

  i2: entity work.SumadorRestadorALU
    generic map (N_BITS => N_BITS)
    port map (
      a_ext  => a_ext,
      b_ext  => b_ext,
      alu_op => alu_op,
      s      => suma,
      signo  => signo
    );
  i3: entity work.ComparadorALU
    port map (
      SIGNO => signo,
      lt    => lt,
      ge    => ge
    );
  i4: entity work.ComparadorIgualALU
    port map (
      a => a,
      b => b,
      z => z
    );
  i5: entity work.MultiplexorALU
    generic map (N_BITS => N_BITS)
    port map (
      s_sum   => suma,
      s_rest  => suma,
		signo=>signo,
      shamt   => shamt,
      a       => a,
      b       => b,
      alu_op  => alu_op,
      alu_out => alu_out
    );
end behavioral;
