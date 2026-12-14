Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277092;
	b=5h/0HWppkxK4PFXv0BZ5wcYHtoRIJQJd+okIzVB1T7gvsIvOIBC1rMhkWD7B/Zz2Dfen
	 GU/GGrg1erxujxR0ue91Eg7xPpyccBRP1klZMI6KZdSKjhGYa1fR0xQ9OAYM4rPYDKhDr
	 u1dBcGiqjRmqoBf2RBsuFog0QIdDY+rAAAvKLfuY6FiU7MNf9Y0YqyXuTMUuW8mO/sls5
	 T3Wyr+FCK7xYkQ9OZIgPWTxIB3FuSksnDAzGpDgahCDGm3wWT73cVHgxrU9AIDTufA3SI
	 GzgBR4CdJHpWaaxqEThc/W2VU2EZufKQCkkA1pNywgEj1wVdsYSMYfJjj/DG8lfVQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277092;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Ne7eC3b9ytZFp6Z4dlrYFJZQu15axSYOX4avee3Y20c=;
	b=dz0YuY+tw6b3vWSMmRKEeQ6mDayLDFeP1RP/L9YtVYTh0qnbfe0zvuSGJuj+2+96j2hy
	 TMlaDO+SKp/Ra5/Y/uEmJFI0I/gjiUcMXm0oCViBZIW4p6Rjhzl1Os/oN1LyS8gdrj3bV
	 8Mjc/dgjTuaniXBC73rKqZ/Gyh40lqCsGCS1Olk1SL5V2Lhv3gHJbc7uvaEwd3pWl5D/3
	 QC5brEUrGnj/8waSGxC58vL7Y7OLQYS5lEOWLjXppiBtptOjZkR6OtPY1p014/8vARwLd
	 fwTcnB5RVC3EJnj94PqZ2Sasn0dzoDg5sI5cqRPgcWqAIeckRZsqDMDq4MvAIcR5zHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=CF4BvJEx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tfKcp4qA;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE71606A692
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE71606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=CF4BvJEx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tfKcp4qA
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 9F691138034B
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:38:11 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277091;
	 x=1797280691; bh=Ne7eC3b9ytZFp6Z4dlrYFJZQu15axSYOX4avee3Y20c=; b=
	CF4BvJExWu6dXkb81l8X0WMpSpSmh2OH0XjlK3NcSQZSKzcwhp4QtSJm1tSeKaey
	dbSCq/+JPKhOmu5a28++nWtkBDrd4mZWaqUIHjnWV2d1pzJ4Ccm8qk+MeXKOw440
	hTYSU3/kTe8ZeP5iYb0VIvqJ0IYDC+GyF3spCYJ/cpUhXIcA5BGn5nng3yh+GgeJ
	4dC/nDSvJM9IQEX5YrXHfQxscuaHyjC7Fz1wZc5eYIau6YFTemJUi1jahIqiw9Xj
	3M/NTuqJNieHXyRAotgTanKcA0Iwk2VXYT9HcblXalRPZmbAL/Db8RnLVwBPmq2E
	KjHRJKSoUTtHkuEHzMwFng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277091; x=
	1797280691; bh=Ne7eC3b9ytZFp6Z4dlrYFJZQu15axSYOX4avee3Y20c=; b=t
	fKcp4qA8V9tProzfsHpa+BEnFmej6yD/fFJfGOMq4wzU1Pq/zQX5yKvbuPkXZSVO
	+cbXOhYyJwoqKi9uCg05e31nILrZiHMQk6WsdadfsIpsDoRoJSAR7w2mwXxbQ+dM
	rxWtDEh3DZaIAGHCa/qN7Y8esX+su76uN7W7TB8SizutTVG1R6/LrMfE7zyGX5d7
	ZYnqeKy3+/dZycg5MNfPs3wrfayAf4NPcwv6jLUr89tq1u5j18pzjudczl4OWOh9
	GS8YYbDaJjLzl9AZmXtDAYb3HdiYhj16t5u5Z2GRwxlryWbt+lmfXZc7NPGMyv5D
	/CvZfta4gh1gFPMkKOaxQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277091; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:my18wQMjwdqAYfJjQ0YKO3+eQhP7XswjHIIGQFWVkANG6gb
	ilbGtZ8zObiGAXTQNfdWWX0rLT2gkX94Jv9n+I298EUY7r9sjSdG9xR9fff+b/qn
	bIFmxDFOgqCsjeLc9Zbs4milbIoqLaohyZFydQAUcwxKmfiTijY7D1af5FiZnmOV
	ysvD7svsKRmKPcZePrjV9LuqHMBNxBvhMYeiNQGngLUoX89NMMid6nsi9jg2j8VO
	mkSfcfX4Q5rE/ETk0Jd1Ib9spHsgO+96aLBHsLSlpjiBD60HKekUye+yrGeOuXxT
	jYNTKanRG1+c2YWBDMfLXXvwPfK5JlhHIvbXCoQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:x/zDVmw/gWPWHAHIz0oovQeUr7IEwTqmPVqmxNMVPPc=:krr1RTzT6/z0vUGQsIESzBAKTNI3VPdtkKzLejlnyGY=;
X-ME-Sender: <xms:o0Uga2ZC0nSvJHbTOXlNllRMn8lj7WPwsjl3r76hPm43499I2yUGIA>
    <xme:o0Uga0O9xCqs_ZdWX1JH1GBfSanzBiB2XVOvhHdmBEyzbk1LAJVrUsegEnhMnXqx6
    Sz8nhKg-EBbHiuG8HvAgFTr9Ogj5FjGwKCGaXNB4xrnxtMSoocDvUIs>
X-ME-Proxy-Cause: dmFkZTE70UNQ5CRTgmhBIpSp+OVcSdKA1dR6IvbUalCOiCyAeDeJAhrxB8fdm4B+y4eY7S
    JeU561+6H1I93ZXmwM5GRTKASg8EZqyiqJWWzlLhf7QA8zmQCVvY0P9r3M5KfkX0NrTo10
    kxXxcJUFpw81bmMQQqhogSxfQMAhN5hYK6Tm2z/Wk/jbUdkDeVxIIw3BJF7mWFSzgtGgX0
    fHIZxhtUFoCBGxZ2776z3NrlvXSDeI7xhl9wbU+ohqLlELta3R/sFA5Uv936d3OtBsJhTY
    HG/WEAk7dF5sAzwKv1P9Woq1zVMWa6DJm0bgja5C8Dq0hRQzI80IchDC6eIgs/pNzEVcds
    Twcf/dZbyLI71AtiJSocDYJ+SXpfjRFeXKaQECpyc+ahoxyGbTzSVhGyTDhSjYWKWfDX8U
    iqdcsC+QaTOs/dlBMV+HKS2htXOy7BOAZ8LaeqayHj70VdyajihylJ0MbDF7n3E5dOjKh6
    K2qTI6GhtdtJ8SdsWZ5c7nVcYOT3zDomRSZAWdtRuKcQ1sZ26MSg1I35jueODjbw8btzsd
    KIzs0zL7GuS/ZGHyz+iZmXTrK9fkbi1kFuuf5Oiabkn8qx9EoXKeEtVKl307A+zGWsp+CH
    aPNJA8zFATmhYjYwQ5HiXeBoH+/WQjFfhNUdAqCdXBjlNFHnVZ3A7SIDSgng
X-ME-Proxy: <xmx:o0Uga3DOF2lmbPOTugHZPl0WadTwV5q6_ahUIo8D6VcWI9VZQQECnA>
    <xmx:o0Uga3F9qe7gDYYWpJmmHtSfuaJNNAtYXE3JaZR_mDEKdYlH7GWmFA>
    <xmx:o0Uga-DRlmTPNp25bJ8uuGIHPzAW6OzCz8AiDvF0FVyBLNfMV7dn8g>
    <xmx:o0Uga4fdpw6m17IcdDA7VZ29og_fYFFA20WG8U1G-Nb9ycQWlzWIMA>
    <xmx:o0Uga1bEfRKt9ymNEQfTrFMAVZx_Y8eXHsiXClKt-P4pYI337hxPLNsU>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4AE24B6006F; Mon, 14 Dec 2026 14:38:11 -0500 (EST)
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
Date: Mon, 14 Dec 2026 14:37:50 -0500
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
Message-Id: <20261214-b4-ofd-seals-v1-5-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 05/13] fs: add F_OFD_SEAL_IOCTL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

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
 drivers/tty/tty_io.c           | 12 ++++++++
 fs/ioctl.c                     | 52 ++++++++++++++++++++++++++++++++++
 fs/ofd_seals.c                 |  3 +-
 include/linux/tty.h            |  3 ++
 include/uapi/linux/ofd_seals.h |  2 ++
 io_uring/uring_cmd.c           |  6 ++++
 6 files changed, 77 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 150052f6d9dbf..fc16d9f8fa10e 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -739,6 +739,18 @@ int tty_hung_up_p(struct file *filp)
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
+	return filp->f_op->unlocked_ioctl == tty_ioctl ||
+	       filp->f_op == &hung_up_tty_fops;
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
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 7e5992043f182..18765ad7438ae 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -19,7 +19,8 @@
 #include <linux/user_namespace.h>
 
 #define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
-				 F_OFD_SEAL_META | F_OFD_SEAL_SEAL)
+				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META | \
+				 F_OFD_SEAL_SEAL)
 
 /*
  * The seals that this kind of file takes.  A directory takes none, because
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
diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seals.h
index 7dfcfe38ef67f..df72c9324dde0 100644
--- a/include/uapi/linux/ofd_seals.h
+++ b/include/uapi/linux/ofd_seals.h
@@ -20,6 +20,8 @@
 #define F_OFD_SEAL_REOPEN	0x0002
 /* the file status flags except for O_NONBLOCK, the owner and the signal stay */
 #define F_OFD_SEAL_FLAGS	0x0004
+/* no ioctl() except for a few harmless ones */
+#define F_OFD_SEAL_IOCTL	0x0008
 /* no fchmod(), fchown(), fsetxattr() and the like */
 #define F_OFD_SEAL_META		0x0040
 /* no more seals can be added */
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

