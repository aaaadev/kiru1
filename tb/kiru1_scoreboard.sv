class kiru1_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(kiru1_scoreboard)

    uvm_analysis_imp #(kiru1_item, kiru1_scoreboard) item_export;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        item_export = new("item_export", this);
    endfunction

    function void write(kiru1_item t);
    endfunction
endclass
