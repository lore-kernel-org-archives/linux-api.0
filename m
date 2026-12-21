Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864779;
	b=1CrIFdnKn8xF5UmHHv6rdke2OAGMnQm75vZ95Q6TnJvrZKO7fB+OiAdGmd7le9eM+vX0
	 3dbdLHwuSGM6seVim6qviV8jgnuW0EEEBe+CaMtAlEFfuMU6pw7Dbr1XhWQAewXfKbtTx
	 UmpKlFDDgnrbcdkbkHGGGxqG9CCyFurRcUN0JKVIFN29n/iF6I3BkuwscHZ2cno4N0Nuf
	 FQpNG7ZUrNzAQLCUfINc9Hup1oRrv16nXEz/ws5QgEoW6Kouaecrzr96zSV1XDgpyUR8G
	 i3rUbbbW8CV6xDX2CPsPULbneP9rF/Cv4eMlBkGx/wwoICyTZEZ/rUhWBfDGDi+abww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864779;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UqkrolqgDedWzupXtU+ThieYpN00Y30l0fU5jANM7hM=;
	b=QM9kA+WHcBYmuyPQpjf0wHhX472CL/ZdraYaaLta+SCEX1ayhAiLLYzvv5K6sniEsRZr
	 moxwAJkXXhbEiQ6C2A4YAmoY3E5dcCsyqoXEBTe9EyH7R03ZJKodqDSB33FYIoN5UuDWi
	 YXNynhQPBVVNBVT027mHRh4DSp5E7fZrxjPPfZORFbtK6JJHVPCtdUqVUeVxtbF3wH5wh
	 6X7TodxmtMrq1kxXEnHxlE3W7QLYG0j2I82/e69H9dNOWmFya+JBL6aw4HHi3Lu9SSJX6
	 5cqjJ7rm7Ka5Fi+V7e0KrMoa90S/HIEEL5u8PcThR66Akcm3Usf6v6GM/2jCx1VlKIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Txuda82s;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ud4VsEYl;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513C3606A337
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513C3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Txuda82s;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ud4VsEYl
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 98A24EC023F
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:52:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Mon, 21 Dec 2026 09:52:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797864778;
	 x=1797951178; bh=UqkrolqgDedWzupXtU+ThieYpN00Y30l0fU5jANM7hM=; b=
	Txuda82sZ5iG0LYHaRB1wrRQH4apOFm/ugZ0Hn03a7ibUlwidFwX76IkHmsLrUXr
	sPOWgVjRW23Mp/WjfVpjY2bWsu2KmhmGs2EUgbJtAxer66HyVNv08t+8cDBqwTta
	Pbi9aJKGJXIC4VdM0WEA54vsBZH0y7H/E3x5sYQGIAKO7SedX33BVSnDf/Xc4J3P
	YqwQQO7MPHGGYq4ustz3IX0yGKGhs8P/vzUAVnvI+5Tr9g36jxIlFvkTV4captK0
	itoj+bJqqwq1tzdbhrbjXAAFfk8fsHqjfKucLPRaYIJO0CM+Ghx1keZzpQluTD0J
	+pUz5aHgOWLUClq62UZSeA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797864778; x=
	1797951178; bh=UqkrolqgDedWzupXtU+ThieYpN00Y30l0fU5jANM7hM=; b=u
	d4VsEYlbMS7NZz2c2hld4zhVVRe1cslo4yUDusdVkep+WjXiZ/Rjjl0Ad7AD79Th
	kj8t8vLIpuyjQziuPp0xIPZKe3SUNHWxUD+d0MMqgN0EyfAjhW6TC5eFXGNerJXN
	zLZM9ero4t7BLIC+I06iOayGTlMvQ/u7sMlbq8i81cbYAfYPDWzgJTFZkX6uEfQf
	zyexjcL7NqV+kGxnjaJmdkBj0n+seC95FXcUhcPiq955b4ZvdZY77YStnWpzCzRR
	FUFo0iipEVTnrpJ7bRg2gwnHvUsFivZYnO+FvAkuqAqRVgNKb2BniyE+BNHLDnYz
	VM0kKJJZ24SxxF7eG8u+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864778; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:laYiCI7GsnLsL/9sFTOBiBAGWjS86QoUATyWugnoFkqLeR1
	4+cC8/YiTuTKNRM/rGLgnrzWDFUJ5g+Zifm75y79TuC6Ex1vRDo2s7nnPeC4zUsx
	PewU7V60vstForUg/Ujghi20IHMKo9eX7ziqp5GFgfvJBRi2h/iTUClSpJgiO0Hi
	9gmgzAQpULEDRbtcz2i5/Az8DI9LUnsokNLYkQ5mWhGerlTciNCfGscWVomymQ2s
	VRbhMXmlN2YkYxxdbSVay3cSVAz2JXkH9UfxrKOMm5msRDgLlzsgkKFqu1pLWwTo
	Zcj7nOXf41430bxXpTl99uLIT2fUZ7YXXFvSxiA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZTP5qHHTPn/hq+riK/Vi0CNKUkizhMg0wiD7LC/g1lE=:NcktREqwe/9qdf2tmDNyO6qYRfdDPWxlWCrj/kiPbjo=;
X-ME-Sender: <xms:Sj0pay5-drqzswVYX-rCrvySS7I8LRmI9r9TyyhKCodx76T7h2pZig>
    <xme:Sj0pa1RZn-FxaGMokuxOwDMyGfFyNZ7F5cOGKHYZVEdvxgkbS0MWBXclQ4y8k8Lkc
    iuR38lSOVpYuCFjA5TGO7txEdwmEZYRScqyhKFpwH0YprP833PGDCEs>
X-ME-Received: <xmr:Sj0pa5--iTzc5UUMYZBC4A3dxeAOfEC0SOBQav2LrAqqV259kKcejfRWI99XS87g3dJJew8AgshVGF9T7daxyi_Q>
X-ME-Proxy-Cause: dmFkZTFsD1GGQrVDOHxPxxIPHmw1MSP/JFgu7zlBWlacAvdDtyIDHC87s/Z9WMj8fSqSp5
    5unUo/Wq7hJFbTGAvzRLQ87/17w/ucF9hq8ad/jTxzyd2Z4N4q6MuAc9aPEstzHP/nBlQQ
    Zik8hOB5lyaFAjpyBxfGrS16LUg3tnt/gjeVAZaRKbafoDMniaDHdD9Di6CMmVgJ2sxnok
    k6NcVDuFm1Cb9pmyo8Wswd7Am1V5lU4zwL9O8GelCR5w4seDHmByjMLpRHbBpa3Ewz0gZ1
    /HGTZS289BWehOBaNK57zhWqZ8rC1qk/NSckyuN0SQhdXG27eti/SR7ZJYWxpSN9iO0oZy
    h34q0jX3N3UyNoEFTcWyvCWG2BAifF1BALKHIQ79EvnYrX6WoPGmxdkOdvt/FEnjCi7KRs
    rvQK8nEU0fHYyJB+AqSaoOyEoNqe+zXuEPskC9vFFhgENTOJuZOK1m4f8Kf2HIGgZq9cuR
    4rsgPIXzo8LMU/FY0P9lbeaZsaujN8fj3GKy8VEPA9mhvsZJTR+fpypj3UWN8pnb8uZNhU
    Kk+jhqZnbXm9VALh8PZsHJXZj6uGCQx3wKXh9GSRVLz4OAiZ4GAz2oQcBpQUGf6cggL6Cm
    WQL4sl6DH372M8rb4jG+LG+rgMGzGh3L6l3D+uCeCvcXXko3FJHbauce8b2Q
X-ME-Proxy: <xmx:Sj0pa-qBtWALUg1MaKLhNMuo6nLIWLyTKeL6QOCLTkYyiFlVLJZD6g>
    <xmx:Sj0pa3WSZc47O153PwK3sTv7D_br1qWr_POX4kA_cn38E2eJCuHLqA>
    <xmx:Sj0pa75DMkpDByPrSyDncEmLT3FGglFVdJf8cBxBralzyrtPZnDmAg>
    <xmx:Sj0pa1AuYbE1iB98YGRqiROdzRJ8-J8jUCy18Xf5_jyRKz8b39duzQ>
    <xmx:Sj0pa3G258NtkPI0AKmi_6VaFApZFqwOyZQRskdfZjSIoiPDwV5_BAn3>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:52:56 -0500 (EST)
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
Subject: [RFC PATCH v1 01/19] landlock: Define structure and config option for supervisor
Date: Mon, 21 Dec 2026 14:51:35 +0000
Message-ID: <20261221145202.843816-2-m@maowtm.org>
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

Landlock mutable domains and supervisor notification support will be
conditionally compiled under CONFIG_SECURITY_LANDLOCK_SUPERVISE (default y),
which will depend on CONFIG_SECURITY_LANDLOCK_LOG.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 security/landlock/Kconfig      |  6 +++++
 security/landlock/Makefile     |  3 +++
 security/landlock/supervisor.c | 38 ++++++++++++++++++++++++++++++
 security/landlock/supervisor.h | 42 ++++++++++++++++++++++++++++++++++
 4 files changed, 89 insertions(+)
 create mode 100644 security/landlock/supervisor.c
 create mode 100644 security/landlock/supervisor.h

diff --git a/security/landlock/Kconfig b/security/landlock/Kconfig
index 7aeac29160e8..66a8584fb58c 100644
--- a/security/landlock/Kconfig
+++ b/security/landlock/Kconfig
@@ -26,6 +26,12 @@ config SECURITY_LANDLOCK_LOG
 	depends on SECURITY_LANDLOCK
 	default y if AUDIT || TRACEPOINTS
 
+config SECURITY_LANDLOCK_SUPERVISE
+	bool
+	depends on SECURITY_LANDLOCK
+	depends on SECURITY_LANDLOCK_LOG
+	default y
+
 config SECURITY_LANDLOCK_KUNIT_TEST
 	bool "KUnit tests for Landlock" if !KUNIT_ALL_TESTS
 	depends on KUNIT=y
diff --git a/security/landlock/Makefile b/security/landlock/Makefile
index 97cf668db165..2a756976621e 100644
--- a/security/landlock/Makefile
+++ b/security/landlock/Makefile
@@ -19,6 +19,9 @@ landlock-$(CONFIG_SECURITY_LANDLOCK_LOG) += \
 	id.o \
 	log.o
 
+landlock-$(CONFIG_SECURITY_LANDLOCK_SUPERVISE) += \
+	supervisor.o
+
 landlock-$(CONFIG_AUDIT) += audit.o
 
 landlock-$(CONFIG_TRACEPOINTS) += trace.o
diff --git a/security/landlock/supervisor.c b/security/landlock/supervisor.c
new file mode 100644
index 000000000000..d11863f10c77
--- /dev/null
+++ b/security/landlock/supervisor.c
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Landlock - mutable domains and supervisor support
+ *
+ * Copyright © 2026 Tingmao Wang <m@maowtm.org>
+ */
+
+#include <linux/mutex.h>
+#include <linux/refcount.h>
+#include <linux/slab.h>
+
+#include "supervisor.h"
+
+/**
+ * landlock_create_supervisor - Create a new supervisor
+ *
+ * Creates a new supervisor structure with an empty committed ruleset.
+ *
+ * Returns: A newly allocated supervisor, or an error pointer.
+ */
+struct landlock_supervisor *landlock_create_supervisor(void)
+{
+	struct landlock_supervisor *supervisor;
+
+	supervisor = kzalloc_obj(*supervisor, GFP_KERNEL_ACCOUNT);
+	if (!supervisor)
+		return ERR_PTR(-ENOMEM);
+
+	refcount_set(&supervisor->usage, 1);
+
+	return supervisor;
+}
+
+void landlock_put_supervisor(struct landlock_supervisor *supervisor)
+{
+	if (supervisor && refcount_dec_and_test(&supervisor->usage))
+		kfree(supervisor);
+}
diff --git a/security/landlock/supervisor.h b/security/landlock/supervisor.h
new file mode 100644
index 000000000000..57905844aa2f
--- /dev/null
+++ b/security/landlock/supervisor.h
@@ -0,0 +1,42 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Landlock - mutable domains and supervisor support
+ *
+ * Copyright © 2026 Tingmao Wang <m@maowtm.org>
+ */
+
+#ifndef _SECURITY_LANDLOCK_SUPERVISOR_H
+#define _SECURITY_LANDLOCK_SUPERVISOR_H
+
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+
+#include <linux/refcount.h>
+#include <linux/slab.h>
+
+/**
+ * struct landlock_supervisor - Shared state between a supervisor ruleset
+ *                              and a supervisee ruleset or domain.
+ */
+struct landlock_supervisor {
+	/**
+	 * @usage: Reference count for this structure.
+	 */
+	refcount_t usage;
+};
+
+struct landlock_supervisor *landlock_create_supervisor(void);
+
+static inline void
+landlock_get_supervisor(struct landlock_supervisor *supervisor)
+{
+	if (WARN_ON_ONCE(!supervisor))
+		return;
+
+	refcount_inc(&supervisor->usage);
+}
+
+void landlock_put_supervisor(struct landlock_supervisor *supervisor);
+
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
+#endif /* _SECURITY_LANDLOCK_SUPERVISOR_H */
-- 
2.56.1

