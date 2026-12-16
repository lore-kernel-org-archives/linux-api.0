Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452470;
	b=pcYHt5pyf01kSh7mzB1SSVjuqCnqG3CzWHn+fUfsnMD2DdVtm1LyZzfYzDaJjaqPje+D
	 g80RrR+9rXtzv/pPt0lwcmYynbgfZd2h8aa9rRG7MoyHXaJzTXtM+S3fRWGdxaJ0SsjMs
	 04mnB9AZ6YwHbHN95WWGj5pX/MKkyZ0E3YZV0WuzvQN8myHEWeAkk6/UPbWa0V0xhNXfO
	 7AiD3DQnoTcemP6OZ0Ha3J/Y3KB+JHd5ylZ/6SoRd6twHjqpeIfmgZ/LCSTn1i7rVGvdQ
	 0V5AsRP2The5MOjQaMYx0Uyh4Rx5k0hpNx7zhWcPQTEY4REE75niLw3fxfbRhNOc+LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452470;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=lRnNY9P+0E/cvLE3vaUDEYymEDqkxCydIep6wL0Y7vs=;
	b=TX4hgn7lwcd1M9WQmXdA2VNNAqoq3PEkPPpPYWn3021+kObGA5PTyex/u0GVCmGoJwSU
	 EGzfjGnXZ0cBqrBcF37ZTXtHRB3Vv12dAxpItT7omonbOItOApNb5iU3ENskw7wcBup5h
	 Qy2tVQFuZkdbyfccMoRqfaxx62dyNd10llvzGKwW6irjWo3sZ3XeO7odvTL+GdkDPNPKC
	 CHUQ0yyHInv50JQ2R6ZrgufaTgCV9vpu4fP32YMDbtDfHOmJ0li7ii1MGvQyFChkMFcNX
	 +k4Y5x3CiQSZONN/4rHP0XmHAYOTgNPLIg2CX37jNG2/lQBje+uvCyBYPs4rGA4nYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AOKbMS6T;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bRlaFlxK;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199AF606A6BB
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199AF606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AOKbMS6T;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bRlaFlxK
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 9EFA91300672
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 15:21:03 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:21:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452458;
	 x=1797456058; bh=lRnNY9P+0E/cvLE3vaUDEYymEDqkxCydIep6wL0Y7vs=; b=
	AOKbMS6T+Zr4SIEhq+9+k/W0ZMEJf0HAfSTdZZhCJubgkO587ZQvzgCHqpT2+PPd
	lMbGlxDekcpSi+1rZnwdaF47YmrxqUYiDD9vhYmazaMsIROwpZseaDsE4mzG12yl
	JF7N/mpkB7nitPfA2rmhw2vgPAMU2930Ea8vQqMyVx52mQ7tNwV1sLXmwAxZfnk2
	t5FdfNDpxe8QgfT4P9Jtn6HYvfgaqUUs4hGP4gPMTfCbFk3sitaQqdb5oCH/y7Vb
	gBOH0MuHHRhhHrDnd/SvZH/SvsVoMFPs2L1ugQGM3xSXRmXNdQZMSLiSroF9LsMN
	tq4taCniqFUPbOSQubGiqA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452458; x=
	1797456058; bh=lRnNY9P+0E/cvLE3vaUDEYymEDqkxCydIep6wL0Y7vs=; b=b
	RlaFlxKXOlIPfsKEXmmFAVNcCsmUD6CXTg3FIdVdDZ0ZXPwlCXwHHFiiTkwMJd2c
	t54+Te7RHgdXY3kLUgCVuVi20DUcLSuxiR23GZZt1upGzZzCnCZQXvga8RrX9ELR
	SdObLrqN94Np3GiQ3YcEBr83mwBuSxwICN6hhABD8VGu6aVURhHq10bSvF5yZPHp
	U5642JaKE+vkg/1QEQ11e1S3Bgv+3YVKoEoErG6IKYfgsw2DMjWbVhORYF3p3ZDs
	UxKzNjjvulD17wJl9z24O8fEGTcHFEo96aH/1de/N/1sRpqX4O1HatyW1kZ+Q8gE
	aSwNy/YpWIJ500pWpttoA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452458; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:C+8EJmdhq1fCTYqyWTcuHp0e6F25cEnNiJzV4rgeMQMLm4c
	2rawrm/Ux2Hp8yPRb6pWcShnvsoO4C7b/sd69otmTbhosG7i6UGxdI4y8tj+HfxR
	2AItmNOyvbfbnfDLlNYh1eVZDLP6vngfx5S7w9M6jrJqGtaiDwvwd2RpB93k0iZi
	AhSmRgEy9J37WZa7a7WoeG6I3byjSWGCJhjchAeMfyveRRBGP62X7ttlvGnlDJp7
	BqwDO44iuko3NzcvcmDB83ap0UQCzyuXtUDp8Zm9VcXg5i4/DHblKzv0XC3Gjak+
	4M3B3/x84y3Ri/h0Qxi9qKb6Gla8sBdy9ac9jzg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mfz8evO0X0LOskKDRxnSRqgJoFR4xnr6NiHA9utZ9rg=:zBI8/bx3b9Lt+qbVwOQicdQitZa/JwjK9UZUhopzUdI=;
X-ME-Sender: <xms:qvIia3B7qeY8SmPBeMPtiJP62SlyQraQryjPVFHcmdXYN2xBq58YYA>
    <xme:qvIia4UC30F5mWnrPqoqofpYCZkPF-0ALDL_Z3l51PjCmWQSQ6Snq7XXchemp8_pI
    E3R158BYXLX_bHkW07nxqDFABRmS8BgZJXPvv56eOhFLfR_gbDWQpI>
X-ME-Proxy-Cause: dmFkZTETbSKZ8Le3Q0UFDLUDiOAh0NqrmDPnVQxLAW0VwmK1X3ynyB1yHa9eGKqeFIV482
    duJmIKnKfR90QJKjcDicQxMBeAOnaUwmE89PyvS5o4+kVF+qG83fiHfaa27HY2SqB6bC9N
    OFosOpodvbaw6i6QodgfR56H09h1wLTC3i4xqdcJmNuJZKaqyWjxZum2l3yh6Bc4gisHJf
    fC3DAi8YlDtlesTJE2/sdGJ6yIPiRHq+Z3hKzBnw+zph5wPTdCBm5D9C/Xs3bMwRLRXQ6d
    kP67xqReY0Qw3GvNG6YzlJlmRu028sBEUwX5RAkZrIxU5i9qw1q7EekIw/RxWSWWzEoXrz
    Rll+Fa4tHJCRiVHjQoMgOPHXEJmw/jRJRCCNUblT7N9zwEQq/iOdVX+gwqZG30jN8SqrZd
    v5tzIypWv3opskLWuJ27HB0wKaltaPBJImrjH++apX4pkhGsLZxSNFNbzH92xVgrtGbu0z
    r3yau5OBN0LJwxLp6JCYmcnF0GmMT9dtTkOS05q1nxnU8LrueR0RYl+Zb9KHjnenz1JSSu
    lM4cdyoUByc02rJ1k+klcTNndGfXL54UjlvQX6dO84klPLnNjsXQyQSDzaCNvo2R0SNW5Z
    3ASwZWrsxl92orTyY6KqUQB8A4c+OTF0DCxXGFtlkBhW0GkTe9LznG81gA8w
X-ME-Proxy: <xmx:qvIia9Ocl0guJ-EW5PiFrg7x-ZO3zueyqOPX2w-rltEjt2mhvSpnng>
    <xmx:qvIia7V2NsrPm1IG5d5fJWZgtN2deeVJ297bQcJ5zhsjNRdrDkbkNw>
    <xmx:qvIia1ovZJmwdgCeabsYFT24lRqFjklSoIlUjrCPhlg6VuOQ-n0VPg>
    <xmx:qvIiaxdNlngSbFZxD9rSAbDGpGE1wFlBS6lcPrKwugscBJR1QCNQCA>
    <xmx:qvIiaxTJXYdApbR41JoHduNL8DsigkFuHeQa6Dg04FoKpTTYVIM23esM>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4E08CB60070; Wed, 16 Dec 2026 15:20:58 -0500 (EST)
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
Date: Wed, 16 Dec 2026 15:20:37 -0500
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
Message-Id: <20261216-b4-ofd-seals-v2-5-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 05/15] fs: add F_OFD_SEAL_META
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A task that's only supposed to read and write a file may also be able to
change its mode, owner, xattrs and so on, if it runs as the right user.

Add F_OFD_SEAL_META, which makes fchmod(), fchown(), fsetxattr() and
everything else that uses the open file to change the inode fail with
EPERM.  That includes things like F_SETPIPE_SZ and the seals of a memfd.

fchmodat() and the like with an empty path already fail because of
F_OFD_SEAL_REOPEN.  Ioctls of a file system, such as FS_IOC_ENABLE_VERITY,
still work.  F_OFD_SEAL_IOCTL is going to be for those.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/fcntl.c                 | 13 +++++++++----
 fs/file_attr.c             |  7 +++++++
 fs/ofd_seals.c             |  3 ++-
 fs/open.c                  |  5 +++++
 fs/utimes.c                |  3 +++
 fs/write_streams.c         |  3 +++
 fs/xattr.c                 | 11 +++++++++--
 include/uapi/linux/fcntl.h |  1 +
 8 files changed, 39 insertions(+), 7 deletions(-)

diff --git a/fs/fcntl.c b/fs/fcntl.c
index 7a693a6e6366f..06daf9dde1ff4 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -474,15 +474,20 @@ static bool fcntl_sealed(struct file *filp, unsigned int cmd, unsigned long arg)
 	case F_SETSIG:
 		return file_sealed(filp, F_OFD_SEAL_FLAGS);
 	/*
-	 * Taking a lease or a dnotify watch can change the owner and FASYNC.
-	 * Giving one up is fine, because whoever breaks the lease waits for it.
+	 * Taking a lease or a dnotify watch can change the owner and FASYNC,
+	 * and a lease is on the inode.  Giving one up is fine, because whoever
+	 * breaks the lease waits for it.
 	 */
 	case F_SETLEASE:
 		return (int)arg != F_UNLCK &&
-		       file_sealed(filp, F_OFD_SEAL_FLAGS);
+		       file_sealed(filp, F_OFD_SEAL_FLAGS | F_OFD_SEAL_META);
 	case F_NOTIFY:
 		return (arg & ~DN_MULTISHOT) &&
 		       file_sealed(filp, F_OFD_SEAL_FLAGS);
+	case F_ADD_SEALS:	/* the seals of a memfd are on its inode */
+	case F_SETPIPE_SZ:
+	case F_SET_RW_HINT:
+		return file_sealed(filp, F_OFD_SEAL_META);
 	default:
 		return false;
 	}
@@ -617,7 +622,7 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 			return -EFAULT;
 		/* like F_SETLEASE, see fcntl_sealed() */
 		if (deleg.d_type != F_UNLCK &&
-		    file_sealed(filp, F_OFD_SEAL_FLAGS))
+		    file_sealed(filp, F_OFD_SEAL_FLAGS | F_OFD_SEAL_META))
 			return -EPERM;
 		err = fcntl_setdeleg(fd, filp, &deleg);
 		break;
diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36c..73a0a41b7eac2 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -7,6 +7,7 @@
 #include <linux/export.h>
 #include <linux/syscalls.h>
 #include <linux/namei.h>
+#include <linux/ofd_seals.h>
 
 #include "internal.h"
 
@@ -334,6 +335,8 @@ int ioctl_setflags(struct file *file, unsigned int __user *argp)
 	unsigned int flags;
 	int err;
 
+	if (file_sealed(file, F_OFD_SEAL_META))
+		return -EPERM;
 	err = get_user(flags, argp);
 	if (!err) {
 		err = mnt_want_write_file(file);
@@ -365,6 +368,8 @@ int ioctl_fssetxattr(struct file *file, void __user *argp)
 	struct file_kattr fa = {};
 	int err;
 
+	if (file_sealed(file, F_OFD_SEAL_META))
+		return -EPERM;
 	err = copy_fsxattr_from_user(&fa, argp);
 	if (!err) {
 		err = mnt_want_write_file(file);
@@ -468,6 +473,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __user *, filename,
 		CLASS(fd, f)(dfd);
 		if (fd_empty(f))
 			return -EBADF;
+		if (file_sealed(fd_file(f), F_OFD_SEAL_META))
+			return -EPERM;
 
 		filepath = fd_file(f)->f_path;
 		path_get(&filepath);
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 096ffc1e46a22..275bbe6f3ed73 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -17,7 +17,8 @@
 #include <linux/spinlock.h>
 #include <linux/user_namespace.h>
 
-#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS)
+#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
+				 F_OFD_SEAL_META)
 
 /*
  * The seals that this kind of file takes.  A directory takes none, because
diff --git a/fs/open.c b/fs/open.c
index 132e5c2fa01e6..876fa2d0c9dd4 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -33,6 +33,7 @@
 #include <linux/compat.h>
 #include <linux/mnt_idmapping.h>
 #include <linux/filelock.h>
+#include <linux/ofd_seals.h>
 
 #include "internal.h"
 
@@ -706,6 +707,8 @@ int chmod_common(const struct path *path, umode_t mode)
 
 int vfs_fchmod(struct file *file, umode_t mode)
 {
+	if (file_sealed(file, F_OFD_SEAL_META))
+		return -EPERM;
 	audit_file(file);
 	return chmod_common(&file->f_path, mode);
 }
@@ -890,6 +893,8 @@ int vfs_fchown(struct file *file, uid_t user, gid_t group)
 {
 	int error;
 
+	if (file_sealed(file, F_OFD_SEAL_META))
+		return -EPERM;
 	error = mnt_want_write_file(file);
 	if (error)
 		return error;
diff --git a/fs/utimes.c b/fs/utimes.c
index e22664e4115f6..3bcb1ceefce1c 100644
--- a/fs/utimes.c
+++ b/fs/utimes.c
@@ -8,6 +8,7 @@
 #include <linux/compat.h>
 #include <asm/unistd.h>
 #include <linux/filelock.h>
+#include <linux/ofd_seals.h>
 #include "internal.h"
 
 static bool nsec_valid(long nsec)
@@ -113,6 +114,8 @@ static int do_utimes_fd(int fd, struct timespec64 *times, int flags)
 	CLASS(fd, f)(fd);
 	if (fd_empty(f))
 		return -EBADF;
+	if (file_sealed(fd_file(f), F_OFD_SEAL_META))
+		return -EPERM;
 	return vfs_utimes(&fd_file(f)->f_path, times);
 }
 
diff --git a/fs/write_streams.c b/fs/write_streams.c
index da9d4a62d63b6..214d926722df9 100644
--- a/fs/write_streams.c
+++ b/fs/write_streams.c
@@ -7,6 +7,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/mount.h>
+#include <linux/ofd_seals.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
 #include <linux/write_streams.h>
@@ -237,6 +238,8 @@ static int ioctl_write_stream_set(struct file *file,
 		return -EINVAL;
 	if (IS_IMMUTABLE(inode))
 		return -EPERM;
+	if (file_sealed(file, F_OFD_SEAL_META))
+		return -EPERM;
 	if (!inode_owner_or_capable(file_mnt_idmap(file), inode))
 		return -EPERM;
 
diff --git a/fs/xattr.c b/fs/xattr.c
index 49ac80432b0c2..e3c165947f61f 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -23,6 +23,7 @@
 #include <linux/vmalloc.h>
 #include <linux/posix_acl_xattr.h>
 #include <linux/rhashtable.h>
+#include <linux/ofd_seals.h>
 
 #include <linux/uaccess.h>
 
@@ -701,8 +702,11 @@ static int do_setxattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 int file_setxattr(struct file *f, struct kernel_xattr_ctx *ctx)
 {
-	int error = mnt_want_write_file(f);
+	int error;
 
+	if (file_sealed(f, F_OFD_SEAL_META))
+		return -EPERM;
+	error = mnt_want_write_file(f);
 	if (!error) {
 		audit_file(f);
 		error = do_setxattr(file_mnt_idmap(f), f->f_path.dentry, ctx);
@@ -1114,8 +1118,11 @@ removexattr(const struct mnt_idmap *idmap, struct dentry *d, const char *name)
 
 static int file_removexattr(struct file *f, struct xattr_name *kname)
 {
-	int error = mnt_want_write_file(f);
+	int error;
 
+	if (file_sealed(f, F_OFD_SEAL_META))
+		return -EPERM;
+	error = mnt_want_write_file(f);
 	if (!error) {
 		audit_file(f);
 		error = removexattr(file_mnt_idmap(f),
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 40efe4c45fe4c..8a73f8989ce5b 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -100,6 +100,7 @@ struct delegation {
 
 #define F_OFD_SEAL_REOPEN	0x0002	/* prevent opening the file again */
 #define F_OFD_SEAL_FLAGS	0x0004	/* prevent changes of the file flags */
+#define F_OFD_SEAL_META		0x0008	/* prevent changes of the inode */
 
 /*
  * Types of directory notifications that may be requested.

