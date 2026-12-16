Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452457;
	b=dqXTp7BhWfLpJs9fQmoQweFomI0wNS9Z8xrtvWDkpMy6USfkMu0POjmUxf2cnUVVTsAg
	 XcG/V0Q3bxKHJXUrC+gKxaV2dzm5DOtBQnmKNno6FucaxsQy/FFsHqRYemAbSDypYI8yn
	 DW5/5dQ45kO7PTN10cc1z6JeaSCyn+vlXpIUczhawiWxGzLw+AKz6cMTcs28CVFgTvG+L
	 liUR6L8o3kbrD1aea3perre1431TYnqSKxbTg/PiarM2ltvZcoysvg2Bya+TOmMy/CuXs
	 YYvaJmA0bov9vhR0FR0iJFGk6H7UNtRrZCWQHp/EKgP9FsemMlwYEcvKhZtfZSdRshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452457;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=i1k441OY1zFU1e9uGlxkGLzpg7qciI4mYYLjCkKMqFI=;
	b=y3dyh/WXzBBhd5+FWYM/+6vPBztHteVQGCcF5SoNyga94EK8kueRDKOaIwonF2xUvNCD
	 gqDdoO8dh69k2a6075mkZuSsyYuM4VE9/+rTo/OwQfb37L9bVq7ooD/Tfa0Cpl8a0CtKo
	 U8i3JznzO7+uycbBncNvTxOceaScGGjiS5+tHxsVsUWl3/IVBkjIBBYnBWiaPUmwAf18E
	 WiHrXw2YVeivVzesUOEExcvqvY6LeB3p9JFE9QVvgU9HN4okTddZIV3Bv3q3VhGvCB2Zr
	 XvEfHRk9PU93UU98vAvF7045ldIA3nGbYQS7epw/5vchS6zKZPwz+hABNQJX66xS6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZS67sO4u;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cFlyjapO;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165E1606A6BB
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 165E1606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZS67sO4u;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cFlyjapO
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id CE91D1300664
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 15:20:53 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:20:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452449;
	 x=1797456049; bh=i1k441OY1zFU1e9uGlxkGLzpg7qciI4mYYLjCkKMqFI=; b=
	ZS67sO4uTDQ083HckquMWxQWPoeiOBBpuirsmpfZb0MEBxr8y+K0twfnOyf9tdU3
	OIBkvSyZhqOlCp44NaLBhjmJoEwn+LIyYId0G58LtIshd5hmB6IwqCDmG04vVpvY
	KMRZho+isOnGI71983guYZ3m0nSqGVo0cufL070NAM553W0lQNy/XNk+FDd41xc5
	GpqFXvV7cvtoD8q1Bu7hMBf537MPHmhRxlIN2zVobAHKjW/ZJioO/+uwUi8qqzH0
	lgTVKBQUqKr74K3P0b2uTa8aVD7kRH+nhArmGkh3exJMgGR+GWj47Oi69kztWWfu
	RXSgFXV8F6npzNLIWjPF2w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452449; x=
	1797456049; bh=i1k441OY1zFU1e9uGlxkGLzpg7qciI4mYYLjCkKMqFI=; b=c
	FlyjapOik3JU7p6w4dAuOuFQp9L8aSXhHhcjcqMV/Q43+RY+JLb8pDcBiy1srzIj
	Ch0iCvaDJd/fMUVjd5baDW+m0+9sQFu95x9EfogcRRW9++7mVO5Yp9UAKaxmNdqZ
	xAbjAG1g8jYA7YN9YB/dKkLUWNe86qhhW8C/iwKFg+1sCAp1f1v8UDPYg3CtnSea
	cD6Knr4YoO+5/VaDX0AnuQmfs0zQA0fwsbBm3o4E/x+eRF9zQ47qC5JD8fNyQnJI
	V1WJMSHbOpeWjF43LExKX+z8+H1GFVOUqqv46BsW3YnPiOwWg4Q49e2jSS5Xdv3Y
	828g6N+d4e+JjPRQTxK6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452449; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pVyMw1PqXETXVgsCVLInkgUqnBD0VYAchuIJhAAijxKGapp
	+91Y3ly6dIzAH4i01SBmzevLQztlEpYX7dTRNjMj0XnpNLbPdEYugz8rPL81TEP2
	9uKQcwNODKlF0JzuyOVhMNnSs/0oX650gri2vEusj/Bl0YsM06y+jNbAtwK7FkGz
	TVEmB+9KLq0yQGoMN4jtrlgWIfP3eXJYP2gOccLP5GE1k7QxCa1RnFLBQs+o3PJe
	DQZYNoTrarEnh0SHHIPNrN7gI/AIc9ZWvceT6imAQmYGjnwBMFDUIH1JOzKDh9Xo
	WW+vb27R6GYX67HxXIYg95oNAvbd+joWF+6a6Mw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4PSn1Br2o2fQrCZwOO0UW6aBvgu6WQXyvxVgB9qvPVs=:Byt35pJU8lMyJrbeWUTwR3DGPJgy/WHPS75x3JObXfM=;
X-ME-Sender: <xms:oPIia8WG0bbwlKolfijHhYxDPpZPDLfHoX2KtKwepNn5Ce5mhpWI5A>
    <xme:oPIia7YzdgXFU2NuG6zI3C0dZoPMGkEzxQNIqCu5eua-gPSejEng2wPcMuWYz_cXa
    cEF1-O0kjeczipUMM2kVQwaWWo2mqw104Dk68sE8ZTTeCgIRrqDeypF>
X-ME-Proxy-Cause: dmFkZTFmjcpAmmsUAR+Rf7YrBOqQf0vd1akUcoA0mE/N/iiTkPwUFeQVRYKsbUPeLZhlRq
    yv9hjuuiLnQuBsa1LWENH5AL0zuT3QEEDSkkq1W8wybawg2IJDqRuvhZUodc/SnaDrVMO0
    ggKo5IK47JbZEEHI8zW8rAhATw6HeDYmNCCQSIULGQtieuzXeDhBnD20+2srtja7dJUyTX
    zJv5njYvsstLFTeqvOhhAiGDwhGt069pJvEwZLkYnM8GJFQkAEr2N46LSfKwR23Ou7RsZ3
    mlSPli2Y4HqUBxEV+wHdPCwCl6Yar1djkGB1ItRG8emcRcL/aSihvDQCbE3CNWLahQ59kA
    geN0uFYBTqWgRUWUFu75SExzvTukBvzmN3IWoAdOVTmCbBy3oAA/4XksHEk64iug+0ihbv
    2eV4xDdEolAYLUhgjgEoLOT3qPgz/WzduTS9hKnM5sG/gIYa4SjdrpvbWNZSvh9sxGULs8
    JVJSz2Dq5xcNnHE9TNcQPvhmYIiHZQLdVTdfpWFOk6FnmhiTD8WG/kj8SB7Vhl/GoiJ7QR
    3GICqU4mRfyLzoxOH5OeUCSjqKa5t7do+R8emoYRxR5vfJvmO2TQrIYQ5mf9Z5fqcadF8g
    tM2j8nMdZEgfmMICMwZveJQLIh44ZLHJU/bYL9at/Y8l3+Xacu5ls/R2tYBg
X-ME-Proxy: <xmx:oPIia5ZQ_ASWsNI5rMgVAgl7tv2kxHnakJjw9-xl_MmE8oHxxfpY6g>
    <xmx:oPIiaycazlq6MMBBI0I2YkkWJIZpQ-8SFvKKRfzk8UjspSMmL_0DIA>
    <xmx:oPIia2B0nzZVczujsqP6moaexZEfsqSaWDh5f-sJbsIHwwQh-IaD4g>
    <xmx:oPIiayW4mxLa6xSRC5HtxAfdzzI3TEBSPupF8qR21E2UG8iRvWdVTQ>
    <xmx:oPIia_EB8DYTrNHEF5ICJPhBvLoxKJeBzktTHl-q8AbR9pCW8h8nk_c3>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id BA4B1B60072; Wed, 16 Dec 2026 15:20:48 -0500 (EST)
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
Date: Wed, 16 Dec 2026 15:20:28 -0500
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
Message-Id: <20261216-b4-ofd-seals-v2-2-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 02/15] fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A task that passes a file to another one can't say what it's for.  The
other task can open the file again with a different mode, change its flags,
do any ioctl, change the inode or connect a socket to something else.

Add seals for this.  fcntl(fd, F_OFD_ADD_SEALS, seals) adds seals to the
open file, and F_OFD_GET_SEALS returns them.  They're in struct file, so
they apply to everybody who has the file, and nothing removes them.

Only the process that opened the file can add seals, or somebody who has
CAP_SYS_ADMIN in the user namespace that it was opened in.  Otherwise a
task could use them against the one that it got the file from.

The seals themselves come next.

struct file grows from 176 to 184 bytes, so it still fits into three cache
lines.  FMODE_SEALED says if a file has any seals, so the hot paths don't
have to read the third one for files that don't.  That leaves two free bits
in f_mode.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/Makefile                |  2 +-
 fs/fcntl.c                 |  7 ++++
 fs/file_table.c            |  1 +
 fs/ofd_seals.c             | 86 ++++++++++++++++++++++++++++++++++++++
 include/linux/fs.h         |  5 ++-
 include/linux/ofd_seals.h  | 26 ++++++++++++
 include/uapi/linux/fcntl.h |  7 ++++
 7 files changed, 132 insertions(+), 2 deletions(-)
 create mode 100644 fs/ofd_seals.c
 create mode 100644 include/linux/ofd_seals.h

diff --git a/fs/Makefile b/fs/Makefile
index 84543545e1833..274592155298c 100644
--- a/fs/Makefile
+++ b/fs/Makefile
@@ -8,7 +8,7 @@
 
 
 obj-y :=	open.o read_write.o file_table.o super.o \
-		char_dev.o stat.o exec.o pipe.o namei.o fcntl.o \
+		char_dev.o stat.o exec.o pipe.o namei.o fcntl.o ofd_seals.o \
 		ioctl.o readdir.o select.o dcache.o inode.o \
 		attr.o bad_inode.o file.o filesystems.o namespace.o \
 		seq_file.o xattr.o libfs.o fs-writeback.o \
diff --git a/fs/fcntl.c b/fs/fcntl.c
index d83c3f929bc61..35f4808993cbe 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -24,6 +24,7 @@
 #include <linux/pid_namespace.h>
 #include <linux/user_namespace.h>
 #include <linux/memfd.h>
+#include <linux/ofd_seals.h>
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/rw_hint.h>
@@ -558,6 +559,10 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 	case F_GET_SEALS:
 		err = memfd_fcntl(filp, cmd, argi);
 		break;
+	case F_OFD_ADD_SEALS:
+	case F_OFD_GET_SEALS:
+		err = ofd_seals_fcntl(filp, cmd, argi);
+		break;
 	case F_GET_RW_HINT:
 		err = fcntl_get_rw_hint(filp, arg);
 		break;
@@ -592,6 +597,8 @@ static int check_fcntl_cmd(unsigned cmd)
 	case F_GETFD:
 	case F_SETFD:
 	case F_GETFL:
+	case F_OFD_ADD_SEALS:
+	case F_OFD_GET_SEALS:
 		return 1;
 	}
 	return 0;
diff --git a/fs/file_table.c b/fs/file_table.c
index 666104f6ef4c6..7d982ff34147a 100644
--- a/fs/file_table.c
+++ b/fs/file_table.c
@@ -220,6 +220,7 @@ static int init_file(struct file *f, int flags, const struct cred *cred)
 	f->f_pos	= 0;
 	f->f_wb_err	= 0;
 	f->f_sb_err	= 0;
+	f->f_seals	= 0;
 
 	/*
 	 * We're SLAB_TYPESAFE_BY_RCU so initialize f_ref last. While
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
new file mode 100644
index 0000000000000..51e012838bf1b
--- /dev/null
+++ b/fs/ofd_seals.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Seals on an open file description.
+ *
+ * A seal takes one kind of control over an open file away from everybody who
+ * holds it, and still lets them use the file.  Seals are in struct file, so
+ * they bind every descriptor that refers to it, and they are never removed.
+ *
+ * Documentation/userspace-api/ofd-seals.rst describes the interface.
+ */
+
+#include <linux/capability.h>
+#include <linux/cred.h>
+#include <linux/fs.h>
+#include <linux/ofd_seals.h>
+#include <linux/spinlock.h>
+#include <linux/user_namespace.h>
+
+/* The seals that this kind of file takes. */
+static unsigned int ofd_seals_known(const struct file *file)
+{
+	return 0;
+}
+
+/* pipe_clear_nowait() changes f_mode without f_lock. */
+static void file_set_sealed(struct file *file)
+{
+	fmode_t fmode = READ_ONCE(file->f_mode);
+
+	do {
+	} while (!try_cmpxchg(&file->f_mode, &fmode, fmode | FMODE_SEALED));
+}
+
+/**
+ * file_add_seals - add seals to an open file
+ * @file: the open file
+ * @seals: F_OFD_SEAL_* values
+ *
+ * This does not check if the current task may seal @file.
+ *
+ * Return: 0 on success, or -EINVAL if @file does not take one of @seals.
+ */
+int file_add_seals(struct file *file, unsigned int seals)
+{
+	unsigned int known = ofd_seals_known(file);
+
+	if (seals & ~known)
+		return -EINVAL;
+
+	guard(spinlock)(&file->f_lock);
+	WRITE_ONCE(file->f_seals, file->f_seals | seals);
+	if (seals)
+		file_set_sealed(file);
+	return 0;
+}
+
+/*
+ * A seal binds everybody who holds the file, so a task that was only handed
+ * the file must not be able to add one.
+ */
+static bool ofd_seals_may_add(const struct file *file)
+{
+	const struct cred *opener = file->f_cred;
+
+	return current_cred()->process_cookie == opener->process_cookie ||
+	       ns_capable(opener->user_ns, CAP_SYS_ADMIN);
+}
+
+/**
+ * ofd_seals_fcntl - F_OFD_ADD_SEALS and F_OFD_GET_SEALS
+ * @file: the open file
+ * @cmd: the command
+ * @seals: the seals that F_OFD_ADD_SEALS adds
+ *
+ * Return: the seals of @file for F_OFD_GET_SEALS, or 0 for F_OFD_ADD_SEALS, or
+ * a negative errno.
+ */
+long ofd_seals_fcntl(struct file *file, unsigned int cmd, unsigned int seals)
+{
+	if (cmd == F_OFD_GET_SEALS)
+		return READ_ONCE(file->f_seals);
+
+	if (!ofd_seals_may_add(file))
+		return -EPERM;
+	return file_add_seals(file, seals);
+}
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 0b638cb096e51..a007f31b85752 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -122,7 +122,8 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 /* File supports atomic writes */
 #define FMODE_CAN_ATOMIC_WRITE	((__force fmode_t)(1 << 7))
 
-/* FMODE_* bit 8 */
+/* File has seals, see file_sealed() */
+#define FMODE_SEALED		((__force fmode_t)(1 << 8))
 
 /* 32bit hashes as llseek() offset (for directories) */
 #define FMODE_32BITHASH         ((__force fmode_t)(1 << 9))
@@ -1256,6 +1257,7 @@ static inline int ra_has_index(struct file_ra_state *ra, pgoff_t index)
  * @f_ra: file's readahead state
  * @f_freeptr: Pointer used by SLAB_TYPESAFE_BY_RCU file cache (don't touch.)
  * @f_ref: reference count
+ * @f_seals: F_OFD_SEAL_* seals, protected by @f_lock for writes
  */
 struct file {
 	spinlock_t			f_lock;
@@ -1296,6 +1298,7 @@ struct file {
 		freeptr_t		f_freeptr;
 	};
 	file_ref_t			f_ref;
+	unsigned int			f_seals;
 	/* --- cacheline 3 boundary (192 bytes) --- */
 } __randomize_layout
   __attribute__((aligned(4)));	/* lest something weird decides that 2 is OK */
diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
new file mode 100644
index 0000000000000..d3ab91fcd2d8b
--- /dev/null
+++ b/include/linux/ofd_seals.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_OFD_SEALS_H
+#define _LINUX_OFD_SEALS_H
+
+#include <linux/compiler.h>
+#include <linux/fcntl.h>
+#include <linux/fs.h>
+
+/**
+ * file_sealed - check if an open file has a seal
+ * @file: the open file
+ * @seals: F_OFD_SEAL_* values
+ *
+ * Return: true if @file has any of @seals.
+ */
+static inline bool file_sealed(const struct file *file, unsigned int seals)
+{
+	/* Most callers read the cache line of f_mode anyway. */
+	return unlikely(READ_ONCE(file->f_mode) & FMODE_SEALED) &&
+	       (READ_ONCE(file->f_seals) & seals);
+}
+
+int file_add_seals(struct file *file, unsigned int seals);
+long ofd_seals_fcntl(struct file *file, unsigned int cmd, unsigned int seals);
+
+#endif /* _LINUX_OFD_SEALS_H */
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index faa63d0b60d24..42f5e3540ee59 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -91,6 +91,13 @@ struct delegation {
 	__u16	__pad;		/* Must be 0 */
 };
 
+/*
+ * Add/Get the seals of an open file, see
+ * Documentation/userspace-api/ofd-seals.rst.
+ */
+#define F_OFD_ADD_SEALS		(F_LINUX_SPECIFIC_BASE + 17)
+#define F_OFD_GET_SEALS		(F_LINUX_SPECIFIC_BASE + 18)
+
 /*
  * Types of directory notifications that may be requested.
  */

