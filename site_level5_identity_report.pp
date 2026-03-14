node default {
  $mission_root = 'C:/PuppetMission'

  file { $mission_root:
    ensure => directory,
  }

  $report_content = @("REPORT")
This machine is running ${facts['os']['name']} ${facts['os']['release']['full']} and has ${facts['memory']['system']['total']} of RAM.
| REPORT

  file { "${mission_root}/spec_report.txt":
    ensure  => file,
    content => $report_content,
    require => File[$mission_root],
  }
}
