! Basic fortran hello world application
subroutine calculate_area(radius, area)
  real, intent(in) :: radius    ! Input
  real, intent(out) :: area     ! Output
  real, parameter :: pi = 3.14159

  area = pi * radius**2
end subroutine calculate_area

program hello
  use mpi
  implicit none
  integer :: count, rank, ierr, nprocs
  real :: result
  real :: values(5) = (/ 1.0, 2.0, 3.0, 4.0, 5.0 /)
  logical :: is_failed = .false.
  character(len=255) :: msg = "No issue."
  
  call MPI_Init(ierr)
  call MPI_Comm_rank(MPI_COMM_WORLD, rank, ierr)
  call MPI_Comm_size(MPI_COMM_WORLD, nprocs, ierr)
  print *, "Hello from process", rank, "of", nprocs

  if (rank == 0) then
    ! This is the first rank.
    if (is_failed) then
      msg = "Test failed."
    else
      msg = "Test passed."
    end if

    call calculate_area(3.0, result)
    print *, "Area of circle with radius 3.0 is:", result

    do count = 1, 5
      print *, "Iteration:", values(count)
    end do

    print *, msg
  end if
  call MPI_Finalize(ierr)
end program hello
