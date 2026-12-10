<!--<h1>'{{ config.site_name }}'</h1>-->
{{ config.extra.added_key }}
<p>
<img src="_images/Percona_Color_Dark.svg" alt="Percona logo" />
</p>
{% set variables = config.plugins['macros'].variables %}
<h1>Server for MongoDB {{ variables.release }}</h1>
{% if config.site_description %}
<h1>{{ config.site_description }}</h1>
{% endif %} 
<h2>{{ variables.release }} ({{ variables.date[variables.release.split('-')[0].replace('.', '') | int] }})</h2>
<br>
<br>
