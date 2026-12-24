class kiru1_item extends uvm_sequence_item;
    rand bit [31:0] insn;

    `uvm_object_utils_begin(kiru1_item)
        `uvm_field_int(insn, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "kiru1_item");
        super.new(name);
    endfunction
endclass
