Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992106;
	b=decuMy4ESGf2Oth7FkFGCul4lHbmESCDRXmJwlNkG1ig+JAUaof+5TNAqpRXlbpXkoi3
	 cxXT+0xH4JVi8xMfUIW4+H3iOvNUwlFuaA0c4ccjMSfxvjRyya3jrNQqPDi/tEmLJyz7h
	 QiwFPjpkomzMtSUeNug3nxCYrXa8nAeQvtLM2Bco8Hwz8K61ifDNrz+1vxYUTCZq3zc1v
	 TksoFXEmvy55pwdO1CZ69EW3N9AlTJl/manGXn9hDTosXHy3XrU5sg1sh7wq0oLysLKBO
	 vDYab+9oCeu8T1bYzYSY7AveVhWkR53Ks9ClHNu47RIJFk0O5rCsKMMgYuxAaFszpqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992106;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=xOK6e3o3OCZAEpwU5iIjKJE0WF4FDICfYPPNpN7zBNs=;
	b=zQPAXWKgDxh8BfMP4BtpmalfzCsZzIq4VsCxBODRTKSJLNl+rhdBlg3RKmnBOoCppufa
	 zkKUKJF/aUNmpboJ9cK9TlWwReaobj3BVVrYRG8Ngdg+GoW1Imz3dVRXdDW3Bd87dxRwS
	 5eEqnRedMXNEKQkVwJJ6QYwX3uwAKJX6herxw57Hms7QWTDJ94mm90JZkXO93E/I329e/
	 gUI8Dwkg1Ionl3hsvl7zLbrr1UBNJfHH+K50xE6GCUjUeVyCGLNqUsXnbCpAKZXIubCoD
	 0juf1kmO0fmSE5XAOcMP8YDaOdqNhjNjCiDpYykjUyU5/hsLaC+sKMvm4vmZG07KEWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=HVlNeQgP;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAD4606A327;
	Fri, 11 Dec 2026 12:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAD4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=HVlNeQgP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=xOK6e3o3OCZAEpwU5iIjKJE0WF4FDICfYPPNpN7zBNs=; t=1796992105; x=2112352105; 
	b=HVlNeQgPkrrZmP0Yxq+6yBTfWwZaLpa93VWRAOlGzWYNMGPReSjV1xCPDB4plObGV7suCNlN2ZX
	4nJnQ9zPoJqihp/4UqMi5A/dGPRvpgpRYA4otSBPq4JN/JYNHiO3tj5MZoOQRgBAVK9Wjjj14GIYM
	xDzFyCaRkGtzRJMIbPZ5ZujB0GsZNoUgrCrskb8uG4AdH/xhEkfA9FSAyr1gFkraeOR5Czz0cUgL7
	NLMM7p7GSVQKf9R7wKu8L1uUronr8zGdPYKGf1aqFQpfR9ioDRkznA3zYaPZ7d3uGSfa6cFa58fBn
	4UCe+N++04rieJDXoyrLj2BbPCRMNCdlLEqQ==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzjb-00000004qwG-0udw;
	Fri, 11 Dec 2026 13:28:23 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 11 Dec 2026 09:27:59 -0300
Subject: [PATCH v10 08/14] futex: Create set_robust_list2() syscall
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
Message-Id: <20261211-tonyk-robust_futex-v10-8-b67ace9ff926@igalia.com>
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

Emulators (like FEX-Emu, to run x86 apps on top of Aarch64) have two
special needs about robust lists: to be able to register more than one
robust list, one of the app being emulated and one list for the emulator
itself; and to be able to walk 32-bit robust lists on a 64-bit
platform without compat entry points.

The current syscall allows one robust list per task (on x86-64, it
can have two if compat is enabled) and on Aarch64 there's no way to
parse a 32-bit robust list. The current syscall cannot be expanded to
solve both needs due to the lack of `flags` argument, so create a new
syscall, set_robust_list2() with the following signature:

  sys_set_robust_list2(struct robust_list_head __user *head,
		       unsigned int index, unsigned int flags)

The new syscall allows setting multiple lists per task, of 64-bit or
32-bit types. These are the arguments:

 - `*head` is the same structure used in the current syscall.
 - `index` is used to set which index of task array of heads to be changed.
 It should be between zero and the number of elements in the robust list
 array, [0, robust_list2_list_limit).
 - `flags` can be used for special operations:
   - `FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY`: to avoid conflicts between the
   app logic and libc, the kernel provides this special flag to get an
   unused index. `index` must be zero and `head` must point to a valid
   address. The kernel looks for an empty index, sets `head` there and
   returns such index.
   - `FUTEX_ROBUST_LIST2_FLAG_32BIT_ENTRY`: to specify that a given `head`
   is a 32-bit pointer. The kernel will later call the appropriate
   function to walk the list in 64-bit kernels. `head` should point to
   a `struct robust_list_head32`, defined in the uAPI header. This flag is
   refused when used from a compat application or 32-bit kernels.
   - Both flags can be combined and used together.

Kernel is responsible for always providing valid indexes, but userspace is
responsible for managing such indexes afterwards. Userspace can rewrite any
index at any given time. Using `head` as `NULL` to a given index makes it
free to be later returned by the kernel. However, it's invalid to ask for a
new entry while setting `head` as `NULL`.

And those are the error return values:

 - `EINVAL`: for invalid flags, unaligned `head` address, `index` out of
 range, when `head` is NULL or `index` is not zero when using
 `FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY`.
 - `ENOMEM`: the allocation of the array of robust list heads failed.
 - `EFAULT`: `head` address can't be accessed.
 - `ENOSPC`: when `FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY` is used but there's
 no empty index available at the moment.

The array of lists is dynamically allocated on first use, but has a fixed
size determined by the kernel. Userspace should use sysctl interfaces
to gather how many `head` indexes are allocated
(`futex.robust_list2_list_limit`) and how many elements each list can
handle (`futex.robust_list2_elements_per_list`).

8 slots cover the target use case with headroom. However, userspace should
always check this number and not make assumptions.

The first two slots are internally reserved for the kernel, to store the
original syscall robust_list_head's (the native and compat one). Map the
indexes in such a way that userspace can't touch those indexes with the new
syscall and needs to use the original syscalls to manipulate such
addresses.

The array of lists is destroyed only during task exit. There are no
guarantees about the order of the lists.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 include/linux/syscalls.h   |  3 +++
 include/uapi/linux/futex.h |  7 +++++++
 kernel/futex/core.c        | 32 ++++++++++++++++++++++++++++++++
 kernel/futex/futex.h       |  2 ++
 kernel/futex/syscalls.c    | 36 ++++++++++++++++++++++++++++++++++++
 kernel/sys_ni.c            |  1 +
 6 files changed, 81 insertions(+)

diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
index 552d9710a0d5..7aaa28a3a51b 100644
--- a/include/linux/syscalls.h
+++ b/include/linux/syscalls.h
@@ -584,6 +584,9 @@ asmlinkage long sys_get_robust_list(int pid,
 asmlinkage long sys_set_robust_list(struct robust_list_head __user *head,
 				    size_t len);
 
+asmlinkage long sys_set_robust_list2(struct robust_list_head __user *head,
+				     unsigned int index, unsigned int flags);
+
 asmlinkage long sys_futex_waitv(struct futex_waitv __user *waiters,
 				unsigned int nr_futexes, unsigned int flags,
 				struct __kernel_timespec __user *timeout, clockid_t clockid);
diff --git a/include/uapi/linux/futex.h b/include/uapi/linux/futex.h
index 2f97a8bf63f8..4fdc0aaa760b 100644
--- a/include/uapi/linux/futex.h
+++ b/include/uapi/linux/futex.h
@@ -131,6 +131,13 @@ struct futex_waitv {
  * thread exit time.
  */
 
+/*
+ * User flags for set/get_robust_list2() syscalls
+ */
+#define FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY	0x1
+#define FUTEX_ROBUST_LIST2_FLAG_32BIT_ENTRY	0x2
+#define FUTEX_ROBUST_LIST2_FLAGS		0x3
+
 /*
  * Per-lock list entry - embedded in user-space locks, somewhere close
  * to the futex field. (Note: user-space uses a double-linked list to
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index 9ad8229b9f26..c8cb5853bf13 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1140,6 +1140,38 @@ uintptr_t *futex_get_robust_lists(void)
 	return rl;
 }
 
+static unsigned int __futex_robust_list_install(uintptr_t *rl, unsigned int idx, uintptr_t entry)
+{
+	WRITE_ONCE(rl[idx], entry);
+	return idx - FUTEX_ROBUST_LIST2_IDX;
+}
+
+int futex_robust_list_install(uintptr_t entry, unsigned int idx, bool new, bool compat)
+{
+	uintptr_t *rl = futex_get_robust_lists();
+
+	if (!rl)
+		return -ENOMEM;
+
+	if (compat && entry)
+		entry |= FUTEX_ROBUST_LIST2_ENTRY_32BIT;
+
+	if (!new) {
+		if (idx >= FUTEX_ROBUST_LIST2_PER_USER)
+			return -EINVAL;
+
+		return __futex_robust_list_install(rl, idx + FUTEX_ROBUST_LIST2_IDX, entry);
+	}
+
+	/* Search for an empty slot */
+	for (idx = FUTEX_ROBUST_LIST2_IDX; idx < FUTEX_ROBUST_LIST2_MAX_IDX; idx++) {
+		if (!rl[idx])
+			return __futex_robust_list_install(rl, idx, entry);
+	}
+
+	return -ENOSPC;
+}
+
 /*
  * Fetch a robust-list pointer. Bit 0 signals PI futexes:
  */
diff --git a/kernel/futex/futex.h b/kernel/futex/futex.h
index c1da53fd7187..8258d6fda227 100644
--- a/kernel/futex/futex.h
+++ b/kernel/futex/futex.h
@@ -492,4 +492,6 @@ bool futex_robust_list_clear_pending(void __user *pop, unsigned int flags);
 
 uintptr_t *futex_get_robust_lists(void);
 
+int futex_robust_list_install(uintptr_t entry, unsigned int idx, bool new, bool compat);
+
 #endif /* _FUTEX_H */
diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
index 495aad96c97b..4d1a2448ed72 100644
--- a/kernel/futex/syscalls.c
+++ b/kernel/futex/syscalls.c
@@ -122,6 +122,42 @@ SYSCALL_DEFINE3(get_robust_list, int, pid,
 	return put_user(head, head_ptr);
 }
 
+SYSCALL_DEFINE3(set_robust_list2, struct robust_list_head __user *, head,
+		unsigned int, index, unsigned int, flags)
+{
+	size_t align =  __alignof__(*head), head_size = sizeof(*head);
+	bool new = false, compat = in_compat_syscall();
+
+	if (flags & ~FUTEX_ROBUST_LIST2_FLAGS)
+		return -EINVAL;
+
+	if (flags & FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY) {
+		if (index || !head)
+			return -EINVAL;
+		new = true;
+	}
+
+	if (flags & FUTEX_ROBUST_LIST2_FLAG_32BIT_ENTRY) {
+		if (!IS_ENABLED(CONFIG_64BIT) || compat)
+			return -EINVAL;
+
+		compat = true;
+	}
+
+	if (compat) {
+		align = __alignof__(struct robust_list_head32);
+		head_size = sizeof(struct robust_list_head32);
+	}
+
+	if (!IS_ALIGNED((uintptr_t)head, align))
+		return -EINVAL;
+
+	if (head && unlikely(!access_ok(head, head_size)))
+		return -EFAULT;
+
+	return futex_robust_list_install((uintptr_t) head, index, new, compat);
+}
+
 long do_futex(u32 __user *uaddr, int op, u32 val, ktime_t *timeout,
 		u32 __user *uaddr2, u32 val2, u32 val3)
 {
diff --git a/kernel/sys_ni.c b/kernel/sys_ni.c
index c8be0abaa407..fa0b839b1e1c 100644
--- a/kernel/sys_ni.c
+++ b/kernel/sys_ni.c
@@ -82,6 +82,7 @@ COND_SYSCALL(set_robust_list);
 COND_SYSCALL_COMPAT(set_robust_list);
 COND_SYSCALL(get_robust_list);
 COND_SYSCALL_COMPAT(get_robust_list);
+COND_SYSCALL(set_robust_list2);
 COND_SYSCALL(futex_waitv);
 COND_SYSCALL(futex_wake);
 COND_SYSCALL(futex_wait);

-- 
2.56.1

