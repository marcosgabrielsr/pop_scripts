#!/bin/bash
set -e
set -u

# Setting Variables
mpm_path="$HOME/mpm"
release="R2026b"
destination="$HOME/.local/matlab/$release"
base_softwares=("MATLAB" "Simulink")
control_toolbox=("Control_System_Toolbox" "Symbolic_Math_Toolbox")
embedded_systems_toolbox=("HDL_Verifier" "HDL_Coder")
deep_learning_toolbox=("Deep_Learning_Toolbox" "Deep_Learning_Toolbox_Converter_for_PyTorch_Model_Format")

# Starting Script
echo "[ Installing MATLAB by MPM ]"

# Checking whether the mpm is installed or not
if [[ -x "$mpm_path" ]]; then
	echo "mpm_path: $mpm_path"
	"$mpm_path" install \
	--release="$release" \
	--destination="$destination" \
	--products="${base_softwares[@]}" \
	"${control_toolbox[@]}" \
	"${embedded_systems_toolbox[@]}" \
	"${deep_learning_toolbox[@]}" \
	--no-gpu
else
	echo "The executable (mpm) file was not found!"
	echo "mpm_path: $mpm_path"
	exit 1
fi
