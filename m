Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864824;
	b=zRYSAx1k9I9Zn7pp1HXxH/sXfuRWQ5hlwwtUYea4kWksTAdg9NLuzJQ2L+NEXrgcYbYk
	 KiqDrNF8gH+14yaCBWwg6xsGScZhy2q/wU9sDgqzRlfsaBkojaWrezdoY2P+kCTzpUvV8
	 RvjvXDnCQfArbJrO7OZExbmoi+KHKo3/UhVLpOc9uJBNGEuhbB/Aog7+hLbk9w+lDni1u
	 0OF2o0xTJn7Mg8i1nf7JNleNarUcOAMdFNVFwxBj9s+lzdEibdDUvNVoI9Jhm/IhrdB73
	 82vqtMgJEkp4h+pykduwVi7synMOr+D/abr/iKzjkULLwkH+FEKnsQP2WWsmpsnYC7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864824;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=6TTmk9aajFiHAwUNnqJGBK9rIoVkJcm8rfA1gm4JtKU=;
	b=1eazajprmUb5bFlQvYweRNpscRp3Ggws4Uw/a8h/+P4KkzimfJ2tOlLyxGUrGv/QxKPT
	 +GkyXXP/HqjYMxDgmNbNneLS4OGtj3+m2skANJq3WX0Qs6I5rfV1MQ0zofhlgXolEEDQ+
	 NXswim609UjN3W3oR5m3pKZIx2cvrtcmZ9diRiz+3S5/HhCsmfrqVlg1zk0pbyIZp53GE
	 qheS7zXAia18hoduYfMwAx9HVVwmooreNgBcjuXGRY4RmSWzXTG5pp7YQhKUkYrCjYruz
	 +pECA3Fv6u9BfrOTJ+lwW4wgQtTJ76zg5Ejtled+rsFnc4+TNDkMDmqRTBAfkzj9b9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=FMoNpiJx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BpV3veJw;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1DF606A681
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1DF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=FMoNpiJx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BpV3veJw
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.phl.internal (Postfix) with ESMTP id CF6ACEC0249
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:42 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Mon, 21 Dec 2026 09:53:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864822; x=
	1797951222; bh=6TTmk9aajFiHAwUNnqJGBK9rIoVkJcm8rfA1gm4JtKU=; b=F
	MoNpiJxib7Ky84yZqocr41U1MlPhBRbjG9QoRp1iteR6fkZKIf+GjzFhrZVl/Kg3
	3ZOak/SpWSasTr8vRzIunYZqXxkm8Pttoj47HhIt8IdeZ9r4nR/uPcOsnSzMVsEG
	89TvbqpeTjAt9E/UhjRzK5VuqG7+LAIUvEiduwNsdW8+m7xiXJVPWA/JRSivaAMP
	3byyzEYzrY/ookhARQG3j3MS99OytsZEW42203jG1chYahTkwu+2iePF5TfRtGAI
	90qiM1gw0UpkpqPNnPz4dPUKrt4Bd/KiXY3QRZfWsPgPqLLc53lpdCKI8+8WRilL
	/nGU0MUgKipq1uR4E09vw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864822; x=1797951222; bh=6
	TTmk9aajFiHAwUNnqJGBK9rIoVkJcm8rfA1gm4JtKU=; b=BpV3veJwZXzhfr1+7
	QQ9g409XsguaZdG4SwCp/vU/QiuiVXoFdQTjxrw2v8bioUT+tGfms15R6C1owpmV
	NDFVRsJdEpff/OTWcynxZEWoBzCWi/jyyaRJ7MwnpfZWsN9kNadgrdhvUb+p6J4s
	m1N4e6Tx3v5bTU+9zJWqoOv8zhaBf5YN5Evm43wHZuTNx2wATZBRsU/UMlxbueAQ
	nFLYllmzQKK+GquYQHMAsoYw6b6zRnj5cOIIyCN1jK0QxtBlyCS7cos7UW0ruKqe
	0EQwYi+wOAViW+Z/P1QMmzl6YFiIrM6fsAY8FEo2OAFz+Mp0nhqgl9dItIAu5qg+
	U6u6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864822; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TMZ+kLdAl0tOF/OF6SAYMQd6HCSTARLxnF4bvYZEXn7o3pD
	pyjC+wRjFgRMgkYN2PAZjvIweeuRYg8CB+7fcYe41DYGLWX3PzpDpjIp0m3uqc87
	Fs6oSL3lIK4Cwnlm1AhUAl9+BClFiWEeKdzrP2+eN/VZNbzh4fpgPapMaJRexvXI
	kODHaBfKHgJ3ye2u+HC1zC5hE+TRGVsP2037U5vOuPF0OGpoaHaVKrQZj/2ExejO
	eVVK0MGwaVkSMINViFz+m0Tu/6drls/iyCVDgWXnW/n1zCBIf9B7RAJhDOUfvgqO
	L+t59WIgw/DerC9GdatYvj82AWEJzlOP+hEPo1Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:j5XUPlu5hUkBwY8H2Vf3A33T/5mESm5O9Rcnjw2TKZk=:B+NGIBP0KyCEKS23PBSDyB2ry49oh9FM9HFRbxC4aLU=;
X-ME-Sender: <xms:dj0pa800OLb7mWwXexGeeiu_BuByilKzyYlUAf323ar7JN8UL7ifrQ>
    <xme:dj0pawf1wFn4aM3c2uW-dWdmprn9Pnq7-yCBd96VA1Qzdo2EHmK21j5bBKFwCC3fq
    _tHO5LYV0ehtzhH_aNZF1doTcIQbbiBUFuRRAkGaTDoog2dZaLltjs6>
X-ME-Received: <xmr:dj0pa9bbv1cM3wn1OetAiWqWzlzT-9wrha6w170hFp3SwrjFkK27mAvz8QCmy-3EZmVq8MyioVPV5csw1fPzkDME>
X-ME-Proxy-Cause: dmFkZTE2dwOrADxX/2AjvjcSxnjdvcG0hk3v75dIyvUQMC2Pq9sDskcEgliafU6ycmCp27
    yendlXYGEtZ63vWpUo4WTZyPdOHna4dEBT2oEsqeRsX2FDOZ2dudwF3dpVU/uXRy6PPhq9
    yNmoPgKIn5Adg6WizhjZi8WHn+tpX0aye7EBdBSgGL3q+obzPeon6JG870gKkkTVn8O5jU
    ATrd77+CcqMM2ko3GTvBXxiQVcBcH85J+xBNXu7mlNpWcyrGl9295DElD3td+rUbr9K6gF
    l7Vo5y2FJvGvm22qgSau9JlGTLeK8ZZp9p6/yncrvvQCdc7jQNz1/Bhy2i/YK9rrO2tFhN
    FilGQVFFGKst3wpjS1Aqsf03AcG4TgA55MIU+MDZNNOXNuXYbc7nWs1jdY75mIWjFaflAx
    RoHwt1p2Y4r93G5TAUV20SY6piegtpWBfzSnsuy/KRzI11SatILq+ly8dpVx9cO3auNMyH
    YoVhsROhuH7A5jvmVKJ4FbScAJsY5NDfI+hPrQrGoMldFXL95hW5mIG2x5xJSDNxiB8jtK
    3be6k09nMUzb0j/8YFT58o8VVF7Li8cB/6xzzZF0UWdHTFQdPDJwNghCKXQGST4ETEi7+a
    enGuj1yhaASuc7OYCZvlmr1crdQ691Z5rSEozr8MKUK4LYPD1cDwmJyydlLA
X-ME-Proxy: <xmx:dj0pa1VcszVBsIeq_a9htLM-3dDNCjxJWvaqc5yQBS68mZnn4N8pMQ>
    <xmx:dj0pawS0W7XiUP0kTyr4LqLYioUErcNk43fNaWxFkv_Jtm8Ca3a6uw>
    <xmx:dj0pa6EH-bQjW9QyXBVcoGVMTt1h3SZDWLANKBikhE3qw7SWjWUVrQ>
    <xmx:dj0pa_eHRCtr7ci_H_fVdsUo2AKtWIutaUGca081k7_t1G5bWA5EgQ>
    <xmx:dj0pa4rpDUwTNpPh4Pux5VnoRt_v8EkSmdA4LaRQse6_sYLfRRtKjLgp>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:40 -0500 (EST)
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
Subject: [RFC PATCH v1 18/19] selftests/landlock: Add supervisor tests for permission rules
Date: Mon, 21 Dec 2026 14:51:52 +0000
Message-ID: <20261221145202.843816-19-m@maowtm.org>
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

Test that permission rules work with supervisor rulesets, with one or two
(nested) supervisors, and LANDLOCK_ADD_RULE_INTERSECT with allowed and
quiet permissions also works as expected.

Assisted-by: LLM
Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 tools/testing/selftests/landlock/cap_test.c | 282 ++++++++++++++++++++
 tools/testing/selftests/landlock/ns_test.c  | 244 +++++++++++++++++
 2 files changed, 526 insertions(+)

diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/selftests/landlock/cap_test.c
index 2f90bc436011..0c13ebc26233 100644
--- a/tools/testing/selftests/landlock/cap_test.c
+++ b/tools/testing/selftests/landlock/cap_test.c
@@ -14,6 +14,7 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/ioctl.h>
 #include <sys/mman.h>
 #include <sys/mount.h>
 #include <sys/wait.h>
@@ -1468,6 +1469,287 @@ TEST_F(cap_audit, noaudit_probe_not_logged)
 	EXPECT_EQ(0, records.domain);
 }
 
+static int add_cap_rule_flags(int ruleset_fd, __u64 allowed, __u64 quiet,
+			      __u32 flags)
+{
+	const struct landlock_capability_attr attr = {
+		.permissions = LANDLOCK_PERMISSION_CAPABILITY_USE,
+		.allowed_capabilities = allowed,
+		.quiet_capabilities = quiet,
+	};
+
+	return landlock_add_rule(ruleset_fd, LANDLOCK_RULE_CAPABILITY, &attr,
+				 flags);
+}
+
+FIXTURE(supervisor_cap)
+{
+	int sup1_fd;
+	int sup2_fd;
+};
+
+FIXTURE_VARIANT(supervisor_cap)
+{
+	const bool nested_supervisor;
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_cap, single_supervisor) {
+	/* clang-format on */
+	.nested_supervisor = false,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_cap, nested_supervisor) {
+	/* clang-format on */
+	.nested_supervisor = true,
+};
+
+FIXTURE_SETUP(supervisor_cap)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_permissions = LANDLOCK_PERMISSION_CAPABILITY_USE,
+	};
+	int supervisee_fd;
+
+	disable_caps(_metadata);
+	self->sup1_fd = -1;
+	self->sup2_fd = -1;
+
+	/* Isolate successful sethostname() calls. */
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	ASSERT_EQ(0, unshare(CLONE_NEWUTS));
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+
+	self->sup1_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (self->sup1_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, self->sup1_fd);
+
+	supervisee_fd =
+		ioctl(self->sup1_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+	ASSERT_EQ(0, add_cap_rule(supervisee_fd, CAP_SETPCAP));
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	if (variant->nested_supervisor) {
+		int plain_fd;
+
+		/* Unsupervised middle layer allowing all tested caps. */
+		plain_fd = create_cap_ruleset();
+		ASSERT_LE(0, plain_fd);
+		ASSERT_EQ(0,
+			  add_cap_rule_full(plain_fd,
+					    (1ULL << CAP_SETPCAP) |
+						    (1ULL << CAP_SYS_CHROOT) |
+						    (1ULL << CAP_SYS_ADMIN),
+					    0));
+		enforce_ruleset(_metadata, plain_fd);
+		ASSERT_EQ(0, close(plain_fd));
+
+		self->sup2_fd = landlock_create_ruleset(
+			&attr, sizeof(attr),
+			LANDLOCK_CREATE_RULESET_SUPERVISOR);
+		ASSERT_LE(0, self->sup2_fd);
+
+		supervisee_fd = ioctl(self->sup2_fd,
+				      LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+		ASSERT_LE(0, supervisee_fd);
+		ASSERT_EQ(0, add_cap_rule(supervisee_fd, CAP_SETPCAP));
+		enforce_ruleset(_metadata, supervisee_fd);
+		ASSERT_EQ(0, close(supervisee_fd));
+	}
+}
+
+FIXTURE_TEARDOWN(supervisor_cap)
+{
+	if (self->sup2_fd >= 0)
+		EXPECT_EQ(0, close(self->sup2_fd));
+	if (self->sup1_fd >= 0)
+		EXPECT_EQ(0, close(self->sup1_fd));
+}
+
+TEST_F(supervisor_cap, dynamic_and_intersect)
+{
+	const __u64 dynamic_caps = (1ULL << CAP_SYS_CHROOT) |
+				   (1ULL << CAP_SYS_ADMIN);
+
+	/* Dynamic capabilities start denied. */
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(-1, chroot("/"));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(-1, sethostname("test", 4));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+
+	/* Adding to sup1 without commit must not take effect yet. */
+	ASSERT_EQ(0, add_cap_rule_full(self->sup1_fd, dynamic_caps, 0));
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(-1, chroot("/"));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+
+	/* Commit sup1. */
+	ASSERT_EQ(0, ioctl(self->sup1_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	if (variant->nested_supervisor) {
+		/* sup2 has not granted the caps yet. */
+		set_cap(_metadata, CAP_SYS_CHROOT);
+		EXPECT_EQ(-1, chroot("/"));
+		EXPECT_EQ(EPERM, errno);
+		clear_cap(_metadata, CAP_SYS_CHROOT);
+
+		ASSERT_EQ(0, add_cap_rule_full(self->sup2_fd, dynamic_caps, 0));
+		set_cap(_metadata, CAP_SYS_CHROOT);
+		EXPECT_EQ(-1, chroot("/"));
+		EXPECT_EQ(EPERM, errno);
+		clear_cap(_metadata, CAP_SYS_CHROOT);
+
+		ASSERT_EQ(0, ioctl(self->sup2_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	}
+
+	/* Both dynamic capabilities are now allowed. */
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(0, chroot("/"));
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(0, sethostname("test", 4));
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+
+	/* Intersect sup1 to keep only CAP_SYS_CHROOT; takes effect on commit. */
+	ASSERT_EQ(0, add_cap_rule_flags(self->sup1_fd, 1ULL << CAP_SYS_CHROOT,
+					0, LANDLOCK_ADD_RULE_INTERSECT));
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(0, sethostname("test", 4));
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+
+	ASSERT_EQ(0, ioctl(self->sup1_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(0, chroot("/"));
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(-1, sethostname("test", 4));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+
+	/* Intersect sup1 to empty clears all dynamic grants; static stays. */
+	ASSERT_EQ(0, add_cap_rule_flags(self->sup1_fd, 0, 0,
+					LANDLOCK_ADD_RULE_INTERSECT));
+	ASSERT_EQ(0, ioctl(self->sup1_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(-1, chroot("/"));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+
+	set_cap(_metadata, CAP_SETPCAP);
+	EXPECT_EQ(0, add_inheritable_cap(CAP_NET_RAW));
+	clear_cap(_metadata, CAP_SETPCAP);
+}
+
+TEST_F(cap_audit, supervisor_quiet)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_permissions = LANDLOCK_PERMISSION_CAPABILITY_USE,
+	};
+	struct audit_records records = {};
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
+	/* Allow CAP_AUDIT_CONTROL for teardown; quiet CAP_SETPCAP statically. */
+	ASSERT_EQ(0, add_cap_rule_full(supervisee_fd, 1ULL << CAP_AUDIT_CONTROL,
+				       1ULL << CAP_SETPCAP));
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	/* Supervisee quiet suppresses CAP_SETPCAP immediately. */
+	set_cap(_metadata, CAP_SETPCAP);
+	EXPECT_EQ(-1, add_inheritable_cap(CAP_NET_RAW));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SETPCAP);
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Unquieted CAP_SYS_CHROOT denial is logged. */
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(-1, chroot("/"));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(0, matches_log_cap(self->audit_fd, CAP_SYS_CHROOT));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Adding supervisor quiet rule without commit must not quiet yet. */
+	ASSERT_EQ(0,
+		  add_cap_rule_full(supervisor_fd, 0, 1ULL << CAP_SYS_CHROOT));
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(-1, chroot("/"));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(0, matches_log_cap(self->audit_fd, CAP_SYS_CHROOT));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* After commit, CAP_SYS_CHROOT is quieted while CAP_SYS_ADMIN is logged. */
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(-1, chroot("/"));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	set_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(-1, sethostname("test", 4));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(0, matches_log_cap(self->audit_fd, CAP_SYS_ADMIN));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Intersect without quiet clears supervisor quiet on commit. */
+	ASSERT_EQ(0, add_cap_rule_flags(supervisor_fd, 0, 0,
+					LANDLOCK_ADD_RULE_INTERSECT));
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(-1, chroot("/"));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	set_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(-1, chroot("/"));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SYS_CHROOT);
+	EXPECT_EQ(0, matches_log_cap(self->audit_fd, CAP_SYS_CHROOT));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Supervisee quiet for CAP_SETPCAP still applies. */
+	set_cap(_metadata, CAP_SETPCAP);
+	EXPECT_EQ(-1, add_inheritable_cap(CAP_NET_RAW));
+	EXPECT_EQ(EPERM, errno);
+	clear_cap(_metadata, CAP_SETPCAP);
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
 /* Trace tests */
 
 /* clang-format off */
diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
index 973e3ad263d0..1a2e3e1458b7 100644
--- a/tools/testing/selftests/landlock/ns_test.c
+++ b/tools/testing/selftests/landlock/ns_test.c
@@ -2315,6 +2315,250 @@ TEST_F(ns_audit, quiet_parent_only_denying_layer)
 	EXPECT_EQ(0, records.access);
 }
 
+static int add_ns_rule_flags(int ruleset_fd, __u64 allowed, __u64 quiet,
+			     __u32 flags)
+{
+	const struct landlock_namespace_attr attr = {
+		.permissions = LANDLOCK_PERMISSION_NAMESPACE_USE,
+		.allowed_namespace_types = allowed,
+		.quiet_namespace_types = quiet,
+	};
+
+	return landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NAMESPACE, &attr,
+				 flags);
+}
+
+FIXTURE(supervisor_ns)
+{
+	int sup1_fd;
+	int sup2_fd;
+};
+
+FIXTURE_VARIANT(supervisor_ns)
+{
+	const bool nested_supervisor;
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_ns, single_supervisor) {
+	/* clang-format on */
+	.nested_supervisor = false,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_ns, nested_supervisor) {
+	/* clang-format on */
+	.nested_supervisor = true,
+};
+
+FIXTURE_SETUP(supervisor_ns)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_permissions = LANDLOCK_PERMISSION_NAMESPACE_USE,
+	};
+	int supervisee_fd;
+
+	disable_caps(_metadata);
+	self->sup1_fd = -1;
+	self->sup2_fd = -1;
+
+	self->sup1_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (self->sup1_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, self->sup1_fd);
+
+	supervisee_fd =
+		ioctl(self->sup1_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+	ASSERT_EQ(0, add_ns_rule(supervisee_fd, CLONE_NEWIPC));
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	if (variant->nested_supervisor) {
+		int plain_fd;
+
+		/* Unsupervised middle layer allowing all tested types. */
+		plain_fd = create_ns_ruleset();
+		ASSERT_LE(0, plain_fd);
+		ASSERT_EQ(0, add_ns_rule(plain_fd, CLONE_NEWIPC | CLONE_NEWUTS |
+							   CLONE_NEWNET));
+		enforce_ruleset(_metadata, plain_fd);
+		ASSERT_EQ(0, close(plain_fd));
+
+		self->sup2_fd = landlock_create_ruleset(
+			&attr, sizeof(attr),
+			LANDLOCK_CREATE_RULESET_SUPERVISOR);
+		ASSERT_LE(0, self->sup2_fd);
+
+		supervisee_fd = ioctl(self->sup2_fd,
+				      LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+		ASSERT_LE(0, supervisee_fd);
+		ASSERT_EQ(0, add_ns_rule(supervisee_fd, CLONE_NEWIPC));
+		enforce_ruleset(_metadata, supervisee_fd);
+		ASSERT_EQ(0, close(supervisee_fd));
+	}
+}
+
+FIXTURE_TEARDOWN(supervisor_ns)
+{
+	if (self->sup2_fd >= 0)
+		EXPECT_EQ(0, close(self->sup2_fd));
+	if (self->sup1_fd >= 0)
+		EXPECT_EQ(0, close(self->sup1_fd));
+}
+
+TEST_F(supervisor_ns, dynamic_and_intersect)
+{
+	int uts_fd;
+
+	uts_fd = open("/proc/self/ns/uts", O_RDONLY | O_CLOEXEC);
+	ASSERT_LE(0, uts_fd);
+
+	set_cap(_metadata, CAP_SYS_ADMIN);
+
+	/* Statically allowed on supervisee(s); dynamic types still denied. */
+	EXPECT_EQ(0, unshare(CLONE_NEWIPC));
+	EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, setns(uts_fd, CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, unshare(CLONE_NEWNET));
+	EXPECT_EQ(EPERM, errno);
+
+	/* Adding to sup1 without commit must not take effect yet. */
+	ASSERT_EQ(0, add_ns_rule(self->sup1_fd, CLONE_NEWUTS | CLONE_NEWNET));
+	EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+
+	/* Commit sup1. */
+	ASSERT_EQ(0, ioctl(self->sup1_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	if (variant->nested_supervisor) {
+		/* sup2 has not granted UTS/NET yet. */
+		EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+		EXPECT_EQ(EPERM, errno);
+		EXPECT_EQ(-1, setns(uts_fd, CLONE_NEWUTS));
+		EXPECT_EQ(EPERM, errno);
+
+		ASSERT_EQ(0, add_ns_rule(self->sup2_fd,
+					 CLONE_NEWUTS | CLONE_NEWNET));
+		EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+		EXPECT_EQ(EPERM, errno);
+		ASSERT_EQ(0, ioctl(self->sup2_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	}
+
+	/* Both UTS (create + enter) and NET are now allowed. */
+	EXPECT_EQ(0, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(0, setns(uts_fd, CLONE_NEWUTS));
+	EXPECT_EQ(0, unshare(CLONE_NEWNET));
+
+	/* Intersect sup1 to keep only UTS; takes effect only after commit. */
+	ASSERT_EQ(0, add_ns_rule_flags(self->sup1_fd, CLONE_NEWUTS, 0,
+				       LANDLOCK_ADD_RULE_INTERSECT));
+	EXPECT_EQ(0, unshare(CLONE_NEWNET));
+
+	ASSERT_EQ(0, ioctl(self->sup1_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(0, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(0, setns(uts_fd, CLONE_NEWUTS));
+	EXPECT_EQ(-1, unshare(CLONE_NEWNET));
+	EXPECT_EQ(EPERM, errno);
+
+	/* Intersect sup1 to empty clears all dynamic grants; static stays. */
+	ASSERT_EQ(0, add_ns_rule_flags(self->sup1_fd, 0, 0,
+				       LANDLOCK_ADD_RULE_INTERSECT));
+	ASSERT_EQ(0, ioctl(self->sup1_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, setns(uts_fd, CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, unshare(CLONE_NEWIPC));
+
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+	EXPECT_EQ(0, close(uts_fd));
+}
+
+TEST_F(ns_audit, supervisor_quiet)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_permissions = LANDLOCK_PERMISSION_NAMESPACE_USE,
+	};
+	struct audit_records records = {};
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
+	ASSERT_EQ(0, add_ns_rule_full(supervisee_fd, 0, CLONE_NEWIPC));
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	set_cap(_metadata, CAP_SYS_ADMIN);
+
+	/* Supervisee quiet suppresses CLONE_NEWIPC immediately. */
+	EXPECT_EQ(-1, unshare(CLONE_NEWIPC));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Unquieted CLONE_NEWUTS denial is logged. */
+	EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, matches_log_ns_create(self->audit_fd, CLONE_NEWUTS));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Adding supervisor quiet rule without commit must not quiet yet. */
+	ASSERT_EQ(0, add_ns_rule_full(supervisor_fd, 0, CLONE_NEWUTS));
+	EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, matches_log_ns_create(self->audit_fd, CLONE_NEWUTS));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* After commit, CLONE_NEWUTS is quieted while CLONE_NEWNET is logged. */
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	EXPECT_EQ(-1, unshare(CLONE_NEWNET));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, matches_log_ns_create(self->audit_fd, CLONE_NEWNET));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Intersect without quiet clears supervisor quiet on commit. */
+	ASSERT_EQ(0, add_ns_rule_flags(supervisor_fd, 0, 0,
+				       LANDLOCK_ADD_RULE_INTERSECT));
+	EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(-1, unshare(CLONE_NEWUTS));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, matches_log_ns_create(self->audit_fd, CLONE_NEWUTS));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Supervisee quiet for CLONE_NEWIPC still applies. */
+	EXPECT_EQ(-1, unshare(CLONE_NEWIPC));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	clear_cap(_metadata, CAP_SYS_ADMIN);
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
 /* Trace tests */
 
 /* clang-format off */
-- 
2.56.1

