Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388472;
	b=E9FZX5pm9wTQFUgV9D5cOM9TKtMQLmUVq1rWnj31ckQxH1p6jxGKwHGPIx97B3OGj1XT
	 KuGvoKyudyArSfOQAI+2bK59fMGlexj7CdPRZObgiHJ/nU81NBKY5MAgiCgLlifQ2auXf
	 QKegJQqgRkN9YHf0U3B+amftMCWmNUfl60Q6IsL8E4RobjVJRbFZbJpjhKdi0CHEaQBmJ
	 CXoy4jp+IU7nuR0yvaY7zfqytRmrvDCA7aivJJEFMwqE7ZTIx8Vcv3Cv2JQ/UNk5hLTdb
	 nYvHMV0GUUpQ7DZsJ/lKrfRcB+61lwAyXIyUtEbQtZRLDVOw9LCkuvdChRUKrNkXuww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=aUyz+xLdLbr4e4vpdZYhQ7heg3NbMKsTFR1Rf+cq1m0=;
	b=pymZOlccmBvw8eK7VTsZmNUyUAZVhMKDN5crgZKTWL31X7zANrstNws1dTNYKO2n4KHR
	 uRaQ+RdsbNy8SjPimUrd0QYZDAqt6rZttBMlfasLQAEe/nMkbBWj7VpFB01QAFuQuvfNb
	 VWB8mzBvDuPf4vav8YYhHX3galYdoXtLhNrgwwX1pWcOma/Zi9lqb7/BbyQJBCvQGkgKT
	 0TE0nABJqk6EvTs0nVBAqwH8kYwPl4VV3Aj7PuztBt9TkR941cWafL2oEGPC7lqnNSs9/
	 A+fKQiIGO8lt50rGmx3PdBfRD3gPzYGrET6KFOiuDh1MLAuHKZ3lXop3xP6n8MoRdPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqdsysQ1;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5753B606A6A7
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 02:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5753B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqdsysQ1
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1142913c88.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 18:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388470; x=1797993270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUyz+xLdLbr4e4vpdZYhQ7heg3NbMKsTFR1Rf+cq1m0=;
        b=ZqdsysQ1hyWp0lYurKNQNmZq5FFgWyHsyEdPtb4njmTGmwIct5CWSMztXjR2nmSSsa
         nlEJ1xfQabWYzyS+wdGiPTzIqx9nWxFQU34pu2yqKpv5CyJR9u4qS/tm9VY1uLFbfdp0
         youdCBrQL+X0aWG6hicr84o572dumtWbobkNc25y8mWVW55Yh1O4oV0sl/SFEqFv14z7
         RR1fQyogV449cuM8Ln+dCW7mwFgQrNsadxcX3S3fYKVFpT5YWQAdbUb0nGEaYoq56F41
         fzkqV49//fY+h8iHb0jAm9QtkydJny/hLPnbv0X6NIdhut+CWznyKsIiPiZc1ofAPIZa
         l4Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388470; x=1797993270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUyz+xLdLbr4e4vpdZYhQ7heg3NbMKsTFR1Rf+cq1m0=;
        b=RQfdcw+JrsnXqlIA0XZHZ4RFKUSC8zpQmylCze+2Jh5SVyIy7k/SYz8vynpgxvRtgc
         rIGNMjM9gIGEp6grGtcfXqsDkJq+h4Rimd/naADejp1GDGPMkagRFsqAkclzt9g1xw85
         1ewc9OqaPwtgcJBK1Kxw4iwJYTrz7VCVhzIF1OcmLWkq8MjDkN7zyy649qAWYac5hXIR
         4Y66/u5pC0X6iJNphI7MIIj8IxE3+m+jg82mgm1IgICYg03QWLllU/Fp5qjhB15s+lY6
         4GnEJo4DDHL6SLfdxArEJkiUk/Jf8RhPTO48E/uMK6rMGSDyioNfMmTFcGgypWbjpMOJ
         GNVA==
X-Forwarded-Encrypted: i=1; AL+hErGVC3NZmkbZ8KyqqBrnnbpwBGjfoa2fc68hP/1HGvIiag6pOub2v2+PylQENjsrgugq8gPDQu8ZPco=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHZHo69PbPK5Bz06TQXI9LveIQRnxTRCLGOxUrzbn2aiQvZ+PL
	08abLkJlUJEqX+Zf+UHPlscdiyzM7rafTx5L9Qx+cKbADM/rMSAuYJAk
X-Gm-Gg: AZFdTZfCtj2pvfRkPU4ZNkhawSEwnPBxcyolf6Pll/Suo+VfBjjRSu+HoviZ6ZUVMqG
	lKx4oPH4qmg03nolTS6AMQPtV5n13zD6NLOQEuvfx9Ifnia8YBJlE5SlC2QSW3/UYspr3/33+lb
	GuC7jGsKpSBJt9G+4xajsPXKmvDtuVmUA6jlCUPvc2Eooo6xYQRyA06Q4sCYJeFN6IzfAaMmQc4
	njcffcaMB6UpxWakKlHgq7506fN2juvjZU4U8touYoYSdvSPA1VjQSFk8Fah8cvUupDJWHRCGGR
	N/2EHT1XVyZWOcvEC7dQQM9OGW2OPZNpXyGVPowJuUh9JC2ZT/Qjj1SqO9Wi5UC+KNIYRbftpxs
	H0R3Tm6fZff3b/AGK/UhH+JfsjLBRH8AEfBENWJ8l3fWDxm/L1Zmw5mEvtTE1obUGTPROv9/Y1w
	eFh3maBWOZj9pEM5NIUwhZl+KBmrgoMMvYwoy0xRUKZFBIj7ZQCHwjH+km5EiK9lLvqZ9rK+sCI
	bwowlJYF/nInEfLhpQoXRF5woWFABEkIS82JM57z8/Bx5qkdt+Q7dHVXyso1ucgfXqJEsKgWAih
	klJfT8tXBd8iEPd3Qy8rIEFr1mdlyOMmmlN7hW5bNHmk1WWj9na8nPtch8vRzl3/MjoKXitxxai
	y3QfP+QQlzibUIznZFCblWKpt3myMHQogO0mj8LyraOtrMSG8NO/idrzJh50pcZmzJAcw4kXSct
	310vkCHP1wCUSNvSoRBOIDrIp1OdrRhR6n6bDONvRMdjtGL8QHSrHP51OHStWu6E+roqczGgWVb
	cUYrQuFURvLWtH+ShPWM6jpWGAeIqrnejioLlOhaS4M3Tjteds0el0k7FOOSDTQifQDS82yHzXr
	8rYHHPAg81Ozai9kZfuh+V+++oif9arU6qVxIkK3MOilDI1v8m4=
X-Received: by 2002:a05:701a:6960:20b0:182:d0a8:d1a9 with SMTP id a92af1059eb24-1b8e11bc637mr819835c88.0.1797388470392;
        Tue, 15 Dec 2026 18:34:30 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm8044614c88.1.2026.12.15.18.34.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:34:29 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>,
	linux-api@vger.kernel.org
Subject: [RFC PATCH v3 2/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 18:34:27 -0800
Message-ID: <20261216023424.50214-6-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216023424.50214-4-miolini@gmail.com>
References: <20261216023424.50214-4-miolini@gmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5409; i=miolini@gmail.com; h=from:subject; bh=3exU/JFVjFj9ObVg/vCHB6Hlq3pVRmR4EEpVO7HrK64=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2Yo/Nj47YL6ShcFWe8Gebfd2XGR+O+thSEU/U9LMJ V0T1U6/O7OoYyILgxgXg6WYIktj6/y1+vc/e8eUuNnCzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqba hnqGRjoGOsYMXJwCMNWaIgz/CxW0uY8Gar4TtEi+XcFynPGUtdrmF0q/zhSXeQTOuSN3l+G/c91 h44f6aW/MLp3cr9qW1/LpeJ51hYGMps9F7lNTXy3nAAAiMFCl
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
phc2sys, or ADJ_TAI), fall back to CLOCK_MONOTONIC for all relative
durations:
- relative io_cqring_wait() timeouts (without IORING_ENTER_ABS_TIMER),
- min_wait (min_timeout) on an absolute CLOCK_TAI wait,
- relative IORING_OP_TIMEOUT / IORING_OP_LINK_TIMEOUT requests with
  IORING_TIMEOUT_TAI (without IORING_TIMEOUT_ABS).

Signed-off-by: Artem Andreenko <miolini@gmail.com>
---
 include/uapi/linux/io_uring.h |  5 ++++-
 io_uring/io_uring.h           |  2 ++
 io_uring/register.c           |  1 +
 io_uring/timeout.c            |  8 +++++++-
 io_uring/wait.c               | 21 ++++++++++++++++++++-
 5 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index 401b33422..2fc7812c2 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -393,7 +393,10 @@ struct io_uring_waitid_info {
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
index e4ee5d64c..b313faac5 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -590,6 +590,8 @@ static inline ktime_t io_get_time(clockid_t clockid)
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
index 9a98b996b..456f0a1d1 100644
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
@@ -454,7 +456,11 @@ static enum hrtimer_restart io_link_timeout_fn(struct hrtimer *timer)
 
 static clockid_t io_timeout_get_clock(struct io_timeout_data *data)
 {
-	return io_flags_to_clock(data->flags);
+	clockid_t clock = io_flags_to_clock(data->flags);
+
+	if (clock == CLOCK_TAI && !(data->flags & IORING_TIMEOUT_ABS))
+		return CLOCK_MONOTONIC;
+	return clock;
 }
 
 static int io_linked_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
diff --git a/io_uring/wait.c b/io_uring/wait.c
index 4b15bbf6a..8b4ff1c3e 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -111,6 +111,18 @@ static enum hrtimer_restart io_cqring_min_timer_wakeup(struct hrtimer *timer)
 			goto out_wake;
 	}
 
+	/*
+	 * If min_timeout used CLOCK_MONOTONIC on a CLOCK_TAI wait, we cannot
+	 * switch this timer's base via hrtimer_set_expires(). Wake up so
+	 * io_cqring_wait() re-arms iowq->timeout on CLOCK_TAI.
+	 */
+	if (iowq->clockid == CLOCK_TAI) {
+		iowq->min_timeout = 0;
+		iowq->cq_tail = iowq->cq_min_tail + 1;
+		wake_up_process(iowq->wq.private);
+		return HRTIMER_NORESTART;
+	}
+
 	/* any generated CQE posted past this time should wake us up */
 	iowq->cq_tail = iowq->cq_min_tail + 1;
 
@@ -136,7 +148,12 @@ static int io_cqring_schedule_timeout(struct io_wait_queue *iowq,
 	ktime_t timeout;
 
 	if (iowq->min_timeout) {
-		timeout = ktime_add_ns(iowq->min_timeout, start_time);
+		if (clock_id == CLOCK_TAI) {
+			timeout = ktime_add_ns(iowq->min_timeout, ktime_get());
+			clock_id = CLOCK_MONOTONIC;
+		} else {
+			timeout = ktime_add_ns(iowq->min_timeout, start_time);
+		}
 		hrtimer_setup_on_stack(&iowq->t, io_cqring_min_timer_wakeup, clock_id,
 				       mode);
 	} else {
@@ -234,6 +251,8 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
 	iowq.nr_timeouts = atomic_read(&ctx->cq_timeouts);
 	iowq.hit_timeout = 0;
 	iowq.clockid = READ_ONCE(ctx->clockid);
+	if (iowq.clockid == CLOCK_TAI && !(flags & IORING_ENTER_ABS_TIMER))
+		iowq.clockid = CLOCK_MONOTONIC;
 	iowq.min_timeout = ext_arg.min_time;
 	iowq.timeout = KTIME_MAX;
 	start_time = io_get_time(iowq.clockid);
-- 
2.54.0 (Apple Git-157)

