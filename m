Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379279;
	b=rkOLYFmNGD6f5aQqAtzwpvsRp2EG8MN7JJ9iBI9tx+0n/pDUTxSWm7ziYPPImS9Tx/py
	 bVUIpsIlmNgT4I9xe+U3ISv1dub/UZtgvLkG7zoBP9LhZSFzBH9FolnT1+MOO9W9RHJHJ
	 ZtIq4TIz8DCJsZCBcauISHBJ7vglqnnrChHDjDybw/o/LnpnE2uhJhKNmwoUyGUrv1WqM
	 3A/ZwtrCMaPxlGf8eibYpr/DIm65VAXC2y1SXjjPPTSizB2jGuGpRLvRif9xLnMjE+fam
	 N3htuBBWniIq7CU93qwcf3YheetKzn90J9ogyIFuVnQVW6wxFYNIJT4jfdIT+TmNtVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=/OvycvX6KB5YnCyPSYNALvh6Ggv6+40D2GWsuhrPBfQ=;
	b=lTgLhQZdv8MuAlQUrhgkZPREe+sF6wq7uV7rUjjr4OKNGCceBWGH9xAE+/9oB0KY2xUy
	 CQ2xkiMblOKGmhyhiugeOWH1e3QBpln5OVdgeDqpjVKN6D7xTzwU82Lfpn0w1rm1PfNyO
	 CXQvrFeGMPiA0p12uMGkbfy0fw/+6vafQqp9vf0LE9QmAIDeTCu0d84Q1PgUkyOnnQf1I
	 9ptMGDXLd5WxJKTM7mFYUk/GdwQ+XYmTOOQAEuYjNW9MH3gxLBT7ZTRNzngG1uCg++DBX
	 XAW8vNFm+qX6EXplq1ObiRkHWXTG0Ixsn7wKZv/O/rfhlqrBayR5Cv76QWgN46TNYLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKn0gQTL;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0903606A31D
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 00:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0903606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKn0gQTL
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1947149c88.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 16:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379278; x=1797984078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OvycvX6KB5YnCyPSYNALvh6Ggv6+40D2GWsuhrPBfQ=;
        b=QKn0gQTLonBdw1pDmhGvkBxIUqGXicoAtEAA/xPO6SXLjvr2OcUcpOzdLOYMqy7EYV
         BeP34LtSXH636BzXrn9sm9yKBXu4t83XPjwdqCBIe32m+UF6JX9NlXFvXlUYm3c3x2Z7
         TxVJTR27v7Cs/OKvJhiabscsKV3mKagsczbpMO0hP34CiPJRZn3RetOCJIgZX9DJy84A
         UqIDo+au0VSUVMxCrGwkkBGnlxYhF4pZ66tbammywFWRnb4u+U7UUZbecQ2VJSjkrOyj
         +X2jK7Q65jAEfYfZhEB/HfRNzWPrYV9brUVK45sL6i6gX5w6yehJIZkMkoXCHoOLvbdf
         0QmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379278; x=1797984078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OvycvX6KB5YnCyPSYNALvh6Ggv6+40D2GWsuhrPBfQ=;
        b=UJtqQMGFCKDefMPrZgb4ZcAo8m/AoAcQoMLB9MPHxqfwPvSywoAecyZAPej9xIyM2z
         R+hePQfM88jH1APSInGhruvBGdbDBXYbYQ749GiPQgeowLgDQ2vyKtn1DRia82BqdHZS
         Pm9poJ3j1Lpj98fU21g/sGwrr1lCwL6RBf7IRNSAdtkf1/uyXyCz+rzMbbScYIaBorpI
         XdonDnh7EXeYHrMf19C8sVDH+T0PGPmhCFrjPfH8DHs7pnXlaa4dgCTpXv9j8ayJmMLQ
         8fqm/ZmCmkcsEFPUGmG6Q53epkJKWT8F3+805CjRvmFn5O1Y9VrX1pASdkjBGLkiGz5Q
         uXMQ==
X-Forwarded-Encrypted: i=1; AL+hErF9lIVem0ZxZi8uJGrwzfvns2ZvvD00BqFzSbU0dLvYQXk0OWN1vB2J0prFm7vCAufNCWNgL3UfgOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHvyn/GPkLdBKwHcAPy5xs2EOBfR0gcl7oBXjbeFRGX7Sxy8ir
	tv55W0sYg4lj604Rd+flhsQqEx15K0I4dMVksImamMkKEEoZEcJ6muG4
X-Gm-Gg: AZFdTZe0CprCxELdCe6eU10iQ958Fbs6rvL1aW3Mm61/WsgvUkNa4gw9VoxOK0Rh/xh
	o+kvJXnf8JWzNSk+SGOH+z0Qe/GLHjFUa6JB2oGu0hmsRpXaYPrE32u1iangj08mq7KZGFHIrnM
	cCrIHHPOF/ImfsIHp/B2GeBRJ+xEOEtwJVl+UYnFc2N75dSq7xUINpu63yPU65usek9gdFH6v/o
	lsFgq3I1zz6oxZmQCKhVs90JTjQSzJb22XvthaS65LSNwi7yjplpGB1fJK/Y2sdR2BxYCBVfn/R
	cf2/gowoT4Y1aHb7VzKg2XbVtw3lNMlfFfjkoAF7sMx6OHEVu3UsXICV0fz0yi8p3uoVsYOySXI
	FdxWrLHfMnq+L9pErVncxnDfGOGqMDsVYR6zYOaL+k+TZDxkO7nDZQ7Zbc+PaVI6o9FAuDJKAe2
	wlx145wiGa0gI62dOR+ZJ9gmEXoQhqAdKnUIgZQvsCMicsh7SG3BUqf6vGXTpZk9iRhqX/SbTKC
	yH9Npp0nhOmMfv9DHoThFMDlExqoX+fyYdipppPeFnQUJ3QZ9H1rIFwq/qtvsUieB+J4+nOow50
	CmWBdvcrYiTh8Y55uNLDIt1+AXsPTWpkCsQo+d4kpfjQHW4uCiLk9syH6U2iDQOZsJzwz8UzreI
	8jb8AITJ7eXRVhNnjMKYcD2mzBIxkS6XRVjz7c/PuouDZNG1jfSgX/hie//84AD6saLSIHlOAUG
	8bXMzOmQiVY/spi5DvBjN8F+YH6JAwroIcklbOFeZ58qjnVhOmm5bISLbqgRe/zUD7WUhxTUdVv
	n7+n8ljXJgIkS98f0UdBkYgrbBzJYBgjwytfiNBBCBslBxFnRC8HpbJ+ehmMrQthnb+9wUqxWiv
	ZQs/BxgECAj/sK6de+PTDLHM+5cTpw==
X-Received: by 2002:a05:7022:7f0f:b0:1b2:490b:6fdd with SMTP id a92af1059eb24-1b8edb0b2ccmr380314c88.24.1797379277663;
        Tue, 15 Dec 2026 16:01:17 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm7103692c88.4.2026.12.15.16.01.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:01:17 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>,
	linux-api@vger.kernel.org
Subject: [RFC PATCH v2 2/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 16:01:15 -0800
Message-ID: <20261216000112.77497-6-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216000112.77497-4-miolini@gmail.com>
References: <20261216000112.77497-4-miolini@gmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3900; i=miolini@gmail.com; h=from:subject; bh=Y8c2Em5FMKe09PxiHnmWMVwWs7j1jgbqaKkgONl5jrc=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2YpXTn6tTtix008mZHMa2/3HX7q7bqZ96F76f+bGS 4GZLos1les7JrIwiHExWIopsjS2zl+rf/+zd0yJmy3MHFYmkCHSIg0MQMDCwJebmFdqpGOkZ6pt qGdopGOgY8zAxSkAU70/gJHhZcmOw9nr/wRYdGnqCMQeO3k677Ro/rWZqmYR1376PlWpZGSY0XL nieL7P5JXb8U2fRJJuesunhSxzcys8aP+zYR2/6+MABJcUzA=
X-Developer-Key: i=miolini@gmail.com; a=openpgp; fpr=81859FAD2FDFF34B5C74463D4CE032E62E37D969
Content-Transfer-Encoding: 8bit

Time-sensitive workloads such as 5G NR gNodeB DU/CU radio-slot loops,
O-RAN 7.2x fronthaul, and TSN applications schedule periodic activations
and packet launchtimes on PTP-synchronized CLOCK_TAI rather than
CLOCK_MONOTONIC (which drifts relative to GNSS/PTP grandmasters).

Allow CLOCK_TAI in IORING_REGISTER_CLOCK (via ktime_get_clocktai() and
HRTIMER_BASE_TAI) and add IORING_TIMEOUT_TAI (bit 8) to
IORING_TIMEOUT_CLOCK_MASK so IORING_OP_TIMEOUT and
IORING_OP_LINK_TIMEOUT can arm CLOCK_TAI deadlines directly.

Because CLOCK_TAI is settable (e.g., via clock_settime(CLOCK_REALTIME),
phc2sys, or ADJ_TAI), fall back to CLOCK_MONOTONIC for relative
io_cqring_wait() timeouts when IORING_ENTER_ABS_TIMER is not set,
matching how POSIX hrtimers handle relative CLOCK_REALTIME timers.

Tested on arm64 QEMU with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP after
setting a 37-second ADJ_TAI offset, verifying IORING_REGISTER_CLOCK,
future and already-expired absolute io_uring_enter waits,
IORING_OP_TIMEOUT with IORING_TIMEOUT_TAI, and conflicting clock-flag
rejection.

Signed-off-by: Artem Andreenko <miolini@gmail.com>
---
 include/uapi/linux/io_uring.h | 5 ++++-
 io_uring/io_uring.h           | 2 ++
 io_uring/register.c           | 1 +
 io_uring/timeout.c            | 2 ++
 io_uring/wait.c               | 2 ++
 5 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11b..af86553b3 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -357,7 +357,10 @@ enum io_uring_op {
 #define IORING_TIMEOUT_ETIME_SUCCESS	(1U << 5)
 #define IORING_TIMEOUT_MULTISHOT	(1U << 6)
 #define IORING_TIMEOUT_IMMEDIATE_ARG	(1U << 7)
-#define IORING_TIMEOUT_CLOCK_MASK	(IORING_TIMEOUT_BOOTTIME | IORING_TIMEOUT_REALTIME)
+#define IORING_TIMEOUT_TAI		(1U << 8)
+#define IORING_TIMEOUT_CLOCK_MASK	(IORING_TIMEOUT_BOOTTIME | \
+					 IORING_TIMEOUT_REALTIME | \
+					 IORING_TIMEOUT_TAI)
 #define IORING_TIMEOUT_UPDATE_MASK	(IORING_TIMEOUT_UPDATE | IORING_LINK_TIMEOUT_UPDATE)
 /*
  * sqe->splice_flags
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index b2808222e..b8c2bee11 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -584,6 +584,8 @@ static inline ktime_t io_get_time(clockid_t clockid)
 	switch (clockid) {
 	case CLOCK_BOOTTIME:
 		return ktime_get_boottime();
+	case CLOCK_TAI:
+		return ktime_get_clocktai();
 	default:
 		return ktime_get();
 	}
diff --git a/io_uring/register.c b/io_uring/register.c
index 802cfd6a9..38495369f 100644
--- a/io_uring/register.c
+++ b/io_uring/register.c
@@ -453,6 +453,7 @@ static int io_register_clock(struct io_ring_ctx *ctx,
 	switch (reg.clockid) {
 	case CLOCK_MONOTONIC:
 	case CLOCK_BOOTTIME:
+	case CLOCK_TAI:
 		break;
 	default:
 		return -EINVAL;
diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index db78059cf..43a6afd6d 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -43,6 +43,8 @@ static clockid_t io_flags_to_clock(unsigned flags)
 		return CLOCK_BOOTTIME;
 	case IORING_TIMEOUT_REALTIME:
 		return CLOCK_REALTIME;
+	case IORING_TIMEOUT_TAI:
+		return CLOCK_TAI;
 	default:
 		/* can't happen, vetted at prep time */
 		WARN_ON_ONCE(1);
diff --git a/io_uring/wait.c b/io_uring/wait.c
index 584f98b1a..6645f5487 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -251,6 +251,8 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 	iowq.nr_timeouts = atomic_read(&ctx->cq_timeouts);
 	iowq.hit_timeout = 0;
 	iowq.clockid = READ_ONCE(ctx->clockid);
+	if (iowq.clockid == CLOCK_TAI && !(flags & IORING_ENTER_ABS_TIMER))
+		iowq.clockid = CLOCK_MONOTONIC;
 	iowq.min_timeout = ext_arg->min_time;
 	iowq.timeout = KTIME_MAX;
 	start_time = io_get_time(iowq.clockid);
-- 
2.54.0 (Apple Git-157)

