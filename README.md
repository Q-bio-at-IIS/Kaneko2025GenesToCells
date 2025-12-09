# README
This repository hosts code for "TCR repertoire analysis quantifies effect of irradiation to homeostasis of iNKT cell development in the thymus of mice"

## Instructions for use
### R

1. Install renv if you haven't already:
   ```r
   install.packages("renv")
   ```

2. Restore the project environment by running:
   ```r
   renv::restore()
   ```
   This will install all the required packages at their specified versions as defined in `renv.lock`.

3. Once restored, all code in `02_code` will use the project's isolated environment.


### Mathematica
Run `02_code/Kaneko_Sim_2023_04_18_vary_init.nb`.