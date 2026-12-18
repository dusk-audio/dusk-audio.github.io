# Build both catalog states in isolation. The checked-out catalog and the
# production output used by the download checker must stay untouched.
require "jekyll"
require "tmpdir"
require "fileutils"

Dir.mktmpdir do |root|
  FileUtils.cp_r(%w[_config.yml _data _includes _layouts _plugins], root)
  catalog = File.join(root, "_data/plugins.yml")
  entries = YAML.safe_load_file(catalog, permitted_classes: [Date])
  plugin = entries.find { |entry| entry["slug"] == "multi-comp-2" }
  %w[in-dev released].each do |status|
    plugin["status"] = status
    File.write(catalog, YAML.dump(entries))
    output = File.join(root, status)
    site = Jekyll::Site.new(Jekyll.configuration(
      "source" => root, "destination" => output, "quiet" => true, "disable_disk_cache" => true
    ))
    site.process
    page = File.join(output, "plugins/multi-comp-2/index.html")
    abort "MC-2 page visibility wrong for #{status}" unless File.file?(page) == (status == "released")
    if status == "released"
      html = File.read(page)
      %w[linux linux-arm64 macos windows].each do |platform|
        abort "Missing MC-2 download for #{platform}" unless html.include?("/multi-comp-2-#{platform}.zip\"")
      end
    end
    puts "MC-2 #{status}: #{File.file?(page) ? 'visible' : 'hidden'}"
  end
end
