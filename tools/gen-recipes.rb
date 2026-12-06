# Writes recipes/<core>.sh and core lines from libretro's GitLab CI iOS jobs.
require 'json'
jobs_file, cores_file, outdir = ARGV
want = File.readlines(cores_file).map(&:strip).reject(&:empty?)
jobs = File.readlines(jobs_file).map { |l| JSON.parse(l) }
SKIPVARS = %w[CORENAME]
TEMPLATE_DEFAULT = {
  'make' => ['make -C ${MAKEFILE_PATH} -f ${MAKEFILE} -j${NUMPROC} platform=ios-arm64'],
}
def sh(v) "\"" + v.to_s.gsub(/["\\`]/) { |c| "\\" + c } + "\"" end
byname = {}
jobs.each do |j|
  cn = j['vars']['CORENAME']
  next unless cn
  # a job may build several cores through ${CORENAME} variants; first wins
  byname[cn] ||= j
end
lines = []
missing = []
want.each do |core|
  j = byname[core]
  unless j
    missing << core
    next
  end
  v = { 'MAKEFILE' => 'Makefile', 'MAKEFILE_PATH' => '.' }.merge(j['vars'])
  body = []
  body << "# from #{j['project']} .gitlab-ci.yml, job #{j['job']} (#{j['kind']})"
  v.each do |k, val|
    next if SKIPVARS.include?(k)
    next if val.is_a?(Hash) || val.is_a?(Array)
    body << "export #{k}=#{sh(val)}"
  end
  case j['kind']
  when 'make', 'make-custom'
    script = j['script'] || TEMPLATE_DEFAULT['make']
    body << 'export platform=ios-arm64' unless v.key?('platform')
    script = [script].flatten
    body.concat(script.map(&:to_s))
  when 'cmake'
    if j['script']
      body << '# the job has its own script'
      body.concat([j['script']].flatten.map(&:to_s))
    else
      body << 'visionos_cmake'
    end
  when 'rust'
    body << 'visionos_cargo'
  end
  File.write(File.join(outdir, "#{core}.sh"), body.join("\n") + "\n")
  lines << [core, j['url'], j['branch'], j['kind']].join("\t")
end
puts lines
STDERR.puts "missing: #{missing.join(' ')}"
