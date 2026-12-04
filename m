Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400949;
	b=khYbE8phfb7w1OFcxIG7uBHdwZzA/p3tOJP8Iv5q2q6aDEbv5b5thweHgqhLnHU2U1kQ
	 OsxPyidNLKUFbQIKXN+fFcLaxZ3v2PCj+YrhuAcXzFGIo4190IiXDSK79DAkwzoGhgNOi
	 PgV0FWCAIKzm235YAOo/c177mS+LomaaXTqDEchoazE7GcZGHSl++c8/qbhBOlhfbRdNE
	 Yo/iiXZ6FEypJ23NZ8H3HUe8KAkBC6Oqn0eXcAuqEv/tbCfqwLhsPFTRqr9JdLzQJ185U
	 HXJ20VPUReed2JOt3sOC4LSR2QC3POyP3gb/GYHrV+wogsecUvOuvbwJmrX0TUVJ71A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400949;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Zt5hIKUwRSiyXL4FieLNLBaAoQbvXBeMKvc069UHakY=;
	b=GB2C2P0emd67iBnwi5SYe165hC2E58VfPji4BvKQUYw6Rou63WZjzH25o+LJ+dTDulUs
	 BBnimAZVrg2OSIB7UeXfEzjtaeoqdx58BYtJsTnww10jcFpKC97Mv5Uzm3YyND/a2j+LY
	 Qc8nH2Q8D3J8icLkaLN/K2ndjdufcLQJWYxLFf7DSpx9konAAlJu8z1ANTldJtk/jV0O5
	 o1p6K+yc20owT6JVbG6SO6GEme4Yh8avxgLynaEcTHW45PAD8VqpFVKa0dN4z+aaIdMVe
	 np0MqRcAjtZ2HLVRRJMs73xo+vmxpdb4I/f9R7t5ja/yCCueUdL3DYq+g/5gjSoLjTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=jSqoQMkv;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB962606A692;
	Fri,  4 Dec 2026 16:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB962606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=jSqoQMkv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=Zt5hIKUwRSiyXL4FieLNLBaAoQbvXBeMKvc069UHakY=; t=1796400948; x=2111760948; 
	b=jSqoQMkvVS+ELWqG/SSkDVwJpwszGKS6+8ijVdO/k74o55DgqsBmNVZTCOxOcjF1Li5l1Z7KuPO
	sCgdtCrRDcSksgoBPJXHkt35qOjXChD1UdGghbgBpNz3v5d4xX/MkNancwTqFC+qyfTp16pPxKgxN
	SyhHr7sctMQm2SvB5hGHaWuav1iq1Nddk4IC+4taXd4tXskr8JRhwQXUBVhYKIXyxATT0+bVPzGP+
	lP7jfB0rFq4OMsUItU9kAjUUm2xK76QwuAzb76rUyFawzhbxQAihzm38Y+DuZlQ2SafwFFpeFveYG
	069VvrgX4snp7FXFrv6m3NF3YbgzgHisxW8Q==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xZVwo-000000029WT-3W2B;
	Fri, 04 Dec 2026 17:15:47 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 04 Dec 2026 13:15:21 -0300
Subject: [PATCH v9 05/14] futex: Create exit_robust_lists() for
 multi-robust list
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
Message-Id: <20261204-tonyk-robust_futex-v9-5-743d68d488b5@igalia.com>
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

Create function exit_robust_lists() to process task's list of robust lists.
This function processes an array of robust list heads and call the
appropriate function to deal with it, according to the pointer size. The
low bit of each entry indicates whether the list is 32-bit.

Giving that the current syscalls don't use the multi-list array, this
introduction is a no-op and futex::robust_lists is always empty.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 kernel/futex/core.c  | 35 +++++++++++++++++++++++++++++++++++
 kernel/futex/futex.h |  6 ++++++
 2 files changed, 41 insertions(+)

diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index dc5b6379060e..d15906f3c80c 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1477,8 +1477,43 @@ void __futex_fixup_robust_unlock(struct pt_regs *regs, struct futex_unlock_cs_ra
 }
 #endif /* CONFIG_FUTEX_ROBUST_UNLOCK */
 
+static void exit_robust_lists(struct task_struct *tsk)
+{
+	uintptr_t *rl = tsk->futex.robust_lists;
+	unsigned int idx;
+
+	if (!rl)
+		return;
+
+	tsk->futex.robust_lists = NULL;
+
+	for (idx = 0; idx < FUTEX_ROBUST_LIST2_MAX_IDX; idx++) {
+		uintptr_t entry = rl[idx] & FUTEX_ROBUST_LIST2_ENTRY_MASK;
+
+		if (!entry)
+			continue;
+
+		if (IS_ENABLED(CONFIG_64BIT) && (rl[idx] & FUTEX_ROBUST_LIST2_ENTRY_32BIT)) {
+			struct robust_list_head32 __user *head;
+
+			head = (__force struct robust_list_head32 __user *)entry;
+			exit_robust_list32(tsk, head);
+		} else {
+			struct robust_list_head __user *head;
+
+			head = (__force struct robust_list_head __user *)entry;
+			exit_robust_list(tsk, head);
+		}
+	}
+
+	kfree(rl);
+}
+
 static void futex_cleanup(struct task_struct *tsk)
 {
+	if (unlikely(tsk->futex.robust_lists))
+		exit_robust_lists(tsk);
+
 	if (unlikely(tsk->futex.robust_list)) {
 		exit_robust_list(tsk, tsk->futex.robust_list);
 		tsk->futex.robust_list = NULL;
diff --git a/kernel/futex/futex.h b/kernel/futex/futex.h
index bd552a1ce5f6..c1da53fd7187 100644
--- a/kernel/futex/futex.h
+++ b/kernel/futex/futex.h
@@ -49,6 +49,12 @@
 #define FUTEX_ROBUST_LIST2_PER_USER	8
 #define FUTEX_ROBUST_LIST2_MAX_IDX	(FUTEX_ROBUST_LIST2_IDX + FUTEX_ROBUST_LIST2_PER_USER)
 
+/*
+ * List entries without _32BIT flag are using the native machine size
+ */
+#define FUTEX_ROBUST_LIST2_ENTRY_32BIT	0x1UL
+#define FUTEX_ROBUST_LIST2_ENTRY_MASK	(~(uintptr_t)FUTEX_ROBUST_LIST2_ENTRY_32BIT)
+
 /* FUTEX_ to FLAGS_ */
 static inline unsigned int futex_to_flags(unsigned int op)
 {

-- 
2.56.1

