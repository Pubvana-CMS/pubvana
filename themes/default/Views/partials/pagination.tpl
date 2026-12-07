{# Pagination partial: the numbered page list, included by post-list.tpl and archive.tpl. #}
{# Labelled so it is a distinct landmark from the navbar and breadcrumbs. #}
<nav aria-label="Pagination">
    <ul class="pagination justify-content-center">
        {# Conditional: previous link, or a disabled placeholder. #}
        {% if pagination.prev_url %}
        <li class="page-item">
            <a class="page-link" href="{{ pagination.prev_url }}">Previous</a>
        </li>
        {% else %}
        <li class="page-item disabled">
            <span class="page-link">Previous</span>
        </li>
        {% endif %}

        {# Loop: one item per page. The active flag appends the Bootstrap class;
           a gap item (pages omitted between two numbers) is a disabled filler. #}
        {% for page in pagination.pages %}
        {% if page.gap %}
        <li class="page-item disabled">
            <span class="page-link">{{ page.number }}</span>
        </li>
        {% else %}
        <li class="page-item{% if page.active %} active{% endif %}">
            <a class="page-link" href="{{ page.url }}"{% if page.active %} aria-current="page"{% endif %}>{{ page.number }}</a>
        </li>
        {% endif %}
        {% endfor %}

        {# Conditional: next link, or a disabled placeholder. #}
        {% if pagination.next_url %}
        <li class="page-item">
            <a class="page-link" href="{{ pagination.next_url }}">Next</a>
        </li>
        {% else %}
        <li class="page-item disabled">
            <span class="page-link">Next</span>
        </li>
        {% endif %}
    </ul>
</nav>
