## Sewer Jam FPGA code and related files
SewerJamPrototype and SewerJamPrototype_bsp - Contains the C code which handles processing and streaming of accelerometer data, displaying score on 7-seg display and sending switch and button data to the Python client script. Also contains the header files that enables the code to run on the FPGA as well as connect to the interfaces and periferals like the switches.
DE10_LITE_Golden_Top.sof - Compiled hardware file that can flash the FPGA with the hardware we need to run the C code and enable us to use interfaces like the UART.
SewerJamFixedPointFilter.c - FIR filter coefficients are handled as fixed point numbers rather than floats which reduces processing time of the accelerometer data. Essentially an optimised version of SewerJamPrototype.c.
jtagread_test.py - Test script which ensures that the accelerometer data is streamed to the python script correctly. Also can send data back so that all functionality relating to the FPGA can be tested.
