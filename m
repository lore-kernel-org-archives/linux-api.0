Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768853;
	b=WX4pX9ZEvsVfHbkTfWT60R4lsh9gPjHW/wU0ctPKM0I7+RCDsFPku0kFDruCU51pzJ0e
	 oaJreJYVkhcoEQ33Exn+QClA8i85OeDb1nKDUvjMARiUubPsYQw1vOg1hAc+X/jKz4d7U
	 cybn4lKSma8HfuFuhfnYw4k/PVQOI1FLK5klIVWeGnABk9iCUMD99p5v3EZqd+A2c+cV8
	 iFdUGBSsz/bLpC0jQML0PtMu8ZiKmrhMlZ8cjhW1+ILtddyC0n+bVIeG9SWE7I9RENO9x
	 EyWUwlTV482nKkXXu4D1Nj4ZjqeIgEJGJ6YyCoF+T+i8kY0jTONOLK4c5K6uoSu6N+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Message-Id:In-Reply-To:References;
	bh=J2ABCJAcgHJL4UgeSj9s2Xeuzj8iO1YIgvy+qQdsefg=;
	b=OXZPJ4/fRw6ULr3Ab0DIIoFOzNb6A9IZqE4GcMOTQb0RrKl3AXPoRsEmmYr9jI6dcuXL
	 oceHw0zNwr3IFuBtPIkqhONZpUfAPs9Jyyf8l3ZaQ2ZJ5RaiEgrPudxCAiwIlehlitkro
	 WJ3R54nZiusLlzNQksA7xls2mw979Pib9kcUZgEUobL6RvuGPUjCVIfublth2Z5dMNfa4
	 OLbIRQWXXifjqlOSNGf2B4pjv5+SOMPz9Kb0MMxs441wRs4TaggWJpJbfpRmXKIUUP03e
	 mhEthekrNh1zA8OPsv4+ASl4Do++tDWO3S2yc3PivvqbfutB7w4CYhJAtppJPjNViCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7nLCveb;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FA0606A31A
	for <linux-api@vger.kernel.org>; Sun, 20 Dec 2026 12:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63FA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7nLCveb
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f53ed6114dso12659355ad.1
        for <linux-api@vger.kernel.org>; Sun, 20 Dec 2026 04:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768852; x=1798373652; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=J2ABCJAcgHJL4UgeSj9s2Xeuzj8iO1YIgvy+qQdsefg=;
        b=M7nLCvebbaOTENZZ8qxvQbU78GP0Ht8x1W6D6nSOX9xd40ppek6IrEbHUINqa0d0KL
         l4Tt0Ey4SwANah19K3t+PtluKtVG+ojgfi8kCECwdTt6nn5wNT8qcXFJ8Iey9O8+2Dep
         xVt70RsxtBai4Cm13q3U77vN3ib7UbtVWJZMHBqFe+eMwv8e44RCy/SxUe2rCu7FY6ce
         PX+NNyEvZtOI6tc0aZElfadPZJxXRjo4V0o0f80GEGddCJ+1+y61aQoIedzuLVSlaMV9
         Why8TCfjHZ+tuA+UZPC6x9lYMs40MkIYSRd83uCLy1qJ0Y7vkZiIZAUiyHXu+416dw/T
         pH2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768852; x=1798373652;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J2ABCJAcgHJL4UgeSj9s2Xeuzj8iO1YIgvy+qQdsefg=;
        b=ojBm9K3V/xIQsiR5GBM95qx9bpb/c8at849gxtQaNsaeIne55k+c08PMbqQPAtiChq
         EU0h2Z10kv8RRXrmDidtSCC7lfcmzcyM57yJJWw4Yk39MABS3l77kJcn1ow9yQqB5hiU
         gIdhCWv22yzH5Uy+qta7T7+4Er9+UMbzHVkSoVHLqWqQViDjw065YXUYPaJTvmkjIBJH
         XhTaVGq5tlrSPwvM70qEF1ynF0OL42F7SnXpfqeupxUwo7kctmZ2GV1tLNeBGa+P7Wsu
         FO8XdRUNC3iQ2sQ2BRvbNYjd9Uah8XPi0/C5n+9Kx9XWvLZea9mmOBN0Pq88ODtRzJOx
         RNYQ==
X-Forwarded-Encrypted: i=1; AL+hErH8HOjps6zcTqe+dUoVEJXHGfOjO3JShDQHGJ01BC0l745DLvXDLZeF6N+9Wsb0O9eQUVplXT4qnFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uED8o/9qZ8RHva8T7Z8Ub2/uuUXgybJyLMoo82eQgaSt8VKbyeM
	huBuMsUt81XvHzJx5MSo0z0TldNYLYEYUkXANrfFTtfb87MBZei65ZcM+5tT1wYAek5C+rXs
X-Gm-Gg: AZFdTZfnLzWrjSKWVbr7S4sPJfLjfz9YZMojEvnW0gG0Eynlw+grhinKrKapsJeL+p8
	WiSg3zTFyLf1VBaS2v0HH4JjzwTyY9VZdU5rEa4Cb2WynFbzdkErJ9qSvWg62WhvVi5zw9uLLIb
	27ft5IE7XhsCPjkDVnpK+9pHdiVkSLIEq01rZcDbCApqB5U8leVxNuoXgPVaW3mvJAHuGecHu6U
	6q/npV9cgtk1IGjRZD7jF+aJzVi4jt1eHyWnEj8Cvg42GJPfqdRhLvVVQPyPKZ/8X4Ty9MHUblA
	FD8uQ2RE7FKxp7hN/4Rk799WyQaiJD+WxkyDMi6UREaTLAOa1f1rku3dP0qyT8m04ouJHM6Z9Nw
	epnlf1HuH8paQOHvJLcGSp/NYknZA869TLCUy9vTRr1g805Rw3T2b6jv7njihjhFwvV/Gnchc1Q
	j2D66z9tGeuyPK1Uvt88hLcTQ0WUjPOh56KdplYlDOUA5/fXlZJUReOuBJb5P+SksP01zso3VNT
	XcTcXwoZn+JodeV5fsOlK9Sh2FydLXnts/qcK2e/DwuwuDfVgwoUZGn8Juq7cPR0yCq5QTVfkcR
	3IrPqMIqSN61cjEWso217ST4fysir3QrhazhsbVx89dbPv+HVXKx9e79qY0EyJZJCkuLREfqZf1
	r6dFCdC1+YRzBkMAmqJ6yTeRnyBgUYm75HkkYgl1sSuvebCnks4RQwq+Qoj8FczK9a3S0
X-Received: by 2002:a17:903:38cc:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f58cfe12f0mr29151865ad.69.1797768851761;
        Sun, 20 Dec 2026 04:14:11 -0800 (PST)
Received: from [127.0.1.1] (2001-b030-a81d-0a00-0000-0000-0082-0318.hinet-ip6.hinet.net. [2001:b030:a81d:a00::82:318])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7afsm24724275ad.35.2026.12.20.04.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:14:11 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Sun, 20 Dec 2026 04:13:26 -0800
Subject: [RFC PATCH v3 2/2] io_uring/net: allow filtering on BIND address
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>,
    Pavel Begunkov <asml.silence@gmail.com>,
    linux-api@vger.kernel.org,
    Christian Brauner <brauner@kernel.org>,
    bpf@vger.kernel.org,
    Shouvik Kar <auxcorelabs@gmail.com>
Message-Id: <179776880694.62062.3630424857958159179@gmail.com>
In-Reply-To: <179776880693.62062.447167484027149051@gmail.com>
References: <179776880693.62062.447167484027149051@gmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list

BIND keeps the local sockaddr in req->async_data. Populate the shared
request-only sockaddr filter context for it.

The context describes the supplied sockaddr family, ADDR_PRESENT and
addr_len; port/address are parsed only for AF_INET/AF_INET6 when the
length covers the layout. BIND has no valid address-less form:
requests with ADDR_PRESENT clear should be rejected, and AF_UNSPEC
with ADDR_PRESENT set must still be rejected as an unknown family
rather than reading zero port/address as a wildcard.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 io_uring/net.c   | 8 ++++++++
 io_uring/net.h   | 6 ++++++
 io_uring/opdef.c | 2 ++
 3 files changed, 16 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 9eda136b6..0c515c56c 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1855,6 +1855,14 @@ void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
 				     iomsg->msg.msg_namelen);
 }
 
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
+	struct sockaddr_storage *ss = req->async_data;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->bind, ss, bind->addr_len);
+}
+
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_socket *sock = io_kiocb_to_cmd(req, struct io_socket);
diff --git a/io_uring/net.h b/io_uring/net.h
index 5e9527109..4da751388 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -48,6 +48,7 @@ int io_socket(struct io_kiocb *req, unsigned int issue_flags);
 void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 
 int io_connect_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_connect(struct io_kiocb *req, unsigned int issue_flags);
@@ -82,4 +83,9 @@ static inline void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx,
 {
 }
 
+static inline void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx,
+					struct io_kiocb *req)
+{
+}
+
 #endif
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index 0d0bcda56..99650b4d8 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -511,9 +511,11 @@ const struct io_issue_def io_issue_defs[] = {
 	[IORING_OP_BIND] = {
 #if defined(CONFIG_NET)
 		.needs_file		= 1,
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, bind),
 		.prep			= io_bind_prep,
 		.issue			= io_bind,
 		.async_size		= sizeof(struct sockaddr_storage),
+		.filter_populate	= io_bind_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif
-- 
2.56.1

