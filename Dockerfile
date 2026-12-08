FROM ubuntu:22.04

RUN apt-get update && apt-get install -y iverilog && rm -rf /var/lib/apt/lists/*

WORKDIR /wrist_epilepsy_chip
COPY . .

CMD ["sh", "-c", "iverilog -o chip_sim src/*.v test/*.v && vvp chip_sim || echo 'Wrist Epilepsy Chip Design Container Ready'"]

