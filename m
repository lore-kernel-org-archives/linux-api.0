Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606775;
	b=pk+TlSTeMPdBhqOWLXrf9614Pw3MO/CBr63JSXAXN9DwpSth6MA5wLR6Pl1AcXIvUodt
	 zPih4rxFMYnkRjS6YOA1GskEWgWbA7rPisRKjtbokcreBf6tE66txP8OYoirsYhAgahFx
	 T4JiNb18m3/ntSKYOOTm0c9gsg8S4w8RlmsARTe8rZeUVDuXP9816v+3H9aGnZmU7RJG/
	 vlVmqTYqK1Z3epQ8msAmYZZyiVCmFxC964FU0H5OS1rL5EeCAKFTszmnjj0LRn/mKC80w
	 UyZoHpiU6G0aHuBNVASjKUDWLfj4jhMAN83tf2IkKcri3BGAKtRlBdbA3bnwg/AUUww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606775;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=EbWyVfqJIYcF5ebRbA9Huqb98KOE893pXdmpoIbgvLI=;
	b=3gB6/kEF4br5TzzE+5ilQ1qoajULK2tYNjs593mspXyLoYiW8oE3PPUdxvTl6qRzPH85
	 XTMCZTqu0S1E+/RiFsM5W2HNRN5wBIXnm+VOLqmOCubbALfG9zGfkkBSikZMCyFTNsmqa
	 3+y1zSL1jU/o3nrMbMCO24TmnAxbLtYiMAY+updrGaci09vWYC3xqZcYWXVXOMiBxxd6d
	 cJvT6jH1M8d0R2el6lNLit41DTfoV+GP2TtKr3VmSpdsNqxLhAWLiEtdT5L77crrkl9tN
	 k9mJl0Lb9fzNLzVXxn/t8wzi35JmwuPsTTieKcujiEui+5Fo3Y4+41P4FUjyCF06nBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=p0MYoyfc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=w+EIKiWe;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C81960A3825
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C81960A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=p0MYoyfc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=w+EIKiWe
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id C80FC1300904
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:12:39 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:12:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606755;
	 x=1797610355; bh=EbWyVfqJIYcF5ebRbA9Huqb98KOE893pXdmpoIbgvLI=; b=
	p0MYoyfcc46p4f74VOasKI4lxHpXh96BH8dc42bzQbzuW5MSavdp9xa6wqnJkd+u
	NyJmqdeNgK0zazh9CsKWSBqqpX13Hweu+iUqFmVOdOS7eTbVBnz+vU5TznrQCI+f
	4XfcRCaXSl28dp8QGnjKZz4Iv/k6Ykdq/k9RZp0PxFKo82jzSspdaECZnND4p9xj
	s/WAhs/K8YcWjNB609v7ebr+3tZfZ/qN1Vv1ZFv4ldVSG4SgcCi4JWbWDoIzYofB
	YWQ8gpMWbDQW4PVnkTFecKmyOEqMXw5TzeMtXdydhGuWIeG49a5o/DyWFGJzrEAW
	CML3+/G5HTg28sB+VeHDHg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606755; x=
	1797610355; bh=EbWyVfqJIYcF5ebRbA9Huqb98KOE893pXdmpoIbgvLI=; b=w
	+EIKiWefDURE0ahp8w0ValLipl2I4tPnjYKZIeQGwnua8Tib3BE8pZfZvVq6ZXbO
	b8YwCx7zPLpL0+lEMYrECBjFO+gizbJEn23fzh+xNnluwFIZeZN5Xs2RSqgEz8K0
	gbh28TvFT5g66eh5KoX1823IM8nkrPaKOFObVmYn/+bQtcHHv+TKC/A36eDSou+C
	QbuCjNrEoQsUVUhC4wEUlr8XlheZEWKIYWY/8x2NOQJTHF8eIoBtgiGuhC4JSc0s
	NAJGdk7rKW2fz/rTP2gtobGJwg4+ejTB9pXfe6cwPNFt1hrmnfob3db7xffTKLA7
	nXNjUIwhTy9AQK8t1lCgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606755; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Xf7T33MiX7wC8SlndEpdedgGcsfo8twn6jRMS8HLZfeBMu6
	JbjBydoL3JOY84wJ1XrE2nyzSUpmCL3/il9E5v7fsEHMgtHKwh+d58xGPLUvBNvr
	jGbx+iHvirHtSh6dk/mTMv4SwLMYI0BnoVSt4tkrbvOE5By3YQrs7YA1hAF2iVT5
	JRrVPIZ5yQb9ExhNjXaaCw8BcgUzGpi3+2tyLMrLQr7de5eGvyu38rI0T5nVTQtl
	7wFcuPxW9PcCBybM0otz0oXfyF3wdOrTDKYt0Rf8YxQeS8o3mrjoFgvjXt+6wRgS
	/YVoEOv44h7ZSXQ6h1zchv3KhIwcZEvYeHMUd8Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OuGydAUjGG7pzuk6npT8re28MZdPL8iD0S8d6nTj6i0=:xpWU6BQnczaWSHjNFW5iFvePwypfUbKrqwQw3vhZzio=;
X-ME-Sender: <xms:Yk0la1tLgc1VqOjLIbCbt4Dixn1nhh6E9R9gru2K5m7mKgWvIoBtcw>
    <xme:Yk0la5SrM-fPlEBU5Umc7bCknMFWr160tnABFYZ3yeQCFOIrYil-Rhe0_qDobTyhP
    97DkttSa0IT86-EmY5XX8JINteU6Vki2_SA0lRhfx48CkHOg7Eynb0wXA>
X-ME-Proxy-Cause: dmFkZTEs4nT7uEFoz4Iq+VbI06kQIq0XhHVmPtWKKEHadXz/QSCwUrNWX8yEJE3E10RMgf
    BMQZhsdvRRLLZeHWtBoTEKEOWr4f7HgY12pMG5qFeW6hWYo6Y94Igu9M73AYCeHNZmq0u0
    HyLVvyQPd2uZXJ5RdlunvBODtRx/0Pl0t28muP9qO9YUciZdWn72aDSw8jsfDrZ6+QydXj
    uvflOB8IKoDt2BS9EnpOuvC8QxSFdUJyHGblPy9lxGvL93xA+PeDz/bsvmkd2eie44lUSJ
    gy++jBwENJ3ufj3mLaFAegBQKeK+NIry9LVDWHtHYCtAwvbygIghYSUIWDClL9iqDxFhoR
    JGb/WdXBNXPrljYY6G7+sMNDIhysgFFqYoTLSsXrhqzVD7F5Pu2BHAO0JyDu5VduMvmWUe
    TR7AcRShXHo0J8XdGNbyHG8D/q+y6RZDkaVS2r2yBN4I5d+Pwl/12Mq7UwUIPB+F0NcPZx
    qdxJSfOkILH1i7ai0WHRdn+xH6bKoSGPaHlwPaAx9VETpW79dBDJip3yDdMAlD0Vz+ijjJ
    8uVQfH2MQntVS/l8A9CP1fL0oUS/TMJwvsmLcjVnGqRlloQ3G+5anbZJabiFqSHj3xvArW
    tauhLHHcMAI3rSMbBDuyCrzXRmzChydWpKidWlgL5SifOaed0n07DN2cBR4g
X-ME-Proxy: <xmx:Yk0la-lyL3f1tOmCtXxy2RgU-RWwy7zwjBcFyjpvgxDfcmcei9rwrA>
    <xmx:Yk0la8KLpvAEKsTg5nlD1Kbi3qb6c4JKv1gdZsJl2IIxd00AKArPmA>
    <xmx:Yk0laypD3hwTwiiD_qcq7OG4f_LeUl2Cr1O4z3Y9126Iqa4IZ8qbLA>
    <xmx:Yk0la_71rrB8iCveQzTB6Yd4lMEMVcjdIPaITJTUERcIIWfEUeKbgA>
    <xmx:Y00la5QwnM_0U-O1uhxBLONsQ6nOHE3VABe_l3jYZ_NoRaOYoW0EId4Z>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3E4C3B6006F; Fri, 18 Dec 2026 10:12:34 -0500 (EST)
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
Subject: [PATCH RFC v3 02/15] fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS
Date: Fri, 18 Dec 2026 15:09:37 +0000
Message-ID: <20261218-b4-ofd-seals-v3-2-93593b025d9b@bacik.io>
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

A task that passes a file to another one can't say what it's for.  The
other task can open the file again with a different mode, change its
flags, do any ioctl, change the inode or connect a socket to something
else.

Add seals for this.  They're in struct file, so they apply to everybody
who has the file, and nothing removes them.  fcntl(fd, F_OFD_ADD_SEALS,
seals) adds seals to an open file, and F_OFD_GET_SEALS returns them.

The next patch lets openat2() open a file that has its seals from the
start.  That's the better way, because nobody else can be using the file
yet.  But some files have to be set up before you can seal them.  You have
to bind a listening socket, and do TUNSETIFF on /dev/net/tun, and the
seals forbid both.  After that it's too late for openat2(), because you
can't open a socket again, and if you open /dev/net/tun again you get a
different one.

So fcntl() is only for those: sockets, character devices, and anonymous
files like an eventfd, which you can't open at all.  For all others it
fails with EOPNOTSUPP.

Only the program that opened the file can add seals, or somebody who has
CAP_SYS_ADMIN in the user namespace that it was opened in.  Otherwise a
task could use them against the one that it got the file from.  And once
the program has dropped privileges it can't anymore, because a child that
still has them could be using the same file.  That's if it has another
euid or egid, or fewer capabilities than when it opened the file, much
like commit_creds() decides if a process stays dumpable.

The seals themselves come after that.

struct file grows from 176 to 184 bytes, so it still fits into three cache
lines.  The seals are in the first one, which everybody reads anyway.
f_owner has to move to the third one for that, but it's only used for
signals, leases and the like.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/Makefile                |  2 +-
 fs/fcntl.c                 |  7 +++
 fs/file_table.c            |  1 +
 fs/ofd_seals.c             | 99 ++++++++++++++++++++++++++++++++++++++
 include/linux/fs.h         |  8 +--
 include/linux/ofd_seals.h  | 29 +++++++++++
 include/uapi/linux/fcntl.h |  7 +++
 7 files changed, 149 insertions(+), 4 deletions(-)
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
index 0000000000000..66ab0e3a02f84
--- /dev/null
+++ b/fs/ofd_seals.c
@@ -0,0 +1,99 @@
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
+#include <linux/dcache.h>
+#include <linux/fs.h>
+#include <linux/ofd_seals.h>
+#include <linux/spinlock.h>
+#include <linux/user_namespace.h>
+
+static unsigned int ofd_seals_known(const struct dentry *dentry)
+{
+	if (d_is_dir(dentry))
+		return OFD_SEALS_DIR;
+	if (S_ISSOCK(d_inode(dentry)->i_mode))
+		return OFD_SEALS_SOCK;
+	return OFD_SEALS_FILE;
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
+	unsigned int known = ofd_seals_known(file->f_path.dentry);
+
+	if (seals & ~known)
+		return -EINVAL;
+
+	guard(spinlock)(&file->f_lock);
+	WRITE_ONCE(file->f_seals, file->f_seals | seals);
+	return 0;
+}
+
+/*
+ * A file that can be opened again gets its seals from openat2(), which gives the
+ * caller an open file that nobody else uses yet.  Only the others are sealed in
+ * place: sockets, devices, which may be another one the next time, and anonymous
+ * inodes, such as an eventfd.
+ */
+static bool ofd_seals_in_place(const struct inode *inode)
+{
+	return IS_ANON_FILE(inode) || S_ISSOCK(inode->i_mode) ||
+	       S_ISCHR(inode->i_mode);
+}
+
+/*
+ * A seal binds everybody who holds the file.  So a task that was only handed the
+ * file must not be able to add one, and neither must the program that opened it
+ * once it has dropped privileges, because others may use the file with them.
+ */
+static bool ofd_seals_may_add(const struct file *file)
+{
+	const struct cred *opener = file->f_cred, *cred = current_cred();
+
+	if (cred->process_cookie == opener->process_cookie &&
+	    cred->user_ns == opener->user_ns &&
+	    uid_eq(cred->euid, opener->euid) &&
+	    gid_eq(cred->egid, opener->egid) &&
+	    cap_issubset(opener->cap_permitted, cred->cap_permitted))
+		return true;
+	return ns_capable(opener->user_ns, CAP_SYS_ADMIN);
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
+	if (!ofd_seals_in_place(file_inode(file)))
+		return -EOPNOTSUPP;
+	if (!ofd_seals_may_add(file))
+		return -EPERM;
+	return file_add_seals(file, seals);
+}
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 07a260bf9293b..30b4d65b2ea8d 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1242,7 +1242,7 @@ static inline int ra_has_index(struct file_ra_state *ra, pgoff_t index)
  * @f_flags: file flags
  * @f_iocb_flags: iocb flags
  * @f_cred: stashed credentials of creator/opener
- * @f_owner: file owner
+ * @f_seals: F_OFD_SEAL_* seals, protected by @f_lock for writes
  * @f_path: path of the file
  * @__f_path: writable alias for @f_path; *ONLY* for core VFS and only before
  *   the file gets open
@@ -1258,6 +1258,7 @@ static inline int ra_has_index(struct file_ra_state *ra, pgoff_t index)
  * @f_ra: file's readahead state
  * @f_freeptr: Pointer used by SLAB_TYPESAFE_BY_RCU file cache (don't touch.)
  * @f_ref: reference count
+ * @f_owner: file owner
  */
 struct file {
 	spinlock_t			f_lock;
@@ -1269,7 +1270,7 @@ struct file {
 	unsigned int			f_flags;
 	unsigned int			f_iocb_flags;
 	const struct cred		*f_cred;
-	struct fown_struct		*f_owner;
+	unsigned int			f_seals;
 	/* --- cacheline 1 boundary (64 bytes) --- */
 	union {
 		const struct path	f_path;
@@ -1298,7 +1299,8 @@ struct file {
 		freeptr_t		f_freeptr;
 	};
 	file_ref_t			f_ref;
-	/* --- 176 bytes, 16 bytes left before cacheline 3 (192 bytes) --- */
+	struct fown_struct		*f_owner;
+	/* --- 184 bytes, 8 bytes left before cacheline 3 (192 bytes) --- */
 } __randomize_layout
   __attribute__((aligned(4)));	/* lest something weird decides that 2 is OK */
 
diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
new file mode 100644
index 0000000000000..416e63dd425c5
--- /dev/null
+++ b/include/linux/ofd_seals.h
@@ -0,0 +1,29 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_OFD_SEALS_H
+#define _LINUX_OFD_SEALS_H
+
+#include <linux/compiler.h>
+#include <linux/fcntl.h>
+#include <linux/fs.h>
+
+/* The seals that each kind of file takes. */
+#define OFD_SEALS_FILE		0
+#define OFD_SEALS_DIR		0
+#define OFD_SEALS_SOCK		OFD_SEALS_FILE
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
+	return unlikely(READ_ONCE(file->f_seals) & seals);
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

