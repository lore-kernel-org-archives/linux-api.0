Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992080;
	b=qY1NQUqoJXD7qCwzGPaMBUbsI9nan70JqFSc248V1eoXcz6A1wihY5F/KFG8rmOb+Wb2
	 VSKsPOjQqOujuTcJ7w0XET+FI91+Y+0r0N+cwnxSmcFmqUDO3xNxPhS85D12piBq63QoW
	 0DLZHXNk7JKxL3ZAvfVPIAHjnpjhPxxbd8ceXGb/xiV8TumCuGeLq5pNmydLD+FS8M7jf
	 jCnLEs16l9et7bYE3+MXnw/MpL5gG3Dr4TeuIfi6jgOyPgEPHY84p4jH3ATZ0nceE+W5I
	 zpwWmF3T0VMjsj5NWvyr38GsLRVHOY5aIIM6hHHYRDcUbfMpYNiVrcqdHZjl5UpmqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992080;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=+khOkDrCfiHoAQ6BNPSbnwCkQL4YDMg+O6lMkxB7uJ0=;
	b=R0d2FRHYTjaC9YheYgxH86bXYYalrvmCWfhPWYgG/ZL95Wt9sVriW9Oa1hkQpTJXFofN
	 EvuWj/BTRxpiRu6KcsrW6/95t/AARyMmGiscja/uCLq67BhZyet2WGn1cdYOgY9saMPvJ
	 euYqLMjgYDaWh3ML6KZC2ExWDp6OsHGmW2CnW9235wwvKUFekhs4YkPNR/3oSvBP3hOW9
	 LMDW15DlPI9/BDYDPUg0eGBjFHyZ9xq9D4LReadUaH4T/TVaiVGXm0/nhQEIVbGGuJQxr
	 zI7rEC9YO/Ks/LhThIxxJyw/PlYeODR1W/f3f8C1CXL7ajh1avh8TuZ/xfein/3+P6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=matOiXGn;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA1E606A31A;
	Fri, 11 Dec 2026 12:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=matOiXGn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=+khOkDrCfiHoAQ6BNPSbnwCkQL4YDMg+O6lMkxB7uJ0=; t=1796992079; x=2112352079; 
	b=matOiXGnxkWU/j2R9B0E+9fk0ZZxFmG3f9DFL/bK7ddBMlo8Zg2Yu3e9aiVI/GuwrKX62s8OZCN
	+yPLzqUTX8A+sXpQPfg31kpPtZm1ed5IZUxZMFTFnBOitF/gGCjZPboMuRS2PCsiRe/xjeu7Bl16/
	mCG+WE3wjsJOXN7hWN7meyYsqh4YObIrQAcKmtIN6EXLJU3XB4xHugSgNXBgw0R5eJH87TXNTygQH
	ZfJMTL5mmA6rMNNVTmtOvsm+H6pA73kTCZ0WjTIL9+vA1bc0nbndL18Xafph6z4Xt5ufT9SUMzQUh
	doVaTgBjjLD8cQhm5B7+DPLKCxc/qD3H65EQ==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzjB-00000004qwG-3sYV;
	Fri, 11 Dec 2026 13:27:58 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 11 Dec 2026 09:27:53 -0300
Subject: [PATCH v10 02/14] futex: Make exit_robust_list32() unconditionally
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
Message-Id: <20261211-tonyk-robust_futex-v10-2-b67ace9ff926@igalia.com>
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

The new syscall set_robust_list2() needs to handle both 64-bit and
32-bit robust lists, but not every 64-bit platform have compat entry
points. Make exit_robust_list32() unconditionally available for 64-bit
kernels regardless of having a compat configuration.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 include/linux/futex_types.h | 2 +-
 kernel/futex/core.c         | 6 ++++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
index f58616d7e20b..c2fff39d4072 100644
--- a/include/linux/futex_types.h
+++ b/include/linux/futex_types.h
@@ -21,7 +21,7 @@ struct robust_list_head;
  */
 struct futex_sched_data {
 	struct robust_list_head __user		*robust_list;
-#ifdef CONFIG_COMPAT
+#ifdef CONFIG_64BIT
 	struct robust_list_head32 __user *robust_list32;
 #endif
 	struct list_head			pi_state_list;
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index 05eb4155ca18..077c9d302e7b 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1230,7 +1230,7 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
 	return false;
 }
 
-#ifdef CONFIG_COMPAT
+#ifdef CONFIG_64BIT
 static void __user *futex_uaddr(struct robust_list __user *entry,
 				s32 futex_offset)
 {
@@ -1341,6 +1341,8 @@ static bool robust_list_clear_pending32(u32 __user *pop)
 	return false;
 }
 #else
+static void exit_robust_list32(struct task_struct *curr,
+			       struct robust_list_head32 __user *head) {}
 static bool robust_list_clear_pending32(u32 __user *pop_addr) { return false; }
 #endif
 
@@ -1472,7 +1474,7 @@ static void futex_cleanup(struct task_struct *tsk)
 		tsk->futex.robust_list = NULL;
 	}
 
-#ifdef CONFIG_COMPAT
+#ifdef CONFIG_64BIT
 	if (unlikely(tsk->futex.robust_list32)) {
 		exit_robust_list32(tsk);
 		tsk->futex.robust_list32 = NULL;

-- 
2.56.1

