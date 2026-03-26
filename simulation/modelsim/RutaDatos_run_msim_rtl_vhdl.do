transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/MultiplexorALU.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/SumadorRestadorALU.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/ComparadorALU.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/ExtensionSignoALU.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/ComparadorIgualALU.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/ROM.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/Banco_Registros.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/InmGen.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/Registro.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/MaquinaEstados.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/RAM_cell.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/ALU.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/RAM.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/RutaDatos.vhd}
vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/RiscV.vhd}

vcom -93 -work work {C:/Users/hugor/OneDrive/Escritorio/ICAI 1/ICAI 2.1/Sistemas Digitales II/Laboratorio/Ruta de Datos/riscV_testbench.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneii -L rtl_work -L work -voptargs="+acc"  RiscV_testbench

add wave *
view structure
view signals
run -all
