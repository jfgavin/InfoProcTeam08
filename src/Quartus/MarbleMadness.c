#include <stdio.h>
#include <string.h>

#include <fcntl.h>
#include <unistd.h>

#include "system.h"
#include "altera_up_avalon_accelerometer_spi.h"

#include "altera_avalon_pio_regs.h"
#include <stdlib.h>
#include <sys/alt_stdio.h>

#include <time.h>


//clearing array
void reset_array(char *s){

    for(int i = 0; i < 512; i++){ 
        if(s[i] == '\0') return;
        else s[i] = '\0';
    }
}

//obtain values from comma-separated string for player score, opponent score, and filter coefficients.
void getVals(char *input, char *plyr_score, char *op_score, float *taps){
    char curr = *(input + 1);
    char tmp[512];

    int i = 0;
    int j = 0;
    int k = 1;
    while(curr != ')'){
        switch(i){
            case 0:
                if(curr == ',') plyr_score[j] = '\0'; 
                else plyr_score[j] = curr;
                break;
            case 1:
                if(curr == ',') op_score[2] = '\0';
                else op_score[j] = curr;
                break;
            default:
                if(curr == ',') {
                    tmp[j] = '\0';
                    taps[i - 2] = (float)atof(tmp);
                    reset_array(tmp);
                }
                else tmp[j] = curr;
                break;

        }

        if(curr == ','){
            i++;
            j = 0;
        }
        else{
            j++;
        }


        k++;
        curr = *(input + k);
    }

    op_score[0] = *(input + 4);
    op_score[1] = *(input + 5);
    op_score[2] = '\0';

    tmp[j] = '\0';
    taps[i - 2] = (float)atof(tmp);
    reset_array(tmp);

    return;
}

//tmp will contain both filter coefficients. We seperate this out into filter0 and filter1 variables. 
void parseInput(char * input, char *player_score, char *opponent_score, float *filter_0, float *filter_1) {
	float tmp[2];
	getVals(input, player_score, opponent_score, tmp);
	*filter_0 = tmp[0];
	*filter_1 = tmp[1];
}

//our 2-tap filter using the coefficients received from database. Simply does a weighted average of the two previous values. 
alt_32 filter(float t0, float t1, alt_32 *prev_vals){
    alt_32 sum = 0;
    sum += t0 * prev_vals[0];
    sum += t1 * prev_vals[1];

    return sum;
}

//shift the previous reading back. prev_values[0] should be the most recent reading. 
void shift(alt_32 *prev_vals, alt_32 x_read, int n){
    for(int i = n - 1; i > 0; --i){
        prev_vals[i] = prev_vals[i - 1]; 
    }

    prev_vals[0] = x_read;

    return;
}

alt_32 filter_fixed(int filter0, int filter1, alt_32 prev_vals){
    alt_32 sum = 0;
    sum += filter0 * prev_vals[0] + filter1 * prev_vals[1];
    sum /= pow(2, precision);
    return sum;
}

// Function to display a digit on an 8-bit active low 7-segment display and return its binary representation
int dec_to_7seg(char digit) {
    switch (digit) {
    	case '0':
            return 0b1000000;
        case '1':
            return 0b1111001;
        case '2':
            return 0b0100100;
        case '3':
            return 0b0110000;
        case '4':
            return 0b0011001;
        case '5':
        	return 0b0010010;
        case '6':
            return 0b0000010;
        case '7':
            return 0b1111000;
        case '8':
            return 0b0000000;
        case '9':
            return 0b0010000;
        default:
            return 0b1111110;
    }
}

//clears input buffer
void clear_stdin_buffer() {
    char c;
    while ((read(STDIN_FILENO, &c, 1) > 0) && (c != '\n'));
}


int main()
{
	fcntl(STDIN_FILENO, F_SETFL, O_NONBLOCK); //set stdin to non-blocking mode
	alt_32 x_read, y_read;
	alt_up_accelerometer_spi_dev * acc_dev;
	acc_dev = alt_up_accelerometer_spi_open_dev("/dev/accelerometer_spi");
	char recv_buffer[1024];
	int chars_read;
	char player_score[3];
	char opponent_score[3];
	float filter_0 = 0.5, filter_1 = 0.5; //initialize with something. 
	const int array_size = 2;
	FILE* jtag_file;
	int button_datain, button_pressed, switch_datain;
	jtag_file = fopen("/dev/jtag_uart", "r+"); // r+ opens a file for reading and updating
	char value[1024];
	alt_32 prev_x_vals[array_size];
	alt_32 prev_y_vals[array_size];
	for(int i = 0; i < array_size; i++) {
		prev_x_vals[i] = 0;
		prev_y_vals[i] = 0;
	}

	  while (1){

	    	chars_read = read(STDIN_FILENO, recv_buffer ,sizeof(recv_buffer)); 

            
	    	if (chars_read > 0){ //if we have received a message from the database

	    		parseInput(recv_buffer, player_score, opponent_score, &filter_0, &filter_1); //parse the message

	    		IOWR_ALTERA_AVALON_PIO_DATA(HEX4_BASE, dec_to_7seg(player_score[1])); //display the player score using the 7-segment display
	    		IOWR_ALTERA_AVALON_PIO_DATA(HEX5_BASE, dec_to_7seg(player_score[0]));
	    		IOWR_ALTERA_AVALON_PIO_DATA(HEX0_BASE, dec_to_7seg(opponent_score[1]));
	    		IOWR_ALTERA_AVALON_PIO_DATA(HEX1_BASE, dec_to_7seg(opponent_score[0]));
	    		IOWR_ALTERA_AVALON_PIO_DATA(HEX2_BASE, 0b1111111); //Set these to all off (active low input)
	    		IOWR_ALTERA_AVALON_PIO_DATA(HEX3_BASE, 0b1111111);
	    		clear_stdin_buffer(); //clear the input buffer
	    	}

	    	if (jtag_file){


	    		//Accelerometer
	    		alt_up_accelerometer_spi_read_x_axis(acc_dev, & x_read);
	    		alt_up_accelerometer_spi_read_y_axis(acc_dev, & y_read);
	    		//Filtering
	    		shift(prev_x_vals, x_read, array_size);
	    		shift(prev_y_vals, y_read, array_size);

                
                filter_0=filter_0*pow(2,21);
                filter_1=filter_1*pow(2,21);

                x_read = filter_fixed(filter_0, filter_1, prev_x_vals);
	    		y_read = filter_fixed(filter_0, filter_1, prev_y_vals);

	    		//Button management
	    		button_datain= ~IORD_ALTERA_AVALON_PIO_DATA(BUTTON_BASE);
	    		button_datain &= 0b11;

	    		if(button_datain == 1){ //top button
	    			button_pressed = 1;

	    		}
	    		else {
	    			button_pressed = 0;
	    		}
	    		if(button_datain == 2){} //Bottom button

	    		//Switch Management
	    		switch_datain = IORD_ALTERA_AVALON_PIO_DATA(SWITCH_BASE);

	    		switch_datain &= 0b0000000111;

	    		sprintf(value, "(%ld,%ld,%d,%d)", x_read, y_read, button_pressed, switch_datain);
	    		fprintf(jtag_file, "%s", value); // Passing the formatted string to fprintf
	    		free(value); // Freeing the allocated memory
            }
      }
      fclose(jtag_file);
      return 0;
}