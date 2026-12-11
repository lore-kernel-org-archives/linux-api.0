Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992093;
	b=NKMhvKkI7m5+jdqzEdvkjeln2jPesqAFAWzUciEXhzZnrpt0lpOlLpFhTI5nApbk3mS0
	 YCz4t2iV5aHss3ALQXC1Xe6ReAiefKjrKmXqnxpd8mkVYbHODi9/pB5RD7tf8QsBksTH4
	 s3gA7ikQazAOxRWP5ogDWDZLMhAl5EiqfJsdQKbc4GkT1MoMpNOWK90HWmZowG2y26GBm
	 S3LklRpiuU8jpJCHeMpqwGgWA1ArwIksira9+y3ch0u+Jn7ha4GVPlbFved430mZ0p3Ks
	 /p2UgCb9XtUy9fyENWKscuuw79mOALa1C9hw2EeW+k2l8ERzcb4Dt4w/PgMSYpU4loA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992093;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=PEoks7z5RxKj2YlMe/uyRrocwPctyzLBRhcARMuuLtw=;
	b=eGYEGPv0rPgeXs5abshQd03kIX2L/BUJUan0Web5HPoDeRQKiX00VsnJv0JlDij+YS59
	 8aU58ygkLtqrQg0eYt3diLDbF9M62TezHfSRHZHSML/3iEfsimRMPyVAb3QtMiBuBw3m3
	 ZisDad3I44uJjYna5/VWBqAXzhysdIEiRvKcg6dwszEZGbQrY7mkJDSIh9wEWA5h2CG27
	 qyrZXWCl5iAEJxUE9fDnjuilD0fT4I229HdP9uvOvdNfNNtW3NKp3sEMA6/dcn4wW1b0j
	 rmJSeoHoh5RlXaEmlJOhVQICqigj1XY28OURBfkfD0DDTzfiLZcCiE6fgIzqsUYFQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=BIvx06OG;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1990606A31A;
	Fri, 11 Dec 2026 12:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1990606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=BIvx06OG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=PEoks7z5RxKj2YlMe/uyRrocwPctyzLBRhcARMuuLtw=; t=1796992092; x=2112352092; 
	b=BIvx06OGnF51LJhJsNHVpzkP/54MDpTJ2FKWFxu0jaW5QGZkqcxj+mwOPJwH5s8KPaO6+aXNmqm
	LBcD5/uqOQqoPccL/zaO1PLznFcEFQCcZ75XO90KdLJzrZzHZsu+UdIKApS2XENSxWnr7HW5Rwpso
	6dy8HJf2w4lcDCn+GbMbfWmWOTltFSC6nE8/HoXpII8zO8GhutICCNFgY0GedJf2klXSLnSu0Nrt4
	dZpEBG6/G4WvfSWMM7NNGfIog38CrumKg79htwR7YtvAS/Uo+nW47IRwXSVEzyi28QyLVbmeAarjq
	BM29ptY6wdzZY63I0njBvwy09we7jJ2oJuXw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzjO-00000004qwG-2LrP;
	Fri, 11 Dec 2026 13:28:10 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 11 Dec 2026 09:27:56 -0300
Subject: [PATCH v10 05/14] futex: Create exit_robust_lists() for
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
Message-Id: <20261211-tonyk-robust_futex-v10-5-b67ace9ff926@igalia.com>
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

Create function exit_robust_lists() to process task's list of robust lists.
This function processes an array of robust list heads and call the
appropriate function to deal with it, according to the pointer size. The
low bit of each entry indicates whether the list is 32-bit. A special
handling is need for the legacy indexes (NATIVE_IDX, COMPAT_IDX): given
that the current syscall accepts unaligned addresses, the kernel can't use
the lower bit to flag a 32-bit entry. Use the indexes to check if they are
a compat entry or not.

As the current syscalls don't use the multi-list array yet, this
introduction is a no-op and futex::robust_lists is empty as of this commit.
No functional change.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 kernel/futex/core.c  | 51 +++++++++++++++++++++++++++++++++++++++++++++++++++
 kernel/futex/futex.h |  6 ++++++
 2 files changed, 57 insertions(+)

diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index bc89474e179e..977f6cbe4ad7 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1482,8 +1482,59 @@ void __futex_fixup_robust_unlock(struct pt_regs *regs, struct futex_unlock_cs_ra
 }
 #endif /* CONFIG_FUTEX_ROBUST_UNLOCK */
 
+static bool robust_list_entry_is_compat(unsigned int idx, uintptr_t entry)
+{
+	switch (idx) {
+	case FUTEX_ROBUST_LIST2_NATIVE_IDX:
+		return false;
+	case FUTEX_ROBUST_LIST2_COMPAT_IDX:
+		return true;
+	default:
+		return !!(entry & FUTEX_ROBUST_LIST2_ENTRY_32BIT);
+	}
+}
+
+static void exit_robust_lists(struct task_struct *tsk)
+{
+	uintptr_t *rl = READ_ONCE(tsk->futex.robust_lists);
+	unsigned int idx;
+
+	if (!rl)
+		return;
+
+	RCU_INIT_POINTER(tsk->futex.robust_lists, NULL);
+
+	for (idx = 0; idx < FUTEX_ROBUST_LIST2_MAX_IDX; idx++) {
+		bool compat = robust_list_entry_is_compat(idx, rl[idx]);
+		uintptr_t entry = READ_ONCE(rl[idx]);
+
+		if (idx > FUTEX_ROBUST_LIST2_COMPAT_IDX)
+			entry &= FUTEX_ROBUST_LIST2_ENTRY_MASK;
+
+		if (!entry)
+			continue;
+
+		if (IS_ENABLED(CONFIG_64BIT) && compat) {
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
+	kvfree_rcu_mightsleep(rl);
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

