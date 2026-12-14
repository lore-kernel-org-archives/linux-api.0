Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277088;
	b=Zx59G+BWvRC5TI+XsLl3CRJMh3WOuKktD7S9Ryrizt93VAkHUhusO6AyMLXwHbuKNYFh
	 WZw3JjUXRcUJci3GAxDjOy5MuxVwHlEDcxTVFMzeW3QTaxgoXzpTJiSiJc/7XGjRq9Mka
	 spT1gTiqd61yyhPn6DKGFQf2afajoOSP8uKusR6+SNfEAvPm1FxBKT2IsiOAKH6+oiBuz
	 zLTj0gj/m0PQT6JsRvYGMSzb7dO95E5ct8do/laIQLDplbY8ktCNUf/xq6r8uWRthvmhB
	 +B9VAf77ZEhBj3zCu0B0t/BbZ/0QtzNzvabV48gB112aThAL5+2cxH1qOfbbQN4LRzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277088;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=WP9IjSOnsxad7zDWP+1krFZDQqVUih6HCk5XHihyYRs=;
	b=bL3iAyUwp2VpGWxhCzIm8jOQzyNtId9lw3m6fcC+JttixpedYtwnU+LKFKpV27KJgsxY
	 glztbL4yeLVsgWrHxfwj5qxY7raAxhXT4ToodDNKS4BX1IQPtOsRtch5OErAwuluiSyBx
	 gANtuWTbfP1xbgZzIAtKmHWKV1n9MjbRHztH0h5UNMQxFuUbhNWz1vx+J1NFNHiSXpaV3
	 XXMzEpntIPv40afQfEpW5kK1zCHJdMa9vDbe7M7+HmaBdVpobHQuPN/l7OYLOaUMFTihM
	 k3xAQAGcSXvZ4x6rTHw/jKF7IgWm8mgu/LFeTKFbk3ykcZUmhrWGqTBxYCLowWUnWHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="YjGnt/ye";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U1anOn0j;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5CA606A33A
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5CA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=YjGnt/ye;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U1anOn0j
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 49507138034E
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:38:06 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277086;
	 x=1797280686; bh=WP9IjSOnsxad7zDWP+1krFZDQqVUih6HCk5XHihyYRs=; b=
	YjGnt/yeDSUxiyFdWPTCscawWoMKLSxQa9ozB8Zml+PiOb9wTTwpUbylOUM6vFOG
	/2PoAx9zE7Iey6Ovxkhw2X6OTF1gZ7tnbp3vl7hQX/MXspJiBmBbES8MdVjNvsNW
	00WC5Md6/qy2iJA7c7B9sVMz09yQV0/jDb0HIxdxU2l4Q2c7KNizdsxovR3UZD8A
	PxL1GbXklZRVQisB+HVn1EdS6a/RqcLFB/7P8HtLpugTtRsNSa/LG254KmsVPwHo
	aB3T88BsaQgWDcgk22hr+W0i1ZE3TvqDEPPj9DpNO2epTYpWUnNZrn3lxUphXDIt
	9SR7Aoyr8BX6K3uIjHVKPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277086; x=
	1797280686; bh=WP9IjSOnsxad7zDWP+1krFZDQqVUih6HCk5XHihyYRs=; b=U
	1anOn0jHIK0T9i/B1jMxWjlZeRa5Yafd1JpIht9DPqyWNuhSULWWp5GTVDh22b6b
	6buzNcGQK2FixQyLe+5LYIWqAOufvAnKw41zC//rGnh0jxsJYsn58mp1NLET1Tue
	hCPCj/dNjAtF7DGwfs+ZzOXgdBMhcmZEZ8twfRv0LM3t3MOKqwcWOx+woUj4+fev
	yBp0KhXlK7tsvpBwaOK09J3zWZN6YxxKr13Qn5HrM4D7XGukWr7b/Xon0Xid0hOj
	p19XNKoyXTUV448fuDKz3COEWlHbkxHrM3cuSQQgLtKpvOb4LsAZiG3BYLq1C03l
	W/IRRWMO125lUph8GVImA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277086; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NQkpa1WT8opL/kvBGEqLLHO9xSEGpop2/wSkIIliqGU8WYR
	/Koe/sq8pr5zVA5TPNUWh1XZgN/gK3g8JSBrwKcYDN+vZCB3aMLepgFpUspz++hz
	y3qgeZVyLXqx2g2/cgax4iegJ0z/NKrVy+QE9C5C0IJzJUCgyGBZTcS4s4k/nG5X
	PNNmrdrigmB6LhmNH0xnB0UgxPsZ1KhHrohBCsZ9lfUv8226HLDmLf84UJNPQzF6
	qhFUAI1dDHzJPKkIENTuW5PAO/Lycz684AXhEQmY7ZkusxrouRZwkLU9OWfr2uwb
	/WXp6N+gRKqxcxusvfR16VoCUXN9MJNZsvQXXsw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6Dthl1UmWcVOrTmEN308XUVW3q3yxGUoftb7zmuMpAE=:7t4HSsSGwzK9znI8IqOzWoCnYeDQRaCHmCTnVIMzSoo=;
X-ME-Sender: <xms:nUUgawy-alsw5GE0Pdt89CRMfl1G8Q85DOCrMwjs8O56VmLyxH3h5A>
    <xme:nUUga_GG0EnBwLLPzUKs6YmDGIGoUl2OY-erggz95gMjcDDuk_wGBxDpiuBzHyusm
    tITsQtcT2P9TJDoj5fFnS8MQsXAI_RbJr81-0-FttiSV_CAEcCp31tX>
X-ME-Proxy-Cause: dmFkZTEsoPoeDMgEEHQd3wCCZnXHxzg+/S4G0AwmLm43pUqHff5KkAeQmibNveYl1BInQe
    TyzCPlNAjcqBQISQrFuj4rUWbUm1TaJ9WCihjdNXHyUoZRUD/h167xzEgJdhwNqUSKfmoB
    zKQYwkydWqHtkhsuOaFU77LETpnJTEvHshrU4EAzlbYvhcFoXdJJkGl7sGnOiQ6X5XHR4f
    pkufqHT4COGXjugE6ndkrsB/6KHYHIMqo2Fp0Ix6NmOWYN2xuJ1lXk3VNda37ENp0ym3kn
    ljH2G82rsOePcOjqIzQEnSLNl6OKEp6ndFm3zVX4GHBG4r+BQ9EOf2rCOLcVlZKzfjmXXP
    oT+AsjE+d8bCpTzdE2rVVZFj212rYJ8OcBFzMbshb3N1soC/k0orK8NU9WIhB4VoF0R4tL
    oB1qaWy+oWUTBxPM9CfTFspwRP3RT6ddSAFbkN2LCjuhPatZNufC1rhadNSDjo3SM9VleS
    ErrSlWlLLmAoqGaCQHwzJCmfRj8tudRQzKqmtxK0EhSS+ytcrUFXKq2e/HTKSq2oHYbMKU
    AiYvRKghsoX+O4vqjBEuqsWBS3WGe1yk+ch0Y5p85L7ggRdYawtpaUl0FRLj+/coVSBGJl
    x2WPUI7Vm3zoY3EbqiMVaS6wa0/BH3hNqMBJLLfL/M/zroUcy8oMTzs54/Og
X-ME-Proxy: <xmx:nUUga1UhVNOypVRobM8bDywN_ziyjARiKZagzUd-vnr-aWf656abYw>
    <xmx:nkUga67Ek8sIJFshIbSUbz3z0UJ4STCuFvDnbqHGdmeVDyiozaUzrA>
    <xmx:nkUga9cJ1QHhjBCa6O-ChH8sKY7bjReOm17KWM9BPg4DLCjfKxfUEA>
    <xmx:nkUga049TZAvcsumsnxjbn1tKfcr89bsEUtOSupLWzHfQvyFn4xFnA>
    <xmx:nkUga28-KxW-CFzJFwLBzK9pGgSyNtJim2SCYmjSSKeC7CjBqNAP9hIJ>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DF811B6006F; Mon, 14 Dec 2026 14:38:05 -0500 (EST)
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
Date: Mon, 14 Dec 2026 14:37:45 -0500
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
Message-Id: <20261214-b4-ofd-seals-v1-3-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 03/13] fs: add F_OFD_SEAL_FLAGS
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The file status flags and the owner are in struct file, so every task that
has the file can change them for all others.  For example, it can turn off
O_APPEND, or turn on O_ASYNC and choose the signal that the owner gets.

Add F_OFD_SEAL_FLAGS, which makes that fail with EPERM.  O_NONBLOCK can
still be changed, because programs do that all the time.

Taking a lease, a delegation or a dnotify watch fails as well, since it can
change the owner and O_ASYNC.  Giving one up doesn't, because whoever
breaks a lease has to wait for that.  autofs turns on O_DIRECT for its
pipe, so it doesn't accept a sealed one.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/autofs/autofs_i.h           |  4 ++++
 fs/fcntl.c                     | 40 ++++++++++++++++++++++++++++++++++
 fs/ioctl.c                     |  9 +++++---
 fs/ofd_seals.c                 |  3 ++-
 include/uapi/linux/ofd_seals.h |  2 ++
 net/socket.c                   |  4 ++++
 6 files changed, 58 insertions(+), 4 deletions(-)

diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
index 7729a876545d3..2c453340db11f 100644
--- a/fs/autofs/autofs_i.h
+++ b/fs/autofs/autofs_i.h
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/list.h>
 #include <linux/file.h>
+#include <linux/ofd_seals.h>
 #include <linux/magic.h>
 #include <linux/fs_context.h>
 #include <linux/fs_parser.h>
@@ -229,6 +230,9 @@ static inline int autofs_check_pipe(struct file *pipe)
 		return -EINVAL;
 	if (!S_ISFIFO(file_inode(pipe)->i_mode))
 		return -EINVAL;
+	/* autofs_set_packet_pipe_flags() turns on O_DIRECT */
+	if (file_sealed(pipe, F_OFD_SEAL_FLAGS) && !(pipe->f_flags & O_DIRECT))
+		return -EPERM;
 	return 0;
 }
 
diff --git a/fs/fcntl.c b/fs/fcntl.c
index d3bc9c1634888..a53b3862c97eb 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -455,6 +455,39 @@ static int f_owner_sig(struct file *filp, int signum, bool setsig)
 	return ret;
 }
 
+/* Does a seal on the open file forbid this command? */
+static bool fcntl_sealed(struct file *filp, unsigned int cmd, unsigned long arg)
+{
+	unsigned int flags = arg, mask;
+
+	switch (cmd) {
+	case F_SETFL:
+		if (!file_sealed(filp, F_OFD_SEAL_FLAGS))
+			return false;
+		mask = SETFL_MASK & ~(O_NONBLOCK | O_NDELAY);
+		/* setfl() ignores FASYNC for files without ->fasync */
+		if (filp->f_op->fasync)
+			mask |= FASYNC;
+		return (flags ^ READ_ONCE(filp->f_flags)) & mask;
+	case F_SETOWN:
+	case F_SETOWN_EX:
+	case F_SETSIG:
+		return file_sealed(filp, F_OFD_SEAL_FLAGS);
+	/*
+	 * Taking a lease or a dnotify watch can change the owner and FASYNC.
+	 * Giving one up is fine, because whoever breaks the lease waits for it.
+	 */
+	case F_SETLEASE:
+		return (int)arg != F_UNLCK &&
+		       file_sealed(filp, F_OFD_SEAL_FLAGS);
+	case F_NOTIFY:
+		return (arg & ~DN_MULTISHOT) &&
+		       file_sealed(filp, F_OFD_SEAL_FLAGS);
+	default:
+		return false;
+	}
+}
+
 static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 		struct file *filp)
 {
@@ -464,6 +497,9 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 	struct flock flock;
 	long err = -EINVAL;
 
+	if (fcntl_sealed(filp, cmd, arg))
+		return -EPERM;
+
 	switch (cmd) {
 	case F_CREATED_QUERY:
 		err = f_created_query(filp);
@@ -580,6 +616,10 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 	case F_SETDELEG:
 		if (copy_from_user(&deleg, argp, sizeof(deleg)))
 			return -EFAULT;
+		/* like F_SETLEASE, see fcntl_sealed() */
+		if (deleg.d_type != F_UNLCK &&
+		    file_sealed(filp, F_OFD_SEAL_FLAGS))
+			return -EPERM;
 		err = fcntl_setdeleg(fd, filp, &deleg);
 		break;
 	default:
diff --git a/fs/ioctl.c b/fs/ioctl.c
index 0cb1aa8922169..b3a9eee7f1d73 100644
--- a/fs/ioctl.c
+++ b/fs/ioctl.c
@@ -23,6 +23,7 @@
 #include <linux/mount.h>
 #include <linux/fscrypt.h>
 #include <linux/fileattr.h>
+#include <linux/ofd_seals.h>
 
 #include "internal.h"
 
@@ -374,11 +375,13 @@ static int ioctl_fioasync(unsigned int fd, struct file *filp,
 
 	/* Did FASYNC state change ? */
 	if ((flag ^ filp->f_flags) & FASYNC) {
-		if (filp->f_op->fasync)
+		if (!filp->f_op->fasync)
+			error = -ENOTTY;
+		else if (file_sealed(filp, F_OFD_SEAL_FLAGS))
+			error = -EPERM;
+		else
 			/* fasync() adjusts filp->f_flags */
 			error = filp->f_op->fasync(fd, filp, on);
-		else
-			error = -ENOTTY;
 	}
 	return error < 0 ? error : 0;
 }
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 24db4bab494cb..11589dbcaa221 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -18,7 +18,8 @@
 #include <linux/uidgid.h>
 #include <linux/user_namespace.h>
 
-#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_SEAL)
+#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
+				 F_OFD_SEAL_SEAL)
 
 /*
  * The seals that this kind of file takes.  A directory takes none, because
diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seals.h
index 38d6736a74cce..266567b4df603 100644
--- a/include/uapi/linux/ofd_seals.h
+++ b/include/uapi/linux/ofd_seals.h
@@ -18,6 +18,8 @@
 #define F_OFD_SEAL_ALL		0x0001
 /* the file cannot be opened again through /proc/pid/fd or an empty path */
 #define F_OFD_SEAL_REOPEN	0x0002
+/* the file status flags except for O_NONBLOCK, the owner and the signal stay */
+#define F_OFD_SEAL_FLAGS	0x0004
 /* no more seals can be added */
 #define F_OFD_SEAL_SEAL		0x0080
 
diff --git a/net/socket.c b/net/socket.c
index 08658a9b8065d..8691e9e83f4bf 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -90,6 +90,7 @@
 #include <linux/nospec.h>
 #include <linux/indirect_call_wrapper.h>
 #include <linux/io_uring/net.h>
+#include <linux/ofd_seals.h>
 
 #include <linux/uaccess.h>
 #include <asm/unistd.h>
@@ -1384,6 +1385,9 @@ static long sock_ioctl(struct file *file, unsigned cmd, unsigned long arg)
 		switch (cmd) {
 		case FIOSETOWN:
 		case SIOCSPGRP:
+			err = -EPERM;
+			if (file_sealed(file, F_OFD_SEAL_FLAGS))
+				break;
 			err = -EFAULT;
 			if (get_user(pid, (int __user *)argp))
 				break;

