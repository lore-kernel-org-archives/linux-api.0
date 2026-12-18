Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606787;
	b=4nydcDcH2mabPa2Eo3v5K1KYJR1Yg39ej/ZdMReyWfv8dUUm214Y6//nWE0u6IOHpL4O
	 NGpsrwRZsuF6Yw/LiFbpXQYiJdp+qlCTfTMHvhMqMc9WUqQSGzWxt6ZliY8eFVJqTq5qE
	 s9uxEO1AcjbRNPdzrGGMK1m1JCz1khIwye4Beuiv5uwIvOonY+Ej9FrPi/FO99udAoCxc
	 4RUSS5cC/5h/RQ5G39/mHN9GLFf90Efero1K6nT3YHfqs5fVDC5SHkjH1NCw5nigU9P8S
	 72S0Z3HDRi05Jb8MQoRYoJ5D0rdZs7TooyfSkrZnppM7Y3HqBugj6lproJU1cG79EdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606787;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=CmKiaIozy5AgId/nHWpHmYx+vhlfmzKSUYxGM0eMKes=;
	b=OzrH07/MTZjgSMWGKo1hfuVviqnmvyXC00D6/YOjf0XK6umHnmt7tIJ2VZS75SDJ0jL2
	 50rEOnDziRxMcpFxxw4Bum5sc0MgdUw/zRs54fvwLFYfgdeV9M3pyEpaEmWTQ/egjRBrU
	 xY+etWLkLbHn7GBAy/y+HIXBO9IrcAnY9TBgBu68CQSVk4+UGOAj/4nMQsv5m0XPSOCc0
	 P+m3vCaFcUR+WZj/Xlhz9bBK9XYEwCydj82yjs0iEUx9LG1/RYwxdDgUXNaqfNu0TB3Vu
	 OYrMzaXJb+WyySIfp9s0St6LSbDtWdceXjyfp1/MW/s/wlAhk9GErPxVeyuemqLB/8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ka9EFIog;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xWMBo1l2;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437C660A381B
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437C660A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ka9EFIog;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xWMBo1l2
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id C5ED5130083B
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:12:58 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:12:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606774;
	 x=1797610374; bh=CmKiaIozy5AgId/nHWpHmYx+vhlfmzKSUYxGM0eMKes=; b=
	ka9EFIog2ATEiQL36LSchfNhi00CFZ/NFp5/yfklmD0sz8EAyj/O0z0zXNsWG1A+
	ZqB0p0msqfS3Cbi/hGaIoG0KUqlh39pi/QPjt91Ipebl+Yc0VwXNJyWBteEfsd4b
	Uj3wuVPjOxr6IB6TK3JTU0Tke8v04msNV0zw+3y5srFx/N0gebiGhkw6K5bklK5K
	CDp+k3ZrVbYRE0309rUP68sG7nF/u+QEc7kYL5CX5SP0kqAeEGa4YyL2ky2mPI6d
	tlPzF4HAlYsiQHjM1j6tbiMTG4of8wzuKzdoQccDCOkra3wzHwApOGS7RiPdxCRs
	ePFG5Q13TET6Ss/5pt2agw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606774; x=
	1797610374; bh=CmKiaIozy5AgId/nHWpHmYx+vhlfmzKSUYxGM0eMKes=; b=x
	WMBo1l2YMrVcBwVh4SRA/oVQ+jLJ95MFQFhcgjT0Yk572HNWNUd6xCxVQknWBzpW
	/awsY5zHBARZVcZGsasOm9IuOn9+BOx/gOikKRBBi3BMs+oBGdpWdR/oQ0LnEg65
	0sKO8pIXRHa/Tc1qIVn5FF8BiHPM+Wy4dP4GEUpL8kCEnE/kmlPJJD8ZkRhC6L8z
	skybE3oEr+o9rxM/3cBcsnd6pIFXeGo1eqTX4AGyLZgp6L7R3WfbC6ZnwxUZfKHF
	/9IQg0HGR3JtcYoV9Sl1fr5APSngboXycID1GRNLyzHV+Mu1tiihucasclzsQwq7
	TgE1aEDKCfvVzLP/q41ZA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606774; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pb5l5RYBzmkgr7VKfpz9cE1XrcaYiF7D6npaFwcnLN76mFn
	bC0jZbwPz+tv/AfSB0iBm+FHUxHD+byA4ocziVbweZTg0AGMtVBQn5xbVOwSYK0n
	gHDpa/PB1RewSv5tVY/gZwcWJAuQgbc3VcvHsSHfY6R8ORkwH1SvnSz0cDe9NZtC
	41698E0X9eTeHOGd02y0rSipNKFFbFcdWQ6XOCvayb1gsxcSqXmnpyo+dsomRXxQ
	uCESW7s1MaxZAxHgU652Y9raKZIzJ1toVmsoXsnP70uXfjQVr/afimUct4z2Xamj
	jwrg5aZb6iliZ2wEPIIYv/Yj/znW8AOnrQjP2bQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UsxM71wtFXxaGrjnNF+U/RMWSB5CVyFR1HEKwDhRlgk=:WWjl2fxFT+DGZFnY/EY+DGAibC3/5GfkD8ie62e4z2Q=;
X-ME-Sender: <xms:dU0la_3lecKuKC1WJS3w80wM4mjZl5ICb-GsnyyQtmgsTpfkotA2-A>
    <xme:dU0la44OU5k4X0Bhf5lvVLDTdx8vTYSCr8hGPdThXw6aa4Z5bKaf-xcs1GL3EP0EF
    -j0twUhzSJkuFnEvZssBNSq089dhRKqhUPgyjbXwjd5JVnGZOv-pEQL>
X-ME-Proxy-Cause: dmFkZTFQ8pcpUyfpayS42+8F2YLb3xMgf5FRbqkd6sa1tU12A96xv42XI/AIKAk2WrCsaS
    sB7KSbdR88fA4s3s9UfO6glIn+gX+mH8H5wjUEarNL7ob8jWCtPEBpp7JVfLkn76DX1bs7
    d0s6mK1/cL38wOgj1YhTi/uiFviv6Tf9t2mL4CU0sPQ5eD+gqr3ej+LtlPm/GaXYG+rIKB
    YGvVODCShUKViVIKIpwuiAOh19mRhz6JDuUYFKN2HLvT+aLHhXX3mwLQs7MTbAFtiP5IGs
    VaWgh714kmcA1L+On0QMwb06JXxwVJCtH6TEilC9ieDM8BotbCA+AAIG7psziOS+DtX3Qn
    H1AsmVAenoqHJ6NE+XeeVMZk1Cmkx1V10fbtnHy2ZPnuT69tG70GLZJ3fsUTKSoz8f3zoo
    NXE5XH1rTZkKGBVQU3NwhonyhTaRLHs+KoWhQE0qZ8YoZn5H92JerPY1DMdsh1yhVJVRnT
    pbBpdzWsMrwTyYxJcFchsZboj5AEueT2SrbuXozr2mJRod7rc8/q3sWvdVA87MDDCvci5u
    QoO4k7yEJ9wiwESKROD/umPTaZTtkBDSAujA9gBB6dVSM5Ua1JXs/K99Lt6Bodvz5Ub1bQ
    pdP6GiSxzWEN32UjsBZldjJ5jyBD5HF3Ra1fyLtiTKt5BLKeAvySKi1QlZcw
X-ME-Proxy: <xmx:dU0la-xxtYaXBcuuFpsQUDJlqAVtG6liN4TrLVsuxbZul4_lPHmVsQ>
    <xmx:dk0lawz_t_5AyS5rzHR82pzZfwIo1Ll6U6iQJixEK0xIVvq7T3Q7FQ>
    <xmx:dk0lazgBiamagtRZUwLGDgPMGlFTTgt6Amgh_1_gnMFltIIJ1V91gQ>
    <xmx:dk0la-hpbjRzYd3rzys13bis9RXq9CkwGF7Nn7u_EV_Tt7sja52xIg>
    <xmx:dk0la4KD4J61pGbO_QS3AuDwC9HWaDGct7eIrpxSXEqcr-buXNa4hpS->
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D7F7FB6006E; Fri, 18 Dec 2026 10:12:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
 Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>,
 Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>,
 Kees Cook <kees@kernel.org>, Andy Lutomirski <luto@kernel.org>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?utf-8?q?G=C3=BCnther?= Noack <gnoack@google.com>,
 Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-security-module@vger.kernel.org, keyrings@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH RFC v3 05/15] fs: add F_OFD_SEAL_FLAGS
Date: Fri, 18 Dec 2026 15:09:37 +0000
Message-ID: <20261218-b4-ofd-seals-v3-5-93593b025d9b@bacik.io>
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The file status flags and the owner are in struct file, so every task that
has the file can change them for all others.  For example, it can turn off
O_APPEND, or turn on O_ASYNC and choose the signal that the owner gets.

Add F_OFD_SEAL_FLAGS, which makes that fail with EPERM.  O_NONBLOCK can
still be changed, because programs do that all the time.  RWF_NOAPPEND
fails too, because it turns off O_APPEND for a single write.

F_SETLEASE, F_SETDELEG and F_NOTIFY fail as well, since they can change the
owner and O_ASYNC.  A sealed file can't have a lease or a watch from
before, because regular files and directories only get seals when you open
them.  autofs turns on O_DIRECT for its pipe, so it doesn't accept a sealed
one.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/autofs/autofs_i.h       |  4 ++++
 fs/fcntl.c                 | 29 +++++++++++++++++++++++++++++
 fs/ioctl.c                 |  9 ++++++---
 include/linux/fs.h         |  3 ++-
 include/linux/ofd_seals.h  |  2 +-
 include/uapi/linux/fcntl.h |  1 +
 net/socket.c               |  4 ++++
 7 files changed, 47 insertions(+), 5 deletions(-)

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
index 35f4808993cbe..ce81d079621ae 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -455,6 +455,32 @@ static int f_owner_sig(struct file *filp, int signum, bool setsig)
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
+	case F_NOTIFY:		/* these can change the owner and FASYNC */
+	case F_SETLEASE:
+	case F_SETDELEG:
+		return file_sealed(filp, F_OFD_SEAL_FLAGS);
+	default:
+		return false;
+	}
+}
+
 static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 		struct file *filp)
 {
@@ -464,6 +490,9 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 	struct flock flock;
 	long err = -EINVAL;
 
+	if (fcntl_sealed(filp, cmd, arg))
+		return -EPERM;
+
 	switch (cmd) {
 	case F_CREATED_QUERY:
 		err = f_created_query(filp);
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
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 30b4d65b2ea8d..2a8f396e008f0 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -3607,7 +3607,8 @@ static inline int kiocb_set_rw_flags(struct kiocb *ki, rwf_t flags,
 		kiocb_flags |= IOCB_DSYNC;
 
 	if ((flags & RWF_NOAPPEND) && (ki->ki_flags & IOCB_APPEND)) {
-		if (IS_APPEND(file_inode(ki->ki_filp)))
+		if (IS_APPEND(file_inode(ki->ki_filp)) ||
+		    (READ_ONCE(ki->ki_filp->f_seals) & F_OFD_SEAL_FLAGS))
 			return -EPERM;
 		ki->ki_flags &= ~IOCB_APPEND;
 	}
diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
index da740e08e528a..1e6994c6d2600 100644
--- a/include/linux/ofd_seals.h
+++ b/include/linux/ofd_seals.h
@@ -10,7 +10,7 @@
  * The seals that each kind of file takes.  A directory takes none, because
  * openat(fd, ".") gives a new open file that would not have them.
  */
-#define OFD_SEALS_FILE		F_OFD_SEAL_REOPEN
+#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS)
 #define OFD_SEALS_DIR		0
 #define OFD_SEALS_SOCK		OFD_SEALS_FILE
 
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index b463455cc6ad2..ea55cfd8576d7 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -99,6 +99,7 @@ struct delegation {
 #define F_OFD_GET_SEALS		(F_LINUX_SPECIFIC_BASE + 18)
 
 #define F_OFD_SEAL_REOPEN	0x0001	/* prevent opening the file again */
+#define F_OFD_SEAL_FLAGS	0x0002	/* prevent changes of the file flags */
 
 /*
  * Types of directory notifications that may be requested.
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

