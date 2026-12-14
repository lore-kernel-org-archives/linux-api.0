Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277089;
	b=0I1Q1y1+3oBW3lZcCYI1XbCLNI7YcW/TLfdtSqttqPODtyV4442q1+mUodIbD+E/kSaY
	 evPw5TyIVXkU74GiVe79yrsRYWP1v4stDCyfuVR/Tt9P9d5C1vuhh9pPsFK8W9n/57hpi
	 Se/MtQOSOzdiaRKdy7zCnPz3Szkf7RFi1rSHCOy2aRYfQwz1m3KhBKlkKYnllu2Ff+sGL
	 YqEYP8SeAYrxpckIuWRLuclxhNX0uY1PSZ310CsxVyO2h9cp+4EPncciTgVXojQHkQHVk
	 whGoIT0Lv3u9ja0GoUDeOtDrtlv1ZAbZFbFEe16UqcxF/dxAPZ3gviYg7h/k4tuzriA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277089;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=x+OTRhQ6Ki6jH6fSdDxIxvoQALpDRWuNXaPuSeok55c=;
	b=WoKuD+oZZ3K4Z6p7m5GKc8KDwfaxlRO4aZx1xp7FwmqvX2wBfyOxLfxY7/TSA3tGfFM8
	 2lQ77J5uXlCaty5bUzgjHriwPFMg1JWJr+MP3TsYWiUjNIyajznA90WM+l136SNFpmKDo
	 4gDJpzddyf3/dQNedwGc6VnxnSMRJ1BzX+I3QKHi9s00ZBHTH19P7NlaEYzHos5e84IvP
	 YQc0+uOL44Y0LOGdTRePK1t64lLN8DAsT4RPLAqwARMlSGrFEddzWDxIXv4q5SRkX2LxL
	 jt5RupRzWQchM17VzguUOvMRQ/YVPRtpT1pJmjv1Nm0HxtsQh19YkF72tvErUZe3weg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=UCuKJlWB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VJ2xgdM9;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49903606A32E
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49903606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=UCuKJlWB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VJ2xgdM9
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 7FB5D1380348
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:38:08 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277088;
	 x=1797280688; bh=x+OTRhQ6Ki6jH6fSdDxIxvoQALpDRWuNXaPuSeok55c=; b=
	UCuKJlWBqgFUL4WiAJ3K0t6we1t76d+Y9ZOb2rtBtkhknm/XAZcijq0Ut6Mrjn0K
	UYFNhXePTK0JIYaT3VeqzzgRqESjcm5zNAFkJyPnc7D0xr4wvrWUl6wrr0+mF71W
	hZaeo1Fk71h/FsEQ1VsQ7qfP7nm1XoJfwZFoz5/glwVXoBTV0QhsGL9o3mg9HFKT
	1suKXR/ZejTOgqw91e3ek0GTwyf8dG4u2Ad7hoHgGnvISiBfNPwbgPK4Pw2Y6xLs
	TRbZcUkJuszePBwHmK9HKcBR55BeERev+oCyaBrW23oeI+q67LwFvCzF81MJrveK
	Qu87pPzYQo6IFDqgtLtP6g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277088; x=
	1797280688; bh=x+OTRhQ6Ki6jH6fSdDxIxvoQALpDRWuNXaPuSeok55c=; b=V
	J2xgdM9nO59yEcOY8sj/7vkGL4Hq89SsYGKSU9Vwuz8uZRB9lJumtEc+AD4OAHcs
	jWQvtfTbg4v09uKMMnu5UtHSfCSH6VIgadT4/jIlJoV6WjkkHwTkE5J7tFx/4slO
	gMhDiO5/pEQHkEbFzPnAPCDzgeNUZ5EEFhYp71SwEpVS9REti54Wr4A28Daq/+H9
	/RnEEZxcdxvkt3Eoz7HluPTDbPiTViPOdFAXRHV0wrUANBgrxinsQCTuDl7Gl1nY
	FXLa86CON9m1Vs/t/IUJywaANK2n+tAkfjU7QErqUNE2fMpb8UM6uH83aFRLrnWj
	EUfky7Nu3eXXgoidcUCRQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277088; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:fgVg23P09+dyQhWPGYgsyTnkpzwFnMnpxJvJlL74B3d6pg7
	oxlM3vrZRF0gAfUH3lhNJS4yxcdbPNMm3lMLfZIgR1HQKz4NB4SQ4i78ve/Z91Ki
	nwUAGRIIKs+UheskAf5Y3YDRjsEJVvb7gt6G2GbgjnLIgbkJ5fUNg20ygW/80HxM
	nWfI4DEZfAXdhrbKqoimPqErY2zGt1cB04oJEz0yfxTydw47fhuephSdtqTVIALg
	LSCd7s147VJCMGud7zV1PYb99ZS4BHecG9k9o6eAt9cFcf4+l32ThMNG1Kljm9/K
	t3gDjOz6rqlFmd9b8JvxazYSQjL8DLVdQA3zovA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ODz9f8GyTQQVFNfUa48Kt1U6jRyZGhKHEte6axc3AJw=:RjMAf5T/lsX0BmllSoQ1Uq08mLWI5+lB9C1Vh0tiU6g=;
X-ME-Sender: <xms:oEUga5MtC1CljZJciLvBXSTRsL0Ga6O6-G4GnJs7gUtDePG1Lcrcgw>
    <xme:oEUga2xNx3jaxesbg-pqLN_x-MvKg942guoKHmoPUy5FEVK_OFdNkDC32IjJmgk11
    ECUGwScTdd_xKg9ttSECU0z2Z2t_ilKtpyijYIp0oGiDyLvymDuKPn->
X-ME-Proxy-Cause: dmFkZTEsoPoeDMgEEHQd3wCCZnXHxzg+/S4G0AwmLm43pUqHff5KkAeQmibNveYl1BInQe
    TyzCPlNAjcqBQISQrFuj4rUWbUm1TaJ9WCihjdNXHyUoZRUD/h167xzEgJdhwNqUSKfmoB
    zKQYwkydWqHtkhsuOaFU77LETpnJTEvHshrU4EAzlbYvhcFoXdJJkGl7sGnOiQ6X5XHR4f
    pkufqHT4COGXjugE6ndkrsB/6KHYHIMqo2Fp0Ix6NmOWYN2xuJ1lXk3VNda37ENp0ym3kn
    ljH2G82rsOePcOjqIzQEnSLNl6OKEp6ndFm3zVX4GHBG4r+BQ9EOf2rCOLcVlZKzfjmXfa
    i3rn8n8v/f+PUkbm1vfhFpcT89Q8/FR866e0SbyEbKATXjAptmgCQ/WGBCugg+pYPNTkNH
    EeLP5kIn3hpsN6InpKMoWqkgdSjsDt9kS1csEXarzciHloBjEjK9UXr1Xy+a7Oyfezre/H
    xGIYvdU8ANpu+8ISxnRX8UWMmvxrhRR05QGZYYMARXctqS7Q4ggRdPZr66c/HuJMkRkykF
    eG6LCTbQ6YBsPl48olOXR7w+3SAtS70lozMYAOLwE0fLsXB1pCQsdkbwG5IBtuJu+o0ujj
    KyTzgiDT4TksQUmP/qOhIjyLb3Iq6nSQeFkmqyEocwF0bwQ+C30khwCD5M7A
X-ME-Proxy: <xmx:oEUga6ThbUvm36QzxNY5SiUtDXP9AWixkheyW1qEK0lLsgoCYkyfPA>
    <xmx:oEUga1GgJdxvzwHdMPtRWpDMwrFOevKsmGW3V11JTyu9bPPC2Wg8Dg>
    <xmx:oEUgaz4AiO8D8ZDMnO-55b7ucuVp8r7TqmqCwonu_aTjOd2Ubo1kIw>
    <xmx:oEUgaymx1AfnFCHch1EBF3wSQth5cPJk1GzfCYDhG1QmQErlGyF9ww>
    <xmx:oEUga6bsq3Q7KlZsWuRZr1ABe6chqICAtsAGTuy1WDVMn0rtaw5HYsRR>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1BB17B6006E; Mon, 14 Dec 2026 14:38:08 -0500 (EST)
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
Date: Mon, 14 Dec 2026 14:37:47 -0500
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
Message-Id: <20261214-b4-ofd-seals-v1-4-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 04/13] fs: add F_OFD_SEAL_META
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A task that's only supposed to read and write a file may also be able to
change its mode, owner, xattrs and so on, if it runs as the right user.

Add F_OFD_SEAL_META, which makes fchmod(), fchown(), fsetxattr() and
everything else that uses the open file to change the inode fail with
EPERM.  That includes things like F_SETPIPE_SZ and the seals of a memfd.

fchmodat() and the like with an empty path already fail because of
F_OFD_SEAL_REOPEN.  What's only in a single file system, such as
FS_IOC_ENABLE_VERITY, still works.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/fcntl.c                     | 15 +++++++++++----
 fs/file_attr.c                 |  7 +++++++
 fs/ofd_seals.c                 |  2 +-
 fs/open.c                      |  5 +++++
 fs/utimes.c                    |  3 +++
 fs/write_streams.c             |  3 +++
 fs/xattr.c                     | 11 +++++++++--
 include/uapi/linux/ofd_seals.h |  2 ++
 8 files changed, 41 insertions(+), 7 deletions(-)

diff --git a/fs/fcntl.c b/fs/fcntl.c
index a53b3862c97eb..e90cf6437e243 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -474,15 +474,22 @@ static bool fcntl_sealed(struct file *filp, unsigned int cmd, unsigned long arg)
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
+	case F_SETPIPE_SZ:
+	case F_SET_RW_HINT:
+		return file_sealed(filp, F_OFD_SEAL_META);
+	case F_ADD_SEALS:
+		/* the seals of a memfd are on the inode */
+		return !(arg & F_SEAL_OFD) && file_sealed(filp, F_OFD_SEAL_META);
 	default:
 		return false;
 	}
@@ -618,7 +625,7 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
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
index 11589dbcaa221..7e5992043f182 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -19,7 +19,7 @@
 #include <linux/user_namespace.h>
 
 #define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
-				 F_OFD_SEAL_SEAL)
+				 F_OFD_SEAL_META | F_OFD_SEAL_SEAL)
 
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
diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seals.h
index 266567b4df603..7dfcfe38ef67f 100644
--- a/include/uapi/linux/ofd_seals.h
+++ b/include/uapi/linux/ofd_seals.h
@@ -20,6 +20,8 @@
 #define F_OFD_SEAL_REOPEN	0x0002
 /* the file status flags except for O_NONBLOCK, the owner and the signal stay */
 #define F_OFD_SEAL_FLAGS	0x0004
+/* no fchmod(), fchown(), fsetxattr() and the like */
+#define F_OFD_SEAL_META		0x0040
 /* no more seals can be added */
 #define F_OFD_SEAL_SEAL		0x0080
 

