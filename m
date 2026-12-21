Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864821;
	b=V3iXztIONnLNtlRPmohv55CfZXonJR2cOtmm3s/hfN8wAOowA0cqjsVqZT+aqJVG11wu
	 vgxkPfzgf/kqzs1elfw09HkISY/cox2A/nJDS8XHmKhVG+eFCD9SPGm5ADvJ2f2Ash66j
	 fDiPB80Jy9fJgad9V+p+iHeHjWGCL1WSBRiERcy03PlqiD1cTXgqFtk63Vmpm3Eg24EaF
	 5HrgQ3PTw84sHCOWjAqGaOSTj3mWAFDgwH+dJd7MNRvLpVqfWTpB0ygFtyEoWSHElnZ9A
	 FhrTWF+4eNDhuuAfLf6jjXFwgBemF+a1fucIe5XrTDVjz35HUgnbNT1ewRKsqobf0cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864821;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kGLYhPLCveToy6Ge9++mG4yNMqHcGxysXuzGGuPDiss=;
	b=gOEgTfb5cpuiFUfbtgtZQ1tctdGg0AaW7RzgyuUiAFof/9i11pcMjO3t8ffGFzeFU0Cq
	 9mg1Vd3E666lHIyPnWab3CMgTjDwRwt+WNr4Fs7j6CUcGp74wCt6Ji6eCfXAygRW+KMss
	 VIkqIL7OOY+ZE2GmRKUZyX/JPlaxqe1QYvo0ktgCFs5w8OihXV0qHBhtpdIClJOxplzgo
	 1sh8sndltkvP9k0IzaBXGC29v7M7+Js8RvhryFctaI9BPDq5K8lveixYh0dpowBBbtV30
	 8BgoClt+o2lTS93pWG0yNEMutKUwK0a/CJDjw0X2gXkifF54wlFIOMO4hI5M+ZTRIww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=dZDe9s+g;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fgBaD2Xx;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F030F606A68F
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F030F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=dZDe9s+g;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fgBaD2Xx
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 46EF81400215
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:40 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 09:53:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864820; x=
	1797951220; bh=kGLYhPLCveToy6Ge9++mG4yNMqHcGxysXuzGGuPDiss=; b=d
	ZDe9s+gIBt5b4i+s0zGnRD8MR4MrMrLtAHPjQEZ4JIawe/iCcW9s/0SHwI0+D0uj
	tFKAH166+wRdUFp2uhmMFY9YXt4H8ch+vVEbGWf4Fsh1drZjw3kTzvm5W8ULdhl3
	2422TIUqP3JbOQmFU61j/06JOjf6NwFcyBRCWzChSgaA5Mjxo/GkuPa9B3AVON4+
	O3WBF2L9skFThRCcCCe1A2ZP5kwTS0hmxTwOWJiCoEkdlb7eHxuyjQTeKbkbkLCa
	UxWXPoEI4qkmRvqQJMg/Ij8rphpdpi4vr46876UQjWnLtvcfL6L8zRI+DlguMVES
	mDo/1DjvSrYJNf2oaRjZA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864820; x=1797951220; bh=k
	GLYhPLCveToy6Ge9++mG4yNMqHcGxysXuzGGuPDiss=; b=fgBaD2Xx4QCugWbCK
	sY8/cuLygiuJ5CVpA4acXMfNNvRxo/cNIylWiPuG2EwpEMqkufLMqxHhNxjom6o8
	Et8G+4EGFAZjCndAYdPIvCvuRWZQyY3LpovtbyBhIvzB9fCgOYW4RJ+WSH5NQh/F
	IINq9pg3XfNTs+ywcXdYI1Qn9HB7pvKB0l3FN0JJWvquWjtRENcsJg57asrxJJSW
	PIWvI+UGIxyb2y9oWLdpW99DTRP+rNElzc3GnLSpyGi5nq3obbEzeHs0qRlTDre7
	BkfQrWf1bvKvTLQflF3606uc/5x5+IsTwf5PKT+duIQ1sDh9u4+5wWwtzd8cgRxB
	5CHeg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864820; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Ercc/5FtssEjTW58JMYk5DnTSh/nSXOuDik23isU8CRkAGe
	LRwfe5T9sld2Ry8J6XhRNsOTmliXK0lypxFDIBSpeeae1KToKdiyilppm/Jxjgtl
	K1kYVzMkNn1wJ6ZacEmpBeZARDdJwo9o8EM6iwvJ33skt01VBWhGbCaFYVsuQJmd
	iTLkr5bQMaPVUAP7QnK3BOMwkTMZoT1r/O6ihf6SPA99fAGvsNrXMIxGY9NMA8qb
	UBHMHEuaIXhBTlZe0YYuGFtd/KB8Lo5LTnlPyACyUGPoknD1mj1y51Agv+Imz9XW
	wMn+i40MXcjfechWL5Y4Eb4NmhfEdIVjClQok3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:O+8ljIrCILnaXjiYXLBLItlYDkGcpKibX4jKw4Ssr34=:5v7/VFCyoRVEfoz8lXAkybgbpi7SkXfkaoA+eVtd6nw=;
X-ME-Sender: <xms:dD0payuaRBixcyrJQO_zwKYzLYVNBaZeMLnWxNz0Pc9Tcpx--T82zQ>
    <xme:dD0paw2SwjLsrWkC7vcGFkfsr7A1l1Wq0UdgOoyiFbv95cpsI8yXw293YOLNKFUev
    7vYTB0P0XRz4mRgwPWd8iwZN-lIUI1X_8A4Kkub5a61rvwFQ5SSDg>
X-ME-Received: <xmr:dD0pa2QbCyaOEcwqFUgWaoHPKnns7HesihV_bUn5jQnkWQf-W3E_5iloDDSl-6xxzZf4l9E2d5YQmLw376TysXtr>
X-ME-Proxy-Cause: dmFkZTE6ByCEYxunaySfRMB3pARY6C9zWNPXrFSPjZiOLGA+2jemeQmHYJxuwpMq3x6/uj
    E9xNnoxhenJYK3nI0j58xW/uljNWylFYfU0wRdfmcRpJP5dbuPz8qHE3UG+9wiHeYnbDYU
    h322Y8Dep5TQmJGp6sB/CW45uURzxRu0U0Jvssb1+j7ZwMYmNYrkfU8CoHkleyfv7atOVd
    iNp1pxhU2HOyjuNiJLtrFAOTMS1XHbj02rbCN03bo2bzKmxaC5+wgpuHjCur7S8qb/H0Mb
    vcMvZp+WpgwYu36Vi06rhlDBBY1fkIqCZ06JXh8xR2eJWE1oV8GVB5pJIycMHFArsbWneI
    XvF8Pi3IXrBozlhS4y6i8TlwxU6wLKHA+hp3jdLXUelx6pXM49KGdaTKrmaSK7n5fu9SNY
    bocRuI8nlIWtOaYA2tK486gg2ehfSvgK+hbraKzaO/bvc2GbsEuKYXaeLN8Gb5VcmLENV/
    8gukK/g1Oo0F5TDOHnJNgy4jf8paRvtoJ2g1C2pmcPEtS+L5PJdSuPXnfwSYhCZPAwEj8/
    jFYsl46V6VplQF+/n9S5FFoHx47EbrLhFjGP40ySKCCZJnDEoJrPYo7U+MTolPlQlbIUzl
    AX7C0jN/ZINnIVUQpGh+cn+mLEY2z/T0iGjTKDbXQyPmvPM4Q8/590o2u7QQ
X-ME-Proxy: <xmx:dD0pa8v_vmHTX4i0x75KtlH6K1iorpx7ozQO2Kd_c4FcxBiQFWUkwA>
    <xmx:dD0pa0JR9O9OSkqnxKONQjzGbsTO9jKAJIKwnaaEzuCRapNaKs5ONQ>
    <xmx:dD0pawevYX4x2olmIclwIm5HPl-U7e7BIZtB7YLlsf7KumNIFLfSEA>
    <xmx:dD0pa2VyQbmjclL2nP89z-r00maOVpT9oA6iOhrCCja34Wj0V4S1Rw>
    <xmx:dD0pa3iHXd760qWD35A-SBq9UWldIl4w0jluJGiHWCfdBNFt_wWkX5Fm>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:38 -0500 (EST)
From: Tingmao Wang <m@maowtm.org>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>
Cc: Tingmao Wang <m@maowtm.org>,
	Justin Suess <utilityemal77@gmail.com>,
	Jann Horn <jannh@google.com>,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	linux-security-module@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Stelian Stoian <stoianstelian33@gmail.com>,
	=?UTF-8?q?Maxime=20B=C3=A9lair?= <maxime.belair@canonical.com>,
	Juhee Kim <kimjuhi96@gmail.com>
Subject: [RFC PATCH v1 17/19] selftests/landlock: Add supervisor tests for net rules
Date: Mon, 21 Dec 2026 14:51:51 +0000
Message-ID: <20261221145202.843816-18-m@maowtm.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145202.843816-1-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Test that bind and connect for TCP and UDP ports work with supervisor
rulesets.

Test behaviour using either one or two supervisor nested in the same domain
(in the case of two, both have to allow the access in their supervisor
rules).

The effect of LANDLOCK_ADD_RULE_INTERSECT is also tested.

Assisted-by: LLM
Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 tools/testing/selftests/landlock/net_test.c | 385 ++++++++++++++++++++
 1 file changed, 385 insertions(+)

diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index c1b6e288c965..523fa378023f 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -15,6 +15,7 @@
 #include <sched.h>
 #include <stdint.h>
 #include <string.h>
+#include <sys/ioctl.h>
 #include <sys/mount.h>
 #include <sys/prctl.h>
 #include <sys/socket.h>
@@ -3894,4 +3895,388 @@ TEST_F(trace_net_check_rule, check_rule_net_fields)
 	free(buf);
 }
 
+FIXTURE(supervisor_net)
+{
+	struct service_fixture srv0, srv1;
+};
+
+FIXTURE_VARIANT(supervisor_net)
+{
+	const bool nested_supervisor;
+	const int domain;
+	const int type;
+};
+
+FIXTURE_SETUP(supervisor_net)
+{
+	const struct protocol_variant prot = {
+		.domain = variant->domain,
+		.type = variant->type,
+	};
+
+	disable_caps(_metadata);
+
+	ASSERT_EQ(0, set_service(&self->srv0, prot, 0));
+	ASSERT_EQ(0, set_service(&self->srv1, prot, 1));
+
+	setup_loopback(_metadata);
+}
+
+FIXTURE_TEARDOWN(supervisor_net)
+{
+}
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_net, single_supervisor_ipv4_tcp) {
+	/* clang-format on */
+	.nested_supervisor = false,
+	.domain = AF_INET,
+	.type = SOCK_STREAM,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_net, nested_supervisor_ipv4_tcp) {
+	/* clang-format on */
+	.nested_supervisor = true,
+	.domain = AF_INET,
+	.type = SOCK_STREAM,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_net, nested_supervisor_ipv6_tcp) {
+	/* clang-format on */
+	.nested_supervisor = true,
+	.domain = AF_INET6,
+	.type = SOCK_STREAM,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_net, nested_supervisor_ipv4_udp) {
+	/* clang-format on */
+	.nested_supervisor = true,
+	.domain = AF_INET,
+	.type = SOCK_DGRAM,
+};
+
+static int try_bind_service(struct __test_metadata *const _metadata,
+			    const struct service_fixture *const srv)
+{
+	int fd, ret;
+
+	fd = socket_variant(srv);
+	EXPECT_LE(0, fd);
+	if (fd < 0)
+		return fd;
+	ret = bind_variant(fd, srv);
+	EXPECT_EQ(0, close(fd));
+	return ret;
+}
+
+static int try_connect_service(struct __test_metadata *const _metadata,
+			       const struct service_fixture *const srv)
+{
+	int fd, ret;
+
+	fd = socket_variant(srv);
+	EXPECT_LE(0, fd);
+	if (fd < 0)
+		return fd;
+	ret = connect_variant(fd, srv);
+	EXPECT_EQ(0, close(fd));
+	return ret;
+}
+
+TEST_F(supervisor_net, dynamic_bind)
+{
+	const __u64 bind_access = variant->type == SOCK_STREAM ?
+					  LANDLOCK_ACCESS_NET_BIND_TCP :
+					  LANDLOCK_ACCESS_NET_BIND_UDP;
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_net = bind_access,
+	};
+	const struct landlock_net_port_attr port_rule = {
+		.allowed_access = bind_access,
+		.port = self->srv0.port,
+	};
+	const size_t num_layers = variant->nested_supervisor ? 2 : 1;
+	int supervisor_fds[2] = { -1, -1 };
+	size_t i;
+
+	for (i = 0; i < num_layers; i++) {
+		int supervisee_fd;
+
+		supervisor_fds[i] = landlock_create_ruleset(
+			&attr, sizeof(attr),
+			LANDLOCK_CREATE_RULESET_SUPERVISOR);
+		if (supervisor_fds[i] < 0 && errno == EOPNOTSUPP)
+			SKIP(return, "Supervisor support is disabled");
+		ASSERT_LE(0, supervisor_fds[i]);
+
+		supervisee_fd = ioctl(supervisor_fds[i],
+				      LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+		ASSERT_LE(0, supervisee_fd);
+		enforce_ruleset(_metadata, supervisee_fd);
+		ASSERT_EQ(0, close(supervisee_fd));
+	}
+
+	/* Denied before any supervisor commits. */
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->srv0));
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->srv1));
+
+	/* Rule added without commit must not take effect yet. */
+	ASSERT_EQ(0, landlock_add_rule(supervisor_fds[0],
+				       LANDLOCK_RULE_NET_PORT, &port_rule, 0));
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->srv0));
+
+	/* Commit to the first supervisor. */
+	ASSERT_EQ(0, ioctl(supervisor_fds[0], LANDLOCK_IOCTL_COMMIT, 0));
+	if (!variant->nested_supervisor) {
+		EXPECT_EQ(0, try_bind_service(_metadata, &self->srv0));
+	} else {
+		/* Second supervised layer still denies until it commits too. */
+		EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->srv0));
+
+		ASSERT_EQ(0, landlock_add_rule(supervisor_fds[1],
+					       LANDLOCK_RULE_NET_PORT,
+					       &port_rule, 0));
+		ASSERT_EQ(0,
+			  ioctl(supervisor_fds[1], LANDLOCK_IOCTL_COMMIT, 0));
+		EXPECT_EQ(0, try_bind_service(_metadata, &self->srv0));
+	}
+
+	/* Unrelated port remains denied. */
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->srv1));
+
+	for (i = 0; i < num_layers; i++)
+		ASSERT_EQ(0, close(supervisor_fds[i]));
+}
+
+TEST_F(supervisor_net, dynamic_connect)
+{
+	const __u64 connect_access =
+		variant->type == SOCK_STREAM ?
+			LANDLOCK_ACCESS_NET_CONNECT_TCP :
+			LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP;
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_net = connect_access,
+	};
+	const struct landlock_net_port_attr port_rule = {
+		.allowed_access = connect_access,
+		.port = self->srv0.port,
+	};
+	const size_t num_layers = variant->nested_supervisor ? 2 : 1;
+	int supervisor_fds[2] = { -1, -1 };
+	int srv_fd;
+	size_t i;
+
+	/* Start a local peer before enforcing restrictions. */
+	srv_fd = socket_variant(&self->srv0);
+	ASSERT_LE(0, srv_fd);
+	ASSERT_EQ(0, bind_variant(srv_fd, &self->srv0));
+	if (variant->type == SOCK_STREAM)
+		ASSERT_EQ(0, listen(srv_fd, backlog));
+
+	for (i = 0; i < num_layers; i++) {
+		int supervisee_fd;
+
+		supervisor_fds[i] = landlock_create_ruleset(
+			&attr, sizeof(attr),
+			LANDLOCK_CREATE_RULESET_SUPERVISOR);
+		if (supervisor_fds[i] < 0 && errno == EOPNOTSUPP) {
+			EXPECT_EQ(0, close(srv_fd));
+			SKIP(return, "Supervisor support is disabled");
+		}
+		ASSERT_LE(0, supervisor_fds[i]);
+
+		supervisee_fd = ioctl(supervisor_fds[i],
+				      LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+		ASSERT_LE(0, supervisee_fd);
+		enforce_ruleset(_metadata, supervisee_fd);
+		ASSERT_EQ(0, close(supervisee_fd));
+	}
+
+	EXPECT_EQ(-EACCES, try_connect_service(_metadata, &self->srv0));
+
+	/* Commit to the first supervisor. */
+	ASSERT_EQ(0, landlock_add_rule(supervisor_fds[0],
+				       LANDLOCK_RULE_NET_PORT, &port_rule, 0));
+	ASSERT_EQ(0, ioctl(supervisor_fds[0], LANDLOCK_IOCTL_COMMIT, 0));
+	if (!variant->nested_supervisor) {
+		EXPECT_EQ(0, try_connect_service(_metadata, &self->srv0));
+	} else {
+		EXPECT_EQ(-EACCES, try_connect_service(_metadata, &self->srv0));
+
+		ASSERT_EQ(0, landlock_add_rule(supervisor_fds[1],
+					       LANDLOCK_RULE_NET_PORT,
+					       &port_rule, 0));
+		ASSERT_EQ(0,
+			  ioctl(supervisor_fds[1], LANDLOCK_IOCTL_COMMIT, 0));
+		EXPECT_EQ(0, try_connect_service(_metadata, &self->srv0));
+	}
+
+	for (i = 0; i < num_layers; i++)
+		ASSERT_EQ(0, close(supervisor_fds[i]));
+	ASSERT_EQ(0, close(srv_fd));
+}
+
+FIXTURE(supervisor_net_intersect)
+{
+	struct service_fixture tcp_srv0, tcp_srv1, udp_srv0;
+};
+
+FIXTURE_VARIANT(supervisor_net_intersect)
+{
+	const __u64 intersect_access;
+	const int expect_bind;
+	const int expect_connect;
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_net_intersect, keep_bind) {
+	/* clang-format on */
+	.intersect_access = LANDLOCK_ACCESS_NET_BIND_TCP,
+	.expect_bind = 0,
+	.expect_connect = -EACCES,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_net_intersect, intersect_with_ungranted) {
+	/* clang-format on */
+	.intersect_access = LANDLOCK_ACCESS_NET_BIND_TCP |
+			    LANDLOCK_ACCESS_NET_BIND_UDP,
+	.expect_bind = 0,
+	.expect_connect = -EACCES,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_net_intersect, disjoint_ungranted) {
+	/* clang-format on */
+	.intersect_access = LANDLOCK_ACCESS_NET_BIND_UDP,
+	.expect_bind = -EACCES,
+	.expect_connect = -EACCES,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_net_intersect, remove_all) {
+	/* clang-format on */
+	.intersect_access = 0,
+	.expect_bind = -EACCES,
+	.expect_connect = -EACCES,
+};
+
+FIXTURE_SETUP(supervisor_net_intersect)
+{
+	const struct protocol_variant tcp_prot = {
+		.domain = AF_INET,
+		.type = SOCK_STREAM,
+	};
+	const struct protocol_variant udp_prot = {
+		.domain = AF_INET,
+		.type = SOCK_DGRAM,
+	};
+
+	disable_caps(_metadata);
+
+	ASSERT_EQ(0, set_service(&self->tcp_srv0, tcp_prot, 0));
+	ASSERT_EQ(0, set_service(&self->tcp_srv1, tcp_prot, 1));
+	ASSERT_EQ(0, set_service(&self->udp_srv0, udp_prot, 0));
+
+	setup_loopback(_metadata);
+}
+
+FIXTURE_TEARDOWN(supervisor_net_intersect)
+{
+}
+
+TEST_F(supervisor_net_intersect, intersect_rules)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_net = LANDLOCK_ACCESS_NET_BIND_TCP |
+				      LANDLOCK_ACCESS_NET_CONNECT_TCP |
+				      LANDLOCK_ACCESS_NET_BIND_UDP,
+	};
+	const struct landlock_net_port_attr initial_rule = {
+		.allowed_access = LANDLOCK_ACCESS_NET_BIND_TCP |
+				  LANDLOCK_ACCESS_NET_CONNECT_TCP,
+		.port = self->tcp_srv0.port,
+	};
+	const struct landlock_net_port_attr unhandled_rule = {
+		.allowed_access = LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP,
+		.port = self->tcp_srv0.port,
+	};
+	const struct landlock_net_port_attr nonexistent_rule = {
+		.allowed_access = LANDLOCK_ACCESS_NET_BIND_TCP,
+		.port = self->tcp_srv1.port,
+	};
+	const struct landlock_net_port_attr intersect_rule = {
+		.allowed_access = variant->intersect_access,
+		.port = self->tcp_srv0.port,
+	};
+	int supervisor_fd, supervisee_fd;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	/* Add BIND_TCP | CONNECT_TCP on port 0 (BIND_UDP not granted). */
+	ASSERT_EQ(0, landlock_add_rule(supervisor_fd, LANDLOCK_RULE_NET_PORT,
+				       &initial_rule, 0));
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	/* Before commit: all handled accesses denied. */
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->tcp_srv0));
+	EXPECT_EQ(-EACCES, try_connect_service(_metadata, &self->tcp_srv0));
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->udp_srv0));
+
+	/* After first commit: TCP bind/connect allowed, UDP bind still denied. */
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(0, try_bind_service(_metadata, &self->tcp_srv0));
+	EXPECT_EQ(-ECONNREFUSED,
+		  try_connect_service(_metadata, &self->tcp_srv0));
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->udp_srv0));
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->tcp_srv1));
+
+	/* Intersecting with an unhandled access right must fail with EINVAL. */
+	EXPECT_EQ(-1, landlock_add_rule(supervisor_fd, LANDLOCK_RULE_NET_PORT,
+					&unhandled_rule,
+					LANDLOCK_ADD_RULE_INTERSECT));
+	EXPECT_EQ(EINVAL, errno);
+
+	/*
+	 * Intersecting a port with no existing rule must succeed without
+	 * granting access.
+	 */
+	ASSERT_EQ(0, landlock_add_rule(supervisor_fd, LANDLOCK_RULE_NET_PORT,
+				       &nonexistent_rule,
+				       LANDLOCK_ADD_RULE_INTERSECT));
+
+	/* Intersect tcp_srv0 with the variant's access mask. */
+	ASSERT_EQ(0, landlock_add_rule(supervisor_fd, LANDLOCK_RULE_NET_PORT,
+				       &intersect_rule,
+				       LANDLOCK_ADD_RULE_INTERSECT));
+
+	/* Before commit: previous grants still apply. */
+	EXPECT_EQ(0, try_bind_service(_metadata, &self->tcp_srv0));
+	EXPECT_EQ(-ECONNREFUSED,
+		  try_connect_service(_metadata, &self->tcp_srv0));
+
+	/* After commit: intersected access rights take effect. */
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(variant->expect_bind,
+		  try_bind_service(_metadata, &self->tcp_srv0));
+	EXPECT_EQ(variant->expect_connect,
+		  try_connect_service(_metadata, &self->tcp_srv0));
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->udp_srv0));
+	EXPECT_EQ(-EACCES, try_bind_service(_metadata, &self->tcp_srv1));
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

