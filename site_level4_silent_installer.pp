node default {
  include chocolatey

  package { 'notepadplusplus.install':
    ensure   => present,
    provider => chocolatey,
    require  => Class['chocolatey'],
  }
}
