Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992109;
	b=vgHxqlbHx5TE2XJ93R1ED0FFD/SIyFza208Rs5l4yWwA9xG478dAxbn9aP15sUfI7HHQ
	 3GT7ce0D3jNnchTr3p8axZP28Iv/1r/HNQf0qS5CqSbvBef/jTZ7/Eiu2JQw3zrEISW8P
	 QxyWDGVhznOziClfhDqDj3rna8q4JgPbJGaHwhLi3zFaoawwHS5LWrhT8ydvZoGVzk/4j
	 gFWiWhDLTXLpJfPjVGJV2rSSn9XUKamBLGNPCefHupSm7mt0lfm4k+brOrXJJR1ME3Txy
	 7yhhNINLcm/y9rm5fvKySPrSEwX24te0eHuM4qbXJqecW5HTkukXd7xHhl9b3+GZ2tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992109;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=sJYXKIurllCs1EW1AY/KjST8dlGXE0yc09wVaLWKyEY=;
	b=HIy21ucOy8EpfjPwvyiE7mL3H+waCKGO7+pAVQFo5aP698NfooEIqdUPRMe08CYaHpjc
	 j+F3NkK1A9H5j7aOaGfLsEvb305lud8AfdUlOApFumc0woN8iSIUCMT1/xofsOYXk1gWV
	 eTNBEQP8QK9fWWU3ncbHrSXzjqhv4N3lrG0Ppt9RFbnr8QvRpq+TJBKFIUJipuSm5ccf5
	 lOx0uLmtd+qGv28OX1NSOdvNMct48Ug4kZGmEb7GedVN0w3xK80e9lsigULHhV1nJfNJ4
	 iqpGSjG/qUE/DKbu2rD/h3ZG7c2kqrrepZlJA8nh41DOMZLNX4okPyPGlCa7OXR1Jlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Bj+6PHLm;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B43E606A325;
	Fri, 11 Dec 2026 12:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B43E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Bj+6PHLm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=sJYXKIurllCs1EW1AY/KjST8dlGXE0yc09wVaLWKyEY=; t=1796992109; x=2112352109; 
	b=Bj+6PHLmAJDlmwkwHLQh2r0IMMpZ02kGxULk4GpVfBbmcfLI+SYTfbrlf4YpKDoMfEhRr5K8D77
	l5VWXf79JAT3hol/eXz45cU1gPGI/7Ly3gvi8ZjqEMCRD2Z3rohksOAHaMgaxeBwFhaTmSMBjOhC/
	u57X/SIRYuBy4ouR7kuneTa8fazWDfxMaUd/+dKyLPx/6wPks+vlweTdjbYxLWOcH23ooV4UcAIs7
	6c46vV5v8yDAwi42hyJ7Po/A3/YLc+CFwl+Y7Y0GgfxKDlbZjChublbXWF/nyQ2Opznc6kP5N/KKR
	kZoKXcnd8uWvNSkgKxL1WgI7p5TPB9MmvkRA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzjf-00000004qwG-1pfv;
	Fri, 11 Dec 2026 13:28:27 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 11 Dec 2026 09:28:00 -0300
Subject: [PATCH v10 09/14] futex: Make futex_task_robust_list() get list by
 index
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
Message-Id: <20261211-tonyk-robust_futex-v10-9-b67ace9ff926@igalia.com>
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

Instead of a boolean compat flag, pass the robust list index directly.
This is in preparation for supporting multiple robust lists per task,
beyond the native/compat pair.

As with exit_robust_lists(), the bit mask only applies to indexes for the
new syscalls. Current syscalls can accept unaligned head addresses so the
bit flag wouldn't work.

No functional changes.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 kernel/futex/syscalls.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
index 4d1a2448ed72..27b8c8720ae1 100644
--- a/kernel/futex/syscalls.c
+++ b/kernel/futex/syscalls.c
@@ -40,15 +40,12 @@ SYSCALL_DEFINE2(set_robust_list, struct robust_list_head __user *, head, size_t,
 	return 0;
 }
 
-static inline void __user *futex_task_robust_list(struct task_struct *p, bool compat)
+static inline void __user *futex_task_robust_list(struct task_struct *p, unsigned int idx)
 {
 	uintptr_t *rl, head = 0;
-	unsigned int idx = FUTEX_ROBUST_LIST2_NATIVE_IDX;
 
-#ifdef CONFIG_COMPAT
-	if (compat)
-		idx = FUTEX_ROBUST_LIST2_COMPAT_IDX;
-#endif
+	if (idx >= FUTEX_ROBUST_LIST2_MAX_IDX)
+		return NULL;
 
 	scoped_guard(rcu) {
 		rl = rcu_dereference(p->futex.robust_lists);
@@ -58,10 +55,13 @@ static inline void __user *futex_task_robust_list(struct task_struct *p, bool co
 		head = READ_ONCE(rl[idx]);
 	}
 
+	if (idx > FUTEX_ROBUST_LIST2_COMPAT_IDX)
+		return (void __user *)((uintptr_t) head & FUTEX_ROBUST_LIST2_ENTRY_MASK);
+
 	return (void __user *)head;
 }
 
-static void __user *futex_get_robust_list_common(int pid, bool compat)
+static void __user *futex_get_robust_list_common(int pid, unsigned int idx)
 {
 	struct task_struct *p = current;
 	void __user *head;
@@ -88,12 +88,12 @@ static void __user *futex_get_robust_list_common(int pid, bool compat)
 	if (!ptrace_may_access(p, PTRACE_MODE_READ_REALCREDS))
 		goto err_unlock;
 
-	head = futex_task_robust_list(p, compat);
+	head = futex_task_robust_list(p, idx);
 
 	up_read(&p->signal->exec_update_lock);
 	put_task_struct(p);
 
-	return head;
+	return (void __user *)head;
 
 err_unlock:
 	up_read(&p->signal->exec_update_lock);
@@ -112,7 +112,9 @@ SYSCALL_DEFINE3(get_robust_list, int, pid,
 		struct robust_list_head __user * __user *, head_ptr,
 		size_t __user *, len_ptr)
 {
-	struct robust_list_head __user *head = futex_get_robust_list_common(pid, false);
+	struct robust_list_head __user *head;
+
+	head = futex_get_robust_list_common(pid, FUTEX_ROBUST_LIST2_NATIVE_IDX);
 
 	if (IS_ERR(head))
 		return PTR_ERR(head);
@@ -550,7 +552,9 @@ COMPAT_SYSCALL_DEFINE3(get_robust_list, int, pid,
 			compat_uptr_t __user *, head_ptr,
 			compat_size_t __user *, len_ptr)
 {
-	struct robust_list_head32 __user *head = futex_get_robust_list_common(pid, true);
+	struct robust_list_head32 __user *head;
+
+	head = futex_get_robust_list_common(pid, FUTEX_ROBUST_LIST2_COMPAT_IDX);
 
 	if (IS_ERR(head))
 		return PTR_ERR(head);

-- 
2.56.1

