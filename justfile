# List available recipes
[private]
default:
    @just --list

# Open the meetup notebook in JupyterLab (pass a path to open another one)
notebook path="meetups/Meetup_2027_01_14.ipynb":
    uvx --from jupyterlab jupyter-lab "{{path}}"

# Open the Databricks workspace UI in a browser (pass a CLI profile to use another one)
ui profile="":
    host=$(databricks auth describe {{ if profile != "" { "--profile " + quote(profile) } else { "" } }} -o json | jq -er .details.host) && open "$host"
