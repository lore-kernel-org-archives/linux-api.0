Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277102;
	b=M9QqBjEV+/YCqVt5okMpNxik80KDRgyj8l25kCczxqi3J/f5Ibm9zK0CWSGu4Vu6YGZC
	 MOOLUspYdKD/ODhGDrMT1Cu3Ny3uQlB5bEvlqS7KL6KnRplmhmcunXhClNnMwD+9aZjB1
	 7AhOsB2kvkCRbP20hzypFeJoAKxTKBXSHM9g1Y1PjstijbG1n303mliJXj6I4ffXHva3M
	 d67cPh+g2N1UaubQ7zyjYWRHQu6ksE0Ew4t2xNSGCzPJ/fyREtYjcHo0D6GYqJBvIxnSl
	 s4CygOr5ZtTdomrNeOvjmFrxItW7WYQBRWCtdiao3ri7zs/FSdDz62X4jhDK8z6EiiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277102;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Q7bc8orrI6ZSY2cJYHfJ9eBlXh4svn5Bbrht7vSmp10=;
	b=vdjprrMDQsBawEfKxsvJoU449Ho71DeirTVadX5NgL+XzyWaastczp8ZXldjINwYWfdj
	 ryScJH3O+9uszPnv0/GxuGKLKQwmoQ+vpQqh/cFZ1qaSUD7NtUevONh/4ZnrtSfvlGt/b
	 jdgblafKAehCQxwgLj/pHRN8mrJrWkX4/DnnfwvaqNW/+cO78ILP28eDqo0NhwNMBwSWO
	 xow6qREoizqrwwqkpHhBeqaWhEhQH5oPj1DblCZygrZJrPYN3Ki7iroGGhk3U5DH3or8Q
	 c1qjECfV+3SGuLAXmV9y/vrmuQuxkcPmenHKzqA589g9oVgilYFeX/yF38P375HK3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ncLczyBP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="qPrU/FnD";
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21BD606A6BF
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21BD606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ncLczyBP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qPrU/FnD
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 563A01380365
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:38:20 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277100;
	 x=1797280700; bh=Q7bc8orrI6ZSY2cJYHfJ9eBlXh4svn5Bbrht7vSmp10=; b=
	ncLczyBPzLN/eG8hFU7tSK8lhOz2sWWMikcUzvsS6Y/lagRUAU6U/lxI/e7oE2hz
	YGjWcwhQI3sq2NyPqok2hAqqDOWaWy4vX6wIiZtrTsoReT8/y2OPuoJ1i8o5zWxJ
	5nN2Cso8MXv1fbd/sPWkWP1Tgfta3YgWH5z/slayOD2f4C3dLV/PXL8gaTHKtf1K
	Wm1ufVU4oALLBF+qR03smeC3rIkvjJYV0pPTbo7nywSgh83ZNJI/kLzNIWo0Cmds
	BuOLcaQMjoDxS1/FCeLmeP8sMVV9vSHMiGCT7+TWoQelAiq6kRM0v/Ki9P3YfHoA
	4IhcHBLSHclAdZWala/9Rg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277100; x=
	1797280700; bh=Q7bc8orrI6ZSY2cJYHfJ9eBlXh4svn5Bbrht7vSmp10=; b=q
	PrU/FnD2NBEBX8ggD24zOflgy6ePedPvVU5C5G5PE0jpLY7fiZ3w1K2IVl9XNPXa
	Az5Wuuvz/mjY0IjDDmGmseWvxsE0WlSC2mqMho56G70pZf2SceL6aZkv09TvVtmJ
	KPNU/OHdvGHEFTLT1xw2r9eQVI0bfRl9z76OmfG370aqCnmTiSDNNBQejR7pbSoE
	YVE7hHcika7AhXuv0paSOZ6FH1hOnAeyrecUjJeisz9xH1sqkZLhb9xXPcPWCfT4
	2BJYbOJFA14g7gRiozMaMGVHIJ5cWXJwsFGmuVEh7Q/ntPsKhXBL2yzmGNNx5MTT
	V4hlxCw6CRovHrKarLgMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277100; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Sa/JWi0BMEfj5s5/RIYgASegYwjnSvSnLR/puV2gavStsZr
	j2cbGpyJRAUnMGPG4CBadQXbAado+7hPPMT3ruhfdfe0ggz2uPhORxRmsaygQjOX
	VLEWau7PpK6q2lw9dTXRks9aG+jG7FxHPRF3RN+eJxCjRG/okFf07T4jLnK0FGBl
	LEIEgqudBNHgtTGjdi0uA6rdmc/0Dkbe+6Xjy77epRPamBIRIsyudqIzb/DzZVe2
	z9TdX2F+ihidpp6HivyWob0rnJL9agXmuEWRib5Q8w/EbVWK/McZ0Z+FylxdYoA9
	+JH7ftvXIsNfoBWsBP7YL3ob9h5GYdPuaiw465g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jDgZamXBqDd+eKJTF7Xmq9bo1qigJ5geizBp51LnRGE=:XKbvCn8JfwI2afsJvgsh7v/4haqMywIjrsxdzlsv6ZY=;
X-ME-Sender: <xms:rEUga3jO6xjIs4_QGn1tGbgkS7kT1aoBKVvj3DD3pqiAjzwSacoDFQ>
    <xme:rEUga-2MFbrzU20Uicuuc2I1bOylVL3TOstZY5_0IJkw6I5Wni25XsmcfLQ4X2PrQ
    MNyDFNImpc-BBJtjSFi8gvzSOWWd7YJlgdt2LBqvSNYgvrd-ysh4w_H>
X-ME-Proxy-Cause: dmFkZTGrMBIRfDZvqYCmXu/yUKfi7S8IQLYwIiiVDeMg+Jc5BqoumWDJ4kYUS8X6JjcBmE
    06aK9Q8Qwnouos8YkaC9j1DNHHca9i0j0aN/AtFD0qpTZ+vKsOZgcPZLeceGzNIkZVUTUj
    VOb6f2o9zzAzsGiab281xHG8j3gyAmozlf/NsY5uurOcJldGI4fCbau4DDXaTSH+8TPtnR
    P7lipqOoor4tA3YDjlyoSkHyb7TUAxVEM76mjNq/bFrdzOPA/Ki0KRXnF9fnQW3rQOJDM2
    JpVslNf2PZsYl2QvkJ1YmB/AU8xTeXKigw65TtPLLi4Jnm0xjsklb/zv5LvpUI9KKkEIod
    +DIp3qv7e2lVSmdfDvviip8IqGuqp695q3x9CLI2Rdv8zfXnuPqYVTDx1xQDTSMJ40C4Zs
    jaA05KXhkyLqjwW9PcgHgbR4O50hcwPE6MY8cGQf7gCHd+ekb0YJe3q+Ds5BQHk7DDPHit
    6y+27a2hpHnQa08IqMm0fczbiwleEmToqOVSZZqhSZaaVpuNyFtG7QAOwpFQWojtdIBYJf
    M90Nutd9GkfP4D9609WHNdk3l8B5FNTEyzaqnFmA0pNzuJ31S6xhqIGVTEapS8cQuvkFQB
    JqtqMSFoAki0JEmvj3G3r495d0a0gBWQgJpEBPpDXjGO5guZKmtcrDChtP4A
X-ME-Proxy: <xmx:rEUga2FSqV7ZrZvxlnrvI5SUEJIblE7jCmtk8iSQHkBm2tH-CGlbHw>
    <xmx:rEUga8pu-kf-v9ih-MZKoSPgChdxJd_uVCMjHNxsiJ8RX4zsxhwkXQ>
    <xmx:rEUga8OfMFBlVCNnHbg3RFb4zXkSj51tYTkGiX-Is6syRo1EZqXm3Q>
    <xmx:rEUga8oajhOjnRIs0J1F0c1QNqUTS4nzQ6Nrs6V7FqAaIqwY9qFh1A>
    <xmx:rEUga5tand3oqczHpjT9Yi3zije7Cm5WEPAb9arvpfj279ZhEPbgwMD8>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 05317B60070; Mon, 14 Dec 2026 14:38:20 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AB-iJVyrODcZ
Date: Mon, 14 Dec 2026 14:37:59 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>,
 "Chuck Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Jens Axboe" <axboe@kernel.dk>, "Eric Dumazet" <edumazet@kernel.org>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261214-b4-ofd-seals-v1-8-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 08/13] net: add F_OFD_SEAL_ADDR
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A task that gets a socket can use it to talk to somebody else.  It can bind
or connect it, or pass an address to sendto().  That's also possible with a
connected TCP socket, because connect() with AF_UNSPEC disconnects it.

Add F_OFD_SEAL_ADDR, which makes bind(), connect(), listen() and sending to
an address fail with EPERM.  So does shutdown() on a listening socket,
because it would stop listening for everybody.

The sockets that accept() returns get the seal too, otherwise they could be
disconnected and connected to something else.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/ofd_seals.c                 |  3 +++
 include/uapi/linux/ofd_seals.h |  2 ++
 net/socket.c                   | 38 ++++++++++++++++++++++++++++++++--
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 28d7945d92ac0..25f1ffc125c3e 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -28,11 +28,14 @@
 				 F_OFD_SEAL_SEAL)
 #define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
 				 F_OFD_SEAL_SEAL | F_OFD_SEAL_BENEATH)
+#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR)
 
 static unsigned int ofd_seals_known(const struct file *file)
 {
 	if (d_is_dir(file->f_path.dentry))
 		return OFD_SEALS_DIR;
+	if (S_ISSOCK(file_inode(file)->i_mode))
+		return OFD_SEALS_SOCK;
 	return OFD_SEALS_FILE;
 }
 
diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seals.h
index 6d4355ebe8ca7..9f2e45444aba2 100644
--- a/include/uapi/linux/ofd_seals.h
+++ b/include/uapi/linux/ofd_seals.h
@@ -22,6 +22,8 @@
 #define F_OFD_SEAL_FLAGS	0x0004
 /* no ioctl() except for a few harmless ones */
 #define F_OFD_SEAL_IOCTL	0x0008
+/* a socket cannot be bound, connected or made to listen */
+#define F_OFD_SEAL_ADDR		0x0010
 /* no fchmod(), fchown(), fsetxattr() and the like */
 #define F_OFD_SEAL_META		0x0040
 /* no more seals can be added */
diff --git a/net/socket.c b/net/socket.c
index 8691e9e83f4bf..ce15f75497498 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -671,6 +671,14 @@ static ssize_t sockfs_listxattr(struct dentry *dentry, char *buffer,
 	return used;
 }
 
+/* sock->file is NULL for the kernel's own sockets */
+static bool sock_sealed(const struct socket *sock, unsigned int seals)
+{
+	const struct file *file = READ_ONCE(sock->file);
+
+	return file && file_sealed(file, seals);
+}
+
 static int sockfs_setattr(const struct mnt_idmap *idmap,
 			  struct dentry *dentry, struct iattr *iattr)
 {
@@ -813,8 +821,13 @@ static inline int sock_sendmsg_nosec(struct socket *sock, struct msghdr *msg)
 
 static int __sock_sendmsg(struct socket *sock, struct msghdr *msg)
 {
-	int err = security_socket_sendmsg(sock, msg,
-					  msg_data_left(msg));
+	int err;
+
+	if (msg->msg_name && msg->msg_namelen &&
+	    sock_sealed(sock, F_OFD_SEAL_ADDR))
+		return -EPERM;
+
+	err = security_socket_sendmsg(sock, msg, msg_data_left(msg));
 
 	return err ?: sock_sendmsg_nosec(sock, msg);
 }
@@ -1945,6 +1958,9 @@ int __sys_bind_socket(struct socket *sock, struct sockaddr_storage *address,
 {
 	int err;
 
+	if (sock_sealed(sock, F_OFD_SEAL_ADDR))
+		return -EPERM;
+
 	err = security_socket_bind(sock, (struct sockaddr *)address,
 				   addrlen);
 	if (!err)
@@ -1996,6 +2012,9 @@ int __sys_listen_socket(struct socket *sock, int backlog)
 {
 	int somaxconn, err;
 
+	if (sock_sealed(sock, F_OFD_SEAL_ADDR))
+		return -EPERM;
+
 	somaxconn = READ_ONCE(sock_net(sock->sk)->core.sysctl_somaxconn);
 	if ((unsigned int)backlog > somaxconn)
 		backlog = somaxconn;
@@ -2066,6 +2085,13 @@ struct file *do_accept(struct file *file, struct proto_accept_arg *arg,
 	if (err < 0)
 		goto out_fd;
 
+	/* Or it could be disconnected and connected to something else. */
+	if (file_sealed(file, F_OFD_SEAL_ADDR)) {
+		err = file_add_seals(newfile, F_OFD_SEAL_ADDR);
+		if (err)
+			goto out_fd;
+	}
+
 	if (upeer_sockaddr) {
 		len = ops->getname(newsock, (struct sockaddr *)&address, 2);
 		if (len < 0) {
@@ -2139,6 +2165,9 @@ int connect_socket(struct socket *sock, struct sockaddr_storage *address,
 {
 	int err;
 
+	if (sock_sealed(sock, F_OFD_SEAL_ADDR))
+		return -EPERM;
+
 	err = security_socket_connect(sock, (struct sockaddr *)address,
 				      addrlen);
 	if (err)
@@ -2555,6 +2584,11 @@ int __sys_shutdown_sock(struct socket *sock, int how)
 {
 	int err;
 
+	/* This would make the socket stop listening for everybody. */
+	if (sock_sealed(sock, F_OFD_SEAL_ADDR) &&
+	    READ_ONCE(sock->sk->sk_state) == TCP_LISTEN)
+		return -EPERM;
+
 	err = security_socket_shutdown(sock, how);
 	if (!err)
 		err = READ_ONCE(sock->ops)->shutdown(sock, how);

