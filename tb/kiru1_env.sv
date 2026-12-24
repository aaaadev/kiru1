class kiru1_env extends uvm_env;
    `uvm_component_utils(kiru1_env)

    kiru1_agent      agent;
    kiru1_scoreboard sb;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent = kiru1_agent::type_id::create("agent", this);
        sb    = kiru1_scoreboard::type_id::create("sb", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agent.mon.ap.connect(sb.item_export);
    endfunction
endclass
