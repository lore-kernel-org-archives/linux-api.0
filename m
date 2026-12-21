Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864826;
	b=mP1ErjyEVhyU45q6QMkeeGERIhTOZmLdXsVUyZpkMyipVHXgnjX95VXnLh6DL+F68sBg
	 0BF996/7Ua9cUauQXCL7iclArckvOfkY257+Lenbcvr66Baw4/eqo0YwSDUK821ghJ7dr
	 6yHUdXLfnl5pJH5HEbpuLnU5kcrTi/tdIBl3Gc0CCgpEz0k7NEl7d9oFx39rVsJI/xWK5
	 WCjXQVBoDL9LfE1liUJY0W0i18C1q5VfR2m9P96a5HFd+E5ToRSKVCUp7lHzfqd07nT/E
	 g4Qoo0nbjHHcvpKkCCabXMjKncDyPKMPQO2L+gsOGL3NJtmvDt21he90R1MWD5bg2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864826;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=iBsKd8Z9zq+PgjBQKt48ZCuq7w7liJCly0jQtCdOwN8=;
	b=dV/X/VsDkftvBeNoUJizmmXZOcOdyPKOH3FdXZq+g+RopCYKWt/lAzGagPlA4q665mTQ
	 BmWS3h/WlyHA3f8SZDf7uRMK1ocbNLiIETbIwfZiST3fgvHjoNgK7rx1fmdNysHKA3By7
	 nvmdyKTjkggFrzjpIoH3gzmRksgxJ194XmHPXKDFQvU9wLFmgRCHlkujZaM+Cy7/5wHWb
	 MivcDDx7QA5WjFgcnxEaLFogCSGca+OWJ/WDze81deVaxlR4csSP2YzGhXQIyQLI1qtpp
	 PAJmAoOAb2z5z9EIKk2hqUhR4kwF2FkTXTDhbbPj7+M312oA4gja54zxHiIpPZ4AyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=TlMQp4Pk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yl5HVCWy;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA198606A31A
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA198606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=TlMQp4Pk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yl5HVCWy
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 517151400216
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 09:53:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864825; x=
	1797951225; bh=iBsKd8Z9zq+PgjBQKt48ZCuq7w7liJCly0jQtCdOwN8=; b=T
	lMQp4PkwklFWBr/u0fRV5gmU4RdD5UiasBRa64If//OjxmsknIrPgoWAOpk9+RPj
	/gppItdxYNWrH1clwOV8iWlt5GiUQe5lrq6/ocrQfuKa3o0iLJBOsUoci9tsTHw+
	xmwClOTWXjzweIZoOD3ilijBhx0mExMXXuXn1cTKvjWpZotORIeAewIvoo4cxvit
	Gb2g/NEICugbY5OfBOG9/tMAShB7vmOQx/bNcl9fBjSkVPpVtJWqpb4EGB/roxyP
	Zg9VzXiVMFA3M6keTu0TT//prkmWeWmcUscm411q3lWo6HMcN91kYi7BNJVeIHoy
	j95Jkp6dwiPmulC2mvFgw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864825; x=1797951225; bh=i
	BsKd8Z9zq+PgjBQKt48ZCuq7w7liJCly0jQtCdOwN8=; b=yl5HVCWyIOHEVr5BW
	0oyJybh9APiAvGj6zgBYOgNi+tTHNHvVq2x0m1ZmZk1wH8wyqb6JZAjLA0IJZN7Y
	+yiwlZ8wd3nKuEve5ypi2AlLFomKXgpBY9O01ln3taTMWFtKyD6gXj1T9lvSiyFa
	xsOgTSZsemw2+lU6LRwXzCQfaPVKTSRMu3yhnIOufyz7XTz3tlFaVjrFdE0RAA/6
	zeQOfGQ1uz0rW4gNVSFPgvUFnEJoHburAf8NuqjXFi4fZStG25ORl0so7pzM36t3
	qG+eAR6VpJO4lZC3WVaC8BuN4EZbm+x8MEGp4JKkm42gwZ3x3ZZtd5sTCQUnkmCs
	ca1QA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864825; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:H7P8KXPVR6DJCeTnYX6E5pGT8zj47rqfkEJ4XqW5e7FU2mX
	fmipbmyAPPI6V5ThT0r98WzHM+8AWJrlShHZ1TTZJc8+eF3bPgsM709SmqJxWSee
	GtI/ua74BsLtKdAq0e2/vjN+v2C0dWT7t1DpawTy0KGWG6ebdO3Pc1huslX4D8a7
	Vkjx35qsbp0f2e6KkyvmGBKN6Tl4/HOUnrr4mqvgI7a/0ZlsGxaRhrb9RofWTMW+
	w5WHYLBsxcmPdXoEsHkavXnevCosZZ8kN1vWmbUgw/ffn9cxHKGRezXAWMfm7zU/
	iTgeU5sD5y8U11dp+rf2XglT0o4kz/Ems9TSRTQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7vcfFHJcY+XrzOiSwC8669A0ZiGWnUzz9U+voTQcp6A=:wsR9G388qMIoBiXjPqK7EC+PjARqj22zR+lUxjttA1s=;
X-ME-Sender: <xms:eT0paxo2oi54gupCO6kdVfdhY_tuvxLJEHGd29shL74nZxEpyZ769w>
    <xme:eT0pa9CwCtVKbDX4WZuqc7zrh1KKgVzc7fJPsBNu4K-j7jWaBw0SmVJhEF1UHmw2m
    xeEwwrL_aRLj1-F1dcegLe2Lrlug2hEw7YxEBBMM-4dDPmpRn-bHw>
X-ME-Received: <xmr:eT0pa2tmJ4CzdDAQKE2WvvuadIXp3cx-IQkh0Me0FCK8Nl5WehzeOnv717hD0Wx7GqoBPGwHEVmeW-ip_HQ9A55g>
X-ME-Proxy-Cause: dmFkZTFjMfgxwSj0GUpPfwHSdsoNK/h5dP2qFtsx4JjvHT1PMMQwYZgvDUaz2N5T0EMVQ9
    F3UI37jkaZG/+yBxDoHKF5wnLkX8kFGLPmyQs8255X5BNGbTQQm3afvSXYRloP76gA3Rfw
    jc0F1N+Qn+MbCRY+F80HWLMHCkPfiUSrSdyNZJbGn8Gv+heVB/fY66GaL+y2oTgmW9321I
    8kKfJDqFXeYE3Sa9sJmWew8XAEENYLy/m3SAoqDudwZFMPhPOs78IlTJ6DJMeYwvv3a5rz
    /ZAAud1MsShHFIe60EaF6k0I+/eWdn2LH2i8X992frl0cRozCMM0n18ryhgpvszrpX3mUp
    RkFjQFgQ60NVrP0byAK799NSPmRy2HRpRhL+jROuDL32GrS94apT8oAO+XIv7ddgzb7mOs
    V71M+vFZSTcRbY0TBub+89k7QBcRj4nmlrpw2XC+veKlahDD5dIvIthRx2zfcZDTO0lUdb
    1wGxPT0UX+QTERavVVGwxai63xzuHXS68VsHsDUSVCLL1SdPxlMwOBDmElPFP7dp06r+iN
    ZCuUJQq3VKAD0myMBfwsRNZ4ICsIWq5vU7VXzXUFcWqjhNyLZaGyEduf9W23KS4I82nCCJ
    WljddsDdlUZYjQJS92iq09XtXdsMu9ZMVWjSUB4bMo5runoztFQIFb892+Sg
X-ME-Proxy: <xmx:eT0pa8Y7p2e4sJ6Pnd2sI6zFG7XcvG4xBFu794ACmA090mBrMp18Fw>
    <xmx:eT0payFdHQ95-3pPBwbB3G8uL5sbeaNH3R8zhmsxsp_ipG0zPNdxAQ>
    <xmx:eT0pa_oWGvc_3TJ9hDF7x-55teJsa-ArZFuDcukaNf4oQhRWP2uK7Q>
    <xmx:eT0pa9wGLlsYApBbLEYGMGD6zFVzlxI7F9GbC45Kgad7oHWotB3SHw>
    <xmx:eT0pa69FvOwEBqJmZ32K4di_uCTLO3Qki5s0xHr9UKWFUep90hsw0JmU>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:43 -0500 (EST)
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
Subject: [RFC PATCH v1 19/19] selftests/landlock: Add tests for LANDLOCK_ADD_RULE_INTERSECT on non-supervised rulesets
Date: Mon, 21 Dec 2026 14:51:53 +0000
Message-ID: <20261221145202.843816-20-m@maowtm.org>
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

Even though this feature is designed for use by supervisors, for
completeness it should work on "ordinary" rulesets too.

Assisted-by: LLM
Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 tools/testing/selftests/landlock/cap_test.c | 57 ++++++++++++++++++
 tools/testing/selftests/landlock/fs_test.c  | 64 +++++++++++++++++++++
 tools/testing/selftests/landlock/net_test.c | 61 ++++++++++++++++++++
 tools/testing/selftests/landlock/ns_test.c  | 38 ++++++++++++
 4 files changed, 220 insertions(+)

diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/selftests/landlock/cap_test.c
index 0c13ebc26233..7bd6d79d84cb 100644
--- a/tools/testing/selftests/landlock/cap_test.c
+++ b/tools/testing/selftests/landlock/cap_test.c
@@ -1482,6 +1482,63 @@ static int add_cap_rule_flags(int ruleset_fd, __u64 allowed, __u64 quiet,
 				 flags);
 }
 
+TEST(cap_intersect_rules)
+{
+	int ruleset_fd;
+
+	disable_caps(_metadata);
+
+	/* Isolate successful sethostname() calls. */
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	ASSERT_EQ(0, unshare(CLONE_NEWUTS));
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+
+	/*
+	 * Layer 1: grant SYS_CHROOT | SYS_ADMIN, then partially intersect with
+	 * SYS_CHROOT | SETPCAP.
+	 */
+	ruleset_fd = create_cap_ruleset();
+	ASSERT_LE(0, ruleset_fd);
+	ASSERT_EQ(0, add_cap_rule_full(ruleset_fd,
+				       (1ULL << CAP_SYS_CHROOT) |
+					       (1ULL << CAP_SYS_ADMIN),
+				       0));
+	ASSERT_EQ(0, add_cap_rule_flags(ruleset_fd,
+					(1ULL << CAP_SYS_CHROOT) |
+						(1ULL << CAP_SETPCAP),
+					0, LANDLOCK_ADD_RULE_INTERSECT));
+	enforce_ruleset(_metadata, ruleset_fd);
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(0, chroot("/"));
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(-1, sethostname("test", 4));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+
+	set_cap(_metadata, CAP_SETPCAP);
+	EXPECT_EQ(-1, add_inheritable_cap(CAP_NET_RAW));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SETPCAP);
+
+	/* Layer 2: grant SYS_CHROOT, then intersect with 0 to clear it. */
+	ruleset_fd = create_cap_ruleset();
+	ASSERT_LE(0, ruleset_fd);
+	ASSERT_EQ(0, add_cap_rule(ruleset_fd, CAP_SYS_CHROOT));
+	ASSERT_EQ(0, add_cap_rule_flags(ruleset_fd, 0, 0,
+					LANDLOCK_ADD_RULE_INTERSECT));
+	enforce_ruleset(_metadata, ruleset_fd);
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(-1, chroot("/"));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+}
+
 FIXTURE(supervisor_cap)
 {
 	int sup1_fd;
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 807c31f0f25c..d272a1b80991 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -2473,6 +2473,70 @@ TEST_F_FORK(layout1, rename_dir)
 	ASSERT_EQ(0, rmdir(dir_s1d3));
 }
 
+TEST_F(layout1, intersect_rules)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE |
+				     LANDLOCK_ACCESS_FS_WRITE_FILE |
+				     LANDLOCK_ACCESS_FS_READ_DIR,
+	};
+	struct landlock_path_beneath_attr unhandled = {
+		.allowed_access = LANDLOCK_ACCESS_FS_EXECUTE,
+	};
+	int ruleset_fd;
+
+	ruleset_fd = landlock_create_ruleset(&attr, sizeof(attr), 0);
+	ASSERT_LE(0, ruleset_fd);
+
+	/* Grant READ_FILE | WRITE_FILE on both dir_s1d1 and dir_s2d1. */
+	add_path_beneath(_metadata, ruleset_fd,
+			 LANDLOCK_ACCESS_FS_READ_FILE |
+				 LANDLOCK_ACCESS_FS_WRITE_FILE,
+			 dir_s1d1, 0);
+	add_path_beneath(_metadata, ruleset_fd,
+			 LANDLOCK_ACCESS_FS_READ_FILE |
+				 LANDLOCK_ACCESS_FS_WRITE_FILE,
+			 dir_s2d1, 0);
+
+	/* Intersecting with an unhandled access right must fail with EINVAL. */
+	unhandled.parent_fd = open(dir_s1d1, O_PATH | O_CLOEXEC);
+	ASSERT_LE(0, unhandled.parent_fd);
+	EXPECT_EQ(-1,
+		  landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH,
+				    &unhandled, LANDLOCK_ADD_RULE_INTERSECT));
+	EXPECT_EQ(EINVAL, errno);
+	ASSERT_EQ(0, close(unhandled.parent_fd));
+
+	/* Intersecting an absent path must succeed without granting access. */
+	add_path_beneath(_metadata, ruleset_fd, LANDLOCK_ACCESS_FS_READ_FILE,
+			 dir_s3d1, LANDLOCK_ADD_RULE_INTERSECT);
+
+	/*
+	 * Partial intersect on dir_s1d1: keeps READ_FILE, drops WRITE_FILE,
+	 * and must not add previously ungranted READ_DIR.
+	 */
+	add_path_beneath(_metadata, ruleset_fd,
+			 LANDLOCK_ACCESS_FS_READ_FILE |
+				 LANDLOCK_ACCESS_FS_READ_DIR,
+			 dir_s1d1, LANDLOCK_ADD_RULE_INTERSECT);
+
+	/* Full intersect on dir_s2d1: clears the entire rule. */
+	add_path_beneath(_metadata, ruleset_fd, 0, dir_s2d1,
+			 LANDLOCK_ADD_RULE_INTERSECT);
+
+	enforce_ruleset(_metadata, ruleset_fd);
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	EXPECT_EQ(0, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(EACCES, test_open(dir_s1d1, O_RDONLY | O_DIRECTORY));
+
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_WRONLY));
+
+	EXPECT_EQ(EACCES, test_open(file1_s3d1, O_RDONLY));
+}
+
 static void run_dynamic_update_child(struct __test_metadata *const _metadata,
 				     const int supervisee_fd,
 				     const int ready_fd, const int go_fd)
diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 523fa378023f..6816d252002e 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -2509,6 +2509,67 @@ TEST_F(ipv4_tcp, port_endianness)
 	test_bind_and_connect(_metadata, &self->srv1, false, false);
 }
 
+TEST_F(ipv4_tcp, intersect_rules)
+{
+	const struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_net = LANDLOCK_ACCESS_NET_BIND_TCP |
+				      LANDLOCK_ACCESS_NET_CONNECT_TCP,
+	};
+	const struct landlock_net_port_attr both_p0 = {
+		.allowed_access = LANDLOCK_ACCESS_NET_BIND_TCP |
+				  LANDLOCK_ACCESS_NET_CONNECT_TCP,
+		.port = self->srv0.port,
+	};
+	const struct landlock_net_port_attr both_p1 = {
+		.allowed_access = LANDLOCK_ACCESS_NET_BIND_TCP |
+				  LANDLOCK_ACCESS_NET_CONNECT_TCP,
+		.port = self->srv1.port,
+	};
+	const struct landlock_net_port_attr unhandled = {
+		.allowed_access = LANDLOCK_ACCESS_NET_BIND_UDP,
+		.port = self->srv0.port,
+	};
+	const struct landlock_net_port_attr keep_bind_p0 = {
+		.allowed_access = LANDLOCK_ACCESS_NET_BIND_TCP,
+		.port = self->srv0.port,
+	};
+	const struct landlock_net_port_attr clear_p1 = {
+		.allowed_access = 0,
+		.port = self->srv1.port,
+	};
+	int ruleset_fd;
+
+	ruleset_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
+	ASSERT_LE(0, ruleset_fd);
+
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NET_PORT,
+				       &both_p0, 0));
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NET_PORT,
+				       &both_p1, 0));
+
+	/* Intersecting with an unhandled access right must fail with EINVAL. */
+	EXPECT_EQ(-1,
+		  landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NET_PORT,
+				    &unhandled, LANDLOCK_ADD_RULE_INTERSECT));
+	EXPECT_EQ(EINVAL, errno);
+
+	/* Partial intersect on srv0: keep BIND_TCP, drop CONNECT_TCP. */
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NET_PORT,
+				       &keep_bind_p0,
+				       LANDLOCK_ADD_RULE_INTERSECT));
+
+	/* Full intersect on srv1: drop both BIND_TCP and CONNECT_TCP. */
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NET_PORT,
+				       &clear_p1, LANDLOCK_ADD_RULE_INTERSECT));
+
+	enforce_ruleset(_metadata, ruleset_fd);
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	test_bind_and_connect(_metadata, &self->srv0, false, true);
+	test_bind_and_connect(_metadata, &self->srv1, true, true);
+}
+
 TEST_F(ipv4_tcp, with_fs)
 {
 	const struct landlock_ruleset_attr ruleset_attr_fs_net = {
diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
index 1a2e3e1458b7..b3090ae24978 100644
--- a/tools/testing/selftests/landlock/ns_test.c
+++ b/tools/testing/selftests/landlock/ns_test.c
@@ -2328,6 +2328,44 @@ static int add_ns_rule_flags(int ruleset_fd, __u64 allowed, __u64 quiet,
 				 flags);
 }
 
+TEST(ns_intersect_rules)
+{
+	int ruleset_fd;
+
+	disable_caps(_metadata);
+
+	/* Layer 1: grant UTS | NET, then partially intersect with UTS | IPC. */
+	ruleset_fd = create_ns_ruleset();
+	ASSERT_LE(0, ruleset_fd);
+	ASSERT_EQ(0, add_ns_rule(ruleset_fd, CLONE_NEWUTS | CLONE_NEWNET));
+	ASSERT_EQ(0, add_ns_rule_flags(ruleset_fd, CLONE_NEWUTS | CLONE_NEWIPC,
+				       0, LANDLOCK_ADD_RULE_INTERSECT));
+	enforce_ruleset(_metadata, ruleset_fd);
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(0, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(-1, unshare(CLONE_NEWNET));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, unshare(CLONE_NEWIPC));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+
+	/* Layer 2: grant UTS, then intersect with 0 to clear it completely. */
+	ruleset_fd = create_ns_ruleset();
+	ASSERT_LE(0, ruleset_fd);
+	ASSERT_EQ(0, add_ns_rule(ruleset_fd, CLONE_NEWUTS));
+	ASSERT_EQ(0, add_ns_rule_flags(ruleset_fd, 0, 0,
+				       LANDLOCK_ADD_RULE_INTERSECT));
+	enforce_ruleset(_metadata, ruleset_fd);
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+}
+
 FIXTURE(supervisor_ns)
 {
 	int sup1_fd;
-- 
2.56.1

