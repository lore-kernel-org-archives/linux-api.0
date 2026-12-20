Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778030;
	b=vR+baBpve/ooqHsQWtvjzpTfVeGxRqUo4+Rw7xOC5MQExIFUJVqA1SXsWHG7WILhsge1
	 OPna1UAGh5DxeUiOENTcHkKbUtPQ/1PaRck4/qnYvmlAe56SKy2/MBdlqV6sqLOglRgii
	 bLWM6MT81fLN5HaXaJeNZLv5SIwJXIphwbh2d5P7WvcS3Do6qmJY3VlalUq195n4iuj0q
	 4UZzzNR48+ho/qpEhd5jlgNW3kVOWc0147y0i0IxN19WNAh9tC9DXpzoYAkYRIsyHTW1k
	 A0W0vseumY3E3Qmy27msAl5IUR5tn+T5ZxI5C/CXAS/5CWY2/jWfX6Uvnc0OLlOiylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778030;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ytvZ4FQ7lIZT4vuj7K2W2P5INxcIxwao/2qMpwSNKyM=;
	b=tbycmaxpdicb4WSeBLtbzu1oUF+IixZURFUPk1nVYj4EB7hv5sYYkoiH2XpQiqpzwwN2
	 vKx1ah5triky/6sMpE6qey0Ouwz6a3Okn6hBDTIMraWl81r4aD1jRSoNhkL8hzqv7q/1D
	 0qzijOwn2Z/hhZjagp4L0L2AFUM5HTxNTuhBYT6FdF0R+IdAIVlrGn6T8/PwnMhI8hvAv
	 dTzCAt8cyNhZCmA/RVy+yf9f6J8IcKGCg8dQYXTRw/VW1pwO+i6E6upEIhr0ltqKkNV1F
	 lZf4RgqzwO2wdYOkpwCggXYiWgaY9hE6yrF4wXClLwUqk5ybk+Ao9zOrKmyTYM/cLLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="o/uZsFLP";
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2060E606A32F;
	Sun, 20 Dec 2026 14:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2060E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=o/uZsFLP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778020; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=ytvZ4FQ7lIZT4vuj7K2W2P5INxcIxwao/2qMpwSNKyM=;
	b=o/uZsFLP9rCC6xbU31EUxByFBoOfDSC4It2aB/zALSspRBl79iYUTfib67S+k7XhstYW26d2fErOsemo3khJJ6McmkfIwnGqkzTKfPMt/ErVG52vussCJsYFP59rEUJpBctGo9MucgDrlvMt/8vfsRxL5GUFAudgOt8ux7dIDxU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi6r_1797778017;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi6r_1797778017 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:46:58 +0800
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
Subject: [RFC PATCH 2/7] RISC-V: KVM: Separate PMU event allocation from installation
Date: Sun, 20 Dec 2026 22:46:29 +0800
Message-Id: <20261220144634.46306-3-fangyu.yu@linux.alibaba.com>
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

The SBI configuration path releases the old perf event before
creating its replacement. Reusing that path during vCPU restore
would leave the PMU partially updated if an allocation failed.

Factor out allocation of a disabled perf event so KVM can create all
replacement events before changing any binding. Compute the sample
period from the supplied counter value and retain the SBI event data
and privilege filters needed to recreate each binding.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/include/asm/kvm_vcpu_pmu.h |  2 +
 arch/riscv/kvm/vcpu_pmu.c             | 70 +++++++++++++--------------
 2 files changed, 37 insertions(+), 35 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_pmu.h b/arch/riscv/include/asm/kvm_vcpu_pmu.h
index 9a930afc8f57..cba02ced2e9f 100644
--- a/arch/riscv/include/asm/kvm_vcpu_pmu.h
+++ b/arch/riscv/include/asm/kvm_vcpu_pmu.h
@@ -37,6 +37,8 @@ struct kvm_pmc {
 	bool started;
 	/* Monitoring event ID */
 	unsigned long event_idx;
+	u64 event_data;
+	unsigned long filters;
 	struct kvm_vcpu *vcpu;
 };
 
diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index 704a67aa5875..174fd062c06b 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -38,15 +38,15 @@ static enum perf_hw_id hw_event_perf_map[SBI_PMU_HW_GENERAL_MAX] = {
 	[SBI_PMU_HW_REF_CPU_CYCLES] = PERF_COUNT_HW_REF_CPU_CYCLES,
 };
 
-static u64 kvm_pmu_get_sample_period(struct kvm_pmc *pmc)
+static u64 kvm_pmu_get_sample_period(struct kvm_pmc *pmc, u64 value)
 {
 	u64 counter_val_mask = GENMASK(pmc->cinfo.width, 0);
 	u64 sample_period;
 
-	if (!pmc->counter_val)
+	if (!value)
 		sample_period = counter_val_mask;
 	else
-		sample_period = (-pmc->counter_val) & counter_val_mask;
+		sample_period = (-value) & counter_val_mask;
 
 	return sample_period;
 }
@@ -334,33 +334,48 @@ static void kvm_riscv_pmu_overflow(struct perf_event *perf_event,
 	rpmu->pmu.start(perf_event, PERF_EF_RELOAD);
 }
 
-static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, struct perf_event_attr *attr,
-				      unsigned long flags, unsigned long eidx,
-				      unsigned long evtdata)
+#define PMU_FILTER_FLAGS (SBI_PMU_CFG_FLAG_SET_UINH | SBI_PMU_CFG_FLAG_SET_SINH)
+
+static struct perf_event *kvm_pmu_alloc_event(struct kvm_pmc *pmc, unsigned long flags,
+					      unsigned long eidx, u64 evtdata, u64 value)
+{
+	struct perf_event_attr attr = {
+		.type = kvm_pmu_get_perf_event_type(eidx),
+		.size = sizeof(attr),
+		.config = kvm_pmu_get_perf_event_config(eidx, evtdata),
+		.config1 = RISCV_PMU_CONFIG1_GUEST_EVENTS,
+		.pinned = true,
+		.disabled = true,
+		.exclude_host = true,
+		.exclude_hv = true,
+		.exclude_user = !!(flags & SBI_PMU_CFG_FLAG_SET_UINH),
+		.exclude_kernel = !!(flags & SBI_PMU_CFG_FLAG_SET_SINH),
+		.sample_period = kvm_pmu_get_sample_period(pmc, value),
+	};
+
+	return perf_event_create_kernel_counter(&attr, -1, current,
+						kvm_riscv_pmu_overflow, pmc);
+}
+
+static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, unsigned long flags,
+				      unsigned long eidx, unsigned long evtdata)
 {
 	struct perf_event *event;
 
 	kvm_pmu_release_perf_event(pmc);
 	pmc->started = false;
-	attr->config = kvm_pmu_get_perf_event_config(eidx, evtdata);
-	if (flags & SBI_PMU_CFG_FLAG_CLEAR_VALUE) {
-		//TODO: Do we really want to clear the value in hardware counter
+	if (flags & SBI_PMU_CFG_FLAG_CLEAR_VALUE)
 		pmc->counter_val = 0;
-	}
 
-	/*
-	 * Set the default sample_period for now. The guest specified value
-	 * will be updated in the start call.
-	 */
-	attr->sample_period = kvm_pmu_get_sample_period(pmc);
-
-	event = perf_event_create_kernel_counter(attr, -1, current, kvm_riscv_pmu_overflow, pmc);
+	event = kvm_pmu_alloc_event(pmc, flags, eidx, evtdata, pmc->counter_val);
 	if (IS_ERR(event)) {
 		pr_debug("kvm pmu event creation failed for eidx %lx: %ld\n", eidx, PTR_ERR(event));
 		return PTR_ERR(event);
 	}
 
 	pmc->perf_event = event;
+	pmc->event_data = evtdata;
+	pmc->filters = flags & PMU_FILTER_FLAGS;
 	if (flags & SBI_PMU_CFG_FLAG_AUTO_START) {
 		perf_event_enable(event);
 		pmc->started = true;
@@ -637,7 +652,8 @@ int kvm_riscv_vcpu_pmu_ctr_start(struct kvm_vcpu *vcpu, unsigned long ctr_base,
 				sbiret = SBI_ERR_ALREADY_STARTED;
 				continue;
 			}
-			perf_event_period(pmc->perf_event, kvm_pmu_get_sample_period(pmc));
+			perf_event_period(pmc->perf_event,
+					  kvm_pmu_get_sample_period(pmc, pmc->counter_val));
 			perf_event_enable(pmc->perf_event);
 			pmc->started = true;
 		} else {
@@ -758,24 +774,8 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 	long ret;
 	bool is_fevent;
 	unsigned long event_code;
-	u32 etype = kvm_pmu_get_perf_event_type(eidx);
 	struct kvm_pmu *kvpmu = vcpu_to_pmu(vcpu);
 	struct kvm_pmc *pmc = NULL;
-	struct perf_event_attr attr = {
-		.type = etype,
-		.size = sizeof(struct perf_event_attr),
-		.pinned = true,
-		.disabled = true,
-		/*
-		 * It should never reach here if the platform doesn't support the sscofpmf
-		 * extension as mode filtering won't work without it.
-		 */
-		.exclude_host = true,
-		.exclude_hv = true,
-		.exclude_user = !!(flags & SBI_PMU_CFG_FLAG_SET_UINH),
-		.exclude_kernel = !!(flags & SBI_PMU_CFG_FLAG_SET_SINH),
-		.config1 = RISCV_PMU_CONFIG1_GUEST_EVENTS,
-	};
 
 	if (kvm_pmu_validate_counter_mask(kvpmu, ctr_base, ctr_mask) < 0) {
 		sbiret = SBI_ERR_INVALID_PARAM;
@@ -815,7 +815,7 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 		if (flags & SBI_PMU_CFG_FLAG_AUTO_START)
 			kvpmu->fw_event[event_code].started = true;
 	} else {
-		ret = kvm_pmu_create_perf_event(pmc, &attr, flags, eidx, evtdata);
+		ret = kvm_pmu_create_perf_event(pmc, flags, eidx, evtdata);
 		if (ret) {
 			sbiret = SBI_ERR_NOT_SUPPORTED;
 			goto out;
-- 
2.50.1

