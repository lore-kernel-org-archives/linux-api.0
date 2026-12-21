Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864816;
	b=qwinWNXJNZt916CtLoJYwejvANwrNsd1ok64znccwitIshDkA2iabe6lUxx5vysJEnnT
	 seaVDvVO3hsbFqpDxAEeW4cWHRe4jMIgXLNkV587IL3pVJXxOI8sKSCH3SWOdcA9s5jsJ
	 oJjoDfnezigQvnZd5edPfAZGeuPeDlfEEj/LJ88ukWXBORBtBczNwB0gKLoGU7gV6Nn31
	 NNc0USpFUeUJXtmJt9uYigNWv5j6U9L9YdfRRGWBwJgWItpmGUCAgvwFztxe6snQnL5Vr
	 +Da9IJYU8NC2TgU217EL/Dsmp6Qo6/2Yb1NLZyVmgjclCgqiOPAgOZAZeGSrsLG3DsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864816;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OSef+jGx0sy+w7V2uC5uI09WOa33TKZ6dkY+RTQ1ngQ=;
	b=XJzYvLtHqPqlxBlvpCjYWucSOelN2LEqhwc8+hPsCyzXKrSgCCSxbU74355BFXJ/c1f/
	 yGWQnFqiFMW8t8JPD2IVDHKLqadwqnt2REaIPrPgd1D9dt9mYpTlF86D8vF+4eqYQ9U9g
	 QoV8aju+2aBS/tCnD70WFoIHBtxTitwGKO5Y642rPJ2Mi9PkG+KD3XIcXvDPqG3EbrR/n
	 V9HG98Tv2TcTnAkXHK7+qoZQ7sjpffw01TjssvqnS5Ae2K6iRRFtoTU539w2muYRE8lVh
	 YezbFZRgGP5joF6edXAnJyVv1NR+mP6BDkCsUPvwzj2abo6ELXJTuD1n/2khk3Lvgzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=lzWJAKoU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=s4fHFGcr;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F171F606A33A
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F171F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=lzWJAKoU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=s4fHFGcr
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 689CF1400201
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 09:53:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797864815;
	 x=1797951215; bh=OSef+jGx0sy+w7V2uC5uI09WOa33TKZ6dkY+RTQ1ngQ=; b=
	lzWJAKoUOiqMwpfQQNH27Czjp01Fm/uzFs8Jycj/LEH+InYPz0ruHWJyka/o8IJa
	EMYCTpeZiMDmDm+BgDRz81ytjoTILZIb/6GBe26S94bze48WdR35r+YYjun0FV9k
	wDRE5a6kKgvuHUCFnUikcVk2IuHuch6Q3xk5xe3znv9qaBthIVYD50RGg16zxONX
	DHfZ2t3BnzTw5nJg+PX3LwHonUqfg5DhMPAEl58REI29gGAEWtYqul/ZFzSsqaFN
	84xbyTih7AuxUWxVq8OKDVahyZh6FklZ77QVoi3DTLGXH+2DyHgjI/eIR2/WJsAr
	9SNl7AwrTUKWj4MbD4T5tQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797864815; x=
	1797951215; bh=OSef+jGx0sy+w7V2uC5uI09WOa33TKZ6dkY+RTQ1ngQ=; b=s
	4fHFGcrnoxbsloAOqsD9PQs4yGZP/5QN4EG67nnMKq7P5XgivSmPd6ZjGa3BJRXp
	oaqa+6Uinp4G5BRv3mvFH+w6jWrI7Y2Z/YzJZlrgYwSeH9BD2i0xbTfujo+X1BCD
	5XzYOTb+yJeqZMhRxOavaxYw1ZF0sKeMiK8uvR5rMLUvBuk1cHnSjhUxYcK5XcpP
	zhSZaL4nmKtNenVfSdsv3p4D6cWxufhx7n9AT9ILskrEkV63sUdkwQ3QgL2WLv3g
	2Y2dr82TRN6F37paibnq3tgXSWhJs/T2l4/rSPwm3cSIoGAevO5hg++i0yIykyKh
	nXl0gfM7zhJ6ZxGJZRDWQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864815; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gNRDZW+WXaQ/N5n3LizwcaIzEuuFgusTlz2fw2gEbhsRzHH
	Cd66H/JLb+vyThraoZ1INLsF3v16GQvhq3XfBQMUz1mC/KIVnUReLaWvi4W/jXWl
	/XlNZbZbLN4oo6/nfD3jXm/akZaKmKdmfReShitn+O9trDarF6IVF492rHncJqTX
	f9LYFfRlr/J7mRO1ef1qK3MRKjh4RcCe2mPxT3E8vXhA305LJ781hi7jh5RQWvlR
	SEHWtySkAY2Jr6lhFC5Z3jf12aNQb6RUjSUiG4sF9PrIWy5rX89g+f/FJu7VdOY/
	JZXMpHjpP5barBQcrYarC75Ka2X0yqfm4Q9nh0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Afoe66eGW1zx8V18Vf9lMlWNYOfy1knsuuytQGsiHyI=:omFdavK8hiAYhq0eo8ffelwp1syA8NqsDM5qXw4ZTU8=;
X-ME-Sender: <xms:bz0paynrA8rQK0jziRy6jJrP4wulcInNnnJ82C4qZcSwPsxCjVMC6g>
    <xme:bz0pazNCJLJ_ML27fanjJvv6ftf6SeT7ZaCApbeBkK7fLAYa-yvtDBk55JaiaspZ9
    0-P-tJWmhNuJrhzx21RzwHXbSxLtk6nwUeI69EhiJuI6rDY4u1yA3o>
X-ME-Received: <xmr:bz0pa5I_7X3RSFr5YpookSd7FKyTTm6oUsva4QhjaaDuuEW8PUHWLQqaaTaK0r6-3q8UZYJZGfHBRgXmfoBz0YgO>
X-ME-Proxy-Cause: dmFkZTEoFerYsJwK+xmOmdyB2v0poJK8s9z2rNp5zamP5NEqax3/iGb1MYMINLH2uQeL0p
    SmddSckeeQF6mR+sn/5gkrRI8Xv81JHx2dfEvY0wSQUymIvOG/ka3KYmCz+YQ3nwawZl3L
    /n3kOfam/0lf7ZUYam5mqIn5bmNuFiOUQpeK8g9tu9IDcfE/PdOmDzn6Ob9ZRwGt21es1t
    DIJzZTufnhvUgYlWrMxPx/LuBJAKMNKYF23ctOrL2WXXw8IP34ddXvLnU3xcyUYb/C7e49
    kdmjZu6njM7Ol9YkTdRPBswBRYHqd7EIT1siGYOV3feoWpTmNcBAeTGAM8ameDypLXm8AC
    uLSeviImTwstbwRw9pTdL5TNBljkFRsnESFgFi8YIzMsHXetD6OrdVPgMAnDSRXviq23Vk
    /tsfi12IhNqCULSZopgltCWRIWd74mQO4/jvqEn4rUlVjI5sr4NosiMoch8fpX7SrPOj3w
    kmMWHdSQcVlMSGMOvwT58ywXkhfwwezl8Mvv6fFcPV3ucg+SnbsGMXsiW17ESkCfRPlgG0
    LYZmzDLSWpAXYd1bCVuyhOwxSjtaxXqkyUwq+0lkLh+Wzhm5GQmwiQfVsEs1K+RRCGcoqn
    MU2Yjikq5hZ+Yb8TQlM5xb0P2l727dMdImGhObk+D9XtvQ/tG2xckpb68u7Q
X-ME-Proxy: <xmx:bz0pa2G78Te_xXyYIPWjUviZCIMnKcqEhpyLh17sVFMpMNwioJ1oGw>
    <xmx:bz0payD0XrpPfjY8q2B178ifLA0JM0MBm8EB8PEnhUsMYBSyUd6npQ>
    <xmx:bz0pa417xCQYPD78Orj81t8h5dwVdMeuEJ0ZGuMDYqRyE_0G6XY0mw>
    <xmx:bz0pa3PrmhRBQp-j2s6T5V5sSn_TtoxefUKKGTrRMYo1nRE9rSC1Hg>
    <xmx:bz0pawbcOSBy7Z6CfLeoAhAqC4EevHBFmbgJCQkyY4b5iFj3_axN2VC3>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:33 -0500 (EST)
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
Subject: [RFC PATCH v1 15/19] selftests/landlock: Add tests for basic operation of supervisor rulesets
Date: Mon, 21 Dec 2026 14:51:49 +0000
Message-ID: <20261221145202.843816-16-m@maowtm.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test that:

- landlock_create_ruleset(..., LANDLOCK_CREATE_RULESET_SUPERVISOR) succeeds

- ioctl(..., LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET):
  - ... with a supervisor ruleset succeeds
  - ... with invalid flags returns EINVAL
  - Multiple calls on one supervisor ruleset succeed (and returns different
    fds - the next commit also test that they can hold different supervisee
    rulesets)
  - ... with a regular or supervisee ruleset returns ENOTTY

- ioctl(..., LANDLOCK_IOCTL_COMMIT):
  - succeeds repeatedly without adding any rules
  - succeeds repeatedly after adding a rule
  - ... with invalid flags returns EINVAL
  - ... with a regular or supervisee ruleset returns ENOTTY (the next
    commit tests that it is actually a no-op)

- landlock_add_rule():
  - ... with rule_type == 0 on a supervisor rulesets returns EINVAL
  - ... with unknown flags on a supervisor ruleset returns EINVAL

- landlock_restrict_self():
  - ... with a supervisor ruleset returns EBADFD
  - ... with a duplicate supervisor layer (same supervisee, another
    supervisee from the same supervisor, or separated by an unsupervised
    layer) returns EINVAL, because we don't allow having multiple layers in
    the same domain point to the same supervisor.

Assisted-by: LLM
Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 .../selftests/landlock/supervisor_test.c      | 206 ++++++++++++++++++
 1 file changed, 206 insertions(+)
 create mode 100644 tools/testing/selftests/landlock/supervisor_test.c

diff --git a/tools/testing/selftests/landlock/supervisor_test.c b/tools/testing/selftests/landlock/supervisor_test.c
new file mode 100644
index 000000000000..ad2755022a95
--- /dev/null
+++ b/tools/testing/selftests/landlock/supervisor_test.c
@@ -0,0 +1,206 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Landlock tests - Mutable domains (supervisor) uAPI tests
+ *
+ * Copyright © 2026 Tingmao Wang <m@maowtm.org>
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/landlock.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/prctl.h>
+#include <unistd.h>
+
+#include "common.h"
+
+TEST(supervisor_create_and_get_supervisee)
+{
+	const struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE |
+				     LANDLOCK_ACCESS_FS_READ_DIR,
+	};
+	int supervisor_fd, supervisee_fd1, supervisee_fd2;
+
+	supervisor_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr),
+					LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd)
+	{
+		TH_LOG("Failed to create supervisor ruleset: %s",
+		       strerror(errno));
+	}
+
+	/* Invalid flags must return EINVAL. */
+	EXPECT_EQ(-1, ioctl(supervisor_fd,
+			    LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 1));
+	EXPECT_EQ(EINVAL, errno);
+
+	/* Getting multiple supervisee rulesets yields distinct fds. */
+	supervisee_fd1 =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd1)
+	{
+		TH_LOG("Failed to get supervisee ruleset: %s", strerror(errno));
+	}
+
+	supervisee_fd2 =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd2);
+	ASSERT_NE(supervisee_fd1, supervisee_fd2);
+
+	ASSERT_EQ(0, close(supervisee_fd1));
+	ASSERT_EQ(0, close(supervisee_fd2));
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+TEST(supervisor_ioctl_on_regular_ruleset)
+{
+	const struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	int ruleset_fd;
+
+	/* Create a regular (non-supervisor) ruleset. */
+	ruleset_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
+	ASSERT_LE(0, ruleset_fd);
+
+	/* Supervisor ioctls should fail on regular rulesets. */
+	EXPECT_EQ(-1,
+		  ioctl(ruleset_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0));
+	EXPECT_EQ(ENOTTY, errno);
+
+	EXPECT_EQ(-1, ioctl(ruleset_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(ENOTTY, errno);
+
+	ASSERT_EQ(0, close(ruleset_fd));
+}
+
+TEST(supervisor_restrict_self_fails)
+{
+	const struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	int supervisor_fd;
+
+	supervisor_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr),
+					LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	/* Trying to use supervisor fd with restrict_self should fail. */
+	ASSERT_EQ(0, prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0));
+	ASSERT_EQ(-1, landlock_restrict_self(supervisor_fd, 0));
+	ASSERT_EQ(EBADFD, errno);
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+TEST(supervisor_commit_ioctl)
+{
+	const struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_DIR,
+	};
+	struct landlock_path_beneath_attr path_beneath_attr = {
+		.allowed_access = LANDLOCK_ACCESS_FS_READ_DIR,
+	};
+	int supervisor_fd, supervisee_fd;
+
+	supervisor_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr),
+					LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	/* Non-zero arg must fail; empty repeated commits must succeed. */
+	EXPECT_EQ(-1, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 1));
+	EXPECT_EQ(EINVAL, errno);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	path_beneath_attr.parent_fd = open("/", O_PATH | O_CLOEXEC);
+	ASSERT_LE(0, path_beneath_attr.parent_fd);
+	ASSERT_EQ(0,
+		  landlock_add_rule(supervisor_fd, LANDLOCK_RULE_PATH_BENEATH,
+				    &path_beneath_attr, 0));
+	ASSERT_EQ(0, close(path_beneath_attr.parent_fd));
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	/* rule_type=0 and unknown add_rule flags must fail. */
+	EXPECT_EQ(-1, landlock_add_rule(supervisor_fd, 0, NULL, 0));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, landlock_add_rule(supervisor_fd, 0, NULL,
+					LANDLOCK_ADD_RULE_INTERSECT << 1));
+	EXPECT_EQ(EINVAL, errno);
+
+	/* Supervisee ruleset fd must not accept supervisor ioctls. */
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+	EXPECT_EQ(-1, ioctl(supervisee_fd,
+			    LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(-1, ioctl(supervisee_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(ENOTTY, errno);
+
+	ASSERT_EQ(0, close(supervisee_fd));
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+TEST(supervisor_duplicate_layer)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	int supervisor_fd, supervisee_fd1, supervisee_fd2, plain_fd;
+
+	drop_caps(_metadata);
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	supervisee_fd1 =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd1);
+
+	supervisee_fd2 =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd2);
+
+	plain_fd = landlock_create_ruleset(&attr, sizeof(attr), 0);
+	ASSERT_LE(0, plain_fd);
+
+	enforce_ruleset(_metadata, supervisee_fd1);
+
+	/* Re-applying the same supervisee ruleset directly must fail. */
+	ASSERT_EQ(-1, landlock_restrict_self(supervisee_fd1, 0));
+	ASSERT_EQ(EINVAL, errno);
+
+	/* Applying another supervisee from the same supervisor must fail. */
+	ASSERT_EQ(-1, landlock_restrict_self(supervisee_fd2, 0));
+	ASSERT_EQ(EINVAL, errno);
+
+	/* Applying after an intervening unsupervised layer must still fail. */
+	enforce_ruleset(_metadata, plain_fd);
+	ASSERT_EQ(-1, landlock_restrict_self(supervisee_fd2, 0));
+	ASSERT_EQ(EINVAL, errno);
+
+	ASSERT_EQ(0, close(plain_fd));
+	ASSERT_EQ(0, close(supervisee_fd2));
+	ASSERT_EQ(0, close(supervisee_fd1));
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+TEST_HARNESS_MAIN
-- 
2.56.1

