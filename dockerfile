arg airflow_version=2.9.2
arg python_version=3.10

from apache/airflow:${airflow_version}-python${python_version}

env airflow_home=/opt/airflow

copy requirements.txt /

run pip install --no-cache-dir "apache-airflow==${airflow_version}" -r /requirements.txt