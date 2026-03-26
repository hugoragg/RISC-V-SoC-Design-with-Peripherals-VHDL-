library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Banco_Registros is
    Port (
        clk : in STD_LOGIC;          
        reset_n : in STD_LOGIC;           
        AddrA : in STD_LOGIC_VECTOR(4 downto 0); 
        AddrB : in STD_LOGIC_VECTOR(4 downto 0);  
        AddrW : in STD_LOGIC_VECTOR(4 downto 0); 
        Din   : in STD_LOGIC_VECTOR(31 downto 0); 
        EnW   : in STD_LOGIC;                     
        RegA  : out STD_LOGIC_VECTOR(31 downto 0); 
        RegB  : out STD_LOGIC_VECTOR(31 downto 0)  
    );
end Banco_Registros;

architecture Behavioral of Banco_Registros is
    type Registro_Array is array (0 to 31) of STD_LOGIC_VECTOR(31 downto 0);
    signal registros : Registro_Array;
begin
    process (clk, reset_n)
    begin
        if reset_n = '1' then
            
            for i in 0 to 31 loop
                registros(i) <= (others => '0');
            end loop;
        elsif rising_edge(clk) then
            
            RegA <= registros(to_integer(unsigned(AddrA)));
            RegB <= registros(to_integer(unsigned(AddrB)));

            
            if EnW = '1' then
                registros(to_integer(unsigned(AddrW))) <= Din;
            end if;
        end if;
    end process;
end Behavioral;
