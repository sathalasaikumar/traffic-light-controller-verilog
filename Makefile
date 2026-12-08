SRC = rtl/traffic_light_controller.v
TB  = tb/tb_traffic_light.v

.PHONY: all sim wave synth clean

all: sim

build/sim.vvp: $(SRC) $(TB)
	mkdir -p build
	iverilog -g2012 -o $@ $(SRC) $(TB)

sim: build/sim.vvp
	vvp build/sim.vvp

wave: sim
	gtkwave traffic_light.vcd &

clean:
	rm -rf build *.vcd

synth:
	yosys -p "read_verilog rtl/traffic_light_controller.v; synth -top traffic_light_controller; stat"
