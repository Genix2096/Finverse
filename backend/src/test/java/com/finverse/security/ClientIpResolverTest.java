package com.finverse.security;

import org.junit.jupiter.api.Test;
import org.springframework.mock.web.MockHttpServletRequest;

import static org.assertj.core.api.Assertions.assertThat;

class ClientIpResolverTest {

    private static MockHttpServletRequest request(String ip, String secret) {
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("10.0.0.1");
        if (ip != null) request.addHeader(ClientIpResolver.IP_HEADER, ip);
        if (secret != null) request.addHeader(ClientIpResolver.SECRET_HEADER, secret);
        return request;
    }

    @Test
    void usesTheReportedAddress_whenTheSecretMatches() {
        assertThat(new ClientIpResolver("s3cret").resolve(request("203.0.113.9", "s3cret"))).isEqualTo("203.0.113.9");
    }

    @Test
    void ignoresTheReportedAddress_otherwise() {
        assertThat(new ClientIpResolver("s3cret").resolve(request("203.0.113.9", "wrong"))).isEqualTo("10.0.0.1");
        assertThat(new ClientIpResolver("s3cret").resolve(request("203.0.113.9", null))).isEqualTo("10.0.0.1");
        assertThat(new ClientIpResolver("").resolve(request("203.0.113.9", ""))).isEqualTo("10.0.0.1");
        assertThat(new ClientIpResolver("s3cret").resolve(request(null, "s3cret"))).isEqualTo("10.0.0.1");
    }
}
