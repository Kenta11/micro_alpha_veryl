FPGA     := ../..
SCRIPT   := $(FPGA)/script
M_SOURCE ?= $(FPGA)/machine_program
C_SOURCE ?= $(FPGA)/MICROONE
C_URL    ?= http://www.ced.is.utsunomiya-u.ac.jp/lecture/2026/jikkenb/micro/chap5/MICROONE

M_OBJECT := $(M_SOURCE).b
C_OBJECT := $(C_SOURCE).o
M_COE    := machine_program.coe
C_COE    := control_program.coe
RTL      := $(wildcard $(FPGA)/../rtl/*.veryl)
XPR      := vivado/MICRO-alpha.xpr
BIT      := vivado/MICRO-alpha.runs/impl_1/micro_alpha_veryl_top.bit

.PHONY: all veryl_build bitstream program clean

all: $(XPR)

veryl_build:
	veryl build

$(M_COE): $(M_OBJECT)
	$(SCRIPT)/obj2coe.py $< $@

$(M_OBJECT): $(M_SOURCE)
	rm1asm $< -o $@

$(C_COE): $(C_OBJECT)
	$(SCRIPT)/obj2coe.py $< $@

$(C_OBJECT): $(C_SOURCE)
	rm1masm $< -o $@

$(C_SOURCE):
	tmp=$$(mktemp) && \
	curl -fsS -o $$tmp $(C_URL) && \
	iconv -f sjis -t utf8 $$tmp | tr -d "\32" > $@

$(XPR): | $(M_COE) $(C_COE) veryl_build
	vivado -mode tcl -source $(SCRIPT)/create_project.tcl

bitstream: $(BIT)

$(BIT): $(XPR) $(RTL) constr.xdc $(M_COE) $(C_COE) | veryl_build
	vivado -mode batch -source $(SCRIPT)/build.tcl

program: $(BIT)
	vivado -mode batch -source $(SCRIPT)/program.tcl

clean:
	$(RM) -rf vivado .Xil *.jou *.log *.coe dependencies .build *.f
	$(RM) $(M_OBJECT) $(C_OBJECT) $(C_SOURCE)
