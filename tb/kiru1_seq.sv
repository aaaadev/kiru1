class kiru1_base_seq extends uvm_sequence #(kiru1_item);
    `uvm_object_utils(kiru1_base_seq)

    function new(string name = "kiru1_base_seq");
        super.new(name);
    endfunction

    task body();
    endtask
endclass

class kiru1_smoke_seq extends kiru1_base_seq;
    `uvm_object_utils(kiru1_smoke_seq)

    function new(string name = "kiru1_smoke_seq");
        super.new(name);
    endfunction

    task body();
    endtask
endclass
