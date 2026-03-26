library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RutaDatos is
	generic(
		gen_w : integer := 32);
	port(
	clk : in std_logic; 
	reset_n : in std_logic; 
	m_alu_a,m_alu_b : in std_logic_vector(1 downto 0); 
	wr_pc,wr_pc_cond : in std_logic; 
	m_pc : in std_logic_vector(1 downto 0); 
	en_ir : in std_logic; 
	tipo_inst : in std_logic_vector(2 downto 0); 
	mask_b0 : in std_logic; 
	m_banco : in std_logic_vector(1 downto 0); 
	en_banco: in std_logic; 
	alu_op : in std_logic_vector(3 downto 0); 
	m_shamt : in std_logic; 
	m_ram : in std_logic; 
	d_out_ram : in std_logic_vector(gen_w-1 downto 0); --La salida de la RAM que es entrada en la ruta de Datos
	
	ir_out: out std_logic_vector(gen_w-1 downto 0);
	d_out : out std_logic_vector(gen_w-1 downto 0); 
	addr: out std_logic_vector(gen_w -1 downto 0)
	); 

	end RutaDatos;

	
architecture structural of RutaDatos is


-- ROM / PC_IR
signal pc_in, pc_out, pc_ir: std_logic_vector(gen_w-1 downto 0); 
signal en_pc: std_logic; 

-- IR 
signal ir_in, ir_out_i : std_logic_vector(gen_w-1 downto 0); 

-- INMGEN
signal inm: std_logic_vector(gen_w-1 downto 0); 

-- m bancoReg
signal d_ram_alu :std_logic_vector(gen_w-1 downto 0);  
signal d_in_banco: std_logic_vector(gen_w-1 downto 0); 
 
 -- mux alu
signal reg_a: std_logic_vector(gen_w-1 downto 0); 
signal reg_b: std_logic_vector(gen_w-1 downto 0); 

-- ALU
signal z,lt,ge :  std_logic;
signal alu_out : std_logic_vector(gen_w-1 downto 0);

-- AluR
signal alur_out: std_logic_vector(gen_w-1 downto 0); 


-- MUX Shamt
signal shamt:  std_logic_vector(4 downto 0); 


signal ir_out14to12 : std_logic_vector(1 downto 0);


signal a: std_logic_vector(gen_w-1 downto 0);
signal b: std_logic_vector(gen_w-1 downto 0);

signal s_mux_ir: std_logic;


begin



-- MUX BANCO

d_in_banco <=
		d_ram_alu when m_banco= "00" else
		pc_out when m_banco= "01" else
		inm when m_banco= "10" else
	(others => '0');	
	
-- MUX a
	
a <=
		reg_a when m_alu_a = "00" else
		pc_out when m_alu_a = "01" else
		pc_ir when m_alu_a = "10" else
		(others => '0') ;

 --MUX b
b <=
		reg_b when  m_alu_b = "00" else
		X"00000004" when m_alu_b = "01" else
		inm when m_alu_b = "10" else
		(others => '0');

--Señal Intermedia ir_out14to12
ir_out14to12 <= ir_out_i(14) & ir_out_i(12);

--MUX Arriba izq
	s_mux_ir <=
		z when ir_out14to12 = "00" else
		not(z) when ir_out14to12 =  "01" else
		lt when ir_out14to12 = "10" else
		ge when ir_out14to12 = "11" else
		'0';

--Salida de Arriba izq
en_pc <= (s_mux_ir and wr_pc_cond) or (wr_pc);

-- MUX Shamt
shamt <=
	reg_b(4 downto 0) when m_shamt = '0' else
	ir_out_i(24 downto 20) when m_shamt = '1' else "00000";

--MUX derecha del todo
d_ram_alu <=
	alur_out when m_ram = '0' else
	d_out_ram when m_ram = '1' else
	(others => '0');

--MUX izq medio
pc_in <=
	alu_out when m_pc = "00" else 
	alur_out when m_pc = "01" else
	(others => '0') when m_pc = "10" else	
	(others => '0');

--FLipFlop PC
PC: entity work.Registro
port map(
	
	clk => clk,
	reset_n => reset_n,
	d => pc_in,
	en => en_pc,
	q => pc_out);

--Bien
ROM: entity work.ROM
port map(
	
	clk => clk,
	en_pc => en_pc,
	addr => pc_out,
	data => ir_in);

--FlipFlop IR
IR: entity work.Registro
port map(
	
	clk => clk,
	reset_n => reset_n,
	d => ir_in,
	en => en_ir,
	q => ir_out_i);

--FLipFlop PC_IR
PC_IR0: entity work.Registro
port map(

	clk => clk,
	reset_n => reset_n,
	d => pc_out,
	en => en_ir,
	q => pc_ir);
	
--Bien
InmGen: entity work.InmGen
port map(
	inm => ir_out_i,
	tipo_inst => tipo_inst,
	mask_b0 => mask_b0,
	ir_out => inm);
	
--Bien
Banco_Reg: entity work.Banco_Registros
port map(
	clk => clk,
	reset_n => reset_n,
	AddrA => ir_out_i(19 downto 15),
	AddrB =>  ir_out_i(24 downto 20),
	AddrW => ir_out_i(11 downto 7),
	Din => d_in_banco,
	EnW => en_banco,
	RegA => reg_a,
	Regb => reg_b);

--Bien
ALUi: entity work.ALU
port map(
	a => a,
	b => b,
	shamt => shamt,
	alu_op => alu_op,
	z => z,
	lt => lt,
	ge => ge,
	alu_out => alu_out);
	
--FLipFlop AluR
ALU_R: entity work.Registro
port map(
	
	clk => clk,
	reset_n => reset_n,
	d => alu_out,
	en => '1',
	q => alur_out);

--Salidas
ir_out <= ir_out_i; --Para la maquina de estados
d_out <= reg_b; -- ENtrada para la RAM
addr <= alur_out; -- ENtrada para la RAM

end structural;