Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778030;
	b=0qNz5l7Cy7dKq5MPxGTp88iEW0iAqxBK+FFDt0DFQ4KGPIZNZHSrFmy4yVkklsBlB0NL
	 KA9Ec23npcLhmf3pghOnlYDwWCVXjTpVuhvhlJb2gqUaQHC6RNmmc6z2dx/Zcy159gxyE
	 360Kq5h+gaZug7tW9rdeRNLmg/hcAU45c6ZlrTlr1DP+H6JtNXSsTOH8QQCw8cbjEahBV
	 GtNr/+XfB0jaln3vl8EbsOO2JvVmVxZV1IL0Pli/3BEoixOEkOlWEw3OwTUj+/Xz+UOpH
	 mC+RIpfiffvtEstzR72AYgOzH3oYHBtkQZx6zNmyq3F0g2Tm6xGeOYaJ4M9qEh1KVLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778030;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=peALDDhIQ+YvZ2pcT1p14Sir/CvNJ4W60w6YFn0tZ4g=;
	b=P+1DbUENcFqlq+2EhigOcFCiYA/wHCuUBdSaaesqify8yYkDo25TyIqE1+/4tHD2zySc
	 pgaweMGCjiQlYRSl1D2tyAdPA2kBIjvye7J77GOV5XXiX1kmfGe9DPwDEGQBOtKw1p9te
	 htGRQ+p/9sZZihPZaMa3wShv7I459P7Gr7IBNw8HafTJFo4a8Mqid9KdTzkrnK4+dceaU
	 Nf9uyXYfdBnuyhnPpawdSo6S4yrIl3tZeDN7wBXPvNxrGOVBCwnufmS01sUVanoLN6S+B
	 A9kYEOWMx3DEfqJKvLOQ4+eT/tYWU+z8NjVsH7Jgm5SiyQbnR+LXE3nfz6x3ZjVzaqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rhIcJvLu;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6F4606A31A;
	Sun, 20 Dec 2026 14:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F6F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rhIcJvLu
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778024; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=peALDDhIQ+YvZ2pcT1p14Sir/CvNJ4W60w6YFn0tZ4g=;
	b=rhIcJvLuWIh9WGanZM1H4fTMrY/t0C3icNkzOwxQ4JSEVihkitewk9G6XshVYHRXQ5BTuPJvM3f5A4EMXcpHldk+pcPuelFMhsTM0VSbnWDi/3gI6q8AmeSPyKDmBciZMz915RhcAKmf84+PT2IqV3kIGV++ab+17kQcio6OXZU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R971e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi7z_1797778022;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi7z_1797778022 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:47:03 +0800
From: fangyu.yu@linux.alibaba.com
To: anup@brainfault.org,
	atish.patra@linux.dev,
	andrew.jones@linux.dev,
	pbonzini@redhat.com,
	seanjc@google.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/7] RISC-V: KVM: Support migration of raw SBI PMU events
Date: Sun, 20 Dec 2026 22:46:32 +0800
Message-Id: <20261220144634.46306-6-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Fangyu Yu <fangyu.yu@linux.alibaba.com>

A guest can stop a raw counter and restart it after migration without
configuring the event again. Rejecting all raw bindings prevents this
even when the two hosts have compatible PMUs.

Use the existing counter record for both SBI raw event types. Export
the selector passed to perf and reject nonzero event codes, reserved
selector bits and fixed counter slots on import. Leave the decision
about raw event compatibility to userspace, since identical counter
layouts can have different event semantics.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 Documentation/virt/kvm/api.rst | 17 ++++++++++++++---
 arch/riscv/kvm/vcpu_pmu.c      | 18 +++++++++++++++++-
 2 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index 844757d761fb..e0efbb1a8e21 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -2964,9 +2964,20 @@ To save PMU state, keep the source vCPU stopped while reading GLOBAL and
 each COUNTER selected by ``counter_mask``. Save and restore the pending PMU
 interrupt through the ``sip`` CSR independently of ``counter_overflow``.
 
-Only standard hardware and cache events can be migrated. Reading GLOBAL
-fails with EOPNOTSUPP if a raw or firmware event remains bound, even
-when the counter is stopped. The guest must release the binding first.
+Standard hardware, cache and raw events can be migrated. Reading GLOBAL
+fails with EOPNOTSUPP if a firmware event remains bound, even when the
+counter is stopped. The guest must release the binding first.
+
+Raw events require a programmable counter and a zero event code.
+KVM_GET_ONE_REG returns the effective selector in bits 47:0 of
+``event_data`` for SBI event type 2 and bits 55:0 for type 3.
+KVM_SET_ONE_REG rejects selectors with bits set outside these ranges.
+
+Raw selectors are implementation-defined. For each raw binding, including
+stopped counters, userspace must ensure that all harts on which the vCPU
+may run interpret the selector and filters consistently and support the
+required counting and overflow behaviour. Matching counter layouts alone
+cannot guarantee compatibility.
 
 Restore PMU state before the destination vCPU first runs. Subsequent
 KVM_SET_ONE_REG writes to these registers fail with EBUSY. If the guest
diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index 7091493f8ba7..f0fe2c7cb85f 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -385,6 +385,18 @@ static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, unsigned long flags,
 	return 0;
 }
 
+/* Export only the selector bits passed to perf for raw events. */
+static u64 pmu_event_data(u64 event, u64 data)
+{
+	switch (get_event_type(event)) {
+	case SBI_PMU_EVENT_TYPE_RAW:
+	case SBI_PMU_EVENT_TYPE_RAW_V2:
+		return kvm_pmu_get_perf_event_config(event, data);
+	default:
+		return data;
+	}
+}
+
 static bool pmu_migratable_event(unsigned int idx, u64 event)
 {
 	int fixed;
@@ -402,6 +414,9 @@ static bool pmu_migratable_event(unsigned int idx, u64 event)
 		    kvm_pmu_get_perf_event_config(event, 0) == U64_MAX)
 			return false;
 		break;
+	case SBI_PMU_EVENT_TYPE_RAW:
+	case SBI_PMU_EVENT_TYPE_RAW_V2:
+		return idx >= 3 && !get_event_code(event);
 	default:
 		return false;
 	}
@@ -440,7 +455,7 @@ static int pmu_get_event(struct kvm_pmu *pmu, unsigned long idx,
 		return -EOPNOTSUPP;
 
 	event->event_idx = pmc->event_idx;
-	event->event_data = pmc->event_data;
+	event->event_data = pmu_event_data(pmc->event_idx, pmc->event_data);
 	event->flags = pmc->filters;
 	event->value += perf_event_read_value(pmc->perf_event, &enabled, &running);
 	return 0;
@@ -505,6 +520,7 @@ static int pmu_stage_event(struct kvm_pmu *pmu, unsigned long idx,
 		if (event->event_data || event->flags)
 			return -EINVAL;
 	} else if (!pmu_migratable_event(idx, event->event_idx) ||
+		   pmu_event_data(event->event_idx, event->event_data) != event->event_data ||
 		   (event->flags & ~PMU_FILTER_FLAGS)) {
 		return -EINVAL;
 	}
-- 
2.50.1

