Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400957;
	b=mv2f7z6Ux3K66mRT+rtAAKJtXpegQdAL4uzjPow8ngY1Lh4wuRPuPcy3bOQmAYQGNcb6
	 d2ba78ML8eR+jNZgIowQivEHlnQ5k7eBTo47e6dYflxLtZUPpXsHXAdx/WkEVjg0l95Hk
	 73U//olvapKIYjB4fNzxS7LOAmu1Z0GkYp2QLlgi3rC9iGpueqIuBMQjIXiveI6s8dPYR
	 5atEGDwvcnz6NwMSCmEhOkRupMG2FHEYX0PFp2bh9z+nZx1KO2yBeNKVb4KnBI5/G5Agz
	 8JtqvBdwGVSij+GqT2dKVjaMbjFU3AeAxl9Wo80NxZk1DDPibLqcNfeYJ/tbFTij7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400957;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=/dnIiZ+60ZNASHoxuRCwC3v7tXTBtQtYQijlniz40wc=;
	b=V0UhGhXzehP53+LETaLGvUIAlV048i5m+REJ5mfx6BLJ9PYObIqtkQ8eHN86stQJlLwm
	 jj1Un6dg0gCLp/Vdi2e0biR/qeZ+ouRrcpT/+wtxVxOqxh2JvqfjGY5i4SqBfuc9ODKrX
	 NtAWTJzyX9RvNFw4wrQhzJu7Sflk5EuTqfaKddccDeWYiu8DBjW2dblTjabLCghHnEeHG
	 HUgP+EdeLyP/s+EIu59dHQFBY9p8W55uJUmi6sD/yWiBd6yeadX1qkZcsJKnQMDIiZrlx
	 jmEN30G0NEszLSrlkubxt7dHUwJs+U6KTAWjhuP6k+m/oFdPSIwcK8MXpCnhztBOA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=q7M4TxaM;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D9A606A688;
	Fri,  4 Dec 2026 16:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D9A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=q7M4TxaM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=/dnIiZ+60ZNASHoxuRCwC3v7tXTBtQtYQijlniz40wc=; t=1796400956; x=2111760956; 
	b=q7M4TxaMKkY8jueMPO/kaNI/6C9LhkdbEjopuy2WSa39Me9YgTGtvwwH32kw8IvxtNI/mp26WcS
	ZUVfuFAx68KmBnC5PZtbLGw8M2RbEhk+futMqcCkVIChQfG4Ibz+y9t4zFb5IVLb91I+WkYcY4ZUz
	4kN9lDcRE4Y10ZrLFprPg774QA+9VjyrOv80A1n1VWVBRhWydcM/bk+KQ1LnW1PqJ1FNe6ptrO4x0
	hKkM5AG6MISqfigmZVyYsmecZQeL5XfHx4zI8szSXbF/Vg7t7565QULDn7OhtJtAnXDY6ChVhoGN6
	KXtuaZ/FFXDDw0a1S0xLpU3D5V/qiHsJT7WQ==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xZVww-000000029WT-32bA;
	Fri, 04 Dec 2026 17:15:54 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 04 Dec 2026 13:15:23 -0300
Subject: [PATCH v9 07/14] futex: Expose robust_list2 limits via sysctl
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
Message-Id: <20261204-tonyk-robust_futex-v9-7-743d68d488b5@igalia.com>
References: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
In-Reply-To: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
To: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>, 
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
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
 kernel/futex/core.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index a0a391330408..0dd2f5594061 100644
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
@@ -2161,6 +2162,26 @@ int futex_hash_prctl(unsigned long arg2, unsigned long arg3, unsigned long arg4)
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
@@ -2187,6 +2208,8 @@ static int __init futex_init(void)
 	runtime_const_init(mask,  __futex_mask);
 	runtime_const_init(ptr,   __futex_queues);
 
+	register_sysctl_init("kernel/futex", futex_sysctls);
+
 	barrier();
 
 	BUG_ON(!futex_queues());

-- 
2.56.1

