#!/bin/bash

#SBATCH --job-name=GPU_Test
#SBATCH --partition=gpu
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH --cpus-per-task=1
#SBATCH --gres=gpu:1
#SBATCH --time=00:15:00
#SBATCH --output=%j.out
#SBATCH --error=%j.err

. /home/apps/SPACK/spack/share/spack/setup-env.sh
spack load gcc/3wdooxp
spack load cuda/lvol4vd

which nvcc
nvcc --version

time ./32_matrix_mul_gpu
echo
echo "=========================================="
echo "JOB COMPLETED"
echo "=========================================="
