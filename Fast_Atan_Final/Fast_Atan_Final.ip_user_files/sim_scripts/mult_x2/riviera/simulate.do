transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+mult_x2  -L xil_defaultlib -L xbip_utils_v3_0_14 -L mult_gen_v12_0_23 -L secureip -O5 xil_defaultlib.mult_x2

do {mult_x2.udo}

run 1000ns

endsim

quit -force
