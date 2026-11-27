{# посмотреть сколько перелетов по всем моделям самолетов через запрос
используя junja шаблонизатор, типо кода питон #}

    {#запрос к базе для заполнения массива#}
{% set aircraft_query %}
  select distinct 
    aircraft_code
  from 
    {{ ref('fct_flights') }}
{% endset %}

{% set aircraft_query_result = run_query(aircraft_query) %} --выполняем запрос
{% if execute %} --если не пустой
    {% set important_aircrafts = aircraft_query_result.columns[0].values() %}
{% else %}
    {% set important_aircrafts = [] %}
{% endif %}



select 
    {% for aircraft in important_aircrafts %} {#цикл, технические команды пишутся в "%"#}
    sum(case when aircraft_code = '{{ aircraft }}' then 1 else 0 end) as fligts_{{aircraft}}
        {% if not loop.last %},{% endif %} {#если это не посдняя строка то ставим запятую#}
    {% endfor %}
from 
    {{ ref('fct_flights') }}

{# что делает код: создаем массив для перебора элеметов
    делаем селект из модели и через цикл проверяем
    сколько вылетов у каждого самолета в массиве 
    на ходу ставим название колонок и через условие if
    проверяем если строка не последняя, то ставим запятую
    #}