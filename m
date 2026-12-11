Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992114;
	b=u7kob5vHcBCN+5LVraGcIRPUJAxdwuu74zTgH9wN0fWJtnhci4gZhU2g/MsRat0bU/4U
	 l3jO+bym+mCApTGnPhfRBpKl4Noc++D3G1Q5jbnYrJWgWmecunpmLHvohw+/aUFVSXJ4J
	 JbPjl+SeecgBW/99ksK1m3cwan172GTaZu2pnTlyw8jT0aYOyd6Kp6QSKjtv251v5Rljf
	 Vh1wm9lt1cReRxXbutMEF7y3FCMgmjb/+XDNFX4S91PGI9uruHLq8rYaG/4kgQm/yamVA
	 1JG0oD9X3NKxBasmQqfii5LXW0AmhPVwcGs/mX9EisfZ6iTooKsBDjJXfgYIEjqeSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992114;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=yX8lHXP/Y7hqaxmKmY5LAuZZXU6eccwwkqmkiAWhsoQ=;
	b=WreFZ2aXir9V2G6Dk3D4CFzctX8EbzCQRTaqc9RZYSW98l/jexLSHV/nkHihDzDYR0Nn
	 LLValVgzEnU/u+YhCBoquUh27ljvobAFX4gOAzrVZPcqbYl1YzYDJ+FBAlb+jyWVH3mQo
	 /NcPDP3EcMzCpMO/mkaGOjNAeTbXHiym3mwvWMH3dOHQKOlyUlAPEZ+hs97H72COyB75n
	 zkuLcSDSE4w/QiHeZebNUDL26P5VZ/RdG+OTNzmV2sXjcUs+gIAe7zx/keA5QwDu2LYut
	 isAkjA9YiEcBxD/dOs94F7aY03GXYsD+Phpo7gR7/gjgHZ4yrCrJ4xdOdDNMZVddzAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=VCkJNfq6;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD724606A325;
	Fri, 11 Dec 2026 12:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD724606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=VCkJNfq6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=yX8lHXP/Y7hqaxmKmY5LAuZZXU6eccwwkqmkiAWhsoQ=; t=1796992113; x=2112352113; 
	b=VCkJNfq6JfHG7G+aASt5o00uChuIImLfbOpP+V3Xva8EXuianggxq2jVzRs9NIDe7VG9lUnGiK6
	hGb/6+Wrxqan3En1iKEJ9sdLakhFtG9OxpqhZrTwVCh4Pyowzz7uVJ1RxhM4/LU2EFXiYq7hb3FPh
	ld8swjktVX7K016TsofK45ILQwWOSun+MZh45ug3WAu6eSO5/q4YAiznUfnGQBVhMb7O8z/gvRo3+
	84XpWOYC/wkEcGE4EfZsRNhNnjHQGViFK7qLobUb8KeX4qSM7VyE52kEXsC0RKxAhtfJ+AdDujKMY
	coXL+1BdafNs9hHNgdzh3p/7vYxo5BA/F1VA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzjj-00000004qwG-2khB;
	Fri, 11 Dec 2026 13:28:31 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 11 Dec 2026 09:28:01 -0300
Subject: [PATCH v10 10/14] futex: Create get_robust_list2() syscall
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
Message-Id: <20261211-tonyk-robust_futex-v10-10-b67ace9ff926@igalia.com>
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

As in the original robust list interface, to pair with set_robust_list2(),
create a get_robust_list2() syscall with the following signature:

  get_robust_list2(int pid, void __user **head_ptr, unsigned int index,
		   unsigned int flags)

  - `pid` selects which task's list should be returned. If is 0, it gets
     the list of the calling task.
  - `index` is the index of the list to get.
  - `flags` must be 0, reserved for future extensions.

Return value is 0 when the operations succeeds, returns and error
otherwise.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 include/linux/syscalls.h |  2 ++
 kernel/futex/syscalls.c  | 18 ++++++++++++++++++
 kernel/sys_ni.c          |  1 +
 3 files changed, 21 insertions(+)

diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
index 7aaa28a3a51b..cea238dce27d 100644
--- a/include/linux/syscalls.h
+++ b/include/linux/syscalls.h
@@ -584,6 +584,8 @@ asmlinkage long sys_get_robust_list(int pid,
 asmlinkage long sys_set_robust_list(struct robust_list_head __user *head,
 				    size_t len);
 
+asmlinkage long sys_get_robust_list2(int pid, void __user * __user *head_ptr,
+				     unsigned int index, unsigned int flags);
 asmlinkage long sys_set_robust_list2(struct robust_list_head __user *head,
 				     unsigned int index, unsigned int flags);
 
diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
index 27b8c8720ae1..b4a7cda94e84 100644
--- a/kernel/futex/syscalls.c
+++ b/kernel/futex/syscalls.c
@@ -160,6 +160,24 @@ SYSCALL_DEFINE3(set_robust_list2, struct robust_list_head __user *, head,
 	return futex_robust_list_install((uintptr_t) head, index, new, compat);
 }
 
+SYSCALL_DEFINE4(get_robust_list2, int, pid, void __user * __user *, head_ptr,
+		unsigned int, index, unsigned int, flags)
+{
+	struct robust_list_head __user *head;
+
+	if (flags || index >= FUTEX_ROBUST_LIST2_PER_USER)
+		return -EINVAL;
+
+	head = futex_get_robust_list_common(pid, index + FUTEX_ROBUST_LIST2_IDX);
+
+	if (IS_ERR(head))
+		return PTR_ERR(head);
+
+	if (in_compat_syscall())
+		return put_user(ptr_to_compat(head), (u32 __user *)head_ptr);
+	return put_user(head, head_ptr);
+}
+
 long do_futex(u32 __user *uaddr, int op, u32 val, ktime_t *timeout,
 		u32 __user *uaddr2, u32 val2, u32 val3)
 {
diff --git a/kernel/sys_ni.c b/kernel/sys_ni.c
index fa0b839b1e1c..a93add613cd3 100644
--- a/kernel/sys_ni.c
+++ b/kernel/sys_ni.c
@@ -83,6 +83,7 @@ COND_SYSCALL_COMPAT(set_robust_list);
 COND_SYSCALL(get_robust_list);
 COND_SYSCALL_COMPAT(get_robust_list);
 COND_SYSCALL(set_robust_list2);
+COND_SYSCALL(get_robust_list2);
 COND_SYSCALL(futex_waitv);
 COND_SYSCALL(futex_wake);
 COND_SYSCALL(futex_wait);

-- 
2.56.1

