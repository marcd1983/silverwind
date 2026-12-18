<% if $Image %>
<picture class="contents">
    <% include WebPSources Image=$Image %>
    <img src="$Image.URL" alt="$Alt.ATT"<% if $Image.Width %> width="$Image.Width" height="$Image.Height"<% end_if %><% if $CSSClass %> class="$CSSClass"<% end_if %> loading="lazy">
</picture>
<% end_if %>
