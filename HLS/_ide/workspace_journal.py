# 2026-12-13T18:40:25.524989881
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS")

comp = client.get_component(name="thresh_accel")
comp.run(operation="SYNTHESIS")

cfg = client.get_config_file(path="/media/rissun57/Data1/verilator-virt-fpga/HLS/thresh_accel/hls_config.cfg")

cfg.set_value(section="hls", key="syn.top", value="hls_comp1")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

comp.run(operation="PACKAGE")

comp.run(operation="IMPLEMENTATION")

