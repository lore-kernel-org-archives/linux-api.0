Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606830;
	b=vazT6Bi+1b1hRPTWwvx/WMR+itu+cEx7L49mYsVx6qWbP7DU+FOOC5GGRZWg4o2zCtOv
	 C8SgEXfp+Fewuy487ADmg6jPSQtTQbblg7XVgFL8903Oy+fyJ6+srL5Vc2ihmSxLOF4AR
	 Dj30tYRQT0kmT273+KmoIhtyCnTEAyj4P4zuGfmwtrUuuw+swjxDbWts68uUQMLTZSRZU
	 U7w3KMNTm++IKPCTjFO/p4jzKqlRnS5HaZlmVg5yhVCqyCvY0fwoG4V0VWf47RQdnTjLs
	 D9ApWCC3r2aDCKzjXEEhVrP9W2SbfRvKslijaxTqA8hb93Dawnp294i5Prbd3Qhd/HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606830;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Al1TU7zZHZR93nAa0s5+EUZ6M4yeyTT8C7tYfehIBsY=;
	b=MxUbdwHwOq/lQs9woMEht5hJ1k5GHeMzi79Q6OLGwHF7fGaskFm91pXttiWlnWct7eqv
	 1GsL+f8RjtgnftvkvojomQdTgJBU5QeFAoy4KoQ1XL2XrJ8KCthmyUFRZa5ns3Y4LxlYF
	 0SS8UJZSuR+GexBo99utni8gLZsM9FGD4xJqJpbIw+3WXF8CYZth2drxa1zPcVKzfr++H
	 lstUOBnOutI7tX9tOi7BZAh0/xYbKY7Sc0RoUV4UWOB/ZCX/1jnLqKgth3+tmctSSmFdm
	 dT6/MqIeD8Zs7Blf9tFYhYpMAgLD0uinxMSFgQnR7xbQat+Xi/yFCNx/WnX0Y0b22RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="Gbh59l/d";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PC10Qzd9;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9915D607A902
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9915D607A902
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Gbh59l/d;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PC10Qzd9
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 27CB51300816
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:13:40 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:13:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606815;
	 x=1797610415; bh=Al1TU7zZHZR93nAa0s5+EUZ6M4yeyTT8C7tYfehIBsY=; b=
	Gbh59l/dj2ZwPc3rDrJMxh/hlH4wzitWe8tBtB6cz6P/tQhZQNrEI/EmLa46bpLJ
	A6ayX3Kbf0dwRV+1wBCgwZsPh8vAk5gfDek9ipB82Dtx5fiIAZBmR1exKBJxhNEX
	6v0qDQRb2SlbVNErc0D6AdnQ5/k5Io62urhV2mLYP/QKh2KKlqizypioaj/7KBUt
	lM5U2x7CeJ1ZLKFvkF2ThVeRB8PHyiNJJtWnthnkCSSuH3padyplz2xs4lVOViRD
	DSIDQQqv4C1TsfHWLSHtAeEmGZ1WYKHilg8vsOmI6tAFhjaWZihIS9BJDjGSJ0BG
	W30KzzoqS65DvYAMV16zbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606815; x=
	1797610415; bh=Al1TU7zZHZR93nAa0s5+EUZ6M4yeyTT8C7tYfehIBsY=; b=P
	C10Qzd9fcG52MBvzGaZ6Q5NG5a4zrMbhQKwXJ5423TGpIdaujsWOD6s+B72igMEI
	iDa7H9AMqD7WKbpHR8hCY+fO7JgpVjKwqakn3V7tNatd+DqzSnOS4nnIF+HCjRKD
	anfTd3SxbUx4B+cG6uvyRC1PR4CnAHS47PyeNUzbO9H+FSz7JcoUgrlk89h7jBOD
	rJJN4eGtmKnfS+jsS4FVKqbx+zKfacIl9+Ajbuo5GOywqGvRSh1kv7EQO1YauDjN
	zuQQTvnAoDHluygiULc9Q3+2RQBOwdKcWVCI+AKSBNvnFY/+A1mKzz+sWu9RNGuH
	2IfLG9Nt2dA/uZOWW5Ctg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606815; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pdAuVuY2s5Qlsk8hK/rJdPFmMjgkt3nzdmmSIaCrdOBPbZO
	uSKN2Jt/gDclzL9Y1fwt948GEgphUvjnyMqDngsuBudWTyLAB3VT7K24AI/pifZ1
	+HmQVJdL0Wh2YOJLvmdtOd2oKLkpotXsPlefX1SQC2KW0Lvp3/G7h4g+aN4Elcfh
	7e5OtTBF9bXqrRfT8LzU94REiIniXVs3Bh7O0GXQlJX+CJuQ7unC5v+PFNBtD8qe
	wCQeFWsNK36MPCFy4GZoWvsuTO1c3QwX2lpraHk7IrruPDzWKQk507EegsnP8jW/
	uVwzfFeqmtq+K5ZaontMeP5H0lUy4GXStFyp45w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mg5VxZRVseJPIfCfF0YwtndxOdB8clKUEi2rDDMMdrQ=:XIJm8xviVcb6nNG11/jj703Ef4KsFq3FV1LGhVzgqyk=;
X-ME-Sender: <xms:nk0laxnEmt9NTQWHez8UQ-XTCUtZyllmFqSq7XwznMLOf8h7mbN2_A>
    <xme:nk0la3rIrpEJGGaDWKlW_W3e3ssRWD6jrO0yrSisbKoZT8loLPV50osLKQGHY3neU
    NutbPf0tp43Ni9c20kgh8JCMYg0sMlYelVpM689NJsOBfpWv966-Wbv>
X-ME-Proxy-Cause: dmFkZTF0iZYuWEcJDEw5URKkbpVfiTmeZCw6sBrGOpUFAmrEKiDNiztDcM7AGGfU3wlpXC
    REFIwtfk9dZ6VofpETqyHtKR5LxuBui7kzdgVloAEzHfSupfNksg96hDmLWfl7hPnvVwx1
    svBZ2PfJGhe4jTCGjG4IiqqseoYH/XQlK4l9GUu5p8JS/WbzXFAsekzpAUgtfBIWnv5d7v
    ACDXwBPrLcg9Bs32YQV83EQfnAKWRd6qfD+J00PIqddTs0FCqpn7/nnkZiHF13fntg6XLH
    cSdurSCG7iQNpL9XfOPK0OlFG8bFuwPylcPsBaFuNjVdu7kff83zWt186P/ez3kyfQeJSd
    vXr2AonaQZiDdsSUTFZzKTIQXZR6m/Sd0kh3HTW30GiNnvFcdliyUNeqsdmGfTMuZXZrgs
    RinssqYexFzkHm0+gVSU8l5kd+3u8U49w7/WfRP2gMxz1leWkx8srO/fqqyn3Qt4U0Uf+5
    TeXx8N06rix3pa+S6pT4Hyc8b1gneo0rRt7+7Q3BStoGJr+Dc9ulQSLlQx5Iw02Ks/YX+g
    Nloza4hm1HJSPM9aEXy3CsGrpzYYaIzPXY0j1SOJbm3g6KSYrDzS5MoGsCeDXhPwXkJzZg
    8rkljZQqyXuySAVdJZorJz7lbdFyhOIFUosQKf+JLsG1m0OKvxDlXWEbAqqQ
X-ME-Proxy: <xmx:nk0la7fOlX24RECOam4Pckg8F-wLlcTyr9KtXqEke6-sv8lt1LtR3g>
    <xmx:nk0la3i2nua57Bv0h0TpCbYn3AtxQNy1g8RrHD-jzRAp6I6-VkGkDw>
    <xmx:nk0la6j2rwFErdxZJIqjpe5H1WLo4JqfcJJ4GsDWqaFAcsBNTerdCQ>
    <xmx:nk0la6SWY0GWPMPnJ2y37YUygPZBPbsqoHeU2vjFJVaYfNBwCLPzUQ>
    <xmx:n00la9qKl9AHJ75cwbMW2PBu0A_Mw_p_TdNkzoiSrFzTzM_-J6nUMylb>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B0D8FB6006E; Fri, 18 Dec 2026 10:13:34 -0500 (EST)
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
X-ThreadId: A_jicILu1-_c
Date: Fri, 18 Dec 2026 10:13:14 -0500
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
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-security-module@vger.kernel.org, keyrings@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261218-b4-ofd-seals-v3-10-93593b025d9b@bacik.io>
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
Subject: [PATCH RFC v3 10/15] net: add F_OFD_SEAL_ADDR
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
 include/linux/ofd_seals.h  |  2 +-
 include/uapi/linux/fcntl.h |  1 +
 net/socket.c               | 38 ++++++++++++++++++++++++++++++++++++--
 3 files changed, 38 insertions(+), 3 deletions(-)

diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
index 5009331e9db45..4cfb1b220aaa6 100644
--- a/include/linux/ofd_seals.h
+++ b/include/linux/ofd_seals.h
@@ -15,7 +15,7 @@
 				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
 #define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
 				 F_OFD_SEAL_BENEATH)
-#define OFD_SEALS_SOCK		OFD_SEALS_FILE
+#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR)
 
 /**
  * file_sealed - check if an open file has a seal
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 96d7a424d9665..2f68942bfc8f0 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -103,6 +103,7 @@ struct delegation {
 #define F_OFD_SEAL_META		0x0004	/* prevent changes of the inode */
 #define F_OFD_SEAL_IOCTL	0x0008	/* prevent most ioctls */
 #define F_OFD_SEAL_BENEATH	0x0010	/* prevent leaving the directory */
+#define F_OFD_SEAL_ADDR		0x0020	/* prevent bind() and connect() */
 
 /*
  * Types of directory notifications that may be requested.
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

