Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400964;
	b=q2SZ//2pm8Gkuxc1/aIa/GYqD16mhaS7vUJZ5+nEn0SYWC01qp4QUQPIoE734sEzTb8m
	 Emc2Q0jZGV03m8WNffaylFzFA+OblQqL6+dH78Ruz/rI+EGZe+0YHFyIXfOfblkmOrbEh
	 jj0pYoPbrGSvt6YagCCAjE/8UfCGDWxWb+k1eUA714+5w8pRSjhCFzNockbeyz4VYqKQo
	 3W4PVJvztxM10sT1gf3QoY5OgXi0dB03x65OkZXFScK/763CnZVjjNh7r7j50XAMxohJf
	 0PhmigCrCZMlumXEP+IYJuDf2nqMDFqBGhMcHViXMx+SSmAY73r3R7a3vQntEXbpEAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400964;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Uw9/xvX6NRkiAsGItdpQcK2QZOXGZCGlsQlbvZ7e4hw=;
	b=wLn6It59AthzLUlwmadGIWa2PQh0KWjMLoG53pBIkphZ+7fuhed7ukFCTe9KOc888wfA
	 QkHMvyMl1vDMOHD9KjpxqMeZL8qNl6u+HcXO0KmMtEQtzlKvipzC7f460mrwHsbKHHx15
	 asxzgb7CsMwf1S05FRsbisn0W4RKuxs2Wpbdowm/FdpOqDh3CYEcF87dFxDnzfaivOj8e
	 kkhFiXODnG1ZDGFeIgQNX8vvdzGd96JITCrAK/9Iy6sFf5qHP+BKAezTn7JpJuiRdU52t
	 VUFS7JJ75fEpDmS9cR2vKI9rFqLND/IHfMH/qzRdk7Zl76BpR7InG3+uxoEf9D+9gxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=e19HPcDp;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86615606A322;
	Fri,  4 Dec 2026 16:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86615606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=e19HPcDp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=Uw9/xvX6NRkiAsGItdpQcK2QZOXGZCGlsQlbvZ7e4hw=; t=1796400964; x=2111760964; 
	b=e19HPcDpQ7xRP0Cv+MyFfqas39Tthq+i7ouvzcHh/bOkgmjDWL0q4dqb78YB5razdnqEbX/VnGa
	bhVL9hsUNcI2zN2g4W6hJVwSEJaNYy5xBF1FKLSOgATmiG8WrpowremwgEKoHUe7hOaMURURzAp94
	TPpFyv9RY2g9S9XtndmV96RauhSR4SM+3KRBCuEyxJDl8dPrA1rR01aTUI5KjNBwtDsrBJVRzDGLt
	PHQEmFepn6ojlEAZRBsOEaRWmSDe3zNvSvHBBjGBWD+pLOhFsTDmZ3wcPIdZx+JTeoIeEEvQOm6+a
	Jrp2sdoKzUBRbtDqOKR4F5AlhtWdXBfjOLig==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xZVx4-000000029WT-2YIw;
	Fri, 04 Dec 2026 17:16:02 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 04 Dec 2026 13:15:25 -0300
Subject: [PATCH v9 09/14] futex: Make futex_task_robust_list() get list by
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
Message-Id: <20261204-tonyk-robust_futex-v9-9-743d68d488b5@igalia.com>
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

Instead of a boolean compat flag, pass the robust list index directly.
This is in preparation for supporting multiple robust lists per task,
beyond the native/compat pair.

No functional changes.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 kernel/futex/syscalls.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
index af75ffb70956..29be7d88c8f7 100644
--- a/kernel/futex/syscalls.c
+++ b/kernel/futex/syscalls.c
@@ -40,21 +40,17 @@ SYSCALL_DEFINE2(set_robust_list, struct robust_list_head __user *, head, size_t,
 	return 0;
 }
 
-static inline void __user *futex_task_robust_list(struct task_struct *p, bool compat)
+static inline void __user *futex_task_robust_list(struct task_struct *p, unsigned int idx)
 {
 	uintptr_t *rl = p->futex.robust_lists;
 
-	if (!rl)
+	if (!rl || idx >= FUTEX_ROBUST_LIST2_MAX_IDX)
 		return NULL;
 
-#ifdef CONFIG_COMPAT
-	if (compat)
-		return (void __user *)rl[FUTEX_ROBUST_LIST2_COMPAT_IDX];
-#endif
-	return (void __user *)rl[FUTEX_ROBUST_LIST2_NATIVE_IDX];
+	return (void __user *)(rl[idx] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
 }
 
-static void __user *futex_get_robust_list_common(int pid, bool compat)
+static void __user *futex_get_robust_list_common(int pid, unsigned int idx)
 {
 	struct task_struct *p = current;
 	void __user *head;
@@ -81,12 +77,12 @@ static void __user *futex_get_robust_list_common(int pid, bool compat)
 	if (!ptrace_may_access(p, PTRACE_MODE_READ_REALCREDS))
 		goto err_unlock;
 
-	head = futex_task_robust_list(p, compat);
+	head = futex_task_robust_list(p, idx);
 
 	up_read(&p->signal->exec_update_lock);
 	put_task_struct(p);
 
-	return (void __user *)((uintptr_t) head & FUTEX_ROBUST_LIST2_ENTRY_MASK);
+	return (void __user *)head;
 
 err_unlock:
 	up_read(&p->signal->exec_update_lock);
@@ -105,7 +101,9 @@ SYSCALL_DEFINE3(get_robust_list, int, pid,
 		struct robust_list_head __user * __user *, head_ptr,
 		size_t __user *, len_ptr)
 {
-	struct robust_list_head __user *head = futex_get_robust_list_common(pid, false);
+	struct robust_list_head __user *head;
+
+	head = futex_get_robust_list_common(pid, FUTEX_ROBUST_LIST2_NATIVE_IDX);
 
 	if (IS_ERR(head))
 		return PTR_ERR(head);
@@ -537,7 +535,9 @@ COMPAT_SYSCALL_DEFINE3(get_robust_list, int, pid,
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

