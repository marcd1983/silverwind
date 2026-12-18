<%--
    WebP <source> elements for a <picture>: a WebP copy of a JPEG or PNG image
    (SVG, GIF and WebP files are left as they are), plus an optional separate
    phone image. The <img> that follows is the fallback for older browsers:

      <picture class="contents"><% include WebPSources Image=$Me %><img src="$URL" ...></picture>
      <% include WebPSources Image=$Img, MobileImage=$PhoneImg, MobileMedia='(max-width: 767px)' %>

    class="contents" keeps the <picture> out of the layout, so the <img>'s own
    sizing classes work as before.
--%><% if $MobileImage %><% if $MobileImage.Extension == 'jpg' || $MobileImage.Extension == 'jpeg' || $MobileImage.Extension == 'png' %><% with $MobileImage.Convert('webp') %><source media="<% if $Up.MobileMedia %>$Up.MobileMedia<% else %>(max-width: 767px)<% end_if %>" srcset="$URL" type="image/webp"><% end_with %><% end_if %><source media="<% if $MobileMedia %>$MobileMedia<% else %>(max-width: 767px)<% end_if %>" srcset="$MobileImage.URL"><% end_if %><% if $Image.Extension == 'jpg' || $Image.Extension == 'jpeg' || $Image.Extension == 'png' %><% with $Image.Convert('webp') %><source srcset="$URL" type="image/webp"><% end_with %><% end_if %>
