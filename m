Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400945;
	b=yv6aMpOtXIQQI9kjMf9Rv/aiJFf4gSWCWDGRuwZRQtlKBT3KTvTbNRm1cmyCOGoIGTG4
	 /E9ygrQTzSdcbEq4r9F3Xls5MnMu+zRVYNb59FqwkeKAtDDCtJiX/mYRM9M3YTgj5c3Ar
	 ksI4+OQw13BZTisn6C19gjtCN1+2U8BLYNS0UFcodj+0HtCF2xR1xnuMzebH+dljtnGs/
	 wJM3zTI3wiaLZojnZL+/cQ6x1WSerOBMtrp3xx2eS2FJu2swlD3ZU1E7R/PEpgtgg9rKX
	 2qEXW42dQIq+HW/mN2px9Jxhdc3zAv1+t38NoaWV+hVHx/i+w85iMM8SAvTeXBDp9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400945;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=xp5AFuvXg1sjsh4u8BlP7M2L96lah7F3TCeSqMb7FlU=;
	b=ZQs1EO5dcdse31V0af5dN2IwNcC4p0ulNjUteKdY6PcPVhzqrg+1qARJiQC+WRPmgMkH
	 TnF8s032osTmns1bW8luxZvyh/T5YEGIdxyhW/Pq6Wxb18kCFmvr856uL+Z52I8X5Rr6r
	 CeXgyrXQSx4JQL2qUjF26/I/XkTiixepr74FsYZfgQTWEuqivahGz6lalH9kDcN6cjX+C
	 Nza5796u9c63xIp6xM1YuVzrXekStNC10oEAtE572zszFM+BGBSHBOvYT7WdKF1zzFvF+
	 C50i2xrrNDaSr1gj3KAFDp3ysvMvYvjkHtTs9Mo9/vJ5cngnHcowxHSBVkZunmC61Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=oNw1nFRy;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB19D606A69B;
	Fri,  4 Dec 2026 16:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB19D606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=oNw1nFRy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=xp5AFuvXg1sjsh4u8BlP7M2L96lah7F3TCeSqMb7FlU=; t=1796400944; x=2111760944; 
	b=oNw1nFRyfFrpXaIOBO9m1PFxvf1Z2Oy4S7/u8atRFsiSAbFxNDRaWAPfHTIHhNB0olTzm4km1zi
	+HBpLBKQQUsgl/S/9nh0SZyePoG/uNI3zyNKDhUnabIDeTk7JI5noiC5p7vbG7FbJvN2mKVGY1Fsq
	ru3+jipouBzWRz5+pJ/+9jILxri/b3A3UZm1m0nlvqrpRC0bQvxfNWHCmRjc7gS5G3aFmSSPzNBE9
	T7u6j9o2C5WaRVuq6T8Y0woxmN9KaWOkogpVNb5sWW1+O5W/hUB6zZP2UjkLJia/+2WkfdhTlC27h
	zHXcahSWJ93fxzvy4ArJ1XafVqdihR8uHpYQ==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xZVwk-000000029WT-3m2Z;
	Fri, 04 Dec 2026 17:15:43 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 04 Dec 2026 13:15:20 -0300
Subject: [PATCH v9 04/14] futex: Introduce futex_get_robust_lists() and
 futex_sched_data::robust_lists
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
Message-Id: <20261204-tonyk-robust_futex-v9-4-743d68d488b5@igalia.com>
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

Add a new field robust_lists to struct futex_sched_data. This field stores
a pointer to an array of robust list head pointers, to support multi-lists
per task.

Create futex_get_robust_lists() to get the robust_lists pointer. If the
list is not yet allocated, try to allocate it. The caller is responsible
for checking if the allocation failed and if it's a NULL pointer.
Allocation is race free giving that this is a per-task data, allocated from
syscall context.

futex_sched_data::robust_lists has two reserved indexes:
`FUTEX_ROBUST_LIST2_NATIVE_IDX` to store the robust list head pointer for
the current syscall set_robust_list() and `FUTEX_ROBUST_LIST2_COMPAT_IDX`
for the compat entry point head pointer. Those elements will be used to
replace futex_sched_data::{robust_list, robust_list32}.

futex_sched_data::robust_lists will be freed in a following commit.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 include/linux/futex.h       |  1 +
 include/linux/futex_types.h |  2 ++
 kernel/futex/core.c         | 12 ++++++++++++
 kernel/futex/futex.h        |  8 ++++++++
 4 files changed, 23 insertions(+)

diff --git a/include/linux/futex.h b/include/linux/futex.h
index 93316876a4ee..0da95f94cfe9 100644
--- a/include/linux/futex.h
+++ b/include/linux/futex.h
@@ -76,6 +76,7 @@ static inline void futex_init_task(struct task_struct *tsk)
 #ifdef CONFIG_COMPAT
 	tsk->futex.robust_list32 = NULL;
 #endif
+	tsk->futex.robust_lists = NULL;
 }
 
 void futex_exit_recursive(struct task_struct *tsk);
diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
index f58616d7e20b..20123110c80d 100644
--- a/include/linux/futex_types.h
+++ b/include/linux/futex_types.h
@@ -14,6 +14,7 @@ struct robust_list_head;
  * struct futex_sched_data - Futex related per task data
  * @robust_list:	User space registered robust list pointer
  * @robust_list32:	User space registered robust list pointer for compat tasks
+ * @robust_lists:	List of robust lists heads
  * @pi_state_list:	List head for Priority Inheritance (PI) state management
  * @pi_state_cache:	Pointer to cache one PI state object per task
  * @exit_mutex:		Mutex for serializing exit
@@ -24,6 +25,7 @@ struct futex_sched_data {
 #ifdef CONFIG_COMPAT
 	struct robust_list_head32 __user *robust_list32;
 #endif
+	uintptr_t				*robust_lists;
 	struct list_head			pi_state_list;
 	struct futex_pi_state			*pi_state_cache;
 	struct mutex				exit_mutex;
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index bcfa59168911..dc5b6379060e 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1124,6 +1124,18 @@ static int handle_futex_death(u32 __user *uaddr, struct task_struct *curr,
 	return 0;
 }
 
+uintptr_t *futex_get_robust_lists(void)
+{
+	uintptr_t *rl = current->futex.robust_lists;
+
+	if (!rl) {
+		rl = kcalloc(FUTEX_ROBUST_LIST2_MAX_IDX, sizeof(*rl), GFP_KERNEL);
+		current->futex.robust_lists = rl;
+	}
+
+	return rl;
+}
+
 /*
  * Fetch a robust-list pointer. Bit 0 signals PI futexes:
  */
diff --git a/kernel/futex/futex.h b/kernel/futex/futex.h
index f00f0863ed44..bd552a1ce5f6 100644
--- a/kernel/futex/futex.h
+++ b/kernel/futex/futex.h
@@ -43,6 +43,12 @@
 #define FLAGS_ROBUST_UNLOCK	0x0400
 #define FLAGS_ROBUST_LIST32	0x0800
 
+#define FUTEX_ROBUST_LIST2_NATIVE_IDX	0
+#define FUTEX_ROBUST_LIST2_COMPAT_IDX	1
+#define FUTEX_ROBUST_LIST2_IDX		2
+#define FUTEX_ROBUST_LIST2_PER_USER	8
+#define FUTEX_ROBUST_LIST2_MAX_IDX	(FUTEX_ROBUST_LIST2_IDX + FUTEX_ROBUST_LIST2_PER_USER)
+
 /* FUTEX_ to FLAGS_ */
 static inline unsigned int futex_to_flags(unsigned int op)
 {
@@ -478,4 +484,6 @@ extern int futex_lock_pi(u32 __user *uaddr, unsigned int flags, ktime_t *time, i
 
 bool futex_robust_list_clear_pending(void __user *pop, unsigned int flags);
 
+uintptr_t *futex_get_robust_lists(void);
+
 #endif /* _FUTEX_H */

-- 
2.56.1

