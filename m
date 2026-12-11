Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992101;
	b=QieM4MJF12VSQKV7moKVpn3ZI0k83iHhO/R2BM5ChiWX80ogy6UTlF0rzY1UgfP4G5g3
	 RpaWcDz/9C56oZtSPAz7gaf1hcg0r06LvtmrjYGWMlYWDIdWeZMBDzo1JpIAiuhDxrU8t
	 NiZFrihHLO++DllPqaBaV5M6vdyIY5x+x6GnMtUjduB87GuCTJZhQ3/KjaX+nlFYIKDxW
	 r7GGV+U+n9yOWO6CsmLsc65HeQIn34voSTYjzfoUtOM1mJSUr5p22l1aaYPIdS6jsa1Yt
	 5Kh/BSezoZF6Qa1WwkLLENmUeJjwufeRVDk/65peRIXUU39c5SymxyCUp/tfjDtc2cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992101;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=6oTMJdR+Ki/yAryo+Po/vh5rXDzBxKQUldyQcWOF1BU=;
	b=CoJUeQc+sowRF2nrFn59nRrwajwAG1qUXEGXHWA9MisTcBAyaCDEDBXvkpU4gBBIoGZh
	 U/2gOLSYblQrgS2L/sMksgpPk1z4d0jRNj6ITNsLOSxV+cfx2u0E4dS4cDn6amFxkmxT2
	 6bNRAKjk17b5KSi6ciITTdbmIkOYrsuxNO+BQdo+bWtdkr9k3t3YdAufG/KxR0D+f6lZQ
	 sLoMujW97rmGV69m9MrUk9tFTwGbpgGz/UVUPL9NWSKnSArbV8rEpTQJZhqdQG9vb1CSG
	 lxuA5YHxSlZi9YmZ18qd9pSz0/ZiGjJ5KzYI+lt7+/whuPEhcVAZ3RpfJJ9kmfv8cQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=onBXPCCw;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD1D606A32E;
	Fri, 11 Dec 2026 12:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD1D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=onBXPCCw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=6oTMJdR+Ki/yAryo+Po/vh5rXDzBxKQUldyQcWOF1BU=; t=1796992100; x=2112352100; 
	b=onBXPCCwZ646ovxzPBcbfFhCEKxMTGrECZrfnFppUynYEghc2DvZgX6fFfo16QlLPkgUK//jfOw
	B6MrpN/N4zeGrc3qHfTiDgSvQjA0pOGKAK8V9jIRTEGc5foIE6Wm7XbEjef6cHMWF/EYzchpBs4S8
	9iJQAhU2MM5qmrkuPWXTBsVrHc4VlsKEo7vCJqZK70v+eTS7V2NgaHW4UT3Bfk2g+uCjwVJ3eVJJu
	9aVMvCqyg/Nv11ZK8eJG1ofiI06OqIroXjVHzJ7REsc+np4pC8s43qr2UcLnxVzn8cCv01kF6KHH3
	bnTM7mWYBIfMPLhXxsNMJjUW9FEhdvGL67tQ==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzjW-00000004qwG-4C6i;
	Fri, 11 Dec 2026 13:28:19 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 11 Dec 2026 09:27:58 -0300
Subject: [PATCH v10 07/14] futex: Expose robust_list2 limits via sysctl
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-tonyk-robust_futex-v10-7-b67ace9ff926@igalia.com>
References: <20261211-tonyk-robust_futex-v10-0-b67ace9ff926@igalia.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-0-b67ace9ff926@igalia.com>
To: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>, 
 Florian Weimer <fweimer@redhat.com>, Gabriel Ravier <gabravier@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-api@vger.kernel.org, kernel-dev@igalia.com, 
 libc-coord@lists.openwall.com, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2

Expose to userspace the limit of robust lists per task and the
number of elements per robust list via sysctl.

Userspace should check this values to safely use set/get_robust_list2()
syscalls.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 Documentation/admin-guide/sysctl/kernel.rst | 13 +++++++++++++
 kernel/futex/core.c                         | 23 +++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 608055d7ccc4..e3983b3fdd4f 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -338,6 +338,19 @@ ftrace_enabled, stack_tracer_enabled
 
 See Documentation/trace/ftrace.rst.
 
+futex/robust_list2_elements_per_list
+====================================
+
+The maximum number of elements that a single robust list can contain.
+
+This file is read-only. The default value is 2048 (``ROBUST_LIST_LIMIT``).
+
+futex/robust_list2_list_limit
+=============================
+
+The maximum number of robust lists that can be registered per task.
+
+This file is read-only. The default value is 8 (``FUTEX_ROBUST_LIST2_PER_USER``).
 
 hardlockup_all_cpu_backtrace
 ============================
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index 11039baa838b..9ad8229b9f26 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -44,6 +44,7 @@
 #include <linux/prctl.h>
 #include <linux/rseq.h>
 #include <linux/slab.h>
+#include <linux/sysctl.h>
 #include <linux/vmalloc.h>
 #include <linux/kmemleak.h>
 #include <linux/wait_bit.h>
@@ -2182,6 +2183,26 @@ int futex_hash_prctl(unsigned long arg2, unsigned long arg3, unsigned long arg4)
 	return ret;
 }
 
+static int robust_list2_list_limit = FUTEX_ROBUST_LIST2_PER_USER;
+static int robust_list2_elements_per_list = ROBUST_LIST_LIMIT;
+
+static const struct ctl_table futex_sysctls[] = {
+	{
+		.procname	= "robust_list2_list_limit",
+		.data		= &robust_list2_list_limit,
+		.maxlen		= sizeof(int),
+		.mode		= 0444,
+		.proc_handler	= proc_dointvec,
+	},
+	{
+		.procname	= "robust_list2_elements_per_list",
+		.data		= &robust_list2_elements_per_list,
+		.maxlen		= sizeof(int),
+		.mode		= 0444,
+		.proc_handler	= proc_dointvec,
+	},
+};
+
 static int __init futex_init(void)
 {
 	unsigned long hashsize, i;
@@ -2208,6 +2229,8 @@ static int __init futex_init(void)
 	runtime_const_init(mask,  __futex_mask);
 	runtime_const_init(ptr,   __futex_queues);
 
+	register_sysctl_init("kernel/futex", futex_sysctls);
+
 	barrier();
 
 	BUG_ON(!futex_queues());

-- 
2.56.1

