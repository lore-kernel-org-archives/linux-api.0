Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926254;
	b=ea/7Egxg3+9bt12JGFnuG7yZc4247qWpTwjSQnbFfF+QfVqafIThMQDAeipSUEXCfDNb
	 SQohQlHjid80fCtz+dU2Cvqy5aDHOybv4su005+8/eNPo1+CF0+5psBENzG7OzO7a691N
	 2mdBN5oCz11osYfu1B4UWgPCaRKVFBRd3adwx2daDC/s15YdVlS9FGGzjmuTqcsY1soiJ
	 hobNRanC3FfGqk8Lh0SBi+jTi8MusYVYU4XQjB81AGzR5fNPIjm6oZv1rBW4aM4W/v9Hq
	 voAWhpmVc8Q539K1epYd2ofnF8mALGF0JvTpBiS2gZP0SEu+cUd8rNdbQLSPOnATQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926254;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7OK/FJjdq71vfpDluR9l6WEe13IJ4iHHkytVJQgfBO0=;
	b=HufRyVse+sTHo2FD2Lks67u9Y/kA2hx8S/2rLhbanLsoBVZ9Xoo7K71MZ2ZWaKp8jrHb
	 nnWhofq2AhwJP+vW9iuPhpbNUl14/1cpoobTorckIl14DF/bjZFIGWfU9wHferLBAi52v
	 WLELHgJVWGhh6kyxlnaZigttApt2nxG7neD4cm8gX9PZ9IJAyhXgJQymLJLslaY1Twhup
	 CQFCmGm057vPo44f6jZQZfsEFE0zsMPqGR+Zpp30EapdUtAGHJMAf5fzhgLE81TRULt7e
	 cDabiXXdLh6TuvecvLFyBUArLRm9zFTE/UVnd/qzxHFRAfYzmSczqiiYvz3sXYPS34g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=JohnEricson.me;
	spf=pass smtp.mailfrom=JohnEricson.me;
	dkim=pass header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=Ye7qAYe1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Tm3MRxVS;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7235C606A336
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 07:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7235C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=Ye7qAYe1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Tm3MRxVS
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B9A937A0193
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 02:57:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 02:57:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=johnericson.me;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1797926252; x=1798012652; bh=7OK/FJjdq71vfpDluR9l6WEe13IJ4iHH
	kytVJQgfBO0=; b=Ye7qAYe1m8VrvEsoZfnkj+eyr/E+S2KcVlopjtv4X4PBZUYT
	xbnpcIII2S+ucI6VLv6Hl+1XzPw3qZHAi9fJapRLTX8KullIhIu39ds/gBWrxPOj
	hS9AbtkTeRNUhQmSIATjfZjPSWe9lfOvaZYqGdeqhgApKIui3l8hIMC441SVXRg9
	gt/8QzeBmmRM2X0we+cPhwZS364dJ2ocXUsWOtnqPfqZqDb+0iJEz9RQm9H1FyMm
	gElb/3xVpE+gDBKQKXqLo61OySHwQaFgm9QRZfaxBEiVnCQ3zlb5z4a1gUi8qfeA
	givtd3sn2Tq9G2XwgmSBt1w0bu3qL1c9yvw0iA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797926252; x=
	1798012652; bh=7OK/FJjdq71vfpDluR9l6WEe13IJ4iHHkytVJQgfBO0=; b=T
	m3MRxVSHx8QL3BjJVXrf3ihSsqZVaHKHdg6XDUpoF+ZvBmAp3Amnoi8MR+bH3wNY
	ChIy15AooKn5hTBh1TnvN7QMJ0J4/0gzmZOLVPv85p/+2ITKegYyxIU7b3siX5xv
	VXQKFn3jzFz0nWbIGpCGSiXyV6G6NGfydxdZ2OlXWDIiwrlmrHfcwo2JsIYzvGlT
	SLSQM4p5IMGHcVPyiP0Yc36jXc996AbyDW/hu7oLo/rFIjbX/8OGXCZu0xSaK7zl
	kk9in5pBZ7DlrXcLJRfWu2MUrPUG3WNFMoEp2dPrOwBMhJMxQGTN2jYoGoBSFxxX
	ErvpzxTTI6qmCmnGXq3/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=johnericson.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797926252; d=johnericson.me;
	mf=PG1haWxASm9obkVyaWNzb24ubWU+;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ZWlu3NpkmzZ7wrjApNhTHPJi0gPuQ9CSf47BMCOwUbBJjvA
	+lfjpdwAXOLoqcnO354BQhR/A7AvHFuMJEL5c1xWpr3hAEYK9Z2lcitTkoopCp4F
	MrUhFbFH8qDCT3SS+Rv9N/b9nuj9v0jRqZC7rsFGICYdxG4XEelSn6IhOltjAnHT
	pHS2RDal2NR86+qOBghODaoZ8dPqiPI7fQvIwiUO/8KKUDHy0EqiDYT3XaFwaI4f
	e5uuizxJOsDebMTrR20zX9vqjqzAWaYRxFnGG94lJj1HzfxDOsm4vOVkP3S0/7RW
	9uuH3pwvRG5fonasJSMI0MLwt2iHJEazDnm/eqQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2aXWPepeDz2n3movVd6OGv17d8IzgX5P80nF0eI5E7I=:K2EvQGLW2iiahccKXLO/5W50Cl+QzyMLg0KrCFDGwlc=;
X-ME-Sender: <xms:bC0qay50ZzuePTnNMsFSKhj4k30McGse8ADg49fO6xeRqtaaKXwUXA>
    <xme:bC0qa-1hYxl-PdrNYJQMQbsVFp-t1bflSWej4M4mEnJ4UURQPw-XouggZKN4Z9DZc
    bBvWGTPt-3dhsrCEU8_zp6Ap3cS5SujwRhKUdO3aw-MeuWZZJFuH26c>
X-ME-Received: <xmr:bC0qa1pryf3E8QiBHFZeUIB8pul4Frsyda-1SzaHD-YXIpYljPsPg-66ul0P>
X-ME-Proxy-Cause: dmFkZTEOGw8qj7a8okKxs9lzCkgqyiPcpXdljshiaotfmCDPWArPEb9pFkHXTwACuh5Xwz
    4G2n2x/09AwfhYx93w72Qj/GSOj46iQ8F+Lo8y2nHAIJXxJAFs38MiTzlzlSKP17azeb4F
    rGj9O2DEf4YWATIp0S2q2lKs+KhLDeb/hh+oc0Di1oWqBoPp7WLbTZZw4l2NtFgOflsckz
    Eamfv/vfTZhpHfFWCK/Fbwh/1T1Fuf+TqTd4Ay4Q23peUDY+HDNeHNo/QKGNiuOGA94Pbt
    lQldSjnwdDi5DY8nyCLvvtKklT+/tZ6qAhYx+D3Rvlp6M3Fq4XlPTucud6SBR6e61WygXb
    XYt/F2xUMEU16NqEr7ZX6mZjbOG7s6gIKq2r8wvR8Pc4KovgqF12ymY8FBUG1S6g/uARUG
    7cjavf7A/fRJTkwbmnLkQ3l5xdGk/dKxqZzbl12af/L6vG7tBjJYjIpRYpACUWKoaYYw2/
    rl5s2TxmmfrjEL8dmfInonPXuralb+D3hWPdc2hBPj/qC2mIWvEa9EPciw7F0g3S7kSJi1
    YHjcjNyP30xGhCG8vi8QwIkfColEr4isn+Mnrxylcw0M5CXJzyejfqGuK3hxkhFcoY1y3H
    QVZY8IrqUqm41ygaDUFN0lkQLsE+pbGUVxM/OXd0JDvXYIgJWQuHblQAAGOg
X-ME-Proxy: <xmx:bC0qa8UU3iezwyKgAOfHLYVEKC5CTTyhVBDBN7dGsc7mPVlwh7tgCw>
    <xmx:bC0qayc-wt7141xV-W14ih8CJvB3rccF06cmQr6TPJ78M1j1nDWtag>
    <xmx:bC0qa1C9P4WjE9y82zvPqYx-rbW3qsE0cinUt4ga57-LEmiObE8ykQ>
    <xmx:bC0qa53DYnm0kasNoolq-_QjYcc0h9Bx_t1fDJ_jn_ymn3cS_Pakaw>
    <xmx:bC0qa_6oSOHrxl5PyVwNf3DcWUcIaCHTRxYqxwgfDTwpRp655IMnvE1q>
Feedback-ID: ieb4144f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 02:57:31 -0500 (EST)
From: John Ericson <mail@JohnEricson.me>
Date: Tue, 22 Dec 2026 02:56:51 -0500
Subject: [PATCH RFC 3/4] nsproxy: let setns() enter the null mount
 namespace
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-null-mount-namespace-v1-3-72d42cfeb1f9@Obsidian.Systems>
References: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
In-Reply-To: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
To: Ian Kent <raven@themaw.net>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Paul Moore <paul@paul-moore.com>, 
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
 Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Alexander Aring <alex.aring@gmail.com>
Cc: autofs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Andy Lutomirski <luto@kernel.org>, Jann Horn <jannh@google.com>, 
 "H. Peter Anvin" <hpa@zytor.com>, 
 David Laight <david.laight.linux@gmail.com>, Li Chen <me@linux.beauty>, 
 Farid Zakaria <farid.m.zakaria@gmail.com>, 
 Sergei Zimmerman <sergei@zimmerman.foo>, Alejandro Colomar <alx@kernel.org>, 
 linux-api@vger.kernel.org, linux-man@vger.kernel.org, 
 John Ericson <mail@JohnEricson.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1797926228; l=9836;
 i=mail@JohnEricson.me; h=from:subject:message-id;
 bh=K2EvQGLW2iiahccKXLO/5W50Cl+QzyMLg0KrCFDGwlc=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAghiSsK0HJNL8ArLkD8hZpDncaYj5ig
 cCfQK5OKb7cUQEAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QLkgSotyDbryVWOYADynzG4gDtzrWsi0WAPskcSe2XRV6D97FZKoE51DphnBt/jDEfbVYtrrbG1
 gJlrBTCtpCgI=
X-Developer-Key: i=mail@JohnEricson.me; a=openssh;
 fpr=SHA256:WOrtYhAGdLAWP8AigfIoVlLxWFnjbXf85XbhR8MKtZM

First, add an FD_NULL_NS sentinel.

setns(FD_NULL_NS, CLONE_NEWNS) moves the caller into the null mount
namespace, and also points its root and cwd at failfs. This matches how
joining any (non-null) mount namespace resets those directories to the
mount namespace's root. (This is only for regularity, not an invariant:
fchroot() and fchdir() may set them elsewhere later.)

There is no namespace to infer a type from, so nstype 0 fails with
-EINVAL. Other (explicit) nstypes besides CLONE_NEWNS also fail, because
mount namespaces are the only type of null namespace supported at this
time. (It is expected that others might be supported in the future.)

setns() with CLONE_NEWNS and a pidfd targeting a task that is not in any
mount namespace (null namespace) makes the caller leave its own to
match.

Leaving a real mount namespace for the null one only drops access, so
no_new_privs stands in for CAP_SYS_CHROOT under the same condition as
fchroot(FD_FAILFS_ROOT): the caller must not be chrooted, unless its
root is already failfs as after a previous call. As when joining any
mount namespace, CAP_SYS_CHROOT is checked in the user namespace the
caller ends up in, which a pidfd may change in the same call, and its
fs_struct must not be shared.

Signed-off-by: John Ericson <mail@JohnEricson.me>
---
 Documentation/filesystems/failfs.rst | 28 +++++++++++++++--
 fs/namespace.c                       | 59 ++++++++++++++++++++++++++++++++++++
 include/linux/mnt_namespace.h        |  2 ++
 include/uapi/linux/fcntl.h           |  1 +
 kernel/nsproxy.c                     | 51 ++++++++++++++++++++++++++++++-
 5 files changed, 138 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/failfs.rst b/Documentation/filesystems/failfs.rst
index 21ff2db7941d..110964071786 100644
--- a/Documentation/filesystems/failfs.rst
+++ b/Documentation/filesystems/failfs.rst
@@ -10,8 +10,10 @@ nullfs is permanently empty, failfs means "nothing is supported here".
 It cannot be mounted from userspace, nothing can be mounted on top of
 it. It cannot be cloned.
 
-The only way into it is the ``FD_FAILFS_ROOT`` file descriptor sentinel which
-is understood by ``fchdir(2)`` and ``fchroot(2)``.
+There are two ways into it. The ``FD_FAILFS_ROOT`` file descriptor sentinel is
+understood by :manpage:`fchdir(2)` and ``fchroot(2)``. :manpage:`setns(2)` moves
+both the root and the working directory of a process there when it leaves its
+mount namespace without joining another one, see `Null mount namespace`_.
 
 Semantics
 =========
@@ -57,6 +59,28 @@ may enter if all of the following hold:
   1``, the same restriction ``setns(2)`` applies for the mount and user
   namespaces.
 
+Null mount namespace
+====================
+
+``setns(FD_NULL_NS, CLONE_NEWNS)`` leaves the caller without any mount
+namespace, and moves its root and working directory to failfs. So does
+:manpage:`setns(2)` with ``CLONE_NEWNS`` and a pidfd, see
+:manpage:`pidfd_open(2)`, of a process that isn't in any mount namespace. See
+:manpage:`mount_namespaces(7)` for what mount namespaces are otherwise.
+
+It requires ``CAP_SYS_CHROOT``, or else the conditions listed above, except that
+a caller whose root is already in failfs isn't considered chrooted. Privileged
+callers must not share their ``fs_struct`` either.
+
+Such a process can't create or change mounts, no matter its capabilities. It can
+still use the file descriptors it holds. :manpage:`execve(2)` ignores setuid and
+setgid bits and file capabilities, as for any mount outside the caller's mount
+namespace.
+
+The failfs root is where :manpage:`setns(2)` puts the process, not a property of
+the null mount namespace. With ``CAP_SYS_CHROOT``, :manpage:`chroot(2)` and
+``fchroot(2)`` can set another root.
+
 Leaving
 =======
 
diff --git a/fs/namespace.c b/fs/namespace.c
index a1b3fd5d51bd..2760b1385bd1 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6999,6 +6999,65 @@ static int mntns_install(struct nsset *nsset, struct ns_common *ns)
 	return 0;
 }
 
+/*
+ * setns(FD_NULL_NS, CLONE_NEWNS): leave the mount namespace for none at
+ * all, with root and cwd moved to failfs. That is only for regularity
+ * with joining a mount namespace, not an invariant: fchroot() and
+ * fchdir() may set them elsewhere later. This only drops access, so
+ * no_new_privs suffices in place of CAP_SYS_CHROOT, under the same
+ * conditions as fchroot(FD_FAILFS_ROOT).
+ *
+ * As in mntns_install(), CAP_SYS_CHROOT is needed in the user namespace the
+ * caller ends up in: a pidfd may name a user namespace to join as well.
+ */
+int mntns_install_null(struct nsset *nsset)
+{
+	struct nsproxy *nsproxy = nsset->nsproxy;
+	struct fs_struct *fs = nsset->fs;
+	struct path root;
+	int err;
+
+	if (!ns_capable(nsset->cred->user_ns, CAP_SYS_CHROOT)) {
+		struct path cur_root __free(path_put) = {};
+
+		if (!task_no_new_privs(current))
+			return -EPERM;
+		/*
+		 * Moving the root to failfs lifts the old root's ".." barrier,
+		 * unless the root is already failfs, e.g. when the mount
+		 * namespace was already left.
+		 */
+		get_fs_root(current->fs, &cur_root);
+		if (!failfs_mnt(cur_root.mnt) && current_chrooted())
+			return -EPERM;
+	}
+
+	/*
+	 * As for joining any mount namespace: a CLONE_FS sibling would be
+	 * moved onto failfs too, while staying in its mount namespace and
+	 * possibly without no_new_privs.
+	 */
+	if (current->fs->users != 1)
+		return -EINVAL;
+
+	failfs_get_root(&root);
+
+	err = security_path_chroot(&root);
+	if (err) {
+		path_put(&root);
+		return err;
+	}
+
+	put_mnt_ns(nsproxy->mnt_ns);
+	nsproxy->mnt_ns = NULL;
+
+	set_fs_pwd(fs, &root);
+	set_fs_root(fs, &root);
+
+	path_put(&root);
+	return 0;
+}
+
 static struct user_namespace *mntns_owner(struct ns_common *ns)
 {
 	return to_mnt_ns(ns)->user_ns;
diff --git a/include/linux/mnt_namespace.h b/include/linux/mnt_namespace.h
index 0acd1089d149..ccc7a54c55ce 100644
--- a/include/linux/mnt_namespace.h
+++ b/include/linux/mnt_namespace.h
@@ -10,6 +10,7 @@ struct mnt_namespace;
 struct fs_struct;
 struct user_namespace;
 struct ns_common;
+struct nsset;
 
 extern struct mnt_namespace init_mnt_ns;
 
@@ -18,6 +19,7 @@ extern struct mnt_namespace *copy_mnt_ns(u64, struct mnt_namespace *,
 extern void put_mnt_ns(struct mnt_namespace *ns);
 DEFINE_FREE(put_mnt_ns, struct mnt_namespace *, if (!IS_ERR_OR_NULL(_T)) put_mnt_ns(_T))
 extern struct ns_common *from_mnt_ns(struct mnt_namespace *);
+extern int mntns_install_null(struct nsset *nsset);
 
 extern const struct file_operations proc_mounts_operations;
 extern const struct file_operations proc_mountinfo_operations;
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index faa63d0b60d2..3d43b52273ee 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -125,6 +125,7 @@ struct delegation {
 #define FD_PIDFS_ROOT			-10002 /* Root of the pidfs filesystem */
 #define FD_NSFS_ROOT			-10003 /* Root of the nsfs filesystem */
 #define FD_FAILFS_ROOT			-10004 /* Root of the failfs filesystem */
+#define FD_NULL_NS			-10005 /* No namespace, for setns(2) */
 #define FD_INVALID			-10009 /* Invalid file descriptor: -10000 - EBADF = -10009 */
 
 /* Generic flags for the *at(2) family of syscalls. */
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 2dcf105e8ee2..f3c694c6fffc 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -20,6 +20,7 @@
 #include <net/net_namespace.h>
 #include <linux/ipc_namespace.h>
 #include <linux/time_namespace.h>
+#include <linux/fcntl.h>
 #include <linux/fs_struct.h>
 #include <linux/proc_fs.h>
 #include <linux/proc_ns.h>
@@ -394,6 +395,18 @@ static inline int validate_ns(struct nsset *nsset, struct ns_common *ns)
 	return ns->ops->install(nsset, ns);
 }
 
+/* The validate_ns() of leaving the mount namespace without joining another. */
+static int validate_null_mnt_ns(struct nsset *nsset)
+{
+	int ret;
+
+	ret = security_namespace_install_null(nsset, CLONE_NEWNS);
+	if (ret)
+		return ret;
+
+	return mntns_install_null(nsset);
+}
+
 /*
  * This is the inverse operation to unshare().
  * Ordering is equivalent to the standard ordering used everywhere else
@@ -466,7 +479,14 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
 #endif
 
 	if (flags & CLONE_NEWNS) {
-		ret = validate_ns(nsset, from_mnt_ns(nsp->mnt_ns));
+		/*
+		 * Joining the mount namespace of a task that is not in any
+		 * means leaving the caller's own, as setns(FD_NULL_NS) does.
+		 */
+		if (nsp->mnt_ns)
+			ret = validate_ns(nsset, from_mnt_ns(nsp->mnt_ns));
+		else
+			ret = validate_null_mnt_ns(nsset);
 		if (ret)
 			goto out;
 	}
@@ -572,6 +592,32 @@ static void commit_nsset(struct nsset *nsset)
 	nsset->nsproxy = NULL;
 }
 
+/*
+ * setns(FD_NULL_NS, flags): enter the null namespace of each type in
+ * @flags. There is no fd to infer the type from, so @flags must name it.
+ * Only the mount namespace can be null so far.
+ */
+static int setns_null(int flags)
+{
+	struct nsset nsset = {};
+	int err;
+
+	if (flags != CLONE_NEWNS)
+		return -EINVAL;
+
+	err = prepare_nsset(flags, &nsset);
+	if (err)
+		return err;
+
+	err = validate_null_mnt_ns(&nsset);
+	if (!err) {
+		commit_nsset(&nsset);
+		perf_event_namespaces(current);
+	}
+	put_nsset(&nsset);
+	return err;
+}
+
 SYSCALL_DEFINE2(setns, int, fd, int, flags)
 {
 	CLASS(fd, f)(fd);
@@ -579,6 +625,9 @@ SYSCALL_DEFINE2(setns, int, fd, int, flags)
 	struct nsset nsset = {};
 	int err = 0;
 
+	if (fd == FD_NULL_NS)
+		return setns_null(flags);
+
 	if (fd_empty(f))
 		return -EBADF;
 

-- 
2.56.1

