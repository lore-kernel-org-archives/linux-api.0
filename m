Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400937;
	b=LHPc+yKZp9i3/0oOlPBKEHyhj33k7Hu1/leQbbYHtnz5NHsN28DCIpoh6M0c4rl2sHXu
	 py1cLR+goY2VHIgDu79HrQAf9/pQpBWkSDzGEe6WCZY/wWc8usITlGwVah1sE9JFR/pDy
	 lV8tM6cTaD9KVqubPilladBSTgGyxUA0TgsIvzvklPC2Byzk1qtLAEQ3ssoiOySlq6+HO
	 S28pqFvQzN60mT4misYDb5k5lN5eaOCbvP/DI6lbyay9eZ5VuDnwg3xrJLlwQ/LdPLNBc
	 3ntiHORgam7TOZYjOY+PwL5hivrCtJsfHXRsCVTdDckePc83hVnGS8x3lqnXxouzY9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400937;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=OOoGbzzliSLmnyqJeCjid1TcPxlvLpPGcbsazxaQIMo=;
	b=j88S20lZLYdzg6otbUt4vePBEMhUvq3v9K7LyUs/gr+Q3X2xuRqDDoacen82fdvflmMH
	 ab4zIwSY06lGFCNwecYlTDWsZIu7123olXuRgDlaWKzEtlMysgldQ916yfobi4mYai/PE
	 NM5uq4Wmvs47JL0TqYgV4RjUOChgFLK8KPZzjyJTWYjSpsqP5bcOOkHDfK7tFk5ygJ8Ph
	 jrznL5In4UDz2e5CP54vHjrisW/qNXf88XWiU3qu1em6rOJbFI/JH9lYvwGcpPIn1QQZT
	 f5R/6u6h6TsbVBSxrJp6LnvoxhPGC9rXPBO0QQL2dHJSBXxcjSXXFwwvfjDEdDXs3Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QiENrnsQ;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A33F606A6A4;
	Fri,  4 Dec 2026 16:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A33F606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QiENrnsQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=OOoGbzzliSLmnyqJeCjid1TcPxlvLpPGcbsazxaQIMo=; t=1796400936; x=2111760936; 
	b=QiENrnsQzgXbjOLSr3Sf7zWCumuniphGXd+MOkQP7y1xazQZ7mW3PwUKriiP8uRHHLlevhqf/DI
	ctfNIZHbcQU/GapU8OfkqO3eNF7HPaAcXyCwHwyCCVmvxFPkZtOrEYcxUavvk3nyaJYM6aUtT2WJ7
	oVNddykpwnU1jHvPXwJxeKQ6TBJ4LNOO+rLI0M3u59WVfuzyAuFG01m1fLNqJtIUgV36D628HAC+a
	9GqGg7eYE1xtQ/kc2TrdEKBsfGjtSYo8inA11IvLBIxTbz3P79iIoZXfRVir+pyvr4ymphm9Ezgxj
	Fz6sNc27EWl5vK8QxaFjROi79UxTHiGLfEQg==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xZVwd-000000029WT-06Hz;
	Fri, 04 Dec 2026 17:15:35 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 04 Dec 2026 13:15:18 -0300
Subject: [PATCH v9 02/14] futex: Make exit_robust_list32() unconditionally
 available for 64-bit kernels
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
Message-Id: <20261204-tonyk-robust_futex-v9-2-743d68d488b5@igalia.com>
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

The new syscall set_robust_list2() needs to handle both 64-bit and
32-bit robust lists, but not every 64-bit platform have compat entry
points. Make exit_robust_list32() unconditionally available for 64-bit
kernels regardless of having a compat configuration.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 kernel/futex/core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index 28a6ad4a8da4..6fce97012015 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1230,12 +1230,12 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
 	return false;
 }
 
-#ifdef CONFIG_COMPAT
+#ifdef CONFIG_64BIT
 static void __user *futex_uaddr(struct robust_list __user *entry,
 				compat_long_t futex_offset)
 {
-	compat_uptr_t base = ptr_to_compat(entry);
-	void __user *uaddr = compat_ptr(base + futex_offset);
+	u32 base = (u32)(unsigned long)(entry);
+	void __user *uaddr = (void __user *)(unsigned long)(base + futex_offset);
 
 	return uaddr;
 }
@@ -1268,8 +1268,8 @@ static void exit_robust_list32(struct task_struct *curr)
 	struct robust_list_head32 __user *head = curr->futex.robust_list32;
 	unsigned int limit = ROBUST_LIST_LIMIT, cur_mod, next_mod, pend_mod;
 	struct robust_list __user *entry, *next_entry, *pending;
-	compat_uptr_t uentry, next_uentry, upending;
-	compat_long_t futex_offset;
+	u32 uentry, next_uentry, upending;
+	s32 futex_offset;
 	int rc;
 
 	/*
@@ -1472,7 +1472,7 @@ static void futex_cleanup(struct task_struct *tsk)
 		tsk->futex.robust_list = NULL;
 	}
 
-#ifdef CONFIG_COMPAT
+#ifdef CONFIG_64BIT
 	if (unlikely(tsk->futex.robust_list32)) {
 		exit_robust_list32(tsk);
 		tsk->futex.robust_list32 = NULL;

-- 
2.56.1

