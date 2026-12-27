help([[
This module loads libraries for MPAS-Model
]])

whatis([===[Loads libraries for MPAS-Model ]===])
prepend_path("MODULEPATH", '/scratch3/BMC/zrtrr/gge/spack-stack/2.1.1/envs/ue-oneapi-2024.2.1/modules/Core')

load("stack-intel-oneapi-compilers/2024.2.1")
load("stack-intel-oneapi-mpi/2021.13")
load("intel-oneapi-mkl/2024.2")
load("cmake/3.31.8")
load("parallel-netcdf/1.12.3")
load("parallelio/2.6.2")

if mode() == "load" then
  setenv("PNETCDF", os.getenv("parallel_netcdf_ROOT"))
  setenv("NetCDF_C_ROOT", os.getenv("netcdf_c_ROOT"))
  setenv("NetCDF_FORTRAN_ROOT", os.getenv("netcdf_fortran_ROOT"))
  setenv("NETCDF_C_ROOT", os.getenv("netcdf_c_ROOT"))
  setenv("NETCDF_FORTRAN_ROOT", os.getenv("netcdf_fortran_ROOT"))
  setenv("MPI_WRAPPERS", "intel_mpi")
end
if mode() == "unload" then
  unsetenv("PNETCDF")
  unsetenv("NetCDF_C_ROOT")
  unsetenv("NetCDF_FORTRAN_ROOT")
  unsetenv("NETCDF_C_ROOT")
  unsetenv("NETCDF_FORTRAN_ROOT")
  unsetenv("MPI_WRAPPERS")
end
