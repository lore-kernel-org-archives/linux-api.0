Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452466;
	b=0Ki/btBaU3nJcLUgxqDMfI8FRi8Wrgdey7eJIWnDpMdKLDkHQVa6qzbzjDQpcBNBKrhT
	 rpkn1bPEsAn8GNofqxyPEQBsjxNT0350n2qxId1bwNyeDEamiE/1UeM4xDX6oTx6VkDiO
	 w0NgWehk5T+6ljJFVFzyedBgKn9a1t3Ll6yS5tDK3o9bb68bBSbZdK7vGqkCqTaD5c4pY
	 8OoHwDq9vHTZDgwdt+MzXdP1mmSuq8rkOVpFWpQeHcGVE1zZ0slKCHTQhcvryY+rySLYO
	 BxC6Br2FPeqTh2eHhhV1q4VfBAlOrYtzJE2ubdHjhDnpMEOkzk3UDD61n2nYVJhJJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452466;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QQpieFl2XjlPnubdT3pRSHlNzutI3xo+AJSRP0Yw4lU=;
	b=dGalCc8cbphmcu6OvQB4U1MdnXOtpMoCaxT6yLEkGq1+5zGGUIwuIDtCOAN737HD/fjW
	 7g8ZBNPMHGfd+Yd65Cx9nBErhrT8vRQcnnnY95pGMJ3cz7znWgQYnLpRixVF0UCnWS7DF
	 MdRYZZTzbwRc2DD3VIiLWUPPFvDCCe9ZBWHhobrlIDT6bPNp8NybqxT4BJQcHfwmIdb0M
	 d1n3UjNuwT5a82pYedwyynbG47pg7l5gQStHRGECZQS1o4FHhpR3xEFYtsnwLPvLu7ITW
	 6rmzeIg5XeKeg9vXYQcoCGjYkBnFeeaydQUjjlrwRr9hdgv/q2ioFGIk4/SLHQRX+aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ogALSv4L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cHoTrsEM;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1280E60A2615
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1280E60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ogALSv4L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cHoTrsEM
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailflow.stl.internal (Postfix) with ESMTP id 97E7C1300684
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 15:20:58 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-11.internal (MEProxy); Wed, 16 Dec 2026 15:20:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452453;
	 x=1797456053; bh=QQpieFl2XjlPnubdT3pRSHlNzutI3xo+AJSRP0Yw4lU=; b=
	ogALSv4L6s4Cjng4kQHyKtqzwWVYXk/riPjmMp3qJevsbBcK2007hrBdiVHB5oe4
	4/81WaPrwAW9whTfh9yBuSbvnWcLIVLCXwOZ7c7Y5XeOsVMjntrd+1EZ/EUNJZBX
	tfHMVpfO4Mz2eVnl5vs8g3vDA0naKxGY+5QzNqODexYllUjTCNXMz3rjKaXCasBd
	YS7yCvVpEu1iafyXaT2med2o0ZWZ9uwlCNhQsZpL881+b47jo7UTY+hVdvwUBeO3
	PZFti+WyudEcTI02S6z0YNC773DrbPEMCWE1/toAKNnnpz0qaNHjtCbQlT4rNMId
	SMPaGRy5ANTm6f0m1JUPaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452453; x=
	1797456053; bh=QQpieFl2XjlPnubdT3pRSHlNzutI3xo+AJSRP0Yw4lU=; b=c
	HoTrsEMtjREyepyisANT4lDtOnsmOxBft4VAlS7E5b3oZHjirP4aML2qkEzGRtXy
	N5+trbAleTWABbKeFnBrtFFUOUW18FZoT03Zb/t+BFbh+0G02PwXVxKzDw1VJM62
	g+7HmNo95Dx3QCNAAv1UXzw8HA5Nyl2rgWk8DIGFCxZsQGC1MrIAm65KSijobCCs
	+H88xUqCbiZZBg5mIn+OTZ2PAHpd/DfG9d9CTAgMxvCSdLmrV6IwvHoH/61xEY8C
	dEZdJh8sS8uAhyXPIKSOwHCXnBaxIobh4we1ioLCXXyXph8H2hWvUBiRH4skH63x
	mhaCZCzIsgnZcrazRKjsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452453; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:f+2YNylIS4Tqa8KTnIi3b55pRaqmDfMz6EDcmFDiQ5jkj2l
	GcC/kMDQ9ePfjqi99gkCd0jWs9ZcZV42+jmvl+hQtsgprdaJHt/8nGxGrs0CbIC8
	RPDIdC5rEWedyyYQyxiKsvLJsC2BXumBMBOKhdPcKtzT7tD+4ab62ofRolRDoUIP
	B+cC313A7hXQ9rMk1Q4lEbEY+W0B/bYpFm74AN8FQA29b2B3lok5/oSPFmmm1c9s
	5nmVYIA2Rd2B9xtA/Eml2j/GNxeAEBYRjuKQo/Nx6n7GMsJ/KvNq/ZdRUs3zQe8o
	jtvW1JTQkM3HSigVTlETw8Z/oA3sXefyo/pwN6Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:67HSEtwBFJ+JjaYoYWF583E2BeUT2m2uulNDCMemOrg=:HmYtOASG1xq3OwenthXUzb/DRJfv2vakVxIYiv1bMzU=;
X-ME-Sender: <xms:pPIia_RObFpLh4UOjKD8Aw8TXvEI43BIQcHcmpD48rdExGAuLAaDBw>
    <xme:pPIia7Xj5p2tUniBUfzPCf_2Pfrs1rlFFnK_sTAyD8En8l7Mx5eHXYW9q8NXL0J56
    oUsGGVBZjJpjzrcS5eVEvBKCID4L3VQXgD2aYTN-vMkTN8rE2D6WHE>
X-ME-Proxy-Cause: dmFkZTFmjcpAmmsUAR+Rf7YrBOqQf0vd1akUcoA0mE/N/iiTkPwUFeQVRYKsbUPeLZhlRq
    yv9hjuuiLnQuBsa1LWENH5AL0zuT3QEEDSkkq1W8wybawg2IJDqRuvhZUodc/SnaDrVMO0
    ggKo5IK47JbZEEHI8zW8rAhATw6HeDYmNCCQSIULGQtieuzXeDhBnD20+2srtja7dJUyTX
    zJv5njYvsstLFTeqvOhhAiGDwhGt069pJvEwZLkYnM8GJFQkAEr2N46LSfKwR23Ou7RsZ3
    mlSPli2Y4HqUBxEV+wHdPCwCl6Yar1djkGB1ItRG8emcRcL/aSihvDQCbE3CNWLahQ59gA
    8wOJg97reR+daupH7r0T0SkR0DWoy/FQHi8pr6c1YYyFd+4u5cqOf5jzT/6nIVPAz/cuxh
    cBdkhrYQGD5fLDfsqqL9O79+ZAMQO6YByKmZIT3lsWG4XrUGduFDbigSwbGsjnmRHCk66x
    4zI0u2vIfo0s5s+1IxiVMsgUTQOAV6ZlNtizXlxd7m48c+LIh0eTI9c07iSvuqsHvnnF2O
    dsFurZ2Zn0EblJwMS9Qh0CPjuwgjvZFEJQWv3HcPoIGObMeY9e8pVsqIi/XZ7kX1P601iK
    Bha7JPCFiRS5anJuRJbm6rXQ7ZPWDqfIJQxQkNoX64K3NzLUCGk0NROoy5ig
X-ME-Proxy: <xmx:pfIia9ZXYLq5uE5ZVtKC5PBELi_hg2LS_MfW5vRAOpK_Ec9mwCIJEA>
    <xmx:pfIiaxnf50qCoWDU4fzUsMwSaDvKar8q8VKQGCYhimvsyjdi3UXp4w>
    <xmx:pfIia4jBOSXt0B_WyCpGNfPc2fDt50z_erYE6XPLwcjuEoCIx1YskQ>
    <xmx:pfIia7Q0E9EccJ_3o1C1elJb6STLcEyM8M2k17BPqmA5lm9ThegnoQ>
    <xmx:pfIia1kbXArgaun4j1JyRZNQX0NVZpvORK8EBP68SOCbgV8QWUy5hZaE>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id E8E92B6006E; Wed, 16 Dec 2026 15:20:52 -0500 (EST)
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
Date: Wed, 16 Dec 2026 15:20:31 -0500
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
Message-Id: <20261216-b4-ofd-seals-v2-3-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 03/15] fs: add F_OFD_SEAL_REOPEN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Whoever has a file can open it again through /proc/self/fd or with an empty
path, and only the mode of the inode decides how.  So the read end of a
pipe can become a write end, and a file that was passed read-only can
become writable.  The new open file doesn't have the seals either.

Add F_OFD_SEAL_REOPEN, which makes that fail with EPERM.  If a lookup gets
to an open file without walking a name, nd_lands_on_file() checks for the
seal.  stat(), readlink() and access() with F_OK still work, because they
pass LOOKUP_INSPECT.

move_mount(), FUSE_DEV_IOC_CLONE and PR_SET_MM_EXE_FILE don't do a lookup,
but can also lead to another open file, so they check for it too.
/proc/pid/map_files still works, it needs CAP_CHECKPOINT_RESTORE and
tracers use it.

All the other seals are going to add this one as well, or it would be easy
to get around them.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/fuse/dev.c              |  5 +++++
 fs/namei.c                 | 31 ++++++++++++++++++++++++++++++-
 fs/namespace.c             |  4 ++++
 fs/ofd_seals.c             | 19 +++++++++++++++++--
 fs/open.c                  |  3 +++
 fs/proc/fd.c               |  1 +
 fs/stat.c                  |  4 ++--
 include/linux/namei.h      |  4 +++-
 include/uapi/linux/fcntl.h |  2 ++
 kernel/sys.c               |  5 +++++
 10 files changed, 72 insertions(+), 6 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729cbae..fc1c1dc049b65 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -16,6 +16,7 @@
 #include <linux/miscdevice.h>
 #include <linux/pagemap.h>
 #include <linux/file.h>
+#include <linux/ofd_seals.h>
 #include <linux/slab.h>
 #include <linux/pipe_fs_i.h>
 #include <linux/swap.h>
@@ -2181,6 +2182,10 @@ static long fuse_dev_ioctl_clone(struct file *file, __u32 __user *argp)
 	if (fd_file(f)->f_op != file->f_op)
 		return -EINVAL;
 
+	/* The clone would be a second open file of the same connection. */
+	if (file_sealed(fd_file(f), F_OFD_SEAL_REOPEN))
+		return -EPERM;
+
 	fud = fuse_get_dev(fd_file(f));
 	if (IS_ERR(fud))
 		return PTR_ERR(fud);
diff --git a/fs/namei.c b/fs/namei.c
index 895dfe2a9ef8b..81af41d36e220 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -33,6 +33,7 @@
 #include <linux/capability.h>
 #include <linux/file.h>
 #include <linux/fcntl.h>
+#include <linux/ofd_seals.h>
 #include <linux/device_cgroup.h>
 #include <linux/fs_struct.h>
 #include <linux/posix_acl.h>
@@ -760,6 +761,7 @@ struct nameidata {
 #define ND_ROOT_PRESET 1
 #define ND_ROOT_GRABBED 2
 #define ND_JUMPED 4
+#define ND_SEALED_FILE 8
 
 static void __set_nameidata(struct nameidata *p, int dfd, struct filename *name)
 {
@@ -1205,6 +1207,23 @@ int nd_jump_link(const struct path *path)
 	return error;
 }
 
+/**
+ * nd_lands_on_file - tell the current walk that it gets to an open file
+ * @file: the open file that the walk starts at or is about to jump to
+ *
+ * If @file has F_OFD_SEAL_REOPEN, only a lookup with LOOKUP_INSPECT may end
+ * there.  Does nothing if there is no walk, as for readlink() of a link in
+ * /proc/pid/fd.
+ */
+void nd_lands_on_file(const struct file *file)
+{
+	struct nameidata *nd = current->nameidata;
+
+	/* a directory does not take the seal */
+	if (nd && file_sealed(file, F_OFD_SEAL_REOPEN))
+		nd->state |= ND_SEALED_FILE;
+}
+
 static inline void put_link(struct nameidata *nd)
 {
 	struct saved *last = nd->stack + --nd->depth;
@@ -2740,8 +2759,10 @@ static const char *path_init(struct nameidata *nd, unsigned flags)
 	else
 		nd->seq = nd->next_seq = 0;
 
-	nd->flags = flags;
+	/* only path_lookupat() needs LOOKUP_INSPECT */
+	nd->flags = flags & ~LOOKUP_INSPECT;
 	nd->state |= ND_JUMPED;
+	nd->state &= ~ND_SEALED_FILE;
 
 	/*
 	 * Restart the count for every attempt so that a retry after -ECHILD
@@ -2814,6 +2835,9 @@ static const char *path_init(struct nameidata *nd, unsigned flags)
 		if (*s && unlikely(!d_can_lookup(dentry)))
 			return ERR_PTR(-ENOTDIR);
 
+		if (!*s)
+			nd_lands_on_file(fd_file(f));
+
 		nd->path = fd_file(f)->f_path;
 		if (flags & LOOKUP_RCU) {
 			nd->inode = nd->path.dentry->d_inode;
@@ -2886,6 +2910,9 @@ static int path_lookupat(struct nameidata *nd, unsigned flags, struct path *path
 	if (!err && nd->flags & LOOKUP_DIRECTORY)
 		if (!d_can_lookup(nd->path.dentry))
 			err = -ENOTDIR;
+	if (!err && unlikely(nd->state & ND_SEALED_FILE) &&
+	    !(flags & LOOKUP_INSPECT))
+		err = -EPERM;
 	if (!err) {
 		*path = nd->path;
 		nd->path.mnt = NULL;
@@ -4930,6 +4957,8 @@ static int do_open(struct nameidata *nd,
 		if (error)
 			return error;
 	}
+	if (unlikely(nd->state & ND_SEALED_FILE))
+		return -EPERM;
 	if (!(file->f_mode & FMODE_CREATED))
 		audit_inode(nd->name, nd->path.dentry, 0);
 	idmap = mnt_idmap(nd->path.mnt);
diff --git a/fs/namespace.c b/fs/namespace.c
index 33d3d44a4a7d6..07a5e47ff1675 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -30,6 +30,7 @@
 #include <linux/sched/task.h>
 #include <uapi/linux/mount.h>
 #include <linux/fs_context.h>
+#include <linux/ofd_seals.h>
 #include <linux/shmem_fs.h>
 #include <linux/mnt_idmapping.h>
 #include <linux/pidfs.h>
@@ -4978,6 +4979,9 @@ SYSCALL_DEFINE5(move_mount,
 		CLASS(fd_raw, f_from)(from_dfd);
 		if (fd_empty(f_from))
 			return -EBADF;
+		/* Once it is attached, the file could be opened again by name. */
+		if (file_sealed(fd_file(f_from), F_OFD_SEAL_REOPEN))
+			return -EPERM;
 
 		return vfs_move_mount(&fd_file(f_from)->f_path, &to_path, mflags);
 	}
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 51e012838bf1b..df20ebc14767c 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -11,15 +11,23 @@
 
 #include <linux/capability.h>
 #include <linux/cred.h>
+#include <linux/dcache.h>
 #include <linux/fs.h>
 #include <linux/ofd_seals.h>
 #include <linux/spinlock.h>
 #include <linux/user_namespace.h>
 
-/* The seals that this kind of file takes. */
+#define OFD_SEALS_FILE		F_OFD_SEAL_REOPEN
+
+/*
+ * The seals that this kind of file takes.  A directory takes none, because
+ * openat(fd, ".") gives a new open file that would not have them.
+ */
 static unsigned int ofd_seals_known(const struct file *file)
 {
-	return 0;
+	if (d_is_dir(file->f_path.dentry))
+		return 0;
+	return OFD_SEALS_FILE;
 }
 
 /* pipe_clear_nowait() changes f_mode without f_lock. */
@@ -47,6 +55,13 @@ int file_add_seals(struct file *file, unsigned int seals)
 	if (seals & ~known)
 		return -EINVAL;
 
+	/*
+	 * Opening the file again gives an open file without seals, so the other
+	 * seals need F_OFD_SEAL_REOPEN.
+	 */
+	if (seals)
+		seals |= F_OFD_SEAL_REOPEN & known;
+
 	guard(spinlock)(&file->f_lock);
 	WRITE_ONCE(file->f_seals, file->f_seals | seals);
 	if (seals)
diff --git a/fs/open.c b/fs/open.c
index 6c85a78fd5db5..132e5c2fa01e6 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -475,6 +475,9 @@ static int do_faccessat(int dfd, const char __user *filename, int mode, int flag
 	if (mode & ~S_IRWXO)	/* where's F_OK, X_OK, W_OK, R_OK? */
 		return -EINVAL;
 
+	if (mode == 0)		/* F_OK */
+		lookup_flags |= LOOKUP_INSPECT;
+
 	if (flags & ~(AT_EACCESS | AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH))
 		return -EINVAL;
 
diff --git a/fs/proc/fd.c b/fs/proc/fd.c
index 09ca4a5916d37..5d87993462be8 100644
--- a/fs/proc/fd.c
+++ b/fs/proc/fd.c
@@ -191,6 +191,7 @@ static int proc_fd_link(struct dentry *dentry, struct path *path,
 	if (fd_file) {
 		*path = fd_file->f_path;
 		path_get(&fd_file->f_path);
+		nd_lands_on_file(fd_file);
 		ret = 0;
 		fput(fd_file);
 	}
diff --git a/fs/stat.c b/fs/stat.c
index 1dc5bf04ea738..258da08fd1493 100644
--- a/fs/stat.c
+++ b/fs/stat.c
@@ -292,7 +292,7 @@ int vfs_fstat(int fd, struct kstat *stat)
 
 static int statx_lookup_flags(int flags)
 {
-	int lookup_flags = 0;
+	int lookup_flags = LOOKUP_INSPECT;
 
 	if (!(flags & AT_SYMLINK_NOFOLLOW))
 		lookup_flags |= LOOKUP_FOLLOW;
@@ -579,7 +579,7 @@ static int do_readlinkat(int dfd, const char __user *pathname,
 {
 	struct path path;
 	int error;
-	unsigned int lookup_flags = 0;
+	unsigned int lookup_flags = LOOKUP_INSPECT;
 
 	if (bufsiz <= 0)
 		return -EINVAL;
diff --git a/include/linux/namei.h b/include/linux/namei.h
index 09868fda71ab6..2aae71fb39093 100644
--- a/include/linux/namei.h
+++ b/include/linux/namei.h
@@ -25,7 +25,8 @@ enum { MAX_NESTED_LINKS = 8 };
 #define LOOKUP_RCU		BIT(8)	/* RCU pathwalk mode; semi-internal */
 #define LOOKUP_CACHED		BIT(9) /* Only do cached lookup */
 #define LOOKUP_PARENT		BIT(10)	/* Looking up final parent in path */
-/* 5 spare bits for pathwalk */
+#define LOOKUP_INSPECT		BIT(11)	/* Caller won't use the file, only look at it */
+/* 4 spare bits for pathwalk */
 
 /* These tell filesystem methods that we are dealing with the final component... */
 #define LOOKUP_OPEN		BIT(16)	/* ... in open */
@@ -195,6 +196,7 @@ static inline umode_t __must_check mode_strip_umask(const struct inode *dir, umo
 }
 
 extern int __must_check nd_jump_link(const struct path *path);
+void nd_lands_on_file(const struct file *file);
 
 static inline void nd_terminate_link(void *name, size_t len, size_t maxlen)
 {
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 42f5e3540ee59..76cff3053a164 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -98,6 +98,8 @@ struct delegation {
 #define F_OFD_ADD_SEALS		(F_LINUX_SPECIFIC_BASE + 17)
 #define F_OFD_GET_SEALS		(F_LINUX_SPECIFIC_BASE + 18)
 
+#define F_OFD_SEAL_REOPEN	0x0002	/* prevent opening the file again */
+
 /*
  * Types of directory notifications that may be requested.
  */
diff --git a/kernel/sys.c b/kernel/sys.c
index b341910f24ee5..044ca24f20383 100644
--- a/kernel/sys.c
+++ b/kernel/sys.c
@@ -38,6 +38,7 @@
 #include <linux/ptrace.h>
 #include <linux/fs_struct.h>
 #include <linux/file.h>
+#include <linux/ofd_seals.h>
 #include <linux/mount.h>
 #include <linux/gfp.h>
 #include <linux/syscore_ops.h>
@@ -1979,6 +1980,10 @@ static int prctl_set_mm_exe_file(struct mm_struct *mm, unsigned int fd)
 	if (!S_ISREG(inode->i_mode) || path_noexec(&fd_file(exe)->f_path))
 		return -EACCES;
 
+	/* It could be opened again with /proc/pid/exe or PIDFD_GET_EXE. */
+	if (file_sealed(fd_file(exe), F_OFD_SEAL_REOPEN))
+		return -EPERM;
+
 	err = file_permission(fd_file(exe), MAY_EXEC);
 	if (err)
 		return err;

