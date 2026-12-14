Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277087;
	b=0h54qLbV+ymnF7GOtkqsRvV4YMW4BwUYwg0p/N9Wm54E7/L3bOlR/M70WhqadJ+yAXRm
	 h5m32g1Nk8aAn/hrcm8WaE+cCZTTpbRsrWKaQ1F5ab/3noDLnA2L55n3Ao+JHz0YxV/m+
	 gMZph2uWCELVI0WiYxzBNv2GKLsDadYGWktn7PeTWYHJMXPUvxXAvVZW3EOxDKC9JEAmC
	 s/2iZBCF2ui1+QoAEa4Ufzu5XT/AR5VXWgbradmEhuHUkcqDUf09+AxRQ5mssuEHTBFwL
	 IE18TJXuRkYlYZJHlEER32opX4IdYeFGc+9avzmO46hJxpGMo1pumcmUAgr4T7eZ0mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277087;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=YlyG2xpQUn79WDJGKqO+y+G4Jw85clU5rwHxVjs3sbI=;
	b=vjH51zI0ifZ6cpUBGH/h2A3CDbQcS99LhbuUaaGKOajIPAmzZHTpJ0ix0+j/CX+RHkS2
	 PThmwjwO39ipH6RJOtbB9DVMAfyChf2puen0OS3ydPQQPXGlJLdjGCkjhMjIIh5e0RCdn
	 j3A8jYVa9usom+gaGA6MvR8MccXq4FtbMu6mqn1glqZFKgUikbu1gZoaoLq2uulEYwCRj
	 CKhzjnMiUZFWeW5ODXXLn8SVsA01TXJc8/aIfX+UlRxforCZkU2G5gY6bsxwzSHyEoOJS
	 G6TpqJcu3eij60nGxP7A4pjDbhWN963hUtPQ9+zYgG0+CO62cu7P33CjAyGjTqQwLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="gGvd/DOi";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YTjAxMyE;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFC3606A321
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=gGvd/DOi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YTjAxMyE
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 2A446138032D
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:38:06 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277086;
	 x=1797280686; bh=YlyG2xpQUn79WDJGKqO+y+G4Jw85clU5rwHxVjs3sbI=; b=
	gGvd/DOiy17R1pn2VTw/ZWkC4zfG8Cm8yxBOVRWqYbErF3LMrs3D+bXir82RWghV
	Xl6Dza3hETItnB30ksuohypKA3pG5MYojMk1hpefCxJhlnX/HZWCZslR7Ext7xjc
	XRJkaLTlrW7UE8HMDfPgIkTuRHe5O6iXkfk5mi83WoAZsH32V8mVffOed7d+POQN
	EpyZ7egbdiXerCaMUExVoXxzQ0Pw8yu/Po/19uOU+sIdPtWVUsxaME5wfR95KLyJ
	XxKH2Pn/AL/FIhEEc3DsDPc8kkzjCND/wNgfydsaHaHpQ9hihPBxq2KFcwlrf8NV
	4B33CdsQkgH3ircwpUEW0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277086; x=
	1797280686; bh=YlyG2xpQUn79WDJGKqO+y+G4Jw85clU5rwHxVjs3sbI=; b=Y
	TjAxMyEVu2FSBTAyPgewVNqZRXBbJ2SOIZBv4DnkKbBJr8vfKRb5PwE/+hIYh8i2
	Rr6daxo27m9KGzAdThHqLLr711VXETHgUmuESUm0AFF7dTwWzokI6RhFypMM4zT0
	3i2nWgsI9Hn/a77HQrgRNNYuqqSfL8x0Uf3dacfrOuNfH11B02277lUaHtoMp2s8
	8BQYCY3nrIIUN+pqeexeHrAFNgOk/muyxL648mdWN+oCb+vBJfmIAmGu3/0Rqcth
	0+cZ8giA2yXM6ge1F6AxEzYxV/684/XMxLXMd48RoSHoazL3oJo4llT2E6WmGzqO
	ROFMByaT8jGy9pByQR2fw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277086; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Ju1+pbWEDbnlF1s7gddYlB8ALmgiJBpOr3RvH542R9b0c5J
	TQh/8YgVIcyczawh5cJfdmrbHEx29YC9U5u/cOVO8bcgmU7M8qY2NZ6WxaTMke7o
	4xlkLz4v0ztiVAK7v4GrLA8N3vUYpBVpYFUmDJMii3HeDQIgap15OB3I4DwOusha
	a9/5yKv/cR5OVwzFWeN9q6LTcPRQEyeGgQ0yAZ4inDm3lCwHF7rokdQZNSxlh+mN
	EbaWpGZm8l+8oSuDHNEOnk8MGzUw3dShwwlCgfR1VhAqN+NqVDXDFaFL66IUHmwQ
	r+LokaeU58WaGRsg67O8IuKgYAnMDRf+O482yzQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:toQL4f+jKF8avr9prkA5dOgiTwzeKe4DoFQLkuQcyIs=:3awgejJPehs1iEG4dUPO/tGYZFwfI/r0kIuHkThycu0=;
X-ME-Sender: <xms:nUUga17lQSeh7xm7mttSwrD4uKpccD9YYL_A8leAqhf58Q7rg2tJbA>
    <xme:nUUga9vwV72N_72ciw6kGk98oNAb3v-9n0TjfheVt90C93Yi5oIBcvhd5nAo63Myz
    3RxIBCXCwK6qBeu2KdwbckDF7Vq3_147vaZOKiGp5K3PBlJIV-pKdkN>
X-ME-Proxy-Cause: dmFkZTEsoPoeDMgEEHQd3wCCZnXHxzg+/S4G0AwmLm43pUqHff5KkAeQmibNveYl1BInQe
    TyzCPlNAjcqBQISQrFuj4rUWbUm1TaJ9WCihjdNXHyUoZRUD/h167xzEgJdhwNqUSKfmoB
    zKQYwkydWqHtkhsuOaFU77LETpnJTEvHshrU4EAzlbYvhcFoXdJJkGl7sGnOiQ6X5XHR4f
    pkufqHT4COGXjugE6ndkrsB/6KHYHIMqo2Fp0Ix6NmOWYN2xuJ1lXk3VNda37ENp0ym3kn
    ljH2G82rsOePcOjqIzQEnSLNl6OKEp6ndFm3zVX4GHBG4r+BQ9EOf2rCOLcVlZKzfjmXpG
    i9tKc0fHVMgNWC0VusD5+RvNjHxypSG/dcs03AfMUgwMcwyaDO61+QWw9vblT/e7aLmhBi
    EzOg2T1HmLt7/bIwpCnCicvsPsHITn04sTq+jGUvRaKg30Dr/pxJYx8hEf3LosDVesXaBd
    bvrt22XBXZ1F6nRx5LX8R4uRKV0ndpMTe9KiCaBNYWPAU/BXl9FB1Cwif60v/VpZetZv6h
    Qbmhn7c9QIu1gCfeY3ioLfx8kEHAuZoQsEkN+ptmzl91rPkSmxmZ3G5ZbrjF3+f592AWhF
    L/r3Z1rsUs1rZLceTOvI+QRp63r6/uGAHZ4j45ZQ2ku1Ac9XBAXFX6a4CNVw
X-ME-Proxy: <xmx:nUUgaxeU_iJg1wwGFCIvqdzM3dla-z6NOxxAFV4xFcj40LkqjHW9uw>
    <xmx:nUUga0jtGOFXtus6vAlmHLtHWl-bPLACH6MxKh6nHsFg10jHyCsshw>
    <xmx:nUUga2mv-ceu1lrCSgfQ-Zo_ol0muSVBc5vHMN9brirYhD6lRExsxw>
    <xmx:nUUga3joQBnoofIWRSwmjeQ84UrRwZx7Ke-wh4qLiAla1GVz67Sxyw>
    <xmx:nUUga2G2qTaCzUizbPxsZcyukE994dB_eBWljR6ZL_d4vAEMxiFeQhM0>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B352EB6006E; Mon, 14 Dec 2026 14:38:05 -0500 (EST)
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
Date: Mon, 14 Dec 2026 14:37:39 -0500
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
Message-Id: <20261214-b4-ofd-seals-v1-2-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 02/13] fs: add F_OFD_SEAL_REOPEN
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

Every other seal now adds this one, or it would be easy to get around.  The
exception is F_OFD_SEAL_SEAL, so that a task can share a file without any
seals and make sure that it stays like that.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/fuse/dev.c                  |  5 +++++
 fs/namei.c                     | 31 ++++++++++++++++++++++++++++++-
 fs/namespace.c                 |  4 ++++
 fs/ofd_seals.c                 | 10 +++++++++-
 fs/open.c                      |  3 +++
 fs/proc/fd.c                   |  1 +
 fs/stat.c                      |  4 ++--
 include/linux/namei.h          |  4 +++-
 include/uapi/linux/ofd_seals.h |  2 ++
 kernel/sys.c                   |  5 +++++
 10 files changed, 64 insertions(+), 5 deletions(-)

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
index 85b3e3ab56717..24db4bab494cb 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -18,7 +18,7 @@
 #include <linux/uidgid.h>
 #include <linux/user_namespace.h>
 
-#define OFD_SEALS_FILE		(F_OFD_SEAL_SEAL)
+#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_SEAL)
 
 /*
  * The seals that this kind of file takes.  A directory takes none, because
@@ -54,6 +54,14 @@ int file_add_seals(struct file *file, unsigned int seals)
 	if (seals & ~known)
 		return -EINVAL;
 
+	/*
+	 * Opening the file again gives an open file without seals, so the other
+	 * seals need F_OFD_SEAL_REOPEN.  F_OFD_SEAL_SEAL alone only protects
+	 * this open file from being sealed.
+	 */
+	if (seals & ~F_OFD_SEAL_SEAL)
+		seals |= F_OFD_SEAL_REOPEN & known;
+
 	guard(spinlock)(&file->f_lock);
 	old = file->f_seals;
 	if ((old & F_OFD_SEAL_SEAL) && (seals & ~old))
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
diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seals.h
index f706662b4a3d8..38d6736a74cce 100644
--- a/include/uapi/linux/ofd_seals.h
+++ b/include/uapi/linux/ofd_seals.h
@@ -16,6 +16,8 @@
 
 /* every seal that the running kernel has for this kind of file */
 #define F_OFD_SEAL_ALL		0x0001
+/* the file cannot be opened again through /proc/pid/fd or an empty path */
+#define F_OFD_SEAL_REOPEN	0x0002
 /* no more seals can be added */
 #define F_OFD_SEAL_SEAL		0x0080
 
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

