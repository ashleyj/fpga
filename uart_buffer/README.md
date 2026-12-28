This is a reimplementation of UART TX with a FIFO buffer (combination of `fpga/uart` and `fpga/mem`)

# Publish (upload)
```bash
 $ apio upload
```

# Test for FIFO
```bash
 $ pio test --env fifo
```

# Test for UART with memory usage (no tests, just wave)
```bash
 $ pio test
```

# Run Simulation (for debugging)
```bash
 $ apio sim
```

