
`ifndef AHB_MAS_DEFINES_SVH
`define AHB_MAS_DEFINES_SVH

typedef enum bit {HREAD, HWRITE} trans_kind;
typedef enum bit [1:0] {SINGLE, INCR, WRAP} burst_type;
typedef enum bit [1:0] {OKAY, DECODE_ERROR, RETRY, SPLIT} resp_type;
typedef enum bit [1:0] {IDLE, BUSY, NON_SEQ, SEQ} htrans_type;

`endif