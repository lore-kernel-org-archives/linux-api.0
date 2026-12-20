Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768842;
	b=wRzjvZqWPOTjeXQ6GTjQl6d09V8Uvsn8HAWQZARIl5nAvlzNLjatEmQ+CoN3cbsetf4s
	 mSGOcabX0W7Zhy8zpRImhv5IFhA54FiU8if36qN9BC/9aFCYfe8vkoBNdLzmUYmacOFId
	 pA9cotdESGz2860C2NyW0NQdLbDOfP0r/xawj7nYJiP2WgTLoPRYuoZ9n9MtLY0BkYovU
	 H0HbtfR96qniStLQkMVVrjKU2edAn8fhowLj4IASnhebqaM/ZKn5UBkXjikPZWZQqPBGD
	 bpvFPByx7cePYjQECccQv324iLKH2HrlafbdnlulPW9HdyvO8FFdcxOO+JkYTCcEkkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Message-Id:In-Reply-To:References;
	bh=f8PBFigFFfDZAk3WI+Rryt1RKSKPWuIqXoSHhzRVZDE=;
	b=wyFJ5kGgggZnldkmkZWbeKptf4+JmkW6/oKyozMmZTBXsHnTIdWqquVe3yU1B2NjdzfB
	 6iaPMP6HYl2gDygWlkRrPwBtl06KhdYtjGriEf3q/oTauks+dsldshXTigNIDuyjl474q
	 wYOKcg6h6IHQlrJbEWFhV7jJbkTv7M3c/p7ATT+hvvPw4YTqKpi+/KeEzw1DmuhWm+2Nc
	 fP+9qxEzf64o2K/UfgigvtLVu4EMbjLMZTrcLy2zwPml2oxxsuY4JnufRWEHx88TuSw84
	 H8faXWMfcPUdCpYcmELsmn+61GsKt6iHRoOr5R9LO+aEwIX/p3Zkeqouq92++xT+Zpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNzcFSsI;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286DE606A325
	for <linux-api@vger.kernel.org>; Sun, 20 Dec 2026 12:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNzcFSsI
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59d7671deso7064125ad.1
        for <linux-api@vger.kernel.org>; Sun, 20 Dec 2026 04:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768841; x=1798373641; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f8PBFigFFfDZAk3WI+Rryt1RKSKPWuIqXoSHhzRVZDE=;
        b=SNzcFSsIDCyr4Wu3OHlWUsE0ipJg68j1lEMOZApdYMY3p+G0t0NJeUiBxpYTHIKyb/
         ct92iPJKSppw9IAH3otRt9nKs93ygK0piWCXoxP1Ap33eK9BUpvC3o9PPa59Huowj28P
         knC+cjVSJaKqhkrpMeyNFlBZZTBD/RX+do+ba5LhC7/HUK55aiEfdK/VB8Qi5UiYFWNv
         sm7hFvMyPfUAskQvFaWkQxesdLYuUuR5KZBxmNC87BYing8jK1RkPuNlqEfX1fG6HjU0
         SVr/YArysMRU7mCyqJyIj9rtn974104zUtZr6udWaSsyzCBi6SwiZNEc8cEGQCdM6D1m
         TPXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768841; x=1798373641;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f8PBFigFFfDZAk3WI+Rryt1RKSKPWuIqXoSHhzRVZDE=;
        b=O92GbU3aO70gh+qATy5U5GMIJ+16YhUc2+j1TRL+VME1jfqfR6FH6tr3QLvamVx0PT
         +KnKJoRGyJ9zHTUjMibIWJyYObp7cj+i4+Eq/ChrlR0iTf1wthz490SYuJfQjFXlzKUI
         5hUFOONTKgUWBKUzMDggXPKNU8KiXAqu56mezEAWCGIsJmTT0ZhmcaQlRIUAy6DhvEtb
         CT+67AgdV/VOhsXyNr9PejaVQ/ZoFTMG5Hso1zkoHKig3Qh0cpZNUewG0vCwm5ffPLFd
         ibzZRkLj+P7+xwD2LLkN9pxnTncWF/y7hmhZrk/J1HQgWfEgpv1F0fgFcxNk0QJ5CBRY
         pXXQ==
X-Forwarded-Encrypted: i=1; AL+hErGHcYtjkyX+05xZMC9+8HDw2YBZN65JEa6Sp8SnHZaaZ2n44Ig5wAFslAguNFyY7mNeGMOj473eL/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu/2D2Bzy8e8dYg83uVIFv3FAYob5XFEsJ+MPjvOy7cjoVq8Qi
	d/oDr9tE1snxwqCRi9gGZJLmjCXS4n9nX3pNMhgWG0BYXFTXcKyPmOM9
X-Gm-Gg: AZFdTZeSnMCCj4c522iieiD2zYKhDqV23C7DyqR92mdbkLjTWQUeplR392geqoluqMo
	4/9vcaSepFFvny7lC0rhQ2D0DTgEq3oZvGH46FI2rcMO3hVaYSR00U9kdOyf7Cd/Fasx1Y9UZrE
	TsS1TBBpCMLBMt+qE6ccdCM7475qOP/D9iLBLb0HW0CeNzqHPhpN4bumTJ9MZTAfBOYQaQZA9Sj
	/clV97vHxEygoIHkzNYSpR4/JgE7D/ajGH9fA65EX7wkILNSSUUMXtsQbQjRXqyRVwCvZj6Hbzd
	a6WJLiZ39aVeY4/zS7CZ0+YM20XW4oOlJoTxiEMAdHNuGXCRK3xKQsXVLxjGcjjKTb86yo76Xqj
	lY61mIKRsYPY93oQ95y6RshHMtfu10krSh96yGNAqmPbOiGGBp7ZWvh8fCknuYhAUclPwH+TdnX
	RxE52LZGq1YBc0gEefpE9arDmvD5RqqttkCYtjxJctOzJANIVOly5Yu7dm52XCiHxd49Faijz9r
	kZiU5PT+g+i8Ph8DB4IWOQB1p0m4RB58fGZgO58DNL939tfa7azm2B7iQVP3zkOAOmNJyqsoeG5
	2OSky+SIYP5+NOrjY7XPAI8CF7At656i8H4Q90EwyFNdpN+migSMZ/aQdt3b0IzoxIy2cMSh1AC
	mY4yt4jNscO2oCawdntaWcnwXp4fzUnusj//wqppeKEKczzxJ73VXrOt95WDkZaWgGjoc9Qjw5m
	bjwsybHmF0joOLSQ==
X-Received: by 2002:a17:903:22c2:b0:2e9:a16b:c251 with SMTP id d9443c01a7336-2f58cb3d91emr32225735ad.3.1797768841394;
        Sun, 20 Dec 2026 04:14:01 -0800 (PST)
Received: from [127.0.1.1] (2001-b030-a81d-0a00-0000-0000-0082-0318.hinet-ip6.hinet.net. [2001:b030:a81d:a00::82:318])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7afsm24724275ad.35.2026.12.20.04.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:13:59 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Sun, 20 Dec 2026 04:13:26 -0800
Subject: [RFC PATCH v3 1/2] io_uring/net: add send sockaddr filter context
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>,
    Pavel Begunkov <asml.silence@gmail.com>,
    linux-api@vger.kernel.org,
    Christian Brauner <brauner@kernel.org>,
    bpf@vger.kernel.org,
    Shouvik Kar <auxcorelabs@gmail.com>
Message-Id: <179776880693.62062.10783734090680623098@gmail.com>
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

Add BPF filter context for the destination address of all four send
opcodes: SEND, SEND_ZC, SENDMSG and SENDMSG_ZC. They all keep an
optional destination sockaddr in io_async_msghdr, either from msg_name
or from sqe->addr2/addr_len.

The new struct io_uring_bpf_sockaddr describes the request's supplied
sockaddr: family from the user sockaddr, an ADDR_PRESENT flag set
whenever addr_len > 0, and the length of the kernel's sockaddr copy
(at most 128 bytes). Port and address are populated only for AF_INET
and AF_INET6 when addr_len covers the respective layout.

This lets filters distinguish an omitted destination from an explicit
AF_UNSPEC sockaddr and avoids protocol-specific family guessing in the
kernel. Filters must reject families they do not understand; explicit
AF_UNSPEC with ADDR_PRESENT set may still carry an address interpreted
by the protocol.

The context does not expose the target socket's family, type or
protocol.

struct io_uring_bpf_ctx layout and size are unchanged.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 include/uapi/linux/io_uring/bpf_filter.h | 56 +++++++++++++++++++++++
 io_uring/net.c                           | 58 ++++++++++++++++++++++++
 io_uring/net.h                           |  6 +++
 io_uring/opdef.c                         |  8 ++++
 4 files changed, 128 insertions(+)

diff --git a/include/uapi/linux/io_uring/bpf_filter.h b/include/uapi/linux/io_uring/bpf_filter.h
index ce7d78ab1..62330e7f2 100644
--- a/include/uapi/linux/io_uring/bpf_filter.h
+++ b/include/uapi/linux/io_uring/bpf_filter.h
@@ -7,6 +7,58 @@
 
 #include <linux/types.h>
 
+/*
+ * Sockaddr context used by opcodes that pass a sockaddr to the kernel
+ * (SEND, SEND_ZC, SENDMSG, SENDMSG_ZC and BIND).
+ *
+ * family is the address family supplied in the user sockaddr, zero
+ * extended. It is not resolved against the socket and may differ from
+ * the family the protocol ultimately uses to interpret the sockaddr.
+ * The context does not expose the target socket's family, type or
+ * protocol.
+ *
+ * flags is a bitmask of IO_URING_BPF_SOCKADDR_F_* values. If
+ * IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT is set, the request supplied a
+ * non-empty sockaddr and addr_len is the length of the sockaddr copy
+ * used by the request (at most 128 bytes). family is meaningful only
+ * when addr_len is at least sizeof(sa_family_t). If ADDR_PRESENT is
+ * clear, no address was supplied (e.g. SENDMSG without msg_name or
+ * plain SEND) and family, port, addr_len and address are all zero.
+ *
+ * port and address fields are populated only for AF_INET (when
+ * addr_len covers sizeof(struct sockaddr_in)) and AF_INET6 (when
+ * addr_len covers the 24 bytes through sin6_addr); unpopulated fields
+ * are zero. Explicit AF_UNSPEC keeps ADDR_PRESENT set, so it is
+ * distinct from an omitted address. However, AF_UNSPEC with
+ * ADDR_PRESENT set may still carry a destination or local address that
+ * a protocol interprets (for example IPv4 bind accepts AF_UNSPEC and
+ * binds the supplied port, and L2TPv6 sends to the supplied IPv6
+ * address). Filters must reject AF_UNSPEC and any other family/layout
+ * they do not understand instead of treating zero port/address as a
+ * wildcard or connected send. BIND has no valid address-less form:
+ * addr_len == 0 leaves ADDR_PRESENT clear and should be rejected, and
+ * AF_UNSPEC with ADDR_PRESENT set must still be rejected as an unknown
+ * family.
+ *
+ * port and v4_addr are network byte order. Filters may only issue
+ * BPF_LD|BPF_W|BPF_ABS at 4-byte aligned offsets; load + mask for
+ * sub-word fields.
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
@@ -43,6 +95,10 @@ struct io_uring_bpf_ctx {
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
index b0d508b77..9eda136b6 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1797,6 +1797,64 @@ void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req
 	}
 }
 
+static void io_populate_sockaddr_bpf_ctx(struct io_uring_bpf_sockaddr *sctx,
+					 const struct sockaddr_storage *ss,
+					 int addr_len)
+{
+	u16 family;
+
+	/*
+	 * Callers pass the kernel-copied sockaddr length, already bounded
+	 * by sizeof(struct sockaddr_storage) (128 bytes).
+	 */
+	if (addr_len <= 0)
+		return;
+
+	/*
+	 * ADDR_PRESENT and addr_len describe the sockaddr copy used by
+	 * the request. AF_UNSPEC with a non-empty sockaddr still sets
+	 * ADDR_PRESENT, and filters must reject families they do not
+	 * understand rather than treating zero port/address as an
+	 * omitted address.
+	 */
+	sctx->flags = IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT;
+	sctx->addr_len = addr_len;
+	if (addr_len < (int)sizeof(sa_family_t))
+		return;
+
+	family = ss->ss_family;
+	sctx->family = family;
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
+	/* Plain SEND without sqe->addr2 has no destination address. */
+	if (!iomsg || !iomsg->msg.msg_name)
+		return;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->send, &iomsg->addr,
+				     iomsg->msg.msg_namelen);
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

