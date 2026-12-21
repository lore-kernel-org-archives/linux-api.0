Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864814;
	b=wSfdDGwEEGfO7d3A3596SkSZ8QWnJk/LtWKTK3kDh5N8D2KUY2rDvV8E5ngQQHIG/W7+
	 PqIEgkhjLL/NwixhKhnoZecwDLx9j2gnVvOkqjdjF2x4+kfUEi1s3YdZcJqpZk/40GYXO
	 XC+T9n+EDKgWhNpmNIrrlDZ2fkDJdx9uGNWbAKLFoo54qG8oMBqAKFUmAXcL/+4jxNGw0
	 WgZZbeZfJlK1xIcG1bEGB2jaoknmLgvB+7JvB15nby6xYkUMAWv25fz6euV7JOy7Eyp8f
	 8T1Cv7pMLBn4Px67tT7OHd34sCuKcvo49RYIBtf2iqbxqfDnFhxzSiWFQ73s9i08wig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864814;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N1jzD68vskj3NR6/FzX3wK4s22J42oT4Wut7OT6vsRA=;
	b=LeMSkVoWSd6D+R2qZ601jOC2/DAPb09AnMwsdpHuM1GdO8uvmjHyYRg+9kul/+GQx3/C
	 0MQSeNgSM9+qRyKe3LVZe4MuQY+Qb/c1dYflyJVTOorO0NLWvb558LczuXTJbwsbj8SSF
	 vsKJef1H9HZo5Vi3XBav+KyYnr8HMx5MJva4avvxKjazUKvN4ob/abyvBu6nUiqF+TYcI
	 VPuj9S/jwyJfaSk8xhrExAlBftekJWHwftBIA9BnTuqdtUkxZasBfkRA05AM/MroppLCJ
	 1eMKZqla7O5A3J4bRqJ+hEF/BMMYM+Os8gRzTUpnOv6iWHIQ1qaJHk8BdXi+8ptCMnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=UYPYspRr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=W7qNuK7p;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAEC606A335
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAEC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=UYPYspRr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=W7qNuK7p
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 2459EEC023E
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Mon, 21 Dec 2026 09:53:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797864813;
	 x=1797951213; bh=N1jzD68vskj3NR6/FzX3wK4s22J42oT4Wut7OT6vsRA=; b=
	UYPYspRrgyXzpOPAPgppAs7b0hnetfAk0pacZ0LLZoxj9NGLIv+j/zb7GwX7JG5q
	sbs+k0CMWuoDH772tUCfbxywNA68sMNYF0YeIFXhhC+i8Ex6OHKZvV8A/5/rRPKu
	ONkzedSbK1vIy9Df3u42wRiPrJgBGc128TINmYbzWw9owp+JiilusuCCL5J6gJPc
	7NdBXxacKkqnIBhAF70D3BUQJt0qTVNqcZUytgK6HVLx356dr2Bzrmqi8iE3QtUl
	PoQk4E79kxEvgQLxxwmD1yhrOAfW6ujHAKWZFqvN0Oht6+pJR4oe9+/vmjhQSpD4
	hD6nL94AoTDj6PwYqaxKEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797864813; x=
	1797951213; bh=N1jzD68vskj3NR6/FzX3wK4s22J42oT4Wut7OT6vsRA=; b=W
	7qNuK7p4aQ4k41sx8COZs5uYvj6cjolXds1jPUoaLBoU+61BdTCzdzmQFwhPfvMA
	QQEho4NQxPAOKEL0ajB3DoMAa6FoskVRNjE3aJ8LUYUsox2TVbsZAo2cuJMeQ9Ae
	ryeTeAUXaEmHiFOEwdnFboMp/siM/OBpm2tVJJIU+F/sS0pOBR6r4M69t2yszveg
	tddlTXMMv+ufwSfa1C4K0gwApy6uueb+DMpnPlxwjU3VHITD/6itz00+Ahusir0Z
	/7dom6Ma5m4JRN+jdytx+0/PjrJXL43cJzxMwkIHexXNoZg5z0gl5J794EVY3Aak
	Kf7p7ZQeE/ikk4IWLHbxw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864813; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:dKSzwF9aLi5RY6KLtFDJI0j1ChLT/5hM+QYn6BQwJtVvCds
	F3+L0FJgYPUBAw/YYdAH/5J+6pvJtx+3yR0e58Ngvo5Jf6ciEXQJvOG/aEHFdOJu
	dzczOvoYm408GMQWaq9vP9BYeK32G82xO07llUE1/xjOIqRv0kYH3vEpkLyDREiG
	aEOqCXWUefH4BPEx99ZXJL6AP4A2I9np89ftRStD13c3CNn2j4nRP20iWH9Unf0G
	dmQdDsSvtgPJpjy1+PyPsQYclBkcVp3hi1FIjVFAXl0BHQUpMDetw2uix5GBnvgC
	HbWLAmqAaPNc1cS/DpTtIO+aWufCee9t8qHWv8g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:WEXO86NOfj9Ug4VJVaQn1rCioaToQ04eSliXl8nnAHU=:X2nAA7we/p5566lp/RB2+RYAWp6ZnKsXAqmOtCktrCU=;
X-ME-Sender: <xms:bD0paw1VpSqLtayEv3mvTimaUNJ886YZAlptAfrSihv5IkY2lXzNBQ>
    <xme:bD0pa0cwMTJlStFm59zIPzi8bItYrD_A8PtXP8grCdJwwy2kP8nTr_KisGOPgexpq
    -BUEoZ5186zA_f_12RQ9Zu8JhiBV3qyGPybAW1dl-eAF06JGI804j0>
X-ME-Received: <xmr:bD0paxaWxHNcOlOUTRUQPuVI_nmSw4UJ0eH5unttcvl-MuUtcoKrnzyfDNP8Gbk9e1wjKX7SXFcCErOYpxfwreUx>
X-ME-Proxy-Cause: dmFkZTFsD1GGQrVDOHxPxxIPHmw1MSP/JFgu7zlBWlacAvdDtyIDHC87s/Z9WMj8fSqSp5
    5unUo/Wq7hJFbTGAvzRLQ87/17w/ucF9hq8ad/jTxzyd2Z4N4q6MuAc9aPEstzHP/nBlQQ
    Zik8hOB5lyaFAjpyBxfGrS16LUg3tnt/gjeVAZaRKbafoDMniaDHdD9Di6CMmVgJ2sxnok
    k6NcVDuFm1Cb9pmyo8Wswd7Am1V5lU4zwL9O8GelCR5w4seDHmByjMLpRHbBpa3Ewz0gZ1
    /HGTZS289BWehOBaNK57zhWqZ8rC1qk/NSckyuN0SQhdXG27eti/SR7ZJYWxpSN9iO0olu
    7cJB8wewQchu/qSnEnNeDE3M9LDSsMeYsIOYgLuknZ7zy2wC81nNGt7YkkuYLzpQBI4Xx7
    4z/yX/zJVG5wRXuCJgCyHXcnqoSfyJQBRs83++nAFN0prItgltIg0SKphuxcpJV5YWD1bJ
    3QfhOeSmVCMkmo3fNKPEzRn5C49o74qUkcAm8b3DRR2BHzEeSjlqQJiyJN5uJdWF1Cd+gM
    aBsJujZB2BXNd0sj+MbdpE+7ESTjp9W5S36p7eQJlIDrcaPTaNWq6+uS5dzLkjUIJ1/3AT
    KBhhAwsn9LEKszV6nodU0FXoqL8qmpO0qQaX44BXNf2PfVa5rPwC99pmsEtw
X-ME-Proxy: <xmx:bD0pa5UpDJbGeUPd7w3dsl1p9Yub8bGHkB54WBt7TACMzOmdOTqDcg>
    <xmx:bD0pa0SYkjqjx8sFKLxxqLmlgeaIN37JLgdNPCCLIHZs64MSw-wvwg>
    <xmx:bD0pa-G2aalYjaowWKL4HEqerFmBP_7I8s5KrKEe5DXOlycyCj6GCg>
    <xmx:bD0pazemsouNNIyKbiQ8cSxAEcvlGNSFQ3Tuo3Ebp7mznCDQWJx52w>
    <xmx:bT0pa8qXcNzcLEX1diMaAtmLsojR1mTd610vAc5vQbLuKcPBUf9uMsZg>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:30 -0500 (EST)
From: Tingmao Wang <m@maowtm.org>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>
Cc: Tingmao Wang <m@maowtm.org>,
	Justin Suess <utilityemal77@gmail.com>,
	Jann Horn <jannh@google.com>,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	linux-security-module@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Stelian Stoian <stoianstelian33@gmail.com>,
	=?UTF-8?q?Maxime=20B=C3=A9lair?= <maxime.belair@canonical.com>,
	Juhee Kim <kimjuhi96@gmail.com>
Subject: [RFC PATCH v1 14/19] samples/landlock: Update sandboxer and add supervisor_sandboxer
Date: Mon, 21 Dec 2026 14:51:48 +0000
Message-ID: <20261221145202.843816-15-m@maowtm.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145202.843816-1-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid over-complicating the existing sandboxer, introduce a new sample
program "supervisor_sandboxer" which reads access rules from a config file,
and reloads the ruleset when changes to the file is detected via inotify.
For simplicity, only FS accesses are demonstrated with this sample, even
though dynamic control of net, cap and namespace permissions through a
supervisor ruleset is also supported.

Assisted-by: LLM
Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 samples/landlock/.gitignore             |   1 +
 samples/landlock/Makefile               |   2 +-
 samples/landlock/sandboxer.c            |   8 +-
 samples/landlock/supervisor_sandboxer.c | 674 ++++++++++++++++++++++++
 4 files changed, 683 insertions(+), 2 deletions(-)
 create mode 100644 samples/landlock/supervisor_sandboxer.c

diff --git a/samples/landlock/.gitignore b/samples/landlock/.gitignore
index f43668b2d318..ed81d3ef2329 100644
--- a/samples/landlock/.gitignore
+++ b/samples/landlock/.gitignore
@@ -1 +1,2 @@
 /sandboxer
+/supervisor_sandboxer
diff --git a/samples/landlock/Makefile b/samples/landlock/Makefile
index db5d327e12e4..c6d622a703c2 100644
--- a/samples/landlock/Makefile
+++ b/samples/landlock/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: BSD-3-Clause
 
-userprogs-always-y := sandboxer
+userprogs-always-y := sandboxer supervisor_sandboxer
 
 userccflags += -I usr/include
 
diff --git a/samples/landlock/sandboxer.c b/samples/landlock/sandboxer.c
index 1362f08ff14b..057af81f61c0 100644
--- a/samples/landlock/sandboxer.c
+++ b/samples/landlock/sandboxer.c
@@ -570,7 +570,7 @@ static int add_quiet_access(const char *const env_var,
 	return 0;
 }
 
-#define LANDLOCK_ABI_LAST 12
+#define LANDLOCK_ABI_LAST 13
 
 #define XSTR(s) #s
 #define STR(s) XSTR(s)
@@ -787,6 +787,12 @@ int main(const int argc, char *const argv[], char *const *const envp)
 			"provided by ABI version %d (instead of %d).\n",
 			LANDLOCK_ABI_LAST, abi);
 		__attribute__((fallthrough));
+	case 12:
+		/*
+		 * Supervisor support added in ABI 13 (which is not supported by this
+		 * sandboxer, so no changes needed)
+		 */
+		__attribute__((fallthrough));
 	case LANDLOCK_ABI_LAST:
 		break;
 	default:
diff --git a/samples/landlock/supervisor_sandboxer.c b/samples/landlock/supervisor_sandboxer.c
new file mode 100644
index 000000000000..56c105c92587
--- /dev/null
+++ b/samples/landlock/supervisor_sandboxer.c
@@ -0,0 +1,674 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * File-based Landlock sandbox manager with supervisor support.
+ *
+ * This sandboxer reads rules from a configuration file and applies them as
+ * supervisor rules.  The sandboxed process runs in a forked child, and the
+ * parent monitors the config file for changes and reloads rules when the
+ * file is modified.
+ *
+ * Copyright © 2026 Tingmao Wang <m@maowtm.org>
+ */
+
+#define _GNU_SOURCE
+#define __SANE_USERSPACE_TYPES__
+#include <ctype.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <linux/landlock.h>
+#include <poll.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/inotify.h>
+#include <sys/ioctl.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#ifndef landlock_create_ruleset
+static inline int
+landlock_create_ruleset(const struct landlock_ruleset_attr *const attr,
+			const size_t size, const __u32 flags)
+{
+	return syscall(__NR_landlock_create_ruleset, attr, size, flags);
+}
+#endif
+
+#ifndef landlock_add_rule
+static inline int landlock_add_rule(const int ruleset_fd,
+				    const enum landlock_rule_type rule_type,
+				    const void *const rule_attr,
+				    const __u32 flags)
+{
+	return syscall(__NR_landlock_add_rule, ruleset_fd, rule_type, rule_attr,
+		       flags);
+}
+#endif
+
+#ifndef landlock_restrict_self
+static inline int landlock_restrict_self(const int ruleset_fd,
+					 const __u32 flags)
+{
+	return syscall(__NR_landlock_restrict_self, ruleset_fd, flags);
+}
+#endif
+
+static inline int sys_pidfd_open(pid_t pid, unsigned int flags)
+{
+	return syscall(__NR_pidfd_open, pid, flags);
+}
+
+/* clang-format off */
+
+#define ACCESS_FS_ROUGHLY_READ ( \
+	LANDLOCK_ACCESS_FS_EXECUTE | \
+	LANDLOCK_ACCESS_FS_READ_FILE | \
+	LANDLOCK_ACCESS_FS_READ_DIR)
+
+#define ACCESS_FS_ROUGHLY_WRITE ( \
+	LANDLOCK_ACCESS_FS_WRITE_FILE | \
+	LANDLOCK_ACCESS_FS_REMOVE_DIR | \
+	LANDLOCK_ACCESS_FS_REMOVE_FILE | \
+	LANDLOCK_ACCESS_FS_MAKE_CHAR | \
+	LANDLOCK_ACCESS_FS_MAKE_DIR | \
+	LANDLOCK_ACCESS_FS_MAKE_REG | \
+	LANDLOCK_ACCESS_FS_MAKE_SOCK | \
+	LANDLOCK_ACCESS_FS_MAKE_FIFO | \
+	LANDLOCK_ACCESS_FS_MAKE_BLOCK | \
+	LANDLOCK_ACCESS_FS_MAKE_SYM | \
+	LANDLOCK_ACCESS_FS_REFER | \
+	LANDLOCK_ACCESS_FS_TRUNCATE | \
+	LANDLOCK_ACCESS_FS_IOCTL_DEV | \
+	LANDLOCK_ACCESS_FS_RESOLVE_UNIX)
+
+#define ACCESS_FILE ( \
+	LANDLOCK_ACCESS_FS_EXECUTE | \
+	LANDLOCK_ACCESS_FS_WRITE_FILE | \
+	LANDLOCK_ACCESS_FS_READ_FILE | \
+	LANDLOCK_ACCESS_FS_TRUNCATE | \
+	LANDLOCK_ACCESS_FS_IOCTL_DEV | \
+	LANDLOCK_ACCESS_FS_RESOLVE_UNIX)
+
+/* clang-format on */
+
+#define LANDLOCK_ABI_MIN 13
+#define LANDLOCK_ABI_LAST 13
+#define MAX_LINE_LENGTH 4096
+
+/*
+ * Tracks a single active rule in the supervisor ruleset.  We keep the O_PATH
+ * fd open so we can update or remove the rule on later reloads without
+ * re-resolving the path.
+ */
+struct rule_entry {
+	__u64 access;
+	int pathfd;
+	bool should_keep;
+	bool is_dir;
+	char *pathname;
+};
+
+struct tracked_ruleset {
+	size_t len;
+	size_t cap;
+	struct rule_entry *entries;
+};
+
+static struct rule_entry *tracked_ruleset_find(struct tracked_ruleset *rs,
+					       const char *pathname)
+{
+	size_t i;
+
+	for (i = 0; i < rs->len; i++) {
+		if (strcmp(rs->entries[i].pathname, pathname) == 0)
+			return &rs->entries[i];
+	}
+	return NULL;
+}
+
+static int tracked_ruleset_reserve(struct tracked_ruleset *rs)
+{
+	if (rs->len >= rs->cap) {
+		size_t new_cap = rs->cap ? rs->cap * 2 : 8;
+		struct rule_entry *new_entries;
+
+		new_entries =
+			realloc(rs->entries, new_cap * sizeof(*new_entries));
+		if (!new_entries) {
+			fprintf(stderr, "Out of memory\n");
+			return -1;
+		}
+		rs->entries = new_entries;
+		rs->cap = new_cap;
+	}
+	return 0;
+}
+
+static void tracked_ruleset_cleanup(struct tracked_ruleset *rs)
+{
+	size_t i;
+
+	for (i = 0; i < rs->len; i++) {
+		if (rs->entries[i].pathfd >= 0)
+			close(rs->entries[i].pathfd);
+		free(rs->entries[i].pathname);
+	}
+	free(rs->entries);
+	rs->entries = NULL;
+	rs->len = 0;
+	rs->cap = 0;
+}
+
+static const char *access_to_string(__u64 access)
+{
+	bool has_read = (access & ACCESS_FS_ROUGHLY_READ) != 0;
+	bool has_write = (access & ACCESS_FS_ROUGHLY_WRITE) != 0;
+
+	if (has_read && has_write)
+		return "read-write";
+	if (has_read)
+		return "read";
+	if (has_write)
+		return "write";
+	return "no";
+}
+
+static int parse_access_type(const char *access_type, __u64 *access)
+{
+	if (strcmp(access_type, "ro") == 0) {
+		*access = ACCESS_FS_ROUGHLY_READ;
+		return 0;
+	}
+	if (strcmp(access_type, "rw") == 0) {
+		*access = ACCESS_FS_ROUGHLY_READ | ACCESS_FS_ROUGHLY_WRITE;
+		return 0;
+	}
+	return -1;
+}
+
+static void update_existing_rule(int supervisor_fd, struct rule_entry *entry,
+				 __u64 new_access)
+{
+	struct landlock_path_beneath_attr path_beneath = {
+		.parent_fd = entry->pathfd,
+	};
+	__u64 added, removed;
+
+	if (!entry->is_dir)
+		new_access &= ACCESS_FILE;
+	if (entry->access == new_access)
+		return;
+
+	path_beneath.allowed_access = new_access;
+	added = new_access & ~entry->access;
+	removed = entry->access & ~new_access;
+
+	if (added) {
+		if (landlock_add_rule(supervisor_fd, LANDLOCK_RULE_PATH_BENEATH,
+				      &path_beneath, 0) < 0) {
+			fprintf(stderr,
+				"Error expanding access on %s: landlock_add_rule failed: %s\n",
+				entry->pathname, strerror(errno));
+		} else {
+			entry->access |= added;
+			fprintf(stderr, "Supervisor: Added %s access for %s\n",
+				access_to_string(added), entry->pathname);
+		}
+	}
+
+	if (removed) {
+		if (landlock_add_rule(supervisor_fd, LANDLOCK_RULE_PATH_BENEATH,
+				      &path_beneath,
+				      LANDLOCK_ADD_RULE_INTERSECT) < 0) {
+			fprintf(stderr,
+				"Error removing access on %s: landlock_add_rule failed: %s\n",
+				entry->pathname, strerror(errno));
+		} else {
+			entry->access &= new_access;
+			fprintf(stderr,
+				"Supervisor: Removed %s access for %s\n",
+				access_to_string(removed), entry->pathname);
+		}
+	}
+}
+
+static void add_new_rule(int supervisor_fd, struct tracked_ruleset *tracked,
+			 const char *path, __u64 new_access)
+{
+	struct landlock_path_beneath_attr path_beneath;
+	struct rule_entry new_entry;
+	struct stat statbuf;
+	int pathfd;
+
+	pathfd = open(path, O_PATH | O_CLOEXEC);
+	if (pathfd < 0) {
+		fprintf(stderr, "Warning: Failed to open \"%s\": %s\n", path,
+			strerror(errno));
+		return;
+	}
+
+	if (fstat(pathfd, &statbuf)) {
+		fprintf(stderr, "Warning: Failed to stat \"%s\": %s\n", path,
+			strerror(errno));
+		close(pathfd);
+		return;
+	}
+
+	new_entry.is_dir = S_ISDIR(statbuf.st_mode);
+	if (!new_entry.is_dir)
+		new_access &= ACCESS_FILE;
+
+	new_entry.access = new_access;
+	new_entry.pathfd = pathfd;
+	new_entry.should_keep = true;
+	new_entry.pathname = strdup(path);
+	if (!new_entry.pathname) {
+		fprintf(stderr, "Out of memory\n");
+		close(pathfd);
+		return;
+	}
+
+	if (tracked_ruleset_reserve(tracked) < 0) {
+		free(new_entry.pathname);
+		close(pathfd);
+		return;
+	}
+
+	path_beneath.parent_fd = pathfd;
+	path_beneath.allowed_access = new_access;
+	if (landlock_add_rule(supervisor_fd, LANDLOCK_RULE_PATH_BENEATH,
+			      &path_beneath, 0) < 0) {
+		fprintf(stderr,
+			"Error adding access on %s: landlock_add_rule failed: %s\n",
+			path, strerror(errno));
+		free(new_entry.pathname);
+		close(pathfd);
+		return;
+	}
+
+	tracked->entries[tracked->len++] = new_entry;
+
+	fprintf(stderr, "Supervisor: Added %s access for %s\n",
+		access_to_string(new_access), path);
+}
+
+/*
+ * Load config file and incrementally update and commit supervisor rules.
+ * Consumes @config_fd.
+ */
+static int load_and_apply_config(int config_fd, int supervisor_fd,
+				 struct tracked_ruleset *tracked,
+				 __u64 handled_access_fs)
+{
+	char line[MAX_LINE_LENGTH];
+	size_t i, write_idx;
+	FILE *f;
+
+	f = fdopen(config_fd, "r");
+	if (!f) {
+		perror("Failed to open config file");
+		close(config_fd);
+		return -1;
+	}
+
+	/* Mark all existing rules as candidates for removal. */
+	for (i = 0; i < tracked->len; i++)
+		tracked->entries[i].should_keep = false;
+
+	while (fgets(line, sizeof(line), f)) {
+		struct rule_entry *entry;
+		char access_type[16];
+		char path[PATH_MAX];
+		const char *p = line;
+		__u64 new_access;
+
+		while (isspace((unsigned char)*p))
+			p++;
+		if (*p == '\0' || *p == '#')
+			continue;
+
+		if (sscanf(p, "%15s %4095s", access_type, path) != 2) {
+			fprintf(stderr, "Invalid config line: %s", line);
+			continue;
+		}
+
+		if (parse_access_type(access_type, &new_access) < 0) {
+			fprintf(stderr, "Unknown access type: %s\n",
+				access_type);
+			continue;
+		}
+
+		new_access &= handled_access_fs;
+
+		entry = tracked_ruleset_find(tracked, path);
+		if (entry) {
+			entry->should_keep = true;
+			update_existing_rule(supervisor_fd, entry, new_access);
+		} else {
+			add_new_rule(supervisor_fd, tracked, path, new_access);
+		}
+	}
+
+	fclose(f);
+
+	/* Remove rules that are no longer present in the config. */
+	write_idx = 0;
+	for (i = 0; i < tracked->len; i++) {
+		struct rule_entry *entry = &tracked->entries[i];
+
+		if (!entry->should_keep) {
+			struct landlock_path_beneath_attr path_beneath = {
+				.parent_fd = entry->pathfd,
+				.allowed_access = 0,
+			};
+
+			if (landlock_add_rule(
+				    supervisor_fd, LANDLOCK_RULE_PATH_BENEATH,
+				    &path_beneath,
+				    LANDLOCK_ADD_RULE_INTERSECT) < 0) {
+				fprintf(stderr,
+					"Error removing rule for %s: %s\n",
+					entry->pathname, strerror(errno));
+			} else {
+				fprintf(stderr,
+					"Supervisor: Removed all access for %s\n",
+					entry->pathname);
+			}
+
+			close(entry->pathfd);
+			free(entry->pathname);
+		} else {
+			if (write_idx != i)
+				tracked->entries[write_idx] = *entry;
+			write_idx++;
+		}
+	}
+	tracked->len = write_idx;
+
+	if (ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0) < 0) {
+		perror("Failed to commit supervisor rules");
+		return -1;
+	}
+
+	fprintf(stderr, "Supervisor: Config reloaded, %zu rules active\n",
+		tracked->len);
+	return 0;
+}
+
+/*
+ * Set up (but not actually wait on) a one-shot inotify watch on
+ * @config_path and open it for reading.  If @pidfd >= 0, tolerates brief
+ * ENOENT from atomic-rename editors and returns immediately if the child
+ * exits.
+ */
+static int open_and_watch_config(const char *config_path, int inotify_fd,
+				 int pidfd)
+{
+	while (true) {
+		int watchd, fd;
+
+		watchd = inotify_add_watch(inotify_fd, config_path,
+					   IN_CLOSE_WRITE | IN_MOVE_SELF |
+						   IN_DELETE_SELF | IN_ONESHOT);
+		if (watchd >= 0) {
+			fd = open(config_path, O_RDONLY | O_CLOEXEC);
+			if (fd >= 0)
+				return fd;
+			const int open_err = errno;
+
+			inotify_rm_watch(inotify_fd, watchd);
+			errno = open_err;
+		}
+
+		if (pidfd >= 0 && errno == ENOENT) {
+			struct pollfd pfd = {
+				.fd = pidfd,
+				.events = POLLIN,
+			};
+			int ready;
+
+			fprintf(stderr,
+				"Waiting for config file \"%s\" to appear...\n",
+				config_path);
+			ready = poll(&pfd, 1, 100);
+			if (ready == 0 || (ready < 0 && errno == EINTR))
+				continue;
+			return -1;
+		}
+
+		perror("Failed to watch/open config file");
+		return -1;
+	}
+}
+
+static void print_usage(const char *prog)
+{
+	fprintf(stderr,
+		"Usage: %s <config_file> <command> [args...]\n"
+		"\n"
+		"Run <command> in a Landlock sandbox with rules from <config_file>.\n"
+		"The sandboxer monitors the config file and reloads rules on changes.\n"
+		"\n"
+		"Config file format (one rule per line):\n"
+		"  <access_type> <path>\n"
+		"\n"
+		"Where access_type is one of:\n"
+		"  ro  - read-only access\n"
+		"  rw  - read-write access\n"
+		"\n"
+		"Lines starting with # are comments.\n"
+		"\n"
+		"Example config file:\n"
+		"  # Allow read-only access to system paths\n"
+		"  ro /usr\n"
+		"  ro /lib\n"
+		"  ro /etc\n"
+		"  # Allow read-write access to tmp\n"
+		"  rw /tmp\n",
+		prog);
+}
+
+int main(int argc, char *const argv[], char *const *const envp)
+{
+	struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = ACCESS_FS_ROUGHLY_READ |
+				     ACCESS_FS_ROUGHLY_WRITE,
+	};
+	struct tracked_ruleset tracked = {};
+	int supervisor_fd = -1, supervisee_fd = -1;
+	int inotify_fd = -1, pidfd = -1;
+	const char *config_path, *cmd_path;
+	char *const *cmd_argv;
+	int abi, config_fd, status, ret = 1;
+	pid_t child = -1;
+
+	if (argc < 3) {
+		print_usage(argv[0]);
+		return 1;
+	}
+
+	config_path = argv[1];
+	cmd_path = argv[2];
+	cmd_argv = argv + 2;
+
+	abi = landlock_create_ruleset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION);
+	if (abi < 0) {
+		const int err = errno;
+
+		perror("Failed to check Landlock compatibility");
+		switch (err) {
+		case ENOSYS:
+			fprintf(stderr,
+				"Hint: Landlock is not supported by the current kernel.\n");
+			break;
+		case EOPNOTSUPP:
+			fprintf(stderr,
+				"Hint: Landlock is currently disabled.\n");
+			break;
+		}
+		return 1;
+	}
+
+	if (abi < LANDLOCK_ABI_MIN) {
+		fprintf(stderr,
+			"Error: Supervisor support requires ABI version %d or later (current: %d).\n",
+			LANDLOCK_ABI_MIN, abi);
+		return 1;
+	}
+
+	if (abi > LANDLOCK_ABI_LAST) {
+		fprintf(stderr,
+			"Hint: Update this sandboxer to leverage features in ABI version %d (instead of %d).\n",
+			abi, LANDLOCK_ABI_LAST);
+	}
+
+	supervisor_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr),
+					LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0) {
+		const int err = errno;
+
+		perror("Failed to create supervisor ruleset");
+		if (err == EOPNOTSUPP)
+			fprintf(stderr,
+				"Hint: Supervisor support is disabled in the current kernel.\n");
+		return 1;
+	}
+
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	if (supervisee_fd < 0) {
+		perror("Failed to get supervisee ruleset");
+		goto out;
+	}
+
+	inotify_fd = inotify_init1(IN_CLOEXEC);
+	if (inotify_fd < 0) {
+		perror("inotify_init1");
+		goto out;
+	}
+
+	config_fd = open_and_watch_config(config_path, inotify_fd, -1);
+	if (config_fd < 0)
+		goto out;
+
+	if (load_and_apply_config(config_fd, supervisor_fd, &tracked,
+				  ruleset_attr.handled_access_fs) < 0)
+		goto out;
+
+	child = fork();
+	if (child < 0) {
+		perror("fork");
+		goto out;
+	}
+
+	if (child == 0) {
+		close(supervisor_fd);
+		close(inotify_fd);
+
+		if (landlock_restrict_self(
+			    supervisee_fd,
+			    LANDLOCK_RESTRICT_SELF_NO_NEW_PRIVS)) {
+			perror("Failed to enforce ruleset");
+			_exit(1);
+		}
+		close(supervisee_fd);
+
+		fprintf(stderr, "Executing the sandboxed command...\n");
+		execvpe(cmd_path, cmd_argv, envp);
+		fprintf(stderr, "Failed to execute \"%s\": %s\n", cmd_path,
+			strerror(errno));
+		_exit(1);
+	}
+
+	close(supervisee_fd);
+	supervisee_fd = -1;
+
+	pidfd = sys_pidfd_open(child, 0);
+	if (pidfd < 0) {
+		perror("pidfd_open");
+		goto out_wait;
+	}
+
+	fprintf(stderr, "Supervisor: Child process started (PID %d)\n", child);
+	fprintf(stderr, "Supervisor: Monitoring config file for changes...\n");
+
+	/* Monitor for config changes and child exit. */
+	while (true) {
+		struct pollfd fds[2] = {
+			{ .fd = inotify_fd, .events = POLLIN },
+			{ .fd = pidfd, .events = POLLIN },
+		};
+		union {
+			struct inotify_event event;
+			char buf[sizeof(struct inotify_event) + NAME_MAX + 1];
+		} event_buf;
+		int ready;
+
+		ready = poll(fds, 2, -1);
+		if (ready < 0) {
+			if (errno == EINTR)
+				continue;
+			perror("poll");
+			break;
+		}
+
+		if (fds[1].revents & POLLIN)
+			break;
+
+		if (!(fds[0].revents & POLLIN))
+			continue;
+
+		if (read(inotify_fd, event_buf.buf, sizeof(event_buf.buf)) <
+			    0 &&
+		    errno != EAGAIN) {
+			perror("read inotify");
+			break;
+		}
+
+		fprintf(stderr,
+			"\nSupervisor: Config file changed, reloading rules...\n");
+
+		config_fd =
+			open_and_watch_config(config_path, inotify_fd, pidfd);
+		if (config_fd < 0)
+			break;
+
+		if (load_and_apply_config(config_fd, supervisor_fd, &tracked,
+					  ruleset_attr.handled_access_fs) < 0)
+			break;
+	}
+
+out_wait:
+	if (waitpid(child, &status, 0) < 0) {
+		perror("waitpid");
+	} else if (WIFEXITED(status)) {
+		fprintf(stderr, "Supervisor: Child exited with status %d\n",
+			WEXITSTATUS(status));
+		ret = WEXITSTATUS(status);
+	} else if (WIFSIGNALED(status)) {
+		fprintf(stderr, "Supervisor: Child killed by signal %d\n",
+			WTERMSIG(status));
+		ret = 128 + WTERMSIG(status);
+	} else {
+		ret = 0;
+	}
+
+out:
+	tracked_ruleset_cleanup(&tracked);
+	if (pidfd >= 0)
+		close(pidfd);
+	if (inotify_fd >= 0)
+		close(inotify_fd);
+	if (supervisee_fd >= 0)
+		close(supervisee_fd);
+	if (supervisor_fd >= 0)
+		close(supervisor_fd);
+	return ret;
+}
-- 
2.56.1

