# Keep the source unpublished as a safe default. Jekyll filters unpublished
# documents before it reads _data, so restore this one only after reading the
# release catalog. Both Pages and the download check run the same Jekyll build.
Jekyll::Hooks.register :site, :post_read do |site|
  slug = "multi-comp-2"
  plugins = site.collections.fetch("plugins")
  entry = site.data.fetch("plugins").find { |plugin| plugin["slug"] == slug }
  page = plugins.docs.find { |doc| doc.data["slug"] == slug }

  if entry && entry["status"] == "released"
    unless page
      path = site.in_source_dir("_plugins", "#{slug}.md")
      page = Jekyll::Document.new(path, site: site, collection: plugins)
      page.read
      plugins.docs << page
    end
    page.data["published"] = true
  elsif page && !site.unpublished
    plugins.docs.delete(page)
  end
end
