# AMBA AHB Architecture – README  

## 📖 Overview  
This project implements an **AMBA AHB (Advanced High-performance Bus)** architecture in Verilog.  
It models how a CPU/master communicates with multiple memory/peripheral slaves through a **decoder and multiplexer**, following the AHB protocol.  

The design includes:  
- AHB **Master**  
- **Decoder**  
- **Multiple Slaves** (Slave1 – Slave4)  
- **Multiplexer**  

This makes it easy to extend for SoC-level integration where multiple peripherals and memory devices interact.  

---

## 🏗️ Architecture Flow  
```
   +-----------+        +-----------+        +-----------+
   |           |        |           |        |           |
   |   Master  | -----> |  Decoder  | -----> |   Slaves  |
   |           |        |           |        | (1 to 4)  |
   +-----------+        +-----------+        +-----------+
          ^                                         |
          |-----------------------------------------|
                         via Multiplexer
```

- **Master**: Initiates read/write transactions (`HADDR, HWRITE, HTRANS, HWDATA`).  
- **Decoder**: Based on `HADDR`, selects which slave is active (`HSELx`).  
- **Slaves**: Perform the actual memory/peripheral operation and generate responses (`HRDATA, HRESP, HREADYOUT`).  
- **Multiplexer**: Chooses the active slave’s response and forwards it back to the master.  

---

## ⚡ Features  
- ✅ High-performance pipelined communication  
- ✅ Multiple slave devices supported  
- ✅ Read/Write transactions with burst capability  
- ✅ Modular design (easy to add/remove slaves)  
- ✅ Standard AMBA AHB signals implemented  

---

## 🔗 Module Connections  
1. **Master → Decoder**: Sends address & control signals.  
2. **Decoder → Slaves**: Activates exactly one slave.  
3. **Slave → Multiplexer**: Each slave outputs its data/response.  
4. **Multiplexer → Master**: Routes only the active slave’s response back.  

---

## 🚀 How It Proceeds  
1. **Master** asserts `enable` and provides address, data, and control signals.  
2. **Decoder** checks the address and enables the correct slave.  
3. The selected **Slave** responds with data or acknowledges write.  
4. The **Multiplexer** ensures the master receives only the valid response.  

---

## 📂 Files  
- `ahb_master.v` → Master logic with FSM for read/write transactions.  
- `decoder.v` → Address decoder selecting active slave.  
- `ahb_slave.v` → Slave model responding to master requests.  
- `multiplexer.v` → Routes the correct slave response.  
- `ahb_top.v` → Top-level module connecting everything.  
- `tb_ahb.v` → Testbench for simulation.  

---

## 🔮 Future Scope  
- Extend to **multi-master AHB** with arbitration logic.  
- Add **AHB-Lite compatibility** for low-power peripherals.  
- Integrate with **APB bridge** for connecting simple devices.  
