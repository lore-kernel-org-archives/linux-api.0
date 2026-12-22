Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926241;
	b=PiuK/I08I8YIZ77waNiET0cbPN1x42AcnPeI40CV7Yo1bgD//h4YJUBIU22cSgobreA3
	 75bXQSXzqIDU6mG0Dm4ukttOcMf5dWYgPLzjl+aSAS+8fz1c6wxSkAYyPJSqWFKMI6+Os
	 HdCgynwB1IrHc+sRVloPeyewE1pb37bY2LaIHOa+rqVNBlKphXwFOw+GcFC4EsO8pV2Yc
	 0ySlKWkBxui4GlA1eFEIn9jh+I/CQGh0gl0u6Vg4CsgzHoGikcRVWTeorHzPTUBf8w97Z
	 rKlMSWy7FB+mUy0bulAN7K34y6lMbA4aEV/VXZQ0SXrF8jVHS0ifaEPc5efIs9DJ3tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926241;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wrDYSlULi/s3p7xC9rnWre5WqF3+qEp81yHBqO90kcA=;
	b=fVOxzGiAk3qODSZKFMlfiDasTKFFSyZE9VnnRHYLH+4UxX/e54Q+hUi+OrglvoQfdPi2
	 ZZ7vwoDo1cEEbHpcI3CcHwn9Z25eze927lM+67wYucubp9JLKbCAXCQUtYUKsj1YWGOvH
	 oZI3zfc3OXcZS72hfn7swh2yyGSWjkYiQcB9VAnPxWXRaUlXx1jvNabf3netepMGMYQcE
	 FqyYT72Rt2o8UbiOkFCc8XU9JecZv0WhxP46coZLfKmro8L2ZTTJGT4sHTv3zMs7kkdBP
	 Obvf9ctMhhPwceGM7If5MBGJ8VOR55do80SmDdYGc1i17s2TWFht8tAgPpDpD605wxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=JohnEricson.me;
	spf=pass smtp.mailfrom=JohnEricson.me;
	dkim=pass header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=hTR5qCZE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DdyXXOwh;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA4C606A333
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 07:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA4C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=hTR5qCZE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DdyXXOwh
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.stl.internal (Postfix) with ESMTP id D62C81D0013F
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 02:57:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Tue, 22 Dec 2026 02:57:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=johnericson.me;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1797926238; x=1798012638; bh=wrDYSlULi/s3p7xC9rnWre5WqF3+qEp8
	1yHBqO90kcA=; b=hTR5qCZEqbdwTmVbEvkMsilNKyVtTNrfWVU+FAuh7HjQEmhZ
	GVz+5t6KIYNwNwh5bpEeZcufXAGfDoirK7rN0Zat8a0S6ZOUWIRHHof8XPG9lAmA
	64ROfEa0/6kc7wWqt0kr+vEJ+LOF4k3ickczuxR0bdjSD6yv8M9qPHy9us4BpZl+
	PDzBEUYdaJfBueHuzn5ilYKEMiRTUOLx/1y8mzCBj6nlJzUAe4dQr/s7HdI97vZ3
	0qTf4Rz/y3qbdpH4hRPj8JQ15B7+g134fyrjtdwD/AG17ZY0Ci6ALmrTdDtA7+Af
	6wB2A39VKXN66GEY/b1DDBUOHIr6Hhjrn6u8Sg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797926238; x=
	1798012638; bh=wrDYSlULi/s3p7xC9rnWre5WqF3+qEp81yHBqO90kcA=; b=D
	dyXXOwhkofbYJKQINHShtZ+0/Gv83OegOgsqt8Kbl9hMUPY9UcMOgmsD4xQFjl1i
	Jkah42zBgBzQf71C0TgCB89zvNyCLSphb4kz3oDZ6aI89TXWiz3jZ0FEACwEIHfJ
	j4bLcg/bIB3km/5/o14JFazYNy+KZDJQJQSM1wn+CvR+LKWg44y60DsOrfUDRySm
	/eMbqD66XTMIfzu0lVyfw/UNOTeYc5mBfmoS7aFwWYtxCYENKQv/q8IR35Sxb6nA
	+DlpEgdqcEGWEplidwNb9VF7ROwNzzw+tZmBUY/mcwloDd+RODnX+8E8d+J8KyU6
	gFW2EZaWTxCnrBg8Rjdbg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=johnericson.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797926238; d=johnericson.me;
	mf=PG1haWxASm9obkVyaWNzb24ubWU+;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:J2aOoCYUn6sf4mUUAjmQ0VEzcOjTanGv2k8lwpPibrstJmJ
	Kd9a5OZtJ0PZKF+XfMuMO9fNSWVOGPjrnXWtLRuXC0IWphcFASB2BBvKlAAff+fa
	kUNfPiaK0hQDvfOoTz4pDR3/GEPzL3MLni3CnvaadENzZZ2/gUhFu5KmyJm/Sdby
	9x5RNWVVGOSEGspBRiPI7COtiPdVb7yMLIc+3oGOuVmKn6bwRtf+UKZKqVP1h2tE
	pggb6pAa6y/7rD8GsJEJgjtxqhPJMFWixBrl3uprNi/oHbNJk7d/6U5YsjcfFQEK
	Vikbj0M/mjB+wKNrRZtN86ooNMxG8iAEZARvOkQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dl5bYwoNK2klUUIFCMU2Evv6Jppw2hf6PIJ0YtNvtVg=:I/ZdJVTSkjDxJK+/YML3wsnguG4RiZAqFZUUIWafiz8=;
X-ME-Sender: <xms:Xi0qaww5x-RVYR-glgSY50ARQVZUYNkoA_MxjKxy00aacRPSCBjb0Q>
    <xme:Xi0qa7F3RAkoahxxUB9bnjAXiZYav7hYRTGGPrg2yBLrAfWURpY8hXGmSy4NcKple
    y0XZRKwhsu5AEjzcUBU1-j35f4tWfU-dNK-v_WeNiCWAdGlG0EMDTs>
X-ME-Received: <xmr:Xi0qa7SSaSgYyMjCxErqX8NCysgiB1SZGrzZkT4ijqT5EutR2_2u8zOX0YkZ>
X-ME-Proxy-Cause: dmFkZTEOGw8qj7a8okKxs9lzCkgqyiPcpXdljshiaotfmCDPWArPEb9pFkHXTwACuh5Xwz
    4G2n2x/09AwfhYx93w72Qj/GSOj46iQ8F+Lo8y2nHAIJXxJAFs38MiTzlzlSKP17azeb4F
    rGj9O2DEf4YWATIp0S2q2lKs+KhLDeb/hh+oc0Di1oWqBoPp7WLbTZZw4l2NtFgOflsckz
    Eamfv/vfTZhpHfFWCK/Fbwh/1T1Fuf+TqTd4Ay4Q23peUDY+HDNeHNo/QKGNiuOGA94Pbt
    lQldSjnwdDi5DY8nyCLvvtKklT+/tZ6qAhYx+D3Rvlp6M3Fq4XlPTucud6SBR6e61WygY0
    n2fGzeAAClVPVBjgEXElbvNzUg2t3CpDVwmOYJtbIPYU+LKwWE3rxR2itTzFUkC9nsU3YI
    Vr2RsTYVhH8voJOirtrtNVomZCCb8V77IXm5Wf4HJZjXtdPEA74VPWObVZAH9jD4+DfmSe
    tNo0462/aNE4VjU/9YiTt2zXfV7ops5da2X3BsVxl/uFDJb9kbTzuEhNb2WtaSOUS1bpmJ
    JrgPdINDBqTxQUUOREBsHTlXdZGnLem/4bIXVLVqmStkAaBoGcHjitixlR+JUs4jZFZWMt
    mOodECdO4UtNyPWjj15DlO987qHhtvCN7Wznlw66XLaM2HljOoFuYWfgjRpg
X-ME-Proxy: <xmx:Xi0qaxX6sny1W4FDLOhFTZHnoKI9Wt3B4DB0didi4T3Te-4fFObc0Q>
    <xmx:Xi0qa2Tc78VsoSIFL5-M16VY7wYZ8kzubrs3OMGiM3yRZKqInNYSlg>
    <xmx:Xi0qa9oWQQ6eiIFhX00B9xY4yZLwpa3twGkZwA5COjWoGisLjrSwzw>
    <xmx:Xi0qa4fT9rMlcaVuUbfe8TNclQHmjnAtqthyh9ff_Awani9f6lk6jg>
    <xmx:Xi0qa_F1pYe-_noo7JczUvIlhgssQZ1gn377jSba6VXEVJBart3zcToK>
Feedback-ID: ieb4144f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 02:57:17 -0500 (EST)
From: John Ericson <mail@JohnEricson.me>
Date: Tue, 22 Dec 2026 02:56:49 -0500
Subject: [PATCH RFC 1/4] fs/namespace: tolerate tasks with a NULL mount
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
Message-Id: <20261222-null-mount-namespace-v1-1-72d42cfeb1f9@Obsidian.Systems>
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
X-Developer-Signature: v=1; a=openssh-sha256; t=1797926228; l=9155;
 i=mail@JohnEricson.me; h=from:subject:message-id;
 bh=I/ZdJVTSkjDxJK+/YML3wsnguG4RiZAqFZUUIWafiz8=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAghiSsK0HJNL8ArLkD8hZpDncaYj5ig
 cCfQK5OKb7cUQEAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QL8yZsyQyHavNlYhkNcU9RazHcVdr7J71NkDlsFy0qqJRdtqaViv2R/hDzju8891TVcwMXZMG8i
 BVZXptOH/mwI=
X-Developer-Key: i=mail@JohnEricson.me; a=openssh;
 fpr=SHA256:WOrtYhAGdLAWP8AigfIoVlLxWFnjbXf85XbhR8MKtZM

Introduce the notion of a "null" mount namespace: a task whose
nsproxy->mnt_ns is NULL. Such a task has no mount tree and must never
be able to modify mount state, no matter how privileged.

For now, nothing actually sets mnt_ns to NULL for userspace tasks, but
that will be added in a later commit in this series.

Make the VFS safe and fail-closed for such tasks:

- may_mount() returns false. This covers mount, umount, pivot_root,
  move_mount, mount_setattr, open_tree with OPEN_TREE_CLONE, fsopen and
  fspick.

- The paths that bypass may_mount() get explicit -EPERM checks:
  fsmount and open_tree with their *_NAMESPACE flags, fsconfig
  create/reconfigure, autofs setpipefd and automounting. An fscontext
  fd may be inherited from a more privileged ancestor, so blocking
  fsopen is not enough.

- check_mnt() never matches. An unmounted mount has a NULL mnt_ns too,
  and would otherwise be taken for a mount in the caller's namespace.
  mnt_may_suid() would then honour setuid bits and file capabilities on
  it, and our_mnt() would tell AppArmor that it is connected.

- copy_mnt_ns() replaces BUG_ON(!ns): forks inherit the NULL namespace,
  with or without CLONE_NEWNS, since not being in any mount namespace is
  trivially both cloned and shared. The flag keeps its other effects: it
  needs CAP_SYS_ADMIN and unshares the fs_struct. CLONE_EMPTY_MNTNS
  fails with -EPERM instead: it asks for a new root mount with root and
  cwd reset to it, and succeeding without that would leave the caller
  with access it meant to drop.

- /proc/PID/ns/mnt and the PIDFD_GET_MNT_NAMESPACE ioctl yield -ENOENT,
  and statmount/listmount without an explicit namespace id fail with
  -ENOENT.

- __is_local_mountpoint() treats every mountpoint as local, so rmdir,
  unlink and rename through an inherited dirfd get -EBUSY instead of
  detaching mounts. current_chrooted() reports the task as chrooted,
  which makes unshare(CLONE_NEWUSER) and unprivileged
  fchroot(FD_FAILFS_ROOT) refuse rather than dereference the missing
  namespace.

A process with a null mount namespace can switch to a real one via
setns(). put_mnt_ns() and get_mnt_ns() were already NULL-safe, and so
needed no modification.

Signed-off-by: John Ericson <mail@JohnEricson.me>
---
 fs/autofs/dev-ioctl.c |  8 +++++++
 fs/fsopen.c           | 14 +++++++++++++
 fs/namei.c            |  7 +++++++
 fs/namespace.c        | 58 +++++++++++++++++++++++++++++++++++++++++++++++----
 fs/pidfs.c            |  3 +++
 5 files changed, 86 insertions(+), 4 deletions(-)

diff --git a/fs/autofs/dev-ioctl.c b/fs/autofs/dev-ioctl.c
index 6743b3b64217..3077590e7cfc 100644
--- a/fs/autofs/dev-ioctl.c
+++ b/fs/autofs/dev-ioctl.c
@@ -330,6 +330,14 @@ static int autofs_dev_ioctl_setpipefd(struct file *fp,
 	int err = 0;
 	struct pid *new_pid = NULL;
 
+	/*
+	 * The mount namespace of the new owner is recorded below; a task
+	 * in a null mount namespace (no mount namespace at all) cannot
+	 * take ownership.
+	 */
+	if (!current->nsproxy->mnt_ns)
+		return -EPERM;
+
 	if (param->setpipefd.pipefd == -1)
 		return -EINVAL;
 
diff --git a/fs/fsopen.c b/fs/fsopen.c
index c139cec2f1fe..e4cd8da37fec 100644
--- a/fs/fsopen.c
+++ b/fs/fsopen.c
@@ -293,6 +293,20 @@ static int vfs_fsconfig_locked(struct fs_context *fc, int cmd,
 	ret = finish_clean_context(fc);
 	if (ret)
 		return ret;
+
+	/*
+	 * Tasks without a mount namespace can't create or reconfigure
+	 * superblocks, not even through an fscontext fd inherited from a
+	 * more privileged ancestor.
+	 */
+	switch (cmd) {
+	case FSCONFIG_CMD_CREATE:
+	case FSCONFIG_CMD_CREATE_EXCL:
+	case FSCONFIG_CMD_RECONFIGURE:
+		if (!current->nsproxy->mnt_ns)
+			return -EPERM;
+	}
+
 	switch (cmd) {
 	case FSCONFIG_CMD_CREATE:
 		return vfs_cmd_create(fc, false);
diff --git a/fs/namei.c b/fs/namei.c
index de0b71dd3734..f38f6414be63 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -1571,6 +1571,13 @@ static int follow_automount(struct path *path, int *count, unsigned lookup_flags
 	if (lookup_flags & LOOKUP_NO_XDEV)
 		return -EXDEV;
 
+	/*
+	 * Tasks in a null mount namespace may not create mounts, and the
+	 * attach path (attach_recursive_mnt()) requires a mount namespace.
+	 */
+	if (unlikely(!current->nsproxy->mnt_ns))
+		return -EPERM;
+
 	if (count && (*count)++ >= MAXSYMLINKS)
 		return -ELOOP;
 
diff --git a/fs/namespace.c b/fs/namespace.c
index 6de2da797e70..a1b3fd5d51bd 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -894,6 +894,14 @@ bool __is_local_mountpoint(const struct dentry *dentry)
 	struct mnt_namespace *ns = current->nsproxy->mnt_ns;
 	struct mount *mnt, *n;
 
+	/*
+	 * Without a mount namespace every mountpoint counts as local, so a
+	 * task holding an inherited dirfd gets -EBUSY rather than detaching
+	 * mounts from rmdir/unlink/rename on a mountpoint.
+	 */
+	if (!ns)
+		return true;
+
 	guard(namespace_shared)();
 
 	rbtree_postorder_for_each_entry_safe(mnt, n, &ns->mounts, mnt_node)
@@ -1011,7 +1019,13 @@ static void unpin_mountpoint(struct pinned_mountpoint *m)
 
 static inline int check_mnt(const struct mount *mnt)
 {
-	return mnt->mnt_ns == current->nsproxy->mnt_ns;
+	const struct mnt_namespace *ns = current->nsproxy->mnt_ns;
+
+	/*
+	 * An unmounted mount has no mount namespace either. Don't mistake it
+	 * for a mount of a caller that isn't in any mount namespace.
+	 */
+	return ns && mnt->mnt_ns == ns;
 }
 
 static inline bool check_anonymous_mnt(struct mount *mnt)
@@ -2193,10 +2207,14 @@ void __detach_mounts(struct dentry *dentry)
 
 /*
  * Is the caller allowed to modify his namespace?
+ *
+ * Tasks in a "null" mount namespace (nsproxy->mnt_ns == NULL) have no
+ * mount tree and may never modify mount state, no matter how privileged.
  */
 bool may_mount(void)
 {
-	return ns_capable(current->nsproxy->mnt_ns->user_ns, CAP_SYS_ADMIN);
+	return current->nsproxy->mnt_ns &&
+	       ns_capable(current->nsproxy->mnt_ns->user_ns, CAP_SYS_ADMIN);
 }
 
 static void warn_mandlock(void)
@@ -3518,7 +3536,8 @@ static struct file *vfs_open_tree(int dfd, const char __user *filename, unsigned
 	 * The new mount namespace will be owned by it.
 	 */
 	if ((flags & OPEN_TREE_NAMESPACE) &&
-	    !ns_capable(current_user_ns(), CAP_SYS_ADMIN))
+	    (!current->nsproxy->mnt_ns ||
+	     !ns_capable(current_user_ns(), CAP_SYS_ADMIN)))
 		return ERR_PTR(-EPERM);
 
 	if ((flags & OPEN_TREE_CLONE) && !may_mount())
@@ -4594,6 +4613,20 @@ struct mnt_namespace *copy_mnt_ns(u64 flags, struct mnt_namespace *ns,
 	struct mount *new;
 	int copy_flags;
 
+	/*
+	 * The caller is not in any mount namespace. That absence is
+	 * trivially both cloned and shared, so there is nothing to do here
+	 * with or without CLONE_NEWNS.
+	 *
+	 * CLONE_EMPTY_MNTNS however asks for a root mount, with root and pwd
+	 * reset to it. Such a caller may not create mounts, so fail.
+	 */
+	if (unlikely(!ns)) {
+		if (flags & CLONE_EMPTY_MNTNS)
+			return ERR_PTR(-EPERM);
+		return NULL;
+	}
+
 	if (likely(!(flags & CLONE_NEWNS))) {
 		get_mnt_ns(ns);
 		return ns;
@@ -4807,6 +4840,14 @@ SYSCALL_DEFINE3(fsmount, int, fs_fd, unsigned int, flags,
 	if ((flags & ~(FSMOUNT_CLOEXEC | FSMOUNT_NAMESPACE)) != 0)
 		return -EINVAL;
 
+	/*
+	 * Tasks without a mount namespace can't create mounts, not even
+	 * in a new mount namespace; the fscontext fd may have been
+	 * inherited from a more privileged ancestor.
+	 */
+	if (!current->nsproxy->mnt_ns)
+		return -EPERM;
+
 	if ((flags & FSMOUNT_NAMESPACE) &&
 	    !ns_capable(current_user_ns(), CAP_SYS_ADMIN))
 		return -EPERM;
@@ -6340,6 +6381,8 @@ static struct mnt_namespace *grab_requested_mnt_ns(const struct mnt_id_req *kreq
 		refcount_inc(&mnt_ns->passive);
 	} else {
 		mnt_ns = current->nsproxy->mnt_ns;
+		if (!mnt_ns)
+			return ERR_PTR(-ENOENT);
 		refcount_inc(&mnt_ns->passive);
 	}
 
@@ -6764,6 +6807,13 @@ bool current_chrooted(void)
 	struct path fs_root __free(path_put) = {};
 	struct mount *root;
 
+	/*
+	 * Without a mount namespace there is no namespace root to compare
+	 * against; fail closed and treat the task as chrooted.
+	 */
+	if (!current->nsproxy->mnt_ns)
+		return true;
+
 	get_fs_root(current->fs, &fs_root);
 
 	/* Find the namespace root */
@@ -6891,7 +6941,7 @@ static struct ns_common *mntns_get(struct task_struct *task)
 
 	task_lock(task);
 	nsproxy = task->nsproxy;
-	if (nsproxy) {
+	if (nsproxy && nsproxy->mnt_ns) {
 		ns = &nsproxy->mnt_ns->ns;
 		get_mnt_ns(to_mnt_ns(ns));
 	}
diff --git a/fs/pidfs.c b/fs/pidfs.c
index 8cede01a1bf8..f2f93d14e581 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -651,6 +651,9 @@ static struct ns_common *pidfd_get_namespace(struct pid *pid,
 #endif
 		break;
 	case PIDFD_GET_MNT_NAMESPACE:
+		/* Not in any mount namespace, fail like /proc/PID/ns/mnt. */
+		if (!nsp->mnt_ns)
+			return ERR_PTR(-ENOENT);
 		if (!ns_ref_get(nsp->mnt_ns))
 			break;
 		ns_common = to_ns_common(nsp->mnt_ns);

-- 
2.56.1

