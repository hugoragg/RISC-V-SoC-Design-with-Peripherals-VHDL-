library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RiscV_testbench is 
end entity RiscV_testbench;

architecture behavioral of RiscV_testbench is
    signal reset_n: std_logic;
    signal clk: std_logic := '0';

    component RiscV
        port (
            clk: in std_logic;
            reset_n: in std_logic
        );
    end component;

begin
   
    i1: RiscV
    port map (
        reset_n => reset_n,
        clk => clk
    );
    
    
    reset_n <= '0';
    clk <= not clk after 10 ns;

   
    process
    begin
        wait for 15 ns;
        reset_n <= '1'; 
        wait for 10 ns;  
        reset_n <= '0';  
        wait; 
    end process;

end architecture behavioral;
