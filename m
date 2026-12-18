Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606805;
	b=S1uvA/5gsBkpu3O2gfvQ5bi+JeOmkmZl+ETTO4bB+g4rAxCwYkZxgqwJiZjePrLUcMll
	 h/MW8ecpw0PCRek/G9neUSbbKn7cpApEQx/qOiKDwsZ6dpPaRmPesOzgiCFbHmYIJ98qS
	 Kj1hqeiAbRUROiHc7JUeiXWMbuvQLpkpJUlTeSMuS+tBGjRSx/qdB0B3dn4eW/QqaSUfA
	 RiB0ImZeI6ITrZBiMKJAVBEuxIhdqizHtfby+NkPEO5gBZ7bu3rYv1d8IXee8hu2Q/+fw
	 dt/Uz7gmv3BT/bsMbnpBdkmf2WNjcBMJhkRY5ealr50+RC2FtxrEppXSFyvjuHxdYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606805;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=CBF0VVXcjd16puBXbwYOXPETYDbxYgRa5vcU9D8onJ0=;
	b=jARlyxXSWbP/pHNQBAlrst+gSIT8rO0PNY8Y+i+sLoO65aLH8fEFwU32v0WJGV4xq/N5
	 9RMofDL+J+09pgIuzkiLgLaqraKD1G9Q2957buWOoom+/H/KHhxf//LfxlR9FlTYv5XxC
	 OuuvQ6COQoLaCu0kHqZ2PARl3JI1w8aF0aoDVg7xdQpRTv6LGhEXQ3aGpgilvgG+BPHtF
	 5K/MqpASiSXoJ01Opr+g4MDPNnOTaAEBeMwr3SWhF5H2uJloT09rhQJdv7U+XG1IkH8ly
	 /IObLJidtZ+FAuQhsBXWDIHO0HWLCR2076CQd26FubwbsWJdSSgxJPZR12muqkgGYIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ToEAeVo9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Ko/p4KC5";
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2602460A2625
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2602460A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ToEAeVo9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ko/p4KC5
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 7EFF613008A1
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:13:15 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:13:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606790;
	 x=1797610390; bh=CBF0VVXcjd16puBXbwYOXPETYDbxYgRa5vcU9D8onJ0=; b=
	ToEAeVo9Cb20mRw7mqETD9REC1hSr1W9xCT6o3ik6PBWWp8oHFr5eMuNWLir/0Ig
	6MLCqRhHB4CxugbcBLT49JHx+a5IMKIJCrjfe+NcaGWhZKiCPz+k6KaCGjo/8+lQ
	4oxnNO3BfbSfnb8SSg87AssyaqPvB8cJKihBTEJ960ff+s/uhnPArlK1jAOVrDK/
	3tn8kDLABzCA9RbtfrXiMEwk7VpxbbGVjd6Z2vjxAuRJgYhYeF1k5fhdr5bzUMkk
	+KfAC9KXRqy9cqsszzoFUtEr735oO5RB2imYFxqMKUfrLTgRSAtQ3iLq2MztXQ97
	ykuCyCKDDpfF1pP6Soeu1w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606790; x=
	1797610390; bh=CBF0VVXcjd16puBXbwYOXPETYDbxYgRa5vcU9D8onJ0=; b=K
	o/p4KC5XEk1AhfAmBctt8PGfUf4UCyeJoHgtARMrn5ULUookg++dWQU2RuEveFV9
	UBs5TwXRVlE4xKw467GIbPO/vYxDi7Y+eExG+S2mauC8DZl137vghi+fJGTa/GlW
	9uHfNegOalUTF09506wVqm/BfWTdIdR8E3eyjzEv3+zvAd1OgRvj1+PoNDRuvOPB
	JYMMhO0cjB9xvm8YOPARkAyuGwVcwnkXgRBskGv39thLfLctgFeC2NBKnuQ1wRwG
	O4sqyvGj7q4oafAO0N0+/unVPvsHD9XNOCn/lkbJxWyku4uycgjuY6ZZdWzwi4g9
	Yg3XheGhCZuiYPOGDCO/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606790; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:YuXABozWD0v5X18Stw0TSeeo8JTjhUs1QpNsh6Il9IqPbel
	ukD3JzCIYnqPueM+rlGZAKpkmNlIbtUN9HgsvvjPpcO4r3+A6i7+eC3JX087uQum
	Q/XIbovis0Y76t62m/T7eA5NUJs5bXKx1/BjRGcSBB0Shxac63kcZRfiywWVgkuQ
	/+6I8p8XvVuZhs82S9IGaXvJaypaF3qQRh9pPlwbiq+22UCFI3V/0ncLwIqcOvdY
	rPY5VVedguiFpns8uuv1aW5kn45gAp5SY9m0ZIzRsgRYMHBlIkZzrpYh2SpCF/d0
	Eq0Ggeeiyrl9uQNY2i6MvAAhWOlFx7SNO8fTECQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:P4rTDaZkYtSrUh5qMbUnW3hm2WR2s6HUsc6oS5/wZo8=:wMnPKnqRrKGhosjq/04j6jeUzLxpU4CB13rWWsZbf3A=;
X-ME-Sender: <xms:hk0la_ywT9-Kz39xuHIpfR5B2lm5ufV53b6-i-B8aPWNLpXQIfoI_g>
    <xme:hk0layGXzzmEQDGqc9b3YdPfCn2hB1LCr5TtrRVbMiPbNiBSHM-bSjd2JR6YLfzRQ
    5XvOD8AIahQgv6StxnCEuC17Rw_bLLSiszwPy2orlciCS3lEVIMBUk>
X-ME-Proxy-Cause: dmFkZTGP55btFjOBh9F+WzYpkRIq+A8dtw3OxvTUbwr1H71MdsbmG+AZC8CiX9Kaqsf9xO
    1VF13zUMz4PnTu6ystN4PKsLD2zxkPpxtlPF38h6z0J1/BQZNOw7AjO1Pdxa1VCF97Ws9F
    A+JFRyZMhqV59wg6x3/XuymlC0lnR4wThI5f+xAeHfQXldupWLU/hef7DF7JYqAJ/mBRyR
    OziZ4XxH80m61Dwz3UY636Nr6e/+EPD/4nexamFuvPAdOP+DiCctYdo2asrMEHEn/L11R2
    VDUtvKficGxpGzXf1GjW149BQKnYJXwPTeA0+7Tw43hj9DPSBT9xshPlBZ9BT0qdl9ppCc
    r0m0VKz0DKDnCMgm9Fd3KYeSvOFdU8ZM1mac22oC1JonjJeOhU9g7Hg4IOUiAO10bPCoZ6
    zKLy3sEj/Wy0cpVvcmSjzae1W83463lXcWJmr13nxnZpNmUkZpVQNdrM+uEbGLYm6DdM38
    e/u2Q5FpMPNdPB/PYlhCgqJoqBCyhakPkos6QX4ejjNmozAhAsbzDz4EHckW/tAU/9fqsK
    lDzgHnyosFo9Lp7vMU0oR33PkPQy0QftBPBg2TkNj9GHYRAFgafKbYv45H6/ky58hmqHeI
    a9A7RD0PEER5zvidufCh8pKCebAClMhaab68JtV2p1/fdBpz+6HxTG3RplSA
X-ME-Proxy: <xmx:hk0la5F6O3XtmTY5pZRSP86BIOVeKCklk2CaGl3H55rPvB2RwshDWA>
    <xmx:hk0lawZ8zkIkYBb_SaBgxVuEW4eFR6bmrPx7fYjzt5QihRV7ug01xg>
    <xmx:hk0la1N6S_KUaO9_NysC6-MFCGw0VNwpZloaWhjAQoOXyvl38ibr6A>
    <xmx:hk0la5ySNr7qQ0quYnq--73oeOBF31_T2Pd2R30xmygKB3jijiFrFw>
    <xmx:hk0la43pdM7iLUpcBe7RYWE6MnyXg-ZSBTtD4RafhhJWo4BFfGHExiSA>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 56F35B6006E; Fri, 18 Dec 2026 10:13:10 -0500 (EST)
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
 linux-kernel@vger.kernel.org, Jiri Slaby <jirislaby@kernel.org>
Subject: [PATCH RFC v3 07/15] fs: add F_OFD_SEAL_IOCTL
Date: Fri, 18 Dec 2026 15:09:38 +0000
Message-ID: <20261218-b4-ofd-seals-v3-7-93593b025d9b@bacik.io>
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

A task that's only supposed to read and write a file can also use it for
all the ioctls that the driver has, for example to reconfigure a tap
device.

Add F_OFD_SEAL_IOCTL, which makes ioctl() fail with EPERM before the file
system or the driver sees it.  IORING_OP_URING_CMD fails as well, except
for sockets, where it's for socket calls.

Only a few ioctls that don't do any harm still work, such as FIONBIO,
FIONREAD and those that isatty() needs.  Some drivers just look at the
number of an ioctl, so FIONREAD and the tty ones could mean something else
to them.  So only let these through to files that are known to have them,
and add file_is_tty() for that.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 drivers/tty/tty_io.c       | 13 ++++++++++
 fs/ioctl.c                 | 52 ++++++++++++++++++++++++++++++++++++++
 include/linux/ofd_seals.h  |  2 +-
 include/linux/tty.h        |  3 +++
 include/uapi/linux/fcntl.h |  1 +
 io_uring/uring_cmd.c       |  6 +++++
 6 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 150052f6d9dbf..b111c880b86b3 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -739,6 +739,19 @@ int tty_hung_up_p(struct file *filp)
 }
 EXPORT_SYMBOL(tty_hung_up_p);
 
+/**
+ * file_is_tty - is an open file a tty?
+ * @filp: the open file
+ *
+ * Return: true if @filp is a tty, even if it was hung up
+ */
+bool file_is_tty(const struct file *filp)
+{
+	const struct file_operations *f_op = READ_ONCE(filp->f_op);
+
+	return f_op->unlocked_ioctl == tty_ioctl || f_op == &hung_up_tty_fops;
+}
+
 void __stop_tty(struct tty_struct *tty)
 {
 	if (tty->flow.stopped)
diff --git a/fs/ioctl.c b/fs/ioctl.c
index b3a9eee7f1d73..95b29f8e41a0f 100644
--- a/fs/ioctl.c
+++ b/fs/ioctl.c
@@ -24,6 +24,8 @@
 #include <linux/fscrypt.h>
 #include <linux/fileattr.h>
 #include <linux/ofd_seals.h>
+#include <linux/termios.h>
+#include <linux/tty.h>
 
 #include "internal.h"
 
@@ -590,6 +592,48 @@ static int do_vfs_ioctl(struct file *filp, unsigned int fd,
 	return -ENOIOCTLCMD;
 }
 
+/*
+ * F_OFD_SEAL_IOCTL only allows what is known to be harmless, so that it also
+ * covers the commands that somebody adds later.
+ */
+static int ioctl_sealed(const struct file *filp, unsigned int cmd)
+{
+	const struct inode *inode;
+
+	if (!file_sealed(filp, F_OFD_SEAL_IOCTL))
+		return 0;
+
+	switch (cmd) {
+	case FIOCLEX:
+	case FIONCLEX:
+	case FIONBIO:
+	case FIOQSIZE:
+	case FIGETBSZ:
+	case FS_IOC_FIEMAP:
+		return 0;
+	/*
+	 * Some drivers only look at the number of a command, so the rest is
+	 * only for files that are known to mean the same thing by it.
+	 */
+	case FIONREAD:
+		inode = file_inode(filp);
+		if ((S_ISREG(inode->i_mode) && !IS_ANON_FILE(inode)) ||
+		    S_ISFIFO(inode->i_mode) || S_ISSOCK(inode->i_mode) ||
+		    file_is_tty(filp))
+			return 0;
+		return -EPERM;
+	/* isatty() and the window size */
+	case TCGETS:
+#ifdef TCGETS2
+	case TCGETS2:
+#endif
+	case TIOCGWINSZ:
+		return file_is_tty(filp) ? 0 : -ENOTTY;
+	default:
+		return -EPERM;
+	}
+}
+
 SYSCALL_DEFINE3(ioctl, unsigned int, fd, unsigned int, cmd, unsigned long, arg)
 {
 	CLASS(fd, f)(fd);
@@ -602,6 +646,10 @@ SYSCALL_DEFINE3(ioctl, unsigned int, fd, unsigned int, cmd, unsigned long, arg)
 	if (error)
 		return error;
 
+	error = ioctl_sealed(fd_file(f), cmd);
+	if (error)
+		return error;
+
 	error = do_vfs_ioctl(fd_file(f), fd, cmd, arg);
 	if (error == -ENOIOCTLCMD)
 		error = vfs_ioctl(fd_file(f), cmd, arg);
@@ -658,6 +706,10 @@ COMPAT_SYSCALL_DEFINE3(ioctl, unsigned int, fd, unsigned int, cmd,
 	if (error)
 		return error;
 
+	error = ioctl_sealed(fd_file(f), cmd);
+	if (error)
+		return error;
+
 	switch (cmd) {
 	/* FICLONE takes an int argument, so don't use compat_ptr() */
 	case FICLONE:
diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
index 17d0a42a2bf3e..9304d8fb556f5 100644
--- a/include/linux/ofd_seals.h
+++ b/include/linux/ofd_seals.h
@@ -11,7 +11,7 @@
  * openat(fd, ".") gives a new open file that would not have them.
  */
 #define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
-				 F_OFD_SEAL_META)
+				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
 #define OFD_SEALS_DIR		0
 #define OFD_SEALS_SOCK		OFD_SEALS_FILE
 
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 833bb7b97cebb..21075273e11e7 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -351,7 +351,10 @@ struct tty_struct *tty_kopen_exclusive(dev_t device);
 struct tty_struct *tty_kopen_shared(dev_t device);
 void tty_kclose(struct tty_struct *tty);
 int tty_dev_name_to_number(const char *name, dev_t *number);
+bool file_is_tty(const struct file *filp);
 #else
+static inline bool file_is_tty(const struct file *filp)
+{ return false; }
 static inline void tty_kref_put(struct tty_struct *tty)
 { }
 static inline struct pid *tty_get_pgrp(struct tty_struct *tty)
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 59afa7c797422..192b656d87f00 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -101,6 +101,7 @@ struct delegation {
 #define F_OFD_SEAL_REOPEN	0x0001	/* prevent opening the file again */
 #define F_OFD_SEAL_FLAGS	0x0002	/* prevent changes of the file flags */
 #define F_OFD_SEAL_META		0x0004	/* prevent changes of the inode */
+#define F_OFD_SEAL_IOCTL	0x0008	/* prevent most ioctls */
 
 /*
  * Types of directory notifications that may be requested.
diff --git a/io_uring/uring_cmd.c b/io_uring/uring_cmd.c
index b5486b56ee0c7..9e10faf16dbbd 100644
--- a/io_uring/uring_cmd.c
+++ b/io_uring/uring_cmd.c
@@ -5,6 +5,7 @@
 #include <linux/io_uring/cmd.h>
 #include <linux/security.h>
 #include <linux/nospec.h>
+#include <linux/ofd_seals.h>
 
 #include <uapi/linux/io_uring.h>
 
@@ -237,6 +238,11 @@ int io_uring_cmd(struct io_kiocb *req, unsigned int issue_flags)
 	if (ret)
 		return ret;
 
+	/* For a socket, these are socket calls and not ioctls. */
+	if (file_sealed(file, F_OFD_SEAL_IOCTL) &&
+	    !S_ISSOCK(file_inode(file)->i_mode))
+		return -EPERM;
+
 	if (ctx->flags & IORING_SETUP_SQE128 ||
 	    req->opcode == IORING_OP_URING_CMD128)
 		issue_flags |= IO_URING_F_SQE128;

