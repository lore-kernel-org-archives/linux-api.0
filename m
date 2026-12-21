Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864811;
	b=f6TFIYonrzZ9IwYAADOclRVRBDo0A2nyU/Hq9sXnbgj3mQ4eyielvwJXM2YJ3d5CqM1p
	 J1ZMib8oZfOabp58x6Ju2TOHRy6AbgOqLnlVxYfDLcAlYaWMPIDb9n6MYt4QX2TG6eOwR
	 ljFPy93feoBkRvYQ9PS9UCtKRMhGa27VDQmZbu9BUdb9vV3Xa43blNSgco46YoSNVGM8l
	 zWOK7F2aEH/IB/qzGPTSpc/lRIDsKo67HXXRAiH1EbjQvaFUgjqQ7JvB2MdcP++FQfplV
	 ShhJmMZynJStntQGxxE2kbjcXjKN+XADT5vB/INlmI7YdJZPNAET0W8mNkmBfZrkQuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864811;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=nL0BmpgBotVgGLGC4QjU1jY2Xm4MDmEgrEpsAk0CJ5k=;
	b=knrRfxBN0a9cWol0OU/pBZGmny97p4HO6rViOlWigsFQlTR6V2w4ojeHHG8zwnO7V32M
	 5T/0zl1t3Xm1akTPcCrAF6P+DX4pG+Ewo/6ixghIlvTowD6cgTsu3uNwRwsGpu6SJFY+n
	 fKv1C6qEFUb7A4lA9qgm1QFX5f7+wcvAvCsJPvWMNnEEA+ZZaIfeSRuQZiRhDD8b4TNg2
	 9R3HI1shL98XcOlxaTMOARUP5iUTHwsQAhRkeqKnsk7iq7xcaf6e1sczB+6nP7wJNXgMk
	 qNfDJsJxTDTbae5JRM++68jY6PGgx/rGC+bod8B18l3YVHj7WUXUByDfc/oIJ+nh7NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=hGCI0uJa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O9hiCQ16;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A168A606A33F
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A168A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=hGCI0uJa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O9hiCQ16
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.phl.internal (Postfix) with ESMTP id 18359EC01DE
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:30 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 21 Dec 2026 09:53:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864809; x=
	1797951209; bh=nL0BmpgBotVgGLGC4QjU1jY2Xm4MDmEgrEpsAk0CJ5k=; b=h
	GCI0uJaX5+x+BtJ999fNPB0qRF4uQiTKOUwYychGvu3FQ9mG/3COO5jdzYGDOt5B
	P/klSx6IXmN7SmvdXiaVtS6hS0QMZDis3Ek0filE6KjSwLAyDvOzajWwbx2yivkj
	a406z2IXhajmUiDSp6whzDawFwi73epESi5nU8YSQW5ezrpXLeOQYf5NutlybCD4
	vASSyphfMBFyK9GfkAk1yY/arw90A95ajgZlTSloV7YkTgLntzad+WlDsIanXrrZ
	2SlCN/XdrGZx7wyyNB2RHRdUpWcNSDvGHEXyBIqc2S4VBfCTym8cuiqKZ7WkjtEk
	5vczCTQTKmykvLsSi1G5Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864809; x=1797951209; bh=n
	L0BmpgBotVgGLGC4QjU1jY2Xm4MDmEgrEpsAk0CJ5k=; b=O9hiCQ16q4M1k0dIC
	1ckXHLTRb1AHYuspDvaKNPqSepKvdatmXEsELy68oGzwedDTCx68OGeqI45E9EPl
	5aVilBsyXBIDFMvQQgoSFfHSMcpRPrB0Q3ANdUlRcdSpDcZFGCS8woHPGQ8tRcgy
	jKVBIQ9+3aSHt/bYFeS/ilxc2XqT7duyT6+5/w1ac9oFMgQN4ActL5liMMxJYXTw
	qCKfaha4I2SlPakA2ESMB8tv5I6n2nuyQETXHbFQc6Cmkg6KJH1BhQi2nS3UohWT
	OR8Y6+R3OwMAgJkN4o+uI8SJ16ddBEhccSiQY9LYO41sUJ9r9IngcydWGVMUopZs
	RBTcQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864809; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NFOpt4N32Ob03whxDt2H3OBRwY9wJsOV0tZwq5I+UJVGa88
	r7VIRkS6z2t/FO97rORUiR7yN7c7YuGrkGF8CxlRz3NwvEnTDJU5q5bPrbE3cQBg
	IVv85VUWZCVhLLXe0jmxhVGAD7qtFIzPmVj0k0LBeSKp8ExA0XpFuXh3MCdPT6K4
	J3KKwzesGcwkMxjkoQRosFe2ryIIbanqXw+o477V24DkFVqsbDm45+7DPgR09VM2
	fjNed0JdaDVeAquJ1pXQUXYyFLae5ciFFHdQwbbANmsH+JCm5PqfgOMuhuUv+sqD
	e99+zb4U3JFUIlxuuFGc2OFzeV1NTxL/M56+ZKg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:if3/9jn6vFjioKOGv1kB/fgxZ3x2lYRbusd1ryIClBs=:R6o4/lWiISjlI9rBG+BwVTFBp7EumjgYLpOWZWCF1Cg=;
X-ME-Sender: <xms:aT0pa9PE82em8dy-FUiaXmE-j07RZaKX5R32UH_xOaOaJDCoGzPh2g>
    <xme:aT0pa5WrioMHqCYULd_50FrZTCtGDvB8RxygdpuBLsYeXpvSAWhi6xqMQz4uKos_a
    zwmLisb1N7fJUs3DxQFsWVoybRdJzemV8mpagWTUba0QlJFR6slJj-_>
X-ME-Received: <xmr:aT0pa0wqjstapmI_vuS9vEK3i8cE37K8RfcHBr-U8ntaf_wkXfEwuEHSDd7Mgiyy42tboNefnhWEPcIleWCYmqT9>
X-ME-Proxy-Cause: dmFkZTFjMfgxwSj0GUpPfwHSdsoNK/h5dP2qFtsx4JjvHT1PMMQwYZgvDUaz2N5T0EMVQ9
    F3UI37jkaZG/+yBxDoHKF5wnLkX8kFGLPmyQs8255X5BNGbTQQm3afvSXYRloP76gA3Rfw
    jc0F1N+Qn+MbCRY+F80HWLMHCkPfiUSrSdyNZJbGn8Gv+heVB/fY66GaL+y2oTgmW9321I
    8kKfJDqFXeYE3Sa9sJmWew8XAEENYLy/m3SAoqDudwZFMPhPOs78IlTJ6DJMeYwvv3a5rz
    /ZAAud1MsShHFIe60EaF6k0I+/eWdn2LH2i8X992frl0cRozCMM0n18ryhgpvszrpX3mhG
    IBcGP6tNrDXRdlDv4yW4Y/Z4z+7KIpru42GABc6rhEVTIKYal5IAgMmUSR1Xf9XjmbBihZ
    AwTLMNlgFomiO+uNkgxY65oSIyFc4vc8IV4igxU3tSErJW+C7jSon0+U+55y1hOoJL5jo4
    kqSaNXcNCVr+npuiTXvPYJ/EFIvTRuf57lC3Z1I0pKp8XuVOCqqeFyhAGQwNBOe9QOf3xx
    E488+SDgxO4m6UDxqlioM4ytFV7zcX891Ic10kULc2SW+wu7Y00TYgK9k3ObHKgsI1zrTW
    FRTkWxvHP/5F/YZIu95dUV1jDHrn//lZBPeXIKMEGHDCv/7XOBN2axY6LL6A
X-ME-Proxy: <xmx:aT0pa5PI0Ic3Up23c6nJpUQUfXpRolEeDQfC1c7MxK_UIzJG3eOZeg>
    <xmx:aT0pa2p-Sqgr6C8E__mZneurRiMcEfUgAdWsfJVK_WMVu3KkfGjkBQ>
    <xmx:aT0paw_ZhLhBxK5OEtsbW2L3tLIr_jXrCKpqaeJVz3NaGrU6-ccvxw>
    <xmx:aT0pa82HXcHZu5qWjfOvQRu0kTh9iz0bCH89vF620dLQRZtxJe-QBg>
    <xmx:aT0pa-AWFd0OuPwj8Opl7BfQAlpxVw7a32GoEUtnEsYANMwpswRAvFNQ>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:27 -0500 (EST)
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
Subject: [RFC PATCH v1 13/19] landlock: Add tracing for the intersect flag
Date: Mon, 21 Dec 2026 14:51:47 +0000
Message-ID: <20261221145202.843816-14-m@maowtm.org>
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

Also, add flags to the trace entry for landlock_add_rule_namespace and
landlock_add_rule_capability now that these calls actually take at least
one flag.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 include/trace/events/landlock.h               | 19 +++++++++-----
 tools/testing/selftests/landlock/cap_test.c   | 17 ++++++++++--
 tools/testing/selftests/landlock/ns_test.c    | 17 ++++++++++--
 tools/testing/selftests/landlock/trace.h      |  6 +++--
 .../selftests/landlock/trace_fs_test.c        | 26 ++++++++++++++++---
 tools/testing/selftests/landlock/trace_test.c | 23 +++++++++++++---
 6 files changed, 88 insertions(+), 20 deletions(-)

diff --git a/include/trace/events/landlock.h b/include/trace/events/landlock.h
index 5892fa384264..b5a391e7de18 100644
--- a/include/trace/events/landlock.h
+++ b/include/trace/events/landlock.h
@@ -201,8 +201,9 @@ static inline const char *__trace_landlock_print_layers(
 #define _LANDLOCK_FS_BLOCKER_TYPE_NAMES \
 	{ LANDLOCK_REQUEST_FS_CHANGE_TOPOLOGY, "change_topology" }
 
-#define _LANDLOCK_ADD_RULE_FLAG_NAMES \
-	{ LANDLOCK_ADD_RULE_QUIET, "quiet" }
+#define _LANDLOCK_ADD_RULE_FLAG_NAMES			\
+	{ LANDLOCK_ADD_RULE_QUIET,	"quiet" },	\
+	{ LANDLOCK_ADD_RULE_INTERSECT,	"intersect" }
 
 /**
  * DOC: Landlock trace events
@@ -547,6 +548,7 @@ TRACE_EVENT(landlock_add_rule_namespace,
 		__field(	access_mask_t,	permissions		)
 		__field(	u64,		allowed_namespace_types	)
 		__field(	u64,		quiet_namespace_types	)
+		__field(	u32,		flags			)
 	),
 
 	TP_fast_assign(
@@ -556,14 +558,16 @@ TRACE_EVENT(landlock_add_rule_namespace,
 		__entry->permissions		= permissions;
 		__entry->allowed_namespace_types = allowed_namespace_types;
 		__entry->quiet_namespace_types	= quiet_namespace_types;
+		__entry->flags			= flags;
 	),
 
-	TP_printk("ruleset=%llx.%llu permissions=%s allowed_namespace_types=0x%llx quiet_namespace_types=0x%llx",
+	TP_printk("ruleset=%llx.%llu permissions=%s allowed_namespace_types=0x%llx quiet_namespace_types=0x%llx flags=%s",
 		__entry->ruleset_id, __entry->ruleset_version,
 		__print_flags(__entry->permissions, "|",
 			      _LANDLOCK_PERMISSION_NAMES),
 		__entry->allowed_namespace_types,
-		__entry->quiet_namespace_types)
+		__entry->quiet_namespace_types,
+		__print_flags(__entry->flags, "|", _LANDLOCK_ADD_RULE_FLAG_NAMES))
 );
 
 /**
@@ -595,6 +599,7 @@ TRACE_EVENT(landlock_add_rule_capability,
 		__field(	access_mask_t,	permissions		)
 		__field(	u64,		allowed_capabilities	)
 		__field(	u64,		quiet_capabilities	)
+		__field(	u32,		flags			)
 	),
 
 	TP_fast_assign(
@@ -604,13 +609,15 @@ TRACE_EVENT(landlock_add_rule_capability,
 		__entry->permissions		= permissions;
 		__entry->allowed_capabilities	= allowed_capabilities;
 		__entry->quiet_capabilities	= quiet_capabilities;
+		__entry->flags			= flags;
 	),
 
-	TP_printk("ruleset=%llx.%llu permissions=%s allowed_capabilities=0x%llx quiet_capabilities=0x%llx",
+	TP_printk("ruleset=%llx.%llu permissions=%s allowed_capabilities=0x%llx quiet_capabilities=0x%llx flags=%s",
 		__entry->ruleset_id, __entry->ruleset_version,
 		__print_flags(__entry->permissions, "|",
 			      _LANDLOCK_PERMISSION_NAMES),
-		__entry->allowed_capabilities, __entry->quiet_capabilities)
+		__entry->allowed_capabilities, __entry->quiet_capabilities,
+		__print_flags(__entry->flags, "|", _LANDLOCK_ADD_RULE_FLAG_NAMES))
 );
 
 /**
diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/selftests/landlock/cap_test.c
index 0bc248cab5f6..2f90bc436011 100644
--- a/tools/testing/selftests/landlock/cap_test.c
+++ b/tools/testing/selftests/landlock/cap_test.c
@@ -1527,6 +1527,8 @@ TEST_F(cap_trace, rule_events)
 		REGEX_ADD_RULE_CAPABILITY_VERSION(TRACE_TASK, "2");
 	const char *const version_3 =
 		REGEX_ADD_RULE_CAPABILITY_VERSION(TRACE_TASK, "3");
+	const char *const version_4 =
+		REGEX_ADD_RULE_CAPABILITY_VERSION(TRACE_TASK, "4");
 	const struct landlock_capability_attr valid_attr = {
 		.permissions = LANDLOCK_PERMISSION_CAPABILITY_USE,
 		.allowed_capabilities = 1ULL << CAP_SYS_ADMIN,
@@ -1558,6 +1560,9 @@ TEST_F(cap_trace, rule_events)
 	ASSERT_EQ(0, add_cap_rule_full(ruleset_fd, 1ULL << CAP_SYS_ADMIN,
 				       1ULL << CAP_SYS_CHROOT));
 	ASSERT_EQ(0, add_cap_rule(ruleset_fd, 63));
+	ASSERT_EQ(0,
+		  landlock_add_rule(ruleset_fd, LANDLOCK_RULE_CAPABILITY,
+				    &valid_attr, LANDLOCK_ADD_RULE_INTERSECT));
 	EXPECT_EQ(0, close(ruleset_fd));
 
 	buf = tracefs_read_buf();
@@ -1570,14 +1575,18 @@ TEST_F(cap_trace, rule_events)
 			     "handled_permissions", field, sizeof(field)));
 	EXPECT_STREQ("capability.use", field);
 
-	ASSERT_EQ(3,
+	ASSERT_EQ(4,
 		  tracefs_count_matches(buf, "landlock_add_rule_capability: "));
-	ASSERT_EQ(3, tracefs_count_matches(
+	ASSERT_EQ(4, tracefs_count_matches(
 			     buf, REGEX_ADD_RULE_CAPABILITY(TRACE_TASK)));
 	EXPECT_EQ(1, tracefs_count_matches(buf, version_1));
 	EXPECT_EQ(1, tracefs_count_matches(buf, version_2));
 	EXPECT_EQ(1, tracefs_count_matches(buf, version_3));
+	EXPECT_EQ(1, tracefs_count_matches(buf, version_4));
 
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "flags", field,
+					   sizeof(field)));
+	EXPECT_STREQ("", field);
 	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "permissions", field,
 					   sizeof(field)));
 	EXPECT_STREQ("capability.use", field);
@@ -1617,6 +1626,10 @@ TEST_F(cap_trace, rule_events)
 					   field, sizeof(field)));
 	EXPECT_STREQ("0x0", field);
 
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_4, "flags", field,
+					   sizeof(field)));
+	EXPECT_STREQ("intersect", field);
+
 	free(buf);
 }
 
diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
index e9963a464fce..973e3ad263d0 100644
--- a/tools/testing/selftests/landlock/ns_test.c
+++ b/tools/testing/selftests/landlock/ns_test.c
@@ -2374,6 +2374,8 @@ TEST_F(ns_trace, rule_events)
 		REGEX_ADD_RULE_NAMESPACE_VERSION(TRACE_TASK, "2");
 	const char *const version_3 =
 		REGEX_ADD_RULE_NAMESPACE_VERSION(TRACE_TASK, "3");
+	const char *const version_4 =
+		REGEX_ADD_RULE_NAMESPACE_VERSION(TRACE_TASK, "4");
 	const struct landlock_namespace_attr valid_attr = {
 		.permissions = LANDLOCK_PERMISSION_NAMESPACE_USE,
 		.allowed_namespace_types = CLONE_NEWUTS,
@@ -2403,6 +2405,9 @@ TEST_F(ns_trace, rule_events)
 	ASSERT_EQ(EINVAL, errno);
 	ASSERT_EQ(0, add_ns_rule_full(ruleset_fd, CLONE_NEWUTS, CLONE_NEWNET));
 	ASSERT_EQ(0, add_ns_rule(ruleset_fd, 1ULL << 63));
+	ASSERT_EQ(0,
+		  landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NAMESPACE,
+				    &valid_attr, LANDLOCK_ADD_RULE_INTERSECT));
 	EXPECT_EQ(0, close(ruleset_fd));
 
 	buf = tracefs_read_buf();
@@ -2415,14 +2420,18 @@ TEST_F(ns_trace, rule_events)
 			     "handled_permissions", field, sizeof(field)));
 	EXPECT_STREQ("namespace.use", field);
 
-	ASSERT_EQ(3,
+	ASSERT_EQ(4,
 		  tracefs_count_matches(buf, "landlock_add_rule_namespace: "));
-	ASSERT_EQ(3, tracefs_count_matches(
+	ASSERT_EQ(4, tracefs_count_matches(
 			     buf, REGEX_ADD_RULE_NAMESPACE(TRACE_TASK)));
 	EXPECT_EQ(1, tracefs_count_matches(buf, version_1));
 	EXPECT_EQ(1, tracefs_count_matches(buf, version_2));
 	EXPECT_EQ(1, tracefs_count_matches(buf, version_3));
+	EXPECT_EQ(1, tracefs_count_matches(buf, version_4));
 
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "flags", field,
+					   sizeof(field)));
+	EXPECT_STREQ("", field);
 	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "permissions", field,
 					   sizeof(field)));
 	EXPECT_STREQ("namespace.use", field);
@@ -2470,6 +2479,10 @@ TEST_F(ns_trace, rule_events)
 					field, sizeof(field)));
 	EXPECT_STREQ("0x0", field);
 
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_4, "flags", field,
+					   sizeof(field)));
+	EXPECT_STREQ("intersect", field);
+
 	free(buf);
 }
 
diff --git a/tools/testing/selftests/landlock/trace.h b/tools/testing/selftests/landlock/trace.h
index 0e2ec2eb36d6..bf24fbbf4c9f 100644
--- a/tools/testing/selftests/landlock/trace.h
+++ b/tools/testing/selftests/landlock/trace.h
@@ -117,7 +117,8 @@
 	"ruleset=[0-9a-f]\\+\\." version " "            \
 	"permissions=[a-z._|]* "                        \
 	"allowed_namespace_types=0x[0-9a-f]\\+ "        \
-	"quiet_namespace_types=0x[0-9a-f]\\+$"
+	"quiet_namespace_types=0x[0-9a-f]\\+ "          \
+	"flags=[a-z_|]*$"
 
 #define REGEX_ADD_RULE_NAMESPACE(task) \
 	REGEX_ADD_RULE_NAMESPACE_VERSION(task, "[0-9]\\+")
@@ -128,7 +129,8 @@
 	"ruleset=[0-9a-f]\\+\\." version " "             \
 	"permissions=[a-z._|]* "                         \
 	"allowed_capabilities=0x[0-9a-f]\\+ "            \
-	"quiet_capabilities=0x[0-9a-f]\\+$"
+	"quiet_capabilities=0x[0-9a-f]\\+ "              \
+	"flags=[a-z_|]*$"
 
 #define REGEX_ADD_RULE_CAPABILITY(task) \
 	REGEX_ADD_RULE_CAPABILITY_VERSION(task, "[0-9]\\+")
diff --git a/tools/testing/selftests/landlock/trace_fs_test.c b/tools/testing/selftests/landlock/trace_fs_test.c
index e4e9f76ef47b..f2dcd4996368 100644
--- a/tools/testing/selftests/landlock/trace_fs_test.c
+++ b/tools/testing/selftests/landlock/trace_fs_test.c
@@ -260,8 +260,12 @@ TEST_F(trace_fs, add_rule_path_beneath_flags)
 	};
 	char *buf, field_buf[256];
 	int ruleset_fd, count;
-	const char *version_1 =
+	const char *const version_1 =
 		REGEX_ADD_RULE_PATH_BENEATH_VERSION(TRACE_TASK, "1");
+	const char *const version_2 =
+		REGEX_ADD_RULE_PATH_BENEATH_VERSION(TRACE_TASK, "2");
+	const char *const version_3 =
+		REGEX_ADD_RULE_PATH_BENEATH_VERSION(TRACE_TASK, "3");
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
@@ -272,16 +276,24 @@ TEST_F(trace_fs, add_rule_path_beneath_flags)
 
 	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH,
 				       &path_beneath, LANDLOCK_ADD_RULE_QUIET));
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH,
+				       &path_beneath,
+				       LANDLOCK_ADD_RULE_QUIET |
+					       LANDLOCK_ADD_RULE_INTERSECT));
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH,
+				       &path_beneath,
+				       LANDLOCK_ADD_RULE_INTERSECT));
 	ASSERT_EQ(0, close(path_beneath.parent_fd));
 	ASSERT_EQ(0, close(ruleset_fd));
 
 	buf = tracefs_read_buf();
 	ASSERT_NE(NULL, buf);
 
-	count = tracefs_count_matches(buf, version_1);
-	ASSERT_EQ(1, count)
+	count = tracefs_count_matches(buf,
+				      REGEX_ADD_RULE_PATH_BENEATH(TRACE_TASK));
+	ASSERT_EQ(3, count)
 	{
-		TH_LOG("Expected 1 add_rule_path_beneath event, got %d\n%s",
+		TH_LOG("Expected 3 add_rule_path_beneath events, got %d\n%s",
 		       count, buf);
 	}
 
@@ -301,6 +313,12 @@ TEST_F(trace_fs, add_rule_path_beneath_flags)
 	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "flags", field_buf,
 					   sizeof(field_buf)));
 	EXPECT_STREQ("quiet", field_buf);
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_2, "flags", field_buf,
+					   sizeof(field_buf)));
+	EXPECT_STREQ("quiet|intersect", field_buf);
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_3, "flags", field_buf,
+					   sizeof(field_buf)));
+	EXPECT_STREQ("intersect", field_buf);
 
 	/* Path should be /usr. */
 	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "path", field_buf,
diff --git a/tools/testing/selftests/landlock/trace_test.c b/tools/testing/selftests/landlock/trace_test.c
index 2ad4c457fca4..3cc146acab46 100644
--- a/tools/testing/selftests/landlock/trace_test.c
+++ b/tools/testing/selftests/landlock/trace_test.c
@@ -931,10 +931,12 @@ TEST_F(trace, add_rule_net_port_fields)
 	int ruleset_fd;
 	char *buf;
 	char field[64];
-	const char *version_1 =
+	const char *const version_1 =
 		REGEX_ADD_RULE_NET_PORT_VERSION(TRACE_TASK, "1");
-	const char *version_2 =
+	const char *const version_2 =
 		REGEX_ADD_RULE_NET_PORT_VERSION(TRACE_TASK, "2");
+	const char *const version_3 =
+		REGEX_ADD_RULE_NET_PORT_VERSION(TRACE_TASK, "3");
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
@@ -947,15 +949,19 @@ TEST_F(trace, add_rule_net_port_fields)
 				       &net_port, 0));
 	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NET_PORT,
 				       &net_port, LANDLOCK_ADD_RULE_QUIET));
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NET_PORT,
+				       &net_port,
+				       LANDLOCK_ADD_RULE_QUIET |
+					       LANDLOCK_ADD_RULE_INTERSECT));
 	close(ruleset_fd);
 
 	buf = tracefs_read_buf();
 	ASSERT_NE(NULL, buf);
 
-	EXPECT_EQ(2, tracefs_count_matches(buf,
+	EXPECT_EQ(3, tracefs_count_matches(buf,
 					   REGEX_ADD_RULE_NET_PORT(TRACE_TASK)))
 	{
-		TH_LOG("Expected 2 add_rule_net_port events\n%s", buf);
+		TH_LOG("Expected 3 add_rule_net_port events\n%s", buf);
 	}
 
 	/*
@@ -989,6 +995,15 @@ TEST_F(trace, add_rule_net_port_fields)
 					   sizeof(field)));
 	EXPECT_STREQ("quiet", field);
 
+	/* Third add has correct access rights and flags. */
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_3, "access_rights",
+					   field, sizeof(field)));
+	EXPECT_STREQ("bind_tcp|connect_tcp|bind_udp|connect_send_udp", field);
+
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_3, "flags", field,
+					   sizeof(field)));
+	EXPECT_STREQ("quiet|intersect", field);
+
 	free(buf);
 }
 
-- 
2.56.1

