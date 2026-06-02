
#Diretorios

RTL_dir = rtl
TB_dir = tb

#Files

RTL_ar = $(RTL_dir)/ula.sv
TB_ar = $(TB_dir)/tb_ula.sv

#Top

TOP = tb_ula

#Sverifica sintaxe

syntax:
	vlogan -full64 -kdb -sverilog +lint=all $(RTL_ar) $(TB_ar)

#compilação

compile: syntax
	vcs -ull64 -debug_access+all -kdb $(TOP)

#Run

run: compile
	./simv

#waveform

wave: run
	verdi -ssf waves.fsdb


clean:
	rm -rf \
	    csrc \
	    simv* \
	    *.daidir \
		novas* \
		AN.DB \
	    ucli.key \
	    verdi* \
	    DVEfiles \
		.vlogan* \
	    *.fsdb \
	    *.log
