<!--<h1>'{{ config.site_name }}'</h1>-->
{{ config.extra.added_key }}
{% set release = config.plugins['macros'].variables.release %}
{% set release_date = config.plugins['macros'].variables.date[release.split('-')[0].replace('.', '') | int].split('-') %}
<p>
<img src="_images/Percona_Color_Dark.svg" alt="Percona logo" />
</p>
<h1>Server for MongoDB {{ release }}</h1>
{% if config.site_description %}
<h1>{{ config.site_description }}</h1>
{% endif %} 
<h2>{{ release }} ({{ ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'][release_date[1] | int - 1] }} {{ release_date[2] | int }}, {{ release_date[0] }})</h2>
<br>
<br>
