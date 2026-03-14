# Active node manifest.
#
# Use deploy-manifest.ps1 to copy one level file into this file
# before running puppet agent -t on Windows.

node default {
  notify { 'Puppet server is ready. Select a level manifest and deploy it to site.pp.': }
}
