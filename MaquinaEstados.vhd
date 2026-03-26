library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MaquinaEstados is
	generic(
		gen_w : integer:=32);
    port(
	 reset_n: in std_logic;
	 clk : in std_logic;
	 dato_valido : in std_logic;
	 m_pc: out std_logic_vector(1 downto 0);
	 wr_pc: out std_logic;
	 m_alu_a : out std_logic_vector(1 downto 0);
	 m_alu_b : out std_logic_vector(1 downto 0);
	 m_shamt : out std_logic;
	 alu_op: out std_logic_vector(3 downto 0);
	 en_ir : out std_logic;
	 ir_out: in std_logic_vector(gen_w-1 downto 0);

	 tipo_inst : out std_logic_vector(2 downto 0);
	 wr_pc_cond: out std_logic;
	 m_ram: out std_logic;
	 we_ram: out std_logic;
	 m_banco: out std_logic_vector(1 downto 0);
	 en_banco: out std_logic;
	 tipo_acc: out std_logic_vector(1 downto 0);
	 mask_b0 : out std_logic;
	 l_u: out std_logic
	 );
	 
end MaquinaEstados;

architecture behavioral of MaquinaEstados is
signal ir_out_salcond : std_logic_vector(1 downto 0);
signal opcode :  std_logic_vector(4 downto 0);


type t_estados is (Reset, Fetch,Decod,SalCond,Arit3,auipc3,lwsw3,lui3,lw4,sw4,lw5,Arit4, jal, jalr,inm); 
signal estado_act, estado_sig : t_estados;


begin

opcode<= ir_out (6 downto 2);

VarEstado: process(clk,reset_n)
  begin
    if reset_n = '0' then
      estado_act <= Reset;
    elsif clk'event and clk='1' then
      estado_act <= estado_sig;
    end if;
end process VarEstado;

TransicionEstados: process (estado_act,estado_sig,opcode)
  begin
    estado_sig <= estado_act;
    case estado_act is
	 
      when Reset =>
          estado_sig <= Fetch;
			 
      when Fetch =>
          estado_sig <= Decod;
			 
      when Decod =>
			if opcode = "01100" then
				estado_sig <= Arit3;
			elsif opcode = "11000" then
				estado_sig <= SalCond;
			elsif opcode = "00101" then
				estado_sig <= auipc3;
			elsif opcode = "00000" or opcode = "01000" then
				estado_sig <= lwsw3;
			elsif opcode = "01101" then
				estado_sig <= lui3;
			elsif opcode = "11001" then
				estado_sig <= jalr;
			elsif opcode = "11011" then
				estado_sig <= jal;
			elsif opcode = "00100" then
				estado_sig <= inm;
			end if;
			
		when Arit3 =>
				estado_sig <= Arit4;
				
		when jalr =>
				estado_sig <= Fetch;
				
		when jal =>
				estado_sig <= Fetch;
		
		when Arit4 =>
				estado_sig <= Fetch;
				
		when auipc3 =>
				estado_sig <= Arit4;
				
		when lwsw3 =>
			if opcode = "01000" then
				estado_sig <= sw4;
			elsif opcode= "00000" then
				estado_sig <= lw4; 
			end if;
				
		when lw4 =>
				estado_sig <= lw5; 
				
		when lw5 =>
					estado_sig <= Fetch;
							
		when sw4 =>
				estado_sig <= Fetch;
			
		when SalCond =>
				estado_sig <= Fetch; 
		
		when lui3 =>
				estado_sig <= Fetch; 
				
		when inm =>
				estado_sig <= Arit4;

    end case;
  end process TransicionEstados;


Salidas : process(estado_act)
begin

m_pc <= (others => '0');
wr_pc <= '0';
mask_b0 <= '0';
m_alu_a <= (others => '0');
m_alu_b <= (others => '0');
alu_op <= (others => '1');
en_ir <= '0';
m_shamt <= '0';
tipo_inst  <= (others => '0');
wr_pc_cond <= '0';
m_ram <= '0';
m_banco <= (others => '0');
en_banco <= '0';
tipo_acc <= (others => '0'); --ir_out(13 downto 12);
l_u <= '0'; --ir_out(14)
we_ram <= '0';

case estado_act is

		when Reset =>
		m_pc <= "10";
		wr_pc <= '1';
		
      when Fetch =>
		m_alu_a <= "01";
		m_alu_b <= "01";
		alu_op <= "0000";
		m_pc <= "00";
		wr_pc <= '1';
		en_ir <= '1';
		
			 
      when Decod =>
		tipo_inst  <= "010";
		m_alu_a <= "10";
		m_alu_b <= "10";
		alu_op <= "0000";

			
		when Arit3 =>
		alu_op <= ir_out(30) & ir_out(14) & ir_out(13) & ir_out(12);
		m_alu_a <= "00";
		m_alu_b <= "00";
				
		when Arit4 =>
		m_ram <= '0';
		m_banco <= "00";
		en_banco <= '1';
		
		when jalr =>
		tipo_inst <= "000";
		m_alu_a <= "00";
		m_alu_b <= "10";
		alu_op <= "0000";
		en_banco <= '1';
		m_banco <= "01";
		wr_pc <= '1';
		m_pc <= "00";
		mask_b0 <= '0';
		
		when jal =>
		tipo_inst <= "100";
		m_alu_a <= "10";
		m_alu_b <= "10";
		alu_op <= "0000";
		en_banco <= '1';
		m_banco <= "01";
		wr_pc <= '1';
		m_pc <= "00";
		
				
		when auipc3 =>
		tipo_inst <= "011";
		m_alu_a <= "10";
		m_alu_b <= "10";
		alu_op <= "0000";
				
		when lwsw3 =>
		if opcode = "01000" then
			tipo_inst <= "001";
		elsif opcode = "00000" then
			tipo_inst <= "000";
		end if;
		
		m_alu_a <= "00";
		m_alu_b <= "10";
		alu_op <= "0000";
	
				
		when lw4 =>
		tipo_acc <= ir_out(13) & ir_out(12);
		l_u <= ir_out(14);
				
		when lw5 =>
		l_u <= ir_out(14);
		m_banco <= "00";
		en_banco <= '1';
		m_ram <= '1';
		
		when sw4 =>
		tipo_acc <= ir_out(13) & ir_out(12);
		we_ram <= '1';		
			
		when SalCond =>
		wr_pc_cond <= '1';
		m_pc <= "01";
		m_alu_a <= "00";
		m_alu_b <= "00";
		if (ir_out_salcond = "10" or ir_out_salcond = "11") then
			alu_op <= "0011";
		else
			alu_op <= "0010";
		end if;

		
		when lui3 =>
		tipo_inst <= "011";
		m_banco <= "10";
		en_banco <= '1';
		
		when inm =>
		tipo_inst <= "000";
		m_alu_a <= "00";
		m_alu_b <= "10";
		m_shamt <= '1';
		if ir_out(14 downto 12) = "101" then
			alu_op <= ir_out(30) & ir_out(14 downto 12);
		else
			alu_op <= '0' & ir_out(14 downto 12);
		end if;
		mask_b0 <= '1';

		

    end case;
	 
 end process Salidas;

 
end behavioral;