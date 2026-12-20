Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778036;
	b=Gz2mqXkch2gkm7JYwYEZtxBMuQavHuJklRU4F4c80ppno4Qa03UZ7aSw7sM76GJMNrLW
	 Qvf/jvyXe8mgHlRw8CueB6OOuyI73Jnrnm4VvkWZ0MW6arafqHFKCFB9KQzNPZ0GC/m3e
	 Orh6Z20IbQrEFe0rduDkpNcmh0krDBVDQ62oHxsQJwTkAW0hbMA7uGEgqyFBvv7p4k9Ve
	 IZKZbQFKm7/TP3pVV60sCs0WfML8GCU2gNmWzyHv2xZXIvg3hnJPPBry6RGWNu/ETWnP1
	 liuQaQw99BZN0SnNCFT/S65ECvB1h3Wvy0kPpMzEqMcnPXkFEA9HjfwNsItnAJKaYLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778036;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K8xRanvJbEy5ZR8Nq8addTWVFBpGm4SEXLvyLaT4HCo=;
	b=EihxxzV7Z3i9dGKEMEav0RqRMfCsgQsK4OL8avCO3B1NvVZYA46louBn+GbV17gRTJEO
	 S8CRkW5d45612qyNky21S1pDQl7HfJWfWQ8redllzOOpUTHveBe+HxJpjtJMmPfX7ofG3
	 5ivnkpPVzf3tOwDGn0NQR6cQbnD8YKaBRQUlzIdtp7Y0Oi0BDuXIp+wVvT5oH2rgZc5u7
	 Z5r/2ZKg1KwngwOLJgX/4noagE9UbPjV77Rv9O/e0HYYtV/amDlDT9peAjBOr1Xzn8c0d
	 SaYTD0QNAPd8ra24q3uK+FqR8gLoNT35gf80x6/WXTl7NdqNDAotf3jxOEE/lHgXjvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D3oEknps;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841AC606A685;
	Sun, 20 Dec 2026 14:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841AC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D3oEknps
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778023; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=K8xRanvJbEy5ZR8Nq8addTWVFBpGm4SEXLvyLaT4HCo=;
	b=D3oEknps8+FCx5E/WvfC2hYl/Uo/dJNM94GbTvTfHTBPtcoI0QKjNnG8WB7VH2S6gyNTpQFQP8BFSfoa516KRRBnwwX162j1UFMW4I3IlKTinfAOeYkmF4PyFTiJjYWNR/9aa4P+zo5DwYRt8p0/CHhuO4PeE/rqglYACRUMPFI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R621e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi7U_1797778020;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi7U_1797778020 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:47:01 +0800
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
Subject: [RFC PATCH 4/7] RISC-V: KVM: Implement ONE_REG for SBI PMU hardware state
Date: Sun, 20 Dec 2026 22:46:31 +0800
Message-Id: <20261220144634.46306-5-fangyu.yu@linux.alibaba.com>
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

Userspace cannot migrate SBI PMU counter bindings or values. After
migration, a guest running perf stat can take an illegal instruction
exception on its next counter read. A guest can also lose its snapshot
page registration even if it has no counters configured.

Expose COUNTER(i) and GLOBAL through ONE_REG on RV64. Use a zero event
index to preserve counts left by STOP with RESET. Pending PMU
interrupts remain in SIP.

Stage COUNTER writes until userspace writes GLOBAL. Validate the
layout and allocate all required perf events before replacing the
old state. Disabling the PMU discards both staged and installed state.

Reject saves with raw or firmware events still bound, even if stopped.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 Documentation/virt/kvm/api.rst        |  72 +++++++
 arch/riscv/include/asm/kvm_vcpu_pmu.h |   7 +-
 arch/riscv/include/uapi/asm/kvm.h     |  35 ++++
 arch/riscv/kvm/vcpu.c                 |   7 +-
 arch/riscv/kvm/vcpu_pmu.c             | 286 +++++++++++++++++++++++++-
 arch/riscv/kvm/vcpu_sbi_pmu.c         |  30 +++
 6 files changed, 433 insertions(+), 4 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index e95c9cda085d..844757d761fb 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -2923,6 +2923,78 @@ Following are the RISC-V D-extension registers:
   0x8020 0000 0600 0020 fcsr      Floating point control and status register
 ======================= ========= =============================================
 
+RISC-V SBI PMU registers are available on RV64 when the SBI PMU extension
+is enabled for the vCPU.
+
+=======================  =================================  ============
+Encoding                 Register                           Width (bits)
+=======================  =================================  ============
+0x8050 0000 0a02 <i:16>  KVM_REG_RISCV_SBI_PMU_COUNTER(i)   256
+0x8060 0000 0a02 ffff    KVM_REG_RISCV_SBI_PMU_GLOBAL       512
+=======================  =================================  ============
+
+KVM_GET_REG_LIST reports one COUNTER register per hardware counter,
+followed by GLOBAL. The list is independent of the events configured by
+the guest. The SBI counter index ``i`` ranges from 0 to ``num_hw_ctrs - 1``,
+excluding index 1 (time). Indices 0 and 2 correspond to cycle and instret.
+
+GLOBAL holds a ``struct kvm_riscv_sbi_pmu_state``. The source and
+destination must agree on ``num_hw_ctrs``, ``num_fw_ctrs`` and ``hw_width``.
+The hardware counter count includes the reserved time index. The firmware
+counter count is used only to check the layout. ``hw_width`` is the width
+of a programmable counter minus one, or zero if there are no programmable
+counters. The ``reserved`` field must be zero.
+
+COUNTER(i) holds a ``struct kvm_riscv_pmu_event``. The SBI event index and
+event data are in ``event_idx`` and ``event_data``. Only the SBI privilege
+filters SET_UINH (bit 5) and SET_SINH (bit 6) are valid in ``flags``.
+
+Stopping a counter retains its event binding. SBI_PMU_STOP_FLAG_RESET
+releases the binding but preserves the count for reuse unless the guest
+specifies SBI_PMU_CFG_FLAG_CLEAR_VALUE when configuring the counter again.
+An unbound counter has a zero ``event_idx`` and only ``value`` may be nonzero.
+
+Bit ``i`` of ``counter_mask`` selects a hardware counter with an event binding
+or a nonzero count. ``counter_started`` and ``counter_overflow`` identify
+running and overflowed counters, respectively. Both masks may only select
+bound counters in ``counter_mask``. All three masks must exclude time,
+firmware counters and indices outside the hardware counter range.
+
+To save PMU state, keep the source vCPU stopped while reading GLOBAL and
+each COUNTER selected by ``counter_mask``. Save and restore the pending PMU
+interrupt through the ``sip`` CSR independently of ``counter_overflow``.
+
+Only standard hardware and cache events can be migrated. Reading GLOBAL
+fails with EOPNOTSUPP if a raw or firmware event remains bound, even
+when the counter is stopped. The guest must release the binding first.
+
+Restore PMU state before the destination vCPU first runs. Subsequent
+KVM_SET_ONE_REG writes to these registers fail with EBUSY. If the guest
+registered a snapshot page, restore its contents at the 4 KiB-aligned
+GPA in ``snapshot_addr`` before writing GLOBAL. An all-ones address means
+that no page is registered.
+
+Write the selected COUNTER registers in any order. A nonzero record
+stages a counter for restore. An all-zero record removes it from the
+staged set. Removing the last counter leaves the restore pending.
+While a restore is pending, KVM_GET_ONE_REG returns the installed
+state and KVM_RUN fails with EINVAL.
+
+Write GLOBAL last, from the thread that will run the vCPU, even if
+``counter_mask`` is zero. KVM installs the complete PMU state for this
+vCPU in one operation. The write fails with EINVAL if the staged set
+does not match ``counter_mask`` exactly.
+
+A failed write leaves the installed state unchanged. KVM discards the
+staged records if COUNTER validation or GLOBAL installation fails. An
+error copying a record from userspace can leave earlier records staged.
+To retry the same restore, rewrite all selected COUNTER registers and
+then write GLOBAL.
+
+Disabling the SBI PMU extension discards both staged and installed state,
+including saved counts and the snapshot GPA. Re-enabling it preserves the
+layout and starts with all counters unbound and zero.
+
 LoongArch registers are mapped using the lower 32 bits. The upper 16 bits of
 that is the register group type.
 
diff --git a/arch/riscv/include/asm/kvm_vcpu_pmu.h b/arch/riscv/include/asm/kvm_vcpu_pmu.h
index cba02ced2e9f..7cf311592a3b 100644
--- a/arch/riscv/include/asm/kvm_vcpu_pmu.h
+++ b/arch/riscv/include/asm/kvm_vcpu_pmu.h
@@ -15,7 +15,7 @@
 
 #ifdef CONFIG_RISCV_PMU_SBI
 #define RISCV_KVM_MAX_FW_CTRS	32
-#define RISCV_KVM_MAX_HW_CTRS	32
+#define RISCV_KVM_MAX_HW_CTRS	KVM_RISCV_PMU_MAX_HW_CTRS
 #define RISCV_KVM_MAX_COUNTERS	(RISCV_KVM_MAX_HW_CTRS + RISCV_KVM_MAX_FW_CTRS)
 static_assert(RISCV_KVM_MAX_COUNTERS <= 64);
 
@@ -44,6 +44,7 @@ struct kvm_pmc {
 
 /* PMU data structure per vcpu */
 struct kvm_pmu {
+	struct kvm_pmu_restore *restore;
 	struct kvm_pmc pmc[RISCV_KVM_MAX_COUNTERS];
 	struct kvm_fw_event fw_event[RISCV_KVM_MAX_FW_CTRS];
 	/* Number of the virtual firmware counters available */
@@ -74,6 +75,10 @@ struct kvm_pmu {
 {.base = CSR_CYCLE,	.count = 32,	.func = kvm_riscv_vcpu_pmu_read_hpm },
 #endif
 
+int kvm_riscv_vcpu_pmu_get_state(struct kvm_vcpu *vcpu, unsigned long reg_num,
+				 unsigned long size, void *value);
+int kvm_riscv_vcpu_pmu_set_state(struct kvm_vcpu *vcpu, unsigned long reg_num,
+				 unsigned long size, const void *value);
 int kvm_riscv_vcpu_pmu_incr_fw(struct kvm_vcpu *vcpu, unsigned long fid);
 int kvm_riscv_vcpu_pmu_read_hpm(struct kvm_vcpu *vcpu, unsigned int csr_num,
 				unsigned long *val, unsigned long new_val,
diff --git a/arch/riscv/include/uapi/asm/kvm.h b/arch/riscv/include/uapi/asm/kvm.h
index 39b0f3f1d486..7935e7c12977 100644
--- a/arch/riscv/include/uapi/asm/kvm.h
+++ b/arch/riscv/include/uapi/asm/kvm.h
@@ -342,6 +342,41 @@ struct kvm_riscv_sbi_fwft {
 #define KVM_REG_RISCV_SBI_FWFT_REG(name)	\
 		(offsetof(struct kvm_riscv_sbi_fwft, name) / sizeof(unsigned long))
 
+/*
+ * RV64 SBI PMU migration. Read GLOBAL for the layout and hardware counters
+ * with state to save. Firmware counter bits must be zero in all three masks.
+ * Write the corresponding COUNTER registers first, then write GLOBAL
+ * on the destination vCPU thread to validate and install the complete state.
+ * Only committed state is visible to GET_ONE_REG. Counter 1 is time.
+ */
+#define KVM_REG_RISCV_SBI_PMU		(0x2 << KVM_REG_RISCV_SUBTYPE_SHIFT)
+#define KVM_RISCV_PMU_MAX_HW_CTRS	32
+#define KVM_RISCV_PMU_GLOBAL_IDX	0xffff
+#define KVM_REG_RISCV_SBI_PMU_COUNTER(i) (KVM_REG_RISCV | KVM_REG_SIZE_U256 | \
+					  KVM_REG_RISCV_SBI_STATE | KVM_REG_RISCV_SBI_PMU | (i))
+#define KVM_REG_RISCV_SBI_PMU_GLOBAL	(KVM_REG_RISCV | KVM_REG_SIZE_U512 | \
+					 KVM_REG_RISCV_SBI_STATE | KVM_REG_RISCV_SBI_PMU | \
+					 KVM_RISCV_PMU_GLOBAL_IDX)
+
+/* An unbound counter has only a value. An all-zero record deselects it. */
+struct kvm_riscv_pmu_event {
+	__u64 event_idx;	/* Zero if there is no event binding */
+	__u64 event_data;
+	__u64 flags;		/* SBI privilege filters */
+	__u64 value;
+};
+
+struct kvm_riscv_sbi_pmu_state {
+	__u64 num_hw_ctrs;	/* Includes the reserved time index */
+	__u64 num_fw_ctrs;
+	__u64 snapshot_addr;	/* All ones if no snapshot page is registered */
+	__u64 counter_mask;	/* Bit i selects COUNTER(i) */
+	__u64 counter_started;
+	__u64 counter_overflow;
+	__u64 hw_width;		/* Programmable counter width minus one */
+	__u64 reserved;		/* Must be zero */
+};
+
 /* Device Control API: RISC-V AIA */
 #define KVM_DEV_RISCV_APLIC_ALIGN		0x1000
 #define KVM_DEV_RISCV_APLIC_SIZE		0x4000
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 570b6864e94c..2b32277b920e 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -122,8 +122,6 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcpu, bool kvm_sbi_reset)
 	bitmap_zero(vcpu->arch.irqs_pending_mask, KVM_RISCV_VCPU_NR_IRQS);
 	raw_spin_unlock_irqrestore(&vcpu->arch.irqs_pending_lock, flags);
 
-	kvm_riscv_vcpu_pmu_reset(vcpu);
-
 	vcpu->arch.hfence_head = 0;
 	vcpu->arch.hfence_tail = 0;
 	memset(vcpu->arch.hfence_queue, 0, sizeof(vcpu->arch.hfence_queue));
@@ -894,6 +892,11 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 	struct kvm_cpu_trap trap;
 	struct kvm_run *run = vcpu->run;
 
+#ifdef CONFIG_RISCV_PMU_SBI
+	/* No guest entry between staging PMU counters and writing GLOBAL. */
+	if (vcpu_to_pmu(vcpu)->restore)
+		return -EINVAL;
+#endif
 	if (!vcpu->arch.ran_atleast_once)
 		kvm_riscv_vcpu_config_ran_once(vcpu);
 
diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index 174fd062c06b..7091493f8ba7 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -15,6 +15,7 @@
 #include <linux/overflow.h>
 #include <linux/perf/riscv_pmu.h>
 #include <linux/slab.h>
+#include <linux/sizes.h>
 #include <asm/csr.h>
 #include <asm/kvm_isa.h>
 #include <asm/kvm_vcpu_sbi.h>
@@ -384,6 +385,286 @@ static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, unsigned long flags,
 	return 0;
 }
 
+static bool pmu_migratable_event(unsigned int idx, u64 event)
+{
+	int fixed;
+
+	if (event & ~((u64)SBI_PMU_EVENT_IDX_MASK))
+		return false;
+
+	switch (get_event_type(event)) {
+	case SBI_PMU_EVENT_TYPE_HW:
+		if (!event || event >= SBI_PMU_HW_GENERAL_MAX)
+			return false;
+		break;
+	case SBI_PMU_EVENT_TYPE_CACHE:
+		if (get_event_code(event) > U8_MAX ||
+		    kvm_pmu_get_perf_event_config(event, 0) == U64_MAX)
+			return false;
+		break;
+	default:
+		return false;
+	}
+
+	fixed = kvm_pmu_get_fixed_pmc_index(event);
+	return fixed >= 0 ? idx == fixed : idx >= 3;
+}
+
+static u64 pmu_hw_width(struct kvm_pmu *pmu)
+{
+	return pmu->num_hw_ctrs > 3 ? pmu->pmc[3].cinfo.width : 0;
+}
+
+/* Pending imports have no perf resources and are invisible to GET_ONE_REG. */
+struct kvm_pmu_restore {
+	u64 mask;
+	struct kvm_riscv_pmu_event events[RISCV_KVM_MAX_HW_CTRS];
+};
+
+static bool pmu_counter_reg(struct kvm_pmu *pmu, unsigned long idx, unsigned long size)
+{
+	return idx != 1 && idx < pmu->num_hw_ctrs &&
+	       size == sizeof(struct kvm_riscv_pmu_event);
+}
+
+static int pmu_get_event(struct kvm_pmu *pmu, unsigned long idx,
+			 struct kvm_riscv_pmu_event *event)
+{
+	struct kvm_pmc *pmc = &pmu->pmc[idx];
+	u64 enabled, running;
+
+	*event = (struct kvm_riscv_pmu_event) { .value = pmc->counter_val };
+	if (!test_bit(idx, pmu->pmc_in_use))
+		return 0;
+	if (!pmc->perf_event || !pmu_migratable_event(idx, pmc->event_idx))
+		return -EOPNOTSUPP;
+
+	event->event_idx = pmc->event_idx;
+	event->event_data = pmc->event_data;
+	event->flags = pmc->filters;
+	event->value += perf_event_read_value(pmc->perf_event, &enabled, &running);
+	return 0;
+}
+
+int kvm_riscv_vcpu_pmu_get_state(struct kvm_vcpu *vcpu, unsigned long reg_num,
+				 unsigned long size, void *value)
+{
+	struct kvm_riscv_sbi_pmu_state *state = value;
+	struct kvm_pmu *pmu = vcpu_to_pmu(vcpu);
+	unsigned int i;
+
+	if (!IS_ENABLED(CONFIG_64BIT) || !pmu->init_done)
+		return -EINVAL;
+	if (pmu_counter_reg(pmu, reg_num, size))
+		return pmu_get_event(pmu, reg_num, value);
+	if (reg_num != KVM_RISCV_PMU_GLOBAL_IDX || size != sizeof(*state))
+		return -EINVAL;
+
+	*state = (struct kvm_riscv_sbi_pmu_state) {
+		.num_hw_ctrs = pmu->num_hw_ctrs,
+		.num_fw_ctrs = pmu->num_fw_ctrs,
+		.snapshot_addr = pmu->snapshot_addr,
+		.hw_width = pmu_hw_width(pmu),
+	};
+
+	/* SBI PMU STOP with RESET releases the binding but retains the count. */
+	for_each_clear_bit(i, pmu->pmc_in_use, pmu->num_hw_ctrs) {
+		if (i != 1 && pmu->pmc[i].counter_val)
+			state->counter_mask |= BIT_ULL(i);
+	}
+
+	for_each_set_bit(i, pmu->pmc_in_use, RISCV_KVM_MAX_COUNTERS) {
+		struct kvm_pmc *pmc = &pmu->pmc[i];
+
+		/* STOP retains the binding until the guest requests RESET. */
+		if (i >= pmu->num_hw_ctrs)
+			return -EOPNOTSUPP;
+		if (!pmc->perf_event || !pmu_migratable_event(i, pmc->event_idx))
+			return -EOPNOTSUPP;
+		state->counter_mask |= BIT_ULL(i);
+		if (pmc->started)
+			state->counter_started |= BIT_ULL(i);
+		if (test_bit(i, pmu->pmc_overflown))
+			state->counter_overflow |= BIT_ULL(i);
+	}
+
+	return 0;
+}
+
+static int pmu_stage_event(struct kvm_pmu *pmu, unsigned long idx,
+			   const struct kvm_riscv_pmu_event *event)
+{
+	struct kvm_pmu_restore *restore = pmu->restore;
+
+	if (!memchr_inv(event, 0, sizeof(*event))) {
+		if (restore)
+			restore->mask &= ~BIT_ULL(idx);
+		return 0;
+	}
+	if (!event->event_idx) {
+		if (event->event_data || event->flags)
+			return -EINVAL;
+	} else if (!pmu_migratable_event(idx, event->event_idx) ||
+		   (event->flags & ~PMU_FILTER_FLAGS)) {
+		return -EINVAL;
+	}
+
+	if (!restore) {
+		restore = kzalloc_obj(*restore, GFP_KERNEL_ACCOUNT);
+		if (!restore)
+			return -ENOMEM;
+		pmu->restore = restore;
+	}
+	restore->events[idx] = *event;
+	restore->mask |= BIT_ULL(idx);
+	return 0;
+}
+
+/* Import the existing page without clearing guest RAM as SET_SHMEM does. */
+static int pmu_read_snapshot(struct kvm_vcpu *vcpu, gpa_t addr,
+			     struct riscv_pmu_snapshot_data *data)
+{
+	struct kvm_memory_slot *slot;
+	gfn_t gfn = gpa_to_gfn(addr);
+	int ret = -EFAULT;
+
+	kvm_vcpu_srcu_read_lock(vcpu);
+	slot = kvm_vcpu_gfn_to_memslot(vcpu, gfn);
+	if (slot && !kvm_is_error_hva(gfn_to_hva_memslot(slot, gfn)))
+		ret = kvm_vcpu_read_guest(vcpu, addr, data, sizeof(*data));
+	kvm_vcpu_srcu_read_unlock(vcpu);
+	return ret;
+}
+
+static int pmu_install_state(struct kvm_vcpu *vcpu, const struct kvm_riscv_sbi_pmu_state *state,
+			     const struct kvm_pmu_restore *restore)
+{
+	struct kvm_pmu *pmu = vcpu_to_pmu(vcpu);
+	struct riscv_pmu_snapshot_data *data = NULL;
+	struct perf_event *events[RISCV_KVM_MAX_HW_CTRS];
+	unsigned long mask;
+	unsigned int idx, n = 0;
+	int ret;
+
+	if (state->num_hw_ctrs != pmu->num_hw_ctrs ||
+	    state->num_fw_ctrs != pmu->num_fw_ctrs ||
+	    state->hw_width != pmu_hw_width(pmu) ||
+	    state->reserved)
+		return -EINVAL;
+
+	/* Staged slots exclude time and all firmware counters. */
+	if (state->counter_mask != (restore ? restore->mask : 0) ||
+	    ((state->counter_started | state->counter_overflow) & ~state->counter_mask))
+		return -EINVAL;
+
+	mask = state->counter_started | state->counter_overflow;
+	for_each_set_bit(idx, &mask, pmu->num_hw_ctrs) {
+		if (!restore->events[idx].event_idx)
+			return -EINVAL;
+	}
+
+	if (state->snapshot_addr != INVALID_GPA) {
+		if (!IS_ALIGNED(state->snapshot_addr, SZ_4K))
+			return -EINVAL;
+		data = kmalloc_obj(*data, GFP_KERNEL_ACCOUNT);
+		if (!data)
+			return -ENOMEM;
+		ret = pmu_read_snapshot(vcpu, state->snapshot_addr, data);
+		if (ret) {
+			kfree(data);
+			return ret;
+		}
+	}
+
+	/* Allocate disabled events on the destination vCPU thread. */
+	mask = state->counter_mask;
+	for_each_set_bit(idx, &mask, pmu->num_hw_ctrs) {
+		const struct kvm_riscv_pmu_event *event = &restore->events[idx];
+		struct kvm_pmc *pmc = &pmu->pmc[idx];
+
+		if (!event->event_idx)
+			continue;
+
+		events[n] = kvm_pmu_alloc_event(pmc, event->flags, event->event_idx,
+						event->event_data, event->value);
+		if (IS_ERR(events[n])) {
+			ret = PTR_ERR(events[n]);
+			goto release_events;
+		}
+		n++;
+		/*
+		 * Pinned events can fail scheduling even after creation. Host
+		 * counting is excluded and the vCPU has not entered the guest.
+		 */
+		if (state->counter_started & BIT_ULL(pmc->idx)) {
+			perf_event_enable(events[n - 1]);
+			if (READ_ONCE(events[n - 1]->state) == PERF_EVENT_STATE_ERROR) {
+				ret = -ENOSPC;
+				goto release_events;
+			}
+		}
+	}
+
+	/* All checks and fallible operations precede replacement. */
+	kvm_riscv_vcpu_pmu_reset(vcpu);
+	pmu->snapshot_addr = state->snapshot_addr;
+	pmu->sdata = data;
+	n = 0;
+	for_each_set_bit(idx, &mask, pmu->num_hw_ctrs) {
+		const struct kvm_riscv_pmu_event *event = &restore->events[idx];
+		struct kvm_pmc *pmc = &pmu->pmc[idx];
+
+		pmc->counter_val = event->value;
+		if (!event->event_idx)
+			continue;
+
+		pmc->perf_event = events[n++];
+		pmc->event_idx = event->event_idx;
+		pmc->event_data = event->event_data;
+		pmc->filters = event->flags;
+		pmc->started = !!(state->counter_started & BIT_ULL(idx));
+		set_bit(idx, pmu->pmc_in_use);
+		/* The interrupt pending bit is restored separately through SIP. */
+		if (state->counter_overflow & BIT_ULL(idx))
+			set_bit(idx, pmu->pmc_overflown);
+	}
+	return 0;
+
+release_events:
+	while (n)
+		perf_event_release_kernel(events[--n]);
+	kfree(data);
+	return ret;
+}
+
+int kvm_riscv_vcpu_pmu_set_state(struct kvm_vcpu *vcpu, unsigned long reg_num,
+				 unsigned long size, const void *value)
+{
+	struct kvm_pmu *pmu = vcpu_to_pmu(vcpu);
+	struct kvm_pmu_restore *restore;
+	int ret = -EINVAL;
+
+	if (!IS_ENABLED(CONFIG_64BIT) || !pmu->init_done)
+		return -EINVAL;
+	if (vcpu->arch.ran_atleast_once)
+		return -EBUSY;
+
+	if (pmu_counter_reg(pmu, reg_num, size)) {
+		ret = pmu_stage_event(pmu, reg_num, value);
+		if (!ret)
+			return 0;
+	}
+
+	/* A failed import must never leave counters for a later attempt. */
+	restore = pmu->restore;
+	pmu->restore = NULL;
+	if (reg_num == KVM_RISCV_PMU_GLOBAL_IDX &&
+	    size == sizeof(struct kvm_riscv_sbi_pmu_state))
+		ret = pmu_install_state(vcpu, value, restore);
+	kfree(restore);
+	return ret;
+}
+
 int kvm_riscv_vcpu_pmu_incr_fw(struct kvm_vcpu *vcpu, unsigned long fid)
 {
 	struct kvm_pmu *kvpmu = vcpu_to_pmu(vcpu);
@@ -932,7 +1213,10 @@ void kvm_riscv_vcpu_pmu_deinit(struct kvm_vcpu *vcpu)
 	if (!kvpmu)
 		return;
 
-	for_each_set_bit(i, kvpmu->pmc_in_use, RISCV_KVM_MAX_COUNTERS) {
+	kfree(kvpmu->restore);
+	kvpmu->restore = NULL;
+	/* A full PMU reset also drops counts left by SBI PMU STOP with RESET. */
+	for (i = 0; i < kvm_pmu_num_counters(kvpmu); i++) {
 		pmc = &kvpmu->pmc[i];
 		pmc->counter_val = 0;
 		pmc->started = false;
diff --git a/arch/riscv/kvm/vcpu_sbi_pmu.c b/arch/riscv/kvm/vcpu_sbi_pmu.c
index a020d979d179..62cce2b0de5e 100644
--- a/arch/riscv/kvm/vcpu_sbi_pmu.c
+++ b/arch/riscv/kvm/vcpu_sbi_pmu.c
@@ -90,9 +90,39 @@ static unsigned long kvm_sbi_ext_pmu_probe(struct kvm_vcpu *vcpu)
 	return kvpmu->init_done;
 }
 
+static unsigned long pmu_state_count(struct kvm_vcpu *vcpu)
+{
+	struct kvm_pmu *pmu = vcpu_to_pmu(vcpu);
+
+	/* Omit time and include the global register, regardless of usage. */
+	return IS_ENABLED(CONFIG_64BIT) && pmu->init_done ? pmu->num_hw_ctrs : 0;
+}
+
+static int pmu_state_id(struct kvm_vcpu *vcpu, int index, u64 *id)
+{
+	unsigned long count = pmu_state_count(vcpu);
+
+	if (index >= count)
+		return -ENOENT;
+
+	/* A VMM replaying the list in order commits the PMU state last. */
+	if (index == count - 1)
+		*id = KVM_REG_RISCV_SBI_PMU_GLOBAL;
+	else
+		*id = KVM_REG_RISCV_SBI_PMU_COUNTER(index ? index + 1 : 0);
+	return 0;
+}
+
 const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_pmu = {
 	.extid_start = SBI_EXT_PMU,
 	.extid_end = SBI_EXT_PMU,
 	.handler = kvm_sbi_ext_pmu_handler,
 	.probe = kvm_sbi_ext_pmu_probe,
+	.reset = kvm_riscv_vcpu_pmu_reset,
+	.state_reg_subtype = KVM_REG_RISCV_SBI_PMU,
+	.max_state_reg_size = sizeof(struct kvm_riscv_sbi_pmu_state),
+	.get_state_reg_count = pmu_state_count,
+	.get_state_reg_id = pmu_state_id,
+	.get_state_reg = kvm_riscv_vcpu_pmu_get_state,
+	.set_state_reg = kvm_riscv_vcpu_pmu_set_state,
 };
-- 
2.50.1

