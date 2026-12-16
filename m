Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452478;
	b=0PzaqeprsTHf59xhzo+p1FnN5g5eL6sCVQpCsVCSbvsOuDzgTbp6Z6pxf3ShwMpl1fHB
	 3SycsHaz4MvqSuzK2J0UoLVoeWMAL3HzbTsoH5s7HPAQ6EUFT7BOPCOfq0g2jJULEODMV
	 pcA7R4lYh30sheRG4u+7Q5fpMzpFdNEu+f/576Xay/yxjubEuBkw+ZZj3duAfVU/0zJsw
	 bWuFuGGC2yTlnaL9peqPE0T6B4pxpUDfYU7gHqApQX4wIfRC0cm1tmiue9ZA/4dhhsifK
	 CoGxRXBuy7CsYmXDWpE5jvli1nO9mckJcsNWhijpWUS0FWDB5SIbu8lMr+ZensUp7BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452478;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qTcl3pynuYubhqOmKMQl819V+3NTLg0pEU8VDkmmbyM=;
	b=xIEv5KZgzPRaF5G8Jpll9owyADs487eCtC001Wfe+t3usPqtdu5FKQ8TYUDewbOp7Pcu
	 2T6CvSCxATiKuMnw477C/lR0rmWFxY+UgR1TQaisQMAW9IKeFPJD/fWY0r1VIQCQ3v+nY
	 AJcMJqJHAdvR1bo59ojG40RFNPmodP0UhrJmxpwtvcChSKZSm4l2Z+EF2fVC/RMxnZGWE
	 TWGh6XU4qC2O825J93kavGhdckeBo+dNvBEivSBSpkUycv6f2c6Bhj+AsZJSAazWc9Kuf
	 EjxAoWwxJigA6VANL+GMCop9+MbMxpDo76X/GYtADujHBFTU40nmeqI96Gkk6/mBNqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=PtguY15a;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nbgGzndL;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886C960A5BFD
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886C960A5BFD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=PtguY15a;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nbgGzndL
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 19A5A130070A
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 15:21:16 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:21:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452471;
	 x=1797456071; bh=qTcl3pynuYubhqOmKMQl819V+3NTLg0pEU8VDkmmbyM=; b=
	PtguY15a7OjPH8AvhwNkrgkZJNiXAmlsk0ndfS70U/5kJ8YJ3LDP55MYYnJojm1f
	nCzbBxlvBsdlSYoVL5nJHU6lPvSWiStXA85oAsYEVbZKvEt5htp1PuxolDqEEz8b
	JxRkvjPK7uwJqasm+MV0jE5uhbPYpcU+jQiBpd3GUgOgh0DMhhpJrp3NuOAIBBhz
	3xrm2VqifcXuBHx419QOAer3s/dFTadBQuVRVuazt7SNo9yef4AnEkdNT9UPVGTB
	saWgoubZJqWjLmfc8jEjSAYoPXx3a1pKYup19Jmq1N9LKFlFqdCBb4SJqEO4XcxI
	Z3vnF8TpErPlrrz3cJh1Tg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452471; x=
	1797456071; bh=qTcl3pynuYubhqOmKMQl819V+3NTLg0pEU8VDkmmbyM=; b=n
	bgGzndLtXghNdhzDzbeniKTYk/kLn7lrX8tUUqpdEiGiLIylv/IEDj1jiu/k9+6Y
	l7CFSa98qj0HWI4a7untwfRmEczepYRnvi4SejaCXAmBSf+ftATidJZas0uyIMqm
	vZSKzzBRsOmfegqJRbMdxxqpX7G1MYRTs4Q6Cl3rGuv/aGisFt7MSBTyHBkkdBmM
	W57IYeJSAQWVMMzlX2FZn8NWuvbiVjwkP+zvgOYUJp+jjtUDK/ryd3Sr71ETPsE3
	S8NYcTE/hzDgeHp4Jp0vgjeI5G1y9Ir0/5T//Akh7G1ZkMrey8Kgke51K5Xc8QTY
	lf2gR0eu4+y1s5s1er/hw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452471; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pb3TFLK+ihaBgOpye/yGKihHlat+8A1SMY1VY1PtVuPqlFZ
	lhhEWRFkI+abovsqsuh5MnCBD+L7p40irNOsqF02nP/U5rng7QXEk8r3id4+1GO/
	21rhJGnyDqFgH619DSjZjlzZVc9T2RqOhCTetAPAxc/GwHl2HvrUqTKd1ssCvZWv
	lqbafdWhbKYWpUg7GzixJsqLpo+yw+1YPQd5SoojUMJKy97QEYCTDM0uAoDpI4K9
	q0QQpmckmHaRQwPeWwMOVx6QeKCHWNnJ4ivG6y7FSRCBHn//E99tsIt65iIlaJax
	mrMSjXg35Id5AAsKLwb6TmqOC68L8Q8cyiNdOww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pzlF+PVGBl7oExix/ttU6WpyYvSu4vwNIc5uhY+Bccg=:srNZVOCDmmshpja3/e2asyf0fkPZKAsZ0/JmmhmCUtw=;
X-ME-Sender: <xms:t_IiaxcvWmHhMn6FBaWPSil5a3Pvo1Kq7AJUy29R6Gxqzm_BiM0yiA>
    <xme:t_Iia6CKd7DLkXJJ1r5x6_YNMgdGRkbtOokSn3jSxp387naXOQQHDZydPpP4c5DBt
    pVEDLBgPo4b8PXaSKcns-exTDkBe3uGz1G8cOTjJXwVz4Fbv_CWDMM>
X-ME-Proxy-Cause: dmFkZTF48OHAgFsv0O7NnsLRb5eTonwVDiHdAIlNrjldLIlavu3L1+/ATIHi6DWHh1hwRZ
    A+9iTlvEkO2XmxCjeIQYk/VON7siVMSzOouIZEl2IizY1IiRZ5ZhiItg5Q4rRYt+tn23vW
    Cxutugie3ZWDIS2h7YpH+h6wPuJVlUjUvIi92vIUAlg/uLpissuUAQJQ2PcJ+ZjWuzDyu0
    tosZp5dyophfqqIqc3GQJU2AWaAgfFEuiYKZhfYWqKoIMRr8cQlRstIzFCr6roUv7HeL8T
    H02Xz2iBZ/kBwizro86Gjq/O7xccDH0RzE5a9wWwh/I63wHKLrQITcSfRa+j0EKYGwJ2de
    KI49huDOiNLNsleh/PYbhl8xOvhEXtYQbU/3ofk2AhNX4DLbruingTvqJay0L7dVz3+bpe
    pMu27jRO1Cu3GghmEFqZz6UKdRJ/IIqaagugLQ195+3MHoZoD1QmLQ1S//nKzf3+ZuYuDi
    T9lBW3AFXa8NsbvvmcHbxzfDOTdouTJUJqcChwjchCyV5e93SnA3C3Ko7hvYMy7dolY6ui
    YfcbWvuXu/PyPv4rG/6vsPZ+sctKYJhcCO5O/mw6bCYTJi0JmNDiZpzrqdF/a0oeXssu9A
    7gqdIMtDmPrmv/40NNUUGVo9HkTyIGvd9yv5Q41cLmSIo3XFWfbcq2DH6B8A
X-ME-Proxy: <xmx:t_Iia0rkVFFN391-kxEix3_iuSDOf8dXLDcYPzkcf58-LT264adkgw>
    <xmx:t_Iia2DOtqSlCyhsDnYM8HAcqm2ma_c6KSaAonvOh_OgpiFIQ6Bcfg>
    <xmx:t_IiayklcQyFIZhZAFHrTGPkeO0HeJqCppLIqZg8cuCPtN9wepPx2g>
    <xmx:t_Iiazrwxjb7c9v1ukbuC-Ai-1tr6Ke2jRyJ-DM-o465aJ9N9FSDIg>
    <xmx:t_Iia1zZcdlInCIRbADPsRVBObGF4W1fsdfe3MPkVS3DkWftHuU4i_TV>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 12DB5B6006E; Wed, 16 Dec 2026 15:21:11 -0500 (EST)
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
X-ThreadId: Ag91wvT7BWfZ
Date: Wed, 16 Dec 2026 15:20:50 -0500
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
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-ofd-seals-v2-9-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 09/15] net: add F_OFD_SEAL_ADDR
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
 fs/ofd_seals.c             |  3 +++
 include/uapi/linux/fcntl.h |  1 +
 net/socket.c               | 38 ++++++++++++++++++++++++++++++++++++--
 3 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index cc26857873d8d..37e1ae22d6969 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -26,11 +26,14 @@
 				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
 #define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
 				 F_OFD_SEAL_BENEATH)
+#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR)
 
 static unsigned int ofd_seals_known(const struct file *file)
 {
 	if (d_is_dir(file->f_path.dentry))
 		return OFD_SEALS_DIR;
+	if (S_ISSOCK(file_inode(file)->i_mode))
+		return OFD_SEALS_SOCK;
 	return OFD_SEALS_FILE;
 }
 
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 42ba9f403416d..01c306a1050ed 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -103,6 +103,7 @@ struct delegation {
 #define F_OFD_SEAL_META		0x0008	/* prevent changes of the inode */
 #define F_OFD_SEAL_IOCTL	0x0010	/* prevent most ioctls */
 #define F_OFD_SEAL_BENEATH	0x0020	/* prevent leaving the directory */
+#define F_OFD_SEAL_ADDR		0x0040	/* prevent bind() and connect() */
 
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

