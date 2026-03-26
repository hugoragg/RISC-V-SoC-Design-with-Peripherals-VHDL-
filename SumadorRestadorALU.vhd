library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity SumadorRestadorALU is
  generic (
    n_bits : integer := 32
  );
  port (
    a_ext   : in std_logic_vector(n_bits downto 0);
    b_ext   : in std_logic_vector(n_bits downto 0);
    alu_op  : in std_logic_vector(3 downto 0); 
    s       : out std_logic_vector(n_bits - 1 downto 0);
    signo   : out std_logic
  );
end SumadorRestadorALU;

architecture behavioral of SumadorRestadorALU is
  signal res : std_logic_vector(n_bits downto 0);
begin
  res <=(a_ext + b_ext) when (alu_op = "0000") else
       a_ext - b_ext when (alu_op = "1000" or alu_op = "0010") else
       unsigned(a_ext) - unsigned(b_ext) when (alu_op = "0011");

  
  signo <= res(n_bits);
  s <= res(n_bits - 1 downto 0);
end behavioral;
