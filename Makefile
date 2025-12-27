FC = mpif90
FFLAGS = -O2 -Wall -std=f95
TARGET = hello
SRC = hello.f90

.PHONY: all clean

all: $(TARGET) mpi_sum

$(TARGET): $(SRC)
	$(FC) $(FFLAGS) -o $@ $^

mpi_sum: mpi_sum.f90
	$(FC) $(FFLAGS) -o $@ $^

clean:
	rm -f $(TARGET) mpi_sum *.o *.mod
