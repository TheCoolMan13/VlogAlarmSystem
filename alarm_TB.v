module alarm ();

    reg clk;
    reg [5:0] seconds;
    reg [5:0] minutes;
    reg [4:0] hours;

    reg [5:0] Target_sec;
    reg [5:0] Target_min;
    reg [4:0] Target_hours;

    reg alarm_buzzing; // buzzer
    reg reset_btn;     // reset alarm button

    initial begin
        clk = 0;
        seconds = 0;
        minutes = 0;
        hours = 0;

        Target_sec   = 30;
        Target_min   = 15;
        Target_hours = 10;

        alarm_buzzing = 0;
        reset_btn = 0;
    end

    // Clock
    always #5 clk = ~clk;

    // Seconds
    always @(posedge clk) begin
        if (alarm_buzzing == 0) begin 
            if (seconds == 59)
            seconds <= 0;
            else
                seconds <= seconds + 1;
        end
    end

    // Minutes
    always @(posedge clk) begin
        if (seconds == 59) begin
            if (minutes == 59)
                minutes <= 0;
            else
                minutes <= minutes + 1;
        end
    end

    // Hours
    always @(posedge clk) begin
        if (seconds == 59 && minutes == 59) begin
            if (hours == 23)
                hours <= 0;
            else
                hours <= hours + 1;
        end
    end



    always @(posedge clk) begin
        $display("Time: %02d:%02d:%02d", hours, minutes, seconds);
    end

    always @(posedge clk) begin
    if (reset_btn == 1) begin
        alarm_buzzing <= 0;
    end

    else if (seconds == Target_sec && minutes == Target_min && hours == Target_hours) begin
        alarm_buzzing <= 1; 
    end
end

endmodule