Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992097;
	b=08fXEQ2Dhk1t4IMkvbNDqepkoMcVa//lboKgUD2kYcPfuodtzoX/ntQv13teZNq53TA1
	 XQQGGAtV5fm+gUTJE3YGwl8UNE497RhR/kjZUGTCwSlLswehX3Kpn0hTvg2S9GeuXMUtz
	 ZDfnm7YN4zK9Rujesxs3ZHhVyoTGpDGFKipu0feFvNz49oVIqoSHVE5lpFqyApVrWpB5X
	 yfw72n9WOcxi1e9b1q/I07VwGOsPsY67onBWw2mXJE0DAkQCHO9/IBitykLgqnY/YWUMd
	 9h4I8aVMPshNe6X+dg9gLrYOX57uODtdrx/7Xu16grLcOV3inPSXrqo1ozdLj/wLsqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992097;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=dMjkoryI2Xo2G94yTNGFBCzTWk6nalgtOm9ar1hAOfU=;
	b=UDOvpyw5fRiVKCwjajeyqxq2jssX13Nf7FvXRtZ69p1yyN/iek+hzk4qa4NvrmSlFzM1
	 JpXot9or1CeZScYmrCfRye/M4hHRijttyg25eq0qKdj++i9xdmwQsJ4UTVY9k8dFEDsq+
	 hFW2ZwbSFOT+up52v0G1rvIxxsnmVDHl1gvdtKD4F74w2MFY3sIaeDKFxUEMur/hMm8hY
	 dgPO1xHyMeQZJnj9r42Tp5LA3hjvt2Q0O4IBKplQIOlsiY9pP81Lyxjg0VXQn+7bqmkE/
	 JjzG2aS747l1vXtsbEGT7CY7wjPk0taLLp1bIP/5jb0SCpXY6wVd/1YO92w7aMQWlUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=S2ebzrDq;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6878606A31D;
	Fri, 11 Dec 2026 12:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6878606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=S2ebzrDq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=dMjkoryI2Xo2G94yTNGFBCzTWk6nalgtOm9ar1hAOfU=; t=1796992096; x=2112352096; 
	b=S2ebzrDqmY8zRXBKK3l4XqnPpt3WA7OjvonFjxKbO4rQD8XRJPgc/bHgdl8B9UC2B2B/M+BpH+S
	njKPada8lLOUKjNzpuj2cd/zyMpK2jfZNtm4kBdihyN3Ts+FHqdzsfmpfZ7a7tWDJIli8BT+UZAEV
	ekfQbyvJNNKW6iBixc6avDmfKeeYk9reDFBVJBhWqcX0W/eIn6tEGxWH4q8rRDuMFJpqzu2Wz+YEW
	Ec4ISnDebhs3dl1p7JraGLy1Yhq7siIVjfVwI/Swcr96imXtgRGeJA+OlGPxLA3Yu5IZL82Wm5N3y
	YThIitB4+T5mv+tFYMtVMiCs2RszESJgr04A==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzjS-00000004qwG-3GZG;
	Fri, 11 Dec 2026 13:28:14 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 11 Dec 2026 09:27:57 -0300
Subject: [PATCH v10 06/14] futex: Use the multi-robust list infrastructure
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
Message-Id: <20261211-tonyk-robust_futex-v10-6-b67ace9ff926@igalia.com>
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
 include/linux/futex_types.h |  6 -----
 kernel/futex/core.c         | 58 +++++++++++++++++++++++++++++++--------------
 kernel/futex/syscalls.c     | 29 +++++++++++++++++++----
 3 files changed, 65 insertions(+), 28 deletions(-)

diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
index 3584c59849eb..760fc4e7b717 100644
--- a/include/linux/futex_types.h
+++ b/include/linux/futex_types.h
@@ -12,8 +12,6 @@ struct robust_list_head;
 
 /**
  * struct futex_sched_data - Futex related per task data
- * @robust_list:	User space registered robust list pointer
- * @robust_list32:	User space registered robust list pointer for compat tasks
  * @robust_lists:	List of robust lists heads
  * @pi_state_list:	List head for Priority Inheritance (PI) state management
  * @pi_state_cache:	Pointer to cache one PI state object per task
@@ -21,10 +19,6 @@ struct robust_list_head;
  * @state:		Futex handling state to handle exit races correctly
  */
 struct futex_sched_data {
-	struct robust_list_head __user		*robust_list;
-#ifdef CONFIG_64BIT
-	struct robust_list_head32 __user *robust_list32;
-#endif
 	uintptr_t __rcu				*robust_lists;
 	struct list_head			pi_state_list;
 	struct futex_pi_state			*pi_state_cache;
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index 977f6cbe4ad7..11039baa838b 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1226,7 +1226,8 @@ static void exit_robust_list(struct task_struct *curr,
 
 static bool robust_list_clear_pending(unsigned long __user *pop)
 {
-	struct robust_list_head __user *head = current->futex.robust_list;
+	uintptr_t *rl = current->futex.robust_lists;
+	unsigned int i;
 
 	if (!put_user(0UL, pop))
 		return true;
@@ -1240,8 +1241,24 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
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
+			WRITE_ONCE(rl[i], (uintptr_t) NULL);
+			break;
+		}
+	}
+
 	return false;
 }
 
@@ -1345,14 +1362,31 @@ static void exit_robust_list32(struct task_struct *curr,
 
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
+			WRITE_ONCE(rl[i], (uintptr_t) NULL);
+			break;
+		}
+	}
+
 	return false;
 }
 #else
@@ -1535,18 +1569,6 @@ static void futex_cleanup(struct task_struct *tsk)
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
index 4a45bace75fc..495aad96c97b 100644
--- a/kernel/futex/syscalls.c
+++ b/kernel/futex/syscalls.c
@@ -27,21 +27,38 @@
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
+	WRITE_ONCE(rl[FUTEX_ROBUST_LIST2_NATIVE_IDX], (uintptr_t)head);
 	return 0;
 }
 
 static inline void __user *futex_task_robust_list(struct task_struct *p, bool compat)
 {
+	uintptr_t *rl, head = 0;
+	unsigned int idx = FUTEX_ROBUST_LIST2_NATIVE_IDX;
+
 #ifdef CONFIG_COMPAT
 	if (compat)
-		return p->futex.robust_list32;
+		idx = FUTEX_ROBUST_LIST2_COMPAT_IDX;
 #endif
-	return p->futex.robust_list;
+
+	scoped_guard(rcu) {
+		rl = rcu_dereference(p->futex.robust_lists);
+		if (!rl)
+			return NULL;
+
+		head = READ_ONCE(rl[idx]);
+	}
+
+	return (void __user *)head;
 }
 
 static void __user *futex_get_robust_list_common(int pid, bool compat)
@@ -481,11 +498,15 @@ SYSCALL_DEFINE4(futex_requeue,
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
 
+	WRITE_ONCE(rl[FUTEX_ROBUST_LIST2_COMPAT_IDX], (uintptr_t)head);
 	return 0;
 }
 

-- 
2.56.1

