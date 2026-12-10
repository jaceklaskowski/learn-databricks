# List available recipes
default:
    @just --list

# Open the meetup notebook in JupyterLab (pass a path to open another one)
notebook path="meetups/Meetup_2026_12_10.ipynb":
    uvx --from jupyterlab jupyter-lab "{{path}}"
