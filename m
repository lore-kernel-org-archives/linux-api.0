Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277099;
	b=Qa223wbF/c8M8kfk4Z4SoPJop3JZzlPleI5h0zOOBM7sJX2W+ms3V/G0KxkugCvPIHo+
	 QRdQJAOsmLiGZjoFQQ8j0EJmUvJD5F/4boQI8F0enhxz19a0GjEzcQs+TFRP7PWGdGRbg
	 Y87j89A+PuBBb+SndC2W9amfYJUymXkzrccsrkA2mpPYnOskRuqkCsW801486opOic+Sv
	 uGCLZcmJZemQZB3O6npwJzfdKKzJienv3hbWkCOikelbWVSGdFDUaRJK7Ujoc+1XhMcwv
	 HTjkcIgf2fmMWaQ3q80ckanCANOoDU6JYTQ9TqS3/nxX2JlahEkopZXt6Afj01DTVlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277099;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=wVWpXoLXvtgZlJ1Bp3VdrSdxl9QWoCrUkF2Lwr0F4OA=;
	b=Vj911mY6yb+tEVvKSg4JFTkGWXNgW1y0vF3sJe3abozBlPp+c8UGplrqJ8lE6A53oM0m
	 OfsQKMyElSKnyCYRwqT7niHNJiHJDW+ENQXPGA8TV9c8oVa2WHK1JnMLbBazuyD1CGzDQ
	 8qTKDSXHtSz/1G2Dz20V5G9LeT9JM/U5sZo5+wHDkgkGeTRIQflaBR3ap8a+ZZLvH55DG
	 fzVAD8Ra0CHM4WRgmd1NmgnxYPDi8yyw0BKSxRViC4rag0Ol2bj5WWFQyE5L3AV3QXF+y
	 nf+OB4ivu9DSvLR3Q5xkE5Tpx7gipXcEN9aJ4D8qbJ2ATrCgD19+TcR0nGASOQ/2aZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=kU5gWL4u;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qVkVzRxC;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2211360A2619
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2211360A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=kU5gWL4u;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qVkVzRxC
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 58D61138035A
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:38:17 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277097;
	 x=1797280697; bh=wVWpXoLXvtgZlJ1Bp3VdrSdxl9QWoCrUkF2Lwr0F4OA=; b=
	kU5gWL4uM3KMv2GyhY3lQI3rk0MjB5jlR6oU0JEi0lxioKaTzzCa402fDDWDhYCr
	TlvI6n8EZLPgDXNYq88JuLU5Z2rpUiiZWrswyilIKFN6nH0eiUjGly12sTlTbb/3
	6kLBKgY1Bz2/zc/Z+FV6taxRWra/2PyfbYi4KlZl8ob44IUO443A4xTkuZaQaUIS
	eE1m/sI0pbhAMG1eGedlx5Dy2lP+U/nUmmc6zqIqDTiK9XPfDWZ5assgN3IkX/1g
	px4DoANiqMrz4U+qSmovT6IJrctm7HUcSs5IbrY7ZRyxh0RRB1YxDLq8QWuA9l/S
	8pYiuzM+8fKDj05E7pU6GQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277097; x=
	1797280697; bh=wVWpXoLXvtgZlJ1Bp3VdrSdxl9QWoCrUkF2Lwr0F4OA=; b=q
	VkVzRxC5BQb/wSQy8vG8hifXpzORg8EI7uiQYWc3/QaF1BhDor1RDhcpNTAo7c88
	Z6UMurcGcF2oWceWw7f/MI7y6Q+1qR+RqU0rmG88EapBVmJZXcciXuvEqMBYe/V5
	m4mGwrQxlVsNWL42hn0/bY3G0p9i1JpNK4zAyoc7wO9S5QO04ovJbooqC6KYaVdq
	so/xUT9nEhNbDEEUWFxoOz7uXimeY2xsrtLlHm+p3NDnOOE1qvnbkKVv7QSZcx6R
	SaA961kcfEdTuwMk99sHlGLzZ2i4KRg9cpViXTUcRkT+WvmYAkpOy9VynpkwHiMN
	MLnj+Q/o4v9z+SfpWtPtA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277097; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:dWvswjswplEvIExwfHRXIcQW/M0QJFQKp0kNMK2HYorjb5F
	ZWXc+wl68MjS/kalKj5jqOu5EvLVMM2n3EhntW/omictA5iiYQs43uwGbCa1+Iac
	8flDxQ+UleLHirXxrjvmpEpN0psUQ0rc2QKIf8KGvpnN0fdumgWi1Jwkz05ijBIu
	zVD20uCVqwe80G/9UnsPQKhHVX5sWLh4fbBv3nXyf9avKFy+j/yMPW+xC8qPPZI0
	bePqnRlR8Vf2ZOnxULYrNx/KcYf5YN7f6bCdN5cXXfdN8yQ/kE+pWEkylKG9UopO
	bmVZwegPrp5hHaPxnqoUac7KrDzPfhlmVxDUA/Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ziUyvLZyV1DBgdMAcpb9/96x5+PdHvtJwKV0zHccDTo=:AFQgfsu713C5VfDdzqPtD3R2QII9/FU7u1+kRlY3L6A=;
X-ME-Sender: <xms:qEUga7MwLLXRbgFVPHw2zr4pQQCs-0eN3XVzJK-f8r464RLDdEJwXQ>
    <xme:qEUgawxiJNLcq2ICvI6RfUubejY-2lI4k-ev1lWeb_hlpWNkcNXb27SGep_gWsQP5
    UeMQgqG10TRdjzeAoBa9UUqqJm3TxDWgtm2QcJzmbDgb1QuussSFNbc>
X-ME-Proxy-Cause: dmFkZTGrMBIRfDZvqYCmXu/yUKfi7S8IQLYwIiiVDeMg+Jc5BqoumWDJ4kYUS8X6JjcBmE
    06aK9Q8Qwnouos8YkaC9j1DNHHca9i0j0aN/AtFD0qpTZ+vKsOZgcPZLeceGzNIkZVUTUj
    VOb6f2o9zzAzsGiab281xHG8j3gyAmozlf/NsY5uurOcJldGI4fCbau4DDXaTSH+8TPtnR
    P7lipqOoor4tA3YDjlyoSkHyb7TUAxVEM76mjNq/bFrdzOPA/Ki0KRXnF9fnQW3rQOJDM2
    JpVslNf2PZsYl2QvkJ1YmB/AU8xTeXKigw65TtPLLi4Jnm0xjsklb/zv5LvpUI9KKkEIRg
    1lShksOY+O2rrTUxIKUtTzY7JabrYUnjFsfsiQGX6gl0KvipuReFJ2BlYIleYhtvZ8icN3
    BUAPlC1GeMoyUeRDKtL7SJ96uJh75GNV6SokE+amEV6xA6mkrzSlU+mBcPGLbjbLrlW/aI
    xWgLmt+fnCu6oDflfDJHcB92AEgnKOMkU0x30kPLYf4l7Wf5Tq6ISrzWbmm7J6SE+4bJav
    QMKVyk+NJrANOF1eTSP4VDplHYAqL0E9LHP3om+qlzWk+iNrjJJxsWfV6nIi+nWUNuI+Ga
    AfKCP2cuPIO8OSDnEcYICxaOgvvj445CRWQm9fHkth6oj5DkDSfXvzCmn+Lg
X-ME-Proxy: <xmx:qEUga8QraZRIcll9R1QSG8g-0MzQFHWR620hE9aWH2LCeFW8A2GRgg>
    <xmx:qEUga_HvPMnkxC_rh_CDXai1iVkzsKzcDnv5BX8Fe-ELXvA0mPDcVw>
    <xmx:qEUga16nfvs14YhH7ZKInuM4F9nVv4Ef3fUvMo9KXbFMqn2HeH_1Lw>
    <xmx:qEUga8mZgIs9KumzJg_advY6uRqoyB0vVY_MQcf3FAZcP0ZuoBetqQ>
    <xmx:qUUga8ZZ12G-WKCdZSwQ1Y98DC4niT50mZrj7iHt3I2DL-9lhKxi_U0M>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id CD75BB6006E; Mon, 14 Dec 2026 14:38:16 -0500 (EST)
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
Date: Mon, 14 Dec 2026 14:37:55 -0500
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
Message-Id: <20261214-b4-ofd-seals-v1-7-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 07/13] fs: add F_OFD_SEAL_BENEATH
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

Moving a directory out of the sealed one fails with EXDEV as well, because
it could be opened without the seal there.  So does moving one into it.  If
somebody already has that one open, ".." would lead out.

RESOLVE_BENEATH returns EAGAIN if a rename or a mount races with "..".
openat() and the like have never done that, so if it's only because of the
seal, use path_is_under() to check if the lookup is still beneath the
directory.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/exec.c                      |  13 +++-
 fs/fhandle.c                   |   4 ++
 fs/namei.c                     | 125 +++++++++++++++++++++++++++++----
 fs/namespace.c                 |  12 ++--
 fs/ofd_seals.c                 |  19 ++---
 fs/open.c                      |   7 ++
 fs/overlayfs/params.c          |   6 ++
 include/linux/namei.h          |   3 +-
 include/uapi/linux/ofd_seals.h |   2 +
 9 files changed, 162 insertions(+), 29 deletions(-)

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
diff --git a/fs/namei.c b/fs/namei.c
index 81af41d36e220..23b1bc7589e3f 100644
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
@@ -2292,6 +2304,23 @@ static struct dentry *follow_dotdot(struct nameidata *nd)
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
+	if (!(nd->state & ND_SEAL_SCOPED))
+		return ERR_PTR(-EAGAIN);
+	if (nd->flags & LOOKUP_RCU)
+		return ERR_PTR(-ECHILD);
+	if (!path_is_under(&nd->path, &nd->root))
+		return ERR_PTR(-EXDEV);
+	return NULL;
+}
+
 static const char *handle_dots(struct nameidata *nd, enum last_type type)
 {
 	if (type == LAST_DOTDOT) {
@@ -2322,9 +2351,9 @@ static const char *handle_dots(struct nameidata *nd, enum last_type type)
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
@@ -2742,6 +2771,17 @@ static int link_path_walk(const char *name, struct nameidata *nd)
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
@@ -2759,10 +2799,11 @@ static const char *path_init(struct nameidata *nd, unsigned flags)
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
@@ -2838,6 +2879,17 @@ static const char *path_init(struct nameidata *nd, unsigned flags)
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
@@ -2955,6 +3007,11 @@ static int path_parentat(struct nameidata *nd, unsigned flags,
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
@@ -2964,7 +3021,7 @@ static int path_parentat(struct nameidata *nd, unsigned flags,
 static int __filename_parentat(int dfd, struct filename *name,
 			       unsigned int flags, struct path *parent,
 			       struct qstr *last, enum last_type *type,
-			       const struct path *root)
+			       const struct path *root, struct path *start)
 {
 	int retval;
 	struct nameidata nd;
@@ -2972,6 +3029,7 @@ static int __filename_parentat(int dfd, struct filename *name,
 	if (IS_ERR(name))
 		return PTR_ERR(name);
 	set_nameidata(&nd, dfd, name, root);
+	nd.start_out = start;
 	retval = path_parentat(&nd, flags | LOOKUP_RCU, parent);
 	if (unlikely(retval == -ECHILD))
 		retval = path_parentat(&nd, flags, parent);
@@ -2990,7 +3048,8 @@ static int filename_parentat(int dfd, struct filename *name,
 			     unsigned int flags, struct path *parent,
 			     struct qstr *last, enum last_type *type)
 {
-	return __filename_parentat(dfd, name, flags, parent, last, type, NULL);
+	return __filename_parentat(dfd, name, flags, parent, last, type, NULL,
+				   NULL);
 }
 
 static struct dentry *__start_dirop(struct dentry *parent, struct qstr *name,
@@ -3142,7 +3201,7 @@ int vfs_path_parent_lookup(struct filename *filename, unsigned int flags,
 {
 	enum last_type type;
 	int err =  __filename_parentat(AT_FDCWD, filename, flags, parent, last,
-				       &type, root);
+				       &type, root, NULL);
 	if (err)
 		return err;
 	if (unlikely(type != LAST_NORM)) {
@@ -5012,6 +5071,8 @@ static int do_open(struct nameidata *nd,
 		mnt_drop_write(mnt);
 		mntput(mnt);
 	}
+	if (!error)
+		error = nd_inherit_seals(nd, file);
 	return error;
 }
 
@@ -5139,6 +5200,8 @@ static int do_o_path(struct nameidata *nd, unsigned flags, struct file *file)
 	if (!error) {
 		audit_inode(nd->name, path.dentry, 0);
 		error = vfs_open(&path, file);
+		if (!error)
+			error = nd_inherit_seals(nd, file);
 		path_put(&path);
 	}
 	return error;
@@ -6393,6 +6456,25 @@ int vfs_rename(struct renamedata *rd)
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
@@ -6401,6 +6483,7 @@ int filename_renameat2(int olddfd, struct filename *from,
 	struct qstr old_last, new_last;
 	enum last_type old_type, new_type;
 	struct delegated_inode delegated_inode = { };
+	struct path old_start = {}, new_start = {};
 	unsigned int lookup_flags = 0;
 	bool should_retry = false;
 	int error;
@@ -6413,13 +6496,13 @@ int filename_renameat2(int olddfd, struct filename *from,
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
 
@@ -6467,6 +6550,14 @@ int filename_renameat2(int olddfd, struct filename *from,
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
@@ -6485,8 +6576,12 @@ int filename_renameat2(int olddfd, struct filename *from,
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
index aa51ee0e68618..d0de06ecb3505 100644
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
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 18765ad7438ae..28d7945d92ac0 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -18,18 +18,21 @@
 #include <linux/uidgid.h>
 #include <linux/user_namespace.h>
 
+/*
+ * The seals that each kind of file takes.  A directory can always be opened
+ * again and changed through itself, with openat(fd, ".") and the like, so it
+ * takes F_OFD_SEAL_BENEATH instead of F_OFD_SEAL_REOPEN and F_OFD_SEAL_META.
+ */
 #define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
 				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META | \
 				 F_OFD_SEAL_SEAL)
+#define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
+				 F_OFD_SEAL_SEAL | F_OFD_SEAL_BENEATH)
 
-/*
- * The seals that this kind of file takes.  A directory takes none, because
- * openat(fd, ".") gives a new open file that would not have them.
- */
 static unsigned int ofd_seals_known(const struct file *file)
 {
 	if (d_is_dir(file->f_path.dentry))
-		return 0;
+		return OFD_SEALS_DIR;
 	return OFD_SEALS_FILE;
 }
 
@@ -58,11 +61,11 @@ int file_add_seals(struct file *file, unsigned int seals)
 
 	/*
 	 * Opening the file again gives an open file without seals, so the other
-	 * seals need F_OFD_SEAL_REOPEN.  F_OFD_SEAL_SEAL alone only protects
-	 * this open file from being sealed.
+	 * seals need F_OFD_SEAL_REOPEN, or F_OFD_SEAL_BENEATH for a directory.
+	 * F_OFD_SEAL_SEAL alone only protects this open file from being sealed.
 	 */
 	if (seals & ~F_OFD_SEAL_SEAL)
-		seals |= F_OFD_SEAL_REOPEN & known;
+		seals |= (F_OFD_SEAL_REOPEN | F_OFD_SEAL_BENEATH) & known;
 
 	guard(spinlock)(&file->f_lock);
 	old = file->f_seals;
diff --git a/fs/open.c b/fs/open.c
index 876fa2d0c9dd4..1b5b88c540519 100644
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
diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seals.h
index df72c9324dde0..6d4355ebe8ca7 100644
--- a/include/uapi/linux/ofd_seals.h
+++ b/include/uapi/linux/ofd_seals.h
@@ -26,5 +26,7 @@
 #define F_OFD_SEAL_META		0x0040
 /* no more seals can be added */
 #define F_OFD_SEAL_SEAL		0x0080
+/* a lookup that starts at this directory stays beneath it */
+#define F_OFD_SEAL_BENEATH	0x0100
 
 #endif /* _UAPI_LINUX_OFD_SEALS_H */

