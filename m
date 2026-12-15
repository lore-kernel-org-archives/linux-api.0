Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332710;
	b=zAksFCpzI2uqdcSXyL/j8BnJhIbHqMXpNFXuM432gF40+YoNBkdfy0t4syvykJys7e38
	 sxWNsbkbHvAHecBlndzqxRAxmqmKSKVWHf33Yp2aOaegZyFBXH4pwJ0N2A6zzsFbtQoWd
	 VbA931Br95Zl2hHRoXZ68cHqP2qLfY0xCG8NYRBDsO7qZpdjHkcoqxGWg+qPKSo6n3Uev
	 svN3Rbm1xwlMGVavEIlP8D+d4TfaRtiMJdKHvxWR5Bly0eE2LC4JgITmO/1pI+6w0j3Q/
	 CzcWAQElpX6U7WOKJwb/jEaEnnaO7sDg2S3dn99zyKtU6MhKakEWyvgt8hpBOT6k6Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8oSCiSR00iIYywx5URYm8f69HL/7yx3wCrQcz/Eugks=;
	b=4D0LdIn3OB9dRzpkcl/VQDhgKtT4yvAuCmVa9D1s0zAJKLvCMHJRTF8JsnuZmwUPFMmW
	 KwjpYtuok4C+9tktuw3soykmAtBq9Vg9fTVCCpVWrCZcrYjZQRGqcMWu+j+/AVP0H7hCa
	 GEaosw6ZF5zQEmHyn8NOmd4hsO9K0aNOO3uRDRcgut6+6f7Kk2BH5kmvtI5BK9dFl34jt
	 aAj5seXHSVBfCW07taLP+eLXEmKBUGabthtoWTxt4ECDtRC7iM4ytrVO+nEgUg8UU9Zpy
	 Okw4zS2acUN54k1jLUNJYP25SyKERhflzUKNi7UuKCTt/irzFhRlYljMJPaxWjoo6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4w1deoA;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C03606A68C
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 11:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C03606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4w1deoA
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso133230eec.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 03:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332709; x=1797937509; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8oSCiSR00iIYywx5URYm8f69HL/7yx3wCrQcz/Eugks=;
        b=C4w1deoAEkIbgyUaH2fXxzbNcv0Zhjzb271BxfaKchOA8+/4jpodbaDqmBfMEngUAj
         0R42wRgCNNApsuLNCY22OoyT+jgLFvkr37p5LOJE4l/wqv61iTfhVAC2qR/1pGjqjuvY
         ovLK+igb90+WvmMx+R54i3/owup+SzVK1ZTWnXGFIhlMP883ffCrqCk/k/FEYap3rSIl
         oa7rsrw6r132IMfZsmUPUGs85MPA14pP4NzzHNNizogOyeIpRJTeoQ4Trbbmihoy2noP
         pHDhqCaqnHY0wwkD1RuZOFXbPUN2aSYBKVMLTaLeacQF20mlLnZ5YvI8c04o8h+0tYox
         k2kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332709; x=1797937509;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8oSCiSR00iIYywx5URYm8f69HL/7yx3wCrQcz/Eugks=;
        b=XYRV2+BcE94ZviJOjY4k3CB4BVBmaet9eEm8ni3F1tqVi6d566oRErmZyUF8upgjmf
         uwm8b7TBAb4inKtF1v/l1IPVr0Mik1fAM0SEe/ROxZRncaPfm2sSVjKQvFA1e+cAhTH6
         IByfQqgxxoMNxayE4w6Ijn4XIvk9pgWQICM2GxD0gOQJ7ihHqq98cpDxhuNQQTNbU7tz
         8AXLSo3IHXJL5zz0Zta8rJ09iQmbNBwYkfpNjrEUQ+Qccy2sOMIL16407WT0dJY+O/S8
         zP/7lIbOtyMYT5IXFrSMBrjNRGofwFz4V/bsFf2OT6Bgb+rSO32CbpPe3MLPepB3SEur
         Nv8Q==
X-Forwarded-Encrypted: i=1; AL+hErFbSJiC+4jkI7XX7NcXnaN4+Eb1cSoG98zXCC1rFz19Q1hPQWzgWTNQl2EBrkHVhNJQSEGrNDcqbXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe7KK146cNSsy5AOcJi36joiOSUZIu9j3LPfyqqtXvbR/UKJgU
	4uc2pKCwk4//jeZ/RH6NAkaZ6DZcmUUUBhog0RgZKNTYlFZ26IW78Y3xV4xmCIZzuEvgH4CSH8Y
	=
X-Gm-Gg: AZFdTZc7K53nwlt3PztZdRN8JDA4R1HglJaDqtvvbIJOpvO6FuBANPGjZ8ZLPMNdsZr
	8MGKGdAaKIwU/fO5g0pIxj8Z2N0a3Jay2JqJwcqSUFepI/4KQ6ZMm7HMMmBZW33iybyAA0iQcnI
	QxzuduYc/hZU69yBpVuXNHvNi05ZdgGlKxA7unjbFw8ARSFi1goongKjwlyvmo1/jwJoCzYQ9Nr
	3SKrsJh1IFJ6tyvU9zhga5klrEzmWcGKltI6r+V4MgENQAkArys0Su07PziwQXJbFylelfPD1qu
	+kKnlDHHnm5lSZvHcC3XCuoqYA9OHlsw3r9pKL/MNCqHIjKyZGZX3Y8H3HmS1BeT8/+7+sDz4db
	J0N/9eLV/sZygHNgUDHmfTU9u+D6/UrVW4bFh+djpJHUGJkKTbOs5repOAcraNTycupan0jTCqq
	wn4rvKuFSUyKrd1lBKBDIO0piFm4qvIwiwECdOnb/IHSB/ceWI3Gz4eqG4mI+G7ktinX1f50Xp1
	4vuWEg+DXqKENhCcvGdpqQ3DHzq8tE4WB0qe5qfV5obfxLCR+WnbNt0aUwkAzr28j+fywRljJy8
	5XKsolxhyafw+ikvd6uLZWixFz+LAR1R9v70MDmR+Oagc5eRLGzMrM1c/yfgVdyq
X-Received: by 2002:a05:7300:80d6:b0:386:a816:ca16 with SMTP id 5a478bee46e88-389fc93a7d3mr12824772eec.15.1797332709171;
        Tue, 15 Dec 2026 03:05:09 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:08 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Tue, 15 Dec 2026 03:03:57 -0800
Subject: [RFC PATCH 2/3] io_uring/net: allow filtering on SENDMSG
 destination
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
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

SENDMSG and SENDMSG_ZC can pass a destination address in msg_name, which
means a filter that only constrains CONNECT destinations can be bypassed
by sending through an unconnected socket. Expose the destination in the
BPF filter context using the shared sockaddr layout.

If no msg_name is supplied, the context is left zeroed, as the request
targets whatever the socket is already connected to.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 include/uapi/linux/io_uring/bpf_filter.h |  6 ++++++
 io_uring/net.c                           | 15 +++++++++++++++
 io_uring/net.h                           |  6 ++++++
 io_uring/opdef.c                         |  4 ++++
 4 files changed, 31 insertions(+)

diff --git a/include/uapi/linux/io_uring/bpf_filter.h b/include/uapi/linux/io_uring/bpf_filter.h
index 913c3bd9b..875ae1c36 100644
--- a/include/uapi/linux/io_uring/bpf_filter.h
+++ b/include/uapi/linux/io_uring/bpf_filter.h
@@ -48,6 +48,12 @@ struct io_uring_bpf_ctx {
 		} open;
 		/* CONNECT destination address */
 		struct io_uring_bpf_sockaddr connect;
+		/*
+		 * SENDMSG/SENDMSG_ZC destination address. If no msg_name was
+		 * supplied, the context is zeroed and the destination is the
+		 * socket's already connected peer.
+		 */
+		struct io_uring_bpf_sockaddr sendmsg;
 	};
 };
 
diff --git a/io_uring/net.c b/io_uring/net.c
index a567ae42e..2c027708c 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1803,6 +1803,21 @@ void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req
 	io_populate_sockaddr_bpf_ctx(&bctx->connect, ss, conn->addr_len);
 }
 
+void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_async_msghdr *iomsg = req->async_data;
+
+	/*
+	 * No msg_name means the destination is whatever the socket is
+	 * already connected to, which is not part of this request.
+	 */
+	if (!iomsg->msg.msg_name)
+		return;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->sendmsg, &iomsg->addr,
+				     iomsg->msg.msg_namelen);
+}
+
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_socket *sock = io_kiocb_to_cmd(req, struct io_socket);
diff --git a/io_uring/net.h b/io_uring/net.h
index 51fda715d..7a002cda2 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -47,6 +47,7 @@ int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
 void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
+void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 
 int io_connect_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_connect(struct io_kiocb *req, unsigned int issue_flags);
@@ -76,4 +77,9 @@ static inline void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx,
 {
 }
 
+static inline void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx,
+					   struct io_kiocb *req)
+{
+}
+
 #endif
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index cf3aa2242..ec91ce716 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -141,9 +141,11 @@ const struct io_issue_def io_issue_defs[] = {
 		.pollout		= 1,
 		.ioprio			= 1,
 #if defined(CONFIG_NET)
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, sendmsg),
 		.async_size		= sizeof(struct io_async_msghdr),
 		.prep			= io_sendmsg_prep,
 		.issue			= io_sendmsg,
+		.filter_populate	= io_sendmsg_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif
@@ -443,9 +445,11 @@ const struct io_issue_def io_issue_defs[] = {
 		.pollout		= 1,
 		.ioprio			= 1,
 #if defined(CONFIG_NET)
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, sendmsg),
 		.async_size		= sizeof(struct io_async_msghdr),
 		.prep			= io_send_zc_prep,
 		.issue			= io_sendmsg_zc,
+		.filter_populate	= io_sendmsg_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif

-- 
2.56.1

