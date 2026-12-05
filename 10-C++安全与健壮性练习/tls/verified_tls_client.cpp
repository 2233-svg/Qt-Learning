#include "../../common/console_utf8.hpp"
#include <openssl/err.h>
#include <openssl/ssl.h>
#include <iostream>
#include <memory>
#include <string>

int main(int argc,char**argv){
    console_utf8::configure();
    if(argc!=3){std::cerr<<"用法: verified_tls_client <hostname> <port>\n";return 2;}
    const std::string host=argv[1],port=argv[2];
    using Ctx=std::unique_ptr<SSL_CTX,decltype(&SSL_CTX_free)>;using Ssl=std::unique_ptr<SSL,decltype(&SSL_free)>;
    Ctx ctx(SSL_CTX_new(TLS_client_method()),SSL_CTX_free);if(!ctx){ERR_print_errors_fp(stderr);return 1;}
    SSL_CTX_set_min_proto_version(ctx.get(),TLS1_2_VERSION);
    SSL_CTX_set_verify(ctx.get(),SSL_VERIFY_PEER,nullptr);
    if(SSL_CTX_set_default_verify_paths(ctx.get())!=1){ERR_print_errors_fp(stderr);return 1;}
    BIO* raw=BIO_new_ssl_connect(ctx.get());if(!raw){ERR_print_errors_fp(stderr);return 1;}
    BIO_set_conn_hostname(raw,(host+":"+port).c_str());SSL* ssl=nullptr;BIO_get_ssl(raw,&ssl);
    if(!ssl||SSL_set1_host(ssl,host.c_str())!=1||SSL_set_tlsext_host_name(ssl,host.c_str())!=1){BIO_free_all(raw);ERR_print_errors_fp(stderr);return 1;}
    if(BIO_do_connect(raw)<=0||BIO_do_handshake(raw)<=0||SSL_get_verify_result(ssl)!=X509_V_OK){BIO_free_all(raw);ERR_print_errors_fp(stderr);std::cerr<<"TLS connection/certificate verification failed\n";return 1;}
    std::cout<<"Verified TLS connection to "<<host<<"; peer certificate chain accepted by system trust store.\n";
    BIO_free_all(raw);return 0;
}
