# снэпшот отслеживает только дату  'updated_at', отстальные записи нет
# dbt_valid_to_current не обязаьно без нее будет null
# hard_deletes = 'ignore' поведение при удалении на источнике
# hard_deletes = 'invalidate' запись проставляется как закрытая
# hard_deletes = 'new_record' добавляется флаг удаления и прописывается snapshot_meta_column_names
# hard_deletes = 'new_record' при удалении старая запись закрывается и добавляется новая флагом True

{% snapshot snap_city_region %}

{{
   config(
       target_schema='snapshot',
       unique_key='city',

       strategy='timestamp',
       updated_at='updated_at',
       dbt_valid_to_current="'9999-01-01'::date",
 
       hard_deletes = 'new_record',

       snapshot_meta_column_names={
            "dbt_is_deleted": "dbt_is_deleted"
       }
   )
}}

select 
     city
    ,region
    ,country
    ,updated_at 
from 
    {{ ref('city_region') }}

{% endsnapshot %}