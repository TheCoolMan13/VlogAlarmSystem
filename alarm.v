module alarm ();

    reg clk;
    reg [5:0] seconds;
    reg [5:0] minutes;
    reg [4:0] hours;

    initial begin
        clk = 0;
        seconds = 0;
        minutes = 0;
        hours = 0;
    end

    // Clock
    always #5 clk = ~clk;

    // Seconds
    always @(posedge clk) begin
        if (seconds == 59)
            seconds <= 0;
        else
            seconds <= seconds + 1;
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

endmodule