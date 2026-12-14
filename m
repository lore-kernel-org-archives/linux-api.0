Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277078;
	b=mqEmEioId0iT/xYfpnLm275sd2jzR1ZyLXIquf1qCS+OI7ki3bBeEfkdRDK1MbqYnXEX
	 WgR91+L4NVS2zyBi1zUut498o0EblrKdAdXDLap9colOWA5Gm0sQGbUavOErxpzhtISqO
	 fJFGcisFTIz8SwMoHjUpIEuC8eQGEBWv9tf3uZlHBiWUEUvWAfRarv8o3nhe4CHmtvwRl
	 Y5U+sBggVMXo6IV/tpfifRhbubFGYPM21uGUCWvNNqyMLz3lDZWy/OdrpS/dxYd40dBnU
	 aJo4bXhhs2aHIrsVBwxnL6gzSkBT7i09q/kuEuTVNrHLRDAqvuukEaQSxzpiYIYSMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277078;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qV+e2jHj+lHXYjPNCv16RwHVByA2q+nuLFuVy2GoSTU=;
	b=GySLJsmnTVAZOFcjWvZD9MAZlkat4tpGsBcQdQxcQQQADM7zyO/wqREmBzNk61A0RZzk
	 rXHLn85m5XvvfvCqnQBNxZ7VAdVFpt/RMwzRwjzkClHKVIgs+ahrPaHy9TKaBQCrSGRtI
	 4XOaIM8A7DYB3WRg4DO2ATf6CpG6fraodQITfzdGPJUEntVxmPC1f7Hj5eFT/gNDSlJkG
	 dypASR2aUJv2ncg3kmrw5vpfm4DAgqRXaqmH/5GDG/o6+d3lpi53CeoDa9U+rQxk3QVnj
	 EAAHIhSMXFwwB78zJcdrLckLSbKzSX+dJx1opd6aAeLZBOYTRf3QRFnPQ+u/wgN/RUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=fytKPPd8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jg4U95zz;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5AB606A33B
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5AB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=fytKPPd8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jg4U95zz
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 2AB351380340
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:37:57 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:37:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277076;
	 x=1797280676; bh=qV+e2jHj+lHXYjPNCv16RwHVByA2q+nuLFuVy2GoSTU=; b=
	fytKPPd8+PHciVU8pAuRT1E1bnF0LuyEQn2K/Sg2rmP1ERFp243eOTCsjb5whJS0
	alSdi0BkqG9xTmPSHDWEZDFonfXEhkXbUc8S810Yu7+Jiw8fxut32SsiIiGUwNn8
	A8QhbrbzZmkGHjUnu9Jsyxl119Y4yyx+VeI3NkqGXAquWDIHUvv+diac5ez8ucg6
	ZTvNgLQ38pkTjGIEH/yjz1CyvM5maD43G2QjB3UhphsmCxdtE200sdqKr/D9kMZm
	ohImtQD+xvpO+nuDusu5I43weimXXO2zgK/J4yIxjnvp97x0yYxCWsNln8ekC1Mo
	/G94ftKEuH8daBmyeZ4ctQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277076; x=
	1797280676; bh=qV+e2jHj+lHXYjPNCv16RwHVByA2q+nuLFuVy2GoSTU=; b=j
	g4U95zzqjdx0z+M6m3TVIe0I7Vs9xr5K2F5Z9A9Jdau8R8Dyk6ZWu/K382lVGPII
	sBbJvR6/zQOWSonH0FnlU4CNk0UyKq4/KcWyQqm7sjeXMPJ1jF65/73buoFkXWwK
	Rbi3EefJ+a4UiSXSubrWVdIHqfmRnB44hxxscI4ixl5Ndbbpnc3zS0Do0o/Vqino
	oGsVzwPVcTH+BvsG9xq/kO8bp/JaP9BuIDOTclaZNnnCTKk8fOCQyHY5O32rk1fv
	4YP7oTaezDjKAqO+qhvhO8RtwoZgy8w+yUU1SuJveFa5Wt+rEsAjknPcVHy2AKaf
	SEMvEE7fkc6nu5KUDicYw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277076; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lYaOHa6HZgnBaOd0y+PwXgEF1/un1jNm5OBxZpM73N5xNxo
	6XiebEERXaue836Ae27953rFhJ9ZnlT46fvTLHejHyzvToCO+LgtieASgA61KRrc
	5esnA/DkVFMOn4ERXyua8PXwVJmB4+cjgtBmvABvxH6emJ2+Z8pMTdPHqLkeRgWt
	/mm2baEAqMdopLKReN4voS6H8ON+NdknumtyxlUqWaVet9d1CnOuUSIs/719BhJU
	xWZB5GyOGFBDRth7mTF7KN7XEm4KAkPXpMq55/iO6weKl2wHhYDe0ulUv+HIyvtW
	WpFKNwOqhdiidaKDufyGDdPbsEJCRuxiaFDErkw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YGtxAJAgO2sUu9C77bOtW02DVVaBb30OJdp4F5GGf1M=:bFUJ/WIswsOSQHp4IyzCaucYAGmMQbuE75BWprp4nyU=;
X-ME-Sender: <xms:lEUga417p-IlYUQNGweMQ0GbNsdkmJ1QT9VrZOLG96kppKT5xzDOqA>
    <xme:lEUga94c2wH0ZB8Wr_NeeZbZkT_reGY01N75jQp-_-ikaW7yeN7eoDoqDwvFgBRt4
    g9Hcq79ce2vdu1CsRA58hEtHOoRmIM_4EvU4a02-K6SJiKSZViLULAD>
X-ME-Proxy-Cause: dmFkZTGr+kLWSrgLLLHhWwXuETGvDb51FQlW1CFU5MoQbjtUCFnL2NYA3xoTmiEUPsFe97
    7Hez32fLDIPX0I9mMO/FA6VkCrfhvnxDAfqkOUlUA12QlPtWM20gW6TuooOX/Ii+/8QciN
    6s7sXd3p9tHG+aHM/fGlFE6VO4LTAgCaXtn+SPtbZwAnsAkor4HMr+npXCOzm87irUA1EL
    768XqrTcF6/yoQHlJitdnnoTkfWnZSOAQqzIQFfwshDAmDenVUz7oqtf74PgWvd36LXFsP
    DKrnP4y5AFHpdVIzc2LSs+qaODw5MWXTOCJgV9I2NhRRM1vsBNpmZ4ctzusobT5y/GT7t9
    m4NJTxCiC59dkHkMGBON4KGyyeMP9CGK+TjvXBCwVAk0Nkbhj/0jj4DVfuytypqAEBXQ9c
    SrMf4JRR3U3O4Xz/4BL33XWCPIDXvwSWpxkI5TMO+jgwJyqAdXcNxefOQfWcqyRN0+aG5Y
    Y5zwpVVwkQZV+m4oFdp8/w3JO6IFtH2ZdhgQxQPrdcherL1nEuITE0JOSCG2lSlOO3ZPZK
    5sA1kzapc8OjgMX85mbB9aOY55Eyvs81AsiNezfq+oLzE0jj/Q9yvfGI+UY+Y/lm4tFf2y
    y2cTh1lPi+uB2pxnPTipk+i6Cf+1X+KpnnoAkGoq8FAhAVRxS9/IsfDIOtgw
X-ME-Proxy: <xmx:lEUga859DRlKOBfvOlM2sZAru7qgd2lRACJsrJ-TrWGq511fuiLmag>
    <xmx:lEUgazPaIDK2C8WrW4n20ymZXJG9KRgC4B-sWcUaf5i2wmOfySKP9A>
    <xmx:lEUga3ix2JmNF5-vSssEJHcFJWbucD7sjQ7IZX2Mr5nM9Xw_49umoA>
    <xmx:lEUga9tC4rgVY4f0Vo8DF2e5E2c2UjfjsWNK2eE_Yex3jwtHwJeVWA>
    <xmx:lEUga8ALpI5Kd9c4qYo9iuLfaZfWE7J_l4R3L8tZO-2HF9EIzc1zr9ZR>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 87512B6006E; Mon, 14 Dec 2026 14:37:56 -0500 (EST)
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
Date: Mon, 14 Dec 2026 14:37:36 -0500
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
Message-Id: <20261214-b4-ofd-seals-v1-1-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 01/13] fs: let F_ADD_SEALS seal open files
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A task that passes a file to another one can't say what it's for.  The
other task can open the file again with a different mode, change its flags,
do any ioctl, change the inode or connect a socket to something else.

Add seals for this.  fcntl(fd, F_ADD_SEALS, F_SEAL_OFD | seals) adds seals
to the open file and returns all that it has, so with 0 seals it only reads
them.  They're in struct file, so they apply to everybody who has the file,
and nothing removes them.

memfds already have seals, so F_SEAL_OFD, which is bit 31, says that it's
about these.  F_GET_SEALS can't do that because it has no argument.

Only the user who opened the file can add seals, or somebody who has
CAP_SYS_ADMIN in that user's namespace.  Otherwise a task could use them
against the one that it got the file from.

F_OFD_SEAL_SEAL keeps everybody from adding more seals, and F_OFD_SEAL_ALL
adds all that the kernel has for the file.  The ones that do something to
the file come next.

struct file grows from 176 to 184 bytes, so it still fits into three cache
lines.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/Makefile                    |   2 +-
 fs/fcntl.c                     |  16 +++--
 fs/file_table.c                |   1 +
 fs/ofd_seals.c                 | 107 +++++++++++++++++++++++++++++++++
 include/linux/fs.h             |   2 +
 include/linux/ofd_seals.h      |  24 ++++++++
 include/uapi/linux/ofd_seals.h |  22 +++++++
 7 files changed, 169 insertions(+), 5 deletions(-)
 create mode 100644 fs/ofd_seals.c
 create mode 100644 include/linux/ofd_seals.h
 create mode 100644 include/uapi/linux/ofd_seals.h

diff --git a/fs/Makefile b/fs/Makefile
index 84543545e1833..274592155298c 100644
--- a/fs/Makefile
+++ b/fs/Makefile
@@ -8,7 +8,7 @@
 
 
 obj-y :=	open.o read_write.o file_table.o super.o \
-		char_dev.o stat.o exec.o pipe.o namei.o fcntl.o \
+		char_dev.o stat.o exec.o pipe.o namei.o fcntl.o ofd_seals.o \
 		ioctl.o readdir.o select.o dcache.o inode.o \
 		attr.o bad_inode.o file.o filesystems.o namespace.o \
 		seq_file.o xattr.o libfs.o fs-writeback.o \
diff --git a/fs/fcntl.c b/fs/fcntl.c
index d83c3f929bc61..d3bc9c1634888 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -24,6 +24,7 @@
 #include <linux/pid_namespace.h>
 #include <linux/user_namespace.h>
 #include <linux/memfd.h>
+#include <linux/ofd_seals.h>
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/rw_hint.h>
@@ -555,6 +556,11 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 		err = pipe_fcntl(filp, cmd, argi);
 		break;
 	case F_ADD_SEALS:
+		if (arg & F_SEAL_OFD) {
+			err = ofd_seals_fcntl(filp, arg);
+			break;
+		}
+		fallthrough;
 	case F_GET_SEALS:
 		err = memfd_fcntl(filp, cmd, argi);
 		break;
@@ -582,9 +588,11 @@ static long do_fcntl(int fd, unsigned int cmd, unsigned long arg,
 	return err;
 }
 
-static int check_fcntl_cmd(unsigned cmd)
+static int check_fcntl_cmd(unsigned int cmd, unsigned long arg)
 {
 	switch (cmd) {
+	case F_ADD_SEALS:
+		return !!(arg & F_SEAL_OFD);
 	case F_CREATED_QUERY:
 	case F_DUPFD:
 	case F_DUPFD_CLOEXEC:
@@ -606,7 +614,7 @@ SYSCALL_DEFINE3(fcntl, unsigned int, fd, unsigned int, cmd, unsigned long, arg)
 		return -EBADF;
 
 	if (unlikely(fd_file(f)->f_mode & FMODE_PATH)) {
-		if (!check_fcntl_cmd(cmd))
+		if (!check_fcntl_cmd(cmd, arg))
 			return -EBADF;
 	}
 
@@ -630,7 +638,7 @@ SYSCALL_DEFINE3(fcntl64, unsigned int, fd, unsigned int, cmd,
 		return -EBADF;
 
 	if (unlikely(fd_file(f)->f_mode & FMODE_PATH)) {
-		if (!check_fcntl_cmd(cmd))
+		if (!check_fcntl_cmd(cmd, arg))
 			return -EBADF;
 	}
 
@@ -764,7 +772,7 @@ static long do_compat_fcntl64(unsigned int fd, unsigned int cmd,
 		return -EBADF;
 
 	if (unlikely(fd_file(f)->f_mode & FMODE_PATH)) {
-		if (!check_fcntl_cmd(cmd))
+		if (!check_fcntl_cmd(cmd, arg))
 			return -EBADF;
 	}
 
diff --git a/fs/file_table.c b/fs/file_table.c
index 666104f6ef4c6..7d982ff34147a 100644
--- a/fs/file_table.c
+++ b/fs/file_table.c
@@ -220,6 +220,7 @@ static int init_file(struct file *f, int flags, const struct cred *cred)
 	f->f_pos	= 0;
 	f->f_wb_err	= 0;
 	f->f_sb_err	= 0;
+	f->f_seals	= 0;
 
 	/*
 	 * We're SLAB_TYPESAFE_BY_RCU so initialize f_ref last. While
diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
new file mode 100644
index 0000000000000..85b3e3ab56717
--- /dev/null
+++ b/fs/ofd_seals.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Seals on an open file description.
+ *
+ * A seal takes one kind of control over an open file away from everybody who
+ * holds it, and still lets them use the file.  Seals are in struct file, so
+ * they bind every descriptor that refers to it, and they are never removed.
+ *
+ * Documentation/userspace-api/ofd-seals.rst describes the interface.
+ */
+
+#include <linux/capability.h>
+#include <linux/cred.h>
+#include <linux/dcache.h>
+#include <linux/fs.h>
+#include <linux/ofd_seals.h>
+#include <linux/spinlock.h>
+#include <linux/uidgid.h>
+#include <linux/user_namespace.h>
+
+#define OFD_SEALS_FILE		(F_OFD_SEAL_SEAL)
+
+/*
+ * The seals that this kind of file takes.  A directory takes none, because
+ * openat(fd, ".") gives a new open file that would not have them.
+ */
+static unsigned int ofd_seals_known(const struct file *file)
+{
+	if (d_is_dir(file->f_path.dentry))
+		return 0;
+	return OFD_SEALS_FILE;
+}
+
+/**
+ * file_add_seals - add seals to an open file
+ * @file: the open file
+ * @seals: F_OFD_SEAL_* values
+ *
+ * This does not check if the current task may seal @file.
+ *
+ * Return: 0 on success, -EINVAL if @file does not take one of @seals, or -EPERM
+ * if F_OFD_SEAL_SEAL keeps a seal from being added.
+ */
+int file_add_seals(struct file *file, unsigned int seals)
+{
+	unsigned int known = ofd_seals_known(file);
+	unsigned int old;
+
+	if (seals & F_OFD_SEAL_ALL) {
+		if (!known)
+			return -EINVAL;
+		seals = (seals & ~F_OFD_SEAL_ALL) | known;
+	}
+	if (seals & ~known)
+		return -EINVAL;
+
+	guard(spinlock)(&file->f_lock);
+	old = file->f_seals;
+	if ((old & F_OFD_SEAL_SEAL) && (seals & ~old))
+		return -EPERM;
+	WRITE_ONCE(file->f_seals, old | seals);
+	return 0;
+}
+
+/*
+ * A seal binds everybody who holds the file, so a task that was only handed
+ * the file must not be able to add one.
+ */
+static bool ofd_seals_may_add(const struct file *file)
+{
+	const struct cred *opener = file->f_cred;
+
+	return uid_eq(current_fsuid(), opener->fsuid) ||
+	       ns_capable(opener->user_ns, CAP_SYS_ADMIN);
+}
+
+static unsigned int file_get_seals(const struct file *file)
+{
+	unsigned int seals = READ_ONCE(file->f_seals);
+	unsigned int known = ofd_seals_known(file);
+
+	if (known && (seals & known) == known)
+		seals |= F_OFD_SEAL_ALL;
+	return seals;
+}
+
+/**
+ * ofd_seals_fcntl - F_ADD_SEALS with F_SEAL_OFD
+ * @file: the open file
+ * @arg: the argument of fcntl()
+ *
+ * Return: all seals of @file on success, or a negative errno.
+ */
+long ofd_seals_fcntl(struct file *file, unsigned int arg)
+{
+	unsigned int seals = arg & ~F_SEAL_OFD;
+	int err;
+
+	if (seals) {
+		if (!ofd_seals_may_add(file))
+			return -EPERM;
+		err = file_add_seals(file, seals);
+		if (err)
+			return err;
+	}
+	return file_get_seals(file);
+}
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 0b638cb096e51..3e44bf6efa3d0 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1250,6 +1250,7 @@ static inline int ra_has_index(struct file_ra_state *ra, pgoff_t index)
  * @f_security: LSM security context of this file
  * @f_wb_err: writeback error
  * @f_sb_err: per sb writeback errors
+ * @f_seals: F_OFD_SEAL_* seals, protected by @f_lock for writes
  * @f_ep: link of all epoll hooks for this file
  * @f_task_work: task work entry point
  * @f_llist: work queue entrypoint
@@ -1286,6 +1287,7 @@ struct file {
 	/* --- cacheline 2 boundary (128 bytes) --- */
 	errseq_t			f_wb_err;
 	errseq_t			f_sb_err;
+	unsigned int			f_seals;
 #ifdef CONFIG_EPOLL
 	struct hlist_head		*f_ep;
 #endif
diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
new file mode 100644
index 0000000000000..9df8d9825a9e4
--- /dev/null
+++ b/include/linux/ofd_seals.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_OFD_SEALS_H
+#define _LINUX_OFD_SEALS_H
+
+#include <linux/compiler.h>
+#include <linux/fs.h>
+#include <uapi/linux/ofd_seals.h>
+
+/**
+ * file_sealed - check if an open file has a seal
+ * @file: the open file
+ * @seals: F_OFD_SEAL_* values
+ *
+ * Return: true if @file has any of @seals.
+ */
+static inline bool file_sealed(const struct file *file, unsigned int seals)
+{
+	return READ_ONCE(file->f_seals) & seals;
+}
+
+int file_add_seals(struct file *file, unsigned int seals);
+long ofd_seals_fcntl(struct file *file, unsigned int arg);
+
+#endif /* _LINUX_OFD_SEALS_H */
diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seals.h
new file mode 100644
index 0000000000000..f706662b4a3d8
--- /dev/null
+++ b/include/uapi/linux/ofd_seals.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#ifndef _UAPI_LINUX_OFD_SEALS_H
+#define _UAPI_LINUX_OFD_SEALS_H
+
+/*
+ * Seals on an open file description, see
+ * Documentation/userspace-api/ofd-seals.rst.
+ *
+ * fcntl(fd, F_ADD_SEALS, F_SEAL_OFD | seals) adds F_OFD_SEAL_* seals to the
+ * open file and returns all of its seals.  With no seals it only reads them.
+ *
+ * Without F_SEAL_OFD, F_ADD_SEALS adds F_SEAL_* seals to the inode of a memfd,
+ * which have nothing to do with these.
+ */
+#define F_SEAL_OFD		0x80000000U
+
+/* every seal that the running kernel has for this kind of file */
+#define F_OFD_SEAL_ALL		0x0001
+/* no more seals can be added */
+#define F_OFD_SEAL_SEAL		0x0080
+
+#endif /* _UAPI_LINUX_OFD_SEALS_H */

