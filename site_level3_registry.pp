node default {
  $pm_key = 'HKLM\\Software\\PuppetMaster'

  registry_key { $pm_key:
    ensure => present,
  }

  registry_value { "${pm_key}\\MissionStatus":
    ensure  => present,
    type    => string,
    data    => 'Success',
    require => Registry_key[$pm_key],
  }
}
