require 'yaml'
require 'json'
dir = ARGV[0]
KIND = {
  '.libretro-ios-arm64-make-default' => 'make',
  '.libretro-ios-arm64' => 'make-custom',
  '.libretro-ios-cmake-arm64' => 'cmake',
  '.libretro-rust-ios-arm64-default' => 'rust',
}
idx = File.readlines(File.join(dir, '_index.tsv')).map { |l| l.chomp.split("\t") }
idx.each do |path, br, url|
  fn = File.join(dir, path.gsub('/', '__') + '.yml')
  next unless File.exist?(fn)
  begin
    y = YAML.safe_load(File.read(fn), aliases: true) || {}
  rescue => e
    STDERR.puts "#{path}: #{e.message.lines.first}"
    next
  end
  next unless y.is_a?(Hash)
  gvars = y['variables'].is_a?(Hash) ? y['variables'] : {}
  y.each do |job, d|
    next unless d.is_a?(Hash)
    next if job.start_with?('.')
    chain = []
    vars = {}
    script = nil
    before = nil
    seen = {}
    walk = lambda do |j|
      return if seen[j]; seen[j] = true
      jd = y[j]
      ext = jd.is_a?(Hash) ? jd['extends'] : (j == job ? nil : nil)
      ext = [ext].flatten.compact
      ext.each do |e|
        chain << e
        walk.call(e) if y[e].is_a?(Hash)
      end
      if jd.is_a?(Hash)
        vars.merge!(jd['variables']) if jd['variables'].is_a?(Hash)
        script = jd['script'] if jd['script']
        before = jd['before_script'] if jd['before_script']
      end
    end
    walk.call(job)
    kind = chain.map { |c| KIND[c] }.compact.first
    next unless kind
    v = gvars.merge(vars).transform_values { |x| x.is_a?(Integer) || x.is_a?(Float) ? x.to_s : x }
    mats = (y[job]["parallel"].is_a?(Hash) && y[job]["parallel"]["matrix"].is_a?(Array)) ? y[job]["parallel"]["matrix"] : [{}]
    mats.each do |m|
      vv = v.merge(m.transform_values { |x| x.is_a?(Array) ? x.first.to_s : x.to_s })
      puts JSON.generate({ "project" => path, "branch" => br, "url" => url, "job" => job,
                           "kind" => kind, "vars" => vv, "script" => script, "before" => before })
    end
    next
    puts JSON.generate({ 'project' => path, 'branch' => br, 'url' => url, 'job' => job,
                         'kind' => kind, 'vars' => v, 'script' => script })
  end
end
