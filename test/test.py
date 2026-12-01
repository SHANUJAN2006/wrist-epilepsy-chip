import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

@cocotb.test()
async def test_project(dut):
    dut._log.info("Start Wrist Epilepsy Monitor Test")

    clock = Clock(dut.clk, 10, units="us")
    cocotb.start_soon(clock.start())

    # Reset
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 2)

    # 1. Normal resting state (Sleep mode check)
    dut.ui_in.value = 50
    await ClockCycles(dut.clk, 3)
    assert dut.uo_out.value == 0, "Chip should be in sleep mode"

    # 2. Abnormal nerve tremor state (Trigger alarm after 5 consecutive pulses)
    dut.ui_in.value = 200
    await ClockCycles(dut.clk, 7)
    assert (int(dut.uo_out.value) & 1) == 1, "Seizure alarm should be triggered"

