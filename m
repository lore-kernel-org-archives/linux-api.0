Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452467;
	b=AOt0XCgrrEiUzYqPRktUhFusTTIkGB3g1IYUel+uVZfuD77+IaGr8MX+vmjhPVUwbRoZ
	 jdfSYWBNkUKQms1dK/571PO6OWWQqk1jgcSpycKoXK9gQMbOjhLMgNOs+suSWwPMRtNTJ
	 uZp5A1oCtNBy8FgzVSh6vvPweZ8R6OG8uTLL/s5BXiFy6NztfweVuli+4y6PfdQUceStY
	 7z2llJAnbJFZSd9o9vyt3wy1oYwDaJC2f76LjKIx8/2K9kQkei+7aELBoVK3qTrn5m71u
	 dbmK7/wvmyuxRa78TkJ7gt4yuWJylkQ8QgetPZvJ2XU2fEI5KjkBaSypWtDnzojgI6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452467;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=eZ52uh1xtL6VIAyyq982/4uGbFQhTMSCDOc9w5ye73M=;
	b=EEmP4p7zbkkBmcIFeKXPyCSwuiMBrrjqYDy8vCS56pFVk4SevHd9ZClkz1UVpL8MLP+l
	 T9YERl3GtbONflk+Dmus0AJ2CmALyBJyUQQ2yw+89MzWEbMwKOhAW/ZAKKZ+59SeuS9vz
	 7lIpwy9Hq3Wd5tpOO6DbAxdf3cmQI2EzcDX+ZMxOdMo9DyaE9y7BOACcm63x0veTzS4i5
	 mPAx8HHMtqaQRNAYkxVn8WJnYD3tu6cBnHQaxLGln2DT+YWk+jK5NwdF6teIe3QLMhaY5
	 48j635PZukU5eO3oU4+NMcji9qgXir6gY6QBaCvZP0FYT2xXyOJF6r0xjk59OsFsrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Rm+pPVWI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l1CB9bWw;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4541860A263B
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4541860A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Rm+pPVWI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l1CB9bWw
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailflow.stl.internal (Postfix) with ESMTP id CA64B1300683
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 15:21:05 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-11.internal (MEProxy); Wed, 16 Dec 2026 15:21:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452460;
	 x=1797456060; bh=eZ52uh1xtL6VIAyyq982/4uGbFQhTMSCDOc9w5ye73M=; b=
	Rm+pPVWI7rfKWOMvjwvbnmRfXr+eZY6q+/gz9mT0yael0VIDKp41LlhFCS0kSQFv
	TlUzB0wj3OThObF3zt3W0Ucbzx7vaTDggUkJL9d1gyNPm61kGujQcyYNC+aWk4EX
	JLm+aAOo9ynqhKrUQBoQWK0znvJGgK+Xyf8WFkw08m6n2VI7m6/MJuiatoO0Plc/
	DGV2dMBFOye3hq910nt5E7nKdc9PvLtqMMrAEmd+vNstgIxrkAUJxdu1T+drF/mO
	J3EwARoXkL9pokFtN/65czwkh+2/XGUBwdGWaIARZhI4SAKsNLwgMR70cKYlWKGH
	O+mbPpsIg4i8j0S3jQci/A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452460; x=
	1797456060; bh=eZ52uh1xtL6VIAyyq982/4uGbFQhTMSCDOc9w5ye73M=; b=l
	1CB9bWweOAlCY1ea6SR8s5jXEizcoetTq/P6j5Gj4Med/RYaCNHIWxVX358Y/zMc
	0gFYsLOw3PYuQh+2KgrKuF3SnLvyFfiS19qYETED9q4SCqcHNNWdnQHC2+3AqGk3
	GjEdlDbW4qYZpORBYnIJrJZuW5f+OozqK3x3rzDfTNlM/4QTy1bUiv3lGw8Z+NAT
	KzmuQAuvJJBTXGamfjNmSOSG+p6M9IbcYSz2YPHIZGDhFl7GXW7Z+405C8eQL5Jk
	HM5y251B1iC7sWJeUQ5MfseheD3usL7dNBeVORIR+Macp8yZBHVKp4EUCho20d6j
	u4lrY9AhI6zTGtiL8owEQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452460; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:hNwS+Jd6+eED374ZdgBSo9IVdLGv84BclizRsI0KPSPawRc
	9+kvg6Azi15V4EPnK2Ohmr4r/Ty4GWWEOWf/03Upn3YHcaEG00FHN7vJsy7R96ic
	5kS269oeXjTIdYRXd80nBuc7EDNQtBGGwX3Z17iDdGNc3/F06wZ8qcI1gqk7wM8L
	H6/Ae0piVSULvn86wd+vFG/EtMtvhnDkupoEkObQHg24zvvn/PqHLHMMvQuAa39S
	cQUXy8BFNpuRHlenZBjvmMbtsGVssbZzZh7Kr7Joyx3WhDUiYGZ/fCoT9CHW2JP7
	y4SI73r/9VUOTsITCLj7fGF5cOCQMiyr9rWPAjw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uZz1AqIUlnoueRtFx6wTIZqbTqgFrSiw4tL8UAiZMXc=:kd9h49XHI+ql6wp/G0h3e7snGDQy8RyVwFeE5boq7Nw=;
X-ME-Sender: <xms:rPIiayXbA59KO_8iyg4SEFt6dxkH6R4806QabXZiUh_Utrfx-awHYQ>
    <xme:rPIia1AZ9i4uyN-Mr-fe3YTLYNcOArzud3CGON9M2o0c9v7knMkhQcC3JGifHEVjM
    iPB0RJ0AjpbZhEg1O379IIMmp4rocv9_IeTXsYs1N0mjVe72fZsHYc>
X-ME-Proxy-Cause: dmFkZTG2aucEuZLcOdl4iGNpZ4MlcfT2tOIjWdwo1CzS3h+bWbJLIKGNnceyc8OyGSRkc2
    0e0yJmh3SDCmg+K/OPuF0NJrpPEcHUCJdwM0ehp3YbY68Vfv100llrVmcg6I7RUnUQZX9A
    0uCSvIc49zd5OWAauhYYioLazm4mx2h5iiPMqKPJEByOOxURmO8GxeY3M2JY16nM3wgWVC
    NBxgQJwx0KML3USqTSJkAeE7llNy5zIhvvR9KvqlJGBBEbDUEvdyTjgE7Y8BMqWQI6evxW
    6gja4nNl5ORYgju7PcCjsz2rgct9ke6oDGcm0GZRdJIb20oww7/4UxEA72R5p/+nhthng6
    aDhhV0Hze+JnP0qJuJVy1LScQgQHJ7JFJKlrr4x/8h1G7tEifjpS+yNsIjnqN0RJelAKQO
    zlqXT9IJ9PK+2xfRV/68+IGBHRE4oYcpl+GhTj35hvUaO2+H9Dg+kCR1KJGN9MdJuc/GkT
    Tbs7oaXfm19ZXjnQZwghsmrjWGYRgS4xLAZaC1sExnpCNaVglARyxRBPQu4hLyAa1W0I6B
    BwXvcI6x++NPfmYSa29sjxMWkrc8JG77pkSnDpROguRgIRVcvTLbLojkHp9JEpcuXK4uKp
    G6fjXoqNeQksX9YMb9XQbGMYlWknOFksB1gjwbRtR2RMA4V3Rd6od4UAAbKw
X-ME-Proxy: <xmx:rPIiaxQrYdeulaZj6Q2q9VjDusEPsv2A1n6e4XZv6_af_giYLo68xQ>
    <xmx:rPIia3pHyqo0z0FfR-UNAJNFPmd_UrHDP8ut3OjHsneGWTqU7C8eiQ>
    <xmx:rPIia3snZoe3O-BvEizJQXMUXGvC9-E1LW6efak-q9n9bbWmJQ8pvQ>
    <xmx:rPIia9JhKo5At4m7b4cp3nuVOXHhXKZLH6oV790aDCxhzsb8hpanlQ>
    <xmx:rPIiawzJSVh2enczAWntxMk7ZdIZveLrA3pzwetzVSNN1_iUCOJtZakz>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 81A2FB60072; Wed, 16 Dec 2026 15:21:00 -0500 (EST)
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
Date: Wed, 16 Dec 2026 15:20:40 -0500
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
Message-Id: <20261216-b4-ofd-seals-v2-6-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 06/15] fs: add F_OFD_SEAL_IOCTL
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
 drivers/tty/tty_io.c       | 13 ++++++++++
 fs/ioctl.c                 | 52 ++++++++++++++++++++++++++++++++++++++
 fs/ofd_seals.c             |  2 +-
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
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 275bbe6f3ed73..b652e6d0ade56 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -18,7 +18,7 @@
 #include <linux/user_namespace.h>
 
 #define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
-				 F_OFD_SEAL_META)
+				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
 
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
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 8a73f8989ce5b..54f3bdd6c2996 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -101,6 +101,7 @@ struct delegation {
 #define F_OFD_SEAL_REOPEN	0x0002	/* prevent opening the file again */
 #define F_OFD_SEAL_FLAGS	0x0004	/* prevent changes of the file flags */
 #define F_OFD_SEAL_META		0x0008	/* prevent changes of the inode */
+#define F_OFD_SEAL_IOCTL	0x0010	/* prevent most ioctls */
 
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

