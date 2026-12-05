az ml model list -g rg-mlopsrafael -w mlw-mlopsrafael -o table

az ml model show -n sentimiento-local -v 1 -g rg-mlopsrafael -w mlw-mlopsrafael \
  --query "{nombre:name, version:version, etiquetas:tags}" -o json