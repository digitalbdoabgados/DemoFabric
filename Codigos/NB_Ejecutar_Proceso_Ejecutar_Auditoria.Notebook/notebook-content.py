# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "a3e5772e-e2cf-4813-b8ca-d95acff2f686",
# META       "default_lakehouse_name": "LHData",
# META       "default_lakehouse_workspace_id": "5ab24211-390a-41f0-a770-4269d674b699",
# META       "known_lakehouses": [
# META         {
# META           "id": "a3e5772e-e2cf-4813-b8ca-d95acff2f686"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

%pip install /lakehouse/default/Files/lib/mi_lib-0.1-py3-none-any.whl

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql import SparkSession
spark = SparkSession.builder.getOrCreate()

from mi_lib import ejecutar_proceso,ejecutar_Auditoria

ejecutar_Auditoria(spark)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql import SparkSession
spark = SparkSession.builder.getOrCreate()

from mi_lib import ejecutar_proceso

ejecutar_proceso(spark)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
