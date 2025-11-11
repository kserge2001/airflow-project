from airflow import DAG
from airflow.operators.bash import BashOperator
from datetime import datetime

def default_args():
    return {
        'owner': 'team-a',
        'depends_on_past': False,
        'email_on_failure': True,
        'queue': 'team-a',
        'retries': 1,
    }

with DAG('team_a_sample', start_date=datetime(2025,1,1), schedule_interval='@daily', default_args=default_args(), catchup=False) as dag:
    t1 = BashOperator(task_id='echo', bash_command='echo "hello team-a"')
