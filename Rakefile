require "bundler/gem_tasks"
require "rspec/core/rake_task"

#
# run default task to see tasks to build and publish gem
#
task :default do
  system 'rake --tasks'
end

task :test do
  system 'rspec'
end

task :rbs do
  cmd = 'rbs -I sig validate && rbs -I sig -I sig-optional validate'
  if defined?(Bundler) && Bundler.respond_to?(:with_unbundled_env)
    Bundler.with_unbundled_env { sh cmd }
  else
    sh cmd
  end
end

RSpec::Core::RakeTask.new(:spec)