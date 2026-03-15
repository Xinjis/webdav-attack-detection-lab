FROM httpd:2.4

RUN apt-get update && apt-get install -y apache2-utils && rm -rf /var/lib/apt/lists/*

# Enable required modules
RUN sed -i 's/^#LoadModule dav_module/LoadModule dav_module/' /usr/local/apache2/conf/httpd.conf && \
    sed -i 's/^#LoadModule dav_fs_module/LoadModule dav_fs_module/' /usr/local/apache2/conf/httpd.conf && \
    sed -i 's/^#LoadModule dav_lock_module/LoadModule dav_lock_module/' /usr/local/apache2/conf/httpd.conf && \
    sed -i 's/^#LoadModule authn_file_module/LoadModule authn_file_module/' /usr/local/apache2/conf/httpd.conf && \
    sed -i 's/^#LoadModule auth_basic_module/LoadModule auth_basic_module/' /usr/local/apache2/conf/httpd.conf

COPY apache-webdav.conf /usr/local/apache2/conf/extra/apache-webdav.conf
RUN echo "\nInclude conf/extra/apache-webdav.conf\n" >> /usr/local/apache2/conf/httpd.conf

COPY www/ /usr/local/apache2/htdocs/
RUN mkdir -p /usr/local/apache2/var && chown -R daemon:daemon /usr/local/apache2/var
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 80
ENTRYPOINT ["/entrypoint.sh"]
