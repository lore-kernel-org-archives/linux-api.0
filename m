Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592833;
	b=ceZCcZr/QE3mReJRFanw+VHiO57SZXrbxc7iAFeWQ7OEb4saHOHP+vDBC5rlLI/pWyra
	 OfDLq59M6itektMM2wpp3U+lXne3xq5iQCZzm/Cm/tUAGmWFyexvIM+MRBRncDBTKJ0Wk
	 +igGOm3NPnXC4qgU59DRKmFWN17UQTIG/Puh1RqTQEOMGzR4sUM3bMCaMZzSMH5WR05Mq
	 PtcS2GpQu2iL03Po2ISvnGgBNR71ZTcg05ckZ717A1idRBap+4BkkWP8IklBW8kOkqH9F
	 q4wknX8Q9K47omqBHLj0VZgm8OADKxOcTtDv4lyaEEIyFJ0ZptKXaqbCYXetYUr/TFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Or+desQtgrLx+raTWvHz0eeoaRiiRvoIG55M+jtpZ3A=;
	b=GZdKgSkuw0/K9GacJgINiYi+UF/ux9xtrOTB3gB9BK7gmGODqM0zrziwaYZP8bo/8DfK
	 5PXIYBvNpXMYrc/v8wLKt3tqYihH6hzmHjgeV9d3A+1GDThn1tNRatpl+WhAcKxSfAZwX
	 gbMET9wPBhLN9v9i4YcCvU06HNHk6CEXp3Y2lzbNWbMnREJ9bT7rtKRD8budKACrOjsgI
	 NE+TEgKSPlZrGHTBqIbRD8cYhHpauxPObijPEWEZMt65xrtlcB3VrmCHlNoJGkmqGjH62
	 CncsPwSxDne+OiezEl1qSzivxnah8sQRbPW7a63VglaXIpUZ+xjXHAvY0SjPW3QKQyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfHe8hjI;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BD6606A331
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 11:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BD6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfHe8hjI
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a822cad67so520185eec.0
        for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 03:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592832; x=1798197632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or+desQtgrLx+raTWvHz0eeoaRiiRvoIG55M+jtpZ3A=;
        b=vfHe8hjISdVpfxfkKfpWNrIbFmjww3OK7l0+37cYI77zxwt3yTcMh+tIi4hR5rPp7V
         T+2vV7XfZ+VGwrL7z3btf196ER11SBwQslcTy7VCItIX1HZKuMZz/Za6jSeVdynQ3sFR
         VgmN/l9rKvbUlIl58jV0M0qI5RxmTvVy8XI9cHzbCsnmdNF8VyDjAUkmAQOciJVhnOYc
         O/BHFyyDGSwqnJh6DUrePmsiaUKQyHH8yBbr8ix0wRrxYDU5kK6a+ot2KClj/4ct9UCX
         8xZEFqMZ+D3xB0KhovmtwO8WfRllHc9VO+LL8VX+Qix9Y2YEud0qjqrj1LOjPXeCmauy
         Bu3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592832; x=1798197632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Or+desQtgrLx+raTWvHz0eeoaRiiRvoIG55M+jtpZ3A=;
        b=Se8dideRP3YBa7eUorXuboNwm6TJ0suZ5pgE10NHMMApf6eHFN88+WTQ6qfoeRId6O
         NKPjmtukn6ONvNu/rbbR1Hoyeggw14kGViQBiyhaFgjOJ50n644HiyoYE5t+fHIUQCmV
         epTxDjq09kG+HUGbF5UXVVEUToYQzi/Q4d/uy6ah7Lcirf9axoenmizQOS5GBaJRaHxI
         571K0VBbkVnsK/mB1zMBct2dPQE/340XCLySiQ/vlf5k8q3nji+uOHH9j8fcakzN5lPH
         BVMHBhzJnJpiKTpVBboMcO5mxQfX19cB1Kyn1bZc6BQd7H4L2YiNtunVvCYMPDSuzowO
         g6Dg==
X-Forwarded-Encrypted: i=1; AL+hErFKZYFCOCYT6ymio1tCKioelzCyDe3ukIaqOSpEdX4m500m+1rAbChXFq7WsBQeIDZRoq1dWdZd/dY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0nmIHnJqhzw4TcK6KqmFzebMS+5TXlJdYPlQ2DE79TuTq7vkh
	BB5o9+o7tmeffuwSqfVCLzWgnklo35dG67ELJ1KwC/JZ/U2hhJwsYLOk
X-Gm-Gg: AZFdTZe3XvwJaTI2SoKzGHs3xEWzvlN9/ZGU/H5lztq/58zSYnawIo6L5778y6S9hB1
	BGZqEVlLnuQp1RDuQ7z1rYfQOkLcprEbSX+qu6ftg2wdbLIOghbHd1lVHjNNjUsuzdjfnNlCpOW
	Q3HxFss3zKKI4sUAEjxw9RCSRw0O4BASmvsxwZp66om+8xRyWYgvh6eyATJtByjRxKTCs3S7mVO
	dY5XmBn/jj301IiE/XwuXSoIBtuo5bOskKdrlBfdb8mR3XcwpGPGiHOKgR1pAtF7PD8/H+OOvhM
	7UU2pJuRyvWOgUN29w9lvW9er6kZH7Y5Ox5h/WYheNFjmuePqE0TuGL5Hc128VzugcCAZnRZ5mf
	w06xWMPcxBnI3jFI8Yu/h0aXUl+BO3ic7eAoxn7L42u69xFmuK9mGaAzMnGs1L4UE4gfuja+e+B
	71WKNaqNcDoWsdNvs5AlmujfeChpSEQY3yEz9MjdaC9yb6+wjnnCXAhKWYmbaRW6lbVoRSGWj50
	aI+Hw/SoPX+K5pe39m76WDXqW2ugOreCeHvPp8A/yeERytcZp2KFqRouDbOsmWRMTNgYn75a5x9
	lwONGm7iTMV+HqYP2w/8pFX4FlpwT4oH+7tb61qyDiuD2/zEfBS1JHdO0kRhGeUA6J8UNeYcdrS
	ZN+pLVP/s9vdw85We5lIcu/n1JUABr2o=
X-Received: by 2002:a05:7300:2d08:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38a725c88ffmr6273688eec.14.1797592831634;
        Fri, 18 Dec 2026 03:20:31 -0800 (PST)
Received: from [127.0.1.1] ([108.181.5.105])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm25164677c88.9.2026.12.18.03.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:20:31 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Fri, 18 Dec 2026 03:11:16 -0800
Subject: [RFC PATCH v2 2/2] io_uring/net: allow filtering on BIND address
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
Message-Id: <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
References: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

BIND keeps the local sockaddr in req->async_data. Populate the shared
sockaddr filter context using the socket's address family rather than
the family field in the user sockaddr. This exposes the address and port
even when the user supplies AF_UNSPEC (accepted by __inet_bind with
INADDR_ANY) or when an IPv4 raw socket ignores the sockaddr family.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 io_uring/net.c   | 8 ++++++++
 io_uring/net.h   | 6 ++++++
 io_uring/opdef.c | 2 ++
 3 files changed, 16 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index bac11857d..e306cecb8 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1920,6 +1920,14 @@ void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
 				     iomsg->msg.msg_namelen, false);
 }
 
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
+	struct sockaddr_storage *ss = req->async_data;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->bind, req, ss, bind->addr_len, true);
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

