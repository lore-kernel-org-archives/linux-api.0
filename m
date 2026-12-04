Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400953;
	b=Hn/GShFIQuGorKeF4mg591qFhiC0lWjJq8gWV+HUJ3ZVgHD2r0V1qFf4F0NTyZE8r4Ex
	 55IqkIFwK2gya76sB/2OjXgOV719fmHk6oDzNWXc03PhbRABouXTpBNizHvGRyYpQ8P5t
	 8CAKgl5UPUgtRyvWDiJH6tx4R3NDv60IwqlePldsz0uNR5KKBZZAir25lH8KBDe2pXHAb
	 kdE4I3viPabbJUZjTpeKd3QvfLaz2wOXMvOjX0mbkfP+yGCY1oWTvqYxS1ERqFhf4LPYt
	 zFsGNMzaZnTMDSYnhw3QviTOrCsaZdFlOJyP+HOmk5Ih05bD5QyNcjI2YOQekQsrzzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400953;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=5riYDExMegTH+t0MiAO6CuHqouTs9KiIAmRR9BJcoGQ=;
	b=v6QNKKwgg10PY95hrpkvftpFm3q2UaVykYgmXmM3+JFdD6b024W1qhGVMYlMB6b+td/e
	 scgJ2W2xyy3b2+jLmFJB9+kDYxbtWvczN0vIg3r389cAm7zdXqYDIHj5/kk+mmk8vbAvZ
	 bCwZl7LuV+AcTK3M4Yq4cCTfEO4vwS5BgMWmFBn247oJj2P1RHYAurC9H5AeH39pm5lcD
	 H43CtsX8g4TbH8wGFfh3QR43IhhxSihgutg/FW5QL/z86Qo7D0p4ZYJAt7Xeu6jUXCzZq
	 xE6uGjtwcuDWXL/BiUP2ORB/JVLKEUNLpKnIOvsLigup+LNCkkarqffW1K1qWtnDyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=m0okPQCE;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81B660A2610;
	Fri,  4 Dec 2026 16:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81B660A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=m0okPQCE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=5riYDExMegTH+t0MiAO6CuHqouTs9KiIAmRR9BJcoGQ=; t=1796400952; x=2111760952; 
	b=m0okPQCEinvYbgagwQUgnfPYV0UDp1FVObdikDe5eC8QhK+Z/5+BdC4QjefxQgJ8DNtFF6VOBlz
	sC5EmjTMH4uzHvtkyDoXmG3nCNfyrJI3tRYEGyuyxaBNrz984pMZ+36WuGpYol3gtGRBghBicvKME
	tzLyfw6fiRpFwUWeSDcwsWcY4kwlaA21dVR3/LlL0GmH2f+1P4QJAsDLBm0Y/wuYgmH33CFs98LdE
	RSGFEqg5Ag/BKgFxj+8cQVCJ+iztddpvOaEmjOC4mwXcoh9S0835q3VmheokUfJy3SW19s14UlFbZ
	ouJI3AFN1AD/D3ajtev/78qSk5NyAMn4XmuQ==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xZVws-000000029WT-3HGn;
	Fri, 04 Dec 2026 17:15:50 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 04 Dec 2026 13:15:22 -0300
Subject: [PATCH v9 06/14] futex: Use the multi-robust list infrastructure
 for current syscalls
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
Message-Id: <20261204-tonyk-robust_futex-v9-6-743d68d488b5@igalia.com>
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

Use the multi-robust list infrastructure for the current system calls and
drop robust_list and robust_list32 from struct futex_sched_data, relying
solely on the robust_lists member. Make use of the reserved array positions
for the current system call and the compat entry point.

For the robust_list_clear_pending() functions, walk the array of robust
list heads checking which one, if any, matches the pop address.

Syscall set_robust_list() now can return -ENOMEM in case the allocation
fails.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 include/linux/futex.h       |  4 ----
 include/linux/futex_types.h |  4 ----
 kernel/futex/core.c         | 58 +++++++++++++++++++++++++++++++--------------
 kernel/futex/syscalls.c     | 24 +++++++++++++++----
 4 files changed, 59 insertions(+), 31 deletions(-)

diff --git a/include/linux/futex.h b/include/linux/futex.h
index 0da95f94cfe9..75a83f262d1c 100644
--- a/include/linux/futex.h
+++ b/include/linux/futex.h
@@ -72,10 +72,6 @@ static inline void futex_init_task(struct task_struct *tsk)
 	INIT_LIST_HEAD(&tsk->futex.pi_state_list);
 	tsk->futex.state = FUTEX_STATE_OK;
 	mutex_init(&tsk->futex.exit_mutex);
-	tsk->futex.robust_list = NULL;
-#ifdef CONFIG_COMPAT
-	tsk->futex.robust_list32 = NULL;
-#endif
 	tsk->futex.robust_lists = NULL;
 }
 
diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
index 20123110c80d..a2b4ec0cb125 100644
--- a/include/linux/futex_types.h
+++ b/include/linux/futex_types.h
@@ -21,10 +21,6 @@ struct robust_list_head;
  * @state:		Futex handling state to handle exit races correctly
  */
 struct futex_sched_data {
-	struct robust_list_head __user		*robust_list;
-#ifdef CONFIG_COMPAT
-	struct robust_list_head32 __user *robust_list32;
-#endif
 	uintptr_t				*robust_lists;
 	struct list_head			pi_state_list;
 	struct futex_pi_state			*pi_state_cache;
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index d15906f3c80c..a0a391330408 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1223,7 +1223,8 @@ static void exit_robust_list(struct task_struct *curr,
 
 static bool robust_list_clear_pending(unsigned long __user *pop)
 {
-	struct robust_list_head __user *head = current->futex.robust_list;
+	uintptr_t *rl = current->futex.robust_lists;
+	unsigned int i;
 
 	if (!put_user(0UL, pop))
 		return true;
@@ -1237,8 +1238,24 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
 	 * task exits.  Better a few stale futexes than corrupted memory. But
 	 * that's mostly an academic exercise.
 	 */
-	if (pop == (unsigned long __user *)&head->list_op_pending)
-		current->futex.robust_list = NULL;
+	if (!rl)
+		return false;
+
+	for (i = 0; i < FUTEX_ROBUST_LIST2_MAX_IDX; i++) {
+		struct robust_list_head __user *head;
+
+		if (!rl[i] || rl[i] & FUTEX_ROBUST_LIST2_ENTRY_32BIT)
+			continue;
+
+		head = (struct robust_list_head __user *)
+		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
+
+		if (pop == (unsigned long __user *)&head->list_op_pending) {
+			rl[i] = (uintptr_t) NULL;
+			break;
+		}
+	}
+
 	return false;
 }
 
@@ -1342,14 +1359,31 @@ static void exit_robust_list32(struct task_struct *curr,
 
 static bool robust_list_clear_pending32(u32 __user *pop)
 {
-	struct robust_list_head32 __user *head = current->futex.robust_list32;
+	uintptr_t *rl = current->futex.robust_lists;
+	unsigned int i;
 
 	if (!put_user(0U, pop))
 		return true;
 
 	/* See comment in robust_list_clear_pending(). */
-	if (pop == &head->list_op_pending)
-		current->futex.robust_list32 = NULL;
+	if (!rl)
+		return false;
+
+	for (i = 0; i < FUTEX_ROBUST_LIST2_MAX_IDX; i++) {
+		struct robust_list_head32 __user *head;
+
+		if (!rl[i] || !(rl[i] & FUTEX_ROBUST_LIST2_ENTRY_32BIT))
+			continue;
+
+		head = (struct robust_list_head32 __user *)
+		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
+
+		if (pop == (unsigned __user *)&head->list_op_pending) {
+			rl[i] = (uintptr_t) NULL;
+			break;
+		}
+	}
+
 	return false;
 }
 #else
@@ -1514,18 +1548,6 @@ static void futex_cleanup(struct task_struct *tsk)
 	if (unlikely(tsk->futex.robust_lists))
 		exit_robust_lists(tsk);
 
-	if (unlikely(tsk->futex.robust_list)) {
-		exit_robust_list(tsk, tsk->futex.robust_list);
-		tsk->futex.robust_list = NULL;
-	}
-
-#ifdef CONFIG_64BIT
-	if (unlikely(tsk->futex.robust_list32)) {
-		exit_robust_list32(tsk, tsk->futex.robust_list32);
-		tsk->futex.robust_list32 = NULL;
-	}
-#endif
-
 	if (unlikely(!list_empty(&tsk->futex.pi_state_list)))
 		exit_pi_state_list(tsk);
 }
diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
index 4a45bace75fc..8e7aec8fe03b 100644
--- a/kernel/futex/syscalls.c
+++ b/kernel/futex/syscalls.c
@@ -27,21 +27,31 @@
  */
 SYSCALL_DEFINE2(set_robust_list, struct robust_list_head __user *, head, size_t, len)
 {
+	uintptr_t *rl = futex_get_robust_lists();
+
 	/* The kernel knows only one size for now. */
 	if (unlikely(len != sizeof(*head)))
 		return -EINVAL;
 
-	current->futex.robust_list = head;
+	if (!rl)
+		return -ENOMEM;
+
+	rl[FUTEX_ROBUST_LIST2_NATIVE_IDX] = (uintptr_t)head;
 	return 0;
 }
 
 static inline void __user *futex_task_robust_list(struct task_struct *p, bool compat)
 {
+	uintptr_t *rl = p->futex.robust_lists;
+
+	if (!rl)
+		return NULL;
+
 #ifdef CONFIG_COMPAT
 	if (compat)
-		return p->futex.robust_list32;
+		return (void __user *)rl[FUTEX_ROBUST_LIST2_COMPAT_IDX];
 #endif
-	return p->futex.robust_list;
+	return (void __user *)rl[FUTEX_ROBUST_LIST2_NATIVE_IDX];
 }
 
 static void __user *futex_get_robust_list_common(int pid, bool compat)
@@ -76,7 +86,7 @@ static void __user *futex_get_robust_list_common(int pid, bool compat)
 	up_read(&p->signal->exec_update_lock);
 	put_task_struct(p);
 
-	return head;
+	return (void __user *)((uintptr_t) head & FUTEX_ROBUST_LIST2_ENTRY_MASK);
 
 err_unlock:
 	up_read(&p->signal->exec_update_lock);
@@ -481,11 +491,15 @@ SYSCALL_DEFINE4(futex_requeue,
 COMPAT_SYSCALL_DEFINE2(set_robust_list, struct robust_list_head32 __user *, head,
 		       compat_size_t, len)
 {
+	uintptr_t *rl = futex_get_robust_lists();
+
 	if (unlikely(len != sizeof(*head)))
 		return -EINVAL;
 
-	current->futex.robust_list32 = head;
+	if (!rl)
+		return -ENOMEM;
 
+	rl[FUTEX_ROBUST_LIST2_COMPAT_IDX] = (uintptr_t)head | FUTEX_ROBUST_LIST2_ENTRY_32BIT;
 	return 0;
 }
 

-- 
2.56.1

