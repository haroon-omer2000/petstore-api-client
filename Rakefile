require 'rspec/core/rake_task'

RSpec::Core::RakeTask.new(:spec)

task default: :spec

desc 'Run all tests'
task :test do
  Rake::Task['spec'].invoke
end

desc 'Run integration tests'
task :integration do
  ENV['TEST_TYPE'] = 'integration'
  Rake::Task['spec'].invoke
end

