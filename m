Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400968;
	b=ty4Zr8ctiRc7AiofkRePM0Jj9p9qXV3mr3zz8ckGcaVoyGSn2s3ZmN4uxqDo+FLPq6X0
	 xoX3cilQThm7YqnkU6OV8MilnlniZasSVhKHG7E01PbimO01D70qToeDj3ZItWmKsI2fA
	 rOtAt755+8sPlYaMiywX0Ya8o7Q0yGYWB1lMV3zmI7yoNMJXHfidGg7cg+B/ZVLjE/RgD
	 IoVu+imxqh0BmcIaAZ6r6MMBrRoWNwav5LbGz5hW/IVTEHgl7tkyi/fFtrMp9w1ls/mgw
	 eH6ZAqEW+mUblQQULfdyb9vh2P2mA6G1C8yu2ReXJXnLd5y4y5B+ZLVdmEiDCNCGShw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400968;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=6vg6iZTclzO/8o7KshEaGSBkFLwY+jFOC3NfCO01IH0=;
	b=Q5ENjLLuSTQzPPK7IHwahJQ/jApLGZBs0vLc2JUktEVrCLkp6TfzDF8W4tuAER/AOHOe
	 hHg0g5GYodDVu4wJhqrYbxCsKx4abvDapfxqodfQANQTpMpNrdpl9nxKOuJS+pU1OsbgX
	 7XwdOqQYYpiIuW89Qx5lYoG+ScKEnu/tk6XeorIgscyfnxH5csfNfw3MViwhJliKDhu0a
	 OMLuDLZoH3G06YkifR92eyH8eTy5ufDTaUtkhRs3C/NS/940aMKzxEI5nh1QRFJ21xYWS
	 f0Tw+kNNSNNT05HZRsiVuJnkDx3B+WeJtRzfmnVNNqm2Bt758msYIlPDjcUckQ8+uXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=S27iCLOn;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653E960A2602;
	Fri,  4 Dec 2026 16:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653E960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=S27iCLOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=6vg6iZTclzO/8o7KshEaGSBkFLwY+jFOC3NfCO01IH0=; t=1796400968; x=2111760968; 
	b=S27iCLOnGyWGdCAKetdiYSq1unDJA5Knn2NRkZBQIfvBVF1AN+csWuT+yKBJHl0Ir1ZIL7HrIGO
	oDtsUk5LEnzqOROUp6fsm3PlS+yeLMBG28GrAOqpXuic9mDRhugP3TKrJSyeXBq/tiHVg93Ctcw1a
	7Dij+tTnfhQ1pENJb0KM0s/cRJAJ6oIIHpkS+xf7PZlKcHPZhq9/7CgedTppCdTT+QH2g9ES08b4G
	2d+AT6w47gbzYgbzvAlBZ8TwUn1F/iy+BLsiElvaRdWvrUy5vKz+qLKRLAAue+RYpG6ErwmNQSbHs
	tbv9rMTHP1EP8yshHv3ydS1lywkg95P1JBow==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xZVx8-000000029WT-2IOw;
	Fri, 04 Dec 2026 17:16:06 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Fri, 04 Dec 2026 13:15:26 -0300
Subject: [PATCH v9 10/14] futex: Create get_robust_list2() syscall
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
Message-Id: <20261204-tonyk-robust_futex-v9-10-743d68d488b5@igalia.com>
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
 kernel/futex/syscalls.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
index 29be7d88c8f7..904b5820294b 100644
--- a/kernel/futex/syscalls.c
+++ b/kernel/futex/syscalls.c
@@ -143,6 +143,24 @@ SYSCALL_DEFINE3(set_robust_list2, struct robust_list_head * __user, head,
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

-- 
2.56.1

