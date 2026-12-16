Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452474;
	b=Ps4CTqQGZxT6voIPT3mhHotIqemWv1FSLQSh+Zm6i5bl7bXl3+rGm+tO2qHmvUWxL4Cl
	 8VWWDb7D8+uOKdV7vNMUJ1+MgooI1H4yAtjivOumKxqzSPKSgLVGvvWOpSI4Pfmb5lPLU
	 LATl2Vc02kIeiCNx8nLUzGRfLyuhZuz66O5m3Tz01N/EoQQ/Piy8TXWL7s9rFQ3xS17VD
	 MB2m6JwNhw8YfNUi4Np5GA3KH6A8Yd3/sQCMXhGo9lk0XHWxeTQB6M69uFNS5ktRjZzQ0
	 +hDKzZ23XMEVyy8LknwincBGo6EJHIXCoWfncgmx4Cl0uJ3sE/QEJYOdRgCvutSwvlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452474;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ZyrTkvT2/vKKYxcix7BGVktmshX0sB+BRt/4rjo8pPI=;
	b=Tdftth0FrFDZ3xddfX6HXDGtjUeSxFUud0QShVarx06bI7CGbZuL6usDvsChfrirGv/y
	 j3w4rcgXxw4uqJCxWiw9E9lvNmdfQWfUlbdnVWFP7mwFrwBH99X1ZqDZ4IZZo3WQLmPns
	 5h6S+/I5lQSMSR6jQZ5tmtAdHV4YVnwmrpK7go2DlEikYmmyEdWUw7j+wRglrhs4/Xl8B
	 Pk/h2b9B16aJJ6nF14Q255spHO8REy6TgnHMK+HFBofLixbAysmliGJ7lolzG9eNkcnIh
	 vSHVz7zqCRJDSaL3ytKE6jgexghtZO/CRoeFKmFmA0HWCML9/C+rqV1tMAaXv82GWbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=OnWIeeRa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=s9ZEjPVu;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9CF60A3829
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9CF60A3829
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=OnWIeeRa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=s9ZEjPVu
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 0C85E1300773
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 15:21:13 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:21:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452468;
	 x=1797456068; bh=ZyrTkvT2/vKKYxcix7BGVktmshX0sB+BRt/4rjo8pPI=; b=
	OnWIeeRaxm5ke3IaqvolR4lavHU8RO8a5tDRWY3b5XdzRVQX2tLYG186b3yyKFk8
	8XzgmQsjSziKQarrI/gUWmJcfrQAjdAsxRY2eZoVvBW7t+mvEzrKsaM1O+r6Fpdt
	AV2zWpZYEgdUdKR+LVr+9lFGzOirE+69LZgEM/pZsMn13aEYtPkQ9z2WZFsdWvNd
	VVqLFA0hfP2VuI//iFzKVHlda5bPmugUZU1AyImYt3414+kW/9Lt1JaBQfqT5IqB
	feWVaVNZtO28i7FJRhevuQ6mmitNzNAZ5F+ItcB70zKJPRlBfvaSJjBElYWyx6tG
	42TI4mdKJvDo3AOEjYZlDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452468; x=
	1797456068; bh=ZyrTkvT2/vKKYxcix7BGVktmshX0sB+BRt/4rjo8pPI=; b=s
	9ZEjPVuF3rsziQYcJRiRG5j7dYoPERaghah+BLcDYh1qKEYgWQ/0JRb+D5HRHrIt
	Z6sBWHYhGNdhrVmRbMi9ib4Ozd6Hg9i7pvLm24hhfCCMq5a8Z7ERVVvvpqLtHdbi
	gaUu5rpIxJPnppvS9ivlDtXaxb6X9UqvYDt1FO8Xa1zh/n2PLJ68rA4uCgFzBxPf
	gkyz3SayYZObBm1an32nIj5jWf/ZDam57iYitda+hF1GtVwqTW60jLRwH2gqOefq
	+IJHGoyDCpR9HIkJjyNfgEK41lPC1u4JXf3T0QNTuPJVViCtunOQF9cpTIqipIhT
	6rWceAc5t0MS7pxhw5Vxw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452468; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pb7cOXeRyPK1E/XCJL6knONB9MvT8qxuwEp0HgT5BkFwa6S
	HATCts3Qe1W1U+kc1lS4D3jBmc/i19fuUYK/SjCnw1UhNxSpMQOssDdNSpILGB5c
	AZx+zUZu74ZKnbxVtFzpiK0gVuypiAS01enSMeYd7xhc8vjUNnwv0wri4KcMJhy5
	COMxW4LGt1S706rqHlZUT5HSHAAomofj/IkPrJwPcR/0eOxxzVVRYSDl04cl26ym
	VE1tJ97gehOrU7kEtudYxRREbw8Tq4NLsxFFdGErOnXNXsFwsSMgTLDhWh/L5vhO
	RWYzejwFE0ZbcdlLE/X8rRkYcc4iFyZXlYVfxzw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VJVSw3WJs1TbIzmL9Xmjb/vvF9Nn3RESWi87F2NsS9o=:xv0wlrg2k1uGKxbyYugbwLcxH1+iYjAqmq5iQ77JiOY=;
X-ME-Sender: <xms:s_Iia4HvQqRbIQWanCsX_VMGMM0ROL9MYJs6GGSbu_lI58AVPpBH-Q>
    <xme:s_Iia8KzKJjxTHI_xAsR4RiZWuwgC_Vikspu50V6U62vAHXM-5nWn4HMK8U_B0iUC
    GOM5CUfSmsXtqqD97jSq5HgTkSQMcCBQwu2RLUVNzP2IR5ymrWYJZI>
X-ME-Proxy-Cause: dmFkZTEVUUW8HrXIZcWYQ5LIx4u5EqFx4BhzCao3hG9nvDG/5iaa66BpAt5EoygOFvl/16
    /UyplExYb26lrYpoIJc4D8g/AJzA7p+yqAGRl5o9Jf4hDBaGxt8F+Vh3ROtmxI2ZzlRtFm
    pTk5jtKaLSKiPUpzc/EfhXikvcAn0CTxoGF5VlmjANZad734Eh0nZYy0mubWutrax8qznb
    XUtGBrassdhIrJXH2Giy30rva56t+gA7V/6zuoKPJ/Ad2lTAa1RZig3TglthWgNJFuigRs
    MqlTqgLpbUrlZAaifrPXbt7r5L5W3t/ha/v4BaHmUv1zzml6TCzjDLCIcsJLS3ZDjLeIBH
    XBjs0PL3WxnNBm7aNlxpDLxRc7ZcunBVTs8/uQ3Z+CfigjsXNIPUVfvYQTuD9bgvJmNUtt
    Ebbds56Q8g/ddCCuOpY94ou8E1X0TGk48szHMUoGhkzH50kJwLFmRzR5QVJT8dP939SZfq
    SbICIWIMh6HyTcH1RDzdyMbkHh3ofI2dIgFm3LNci5cxUZBc0ceEOqds6zqs5R6GDAa0Zh
    eZQHamWNyLB83KodraNYvryEqTxaBlpU8yCPb+jB4f8SrG/7txNbBuitRZTSDyUUUgZhvp
    zjirOtXqZ2Rk1QrkWodUnfV4yrJo6CNMQWJnquJclxj+ov8T58ioHDJGOG2Q
X-ME-Proxy: <xmx:s_Iia5TTsfL254m6i8gZW7AMCmHcq9VSUzYm1fXai88ylvzZgSB8PA>
    <xmx:tPIia-IsfZxqdkOeZigDQ9bXUoGTcd7zPqitvMOhOl6CxZGAU13hKQ>
    <xmx:tPIia4MuqKDpzOXU26LEXkeDa0oh_5apCtbhRLGuYVwfaJS87S5Dcw>
    <xmx:tPIia4zHlG-tbZOn9rossKwwk--rinKVaMZKc6Ibv7_D4e0yvm3ziw>
    <xmx:tPIia9WjKo7Y6C7lvQUCFq4GeLD5n2cWNTBu5NMNz52CU47aXB8CaDlj>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DA931B60070; Wed, 16 Dec 2026 15:21:07 -0500 (EST)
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
Date: Wed, 16 Dec 2026 15:20:46 -0500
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
Message-Id: <20261216-b4-ofd-seals-v2-8-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 08/15] fs: add F_OFD_SEAL_BENEATH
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

mount_setattr() fails with EPERM too.  Otherwise whoever gets a detached
mount that's read-only could make it writable, in a user namespace of their
own.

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
 fs/namei.c                 | 125 ++++++++++++++++++++++++++++++++-----
 fs/namespace.c             |  15 +++--
 fs/ofd_seals.c             |  17 ++---
 fs/open.c                  |   7 +++
 fs/overlayfs/params.c      |   6 ++
 include/linux/namei.h      |   3 +-
 include/uapi/linux/fcntl.h |   1 +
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
index b652e6d0ade56..cc26857873d8d 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -17,17 +17,20 @@
 #include <linux/spinlock.h>
 #include <linux/user_namespace.h>
 
+/*
+ * The seals that each kind of file takes.  A directory can always be opened
+ * again and changed through itself, with openat(fd, ".") and the like, so it
+ * takes F_OFD_SEAL_BENEATH instead of F_OFD_SEAL_REOPEN and F_OFD_SEAL_META.
+ */
 #define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
 				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
+#define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
+				 F_OFD_SEAL_BENEATH)
 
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
 
@@ -58,10 +61,10 @@ int file_add_seals(struct file *file, unsigned int seals)
 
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
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 54f3bdd6c2996..42ba9f403416d 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -102,6 +102,7 @@ struct delegation {
 #define F_OFD_SEAL_FLAGS	0x0004	/* prevent changes of the file flags */
 #define F_OFD_SEAL_META		0x0008	/* prevent changes of the inode */
 #define F_OFD_SEAL_IOCTL	0x0010	/* prevent most ioctls */
+#define F_OFD_SEAL_BENEATH	0x0020	/* prevent leaving the directory */
 
 /*
  * Types of directory notifications that may be requested.

