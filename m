Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606774;
	b=Ehxjac29GOUOpGxdq8ivKpC3L6QFuvmApO2QU1eAko0Q8dWnLLynEKBMxBGJ6TtjRMkr
	 KRCxeYPHaaBc9IcDfAmfTpNNCzM8XsF/rM+v7VUsw6UK4X/2rIt4htoJlSeufvPLzudQD
	 CWfOQPt1MhXnpKLz1geqIZ1CnIYj+PTsiC0k1zFtDCcz3nHtX9TtFxmIVIbW3vp8wvLgr
	 xbNYfep23AKEyX1cFHvHNwBAXD4YJclFdlqhaSGcKHmpZIgNm0SD77NstGMLChBHvPfaF
	 THjXZPpqP7HtLDIS3uBc69www3i+qPYlEbeUDYg5fp7v0084RVZjJv6U1kQ+Fyzm9tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606774;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=i8dUEyHjRBAeiXgwzQrN0FpvDpK4c0v5XtAewfRAeAc=;
	b=WKZZpRML4kagKVyW4BwMoKofGU+UZ+MUyWsAp1PyeNObAAlDaY3cJuezNynWHq5/W/e/
	 LgRx6lQfX3bhinB0Xmu/r+kPStt/v4Ufvo77FdcAAcrwFhxwDxChajCs57xDQNOPjGvNn
	 8sttUoEo7VXRuI1b6RS8+Rg8xCjaHSJokZvZ8k23mB0l8TdGmTPp2nTzS6T/j2+uHibtf
	 LK3ALwIjq/ZbZFWIKA4KUejguHNWtn8PiIFuROE0Hthl00z3GeTw5BcB05v/Fb0NYgwIP
	 3Kl8vdz7R1n/5J2wO1D2lXfbcRO+nnTplYk3qQbFUzl5pfPg4EDGZIEpG/9j6hjrkLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=JghfOMGj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j97XvOkw;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4A660A2614
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4A660A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=JghfOMGj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j97XvOkw
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id BFB4B13008E0
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:12:39 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:12:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606755;
	 x=1797610355; bh=i8dUEyHjRBAeiXgwzQrN0FpvDpK4c0v5XtAewfRAeAc=; b=
	JghfOMGjDyN2q71Ajp3BbSLSVomWd4PAjYCeWB2E1NBOOidPIQ6hueSdVhcUxjxO
	X7cpwINTd2vhbVOhW5e239c4E5+bkJUlDYex5qwhBa2IOVz1/PKsQ70/HSu8Zddy
	3dFocUkxbjcFKXx5VY40DmCuBmSaGW0UqiPl1ErrebpkSK5uSq3A9MGC3Wu9xuBJ
	d3D4piHGGH1i9nmO+BlzzyHQO7HcQ9dXi7ExJvHyRODSKclE+gzuniY12Td0dojf
	bQ77b73NWv/cbxXm+PyIq9+HvNjORJ4ERUXW4y1u+wgjsCngcqWZpB7jIqEoeE7j
	iw/V1zILJc/LNwgMLXnSZA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606755; x=
	1797610355; bh=i8dUEyHjRBAeiXgwzQrN0FpvDpK4c0v5XtAewfRAeAc=; b=j
	97XvOkwEU/Ux1QOxdOxj/ghgZslSNuhJZLATakXT8z4OedyktOD8/h7GzAqGW7Ik
	nvTPXeBtUUGGTgnH0bfdKhvj+4bBiusmOGrQif7sTiV5ySKgUKGju6ZrqTX7Ri3j
	N8xlvwFLQGLHwO+SYa9S6wR5M3f3ndugr/PaTVwywBrwFAkTl2s7Ugzib59wROBW
	L9mkwwv7n3+AJLUzuwoXIqGPLDZ4Lo+KziPXg8JRZwYbTXYfydyGCm1Rr+Q0L77Q
	Wo+K8OF7eNMi4IPoQOqT2C7D/tAzgVNQ1jEOKh0ey4PrGzo59uQc1R2sYHHXjNIp
	Y1iIJmEYUxCed12D/Ot0w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606755; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:keD9BrCgwonUiick3/mdCYmMFf5ohsu8tnkJ7mtZlZXTV8R
	NLXaLZzOhpkWzYtZccgVgLPS/kZYQBmtEdG71bJYzHdKTzEzsiC/hkWt3Bkpqfk4
	uA5pwDEr3G60+n8wlGhR2pNZvMvTAV+mjQZqmMMTmvgbkphas7Q39E9rcNMHOWJO
	a7JXXmKTHVJulvjspRgpefDhJt4MV2IwyFP7OG8G20DD4csMDg0AhqX0ilQyWuXP
	EjLbjq/gGy/96TxSMlhw1sS/rGgKfIJ8nZrs2TWlChPjcwHyR73/P2DLRozuvgAO
	HDaJ5Q8ZgferB3PaELjYRJhYwkXdD1uyM1dRWJA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5X3IkhykBP6HOv2IBRzTXXXtJKnS0hItPGHrhWDTty4=:2qi4mig45apGIhel/wkQbGerhC0GLgaFa2/lZG/CP4M=;
X-ME-Sender: <xms:Yk0la60cztYc19_lBHxkcGdV74F4UXcGGenAFgtv7wOHSzJKBo_2iA>
    <xme:Yk0la353kPSzUlZ6GoEsTS4chsK_2HBXwNVVSO7d4zQA3FCTILoqyqhmYDWb3oWpw
    dO2W2qSSVK_xWupDH-zx4_ojdp9bpjzhGEKVkZ6E0kZtb0-pheGO2c>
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
X-ME-Proxy: <xmx:Yk0la6vI7-aXv7w6wj8j_7gsvRJp2x1wsvDxIuX1x35PmKLFSDfGzA>
    <xmx:Yk0la1xbb50zaF24f21sAhJ_DWjnnocedCIaicJwaiYM8fW6iEvbkg>
    <xmx:Yk0la7wD2waqZNqXQFozj25TDbwlnh10WzYwiafoSsfER13-oSXdcg>
    <xmx:Yk0laygg6Ij_jXQpoeZvcaK6Q4U_EH7yj9QlHE251lvPlU30y6HPuA>
    <xmx:Y00lax7UC1ZaCxvhTJaI6XcockUx8Wm0swU-P1SNAujWWMETWMOGSHDJ>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 6D46EB6006E; Fri, 18 Dec 2026 10:12:34 -0500 (EST)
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
Subject: [PATCH RFC v3 03/15] fs: let openat2() open a sealed file
Date: Fri, 18 Dec 2026 15:09:37 +0000
Message-ID: <20261218-b4-ofd-seals-v3-3-93593b025d9b@bacik.io>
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

Add the seals to struct open_how, so openat2() can open a file that has
them from the start.  With O_EMPTYPATH it can also open a file again that
you already have, and then only the new one has them.

Nobody else can be using the new file yet, so everybody who can open it can
also ask for seals.

If the file doesn't take one of the seals it fails before it creates or
truncates anything.

The downside is that struct io_open in io_uring is full now.  It can't get
bigger than 64 bytes, so the next field in struct open_how won't fit.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/internal.h                                     |  1 +
 fs/namei.c                                        | 15 +++++++++++++--
 fs/ofd_seals.c                                    | 12 ++++++++++++
 fs/open.c                                         | 15 +++++++++++++++
 include/linux/fcntl.h                             |  3 ++-
 include/linux/ofd_seals.h                         |  1 +
 include/uapi/linux/openat2.h                      |  2 ++
 .../selftests/filesystems/openat2/helpers.h       |  5 +++--
 8 files changed, 49 insertions(+), 5 deletions(-)

diff --git a/fs/internal.h b/fs/internal.h
index 0cfe116b7f2fd..ad55845418d3e 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -190,6 +190,7 @@ struct open_flags {
 	int acc_mode;
 	int intent;
 	int lookup_flags;
+	unsigned int seals;
 };
 extern struct file *do_file_open(int dfd, struct filename *pathname,
 		const struct open_flags *op);
diff --git a/fs/namei.c b/fs/namei.c
index 895dfe2a9ef8b..8111e96e8a403 100644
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
@@ -4950,6 +4951,9 @@ static int do_open(struct nameidata *nd,
 	if ((nd->flags & LOOKUP_DIRECTORY) && !d_can_lookup(nd->path.dentry))
 		return -ENOTDIR;
 
+	if (unlikely(op->seals) && !ofd_seals_valid(nd->path.dentry, op->seals))
+		return -EINVAL;
+
 	do_truncate = false;
 	acc_mode = op->acc_mode;
 	if (file->f_mode & FMODE_CREATED) {
@@ -4983,6 +4987,8 @@ static int do_open(struct nameidata *nd,
 		mnt_drop_write(mnt);
 		mntput(mnt);
 	}
+	if (!error && unlikely(op->seals))
+		error = file_add_seals(file, op->seals);
 	return error;
 }
 
@@ -5096,6 +5102,8 @@ static int do_tmpfile(struct nameidata *nd, unsigned flags,
 	if (error)
 		goto out2;
 	audit_inode(nd->name, file->f_path.dentry, 0);
+	if (unlikely(op->seals))
+		error = file_add_seals(file, op->seals);
 out2:
 	mnt_drop_write(path.mnt);
 out:
@@ -5103,13 +5111,16 @@ static int do_tmpfile(struct nameidata *nd, unsigned flags,
 	return error;
 }
 
-static int do_o_path(struct nameidata *nd, unsigned flags, struct file *file)
+static int do_o_path(struct nameidata *nd, unsigned flags,
+		const struct open_flags *op, struct file *file)
 {
 	struct path path;
 	int error = path_lookupat(nd, flags, &path);
 	if (!error) {
 		audit_inode(nd->name, path.dentry, 0);
 		error = vfs_open(&path, file);
+		if (!error && unlikely(op->seals))
+			error = file_add_seals(file, op->seals);
 		path_put(&path);
 	}
 	return error;
@@ -5128,7 +5139,7 @@ static struct file *path_openat(struct nameidata *nd,
 	if (unlikely(file->f_flags & __O_TMPFILE)) {
 		error = do_tmpfile(nd, flags, op, file);
 	} else if (unlikely(file->f_flags & O_PATH)) {
-		error = do_o_path(nd, flags, file);
+		error = do_o_path(nd, flags, op, file);
 	} else {
 		const char *s = path_init(nd, flags);
 		while (!(error = link_path_walk(s, nd)) &&
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 66ab0e3a02f84..a4942a73978f3 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -26,6 +26,18 @@ static unsigned int ofd_seals_known(const struct dentry *dentry)
 	return OFD_SEALS_FILE;
 }
 
+/**
+ * ofd_seals_valid - check if a file takes some seals, before it's opened
+ * @dentry: the file
+ * @seals: F_OFD_SEAL_* values
+ *
+ * Return: true if file_add_seals() is going to accept @seals.
+ */
+bool ofd_seals_valid(const struct dentry *dentry, unsigned int seals)
+{
+	return !(seals & ~ofd_seals_known(dentry));
+}
+
 /**
  * file_add_seals - add seals to an open file
  * @file: the open file
diff --git a/fs/open.c b/fs/open.c
index 6c85a78fd5db5..1072ea18e7bec 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -33,6 +33,7 @@
 #include <linux/compat.h>
 #include <linux/mnt_idmapping.h>
 #include <linux/filelock.h>
+#include <linux/ofd_seals.h>
 
 #include "internal.h"
 
@@ -1297,6 +1298,20 @@ inline int build_open_flags(const struct open_how *how, struct open_flags *op)
 	if (how->resolve & ~VALID_RESOLVE_FLAGS)
 		return -EINVAL;
 
+	if (how->seals & ~(u64)(OFD_SEALS_SOCK | OFD_SEALS_DIR))
+		return -EINVAL;
+	/*
+	 * Creating or truncating a file can happen before it's known what kind
+	 * it is, but only works for a regular file, or a directory for mkdir.
+	 */
+	if (flags & (O_CREAT | O_TRUNC | __O_TMPFILE)) {
+		u64 valid = O_IS_MKDIR(flags) ? OFD_SEALS_DIR : OFD_SEALS_FILE;
+
+		if (how->seals & ~valid)
+			return -EINVAL;
+	}
+	op->seals = how->seals;
+
 	/* Scoping flags are mutually exclusive. */
 	if ((how->resolve & RESOLVE_BENEATH) && (how->resolve & RESOLVE_IN_ROOT))
 		return -EINVAL;
diff --git a/include/linux/fcntl.h b/include/linux/fcntl.h
index ff0c3e04e1b31..50076e5c8a901 100644
--- a/include/linux/fcntl.h
+++ b/include/linux/fcntl.h
@@ -54,7 +54,8 @@ static inline bool O_IS_MKDIR(unsigned int flags)
 
 /* List of all open_how "versions". */
 #define OPEN_HOW_SIZE_VER0	24 /* sizeof first published struct */
-#define OPEN_HOW_SIZE_LATEST	OPEN_HOW_SIZE_VER0
+#define OPEN_HOW_SIZE_VER1	32 /* added seals */
+#define OPEN_HOW_SIZE_LATEST	OPEN_HOW_SIZE_VER1
 
 #ifndef force_o_largefile
 #define force_o_largefile() (!IS_ENABLED(CONFIG_ARCH_32BIT_OFF_T))
diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
index 416e63dd425c5..330dd5f2c8e97 100644
--- a/include/linux/ofd_seals.h
+++ b/include/linux/ofd_seals.h
@@ -23,6 +23,7 @@ static inline bool file_sealed(const struct file *file, unsigned int seals)
 	return unlikely(READ_ONCE(file->f_seals) & seals);
 }
 
+bool ofd_seals_valid(const struct dentry *dentry, unsigned int seals);
 int file_add_seals(struct file *file, unsigned int seals);
 long ofd_seals_fcntl(struct file *file, unsigned int cmd, unsigned int seals);
 
diff --git a/include/uapi/linux/openat2.h b/include/uapi/linux/openat2.h
index 575c2c59d14a9..c9196f77d36f3 100644
--- a/include/uapi/linux/openat2.h
+++ b/include/uapi/linux/openat2.h
@@ -15,11 +15,13 @@
  * @flags: O_* flags.
  * @mode: O_CREAT/O_TMPFILE file mode.
  * @resolve: RESOLVE_* flags.
+ * @seals: F_OFD_SEAL_* values that the open file gets.
  */
 struct open_how {
 	__u64 flags;
 	__u64 mode;
 	__u64 resolve;
+	__u64 seals;
 };
 
 /*
diff --git a/tools/testing/selftests/filesystems/openat2/helpers.h b/tools/testing/selftests/filesystems/openat2/helpers.h
index 3f01fb68c5a6d..d04ddf1adf7df 100644
--- a/tools/testing/selftests/filesystems/openat2/helpers.h
+++ b/tools/testing/selftests/filesystems/openat2/helpers.h
@@ -21,7 +21,8 @@
 #define BUILD_BUG_ON(e) ((void)(sizeof(struct { int:(-!!(e)); })))
 
 #define OPEN_HOW_SIZE_VER0	24 /* sizeof first published struct */
-#define OPEN_HOW_SIZE_LATEST	OPEN_HOW_SIZE_VER0
+#define OPEN_HOW_SIZE_VER1	32 /* added seals */
+#define OPEN_HOW_SIZE_LATEST	OPEN_HOW_SIZE_VER1
 
 __maybe_unused
 static bool needs_openat2(const struct open_how *how)
@@ -122,7 +123,7 @@ static void __detect_openat2_supported(void)
 	struct open_how how = {};
 	int fd;
 
-	BUILD_BUG_ON(sizeof(struct open_how) != OPEN_HOW_SIZE_VER0);
+	BUILD_BUG_ON(sizeof(struct open_how) != OPEN_HOW_SIZE_LATEST);
 
 	/* Check openat2(2) support. */
 	fd = sys_openat2(AT_FDCWD, ".", &how);

