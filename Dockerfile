FROM ubuntu:22.04

RUN apt-get update && apt-get install -y iverilog && rm -rf /var/lib/apt/lists/*

WORKDIR /chip_design
COPY . .


CMD ["sh", "-c", "if ls *.v 1> /dev/null 2>&1; then iverilog -o chip_sim *.v && vvp chip_sim; else echo 'Chip Design Project Ready'; fi"]
