Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400941;
	b=kdlK8XXUpj5MImU8BukUuFwj6SOQdaoifHzd4z1c2PBhDvYjVOSRs/dQmUDlcOE8WRB3
	 7MpSUfortvDGqKqfrXGFwyMjtxfii4pX9Xj+fZbAXF9/nS3+Dxh7qIl/iyZT9s4vVG2fz
	 7zmciRS1xbv1iRIBTbOr7AdaGaKPjjb5QTZTdx61T9gy1zBc6lvVMVzurV0Eus9x8umL0
	 O8wE4ueBUgR4QnfIw+u/KEvCRFkfNr6RoMO1xvNqg+9twCiUQdcAu40gxeRuRtAPt9rYg
	 QSxgtOFffPTWVIaS7m0l9JLXZ16dlBM3UEFXwnCQLPHxcyFffDH7rz21tsjMY55qI4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400941;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=czQBjJqYVygTggdVLYaOOduclZ15gBOv3O6ZlPvBEMo=;
	b=qosKCOnys+ujZSBZWuIeZYWwA18v2fuyNdpLnU/xlQj87/FSxY59ReBGchFeIQIVjT31
	 rnyd4oreH9akIYkqHsFEcwlGD+qzB0Fa/04AC0iz7k46I9Lh/03EUVpR2AN0g/H39P1Vl
	 BY03tZ7dq/ZkpjuAw+eYWbom55h3OQR1y4YiVjIjTLFuu8uGdd40xdUogTQQq7IXNFAzC
	 RbJg7h+kvcP/ec5uj3u9RW6ie6AmemtjhrTr6lXaSpT2SYfgITrYiKoGAISu4D9Qc1ESD
	 21yHc75rCGzX8zG8i4W/0hgNTtY0ICThMjPVHg9UNUuCn0YFwHR09pO0WrhQXRo0hpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=fuSegFyG;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EAC606A6B4;
	Fri,  4 Dec 2026 16:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17EAC606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=fuSegFyG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=czQBjJqYVygTggdVLYaOOduclZ15gBOv3O6ZlPvBEMo=; t=1796400940; x=2111760940; 
	b=fuSegFyGJj7c1YH3q+AF+o8AXjFSI2c6HhpIFIKH49vMTaUeQ/EbWYLgO0GKwK/NQ4WWQPzw880
	IIpDj9dSYUjcS7SIIHncjJRmvyUovuqZe3XS0LzpIOjx9rXRnztXPuAMjBmdt3FhtPyemU/dPALhu
	Qd8EbOdeNC/w2ZNukchQG9eg8vulf0A8qAFr1XeHi17kI4Csxj8SGkr7s+mNGzzh+XD+Et4w9EurK
	MfZCfbdwLtWyyB102qJaY0RwfEQhy9vKrK4EEULhTO8LiJdcl6xWSq1KxzM9bNZypDiEUBhOXSCdh
	96KONdj8MD2IW0DE6izkV8e8w4tzM3kL3wfA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xZVwg-000000029WT-42JK;
	Fri, 04 Dec 2026 17:15:39 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 04 Dec 2026 13:15:19 -0300
Subject: [PATCH v9 03/14] futex: Give a specific head pointer to
 exit_robust_list()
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
Message-Id: <20261204-tonyk-robust_futex-v9-3-743d68d488b5@igalia.com>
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

Change exit_robust_list() and exit_robust_list32() signatures to process a
specific robust list head, instead of processing the list from the
task_struct argument. This makes it easier to implement multi-robust lists
per task. No functional change.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 kernel/futex/core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index 6fce97012015..bcfa59168911 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1148,9 +1148,9 @@ static inline int fetch_robust_entry(struct robust_list __user **entry,
  *
  * We silently return on any sign of list-walking problem.
  */
-static void exit_robust_list(struct task_struct *curr)
+static void exit_robust_list(struct task_struct *curr,
+			     struct robust_list_head __user *head)
 {
-	struct robust_list_head __user *head = curr->futex.robust_list;
 	unsigned int limit = ROBUST_LIST_LIMIT, cur_mod, next_mod, pend_mod;
 	struct robust_list __user *entry, *next_entry, *pending;
 	unsigned long futex_offset;
@@ -1263,9 +1263,9 @@ static inline int fetch_robust_entry32(compat_uptr_t *uentry,
  *
  * We silently return on any sign of list-walking problem.
  */
-static void exit_robust_list32(struct task_struct *curr)
+static void exit_robust_list32(struct task_struct *curr,
+			       struct robust_list_head32 __user *head)
 {
-	struct robust_list_head32 __user *head = curr->futex.robust_list32;
 	unsigned int limit = ROBUST_LIST_LIMIT, cur_mod, next_mod, pend_mod;
 	struct robust_list __user *entry, *next_entry, *pending;
 	u32 uentry, next_uentry, upending;
@@ -1468,13 +1468,13 @@ void __futex_fixup_robust_unlock(struct pt_regs *regs, struct futex_unlock_cs_ra
 static void futex_cleanup(struct task_struct *tsk)
 {
 	if (unlikely(tsk->futex.robust_list)) {
-		exit_robust_list(tsk);
+		exit_robust_list(tsk, tsk->futex.robust_list);
 		tsk->futex.robust_list = NULL;
 	}
 
 #ifdef CONFIG_64BIT
 	if (unlikely(tsk->futex.robust_list32)) {
-		exit_robust_list32(tsk);
+		exit_robust_list32(tsk, tsk->futex.robust_list32);
 		tsk->futex.robust_list32 = NULL;
 	}
 #endif

-- 
2.56.1

