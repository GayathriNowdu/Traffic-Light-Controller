# Four-Way Traffic Light Controller


A Verilog RTL implementation of a four-way traffic light controller using a finite state machine (FSM).

## Objective


Design and simulate a four-way traffic light controller using a finite state machine (FSM). The controller manages traffic flow between North/South and East/West directions using red, yellow, and green signals.

## FSM Design

The controller uses four states:
Divide them into four phases:

| State | North/South | East/West |
|---|---|---|
| S0 | Green | Red |
| S1 | Yellow | Red |
| S2 | Red | Green |
| S3 | Red | Yellow |

The state sequence is:

`S0 → S1 → S2 → S3 → S0`

## State Encoding

Each state is represented using 2 bits:

| State | Encoding |
|---|---|
| S0 | 00 |
| S1 | 01 |
| S2 | 10 |
| S3 | 11 |

Two bits are sufficient because the FSM has four states.

## Timing

For simulation, the state durations are:

| State | Duration |
|---|---:|
| S0 | 5 clock cycles |
| S1 | 2 clock cycles |
| S2 | 5 clock cycles |
| S3 | 2 clock cycles |

