Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992084;
	b=S8D9rdqZaKyhZgLgzTPf9+/5wDq87a/mUvoUUqMixCZ3+O5FhlbwVSAl1U8h8gQX3Lxy
	 JJmuqFxEEv15wkxNYY3RdqwmTPLe5fduDACN9NZlIwVXhhba/1qWjhOfaJrGlVibaS+T3
	 9P1KP3ChIXazstGnlsJi8k8s7SzzhmXXVzW0kesgNHhQO0GXdQC/kPBHLTvDwWb84ddNy
	 5M6qGwM9zVW2pQmaIdOc5d+LqtzP68CkomjyWW/F9KdWZm0FJCJw9pvM+YNgn8sYa6Hlj
	 Fczx3PSsaK/wxxM7tTvTRRN1Q09T44BXhuwiplMLbL7rWm2IBe1SnkhhWOfVODW/nhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992084;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=c1Js+z2/ssPDsIvzR+f4xlNDHOyRcMgewlBJAI5JQbQ=;
	b=SOre2QU/emOKH31CQ4qKH5ulQaxsjXgUTJ1YYu7H9MhiGbcjTOK0WBAiRntI/KBe8yPL
	 qi1W1Po6c1pJW0n+WbFCyE9JpOGgT87Xq3vt/XdrnCSfmvIyj4Tpo6+82aT7HFj/xv19z
	 BEvnvshkZXqMg6gxmBusgj4gBu8SblvLyCWSOwh9l/NOo05UH9poteCCNN9k+5stbw2nn
	 YvhOFqyluuS4OhQCdgB+R/CUzNd3npVEAjbp3zvx0n6E5u2KITT9e4ZIjjeEMeE2SL8CW
	 0cx0Ri+iR6d9MBSb165/pDKOxCXrTH+ywSURBoEl7jRBnKD4TYnlXKbqnPcoBL90OZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EdSQWfVf;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13513606A68A;
	Fri, 11 Dec 2026 12:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13513606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EdSQWfVf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=c1Js+z2/ssPDsIvzR+f4xlNDHOyRcMgewlBJAI5JQbQ=; t=1796992083; x=2112352083; 
	b=EdSQWfVfHL5IYv0Dsl3ZRXMk5kDSdyeJUuyvKTiax+M0mdFoCwpEZVWdmO1vBCR/hrk2PV66Hdr
	VAYAg5Ek/M1J47fmKlWgLG2tC7DmkOd8YpWKJhD5bIFzXM+mXzptpQAUGdMeW7P/2xeTH+YGb/40E
	huA5jjEIg9zgKRgLhdTNO9h1rBd24Q9gFsQ9ZFUBe4bv7H63xTHlE3/J9RaqfK2o9yqwQtYXjMt28
	nJxu+2tllgjhMgLRp5Q9d9Tg+y7Qzhqn+aV8oETp6hiyZmBMFitMGZM0oxGBRfJyLB+ye9hpPsQkw
	wSB0S9AuvRREGJJpRKgXnxBg6tWhNUWhcvlw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzjG-00000004qwG-0ZnU;
	Fri, 11 Dec 2026 13:28:02 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 11 Dec 2026 09:27:54 -0300
Subject: [PATCH v10 03/14] futex: Give a specific head pointer to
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
Message-Id: <20261211-tonyk-robust_futex-v10-3-b67ace9ff926@igalia.com>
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

Change exit_robust_list() and exit_robust_list32() signatures to process a
specific robust list head, instead of processing the list from the
task_struct argument. This makes it easier to implement multi-robust lists
per task. No functional change.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 kernel/futex/core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index 077c9d302e7b..c3e27416735e 100644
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
@@ -1263,9 +1263,9 @@ static inline int fetch_robust_entry32(u32 *uentry,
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
@@ -1470,13 +1470,13 @@ void __futex_fixup_robust_unlock(struct pt_regs *regs, struct futex_unlock_cs_ra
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

