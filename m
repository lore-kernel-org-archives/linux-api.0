Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607009;
	b=pc5NPp08bdmGFrNRWATjIT4d5Bevj4r8gsIcrOGfX3V9rbgARN7kqCLs4pYE9Zv5sa5U
	 Gz3rd+MveVZezTUBP4ZGdUiBET7+qRK0hwxeVr2ciCfjst+KoDj9Jg4lMaV9lvwjk+zlL
	 gzm1V26JR7U+ZEWEi9XpTLSOol641Hkp8iDLBf7Sy5t3kI5zFWK/OvtajXN+DbLasxpgQ
	 zABRXt4ev+3L4wY2zVajAZDD5zqDtJO5GnD7+csfIqvkMx/ZpatH8r8ZN3EN5XwFHtsre
	 U+RJmlH7W0X0G0ZS3lbyq1FY6fmrLhUnEOQ6aC5TX4LZgbDSGiLk8pybE8Z44VJVJ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607009;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=JVRflCBp8eOzXhpTXq4SBraZl2DcTOfLeK9COh5Oa8c=;
	b=Ol7Gz86HSZAFDOneAZ9U3w4jiJfo4w8OHiUJPCaRxl9mkGB0Lnb34KuzvgfaEaRYt2ne
	 ar6nXD9SXesTSKxZ4Au9FfrpgMK48KPmU0nvQrNuyxbMAv5Zt+dge42jk9CTwZfzFH50H
	 Z8Bh+T6OH6MXnv0ZwQ5iskCWI0uWlgIBG24DeoZJSzsHEcestkJP3Us9a53fC5PRlBtqF
	 XzRg8YCU+zhIWQJO7wOpomiCl+Bo9WVRLp6sQEbrbDAlofAunCIZJXuz3dCYEmHHO0dGG
	 jT3T9OFCjMOem+y1bLyKQlhKvDuGSi+CVnyT4YqSmlNit2xC0hkKoqFRiAy1Ofl4DPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="ocz6nn/Q";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HDwLO+NT;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA237606A6AA
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA237606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ocz6nn/Q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HDwLO+NT
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 69A0313008E7
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:16:47 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:16:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797607002;
	 x=1797610602; bh=JVRflCBp8eOzXhpTXq4SBraZl2DcTOfLeK9COh5Oa8c=; b=
	ocz6nn/QkGbbUjpIZ0/zJMeIKelO3gRoF5ax6POAt645L3aWMdpJl+oI7xTg2S5i
	dpirFQWJkVAkiIdB4ePz5sfgAQHNi+r6pMJ+/ZXEif6F7clOST2iYQomcZmxvD03
	A3s10IOtuBv71sfyjhGyQGBYEY3Wci0mpjZ8EaTWhDgjS5OsYKSyPEzbFOVMhfd0
	s9F4nIVtG0+vRdH5ZvHkwVLbKRk5AMFQvnx4nemNq6m1tkpnpvHn862U7ooA6XAc
	+Lj3PtcoAPsz11sju1oFtfWL0msX+m5bJHTamgyG6cqAMfLLYiO3u6bNKbdP7OWv
	W7p3jK4R7aWFme3iBPa/uA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797607002; x=
	1797610602; bh=JVRflCBp8eOzXhpTXq4SBraZl2DcTOfLeK9COh5Oa8c=; b=H
	DwLO+NTlmeGQh0P51HUZzKud/u6mZA3XJCECIv65OTUiQQHvC2xp7ANq8lFqpb0u
	/Lwg/usY+1bLHMERYG3Yr/rqVOBJzoR7SXiJB+zGA9I4fT2DKEygdXM0pePVaCwT
	nzGMMXblZnk8sadgD6q5bs1GIJJEXgIr+T1MmbCk/ZFZ7XkOmutXSCvAY/TFLN+6
	Db/UNnUXbh+yq/N0gpIcGunn8e9LHisJPJl+W+J6oY2SluWPBbS0AAe/yDOK1cga
	n27wsf6IsnDAun10sp8HVIc2TvAI/eiJrxfrwN+a9/4e7PA7X71Isp7Yz+gCBnms
	mVN5xvz+LDCGbTIoAg+vA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797607002; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ofRpIOpE89V8bvYtfXLhcU/Fj8Le0ynQ4bOSK3GXq4i/M2f
	4loF2el0EgJGmlnqCdV91RkDyrgkrMYzt8Vbd+b7srpn3uJD1M83sTuYJPOutjNs
	VSgG9seYYzac6nLZituNyvfR9E5Xz3LFqauo8KVE24hF4fRMfGdC3Q9hrk8A/t/v
	GPeoo7DVGxGxt3x9l0Ce/8l7D+R0q4aY6HCtLcLkOT0bTOLi4Ty8QzUE/qndw1NU
	NUSreCMBCOAHXJiC4zA7Q0EpGiojM0jQ3zjrNLoaMob5btmbsrvjEjdZunfL9anA
	7aQixCjEQb8lD8obDSJDS3c7F9undRXR8VKtY8A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:O1S++qTiEwwNlt0tw4ygIwXN/EHug/6B/fDkr3Ol9Ms=:F1UhhbeFaZgLCiSSj8b4h9MMFXlPCfjNAu8teKLiAYI=;
X-ME-Sender: <xms:Wk4laxJ5HB2DkRnXOIIQop3uZ_mbex3p3x1m0Iz6-28v6HgGTfuFcw>
    <xme:Wk4la3-MDA7_8cV3a5kO_zt1xjNTLUgOd50v2B356wB-ceKghQqybtgfiHO2OGEfr
    49ya6_W8YNQK3rLPYn87cM3BogwrXXKTdyvM8PrZS1CoklhwcCPyj5d>
X-ME-Proxy-Cause: dmFkZTGKVXcnKUJH2lIlNKOTC+vAtneByvCZwYZhR++DepsBSPokluE7UO4cx94pAx0WY7
    Om07zn0YJwnXiv2WdQ18Y0LtDR72is/Gd0MzrLb/c3bRMxQ4D2HLN8xyUKUBs29Q8q+ai2
    FqylL7ettg7JCTA+tEW7n/5Sq7ql9TNl1+CQPh66Pls4n+BCy4haey5hVfLMixNCpUR7YB
    jcMCHbM1+QwvGgh6vQfQkTfpLRVR5Gf0SvFBnO7s9u/yMgDKEOeXXsDmNtdK5vEf+czZC+
    1qK1fynLPHGcXhD0ke0HXH4CXrQXVgUBo60KHMZTfw3GxP36oaySdO4bipEH4GZgY+jegf
    aKNr276nC6w3WqH4htFczlTs2mUwafgH6hiYiuAdGRtP0kD3QLIV7Q+ytB7gEyleDxwvxk
    eEfeTV8LQDbarxlF0aHDybfGAjvxB3ZGJ6dxXItWcc7nZ2bPOc4yR3pNeYjpb2LhpRNec8
    42Bsf5P5K6VHd57/Y9pLeZ03FMYTtKqUbre+qB867/qaVhsw4LFa/s+TDosazII0jTQSVP
    bhAgtlGkHEWEtyOcaQXeHp1YeZzvFBqRMd+r729d0aHLHmWhgAYy9dfRgSEtYbRFnCPgXZ
    7DTuvOIPsiWowlPNkTGDghj+0gdpp+6iuPAwGdkoyZv/yPXIaTnrwjzpVsyQ
X-ME-Proxy: <xmx:Wk4la0G1BgmZkgh__aIcdXEGU0IfrDcLQ97WdHtq1sCZHuoLxbwC2A>
    <xmx:Wk4la8kznLMOem8_g1hq_YnyWSZeCs-5uvITlgagN1RDMtfsX1ngsg>
    <xmx:Wk4la6U3tRlqFUS-wI-we6URCfvZs6Q5mTp3GdAfTm0MTvW7aeumLg>
    <xmx:Wk4law0oNMCXy_VuN69ZYNVrob1NfGE3VX5czMY13EOa0xtPO7r9Gg>
    <xmx:Wk4la7ctlPO7rHUEjTlGdBC73AJbuIbkuXFQ9n3o9QBWrjGL5X6Gt_It>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1EC5EB6006E; Fri, 18 Dec 2026 10:16:42 -0500 (EST)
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
X-ThreadId: A_jicILu1-_c
Date: Fri, 18 Dec 2026 10:16:20 -0500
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
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-security-module@vger.kernel.org, keyrings@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261218-b4-ofd-seals-v3-9-93593b025d9b@bacik.io>
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
Subject: [PATCH RFC v3 09/15] fs: add F_OFD_SEAL_BENEATH
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A task that gets a directory can leave it with "..", a symlink or fchdir().
There's RESOLVE_BENEATH, but that's up to the task itself.

Add F_OFD_SEAL_BENEATH, which does the same for every lookup that starts at
the directory, so it fails with EXDEV if it would leave it.  A directory
that's opened like this gets the same seals, or openat(fd, ".") would get
rid of them.

Everything that turns the open file into a path fails with EPERM, because a
path doesn't have seals: fchdir(), fchroot(), open_tree(), move_mount(),
open_by_handle_at() and using it as an overlayfs layer.  Following
/proc/pid/fd to it fails with EXDEV.

mount_setattr() and fspick() fail with EPERM too.  Otherwise whoever gets a
detached mount that's read-only could make it writable, in a user namespace
of their own.

Moving a directory out of the sealed one fails with EXDEV as well, because
it could be opened without the seal there.  So does moving one into it.  If
somebody already has that one open, ".." would lead out.

RESOLVE_BENEATH returns EAGAIN if a rename or a mount races with "..".
openat() and the like have never done that, so if it's only because of the
seal, use path_is_under() to check if the lookup is still beneath the
directory.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/exec.c                  |  13 +++-
 fs/fhandle.c               |   4 ++
 fs/fsopen.c                |   2 +-
 fs/namei.c                 | 134 ++++++++++++++++++++++++++++++++-----
 fs/namespace.c             |  15 +++--
 fs/ofd_seals.c             |   4 +-
 fs/open.c                  |   7 ++
 fs/overlayfs/params.c      |   6 ++
 include/linux/namei.h      |   3 +-
 include/linux/ofd_seals.h  |   8 ++-
 include/uapi/linux/fcntl.h |   1 +
 11 files changed, 169 insertions(+), 28 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 7b93382730ed8..34d9e4122f862 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -26,6 +26,7 @@
 #include <linux/kernel_read_file.h>
 #include <linux/slab.h>
 #include <linux/file.h>
+#include <linux/ofd_seals.h>
 #include <linux/fdtable.h>
 #include <linux/mm.h>
 #include <linux/stat.h>
@@ -1510,6 +1511,13 @@ static void free_bprm(struct linux_binprm *bprm)
 	kfree(bprm);
 }
 
+static bool fd_sealed_beneath(int fd)
+{
+	CLASS(fd_raw, f)(fd);
+
+	return !fd_empty(f) && file_sealed(fd_file(f), F_OFD_SEAL_BENEATH);
+}
+
 static struct linux_binprm *alloc_bprm(int fd, struct filename *filename, int flags)
 {
 	struct linux_binprm *bprm;
@@ -1549,8 +1557,11 @@ static struct linux_binprm *alloc_bprm(int fd, struct filename *filename, int fl
 		 * the interpreter.  This makes for a better user experience
 		 * than having the interpreter start and then immediately fail
 		 * when it finds the executable is inaccessible.
+		 *
+		 * The interpreter cannot follow /dev/fd/N of a directory with
+		 * F_OFD_SEAL_BENEATH either.
 		 */
-		if (get_close_on_exec(fd))
+		if (get_close_on_exec(fd) || fd_sealed_beneath(fd))
 			bprm->interp_flags |= BINPRM_FLAGS_PATH_INACCESSIBLE;
 
 		bprm->filename = bprm->fdpath;
diff --git a/fs/fhandle.c b/fs/fhandle.c
index 0af3f557eaf67..4770245eef29c 100644
--- a/fs/fhandle.c
+++ b/fs/fhandle.c
@@ -12,6 +12,7 @@
 #include <linux/uaccess.h>
 #include <linux/compat.h>
 #include <linux/nsfs.h>
+#include <linux/ofd_seals.h>
 #include "internal.h"
 #include "mount.h"
 
@@ -173,6 +174,9 @@ static int get_path_anchor(int fd, struct path *root)
 		CLASS(fd, f)(fd);
 		if (fd_empty(f))
 			return -EBADF;
+		/* The handle may be of a file that is not beneath @fd. */
+		if (file_sealed(fd_file(f), F_OFD_SEAL_BENEATH))
+			return -EPERM;
 		*root = fd_file(f)->f_path;
 		path_get(root);
 		return 0;
diff --git a/fs/fsopen.c b/fs/fsopen.c
index c139cec2f1fe9..863eceefd896d 100644
--- a/fs/fsopen.c
+++ b/fs/fsopen.c
@@ -179,7 +179,7 @@ SYSCALL_DEFINE3(fspick, int, dfd, const char __user *, path, unsigned int, flags
 		       FSPICK_EMPTY_PATH)) != 0)
 		return -EINVAL;
 
-	lookup_flags = LOOKUP_FOLLOW | LOOKUP_AUTOMOUNT;
+	lookup_flags = LOOKUP_FOLLOW | LOOKUP_AUTOMOUNT | LOOKUP_UNSEALED;
 	if (flags & FSPICK_SYMLINK_NOFOLLOW)
 		lookup_flags &= ~LOOKUP_FOLLOW;
 	if (flags & FSPICK_NO_AUTOMOUNT)
diff --git a/fs/namei.c b/fs/namei.c
index 0648a707b89f6..493d83ab02d62 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -756,12 +756,16 @@ struct nameidata {
 	int		dfd;
 	vfsuid_t	dir_vfsuid;
 	umode_t		dir_mode;
+	unsigned int	start_seals;	/* if dfd has F_OFD_SEAL_BENEATH */
+	struct path	*start_out;	/* path of that dfd, for rename */
 } __randomize_layout;
 
 #define ND_ROOT_PRESET 1
 #define ND_ROOT_GRABBED 2
 #define ND_JUMPED 4
 #define ND_SEALED_FILE 8
+#define ND_SEALED_DIR 16
+#define ND_SEAL_SCOPED 32
 
 static void __set_nameidata(struct nameidata *p, int dfd, struct filename *name)
 {
@@ -779,6 +783,7 @@ static void __set_nameidata(struct nameidata *p, int dfd, struct filename *name)
 	 * e.g., when alloc_empty_file() fails in do_file_open().
 	 */
 	p->total_link_count = old ? old->total_link_count : 0;
+	p->start_out = NULL;
 	p->saved = old;
 	current->nameidata = p;
 }
@@ -1195,6 +1200,9 @@ int nd_jump_link(const struct path *path)
 	/* Not currently safe for scoped-lookups. */
 	if (unlikely(nd->flags & LOOKUP_IS_SCOPED))
 		goto err;
+	/* Nothing would keep the rest of the walk beneath the directory. */
+	if (unlikely(nd->state & ND_SEALED_DIR))
+		goto err;
 
 	path_put(&nd->path);
 	nd->path = *path;
@@ -1212,16 +1220,20 @@ int nd_jump_link(const struct path *path)
  * @file: the open file that the walk starts at or is about to jump to
  *
  * If @file has F_OFD_SEAL_REOPEN, only a lookup with LOOKUP_INSPECT may end
- * there.  Does nothing if there is no walk, as for readlink() of a link in
+ * there.  If it is a directory with F_OFD_SEAL_BENEATH, nd_jump_link() will not
+ * jump to it.  Does nothing if there is no walk, as for readlink() of a link in
  * /proc/pid/fd.
  */
 void nd_lands_on_file(const struct file *file)
 {
 	struct nameidata *nd = current->nameidata;
 
-	/* a directory does not take the seal */
-	if (nd && file_sealed(file, F_OFD_SEAL_REOPEN))
+	if (!nd)
+		return;
+	if (file_sealed(file, F_OFD_SEAL_REOPEN))
 		nd->state |= ND_SEALED_FILE;
+	if (file_sealed(file, F_OFD_SEAL_BENEATH))
+		nd->state |= ND_SEALED_DIR;
 }
 
 static inline void put_link(struct nameidata *nd)
@@ -2292,6 +2304,32 @@ static struct dentry *follow_dotdot(struct nameidata *nd)
 	return dget(nd->path.dentry);
 }
 
+/*
+ * A rename or a mount raced with "..", which may have led above nd->root.
+ * Callers of openat2() asked for a scoped lookup and have to retry.  But if the
+ * lookup is scoped because of F_OFD_SEAL_BENEATH, the caller does not expect
+ * -EAGAIN, so check where the walk is.
+ */
+static const char *dotdot_raced(struct nameidata *nd)
+{
+	unsigned int m_seq, r_seq;
+
+	if (!(nd->state & ND_SEAL_SCOPED))
+		return ERR_PTR(-EAGAIN);
+	if (nd->flags & LOOKUP_RCU)
+		return ERR_PTR(-ECHILD);
+
+	/* Count races anew from here, or each ".." that follows checks again. */
+	m_seq = __read_seqcount_begin(&mount_lock.seqcount);
+	r_seq = __read_seqcount_begin(&rename_lock.seqcount);
+	smp_rmb();
+	if (!path_is_under(&nd->path, &nd->root))
+		return ERR_PTR(-EXDEV);
+	nd->m_seq = m_seq;
+	nd->r_seq = r_seq;
+	return NULL;
+}
+
 static const char *handle_dots(struct nameidata *nd, enum last_type type)
 {
 	if (type == LAST_DOTDOT) {
@@ -2322,9 +2360,9 @@ static const char *handle_dots(struct nameidata *nd, enum last_type type)
 			 */
 			smp_rmb();
 			if (__read_seqcount_retry(&mount_lock.seqcount, nd->m_seq))
-				return ERR_PTR(-EAGAIN);
+				return dotdot_raced(nd);
 			if (__read_seqcount_retry(&rename_lock.seqcount, nd->r_seq))
-				return ERR_PTR(-EAGAIN);
+				return dotdot_raced(nd);
 		}
 	}
 	return NULL;
@@ -2742,6 +2780,17 @@ static int link_path_walk(const char *name, struct nameidata *nd)
 	}
 }
 
+/*
+ * A directory that is opened through one with F_OFD_SEAL_BENEATH gets the same
+ * seals, or openat(fd, ".") would get rid of them.
+ */
+static int nd_inherit_seals(const struct nameidata *nd, struct file *file)
+{
+	if (likely(!nd->start_seals) || !d_is_dir(file->f_path.dentry))
+		return 0;
+	return file_add_seals(file, nd->start_seals);
+}
+
 /* must be paired with terminate_walk() */
 static const char *path_init(struct nameidata *nd, unsigned flags)
 {
@@ -2759,10 +2808,11 @@ static const char *path_init(struct nameidata *nd, unsigned flags)
 	else
 		nd->seq = nd->next_seq = 0;
 
-	/* only path_lookupat() needs LOOKUP_INSPECT */
-	nd->flags = flags & ~LOOKUP_INSPECT;
+	/* only path_lookupat() and path_init() need these */
+	nd->flags = flags & ~(LOOKUP_INSPECT | LOOKUP_UNSEALED);
 	nd->state |= ND_JUMPED;
-	nd->state &= ~ND_SEALED_FILE;
+	nd->state &= ~(ND_SEALED_FILE | ND_SEALED_DIR | ND_SEAL_SCOPED);
+	nd->start_seals = 0;
 
 	/*
 	 * Restart the count for every attempt so that a retry after -ECHILD
@@ -2838,6 +2888,17 @@ static const char *path_init(struct nameidata *nd, unsigned flags)
 		if (!*s)
 			nd_lands_on_file(fd_file(f));
 
+		if (unlikely(file_sealed(fd_file(f), F_OFD_SEAL_BENEATH))) {
+			if (flags & LOOKUP_UNSEALED)
+				return ERR_PTR(-EPERM);
+			nd->start_seals = READ_ONCE(fd_file(f)->f_seals);
+			if (!(flags & LOOKUP_IS_SCOPED)) {
+				nd->state |= ND_SEAL_SCOPED;
+				nd->flags |= LOOKUP_BENEATH;
+				flags |= LOOKUP_BENEATH;
+			}
+		}
+
 		nd->path = fd_file(f)->f_path;
 		if (flags & LOOKUP_RCU) {
 			nd->inode = nd->path.dentry->d_inode;
@@ -2955,6 +3016,11 @@ static int path_parentat(struct nameidata *nd, unsigned flags,
 		*parent = nd->path;
 		nd->path.mnt = NULL;
 		nd->path.dentry = NULL;
+		if (unlikely(nd->start_seals) && nd->start_out &&
+		    (nd->flags & LOOKUP_BENEATH)) {
+			*nd->start_out = nd->root;
+			path_get(nd->start_out);
+		}
 	}
 	terminate_walk(nd);
 	return err;
@@ -2964,7 +3030,7 @@ static int path_parentat(struct nameidata *nd, unsigned flags,
 static int __filename_parentat(int dfd, struct filename *name,
 			       unsigned int flags, struct path *parent,
 			       struct qstr *last, enum last_type *type,
-			       const struct path *root)
+			       const struct path *root, struct path *start)
 {
 	int retval;
 	struct nameidata nd;
@@ -2972,6 +3038,7 @@ static int __filename_parentat(int dfd, struct filename *name,
 	if (IS_ERR(name))
 		return PTR_ERR(name);
 	set_nameidata(&nd, dfd, name, root);
+	nd.start_out = start;
 	retval = path_parentat(&nd, flags | LOOKUP_RCU, parent);
 	if (unlikely(retval == -ECHILD))
 		retval = path_parentat(&nd, flags, parent);
@@ -2990,7 +3057,8 @@ static int filename_parentat(int dfd, struct filename *name,
 			     unsigned int flags, struct path *parent,
 			     struct qstr *last, enum last_type *type)
 {
-	return __filename_parentat(dfd, name, flags, parent, last, type, NULL);
+	return __filename_parentat(dfd, name, flags, parent, last, type, NULL,
+				   NULL);
 }
 
 static struct dentry *__start_dirop(struct dentry *parent, struct qstr *name,
@@ -3142,7 +3210,7 @@ int vfs_path_parent_lookup(struct filename *filename, unsigned int flags,
 {
 	enum last_type type;
 	int err =  __filename_parentat(AT_FDCWD, filename, flags, parent, last,
-				       &type, root);
+				       &type, root, NULL);
 	if (err)
 		return err;
 	if (unlikely(type != LAST_NORM)) {
@@ -5015,6 +5083,8 @@ static int do_open(struct nameidata *nd,
 		mnt_drop_write(mnt);
 		mntput(mnt);
 	}
+	if (!error)
+		error = nd_inherit_seals(nd, file);
 	if (!error && unlikely(op->seals))
 		error = file_add_seals(file, op->seals);
 	return error;
@@ -5147,6 +5217,8 @@ static int do_o_path(struct nameidata *nd, unsigned flags,
 	if (!error) {
 		audit_inode(nd->name, path.dentry, 0);
 		error = vfs_open(&path, file);
+		if (!error)
+			error = nd_inherit_seals(nd, file);
 		if (!error && unlikely(op->seals))
 			error = file_add_seals(file, op->seals);
 		path_put(&path);
@@ -6403,6 +6475,25 @@ int vfs_rename(struct renamedata *rd)
 }
 EXPORT_SYMBOL(vfs_rename);
 
+/*
+ * A directory that is moved out of one with F_OFD_SEAL_BENEATH could be opened
+ * without the seals, and ".." of one that is moved into it would lead out.  So
+ * both lookups have to start at a sealed directory, and both parents have to be
+ * beneath both starts.
+ */
+static bool rename_crosses_seal(const struct path *old_start,
+				const struct path *old_parent,
+				const struct path *new_start,
+				const struct path *new_parent)
+{
+	if (!old_start->dentry || !new_start->dentry)
+		return true;
+	return !path_is_under(old_parent, old_start) ||
+	       !path_is_under(new_parent, old_start) ||
+	       !path_is_under(old_parent, new_start) ||
+	       !path_is_under(new_parent, new_start);
+}
+
 int filename_renameat2(int olddfd, struct filename *from,
 		       int newdfd, struct filename *to, unsigned int flags)
 {
@@ -6411,6 +6502,7 @@ int filename_renameat2(int olddfd, struct filename *from,
 	struct qstr old_last, new_last;
 	enum last_type old_type, new_type;
 	struct delegated_inode delegated_inode = { };
+	struct path old_start = {}, new_start = {};
 	unsigned int lookup_flags = 0;
 	bool should_retry = false;
 	int error;
@@ -6423,13 +6515,13 @@ int filename_renameat2(int olddfd, struct filename *from,
 		return -EINVAL;
 
 retry:
-	error = filename_parentat(olddfd, from, lookup_flags, &old_path,
-				  &old_last, &old_type);
+	error = __filename_parentat(olddfd, from, lookup_flags, &old_path,
+				    &old_last, &old_type, NULL, &old_start);
 	if (error)
 		return error;
 
-	error = filename_parentat(newdfd, to, lookup_flags, &new_path, &new_last,
-				  &new_type);
+	error = __filename_parentat(newdfd, to, lookup_flags, &new_path,
+				    &new_last, &new_type, NULL, &new_start);
 	if (error)
 		goto exit1;
 
@@ -6477,6 +6569,14 @@ int filename_renameat2(int olddfd, struct filename *from,
 			goto exit_unlock;
 	}
 
+	if (unlikely(old_start.dentry || new_start.dentry) &&
+	    (d_is_dir(rd.old_dentry) ||
+	     ((flags & RENAME_EXCHANGE) && d_is_dir(rd.new_dentry))) &&
+	    rename_crosses_seal(&old_start, &old_path, &new_start, &new_path)) {
+		error = -EXDEV;
+		goto exit_unlock;
+	}
+
 	error = security_path_rename(&old_path, rd.old_dentry,
 				     &new_path, rd.new_dentry, flags);
 	if (error)
@@ -6495,8 +6595,12 @@ int filename_renameat2(int olddfd, struct filename *from,
 exit2:
 	if (retry_estale(error, lookup_flags))
 		should_retry = true;
+	path_put(&new_start);
+	new_start = (struct path){};
 	path_put(&new_path);
 exit1:
+	path_put(&old_start);
+	old_start = (struct path){};
 	path_put(&old_path);
 	if (should_retry) {
 		should_retry = false;
diff --git a/fs/namespace.c b/fs/namespace.c
index aa51ee0e68618..f62a70b9c2271 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -3468,7 +3468,7 @@ static struct file *vfs_open_tree(int dfd, const char __user *filename, unsigned
 {
 	int ret;
 	struct path path __free(path_put) = {};
-	int lookup_flags = LOOKUP_AUTOMOUNT | LOOKUP_FOLLOW;
+	int lookup_flags = LOOKUP_AUTOMOUNT | LOOKUP_FOLLOW | LOOKUP_UNSEALED;
 
 	BUILD_BUG_ON(OPEN_TREE_CLOEXEC != O_CLOEXEC);
 
@@ -4956,11 +4956,14 @@ SYSCALL_DEFINE5(move_mount,
 		CLASS(fd_raw, f_to)(to_dfd);
 		if (fd_empty(f_to))
 			return -EBADF;
+		/* The ".." of the mount would lead out of the directory. */
+		if (file_sealed(fd_file(f_to), F_OFD_SEAL_BENEATH))
+			return -EPERM;
 
 		to_path = fd_file(f_to)->f_path;
 		path_get(&to_path);
 	} else {
-		lflags = 0;
+		lflags = LOOKUP_UNSEALED;
 		if (flags & MOVE_MOUNT_T_SYMLINKS)
 			lflags |= LOOKUP_FOLLOW;
 		if (flags & MOVE_MOUNT_T_AUTOMOUNTS)
@@ -4980,13 +4983,14 @@ SYSCALL_DEFINE5(move_mount,
 		if (fd_empty(f_from))
 			return -EBADF;
 		/* Once it is attached, the file could be opened again by name. */
-		if (file_sealed(fd_file(f_from), F_OFD_SEAL_REOPEN))
+		if (file_sealed(fd_file(f_from),
+				F_OFD_SEAL_REOPEN | F_OFD_SEAL_BENEATH))
 			return -EPERM;
 
 		return vfs_move_mount(&fd_file(f_from)->f_path, &to_path, mflags);
 	}
 
-	lflags = 0;
+	lflags = LOOKUP_UNSEALED;
 	if (flags & MOVE_MOUNT_F_SYMLINKS)
 		lflags |= LOOKUP_FOLLOW;
 	if (flags & MOVE_MOUNT_F_AUTOMOUNTS)
@@ -5512,7 +5516,8 @@ SYSCALL_DEFINE5(mount_setattr, int, dfd, const char __user *, path,
 	int err;
 	struct path target;
 	struct mount_kattr kattr;
-	unsigned int lookup_flags = LOOKUP_AUTOMOUNT | LOOKUP_FOLLOW;
+	unsigned int lookup_flags = LOOKUP_AUTOMOUNT | LOOKUP_FOLLOW |
+				    LOOKUP_UNSEALED;
 
 	if (flags & ~(AT_EMPTY_PATH |
 		      AT_RECURSIVE |
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 7abd8208fcf7b..564576aa23ce0 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -56,10 +56,10 @@ int file_add_seals(struct file *file, unsigned int seals)
 
 	/*
 	 * Opening the file again gives an open file without seals, so the other
-	 * seals need F_OFD_SEAL_REOPEN.
+	 * seals need F_OFD_SEAL_REOPEN, or F_OFD_SEAL_BENEATH for a directory.
 	 */
 	if (seals)
-		seals |= F_OFD_SEAL_REOPEN & known;
+		seals |= (F_OFD_SEAL_REOPEN | F_OFD_SEAL_BENEATH) & known;
 
 	guard(spinlock)(&file->f_lock);
 	WRITE_ONCE(file->f_seals, file->f_seals | seals);
diff --git a/fs/open.c b/fs/open.c
index e0382c212a72d..77c2cfc543886 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -590,6 +590,10 @@ SYSCALL_DEFINE1(fchdir, unsigned int, fd)
 	if (!d_can_lookup(fd_file(f)->f_path.dentry))
 		return -ENOTDIR;
 
+	/* Nothing would keep lookups in the working directory beneath it. */
+	if (file_sealed(fd_file(f), F_OFD_SEAL_BENEATH))
+		return -EPERM;
+
 	error = file_permission(fd_file(f), MAY_EXEC | MAY_CHDIR);
 	if (!error)
 		set_fs_pwd(current->fs, &fd_file(f)->f_path);
@@ -654,6 +658,9 @@ SYSCALL_DEFINE2(fchroot, int, fd, unsigned int, flags)
 		if (!d_can_lookup(fd_file(f)->f_path.dentry))
 			return -ENOTDIR;
 
+		if (file_sealed(fd_file(f), F_OFD_SEAL_BENEATH))
+			return -EPERM;
+
 		error = file_permission(fd_file(f), MAY_EXEC | MAY_CHDIR);
 		if (error)
 			return error;
diff --git a/fs/overlayfs/params.c b/fs/overlayfs/params.c
index acc3391231bfd..b53d2c1d32418 100644
--- a/fs/overlayfs/params.c
+++ b/fs/overlayfs/params.c
@@ -3,6 +3,7 @@
 #include <linux/fs.h>
 #include <linux/module.h>
 #include <linux/namei.h>
+#include <linux/ofd_seals.h>
 #include <linux/fs_context.h>
 #include <linux/fs_parser.h>
 #include <linux/posix_acl_xattr.h>
@@ -482,6 +483,11 @@ static int ovl_parse_layer(struct fs_context *fc, struct fs_parameter *param,
 	struct path layer_path __free(path_put) = {};
 	int err = 0;
 
+	/* The overlay would show the directory without the seals. */
+	if (param->type == fs_value_is_file &&
+	    file_sealed(param->file, F_OFD_SEAL_BENEATH))
+		return -EPERM;
+
 	switch (param->type) {
 	case fs_value_is_string:
 		err = ovl_kern_path(param->string, &layer_path, layer);
diff --git a/include/linux/namei.h b/include/linux/namei.h
index 2aae71fb39093..12feca607336c 100644
--- a/include/linux/namei.h
+++ b/include/linux/namei.h
@@ -26,7 +26,8 @@ enum { MAX_NESTED_LINKS = 8 };
 #define LOOKUP_CACHED		BIT(9) /* Only do cached lookup */
 #define LOOKUP_PARENT		BIT(10)	/* Looking up final parent in path */
 #define LOOKUP_INSPECT		BIT(11)	/* Caller won't use the file, only look at it */
-/* 4 spare bits for pathwalk */
+#define LOOKUP_UNSEALED		BIT(12)	/* Don't start at F_OFD_SEAL_BENEATH */
+/* 3 spare bits for pathwalk */
 
 /* These tell filesystem methods that we are dealing with the final component... */
 #define LOOKUP_OPEN		BIT(16)	/* ... in open */
diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
index 9304d8fb556f5..5009331e9db45 100644
--- a/include/linux/ofd_seals.h
+++ b/include/linux/ofd_seals.h
@@ -7,12 +7,14 @@
 #include <linux/fs.h>
 
 /*
- * The seals that each kind of file takes.  A directory takes none, because
- * openat(fd, ".") gives a new open file that would not have them.
+ * The seals that each kind of file takes.  A directory can always be opened
+ * again and changed through itself, with openat(fd, ".") and the like, so it
+ * takes F_OFD_SEAL_BENEATH instead of F_OFD_SEAL_REOPEN and F_OFD_SEAL_META.
  */
 #define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
 				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
-#define OFD_SEALS_DIR		0
+#define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
+				 F_OFD_SEAL_BENEATH)
 #define OFD_SEALS_SOCK		OFD_SEALS_FILE
 
 /**
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 192b656d87f00..96d7a424d9665 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -102,6 +102,7 @@ struct delegation {
 #define F_OFD_SEAL_FLAGS	0x0002	/* prevent changes of the file flags */
 #define F_OFD_SEAL_META		0x0004	/* prevent changes of the inode */
 #define F_OFD_SEAL_IOCTL	0x0008	/* prevent most ioctls */
+#define F_OFD_SEAL_BENEATH	0x0010	/* prevent leaving the directory */
 
 /*
  * Types of directory notifications that may be requested.

