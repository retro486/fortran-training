program mpi_sum_test
    use mpi
    implicit none

    integer :: ierr, rank, nprocs
    real :: local_val, global_sum

    call MPI_INIT(ierr)
    call MPI_COMM_RANK(MPI_COMM_WORLD, rank, ierr)

    ! Each rank has a different local value (just as an example)
    ! offset rank by 1 since it's 0-indexed
    local_val = real(rank) + 1.0

    ! Combine all local_vals into one global_sum on Rank 0
    call MPI_REDUCE(local_val, global_sum, 1, MPI_REAL, MPI_SUM, 0, MPI_COMM_WORLD, ierr)

    if (rank == 0) then
        print *, "The total sum across all processors is:", global_sum
    end if

    call MPI_FINALIZE(ierr)
end program mpi_sum_test