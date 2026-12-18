Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606794;
	b=qYoG964H4br4H+4HBODCo4CsFkZ6nBe2n0qSZwp2e7aAAsu6FC+whsDpUR8FLTP7EA9a
	 sd3ckDtDblpgGUjnzNIiw2csO7OQ3aWtdo4bvp22JvQgVQOBEv/Qq2mSjwhMcyeavakHl
	 YiPwSbxPaU/zLlT09H9Ld5atixLAfXg60Fni+JUWmY+ceae8PHU84UiggtR6EEUvzbgVZ
	 IMqL0aI3Dv5I5G9UwSdJXo2Fxny6XCpJYWq5S2cmbwZEwgSWHoCVKUKxnjE4jUbSevEbp
	 G+uD9qJ2Uftl2z2PbXy/Lw4ZNrQ92cbbWCeI3/vvE7IjGpx3jaYc2peJbvZwrFI4JyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606794;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=h92AHbS8TIIehW118jOfuNJDM39xl7n4P1HzpsxdHJQ=;
	b=WzJcKq2V3xb9DDizKLBw7I7sp0lNBwHCZHwXdLzPjw+6WLgnPQ5wTp4bZcc0XvwCI+mV
	 YAj4lrdXr/agG/G5odxZIZKteZMKtAZqhabArMnnRUkUaq7OthEW2WmRQ/Fkq0qfxImc1
	 SFwCIi9eiL8rqy6oCXLLHx5BOHrklvSVck4lLmu3XR9jRHP4c2Fcww7kSOYMAbIUTQLe6
	 JIQQ7Issjqvs+hpVq2NTKLEE5SC6jWVvkyoqhNDSX5vHnDkcaS6By2MUGf57zESzm9Llx
	 3EigA7Rpa68APJau6j3EsZegFInRnyneXRu2kmV9uG88OQR3K3aFhGGy7orJLFHswWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=i49pVyrX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EHcvBoRp;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADEF60A263B
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADEF60A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=i49pVyrX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EHcvBoRp
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 91B6013007A8
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:12:49 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:12:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606764;
	 x=1797610364; bh=h92AHbS8TIIehW118jOfuNJDM39xl7n4P1HzpsxdHJQ=; b=
	i49pVyrXLVMcx0qvzj25ECuvdkr0Tyib3Hd/OnE0y52s4X9oRmDYi1A1ReNYVlwo
	7tyUipgED3xB7Im2lhBzOnRbPuvYJN2C7/Iz+QSmp0+IMOOfXrg4ui6G3d4mJrvD
	RnrTqjXVBM+xkNjMSNgk/1SwQhc98q0YlmEeuWy3wx+3c+XR2uhJ8SPpEL+qW82r
	J7dQ9gR8/AFpewsd0W0aVD9NRu3VQ4IKRjFFfIGP7PIAsI5W0kG83w7LREHDjRIP
	RdPWpv+ICB6O1Ju8aieDa23JAEcp9uIUa2beRwn6QtMEeL8zpUYU5VIhuwSCm/3B
	+TEszz1SyMQq/Jw0+Wvt+A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606764; x=
	1797610364; bh=h92AHbS8TIIehW118jOfuNJDM39xl7n4P1HzpsxdHJQ=; b=E
	HcvBoRpXDIoFXBZB+Ptkz371H2GAUH7I7v0htFOTOSnhsLGSedYWayrKnTThUz7A
	QcruvjFe+mo5J4urMdK6C92W3OLj3vIoA8paNeKsXPb684O8eSu0Pz4SzQDYaMyL
	1ePZZ1FHH/vKDdR4lEyIun9vyFD/1879ypeQEb5Pvh5Zt6EYztJRQtDN7DsSt4B2
	fLxfyy4CqtYe8T7gmdX2LKwuB/AwfH9XCGSqCYzrHcQ1rmwxIHK8cbd8kR6LORak
	VWguKt3e8nq8p4DxPAIAlnNglvy9fktH1bbFN3rdxCs+zJC86XRIdXAuRtbQuACg
	kB2Od6uUuHcAjlGluIy/A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606764; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WZWy24laLqmdu0yoI0+Lu2P3qcX6FmFX4hjy3e+sCXazwqZ
	w7728luOB1EvhUJ+znLfJMYp1iHkEHrJliZMd8EFjRjatxw/A4t4ze5U2Vf5Pwvh
	Agirq0QvXpmZnFA67M8BCWQpk3g/lmIPrndfuZx+HDM+Fshkhaz1rHat4GMvIR9j
	1oSw6k1HLI58hTdUc/u0jGKmq+s+Zr+NCNHHX6CfTWY2RxpaG2n60lhvst64H1H2
	15WeB5M1R5AWCr8AuZ6AzcY1AO/d7YLkn8/aiTtFYxKXyXLZkD4AQo9HcT8GrPSE
	tJMSWAn4DOYKXFi58NLeyvkgR/SLXCQXnP1rKmQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:l8GqT7O53Ylw5hDtzPgZPlnyKGA5MLMbNTWOvnzUbxk=:7w3r+xdq/mNaMsiaTGa0oHs/mIhxVsAX2fbmmbRoHjc=;
X-ME-Sender: <xms:bE0la7tQB3j45Uvtyg-L31gMqajXbr6SMeQqJ7MgUgdrKdNjNzgcSg>
    <xme:bE0la3Q1mB99yQWgcELoWXVM0Y21zz9QAuARDnyWYWl6x7vXKI1HehdxOQ9fGOZqy
    m-R6WjHpaMZoPpCOqjJ_n2LMYOMKtkRfPVq2Qci3iruJDnfU42qQKap>
X-ME-Proxy-Cause: dmFkZTElxoeqtXuVXLxbaB7948HnH56/1L85foGwKKhgeVkcgwaBe5O0n9CO+RcJVeiAWD
    Tgy+jXTxSqfB94WQlMeiMH7G8LKCaqKV/ETdXRXv6gcNTwf3voL77pMtVcRi7yGfVbut7P
    SCUJuLHz/9raNV1WXXWCqhiXIiHMLi4RpLmyLzQmnPtv0JQ6cEqyM8//vyf3f3AAk3jQFV
    JyQICwBIos4sRKGePG27qJCzMEOzay9EbNLD9EGNq2p43rnr2SNE0bwubVvAeJ4BX74sgg
    9bbfpyMFFW9taR02pr8GxZg8+1C3nT2JE9dhxzOA4Bdmr5tX6HlHKfBhHok9skXmegGHdo
    rvfDF17+GUmN3OhTL1rf4V7qZ9EdJeJpQXqMxplE5bwutjpjzY3ZHEsW+gGJ6t65gfz2Yw
    qP01nzNgLnW8oKJktNIRZSNPLzeAsoOs7t/dBQyVKk1PVybDnks0eOt5Q2dugvLx3chNx9
    dnPBs0ARzHvPaek9JPE6oau4M+9HaOOfMJPun5taGP75xmKnFn6J32saAavprsRt+xrJ3r
    lwXzKHlrilqi3rlWhMZxZrPTFXGQDR1FnZ+vFkLslJZ1Jtx8S7zlGn5wPkFGnVW5WNnb+i
    vwjyxNtjenSfXLHTR78XjxFisTYZ9DZpU4OswYe7swvFfo7YcqPYXtrtFyog
X-ME-Proxy: <xmx:bE0la0kd7UOG1Ckz_8mmbxMz42HqerHKzFT81Q94Az0Dz2uiXyEvxw>
    <xmx:bE0la6JW-tQBc8qr5QeF23P48y2SOk7nnqaCvq8uDm8EVGZ9-Z79Mg>
    <xmx:bE0la4rkUOO6Sj9yDNmx14lzWCX8drzjRgG2tu7UL995mx0_R6J5Hg>
    <xmx:bE0la97r-TBEras2iLJNS-QA3IhcMfFWasBWGjZRDA0_das5Ty2MuQ>
    <xmx:bE0la3QIobwU7aUm4MsKQf-KixYmNu0wa7kzV8jOvABVTUIt5V8AGCgY>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 99266B6006F; Fri, 18 Dec 2026 10:12:44 -0500 (EST)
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
Subject: [PATCH RFC v3 04/15] fs: add F_OFD_SEAL_REOPEN
Date: Fri, 18 Dec 2026 15:09:37 +0000
Message-ID: <20261218-b4-ofd-seals-v3-4-93593b025d9b@bacik.io>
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

Whoever has a file can open it again through /proc/self/fd or with an empty
path, and only the mode of the inode decides how.  So the read end of a
pipe can become a write end, and a file that was passed read-only can
become writable.  The new open file doesn't have the seals either.

Add F_OFD_SEAL_REOPEN, which makes that fail with EPERM.  If a lookup gets
to an open file without walking a name, nd_lands_on_file() checks for the
seal.  stat(), readlink() and access() with F_OK still work, because they
pass LOOKUP_INSPECT.

move_mount(), FUSE_DEV_IOC_CLONE, SIOCKCMCLONE and PR_SET_MM_EXE_FILE don't
do a lookup, but can also lead to another open file, so they check for it
too.
/proc/pid/map_files still works, it needs CAP_CHECKPOINT_RESTORE and
tracers use it.

All the other seals are going to add this one as well, or it would be easy
to get around them.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/fuse/dev.c              |  5 +++++
 fs/namei.c                 | 30 +++++++++++++++++++++++++++++-
 fs/namespace.c             |  4 ++++
 fs/ofd_seals.c             |  7 +++++++
 fs/open.c                  |  3 +++
 fs/proc/fd.c               |  1 +
 fs/stat.c                  |  4 ++--
 include/linux/namei.h      |  4 +++-
 include/linux/ofd_seals.h  |  7 +++++--
 include/uapi/linux/fcntl.h |  2 ++
 kernel/sys.c               |  5 +++++
 net/kcm/kcmsock.c          |  4 ++++
 12 files changed, 70 insertions(+), 6 deletions(-)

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
index 8111e96e8a403..0648a707b89f6 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -761,6 +761,7 @@ struct nameidata {
 #define ND_ROOT_PRESET 1
 #define ND_ROOT_GRABBED 2
 #define ND_JUMPED 4
+#define ND_SEALED_FILE 8
 
 static void __set_nameidata(struct nameidata *p, int dfd, struct filename *name)
 {
@@ -1206,6 +1207,23 @@ int nd_jump_link(const struct path *path)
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
@@ -2741,8 +2759,10 @@ static const char *path_init(struct nameidata *nd, unsigned flags)
 	else
 		nd->seq = nd->next_seq = 0;
 
-	nd->flags = flags;
+	/* only path_lookupat() needs LOOKUP_INSPECT */
+	nd->flags = flags & ~LOOKUP_INSPECT;
 	nd->state |= ND_JUMPED;
+	nd->state &= ~ND_SEALED_FILE;
 
 	/*
 	 * Restart the count for every attempt so that a retry after -ECHILD
@@ -2815,6 +2835,9 @@ static const char *path_init(struct nameidata *nd, unsigned flags)
 		if (*s && unlikely(!d_can_lookup(dentry)))
 			return ERR_PTR(-ENOTDIR);
 
+		if (!*s)
+			nd_lands_on_file(fd_file(f));
+
 		nd->path = fd_file(f)->f_path;
 		if (flags & LOOKUP_RCU) {
 			nd->inode = nd->path.dentry->d_inode;
@@ -2887,6 +2910,9 @@ static int path_lookupat(struct nameidata *nd, unsigned flags, struct path *path
 	if (!err && nd->flags & LOOKUP_DIRECTORY)
 		if (!d_can_lookup(nd->path.dentry))
 			err = -ENOTDIR;
+	if (!err && unlikely(nd->state & ND_SEALED_FILE) &&
+	    !(flags & LOOKUP_INSPECT))
+		err = -EPERM;
 	if (!err) {
 		*path = nd->path;
 		nd->path.mnt = NULL;
@@ -4931,6 +4957,8 @@ static int do_open(struct nameidata *nd,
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
index a4942a73978f3..7abd8208fcf7b 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -54,6 +54,13 @@ int file_add_seals(struct file *file, unsigned int seals)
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
 	return 0;
diff --git a/fs/open.c b/fs/open.c
index 1072ea18e7bec..8934bdad1b308 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -476,6 +476,9 @@ static int do_faccessat(int dfd, const char __user *filename, int mode, int flag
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
diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
index 330dd5f2c8e97..da740e08e528a 100644
--- a/include/linux/ofd_seals.h
+++ b/include/linux/ofd_seals.h
@@ -6,8 +6,11 @@
 #include <linux/fcntl.h>
 #include <linux/fs.h>
 
-/* The seals that each kind of file takes. */
-#define OFD_SEALS_FILE		0
+/*
+ * The seals that each kind of file takes.  A directory takes none, because
+ * openat(fd, ".") gives a new open file that would not have them.
+ */
+#define OFD_SEALS_FILE		F_OFD_SEAL_REOPEN
 #define OFD_SEALS_DIR		0
 #define OFD_SEALS_SOCK		OFD_SEALS_FILE
 
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 42f5e3540ee59..b463455cc6ad2 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -98,6 +98,8 @@ struct delegation {
 #define F_OFD_ADD_SEALS		(F_LINUX_SPECIFIC_BASE + 17)
 #define F_OFD_GET_SEALS		(F_LINUX_SPECIFIC_BASE + 18)
 
+#define F_OFD_SEAL_REOPEN	0x0001	/* prevent opening the file again */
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
diff --git a/net/kcm/kcmsock.c b/net/kcm/kcmsock.c
index ca789812124e8..0cae330213df7 100644
--- a/net/kcm/kcmsock.c
+++ b/net/kcm/kcmsock.c
@@ -16,6 +16,7 @@
 #include <linux/module.h>
 #include <linux/net.h>
 #include <linux/netdevice.h>
+#include <linux/ofd_seals.h>
 #include <linux/poll.h>
 #include <linux/rculist.h>
 #include <linux/skbuff.h>
@@ -1589,6 +1590,9 @@ static int kcm_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 	case SIOCKCMCLONE: {
 		struct kcm_clone info;
 
+		if (file_sealed(sock->file, F_OFD_SEAL_REOPEN))
+			return -EPERM;
+
 		FD_PREPARE(fdf, 0, kcm_clone(sock));
 		if (fdf->fd < 0)
 			return fdf->fd;

