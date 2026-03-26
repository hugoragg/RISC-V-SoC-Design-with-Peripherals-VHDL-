library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MultiplexorALU is
  generic (
    N_BITS: integer := 32;
	 n_bits2: integer:=5
  );
  port (
    s_sum, s_rest: in std_logic_vector(N_BITS - 1 downto 0);
    signo: in std_logic;
    shamt: in std_logic_vector(n_bits2 -1 downto 0);
    a, b: in std_logic_vector(N_BITS - 1 downto 0);
    alu_op: in std_logic_vector(3 downto 0);
    alu_out: out std_logic_vector(N_BITS - 1 downto 0)
  );
end MultiplexorALU;

architecture behavioral of MultiplexorALU is
  constant ceros: std_logic_vector(N_BITS - 2 downto 0) := (others => '0');

begin
   alu: process(alu_op, a, shamt, b,s_rest, s_sum)
   begin
      case alu_op is
         when "0100" =>
            alu_out <= a xor b;
         when "0110" =>
            alu_out <= a or b;
         when "0111" =>
            alu_out <= a and b;
         when "0000" =>
            alu_out <= s_sum;
         when "1000" =>
            alu_out <= s_rest;
         when "0010" =>
            alu_out <= ceros & signo;
         when "0011" =>
            alu_out <= ceros & signo;
         when "0001" =>
            alu_out <= std_logic_vector(shift_left(unsigned(a), to_integer(unsigned(shamt))));
         when "1101" =>
            alu_out <= std_logic_vector(shift_right(unsigned(a), to_integer(unsigned(shamt))));
         when "0101" =>
            alu_out <= std_logic_vector(shift_left(signed(a), to_integer(unsigned(shamt))));
         when others =>
            alu_out <= (others => '0');  -- Default behavior for undefined operations
      end case;
   end process;

end behavioral;
