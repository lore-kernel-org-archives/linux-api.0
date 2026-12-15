Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332714;
	b=gN64ZvWSZPIKyFISnSAQgmJx/N58d0XhU49m+AnK8jaDM7VVb4kLrYTBQYPVBsB52fc6
	 ZPRKo5k+9WWpyG/Go/71fV8ZPDEavjx6+dKdTZsGARSuudLG0PaX9Z3nTandW88B8MvRx
	 NLnYgpL+y15O6JPWo1yHsZksorctADKgleJrCrfrlcpDm2Tg2QBoFziLfefNs0ec+v1bs
	 uO20wY3tffCft5Ay4JtrcEmSf60dm6edOkcFaUnR7syP6te8HsTL3XjMbIkgIK7OG/GX5
	 rZ16t+zZTyk6Z/WxLw9/IhvePvRAASstr7rdpTqHJWQnHok8pUuB4XV2IJwZvMiOH3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JZ5lirBehlH2Q4R1ZUFCTgwVmbvQZlhUfNyVaXsSnlg=;
	b=MuutAbBLgNLXhD39VqtWbrWZxZWcDqyCJT0nYvDRrPKmHA9vBeAS6CmfDtwowe5VEjV4
	 exhdfPeUYmwJfRHLO93VtP4Mqp+Poyo/S8GvkhS59zr5IuLHMIuFc79B4a7W/eoKaWUp3
	 NyhIGTR66CLrXe7hWTweQgX7p2FK/9S5mdykJq3c93RGHx8hmHutoTw0GPzJcFbrD3pej
	 o0tPJNGMsaid0HrarypeCxEbQUf8WWFVi2xlDNhuCvKnjetSnUhTzM4yUY4cMUy5xIC+A
	 OiB6Q0orX6R4EHiTxxrnSQnTvjwJ19Gqb6nlKvaxywNKkk2Oek1hH6KYhPrI5pJW9Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAJNBZGc;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C155D606A699
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 11:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C155D606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAJNBZGc
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso406798eec.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 03:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332713; x=1797937513; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZ5lirBehlH2Q4R1ZUFCTgwVmbvQZlhUfNyVaXsSnlg=;
        b=BAJNBZGctytOk0DYlxnJLg0jO3o77KrVjzwEWz7SkTe3K/tXPJSyzywM35uDbRnwrM
         qfinAK7s1iqfMVKeI1Q7hTTL0E6Gu3ifHHahVXJCYJ2wklnNyVlkOhc6gLD87EbUq+SZ
         tn3NhcMowvoC6wp7PCLTDv5WqVqlvjh/FKS5yu1Kc4m+f23pL2jKhi89L5zanGj0PKZM
         S8SQOMox5FQzz/FUvA/40MYFGuZB+oBCMYFCMTf1NmSSGsszN58c01F2HkLj2vMrYM6h
         qb7+aufqo6kK3ioQZjT/U+otTfqOKQpJnQ1uib6TEQFTLLLXOA9k1DoW13FD36parOsp
         B/TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332713; x=1797937513;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZ5lirBehlH2Q4R1ZUFCTgwVmbvQZlhUfNyVaXsSnlg=;
        b=pr3cT7EsTbh/s3xV9+4KozInj22buAEdIVKrnjoiKKfbPl+THqpg+0UgBLTPOZ7jbs
         u+3CG7l5FfDThdAFrH2DubAwdGoIbXSpDFDoHfeEDSKlc4TX+fUHZFywNd8V6rwqUrGf
         k7+wuOIFsb2IBu6sSh2hXr/4KaxuLjLCG1hk9wPgQ7PGGJGs82E8SBxy0+y6BOKnPZXF
         mh2HwU4HsWqGggTweFDvjYwu3GjbkMuSRMw6kM448Af+Lta/U/ZE1as0oVyOzoBnZinq
         Rp8gYq3l669WKH9S5/0UYNpdqjvq6nt7zJT7mlH1ebnXKaLnQkLtSmtYeE8fSRRzbNoS
         cbZw==
X-Forwarded-Encrypted: i=1; AL+hErGyN9l+ib5vYtHzPJauEYktqrPdokwMBHVG5e2Xl2G/GT9X62LDBmip1mg5yyQwidftrjz9MhP45Ic=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZcKiJhH5KHMOxzSsX0ZnplyZU4aa5PDa8ay6b5XyGl58iBeU3
	eYEO4VoKfCzqeZx7I3RZN2RBCJzu++aRsBr0qRdxg5Uzp6/9D7/LWvNp8hP/2VZzx743Yvsk/34
	=
X-Gm-Gg: AZFdTZfG1AP7AXPqrU3+fOI/ogA73Wx1Z/kAK4UyG8HMwwmaiLg3vghNZa4GW2A5LhU
	n0Hm3LmjuPizTR78AKP0UldXkZLJOfhWoVh5Jx4Mq3DP8nfyqp8I+8CPr9EbihRCl9q2LsJif2L
	uQ+2sx9ureXVrster6AQYihYgWVZkDEMzATydIT4+ahmchLhXkiKevYmtM2sm5JnIdSyQZb42nL
	l9L9AJfY3NpqBy9nJXuMVlu8lbYgh1v5T3qIP+H+l0Jb6f5hbT1KE6HsloHahlFu4mqBkdpdhgq
	Ju2nD9CwS5kpjge1TlJa+JGG2HwBZPMIV3tvoFekQKKF3Mkk+dx0GDUkoOwEGvheZ2brThG33JM
	4SjCwg4U6/Z1CrewuF1iGYf6L2gHhRgurc1ikkPCpxebvasm1TIOaeRHve6TiSX41cgtYH6kJ7z
	fxXlJVuktXFRNAM1051d1heM+bdvCuO9WrsRNBH9BJUEzghIkpL/KUB8uoOFvkjn6gN06z52pUp
	CQa0ycb4f9pjOR8bJ7N44V4Nk6sZ3av6Fw5HqcH4D3OCplT69JVomPBCY4iso3vvO/vG+sB9BgN
	WSav1rSkeS9AEv4dP1XVw5l0bOTaCp2yAKn5gzQdSDX+pd6VxGi2VggceQmmXN5M
X-Received: by 2002:a05:701a:cc95:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1b75dfec007mr5572593c88.9.1797332712746;
        Tue, 15 Dec 2026 03:05:12 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:12 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Tue, 15 Dec 2026 03:03:58 -0800
Subject: [RFC PATCH 3/3] io_uring/net: allow filtering on BIND address
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

BIND can bind a socket to an arbitrary local address, which is invisible
to the BPF filter context today. Expose the bound address using the
shared sockaddr layout, matching CONNECT.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 include/uapi/linux/io_uring/bpf_filter.h | 2 ++
 io_uring/net.c                           | 8 ++++++++
 io_uring/net.h                           | 6 ++++++
 io_uring/opdef.c                         | 2 ++
 4 files changed, 18 insertions(+)

diff --git a/include/uapi/linux/io_uring/bpf_filter.h b/include/uapi/linux/io_uring/bpf_filter.h
index 875ae1c36..a9920071c 100644
--- a/include/uapi/linux/io_uring/bpf_filter.h
+++ b/include/uapi/linux/io_uring/bpf_filter.h
@@ -54,6 +54,8 @@ struct io_uring_bpf_ctx {
 		 * socket's already connected peer.
 		 */
 		struct io_uring_bpf_sockaddr sendmsg;
+		/* BIND local address */
+		struct io_uring_bpf_sockaddr bind;
 	};
 };
 
diff --git a/io_uring/net.c b/io_uring/net.c
index 2c027708c..1c59c7435 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1818,6 +1818,14 @@ void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req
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
index 7a002cda2..c754d19fd 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -48,6 +48,7 @@ int io_socket(struct io_kiocb *req, unsigned int issue_flags);
 void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 
 int io_connect_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_connect(struct io_kiocb *req, unsigned int issue_flags);
@@ -82,4 +83,9 @@ static inline void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx,
 {
 }
 
+static inline void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx,
+					struct io_kiocb *req)
+{
+}
+
 #endif
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index ec91ce716..e9d84fc82 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -507,9 +507,11 @@ const struct io_issue_def io_issue_defs[] = {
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

