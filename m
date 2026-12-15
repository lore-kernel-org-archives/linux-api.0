Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332706;
	b=Q6zvka96LR5+Pht+fhjMicY2X0oeAyZxuLxgE1czCZOpRQhbhFzBnZALtF0NQSQC8wiM
	 96W5CfdN6lAt3wmSVNk6I0QBb2IGpse3TcBOJncn+UunGmb0yEKHd5g3bKkhS+OsF4rPO
	 M+MggM6HBfDSPY/h2ZWup1T5k9+kSf1jevn9Mt+yx9nyKq/lqr2QXftQGguBFiSLVcik3
	 zd1qezeaeV0pWFoOC+sQTjnufkx3rtD54wKtyrP4Ym7qCTCYb+Thrk5B7N33VK2eS3beZ
	 NsJpruPSlIYEhHK7gZ817/vYeZxwrhp5WBhkfi9F9lNepaTCZ60lsLWQl/KkzlC1YwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ieHEY/+toUBbcYyQg5Ry7lePKruFj8JWdLqQztWvx44=;
	b=rx7vNikNsCXJBs2DOScidQGWtFKhS7FCM8ZQ2PA4ftJ2nnkZ91+siOSKtU+6JkaZeiGv
	 PHs3isX7XyoJRTCXXe+8wajvMl93B79+9T4RayCX1q/UNQ13EXcvjQITOl5sMP/dSkiJP
	 Nzu+YS2SVNnOtDnaOwhcXYzFSHQTv6QpGOxKbYl/O0g6tL9gkn+wdUXIHoiiC8di6rexU
	 QpcjgCnYTiIty3xfRcVYibD/PdEUG/uyy3eq2yms9uc0pNbB6zKAxem9Zj8ySs0mmbgrP
	 rMKoCug2v8T+kJH/eTozeO6pt21yzWRZc3nz25mDnlGrirBh99bK8YJfEYmGhG955EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RoF8M/yg";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E272C606A322
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 11:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E272C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoF8M/yg
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-386e226acaaso67756eec.0
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 03:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332705; x=1797937505; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ieHEY/+toUBbcYyQg5Ry7lePKruFj8JWdLqQztWvx44=;
        b=RoF8M/ygnzV711X2CuScMh2cGQ5fbLJ3KCarlXVgtzLYi5sqMAxmvF2RMY/6iscJIt
         xI+y3FpwotPbhOP3LXOlYhKM9AXHrq+V0Blzv/7xjOQbwMH1UzzVx/41m2B09OFGwQ+w
         5OIgI+JiY5aFqlDR899zOhuHlaP9u7lxx7UPm0Daj/nh6uf4TmkIhIqxSQM4UYaSsUoU
         yjwro67FVEE8sLOsadsvlr4hbBd0x9k6VgnOJ0nJ6p3Yz8ywGa6bMw0wNRvJ4r87GWYr
         +PzpcgMLK3zY8SmilMiepzGDS01QfSQwzXh8jWbyIdMYE+ySa2nkK80CRZ5+SM6APSfP
         MrRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332705; x=1797937505;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ieHEY/+toUBbcYyQg5Ry7lePKruFj8JWdLqQztWvx44=;
        b=v+ARYbTJn5j1hY0ga1AphqbLH9lHXbkqg5i28X+IAVyiT4ctoePuNYSa6Y6sBdcQqC
         VfK7GuuQbsKV/Pn0wKsqfPipDdvXmzsoXxcofD6zpm9DqLYzVInE/EjVZXyhPt+4qXxZ
         UxsRqg1NtMMISP/M98oU40jDROHFuZiPt8rltrnLr++JQBBqEOGA73NPAXrs+cDIgQHK
         0K7z43me2vA7rEEcnk5lpjduMSvf/FLMvD9dvw0glRXxnGqdqu/T52jflm4hyDyEJKac
         BfcH0v6oqKx3Zm20JEAVkWIpinRO9kbnaoOkhz40ynea4jZbSo0dSgBFwOp9m8lGDBlN
         tKPw==
X-Forwarded-Encrypted: i=1; AL+hErEbF0htjACLuq/vetFkxAP/S9lpCrvCiNSEAd7E7LCL6UeH/q8ngQxBDGZWnO5yl71j5WcmFssR2r4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTA/SBwtobvPHnJR81/FqQ7WS8dYtG1pyjCvSmmPczd7/ZYV7z
	vK6GLYNAq/TOP778rmdEqTiK/eCLBoLkDM4mTzwX1XlVj11s4cdYtgTisoiScA65X7DqkPLHa1Y
	=
X-Gm-Gg: AZFdTZdpm0HORxjnanGZtZQgxpP25tegfvWlmph5BasK6j2c0HmSUA4tMcBIar/O6ri
	2LqtlGSSzsLcKfbxx+PRqHCPgsGo8RoPTaU1qhzVQyJuWuuY7DN19b07fq1ktSR5igC0MKM5eQC
	DP0phG6nhuRLXFS0jzTWwApTeVrde87R+VfYqWO82UpUy0hxjrI0EkPI1hyMxrRz4iWXumk9fM2
	QC09Osd5SIG0BZPb/A6WJTWBxhXJSZorcHlMh2dmzzVQtre/Jvrs3M4f/QlHnVZyNhSy7r+BL9O
	Ay6QV7kc5Dz0vKYCC0Knqxj6mztCH2hrC5PqPVEXNenEEAURi1+J6IzwwUaK1g0Bo6H89YZYIHg
	C3jAYyKDylIBU8WKt3qkN0f42TGtvnLCPnOkp+pkwliCa7xnk6LLJE+8gmiMcOp+hGEXLrKy2FR
	U36gsA3F4MSjmxg/phKOeUEPn5bg6ORW4LsJ4Ra5QYgjEz5tfgJUHAgiDTuRwrl+7XHC4MOxmRk
	KuSpjtxopYfhea1qujWIwewdXt2J5bwRz8v0oJ6zaH2JdrwKQn4Z70BsnrTfqiYOxj0Sy9pN2CX
	57yO5yb7U+T3kLMhceAE4CCSxh7htYBIIafJM6WkCTy6OF4IPYk5vBtbzrXbN+GG8JpVSbSzX+w
	eYDlXpD/OIg==
X-Received: by 2002:a05:701b:451a:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1b6251909a8mr7169711c88.6.1797332704903;
        Tue, 15 Dec 2026 03:05:04 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:04 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Tue, 15 Dec 2026 03:03:56 -0800
Subject: [RFC PATCH 1/3] io_uring/net: add shared sockaddr filter context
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
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-1-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

Factor the CONNECT filter context into struct io_uring_bpf_sockaddr and
move the population logic into a helper, so that other sockaddr based
opcodes can reuse the same layout. The layout and size of
struct io_uring_bpf_ctx are unchanged.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 include/uapi/linux/io_uring/bpf_filter.h | 37 +++++++++++++++++--------------
 io_uring/net.c                           | 38 ++++++++++++++++++--------------
 2 files changed, 43 insertions(+), 32 deletions(-)

diff --git a/include/uapi/linux/io_uring/bpf_filter.h b/include/uapi/linux/io_uring/bpf_filter.h
index ce7d78ab1..913c3bd9b 100644
--- a/include/uapi/linux/io_uring/bpf_filter.h
+++ b/include/uapi/linux/io_uring/bpf_filter.h
@@ -7,6 +7,25 @@
 
 #include <linux/types.h>
 
+/*
+ * Shared sockaddr context for opcodes that pass a sockaddr to the kernel.
+ *
+ * Fields are populated only when the supplied address length covers them;
+ * unpopulated fields are zero from the caller-side memset in
+ * io_uring_populate_bpf_ctx(). port and v4_addr are network byte order.
+ * Filters may only issue BPF_LD|BPF_W|BPF_ABS at 4-byte aligned offsets;
+ * load + mask for sub-word fields.
+ */
+struct io_uring_bpf_sockaddr {
+	__u32	family;	/* sa_family_t zero-extended */
+	__be16	port;
+	__u8	pad[2];
+	union {
+		__be32	v4_addr;
+		__u8	v6_addr[16];
+	};
+};
+
 /*
  * Struct passed to filters.
  */
@@ -27,22 +46,8 @@ struct io_uring_bpf_ctx {
 			__u64	mode;
 			__u64	resolve;
 		} open;
-		/*
-		 * For CONNECT: fields are populated only when addr_len covers
-		 * them; unpopulated fields are zero from the caller-side memset
-		 * in io_uring_populate_bpf_ctx(). port and v4_addr are network
-		 * byte order. Filters may only issue BPF_LD|BPF_W|BPF_ABS at
-		 * 4-byte aligned offsets; load + mask for sub-word fields.
-		 */
-		struct {
-			__u32	family;	/* sa_family_t zero-extended */
-			__be16	port;
-			__u8	pad[2];
-			union {
-				__be32	v4_addr;
-				__u8	v6_addr[16];
-			};
-		} connect;
+		/* CONNECT destination address */
+		struct io_uring_bpf_sockaddr connect;
 	};
 };
 
diff --git a/io_uring/net.c b/io_uring/net.c
index b0d508b77..a567ae42e 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1756,39 +1756,37 @@ void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
 	bctx->socket.protocol = sock->protocol;
 }
 
-void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+static void io_populate_sockaddr_bpf_ctx(struct io_uring_bpf_sockaddr *sctx,
+					 const struct sockaddr_storage *ss,
+					 int addr_len)
 {
-	struct io_connect *conn = io_kiocb_to_cmd(req, struct io_connect);
-	struct sockaddr_storage *ss = req->async_data;
-
 	/*
-	 * move_addr_to_kernel() skips the copy for addr_len == 0, so
-	 * iomsg->addr may hold stale data from a prior CONNECT. Bail
-	 * unless addr_len covers the family discriminator.
+	 * move_addr_to_kernel() skips the copy for addr_len == 0, so async
+	 * data may hold stale contents. Only expose fields covered by the
+	 * supplied length; the caller zeroes the rest of the context.
 	 */
-	if (conn->addr_len < (int)sizeof(sa_family_t))
+	if (addr_len < (int)sizeof(sa_family_t))
 		return;
 
-	bctx->connect.family = ss->ss_family;
+	sctx->family = ss->ss_family;
 	switch (ss->ss_family) {
 	case AF_INET: {
 		struct sockaddr_in *sin = (struct sockaddr_in *)ss;
 
-		if (conn->addr_len < (int)sizeof(*sin))
+		if (addr_len < (int)sizeof(*sin))
 			break;
-		bctx->connect.port = sin->sin_port;
-		bctx->connect.v4_addr = sin->sin_addr.s_addr;
+		sctx->port = sin->sin_port;
+		sctx->v4_addr = sin->sin_addr.s_addr;
 		break;
 	}
 	case AF_INET6: {
 		struct sockaddr_in6 *sin6 = (struct sockaddr_in6 *)ss;
 
 		/* The IPv6 stack accepts SIN6_LEN_RFC2133; port and addr are in it. */
-		if (conn->addr_len < SIN6_LEN_RFC2133)
+		if (addr_len < SIN6_LEN_RFC2133)
 			break;
-		bctx->connect.port = sin6->sin6_port;
-		memcpy(bctx->connect.v6_addr, &sin6->sin6_addr,
-		       sizeof(bctx->connect.v6_addr));
+		sctx->port = sin6->sin6_port;
+		memcpy(sctx->v6_addr, &sin6->sin6_addr, sizeof(sctx->v6_addr));
 		break;
 	}
 	default:
@@ -1797,6 +1795,14 @@ void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req
 	}
 }
 
+void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_connect *conn = io_kiocb_to_cmd(req, struct io_connect);
+	struct sockaddr_storage *ss = req->async_data;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->connect, ss, conn->addr_len);
+}
+
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_socket *sock = io_kiocb_to_cmd(req, struct io_socket);

-- 
2.56.1

