Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452463;
	b=IXjI1UN973+07CbTaRMrjMhwCqzwsafzfxVfHG2YVmG+YafH7eWuoQuqdUq+wRwrW7aA
	 onKT84uvVyTzuPk6Sf2bZ+OLOhCGK1x1EvsReMMQNmVHvVOq/02t5gSEKzWE4aAsZ8HIp
	 4B8nDbZyiu33leFZaHba7VbXRL5JLQaOpHEgCXMeMKy3+nOEwLW76Y6C16bRYnkiEmqZM
	 n/quODKv8BubbAzbg0Q0hhsQ1vHep0+wqF8qCp6cLgrhA7bawRo4Tnro/VfWFreFBAO+b
	 xZUo0ifuUT4agkmVhDyhzB6AMuiclXimncPV8NWYQjokd7ScJNjFfQMFb+91J8u/mDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452463;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ljxqiF3UWi5lExCfCERYTjDzO4XYlrnaZY4cWX2tWdc=;
	b=i6vm9TZFHpD8OR4IlAwf44Myg9AOWUZcPEW0GmauMnsHVg28TiOSznOP1yziXwdUE9+e
	 mVxW3gjnjm5o0vVnLukwRCwuxOzk+hWxHPl3JlVYH3bOzgAjsn1Xs8/j6vAqZsKp9jN8Z
	 NTi29fb5k3Bnlfzs0y0nwMwYXC8h4PeDbRgYP1cpL8ip39gBWBtnPdT5sPaENI9XWT2Bb
	 F87QdOLECmWqcWznqoNU7Glq7oGGDpPnvaH+M9cZ0YBR7H9ShRYTXamUxe/LCTszHCHwG
	 A0/9t8gOjIu+J26keRpvjIOdBb6DEP5KwojJB9aFKmQX1q3kGuyH4fxT4ePuOUCYo5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="pljPw/75";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="LE7U/oF6";
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A89260A2638
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A89260A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=pljPw/75;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LE7U/oF6
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id EF21713006C5
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 15:21:01 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:21:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452456;
	 x=1797456056; bh=ljxqiF3UWi5lExCfCERYTjDzO4XYlrnaZY4cWX2tWdc=; b=
	pljPw/75oZwyJHh9M/McI4n1VMSW1v5QCxugA8yfxSAfuYKIiXDeMzVlooTTyOrO
	8foktbmaeJq1K9GH7WzFwJBm3XtrHwrl2g4d3RzmeKYZV6xyFP4pSbTQdda1N7hF
	isOGyQH+w5N6KCWYOfp1YMHCpVqBkVFi5vo3Dyy45W1vYof5W6UF/+//5WyYk8zA
	5IWtbHI3YUdjBivyOPt1Ulz5JhfCB5gx5gNiBseslxATJDfE4KLncF3ARjQjSxP9
	9J1QOEQsCogqLr1QQ/5Pxl9UBaFpBU0EGcw0CeJaDiBcIQS0WEPw9ZF2nYZapjHN
	34jHeFIg7wY9sK5iWlIP3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452456; x=
	1797456056; bh=ljxqiF3UWi5lExCfCERYTjDzO4XYlrnaZY4cWX2tWdc=; b=L
	E7U/oF6uKhODPzrrAPHXvn1GnSS7R2W6hf6X97D2VXninLarki9Lxbd4cgR0rU6z
	nHoxApFz5p4LznuDRIFhUC4glu7RJjGC6WWFCl5xNwBO+1EemBydgLuvyw/5Kgfo
	x9srY4N8mhwlIl/1R2K08HtlWAkac705LKFK0apPaJLuXcINSG4Stct1E+FXv6T6
	wX1pW9PV3sk7TZh8MoqCdZkUGhs+7BJkrzbS1k6bBgSxsg0s0hag/wYOcrEyU7Vf
	R660g+DkqDNPkbtDZ6sr2PQqNvv8p/ZOTVguFtUF9CmCCbqlJ26LX4T7mI6MWdRB
	vniB1huhflEaluQSp06oQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452456; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nLllxLCy6qpfWrXR8aFiIBmcXuVq6EiSoYWeD3yvWs5mJEn
	wyqpW/oOcA4eofwgS6MR4dRtac/EU0GjsBw+g1u97cEMptSENTGbs0bJPjnqoaT4
	JXSqwegVC5//U8pfCD/GOlA/d0bL0132E2iEdFP+HYDAbkfsqclLtFj5jTJYYfcT
	a5yWtDWEfK9YgQLftXDyQek2RZ2BQM/6kIR7yK8kulWWPb2Dqgmj9ZzjKHvT/RGD
	+WxTWe8Gs9mbESV1whtzYF9jT0EZZy3ShXoAmd/8kERNxT/2Ti68lJvoW0YrpWVx
	rOnys6rhxvh/SPeKfKPbdURrShRVgL2ZReC6P6g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7urUge3Tx+/s8g88sk7nYzfePy7Xv0wT8TeeA9JCmr4=:z98A2VzBk74O5vyTBrRbfl5jCQvb0BJ7fR5+tbmybdg=;
X-ME-Sender: <xms:qPIiawww_B5U6VrzmyfPUNmA0iYV9WWWROd6iB-DmgA0raiF-VbziA>
    <xme:qPIia_EQKlMZb4MMTUKhSxJBAI_jwofQ56ZYkSjb1-kdVo0Lia3VG7uPn5L6FnB1c
    A0ynwuJ0YWfue9Tu4zh3VhcBwA2ZFzUIwcbrICe_g9iORfa5UCXuwI>
X-ME-Proxy-Cause: dmFkZTF7B9bxnHgBuJeEfLoCy50dKJnz/2WUz9Ed0igJmFtRcSOlnFSNet1qC8V/bllv7i
    69zZpCyQNrcUgTWOZJKmvbKmnc+y8d9AMZ2P8YgHE9DxXQR2JDL1zKHa6T5Z1FrRwdRw46
    qPvfZVXbxsUIMVLo5tnKqa/3G5KTV5eriD4Ho7UbpmUCT00lR+Sp/YytQ/ftnqbGf9jrVH
    Vw0QngBrYY7Q9NzWEiNpBvH/SNXrg5r/dHe5v2Zp7SmG3vwU50BNjZFOvw7V+wlxQzNOmf
    eA7AcXAIzwPqzbzdrJZlFSwVw0aSc0BrhDcrWI/cUuge1BWKyty6ajaUs1MyzfNXUYkKZE
    NFmBRs37g96TIOJOQ/NcUEcObprloeBs8TQPfAGDNkyqqaYiCy0LayikrOEJwGbFIMd8Ca
    7m+4Ab9b6BBytiPZGdCCeUQL+JlTIG94DCnODVHtHuwyyxb2+B66LOSbcZo/JZ2NMrlZ2j
    ARPjK0mPsTHOISPv067qMjowBOS3nmW5hnWA1HH5+hvoLD1A5c5LMOUfa4zh+jTyOSA/K8
    gVgL6VAhtNiCj2Q19mr+MGg8fg335M5pfwpEFckmEJjSjBim7jGs5TNuHw8mK3sjDey+61
    fZ/7k/mKkif/8+wjca/CZv7V/o3nX+8Cbd6qpoBBF031pZm7Kulx1fIEEaYg
X-ME-Proxy: <xmx:qPIia6_AVLYGSc6Fwx_bXXW86g6A8tFQDVeW8HOSk4YFeTVbeiD4SA>
    <xmx:qPIia2FjxkjGtRkfUcS4DZ0KiHapcVGDQkQMW56CT7jSqHJa0ZQyCg>
    <xmx:qPIia5Z83iGV-lm_Ha1riz3F8lWYNv4iJKGytXLsbDjZlFovAEb1gQ>
    <xmx:qPIia6MXXbEL5icVhgYX6rt7BCi_Vr7rXUIH7ve3bc_P6oJwkVRbKQ>
    <xmx:qPIia10SVQSZpkXbuoeEY71bu4Z-t6MoumyHuXnyay6cqFnzJGbGgecA>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 21237B6006F; Wed, 16 Dec 2026 15:20:56 -0500 (EST)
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
Date: Wed, 16 Dec 2026 15:20:35 -0500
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
Message-Id: <20261216-b4-ofd-seals-v2-4-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 04/15] fs: add F_OFD_SEAL_FLAGS
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The file status flags and the owner are in struct file, so every task that
has the file can change them for all others.  For example, it can turn off
O_APPEND, or turn on O_ASYNC and choose the signal that the owner gets.

Add F_OFD_SEAL_FLAGS, which makes that fail with EPERM.  O_NONBLOCK can
still be changed, because programs do that all the time.

Taking a lease, a delegation or a dnotify watch fails as well, since it can
change the owner and O_ASYNC.  Giving one up doesn't, because whoever
breaks a lease has to wait for that.  autofs turns on O_DIRECT for its
pipe, so it doesn't accept a sealed one.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/autofs/autofs_i.h       |  4 ++++
 fs/fcntl.c                 | 40 ++++++++++++++++++++++++++++++++++++++
 fs/ioctl.c                 |  9 ++++++---
 fs/ofd_seals.c             |  2 +-
 include/uapi/linux/fcntl.h |  1 +
 net/socket.c               |  4 ++++
 6 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
index 7729a876545d3..2c453340db11f 100644
--- a/fs/autofs/autofs_i.h
+++ b/fs/autofs/autofs_i.h
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/list.h>
 #include <linux/file.h>
+#include <linux/ofd_seals.h>
 #include <linux/magic.h>
 #include <linux/fs_context.h>
 #include <linux/fs_parser.h>
@@ -229,6 +230,9 @@ static inline int autofs_check_pipe(struct file *pipe)
 		return -EINVAL;
 	if (!S_ISFIFO(file_inode(pipe)->i_mode))
 		return -EINVAL;
+	/* autofs_set_packet_pipe_flags() turns on O_DIRECT */
+	if (file_sealed(pipe, F_OFD_SEAL_FLAGS) && !(pipe->f_flags & O_DIRECT))
+		return -EPERM;
 	return 0;
 }
 
diff --git a/fs/fcntl.c b/fs/fcntl.c
index 35f4808993cbe..7a693a6e6366f 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -455,6 +455,39 @@ static int f_owner_sig(struct file *filp, int signum, bool setsig)
 	return ret;
 }
 
+/* Does a seal on the open file forbid this command? */
+static bool fcntl_sealed(struct file *filp, unsigned int cmd, unsigned long arg)
+{
+	unsigned int flags = arg, mask;
+
+	switch (cmd) {
+	case F_SETFL:
+		if (!file_sealed(filp, F_OFD_SEAL_FLAGS))
+			return false;
+		mask = SETFL_MASK & ~(O_NONBLOCK | O_NDELAY);
+		/* setfl() ignores FASYNC for files without ->fasync */
+		if (filp->f_op->fasync)
+			mask |= FASYNC;
+		return (flags ^ READ_ONCE(filp->f_flags)) & mask;
+	case F_SETOWN:
+	case F_SETOWN_EX:
+	case F_SETSIG:
+		return file_sealed(filp, F_OFD_SEAL_FLAGS);
+	/*
+	 * Taking a lease or a dnotify watch can change the owner and FASYNC.
+	 * Giving one up is fine, because whoever breaks the lease waits for it.
+	 */
+	case F_SETLEASE:
+		return (int)arg != F_UNLCK &&
+		       file_sealed(filp, F_OFD_SEAL_FLAGS);
+	case F_NOTIFY:
+		return (arg & ~DN_MULTISHOT) &&
+		       file_sealed(filp, F_OFD_SEAL_FLAGS);
+	default:
+		return false;
+	}
+}
+
 static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 		struct file *filp)
 {
@@ -464,6 +497,9 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 	struct flock flock;
 	long err = -EINVAL;
 
+	if (fcntl_sealed(filp, cmd, arg))
+		return -EPERM;
+
 	switch (cmd) {
 	case F_CREATED_QUERY:
 		err = f_created_query(filp);
@@ -579,6 +615,10 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 	case F_SETDELEG:
 		if (copy_from_user(&deleg, argp, sizeof(deleg)))
 			return -EFAULT;
+		/* like F_SETLEASE, see fcntl_sealed() */
+		if (deleg.d_type != F_UNLCK &&
+		    file_sealed(filp, F_OFD_SEAL_FLAGS))
+			return -EPERM;
 		err = fcntl_setdeleg(fd, filp, &deleg);
 		break;
 	default:
diff --git a/fs/ioctl.c b/fs/ioctl.c
index 0cb1aa8922169..b3a9eee7f1d73 100644
--- a/fs/ioctl.c
+++ b/fs/ioctl.c
@@ -23,6 +23,7 @@
 #include <linux/mount.h>
 #include <linux/fscrypt.h>
 #include <linux/fileattr.h>
+#include <linux/ofd_seals.h>
 
 #include "internal.h"
 
@@ -374,11 +375,13 @@ static int ioctl_fioasync(unsigned int fd, struct file *filp,
 
 	/* Did FASYNC state change ? */
 	if ((flag ^ filp->f_flags) & FASYNC) {
-		if (filp->f_op->fasync)
+		if (!filp->f_op->fasync)
+			error = -ENOTTY;
+		else if (file_sealed(filp, F_OFD_SEAL_FLAGS))
+			error = -EPERM;
+		else
 			/* fasync() adjusts filp->f_flags */
 			error = filp->f_op->fasync(fd, filp, on);
-		else
-			error = -ENOTTY;
 	}
 	return error < 0 ? error : 0;
 }
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index df20ebc14767c..096ffc1e46a22 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -17,7 +17,7 @@
 #include <linux/spinlock.h>
 #include <linux/user_namespace.h>
 
-#define OFD_SEALS_FILE		F_OFD_SEAL_REOPEN
+#define OFD_SEALS_FILE		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS)
 
 /*
  * The seals that this kind of file takes.  A directory takes none, because
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 76cff3053a164..40efe4c45fe4c 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -99,6 +99,7 @@ struct delegation {
 #define F_OFD_GET_SEALS		(F_LINUX_SPECIFIC_BASE + 18)
 
 #define F_OFD_SEAL_REOPEN	0x0002	/* prevent opening the file again */
+#define F_OFD_SEAL_FLAGS	0x0004	/* prevent changes of the file flags */
 
 /*
  * Types of directory notifications that may be requested.
diff --git a/net/socket.c b/net/socket.c
index 08658a9b8065d..8691e9e83f4bf 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -90,6 +90,7 @@
 #include <linux/nospec.h>
 #include <linux/indirect_call_wrapper.h>
 #include <linux/io_uring/net.h>
+#include <linux/ofd_seals.h>
 
 #include <linux/uaccess.h>
 #include <asm/unistd.h>
@@ -1384,6 +1385,9 @@ static long sock_ioctl(struct file *file, unsigned cmd, unsigned long arg)
 		switch (cmd) {
 		case FIOSETOWN:
 		case SIOCSPGRP:
+			err = -EPERM;
+			if (file_sealed(file, F_OFD_SEAL_FLAGS))
+				break;
 			err = -EFAULT;
 			if (get_user(pid, (int __user *)argp))
 				break;

