action :add do
  begin
    user = new_resource.user
    port = new_resource.port
    maxconn = new_resource.maxconn
    cachesize = new_resource.cachesize
    options = new_resource.options

    # install package
    dnf_package 'memcached' do
      action :install
    end

    execute 'create_user' do
      command "/usr/sbin/useradd #{user}"
      ignore_failure true
      not_if "getent passwd #{user}"
    end

    template '/etc/sysconfig/memcached' do
      source 'memcached.erb'
      owner 'root'
      group 'root'
      mode '0644'
      cookbook 'memcached'
      variables({ port: port, user: user, maxconn: maxconn, cachesize: cachesize, options: options })
      notifies :restart, 'service[memcached]', :delayed
    end

    service 'memcached' do
      service_name 'memcached'
      supports status: true, reload: true, restart: true, start: true, enable: true
      action [:enable, :start]
    end

    Chef::Log.info('memcached has been configured correctly.')
  rescue => e
    Chef::Log.error(e.message)
  end
end

action :remove do
  begin
    service 'memcached' do
      supports stop: true
      action :stop
    end

    # uninstall package
    # dnf_package "memcached" do
    #   action :purge
    # end

    # file "/etc/sysconfig/memcached" do
    #   action :delete
    # end

    Chef::Log.info('memcached has been deleted correctly.')
  rescue => e
    Chef::Log.error(e.message)
  end
end
