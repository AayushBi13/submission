node default {
  package { 'Web-Server':
    ensure   => installed,
    provider => windowsfeature,
  }

  $homepage_html = @("HTML")
<!DOCTYPE html>
<html>
  <head><title>Puppet Managed Site</title></head>
  <body>
    <h1>Arnav Puppet Home Page</h1>
    <p>This IIS landing page is enforced by Puppet.</p>
  </body>
</html>
| HTML

  service { 'W3SVC':
    ensure    => running,
    enable    => true,
    hasstatus => true,
    require   => Package['Web-Server'],
  }

  file { 'C:/inetpub/wwwroot/index.html':
    ensure  => file,
    content => $homepage_html,
    require => Package['Web-Server'],
    notify  => Service['W3SVC'],
  }
}
