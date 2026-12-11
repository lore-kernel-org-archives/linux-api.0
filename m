Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992088;
	b=GcIiCS2cw59HdkxIHu+H/ZQctx0POgg/Ol8zyDsmZX7UHNsSTkSFqjhYMujkuxwUSVqm
	 8FfWLBotxhmj45EOlSh1XfuZ4lrmYb+jz2k2NNIiZTHur5Kcw/h4BCYvBR8krGi5M/pPT
	 5Y1zJ4mmhm4z6JTFGmH+HsVQk3bBciepWeiB9O3mKNiZjlHb29TXKTY4Ai1E//gmoiDQq
	 dRLdpOvy3/NTHhD6utAE+pvoT64VXS6512BPZHOt/d+0oPwHjNGDTyRtgSl/Dg+pSEuBN
	 AdHtizuWD53Q/XehlBSe9NMsCPPl94SEjbfquTt2SKCopQryu3+Mkay2mGjpGxCy+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992088;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=hx2TibRHzQDlPF7sMl/S2+U77Y7X+/EX8aOYuWuakNY=;
	b=5V/xEqnUFNaN/jp2c78yoJuFakPsk5Iip+TuMzpsVNnaC8LIp14S5ohd5FR+C7/4u37h
	 CFvm6EJatfLHXvnLA5/qhBXGu605fxrdKOK3Bmj9sNUd2snv4dXo4P8bZsPAO5l3FtLUH
	 KWyWBx8VBvVI/WwS7tYBCx5K1iNu5qhoNY1SlHH4v6un0ymIcpJ5F+minuRqDO1pH5jCK
	 up8xSlF6r+R5X2wwZ9ZjtUng0ZjJOwGV0YcyWIJhF0BvTilwWU0qdBovEnXcy/ItNmCRx
	 43Lvybp9ioCQSI3spwz+k+lAGaL4lzJcC8NQ28po0OBkHOcM3m41lFt6RcICTPek9CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=LL3csacy;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74142606A33C;
	Fri, 11 Dec 2026 12:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74142606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=LL3csacy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=hx2TibRHzQDlPF7sMl/S2+U77Y7X+/EX8aOYuWuakNY=; t=1796992088; x=2112352088; 
	b=LL3csacyF7SQ4/oimNQu94C12mAACcic2LQWKiaIIREZuHZrvkO3SUt4meRMJQe8fQYJeB2SLi2
	XuWpSJbfrx2FLQYRazryR/A4oUCnHUYAAKN0ir67OSZS5bk6WY+1eF3eI995YqixAzHYGeoG0AIzb
	M1qDBFIE6IUatRFp/SbmY+qPiVjucwir1URglvdxRzt9MKyvFAKARUnilvoAWitIq18ujc762o+2A
	0BY/pauB1H18pdanV7d11UV+LSFQhISmU+UuGW3XUrtmgg/pQzItHjsLLm3ArXsA9jxbpou9hzC+H
	Wma5Y89mFq8S3k8KvHshuMqW1/euUb2ckGWg==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzjK-00000004qwG-1SCH;
	Fri, 11 Dec 2026 13:28:06 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 11 Dec 2026 09:27:55 -0300
Subject: [PATCH v10 04/14] futex: Introduce futex_get_robust_lists() and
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
Message-Id: <20261211-tonyk-robust_futex-v10-4-b67ace9ff926@igalia.com>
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

Add a new field robust_lists to struct futex_sched_data. This field stores
a pointer to an array of robust list head pointers, to support multi-lists
per task.

Create futex_get_robust_lists() to get the robust_lists pointer. If the
list is not yet allocated, try to allocate it. The caller is responsible
for checking if the allocation failed and if it's a NULL pointer.

futex_sched_data::robust_lists has two reserved indexes:
`FUTEX_ROBUST_LIST2_NATIVE_IDX` to store the robust list head pointer for
the current syscall set_robust_list() and `FUTEX_ROBUST_LIST2_COMPAT_IDX`
for the compat entry point head pointer. Those elements will be used to
replace futex_sched_data::{robust_list, robust_list32}.

futex_sched_data::robust_lists will be freed in a following commit.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 include/linux/futex_types.h |  2 ++
 kernel/futex/core.c         | 15 +++++++++++++++
 kernel/futex/futex.h        |  8 ++++++++
 3 files changed, 25 insertions(+)

diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
index c2fff39d4072..3584c59849eb 100644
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
 #ifdef CONFIG_64BIT
 	struct robust_list_head32 __user *robust_list32;
 #endif
+	uintptr_t __rcu				*robust_lists;
 	struct list_head			pi_state_list;
 	struct futex_pi_state			*pi_state_cache;
 	struct mutex				exit_mutex;
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index c3e27416735e..bc89474e179e 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1124,6 +1124,21 @@ static int handle_futex_death(u32 __user *uaddr, struct task_struct *curr,
 	return 0;
 }
 
+uintptr_t *futex_get_robust_lists(void)
+{
+	uintptr_t *rl = READ_ONCE(current->futex.robust_lists);
+
+	if (rl)
+		return rl;
+
+	rl = kcalloc(FUTEX_ROBUST_LIST2_MAX_IDX, sizeof(*rl), GFP_KERNEL);
+	if (!rl)
+		return NULL;
+
+	rcu_assign_pointer(current->futex.robust_lists, rl);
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

