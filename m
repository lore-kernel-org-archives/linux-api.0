Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606790;
	b=0smdsZf5qBs7HebzWyAFMVXxQxIIbHJBPpjpBDk0GH/ZPOC7m8OliOeRuXNOXp9ta2yE
	 cLrzutIT9eBZGC3x5ZO51hpeRBuxgsv6lb7cgnDOLAU8KtWSxCdiH/7trUE2pjwMAwfcN
	 kEFjyjZdcR/F+uqzku7swbfI6lf/kBXiOOmXrOUKT6O4UBjPDmCtuTyfOYk9BIKDwKMRg
	 FgYYMt06thhDlCX/Hjl3d2c6NDIDDQjk8H7nnal2pAsAQS83kFbFf5NaLyoySHSwrMllp
	 NAYts/odaeaW1Nm0VUFAH+5vsL3UNt3PpK93XwjIJb39t7iycb86wT7zmCN/iB017og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606790;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Oaa2erXDVS7REp5BaMY/uX0lOhsNPIgD5RDf+HAjclk=;
	b=Op0F74XLFcSvez2eMlKHxOP/YZqLxO5VHiWeGTKEdS2JnW0193YdMHb9TPfA/bTnfWxr
	 ymF1R1H/eCjemTtF7jVP9YrHewHgFgt9Oi402n2uyfwHGTkdUuhjqyucy+3qQPU4CJuY2
	 9AQm2CvkgFB0PFk7ISd+kEwo6O9xcxV6DPuAZpO9Z7qtSXgVZMsQFb/pWQU6aTXNXsAtk
	 4UXkwcoCfCmVk6JY2HvXkKGLJOTxyBdlKWgZParWiJ14yyVRuZBsaABOGv64QS2D5Duo/
	 igJZkztpLM4Ocki4K6r0bXBOBYmF9Ezl09Mfn0KE1sADm+pxw/vfWrdSF6d7MW7bk6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=IpFW3CYo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UiVzYCiE;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9100E60A5BEB
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9100E60A5BEB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=IpFW3CYo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UiVzYCiE
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 1DEDC13008F3
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:13:07 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:13:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606782;
	 x=1797610382; bh=Oaa2erXDVS7REp5BaMY/uX0lOhsNPIgD5RDf+HAjclk=; b=
	IpFW3CYodMySUgT8NEUHX+4W2OdYjhud6BJPg1B9+VpbD4vc/NxNCv4YUP2E6sTr
	gka7BG1LNOxKgAh2DZ1u4kZPcQ3HNqC2FUAU91SZcnLkN0K7OHflLT/6e/X18R2K
	tnYsn14FeJCGYsIBLI+uUy3Z1FcBRcqSeBb+FqT/lyqtaFNvhuwa1ksLi2k0bvE7
	lXuyC3gMTkxMfW/6S+jrSJof1WTG/cPYseFaG7oleEyOp1CDNPBT+NN1GLJM1d3C
	9OrGCmt4zF/VXKY79aIU9liQthW6IwkUTBY93Y6a/hPqyRC8Xukk6JvJzuU902a2
	eFyqbdmdk31a+3PR/rr1/w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606782; x=
	1797610382; bh=Oaa2erXDVS7REp5BaMY/uX0lOhsNPIgD5RDf+HAjclk=; b=U
	iVzYCiEJ8KxsxROpS9TSV8NjcjBEA8V0orCD+4IH0soBU14W3nDMZoQdY8TyvkH3
	OZ30fEZEiPBMMmtpQrpbOIIC73Fs1YXscqaVwN+Zs7ZfMQ3Xb0UgeAhg3R8xZgyn
	TtTIK3Jc/TPI4wmKsDPupceepPQK51VAHMULorzfvDePAO3gl6JsKthi1kGWQMy1
	Gyo0i45fKvjhORoIjxDVhLxZEFT/y+38iXxdA3EQkvBoAld50fOFM/1oKZf+l5Ox
	kcdUaciLc/x0Z/Gf9ioXNr60YhbMf9AKp79IATZkU4R0hieTvIkBbYa3Wh3ix+pF
	MjwlKdXKG5f+d3JveTPGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606782; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:PunIyl6CRetlzPvaZj+DRPFwCinofQBuRjCtvAWPRKCoYed
	0llOwgdyqRTe7rUDrFc6zUMJlytqrV3eOAG5etAlL9BjOyqtiqf786PdMTjtKIMN
	iUV1ZEmnkEA7e3HkL6vTCz6lemP2Tolu5PfxFD7OpoTb52ZpEQVyxdeDaXbc81Kc
	iOZ+c8j9gL52JoYPTS/SpmKYG6nCeIgOnegY6EkOeU4VNJ8aUDL2twzMLuJeB5yh
	vp40LwLZlgTy4mMySfBv5XfwDQ/xkdB8Oxr5O31+ph6S4/vC8MBdI7vTOBY9O7T7
	dTrsud0Nrm9/dl5XXbBohJ9AlXGyup+AO+8tHRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:HEHQeoaViGLyIiJrb/PvplaC3Jtfab754vC33T/UmAg=:VoBtqiCdTotxXzE+rW8K4HdbDvstJsDsxaE6Ao7dxGA=;
X-ME-Sender: <xms:fk0la78TtuINI4QO4HdQD_49yD4B90D3HqIzNcmoVyVi0y--CheKZA>
    <xme:fk0layjW5s5Jen12mFMnc4cPr1yQZnm-LXmNLZAxcb_zjJl3IuS8xl6P3tonJX6k_
    ioyRoBl3ia8atXZ0xwjpUZpVFSQdBVk667D6mhFRybaLgLk6F-Whz0n>
X-ME-Proxy-Cause: dmFkZTFjFmADZ8msGsYGvbCWnT27PUUkuQvK0HqQ9ROf2fXFy7f8qzq0fBTQu5lgfi00gC
    oAptJtDVfZdk8w5IsnBxUnnxsNSSMv37FO14XTJJ7msu7EXjg4XjmBUEG/gDgfgf1aujAQ
    wMV9pT7WyKvvbQWEwSrxEE9jATDE+uPpIpZl4DLMEtrmk3yeLHK6LZqL2C2KGdoCl4h008
    1KdA7b+kS84WR/3o333f68Bgd1B9CE7HKyPo1vcc2DMDmY74NMbzT4oCZyYi+apgYxODTG
    XZ5H5NwWKRYEeJ8Wc6naxglTGBJ5orz7k0Yqyjap8zesZ/jmgNbw0Q/9zCHyWqbwn7b4S8
    pafDULHxFfSHU1E1I2EKLuY3OAI+dGlOHtWMMmuqw5LgYsdjwKhJQjybX0t5ymfH5tk4tJ
    YM5wnn2ZkmoVCo9X/u3xGJVDoU4JxA1NgcguhJh2eU9OmEvo9XcfGBQ7aeU/yy3GNOt4b/
    n12/WWS0HJALBasbEmHhOEgZCl/pM6Lm1d8TUpP0ywDdy2mc17jIDtYo5qFHRqWDjN014G
    WALN/PI94bO37jOmmR1szFbQhq/l9cIyyy0NSFKOqoKM6wBqcG+UNyP6AwhgB+oN59Jv/w
    yq6siBbNehg6zqNpXMJpXiypq1IXkX4HbKdIfmEqJqlFxevtF1nR2DQORBdA
X-ME-Proxy: <xmx:fk0lay02SHmIAo-RrrGo25_RUnpOf8G5HEG5oiZcdHPzEOzEHo7d7Q>
    <xmx:fk0la7bHUA98A13e-_hqSTvHOx05YGP2dgJnfn3ZAsXt39fXULBvMQ>
    <xmx:fk0law4CJ_qTadT39ii_OhwXt804jnG5nSYX06KEisp_p27CEPflnw>
    <xmx:fk0laxIVWfbEpfDQ1rBqEDpFqSPWPZC4rw-yM3eRLvLClfIYVi9ZUA>
    <xmx:fk0la660_zotrzGlAF0zampq5vYwSnAuGbNhsrufYWJZw--XKJwy4axC>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 2A7DBB6006F; Fri, 18 Dec 2026 10:13:02 -0500 (EST)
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
Subject: [PATCH RFC v3 06/15] fs: add F_OFD_SEAL_META
Date: Fri, 18 Dec 2026 15:09:38 +0000
Message-ID: <20261218-b4-ofd-seals-v3-6-93593b025d9b@bacik.io>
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
 fs/fcntl.c                 | 11 ++++++++---
 fs/file_attr.c             |  7 +++++++
 fs/open.c                  |  4 ++++
 fs/utimes.c                |  3 +++
 fs/write_streams.c         |  3 +++
 fs/xattr.c                 | 11 +++++++++--
 include/linux/ofd_seals.h  |  3 ++-
 include/uapi/linux/fcntl.h |  1 +
 8 files changed, 37 insertions(+), 6 deletions(-)

diff --git a/fs/fcntl.c b/fs/fcntl.c
index ce81d079621ae..b54435f10c395 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -472,10 +472,15 @@ static bool fcntl_sealed(struct file *filp, unsigned int cmd, unsigned long arg)
 	case F_SETOWN:
 	case F_SETOWN_EX:
 	case F_SETSIG:
-	case F_NOTIFY:		/* these can change the owner and FASYNC */
-	case F_SETLEASE:
-	case F_SETDELEG:
+	case F_NOTIFY:		/* can change the owner and FASYNC */
 		return file_sealed(filp, F_OFD_SEAL_FLAGS);
+	case F_SETLEASE:	/* so can these, and they are on the inode */
+	case F_SETDELEG:
+		return file_sealed(filp, F_OFD_SEAL_FLAGS | F_OFD_SEAL_META);
+	case F_ADD_SEALS:	/* the seals of a memfd are on its inode */
+	case F_SETPIPE_SZ:
+	case F_SET_RW_HINT:
+		return file_sealed(filp, F_OFD_SEAL_META);
 	default:
 		return false;
 	}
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
diff --git a/fs/open.c b/fs/open.c
index 8934bdad1b308..e0382c212a72d 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -707,6 +707,8 @@ int chmod_common(const struct path *path, umode_t mode)
 
 int vfs_fchmod(struct file *file, umode_t mode)
 {
+	if (file_sealed(file, F_OFD_SEAL_META))
+		return -EPERM;
 	audit_file(file);
 	return chmod_common(&file->f_path, mode);
 }
@@ -891,6 +893,8 @@ int vfs_fchown(struct file *file, uid_t user, gid_t group)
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
diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
index 1e6994c6d2600..17d0a42a2bf3e 100644
--- a/include/linux/ofd_seals.h
+++ b/include/linux/ofd_seals.h
@@ -10,7 +10,8 @@
  * The seals that each kind of file takes.  A directory takes none, because
  * openat(fd, ".") gives a new open file that would not have them.
  */
-#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS)
+#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
+				 F_OFD_SEAL_META)
 #define OFD_SEALS_DIR		0
 #define OFD_SEALS_SOCK		OFD_SEALS_FILE
 
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index ea55cfd8576d7..59afa7c797422 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -100,6 +100,7 @@ struct delegation {
 
 #define F_OFD_SEAL_REOPEN	0x0001	/* prevent opening the file again */
 #define F_OFD_SEAL_FLAGS	0x0002	/* prevent changes of the file flags */
+#define F_OFD_SEAL_META		0x0004	/* prevent changes of the inode */
 
 /*
  * Types of directory notifications that may be requested.

