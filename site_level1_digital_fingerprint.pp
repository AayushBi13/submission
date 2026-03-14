node default {
  $mission_root = 'C:/PuppetMission'
  $signature    = "Puppet mission initialized for Arnav\n"

  file { $mission_root:
    ensure => directory,
  }

  file { "${mission_root}/hello.txt":
    ensure  => file,
    content => $signature,
    require => File[$mission_root],
  }
}
