module alarm (
    input clk,             // 50MHz
    input reset_btn,       // PIN_B8 
    output reg alarm_buzzing // LED or Buzzer 
);

    reg [5:0] seconds = 0;
    reg [5:0] minutes = 0;
    reg [4:0] hours = 0;

    // Hardcoded Targets
    wire [5:0] Target_sec   = 30;
    wire [5:0] Target_min   = 15;
    wire [4:0] Target_hours = 10;

    // --- CLOCK DIVIDER: 50MHz to 1Hz ---
    reg [25:0] clk_counter = 0;
    reg tick_1hz = 0;

    always @(posedge clk) begin
        // 50,000,000 ticks of a 50MHz clock = 1 second
        if (clk_counter == 49_999_999) begin
            clk_counter <= 0;
            tick_1hz <= 1; // Send a 1-clock-cycle pulse
        end else begin
            clk_counter <= clk_counter + 1;
            tick_1hz <= 0;
        end
    end

    always @(posedge clk) begin
        
        if (reset_btn == 0) begin
            alarm_buzzing <= 0;
        end
        
        else if (seconds == Target_sec && minutes == Target_min && hours == Target_hours) begin
            alarm_buzzing <= 1; 
        end

        // 3. Increment Time (Only if alarm is NOT buzzing AND 1 second has passed)
        if (alarm_buzzing == 0 && tick_1hz == 1) begin 
            if (seconds == 59) begin
                seconds <= 0;
                
                if (minutes == 59) begin
                    minutes <= 0;
                    
                    if (hours == 23)
                        hours <= 0;
                    else
                        hours <= hours + 1;
                end else begin
                    minutes <= minutes + 1;
                end
                
            end else begin
                seconds <= seconds + 1;
            end
        end
    end

endmodule