
`default_nettype none

module tt_um_wrist_epilepsy_monitor (
    input  wire [7:0] ui_in,    // Nerve/Muscle vibration sensor input (0 to 255)
    output wire [7:0] uo_out,   // Output pins (Alarm, Status, Vibration Level)
    input  wire [7:0] uio_in,   // Threshold sensitivity adjustment from user/app
    output wire [7:0] uio_out,  // Unused output path (tied to 0 to save power)
    output wire [7:0] uio_oe,   // IO direction control (0 = Input mode)
    input  wire       ena,      // Chip enable signal
    input  wire       clk,      // System clock
    input  wire       rst_n     // Active-low reset
);

  // Set bidirectional pins as inputs and tie outputs to 0 to prevent current leakage
  assign uio_oe  = 8'b00000000;
  assign uio_out = 8'b00000000;

  // Threshold parameters for wrist nerve vibrations
  localparam [7:0] WAKEUP_THRESHOLD = 8'd90;   // Chip wakes up only if vibration > 90
  localparam [7:0] SEIZURE_LIMIT    = 8'd185;  // Danger limit for abnormal nerve tremor

  // Internal registers
  reg [2:0] tremor_counter;  // Counts consecutive abnormal nerve vibrations
  reg       seizure_alarm;   // 1 = Trigger Alarm, 0 = Safe
  reg       chip_awake;      // 1 = Active Mode, 0 = Ultra-Low Power Sleep Mode

  // Event-driven wake-up signal (combinational check uses near-zero power)
  wire vibration_detected = (ui_in > WAKEUP_THRESHOLD);

  always @(posedge clk) begin
    if (!rst_n) begin
      // Reset state: Put chip into deep sleep mode
      tremor_counter <= 3'b000;
      seizure_alarm  <= 1'b0;
      chip_awake     <= 1'b0;
    end 
    else if (ena) begin
      if (vibration_detected) begin
        // Wake up the processing logic only when wrist nerve vibration rises
        chip_awake <= 1'b1;

        // Check if nerve vibration exceeds the critical epilepsy warning limit
        if (ui_in > SEIZURE_LIMIT) begin
          if (tremor_counter == 3'b101) begin
            // Confirmed 5 consecutive abnormal pulses -> Trigger Early Warning Alarm
            seizure_alarm <= 1'b1;
          end else begin
            tremor_counter <= tremor_counter + 1'b1;
          end
        end else begin
          // Vibration is moderate (normal hand movement), reset counter
          tremor_counter <= 3'b000;
          seizure_alarm  <= 1'b0;
        end
      end 
      else begin
        // Normal resting state: Put chip back to sleep to save battery current
        chip_awake     <= 1'b0;
        tremor_counter <= 3'b000;
        seizure_alarm  <= 1'b0;
      end
    end
  end

  // Map internal signals to output pins (unused pins tied to 0 for zero leakage)
  assign uo_out   = seizure_alarm;    // Pin 0: High (1) triggers buzzer/phone alert
  assign uo_out   = chip_awake;       // Pin 1: High (1) when chip is awake, Low (0) in sleep
  assign uo_out[4:2] = tremor_counter;   // Pins 2-4: Real-time tremor confirmation count (0-5)
  assign uo_out[7:5] = 3'b000;           // Pins 5-7: Grounded to eliminate floating pin current

endmodule
