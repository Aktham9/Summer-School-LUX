#!/bin/bash

#SBATCH --job-name=ex1
#SBATCH --account=em4hpc_school_2026
#SBATCH --reservation=hpda_cpu
#SBATCH --partition=batch
#SBATCH --qos=normal
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=28
#SBATCH --mem=112G
#SBATCH --time=02:00:00
#SBATCH --output=logs/ex1_%j.out
#SBATCH --error=logs/ex1_%j.err

mkdir -p logs

source /etc/profile

module --force purge

module load env/development/2024a
module load lang/Python/3.12.3-GCCcore-13.3.0
module load lang/SciPy-bundle/2024.05-gfbf-2024a
module load data/Arrow/17.0.0-gfbf-2024a

source ~/venvs/hpda-2024a/bin/activate

python exercise1_baseline.py