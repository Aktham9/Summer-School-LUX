#!/bin/bash 
#SBATCH --job-name=ex2 
#SBATCH --account=em4hpc_school_2026 
#SBATCH --reservation=hpda_cpu 
#SBATCH --partition=batch 
#SBATCH --qos=normal 
#SBATCH --nodes=1 
#SBATCH --ntasks-per-node=1 
#SBATCH --cpus-per-task=28 
#SBATCH --mem=112G 
#SBATCH --time=02:00:00 
#SBATCH --exclusive 
#SBATCH --output=logs/ex2_%j.out 
#SBATCH --error=logs/ex2_%j.err

source /etc/profile

module --force purge

module load env/development/2024a module load lang/Python/3.12.3-GCCcore-13.3.0 module load lang/SciPy-bundle/2024.05-gfbf-2024a module load data/Arrow/17.0.0-gfbf-2024a module load tools/dask/2024.9.0-gfbf-2024a

python exercise2_dask_singlenode.py