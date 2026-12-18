Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592829;
	b=0bu8KOmFrrWazPVMkHVZNhKer1cF71hDU+331NJ2nTyhcbhd4ZE8rTYL0RqAm8ofkrA7
	 6FiQgu/A2PlG2Im2UUzAbuZoL693D/UvH3CqpRBWXoRJxh4meUFLxSqdhNEDm+NXsimIU
	 o5yqMLZHIW2NatAVDyNDXbPKNRFihxb0OY+buq94JJCyF6FpFBePDjW/hLfamabOg88mI
	 OsK+3W27zA4RBk+iEybku9iUloDUoIq4OnRaLRQMDtS4OUepQzlGFL3G/YdHIsD9wKBUy
	 uimC+7kIvRBuaTSH0i8hg3hmQvxz8/Oiy2LbAd+eRlNq/B2SfSVyiR5LdAB6dTCAQgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fQhpSu06nFt4w4+h5JeeYB6pKWeV+PPOmhQmwAgSEu8=;
	b=FziaRwbVFHASYGSjJNh10YQOkijrpg3HNYpGEldMn3+zmb8jlfLk3PXOYR0GH3NAlAih
	 YoQuAmmNu7j+gJqMQVew4iOtJp5N90aPOPR3ohV5sByNbtA4zo8cNCoNqq1rg4fVrGJeG
	 dELQ+HJK1BD9X2hHh5jbZy9NmSYJjpkyxjdY2auM4iJgZd2a7Et04DXfHJ7/WXp0Bm3H7
	 lAKyVC8ZcJhFCNOogTAYEqzWwpFHdADu9z7uXimonIhv9iPlTs913Jjvt+OcY5bu8r8bF
	 OfzE5nEl43FDBAGnxTcL8syU2a9hNqBpl00JbBIO45Tv0Qrh+keY5mlC0esprSlw9nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="job/R6BZ";
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDCB606A32D
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 11:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDCB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=job/R6BZ
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso1421335c88.1
        for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 03:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592828; x=1798197628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fQhpSu06nFt4w4+h5JeeYB6pKWeV+PPOmhQmwAgSEu8=;
        b=job/R6BZk2OLwuc3XLZWU8bVs8WvcHb5hyoK41D24s3Z2ue7Q8N9bkJgLHr+Fr0ezx
         rz7v6LFJuJAHTjUUMrmDr16oSYjm3F9TmEEzJBaBN/UGCjYQYXuVOIqSN2siwDm+teeV
         O47bt6NwWr6RtTBOI+vK3GLgyWw4mZ59IvoW27VpX79ziNbSCKs04EZbOvN9Ie8JhEgO
         oZUsDwUxW268mi9sdpW11YjQVE9NUYrLhYP17n8y5OIM7ZcWC+jUIp2DpHpTc0eOr8YB
         TILOg63n74V1E6zFTl9eFKp1V67FKsCH4NO+anNUJOangQjaE75WY/GZp3zqUZP2+baR
         TJ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592828; x=1798197628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQhpSu06nFt4w4+h5JeeYB6pKWeV+PPOmhQmwAgSEu8=;
        b=v9czrZg8FLlL/b2A4uN3gpyyIQfYmX/R0Fn5YffK/fAOPeAwYiUWX3Pj+wMmGXTSEL
         t5iJ/pWK5c/vTFgPBRI7GUg5UsjOQywjI7l/rTTn2VHBtk7TK7tNk0K9mgPO7ycLOAWG
         xyOCEj+JfWXfX2WdoxD/IiQMesouR+my2HqRO6GkDrAXysUxdM4fXEpUmx610ojia2Pd
         u8DQYhChR3NANohNbxTE1v3cbxRYPYA1LzayBBElZru57MIqgRNaPBExhDRtBz3HJ0ht
         OkKayA6NWuBtvpbPYGbj98udX+T6lMJMfK4DsO4Trt/4q4LAHZY9eWH+r1znn1Z5agAB
         EwXA==
X-Forwarded-Encrypted: i=1; AL+hErEWtS5a6EYfzoyIpVyGxSYj38Cnh9zSeV3ywE4ECP0ayXjY7x/mC7HtnwkpAKflJoPGCg3y4YqzNs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF40NcoayfL4+Rzk6kBAkZJ0Sw1xTxOUrxWyvhZOLNmLiUp++Yx
	91mZwcnAHw+qfaWgC1mzh2VXvt/QrD2+M0TgCi+KOp6lUkXfcyGdvYij
X-Gm-Gg: AZFdTZff2wvJvODOpO3WPSLsZqwYIviBG0i4d9+jg+U2VssIHd8cbudER3zipQiBQWe
	VpBi89SKas8HnCQQuusmrfjUUexm13ncQh6ciZPo5sV6LntuHNhLa3nMBceBI33KfxL5wCJIAiI
	k8oeR2RAcxapi9Dq1dO5L7mjJ2fwiN9ng2HwergzUl3y1iZq8BoEJ7hLLUEGE5xNqrcf+2wEr8/
	32zNdytDIjUtOYnA3S1kxW7d6qwF3v/47yspRFb3ghb8//1ZGW6R+5ZVf8uf4idvqYvJuFQtPuM
	5DZGMAPRIxHfmxzg0uPNyPm6Lesx6ZUigYDuJTGwiJEK88PF0wzwTEmgqh+WeCGAosxKaiK2O3V
	s0xPfoljXNRm8ggPqQBPc0SzX1adwmxHrETCcQM+EcuRX5RR/y54U3AZsbggyCcTNN5R1RzN5iS
	b34hSKQvZtPuKlehSf6+X1BMxmexOPXpQIGpLVkAkiCtXXfHIWguM8N67T2JuRlhGmfzmY4j6kp
	VMszIRdy1mMPWXKQ5woIFA+Z6KfUC2bC4IyELwH1InU9p3WtJWK6aAEjiWcyFJ+17uBjzsDGuFv
	FSBg+ZoJ3rI/8K8SVIM04UNW+UKF0aLIiETUG2CCzqcc2EH/Kw/O9oZNV2PgSjCgEQsGlUeKQ/c
	YIQ+eHXnitw==
X-Received: by 2002:a05:7300:6dac:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38a72598f99mr6853631eec.8.1797592827919;
        Fri, 18 Dec 2026 03:20:27 -0800 (PST)
Received: from [127.0.1.1] ([108.181.5.105])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm25164677c88.9.2026.12.18.03.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:20:27 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Fri, 18 Dec 2026 03:11:15 -0800
Subject: [RFC PATCH v2 1/2] io_uring/net: add send sockaddr filter context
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
Message-Id: <20261218-b4-io-uring-sendmsg-bind-v2-1-8846c0e6e83c@gmail.com>
References: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

Add BPF filter context for the destination address of all four send
opcodes: SEND, SEND_ZC, SENDMSG and SENDMSG_ZC. They all keep an
optional destination sockaddr in io_async_msghdr, either from msg_name
or from sqe->addr2/addr_len.

The new struct io_uring_bpf_sockaddr carries the effective socket family
used to interpret the port and address fields, an address-present flag
and the supplied address length. This lets filters tell an omitted
destination from an explicit AF_UNSPEC sockaddr, and prevents a caller
from hiding the real destination behind a different sockaddr family
value on raw sockets or IPv4 UDP with AF_UNSPEC.

struct io_uring_bpf_ctx layout and size are unchanged.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 include/uapi/linux/io_uring/bpf_filter.h |  39 ++++++++++
 io_uring/net.c                           | 123 +++++++++++++++++++++++++++++++
 io_uring/net.h                           |   6 ++
 io_uring/opdef.c                         |   8 ++
 4 files changed, 176 insertions(+)

diff --git a/include/uapi/linux/io_uring/bpf_filter.h b/include/uapi/linux/io_uring/bpf_filter.h
index ce7d78ab1..e73ba4d3f 100644
--- a/include/uapi/linux/io_uring/bpf_filter.h
+++ b/include/uapi/linux/io_uring/bpf_filter.h
@@ -7,6 +7,41 @@
 
 #include <linux/types.h>
 
+/*
+ * Extended sockaddr context used by opcodes that pass a sockaddr to the
+ * kernel (SEND, SEND_ZC, SENDMSG, SENDMSG_ZC and BIND).
+ *
+ * family is the address family of the socket, i.e. the family used to
+ * interpret the port and address fields. It can differ from the family
+ * in the user-supplied sockaddr (for example AF_UNSPEC on IPv4 UDP or
+ * raw sockets), so filters must not rely on the sockaddr family alone.
+ *
+ * flags is a bitmask of IO_URING_BPF_SOCKADDR_F_* values. If
+ * IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT is set, the request carried an
+ * address and addr_len is its length (clamped to 255). If it is not set,
+ * no destination/local address was provided (e.g. SENDMSG without
+ * msg_name) and family, port and address are zero.
+ *
+ * port and address fields are populated only when addr_len covers them;
+ * unpopulated fields are zero. port and v4_addr are network byte order.
+ * Filters may only issue BPF_LD|BPF_W|BPF_ABS at 4-byte aligned offsets;
+ * load + mask for sub-word fields.
+ */
+struct io_uring_bpf_sockaddr {
+	__u32	family;
+	__be16	port;
+	__u8	flags;
+	__u8	addr_len;
+	union {
+		__be32	v4_addr;
+		__u8	v6_addr[16];
+	};
+};
+
+enum {
+	IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT	= 1 << 0,
+};
+
 /*
  * Struct passed to filters.
  */
@@ -43,6 +78,10 @@ struct io_uring_bpf_ctx {
 				__u8	v6_addr[16];
 			};
 		} connect;
+		/* SEND/SEND_ZC/SENDMSG/SENDMSG_ZC destination address */
+		struct io_uring_bpf_sockaddr send;
+		/* BIND local address */
+		struct io_uring_bpf_sockaddr bind;
 	};
 };
 
diff --git a/io_uring/net.c b/io_uring/net.c
index b0d508b77..bac11857d 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1797,6 +1797,129 @@ void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req
 	}
 }
 
+static u16 io_sockaddr_bpf_family(struct io_kiocb *req, u16 *sock_type)
+{
+	struct socket *sock;
+	struct file *file;
+	u16 family = 0;
+
+	*sock_type = 0;
+	if (req->flags & REQ_F_FIXED_FILE) {
+		struct io_rsrc_node *node;
+
+		node = io_rsrc_node_lookup(&req->ctx->file_table.data,
+					   req->cqe.fd);
+		if (!node)
+			return 0;
+		file = io_slot_file(node);
+		if (!file)
+			return 0;
+		sock = sock_from_file(file);
+		if (sock && sock->sk) {
+			*sock_type = READ_ONCE(sock->sk->sk_type);
+			family = READ_ONCE(sock->sk->sk_family);
+		}
+		return family;
+	}
+
+	file = fget(req->cqe.fd);
+	if (!file)
+		return 0;
+	sock = sock_from_file(file);
+	if (sock && sock->sk) {
+		*sock_type = READ_ONCE(sock->sk->sk_type);
+		family = READ_ONCE(sock->sk->sk_family);
+	}
+	fput(file);
+	return family;
+}
+
+static void io_populate_sockaddr_bpf_ctx(struct io_uring_bpf_sockaddr *sctx,
+					 struct io_kiocb *req,
+					 const struct sockaddr_storage *ss,
+					 int addr_len, bool is_bind)
+{
+	u16 sock_family, sock_type, addr_family = 0, family;
+	u8 flags = 0;
+
+	if (addr_len <= 0)
+		return;
+	if (addr_len > 255)
+		addr_len = 255;
+
+	sock_family = io_sockaddr_bpf_family(req, &sock_type);
+	if (addr_len >= (int)sizeof(sa_family_t)) {
+		addr_family = ss->ss_family;
+		flags = IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT;
+	}
+
+	if (is_bind) {
+		family = sock_family ? sock_family : addr_family;
+	} else if (sock_family == AF_INET) {
+		family = AF_INET;
+	} else if (sock_family == AF_INET6) {
+		switch (addr_family) {
+		case AF_INET:
+			/* Dual-stack IPv6 sockets can send to IPv4 sockaddrs. */
+			family = AF_INET;
+			break;
+		case AF_INET6:
+			family = AF_INET6;
+			break;
+		case AF_UNSPEC:
+			/*
+			 * UDPv6 treats AF_UNSPEC as no destination (uses the
+			 * connected peer), while rawv6 uses the sockaddr.
+			 */
+			if (sock_type != SOCK_RAW)
+				return;
+			family = AF_INET6;
+			break;
+		default:
+			family = addr_family;
+			break;
+		}
+	} else {
+		family = sock_family ? sock_family : addr_family;
+	}
+
+	if (!family)
+		return;
+
+	sctx->family = family;
+	sctx->flags = flags;
+	sctx->addr_len = addr_len;
+
+	if (family == AF_INET) {
+		const struct sockaddr_in *sin = (const struct sockaddr_in *)ss;
+
+		if (addr_len >= (int)sizeof(*sin)) {
+			sctx->port = sin->sin_port;
+			sctx->v4_addr = sin->sin_addr.s_addr;
+		}
+	} else if (family == AF_INET6) {
+		const struct sockaddr_in6 *sin6 = (const struct sockaddr_in6 *)ss;
+
+		if (addr_len >= SIN6_LEN_RFC2133) {
+			sctx->port = sin6->sin6_port;
+			memcpy(sctx->v6_addr, &sin6->sin6_addr,
+			       sizeof(sctx->v6_addr));
+		}
+	}
+}
+
+void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_async_msghdr *iomsg = req->async_data;
+
+	/* Plain SEND has no async data and carries no address. */
+	if (!iomsg || !iomsg->msg.msg_name)
+		return;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->send, req, &iomsg->addr,
+				     iomsg->msg.msg_namelen, false);
+}
+
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_socket *sock = io_kiocb_to_cmd(req, struct io_socket);
diff --git a/io_uring/net.h b/io_uring/net.h
index 51fda715d..5e9527109 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -47,6 +47,7 @@ int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
 void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
+void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 
 int io_connect_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_connect(struct io_kiocb *req, unsigned int issue_flags);
@@ -76,4 +77,9 @@ static inline void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx,
 {
 }
 
+static inline void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx,
+					struct io_kiocb *req)
+{
+}
+
 #endif
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index cf3aa2242..0d0bcda56 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -141,9 +141,11 @@ const struct io_issue_def io_issue_defs[] = {
 		.pollout		= 1,
 		.ioprio			= 1,
 #if defined(CONFIG_NET)
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, send),
 		.async_size		= sizeof(struct io_async_msghdr),
 		.prep			= io_sendmsg_prep,
 		.issue			= io_sendmsg,
+		.filter_populate	= io_send_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif
@@ -284,9 +286,11 @@ const struct io_issue_def io_issue_defs[] = {
 		.ioprio			= 1,
 		.buffer_select		= 1,
 #if defined(CONFIG_NET)
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, send),
 		.async_size		= sizeof(struct io_async_msghdr),
 		.prep			= io_sendmsg_prep,
 		.issue			= io_send,
+		.filter_populate	= io_send_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif
@@ -430,9 +434,11 @@ const struct io_issue_def io_issue_defs[] = {
 		.audit_skip		= 1,
 		.ioprio			= 1,
 #if defined(CONFIG_NET)
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, send),
 		.async_size		= sizeof(struct io_async_msghdr),
 		.prep			= io_send_zc_prep,
 		.issue			= io_sendmsg_zc,
+		.filter_populate	= io_send_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif
@@ -443,9 +449,11 @@ const struct io_issue_def io_issue_defs[] = {
 		.pollout		= 1,
 		.ioprio			= 1,
 #if defined(CONFIG_NET)
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, send),
 		.async_size		= sizeof(struct io_async_msghdr),
 		.prep			= io_send_zc_prep,
 		.issue			= io_sendmsg_zc,
+		.filter_populate	= io_send_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif

-- 
2.56.1

