Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926261;
	b=ovLUS7RKd39b9g6MMVcZM29lw9g42LwyRh46x8xYGSK7G9J6kA6XeS65r8xLt7u/E7PS
	 JzhYwfaeb8CGWDFdQfeB3Mg37wZNndUp6JBatuKdVjdKPG7uIV74+tZoPikXsaZy+NI1z
	 ChGQqmDbGeKibZo63fna9tPiafrMNLRz3iRxGGcmNXWHAOSH8qNzswoVlpMLr5JSd8bmS
	 CHU6xh0bKwQ7KIcCTiQ6dJ7xhWMoXAvknyVQ8s1nn49Hl0a5yrNa7DM0Dj2Stehkldgnv
	 N+fox+TXZ83UN1bgvQNIP1mqzooJsqq0d9H6FwFAlxEqhxSpm/rku7vHscpMeILLZmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926261;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2fY/UhSELVejSq/6ckZ/aJk1EsrnvzyvjLaKd3J63Uk=;
	b=gCWh/00XfmhUYEFpxsOIeIvE8+2n2U+O0QQJa2YPFfjqus1vAN1OQLNBCV9IOY6ppA9i
	 dNuBz0TtxHYtkRTDtRxNZS+cUKjhffSZPMYdJ0n2nDcIksWJW7OSVndaHPnM6ZRMffg8n
	 TF3rfnRkVE0IFS2CKALBJVfvaPbzLK65ng9wgP+UlThSlvIY2ntWbDf1YJVgxkHIuPwf9
	 uX/fVxjl+5qjjyWuJZu2KoaNwvOxHFrVb0ulpvrj0gLc4O/GGAlS4331KeI40hl8D89qs
	 OEq8+5HjVd6k7ZIDRHmvUjm0ehSq797+l6vHJMpju8DUYBnHtw/TXFWjjzOuK9ATWgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=JohnEricson.me;
	spf=pass smtp.mailfrom=JohnEricson.me;
	dkim=pass header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=HswcBHdF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J2GEwFcQ;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B48606A684
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 07:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B48606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=HswcBHdF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J2GEwFcQ
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D64377A016D
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 02:57:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 02:57:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=johnericson.me;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1797926258; x=1798012658; bh=2fY/UhSELVejSq/6ckZ/aJk1Esrnvzyv
	jLaKd3J63Uk=; b=HswcBHdFs97md/+lTR9TB6mRDeowZVHZwBeZYCLaqu6iekFD
	+SBNSlreP2ptnADdYzxKlSSmyrElNObINsoYv1avtNUOzsn1d8hsuKXd1O36gIho
	Q2csIOsQ4slQmA9X2ywdnHvtp6voNeAhbTIuVfgprc3I1C57aafv8+jlL6KZXMDe
	aZ/DYm7JoP9oU4nbYUR6jOwTBDNZ91lHY6Fcus9nG44VOaJ2EOEHcJdcQFnoowwA
	i0+IQGCSJzAaY/VhNlHCp06//4CB2s+YmyuaJtdnPyKqqDKOxmMDjJxW9y22MMSp
	w1E8HVV6P03UYvkMEPtttKA5mRYpSUUj2SX6Jg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797926258; x=
	1798012658; bh=2fY/UhSELVejSq/6ckZ/aJk1EsrnvzyvjLaKd3J63Uk=; b=J
	2GEwFcQ2MfIqVTAAg7/ePr3ZO1OVEJ6HrHP/b/YPw4e3387fBwZ79yfc26Y4rZHw
	xpA3Hq6iXo6BW0k19vog4nZ5LJZ360Cl3itWe6ydBzTh5DCwm6P5TOfqKocrHkmo
	kDAtZS4lAUEGME7GaKqim2okkAB7Cp5KWz/7Mr03WxGC67B58V7/X3T4pqG8Tvzx
	4UX1H7M++5nrjdAeAFjeMefWVbeZbYBR3PGO1xeD2em0rE42zVKwhJhY9xhspYiU
	+xlyzI4z2JknwAHhJApl6cnbQznd4ngrKYQ3z+upaRBG57RpAAPbIe6015IVtdYh
	Msp86B9uCIuzcW5Sqh0tg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=johnericson.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797926258; d=johnericson.me;
	mf=PG1haWxASm9obkVyaWNzb24ubWU+;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:NDTHOBH9WkpMGhC/HeTbhSZTF+yrCklujHGcdgfX2z9+luk
	diRbaWIzyOs4l1PXNi6I71K+hS5YTECslfKCJ0/rkuDkASMcdXct12gTkFNc2prj
	PfXyyetYGRfTbMpWjmrvdHD0Yr6pBPXuT8KdoTXvztBeJ/k82DpE1bZU3IxfNLDT
	/6AbCax1iSSMgM1ZJmmjaqn0DXEPk/ogR8uYOw699+d3EuDzjmOUNpflaohRl8tL
	pNLO8YTMukahr2EblF+FZAr2VwcQFwILRnQlG1OeJjGqWevsVK6UpZm05LJS1Pam
	20BMEnh7RCxYaFbvES4rS4wbToZARv1UVw9A3Qg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DiT15LfCJOiAF3l+NgbWsoXuFJUPEwWd/SN+iEN/qB0=:O6KTUoIoWuDK9AcRsv+3fS7c1Xow/DK9KSfPRkLdgXI=;
X-ME-Sender: <xms:ci0qawF3hwOaxyo1IW6RxsMncwYpw2GaeCVXygZQQlCBtJC2Z9aiiQ>
    <xme:ci0qawL3pGylBhizbprfJJMCSG0ySCQiJxltTCYaOBC8CePicPeixo-xmLYwg1M5E
    kyuwAybG6eVlL5XAgN3mcrtaL2o6lItP_QxQbKxOhmOyBPTa_qfgXFf>
X-ME-Received: <xmr:ci0qazGOjsdyfELPns1tBDqIUYZBLsb6IghRxrXI4nvYNkx58DufJ-ohmyLE>
X-ME-Proxy-Cause: dmFkZTEOGw8qj7a8okKxs9lzCkgqyiPcpXdljshiaotfmCDPWArPEb9pFkHXTwACuh5Xwz
    4G2n2x/09AwfhYx93w72Qj/GSOj46iQ8F+Lo8y2nHAIJXxJAFs38MiTzlzlSKP17azeb4F
    rGj9O2DEf4YWATIp0S2q2lKs+KhLDeb/hh+oc0Di1oWqBoPp7WLbTZZw4l2NtFgOflsckz
    Eamfv/vfTZhpHfFWCK/Fbwh/1T1Fuf+TqTd4Ay4Q23peUDY+HDNeHNo/QKGNiuOGA94Pbt
    lQldSjnwdDi5DY8nyCLvvtKklT+/tZ6qAhYx+D3Rvlp6M3Fq4XlPTucud6SBR6e61WygkF
    0TjynNB6s0gn8ynckEp+lg6p23PRoK99sS4e+qhDdfl38Lc+NExxHxBHERc2+gMM1B+4bK
    wmEo3ecS7A5Qlzx5cC/SxZE8G8Et+g6iq4DpDGV0K8dWokX+HpCpv0N6N1yxn326tGtQaj
    Yb3Stjs9ANKTB6gPrWV0T3qju3EzHAKyUgder4TzbEn6AqKWL2JtvUVCY5xpadPSdBlhcZ
    rRddoCafvI4tIdyMLZEV4LbYq4BGCdJet3CH0myz5pBeC52R6w2YKXzDrYR3iSCgXN+XMI
    2cZnCLLWb060rgjigv5563qtVP1sMEA9NnDFwO5Xj/5jVpMvPjKAFqpOgwcQ
X-ME-Proxy: <xmx:ci0qa05coLbo1QulzjhW3jZoYSbggtlthv1x1dtusHzySjmhXDX9cQ>
    <xmx:ci0qa6nkzbC7PGjMVoeAVCNwzBBVo-VqMmOCOfqtwSmKsI8KCfM1LA>
    <xmx:ci0qazua1P8WyW8Ts7uWpNzc-Z6q2tHoDH_ErboPdqGPRNMeBxyRew>
    <xmx:ci0qa9TpOlPPxNSQfSknKrx52mXS3IoLdkGykLJS_Cata8WzN8h0bA>
    <xmx:ci0qa-NsjOXz0UKGat6HEVCvbIc6XifBl6-X9kustg8r5cJ4-iA8KoWQ>
Feedback-ID: ieb4144f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 02:57:38 -0500 (EST)
From: John Ericson <mail@JohnEricson.me>
Date: Tue, 22 Dec 2026 02:56:52 -0500
Subject: [PATCH RFC 4/4] selftests: add null mount namespace tests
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
Message-Id: <20261222-null-mount-namespace-v1-4-72d42cfeb1f9@Obsidian.Systems>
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
X-Developer-Signature: v=1; a=openssh-sha256; t=1797926228; l=24813;
 i=mail@JohnEricson.me; h=from:subject:message-id;
 bh=O6KTUoIoWuDK9AcRsv+3fS7c1Xow/DK9KSfPRkLdgXI=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAghiSsK0HJNL8ArLkD8hZpDncaYj5ig
 cCfQK5OKb7cUQEAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QKCWYSt4pIlDGd/k4nb482Ul9bvOXMlTt4mTfwIezcv1yud80LOog5X1ow/cp9tNtrcPIzFkAJk
 crMpF5vZetA4=
X-Developer-Key: i=mail@JohnEricson.me; a=openssh;
 fpr=SHA256:WOrtYhAGdLAWP8AigfIoVlLxWFnjbXf85XbhR8MKtZM

Cover setns(FD_NULL_NS, CLONE_NEWNS):

- nstype validation

- the no_new_privs requirement, and that CAP_SYS_CHROOT in a user
  namespace joined by the same setns() call replaces it

- the move of root and cwd to failfs (and that this is not an invariant:
  they can be changed afterwards)

- the missing /proc/self/ns/mnt, and the same for
  PIDFD_GET_MNT_NAMESPACE

- statmount and listmount without a namespace to default to

- inheritance across fork

- CLONE_NEWNS leaving the caller without a mount namespace, and
  UNSHARE_EMPTY_MNTNS being refused

- refusal of CLONE_NEWUSER

- mount changes refused even when privileged (including through an
  inherited fscontext or detached mount fd, or by rmdir on a mountpoint)

- setuid bits being ignored on a mount that lost its mount namespace

- leaving again with setns()

- Landlock restricting it like joining a mount namespace

Signed-off-by: John Ericson <mail@JohnEricson.me>
---
 tools/testing/selftests/Makefile                   |   1 +
 .../selftests/filesystems/null_mntns/.gitignore    |   2 +
 .../selftests/filesystems/null_mntns/Makefile      |   5 +
 .../filesystems/null_mntns/null_mntns_test.c       | 719 +++++++++++++++++++++
 tools/testing/selftests/landlock/ns_test.c         |  73 +++
 5 files changed, 800 insertions(+)

diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
index be50f45e7429..6c3c3f0268e7 100644
--- a/tools/testing/selftests/Makefile
+++ b/tools/testing/selftests/Makefile
@@ -48,6 +48,7 @@ TARGETS += filesystems/statmount
 TARGETS += filesystems/mount-notify
 TARGETS += filesystems/mount_cycle
 TARGETS += filesystems/nsfs
+TARGETS += filesystems/null_mntns
 TARGETS += filesystems/fuse
 TARGETS += filesystems/move_mount
 TARGETS += filesystems/empty_mntns
diff --git a/tools/testing/selftests/filesystems/null_mntns/.gitignore b/tools/testing/selftests/filesystems/null_mntns/.gitignore
new file mode 100644
index 000000000000..454bb636345e
--- /dev/null
+++ b/tools/testing/selftests/filesystems/null_mntns/.gitignore
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+null_mntns_test
diff --git a/tools/testing/selftests/filesystems/null_mntns/Makefile b/tools/testing/selftests/filesystems/null_mntns/Makefile
new file mode 100644
index 000000000000..5d545678f5d1
--- /dev/null
+++ b/tools/testing/selftests/filesystems/null_mntns/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0
+CFLAGS += -Wall -O2 -g $(KHDR_INCLUDES)
+TEST_GEN_PROGS := null_mntns_test
+
+include ../../lib.mk
diff --git a/tools/testing/selftests/filesystems/null_mntns/null_mntns_test.c b/tools/testing/selftests/filesystems/null_mntns/null_mntns_test.c
new file mode 100644
index 000000000000..549d183760fe
--- /dev/null
+++ b/tools/testing/selftests/filesystems/null_mntns/null_mntns_test.c
@@ -0,0 +1,719 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mount.h>
+#include <sys/prctl.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "../../kselftest_harness.h"
+#include "../statmount/statmount.h"
+
+#ifndef __NR_fchroot
+#define __NR_fchroot 472
+#endif
+
+#ifndef FD_NULL_NS
+#define FD_NULL_NS -10005
+#endif
+
+#ifndef FSCONFIG_CMD_CREATE
+#define FSCONFIG_CMD_CREATE 6
+#endif
+
+#ifndef FSMOUNT_NAMESPACE
+#define FSMOUNT_NAMESPACE 0x00000002
+#endif
+
+#ifndef OPEN_TREE_NAMESPACE
+#define OPEN_TREE_NAMESPACE (1 << 1)
+#endif
+
+#ifndef UNSHARE_EMPTY_MNTNS
+#define UNSHARE_EMPTY_MNTNS 0x00100000
+#endif
+
+#ifndef PIDFD_GET_MNT_NAMESPACE
+#define PIDFD_GET_MNT_NAMESPACE _IO(0xFF, 3)
+#endif
+
+#define NOBODY_UID 65534
+
+/* Makes a copy of this binary report its effective uid, see below. */
+#define REPORT_EUID_ARG "--report-euid"
+#define REPORT_EUID_ROOT 10
+#define REPORT_EUID_OTHER 11
+
+/* Stack for the CLONE_FS helper in setns_null_shared_fs_struct. */
+#define NULL_MNTNS_CLONE_STACK (64 * 1024)
+
+static int sys_fchroot(int fd, unsigned int flags)
+{
+	return syscall(__NR_fchroot, fd, flags);
+}
+
+static int sys_fsopen(const char *fsname, unsigned int flags)
+{
+	return syscall(__NR_fsopen, fsname, flags);
+}
+
+static int sys_fsconfig(int fd, unsigned int cmd, const char *key,
+			const void *value, int aux)
+{
+	return syscall(__NR_fsconfig, fd, cmd, key, value, aux);
+}
+
+static int sys_open_tree(int dfd, const char *path, unsigned int flags)
+{
+	return syscall(__NR_open_tree, dfd, path, flags);
+}
+
+static int sys_fsmount(int fd, unsigned int flags, unsigned int attr_flags)
+{
+	return syscall(__NR_fsmount, fd, flags, attr_flags);
+}
+
+static int sys_mount_setattr(int dfd, const char *path, unsigned int flags,
+			     struct mount_attr *attr)
+{
+	return syscall(__NR_mount_setattr, dfd, path, flags, attr,
+		       sizeof(*attr));
+}
+
+/*
+ * Raw syscall: glibc's getcwd() rejects the kernel's "(unreachable)"
+ * result and falls back to a generic implementation.
+ */
+static long sys_getcwd(char *buf, size_t size)
+{
+	return syscall(__NR_getcwd, buf, size);
+}
+
+static int drop_to_nobody(void)
+{
+	return setresuid(NOBODY_UID, NOBODY_UID, NOBODY_UID);
+}
+
+static int enter_null_mntns(void)
+{
+	return setns(FD_NULL_NS, CLONE_NEWNS);
+}
+
+/*
+ * Runs before the test harness gets to see the arguments, in the setuid copy
+ * of this binary that exec_reports_root() executes.
+ */
+__attribute__((constructor))
+static void report_euid(int argc, char **argv)
+{
+	if (argc == 2 && !strcmp(argv[1], REPORT_EUID_ARG))
+		_exit(geteuid() == 0 ? REPORT_EUID_ROOT : REPORT_EUID_OTHER);
+}
+
+/*
+ * Execute the setuid root binary @fd as nobody. Returns 1 if the setuid bit
+ * was honoured, 0 if it was ignored, and -1 on failure.
+ */
+static int exec_reports_root(int fd)
+{
+	char *argv[] = { "null_mntns_test", REPORT_EUID_ARG, NULL };
+	char *envp[] = { NULL };
+	int status;
+	pid_t pid;
+
+	pid = fork();
+	if (pid < 0)
+		return -1;
+	if (pid == 0) {
+		if (drop_to_nobody())
+			_exit(1);
+		syscall(__NR_execveat, fd, "", argv, envp, AT_EMPTY_PATH);
+		_exit(1);
+	}
+	if (waitpid(pid, &status, 0) != pid || !WIFEXITED(status))
+		return -1;
+	switch (WEXITSTATUS(status)) {
+	case REPORT_EUID_ROOT:
+		return 1;
+	case REPORT_EUID_OTHER:
+		return 0;
+	default:
+		return -1;
+	}
+}
+
+/* Copy this binary to @path as a setuid executable. */
+static int copy_self_setuid(const char *path)
+{
+	char buf[65536];
+	int in, out, ret = -1;
+	ssize_t n;
+
+	in = open("/proc/self/exe", O_RDONLY);
+	if (in < 0)
+		return -1;
+	out = open(path, O_WRONLY | O_CREAT | O_EXCL, 0755);
+	if (out < 0)
+		goto out_in;
+	while ((n = read(in, buf, sizeof(buf))) > 0) {
+		if (write(out, buf, n) != n)
+			goto out_out;
+	}
+	if (n == 0)
+		ret = fchmod(out, 04755);
+out_out:
+	close(out);
+out_in:
+	close(in);
+	return ret;
+}
+
+/* Parked CLONE_FS child; dies with its parent so it never leaks. */
+static int null_mntns_park(void *arg)
+{
+	pid_t parent = (pid_t)(long)arg;
+
+	prctl(PR_SET_PDEATHSIG, SIGKILL);
+	/* The parent may have died before the death signal was armed. */
+	if (getppid() != parent)
+		_exit(0);
+	pause();
+	return 0;
+}
+
+TEST(setns_null_nstype)
+{
+	if (geteuid() != 0)
+		ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+
+	/* There is no namespace to infer the type from. */
+	ASSERT_EQ(setns(FD_NULL_NS, 0), -1);
+	ASSERT_EQ(errno, EINVAL);
+
+	/* Only the mount namespace can be null so far. */
+	ASSERT_EQ(setns(FD_NULL_NS, CLONE_NEWNET), -1);
+	ASSERT_EQ(errno, EINVAL);
+	ASSERT_EQ(setns(FD_NULL_NS, CLONE_NEWNS | CLONE_NEWNET), -1);
+	ASSERT_EQ(errno, EINVAL);
+}
+
+TEST(setns_null_unprivileged)
+{
+	if (geteuid() == 0)
+		ASSERT_EQ(drop_to_nobody(), 0);
+
+	/* Without no_new_privs entering is not allowed... */
+	ASSERT_EQ(enter_null_mntns(), -1);
+	ASSERT_EQ(errno, EPERM);
+
+	/* ... with no_new_privs set it is allowed. */
+	ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+	ASSERT_EQ(enter_null_mntns(), 0);
+}
+
+TEST(setns_null_root_and_cwd)
+{
+	char buf[PATH_MAX];
+	int rootfd, fd;
+
+	rootfd = open("/", O_PATH | O_DIRECTORY);
+	ASSERT_GE(rootfd, 0);
+
+	ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+	ASSERT_EQ(enter_null_mntns(), 0);
+
+	/* Like any mount namespace switch, root and cwd move: to failfs. */
+	ASSERT_EQ(open("/etc/passwd", O_RDONLY), -1);
+	ASSERT_EQ(errno, EOPNOTSUPP);
+	ASSERT_EQ(open("etc/passwd", O_RDONLY), -1);
+	ASSERT_EQ(errno, EOPNOTSUPP);
+	ASSERT_GT(sys_getcwd(buf, sizeof(buf)), 0);
+	ASSERT_EQ(strcmp(buf, "/"), 0);
+
+	/* Descriptors held from before keep working. */
+	fd = openat(rootfd, "etc/passwd", O_RDONLY);
+	ASSERT_GE(fd, 0);
+	close(fd);
+	close(rootfd);
+}
+
+TEST(setns_null_ns_link)
+{
+	int procfd;
+
+	procfd = open("/proc", O_PATH | O_DIRECTORY);
+	ASSERT_GE(procfd, 0);
+
+	ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+	ASSERT_EQ(enter_null_mntns(), 0);
+
+	/* There is no mount namespace to name. */
+	ASSERT_EQ(openat(procfd, "self/ns/mnt", O_RDONLY), -1);
+	ASSERT_EQ(errno, ENOENT);
+
+	/* The other namespaces are untouched. */
+	ASSERT_EQ(faccessat(procfd, "self/ns/net", F_OK, 0), 0);
+	close(procfd);
+}
+
+TEST(setns_null_fork_and_unshare)
+{
+	int procfd, status;
+	pid_t pid;
+
+	procfd = open("/proc", O_PATH | O_DIRECTORY);
+	ASSERT_GE(procfd, 0);
+
+	ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+	ASSERT_EQ(enter_null_mntns(), 0);
+
+	/*
+	 * Not being in any mount namespace is trivially cloned, so CLONE_NEWNS
+	 * leaves the caller without one. The usual privilege check applies.
+	 */
+	if (geteuid() == 0) {
+		ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+		ASSERT_EQ(openat(procfd, "self/ns/mnt", O_RDONLY), -1);
+		ASSERT_EQ(errno, ENOENT);
+	} else {
+		ASSERT_EQ(unshare(CLONE_NEWNS), -1);
+		ASSERT_EQ(errno, EPERM);
+	}
+
+	/* A failfs root counts as chrooted: no user namespaces either. */
+	ASSERT_EQ(unshare(CLONE_NEWUSER), -1);
+	ASSERT_EQ(errno, EPERM);
+
+	/* Children are not in any mount namespace either. */
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (pid == 0) {
+		if (openat(procfd, "self/ns/mnt", O_RDONLY) >= 0 ||
+		    errno != ENOENT)
+			_exit(1);
+		_exit(0);
+	}
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status));
+	ASSERT_EQ(WEXITSTATUS(status), 0);
+	close(procfd);
+}
+
+TEST(setns_null_no_mount_changes)
+{
+	struct mount_attr attr = { .attr_set = MOUNT_ATTR_RDONLY };
+	int rootfd, fsfd, readyfd, treefd;
+
+	if (geteuid() != 0)
+		SKIP(return, "checking that privilege does not help requires root");
+
+	rootfd = open("/", O_PATH | O_DIRECTORY);
+	ASSERT_GE(rootfd, 0);
+	/* An fscontext opened before, as if inherited from an ancestor. */
+	fsfd = sys_fsopen("tmpfs", 0);
+	ASSERT_GE(fsfd, 0);
+	/* Likewise one that is ready to be mounted, and a detached mount. */
+	readyfd = sys_fsopen("tmpfs", 0);
+	ASSERT_GE(readyfd, 0);
+	ASSERT_EQ(sys_fsconfig(readyfd, FSCONFIG_CMD_CREATE, NULL, NULL, 0), 0);
+	treefd = sys_open_tree(rootfd, "", OPEN_TREE_CLONE | AT_EMPTY_PATH);
+	ASSERT_GE(treefd, 0);
+
+	ASSERT_EQ(enter_null_mntns(), 0);
+
+	/* No mount state can change, however privileged the caller. */
+	ASSERT_EQ(sys_fsopen("tmpfs", 0), -1);
+	ASSERT_EQ(errno, EPERM);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_CMD_CREATE, NULL, NULL, 0), -1);
+	ASSERT_EQ(errno, EPERM);
+	ASSERT_EQ(sys_open_tree(rootfd, "", OPEN_TREE_CLONE | AT_EMPTY_PATH), -1);
+	ASSERT_EQ(errno, EPERM);
+	ASSERT_EQ(sys_open_tree(rootfd, "", OPEN_TREE_NAMESPACE | AT_EMPTY_PATH), -1);
+	ASSERT_EQ(errno, EPERM);
+	ASSERT_EQ(sys_fsmount(readyfd, 0, 0), -1);
+	ASSERT_EQ(errno, EPERM);
+	ASSERT_EQ(sys_fsmount(readyfd, FSMOUNT_NAMESPACE, 0), -1);
+	ASSERT_EQ(errno, EPERM);
+	ASSERT_EQ(sys_mount_setattr(treefd, "", AT_EMPTY_PATH, &attr), -1);
+	ASSERT_EQ(errno, EPERM);
+
+	close(treefd);
+	close(readyfd);
+	close(fsfd);
+	close(rootfd);
+}
+
+TEST(setns_null_empty_mntns)
+{
+	char buf[PATH_MAX];
+	int rootfd;
+
+	if (geteuid() != 0)
+		SKIP(return, "unshare() of a mount namespace requires CAP_SYS_ADMIN");
+
+	rootfd = open("/", O_PATH | O_DIRECTORY);
+	ASSERT_GE(rootfd, 0);
+
+	ASSERT_EQ(enter_null_mntns(), 0);
+	ASSERT_EQ(sys_fchroot(rootfd, 0), 0);
+	ASSERT_EQ(fchdir(rootfd), 0);
+
+	/*
+	 * Unlike for CLONE_NEWNS there is no trivial way to do this: it asks
+	 * for a root mount, with root and cwd reset to it.
+	 */
+	ASSERT_EQ(unshare(UNSHARE_EMPTY_MNTNS), -1);
+	ASSERT_EQ(errno, EPERM);
+	ASSERT_GT(sys_getcwd(buf, sizeof(buf)), 0);
+	ASSERT_EQ(access("/proc/self", F_OK), 0);
+	close(rootfd);
+}
+
+TEST(setns_null_statmount)
+{
+	struct statmount sm;
+	uint64_t ids[4];
+	int rootfd;
+
+	rootfd = open("/", O_PATH | O_DIRECTORY);
+	ASSERT_GE(rootfd, 0);
+	ASSERT_GT(listmount(LSMT_ROOT, 0, 0, ids, 4, 0), 0);
+
+	ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+	ASSERT_EQ(enter_null_mntns(), 0);
+
+	/* Without a namespace id these are about the caller's own. */
+	ASSERT_EQ(listmount(LSMT_ROOT, 0, 0, ids, 4, 0), -1);
+	ASSERT_EQ(errno, ENOENT);
+	ASSERT_EQ(statmount(ids[0], 0, 0, STATMOUNT_MNT_BASIC, &sm, sizeof(sm), 0), -1);
+	ASSERT_EQ(errno, ENOENT);
+
+	/* A file descriptor names the mount without any namespace. */
+	ASSERT_EQ(statmount(0, 0, rootfd, STATMOUNT_SB_BASIC, &sm, sizeof(sm),
+			    STATMOUNT_BY_FD), 0);
+	close(rootfd);
+}
+
+TEST(setns_null_ignores_setuid)
+{
+	char template[] = "/tmp/null_mntns_test.XXXXXX";
+	char path[sizeof(template) + sizeof("/suid")];
+	int rootfd, suidfd;
+
+	if (geteuid() != 0)
+		SKIP(return, "creating a setuid root binary requires root");
+
+	/*
+	 * From the original mount namespace, which stays alive: the setuid
+	 * binary needs a root where its interpreter can be found.
+	 */
+	rootfd = open("/", O_PATH | O_DIRECTORY);
+	ASSERT_GE(rootfd, 0);
+
+	ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+	ASSERT_EQ(mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL), 0);
+	ASSERT_NE(mkdtemp(template), NULL);
+	ASSERT_EQ(mount("tmpfs", template, "tmpfs", 0, "mode=0755"), 0);
+	snprintf(path, sizeof(path), "%s/suid", template);
+	ASSERT_EQ(copy_self_setuid(path), 0);
+	suidfd = open(path, O_PATH);
+	ASSERT_GE(suidfd, 0);
+
+	/* The setuid bit works on a mount in the caller's namespace. */
+	ASSERT_EQ(exec_reports_root(suidfd), 1);
+
+	/*
+	 * Nothing else is in the mount namespace, so leaving it unmounts the
+	 * tmpfs. A mount without a namespace must not be taken for one of a
+	 * caller without a namespace.
+	 */
+	ASSERT_EQ(enter_null_mntns(), 0);
+	ASSERT_EQ(sys_fchroot(rootfd, 0), 0);
+	ASSERT_EQ(exec_reports_root(suidfd), 0);
+
+	ASSERT_EQ(fchdir(rootfd), 0);
+	rmdir(template);
+	close(suidfd);
+	close(rootfd);
+}
+
+TEST(setns_null_rmdir_mountpoint)
+{
+	char template[] = "/tmp/null_mntns_test.XXXXXX";
+	const char *name = template + strlen("/tmp/");
+	int tmpfd, nsfd;
+
+	if (geteuid() != 0)
+		SKIP(return, "mounting tmpfs requires CAP_SYS_ADMIN");
+
+	/* A private mount namespace so the test mount never leaks. */
+	ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+	ASSERT_EQ(mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL), 0);
+
+	tmpfd = open("/tmp", O_PATH | O_DIRECTORY);
+	ASSERT_GE(tmpfd, 0);
+	ASSERT_NE(mkdtemp(template), NULL);
+	ASSERT_EQ(mount("tmpfs", template, "tmpfs", 0, NULL), 0);
+	/* Pin the namespace, or leaving it would take the mount with it. */
+	nsfd = open("/proc/self/ns/mnt", O_RDONLY);
+	ASSERT_GE(nsfd, 0);
+
+	ASSERT_EQ(enter_null_mntns(), 0);
+
+	/*
+	 * A mount in another namespace would be detached by rmdir; without
+	 * a mount namespace the mountpoint counts as local and stays.
+	 */
+	ASSERT_EQ(unlinkat(tmpfd, name, AT_REMOVEDIR), -1);
+	ASSERT_EQ(errno, EBUSY);
+	close(nsfd);
+	close(tmpfd);
+}
+
+TEST(setns_null_and_back)
+{
+	int nsfd, fd;
+
+	if (geteuid() != 0)
+		SKIP(return, "joining a mount namespace requires CAP_SYS_ADMIN");
+
+	nsfd = open("/proc/self/ns/mnt", O_RDONLY);
+	ASSERT_GE(nsfd, 0);
+
+	ASSERT_EQ(enter_null_mntns(), 0);
+	ASSERT_EQ(open("/etc/passwd", O_RDONLY), -1);
+
+	/* setns() into a real mount namespace is the way out. */
+	ASSERT_EQ(setns(nsfd, CLONE_NEWNS), 0);
+	fd = open("/etc/passwd", O_RDONLY);
+	ASSERT_GE(fd, 0);
+	close(fd);
+	close(nsfd);
+}
+
+TEST(setns_null_twice)
+{
+	char buf[PATH_MAX];
+	int tmpfd;
+
+	tmpfd = open("/tmp", O_PATH | O_DIRECTORY);
+	ASSERT_GE(tmpfd, 0);
+
+	if (geteuid() == 0)
+		ASSERT_EQ(drop_to_nobody(), 0);
+	ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+
+	ASSERT_EQ(enter_null_mntns(), 0);
+
+	/* Move cwd back onto a real directory in between. */
+	ASSERT_EQ(fchdir(tmpfd), 0);
+	ASSERT_GT(sys_getcwd(buf, sizeof(buf)), 0);
+	ASSERT_NE(strcmp(buf, "/"), 0);
+
+	/*
+	 * Leaving again succeeds and resets root and cwd as usual: with the
+	 * root already on failfs there is no ".." barrier to lift.
+	 */
+	ASSERT_EQ(enter_null_mntns(), 0);
+	ASSERT_GT(sys_getcwd(buf, sizeof(buf)), 0);
+	ASSERT_EQ(strcmp(buf, "/"), 0);
+	close(tmpfd);
+}
+
+TEST(setns_pidfd_target_without_mntns)
+{
+	int procfd, pidfd, pipefd[2];
+	char c;
+	pid_t pid;
+
+	procfd = open("/proc", O_PATH | O_DIRECTORY);
+	ASSERT_GE(procfd, 0);
+	ASSERT_EQ(pipe(pipefd), 0);
+	ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (pid == 0) {
+		close(pipefd[0]);
+		prctl(PR_SET_PDEATHSIG, SIGKILL);
+		if (enter_null_mntns())
+			_exit(1);
+		if (write(pipefd[1], "x", 1) != 1)
+			_exit(1);
+		pause();
+		_exit(0);
+	}
+	close(pipefd[1]);
+	ASSERT_EQ(read(pipefd[0], &c, 1), 1);
+
+	pidfd = syscall(__NR_pidfd_open, pid, 0);
+	ASSERT_GE(pidfd, 0);
+
+	/* There is no mount namespace to get, as with /proc/PID/ns/mnt. */
+	ASSERT_EQ(ioctl(pidfd, PIDFD_GET_MNT_NAMESPACE, 0), -1);
+	ASSERT_EQ(errno, ENOENT);
+
+	/*
+	 * Joining the mount namespace of a task that is not in any leaves
+	 * the caller's own, as setns(FD_NULL_NS) would.
+	 */
+	ASSERT_EQ(setns(pidfd, CLONE_NEWNS), 0);
+	ASSERT_EQ(openat(procfd, "self/ns/mnt", O_RDONLY), -1);
+	ASSERT_EQ(errno, ENOENT);
+	ASSERT_EQ(open("/etc/passwd", O_RDONLY), -1);
+	ASSERT_EQ(errno, EOPNOTSUPP);
+
+	ASSERT_EQ(kill(pid, SIGKILL), 0);
+	ASSERT_EQ(waitpid(pid, NULL, 0), pid);
+	close(pidfd);
+	close(procfd);
+}
+
+TEST(setns_pidfd_userns_target_without_mntns)
+{
+	int procfd, pidfd, pipefd[2];
+	char c;
+	pid_t pid;
+
+	procfd = open("/proc", O_PATH | O_DIRECTORY);
+	ASSERT_GE(procfd, 0);
+	ASSERT_EQ(pipe(pipefd), 0);
+
+	if (geteuid() == 0)
+		ASSERT_EQ(drop_to_nobody(), 0);
+	/* Changing the uid cleared this, but the child has to be accessible. */
+	ASSERT_EQ(prctl(PR_SET_DUMPABLE, 1, 0, 0, 0), 0);
+
+	/* A child privileged in a user namespace of its own. */
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (pid == 0) {
+		close(pipefd[0]);
+		prctl(PR_SET_PDEATHSIG, SIGKILL);
+		if (unshare(CLONE_NEWUSER))
+			c = 's';
+		else if (enter_null_mntns())
+			c = 'f';
+		else
+			c = 'x';
+		if (write(pipefd[1], &c, 1) != 1)
+			_exit(1);
+		pause();
+		_exit(0);
+	}
+	close(pipefd[1]);
+	ASSERT_EQ(read(pipefd[0], &c, 1), 1);
+	if (c == 's') {
+		kill(pid, SIGKILL);
+		waitpid(pid, NULL, 0);
+		SKIP(return, "unprivileged user namespaces are not available");
+	}
+	ASSERT_EQ(c, 'x');
+
+	pidfd = syscall(__NR_pidfd_open, pid, 0);
+	ASSERT_GE(pidfd, 0);
+
+	/*
+	 * The caller has CAP_SYS_CHROOT in the user namespace it joins along
+	 * the way. That is enough, as it is when the target has a mount
+	 * namespace: no_new_privs is not needed.
+	 */
+	ASSERT_EQ(setns(pidfd, CLONE_NEWUSER | CLONE_NEWNS), 0);
+	ASSERT_EQ(openat(procfd, "self/ns/mnt", O_RDONLY), -1);
+	ASSERT_EQ(errno, ENOENT);
+
+	ASSERT_EQ(kill(pid, SIGKILL), 0);
+	ASSERT_EQ(waitpid(pid, NULL, 0), pid);
+	close(pidfd);
+	close(procfd);
+}
+
+TEST(setns_null_root_not_invariant)
+{
+	int rootfd, fd;
+
+	if (geteuid() != 0)
+		SKIP(return, "fchroot() to a real directory requires CAP_SYS_CHROOT");
+
+	rootfd = open("/", O_PATH | O_DIRECTORY);
+	ASSERT_GE(rootfd, 0);
+
+	ASSERT_EQ(enter_null_mntns(), 0);
+
+	/*
+	 * The failfs root is only where setns() leaves the task, not an
+	 * invariant of the null mount namespace: root and cwd can be set
+	 * to real directories again.
+	 */
+	ASSERT_EQ(sys_fchroot(rootfd, 0), 0);
+	ASSERT_EQ(fchdir(rootfd), 0);
+	fd = open("/etc/passwd", O_RDONLY);
+	ASSERT_GE(fd, 0);
+	close(fd);
+
+	/* Still without a mount namespace. */
+	ASSERT_EQ(open("/proc/self/ns/mnt", O_RDONLY), -1);
+	ASSERT_EQ(errno, ENOENT);
+	close(rootfd);
+}
+
+TEST(setns_null_rejected_when_chrooted)
+{
+	char template[] = "/tmp/null_mntns_test.XXXXXX";
+	int tmpfd;
+
+	if (geteuid() != 0)
+		SKIP(return, "chroot() requires CAP_SYS_CHROOT");
+
+	tmpfd = open("/tmp", O_PATH | O_DIRECTORY);
+	ASSERT_GE(tmpfd, 0);
+	ASSERT_NE(mkdtemp(template), NULL);
+	ASSERT_EQ(chroot(template), 0);
+	ASSERT_EQ(chdir("/"), 0);
+
+	/* Remove the jail while still privileged; sticky /tmp blocks nobody. */
+	unlinkat(tmpfd, template + strlen("/tmp/"), AT_REMOVEDIR);
+
+	ASSERT_EQ(drop_to_nobody(), 0);
+	ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+
+	/* Moving to the failfs root must not lift the ".." barrier. */
+	ASSERT_EQ(enter_null_mntns(), -1);
+	ASSERT_EQ(errno, EPERM);
+}
+
+TEST(setns_null_shared_fs_struct)
+{
+	char stack[NULL_MNTNS_CLONE_STACK];
+	pid_t pid;
+
+	if (geteuid() == 0)
+		ASSERT_EQ(drop_to_nobody(), 0);
+
+	/* A CLONE_FS sibling shares the fs_struct: bump fs->users to 2. */
+	pid = clone(null_mntns_park, stack + sizeof(stack), CLONE_FS | SIGCHLD,
+		    (void *)(long)getpid());
+	ASSERT_GE(pid, 0);
+
+	ASSERT_EQ(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0), 0);
+
+	/* The sibling would be left behind on the old root. */
+	ASSERT_EQ(enter_null_mntns(), -1);
+	ASSERT_EQ(errno, EINVAL);
+
+	ASSERT_EQ(kill(pid, SIGKILL), 0);
+	ASSERT_EQ(waitpid(pid, NULL, 0), pid);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
index 52206ad94eca..0880bd4cf327 100644
--- a/tools/testing/selftests/landlock/ns_test.c
+++ b/tools/testing/selftests/landlock/ns_test.c
@@ -836,6 +836,79 @@ TEST_F(ns_create, setns)
 	EXPECT_EQ(0, close(ns_fd));
 }
 
+/* Entering no namespace at all */
+
+/* clang-format off */
+FIXTURE(setns_null) {};
+/* clang-format on */
+
+FIXTURE_VARIANT(setns_null)
+{
+	const bool is_sandboxed;
+	const __u64 allowed_types;
+	const int expected_errno;
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(setns_null, unsandboxed) {
+	/* clang-format on */
+	.is_sandboxed = false,
+	.expected_errno = 0,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(setns_null, denied) {
+	/* clang-format on */
+	.is_sandboxed = true,
+	.allowed_types = CLONE_NEWUTS,
+	.expected_errno = EPERM,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(setns_null, allowed) {
+	/* clang-format on */
+	.is_sandboxed = true,
+	.allowed_types = CLONE_NEWNS,
+	.expected_errno = 0,
+};
+
+FIXTURE_SETUP(setns_null)
+{
+	disable_caps(_metadata);
+	/* Lets the caller leave its mount namespace without capabilities. */
+	ASSERT_EQ(0, prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0));
+
+	if (variant->is_sandboxed) {
+		int ruleset_fd = create_ns_ruleset();
+
+		ASSERT_LE(0, ruleset_fd);
+		ASSERT_EQ(0, add_ns_rule(ruleset_fd, variant->allowed_types));
+		enforce_ruleset(_metadata, ruleset_fd);
+		EXPECT_EQ(0, close(ruleset_fd));
+	}
+}
+
+FIXTURE_TEARDOWN(setns_null)
+{
+}
+
+/*
+ * Leaving the mount namespace without joining another one is subject to the
+ * same restriction as joining one.  There is no namespace to pass to
+ * security_namespace_install(), so this goes through hook_namespace_install_null().
+ */
+TEST_F(setns_null, enter)
+{
+	const int err = setns(FD_NULL_NS, CLONE_NEWNS);
+
+	if (variant->expected_errno) {
+		EXPECT_EQ(-1, err);
+		EXPECT_EQ(variant->expected_errno, errno);
+	} else {
+		EXPECT_EQ(0, err);
+	}
+}
+
 /* Additional namespace creation tests */
 
 /*

-- 
2.56.1

