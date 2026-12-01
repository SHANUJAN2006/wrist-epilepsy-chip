`default_nettype none

module tt_um_wrist_epilepsy_monitor (
    input  wire [7:0] ui_in,    // Nerve/Muscle vibration sensor input (0 to 255)
    output wire [7:0] uo_out,   // Output pins (Alarm, Status, Vibration Level)
    input  wire [7:0] uio_in,   // Threshold sensitivity adjustment
    output wire [7:0] uio_out,  // Unused output path (tied to 0 to save power)
    output wire [7:0] uio_oe,   // IO direction control (0 = Input mode)
    input  wire       ena,      // Chip enable signal
    input  wire       clk,      // System clock
    input  wire       rst_n     // Active-low reset
);

  assign uio_oe  = 8'b00000000;
  assign uio_out = 8'b00000000;

  localparam [7:0] WAKEUP_THRESHOLD = 8'd90;
  localparam [7:0] SEIZURE_LIMIT    = 8'd185;

  reg [2:0] tremor_counter;
  reg       seizure_alarm;
  reg       chip_awake;

  wire vibration_detected = (ui_in > WAKEUP_THRESHOLD);

  always @(posedge clk) begin
    if (!rst_n) begin
      tremor_counter <= 3'b000;
      seizure_alarm  <= 1'b0;
      chip_awake     <= 1'b0;
    end 
    else if (ena) begin
      if (vibration_detected) begin
        chip_awake <= 1'b1;

        if (ui_in > SEIZURE_LIMIT) begin
          if (tremor_counter == 3'b101) begin
            seizure_alarm <= 1'b1;
          end else begin
            tremor_counter <= tremor_counter + 1'b1;
          end
        end else begin
          tremor_counter <= 3'b000;
          seizure_alarm  <= 1'b0;
        end
      end 
      else begin
        chip_awake     <= 1'b0;
        tremor_counter <= 3'b000;
        seizure_alarm  <= 1'b0;
      end
    end
  end

  assign uo_out[0]   = seizure_alarm;
  assign uo_out[1]   = chip_awake;
  assign uo_out[4:2] = tremor_counter;
  assign uo_out[7:5] = 3'b000;

endmodule

