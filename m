Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778038;
	b=sRv+kTC5G1Mm4m6L8ekJgDuZ/fxpT53F/S6ut3dN0Sj1doWuNnUqzOziZ3la7VOpNZ7g
	 ewVhyMUfdVvvXSwQnqYajJQBRRa1cmUTJVne7q81+jDgNDmK4Y2pg8G6eAXjRjPgRNVri
	 iPlF40fWy6CWpIddieCOdZIvX6+4XC63YAr9n20f3+8NNqXCg0900Xtu6kVXwKW9orCia
	 IznzWeEL5NTnMex0PGuq27GZG1s4wBZOUNACeUIu/ZcQjY6Wr0la8H8K0zG46uNJce/8O
	 rEhnLmV+xgVcyB/krt/TtewQqGHh4sBEvO4gKJExwUlHXPL4SHDAO91ytegL5QyiJoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778038;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PlRRr2vzGMkc4O/ieXfmmNxG68OeE0Rl/kP3vVYfdLQ=;
	b=hLC3ZP62ON/g1T0L/UBE88wPBluiz+lyB+sBifUsdTLDMunPpfHWdWmcWNkUnEtOXpFW
	 6e1aFX2OD0Hxo6gXdZPUDb1+t0VjLUBiVECUMmP4NChICC+T+0srlmEnlDe2CDiTvBlUS
	 WxJAZqyJJLrdzHQn0XoGIlPXuhQ6wFZcu0Vyleh2cMa45DbGMHaTj6f0NuGo9Vm3k44HG
	 bWljxAMUNCFXrFrBkNBs0nnoKsYx3ecXncLD4eeQpczdxiMdhkP1TxpjXQPdDF0LRIUhv
	 hK8Atmm746nUDkeBNREG3V7U5D16wj4voBH5UZT9B311nUfjHviouPzcMbqNKwE7ONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Al9sJ8x4;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E63606A6A2;
	Sun, 20 Dec 2026 14:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E63606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Al9sJ8x4
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778027; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=PlRRr2vzGMkc4O/ieXfmmNxG68OeE0Rl/kP3vVYfdLQ=;
	b=Al9sJ8x47FueFtkUqciKuNjkcRcTCpg4BKKpGY8BXmiUSx4o4foiX82Bkf2ZkC/ZxH0ec6oQv32eFMoCdiG9hARy4xX62qXglp2WOEnovZmj7tFq5ugfvb15KNpkOQLc6ueAteUFggR6GkXfj6HdCagRTN3fKDBWUsZRFZiyj78=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R571e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi8W_1797778023;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi8W_1797778023 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:47:05 +0800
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
Subject: [RFC PATCH 6/7] KVM: riscv: selftests: Add SBI PMU state to get-reg-list test
Date: Sun, 20 Dec 2026 22:46:33 +0800
Message-Id: <20261220144634.46306-7-fangyu.yu@linux.alibaba.com>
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

The number of PMU hardware slots depends on the virtual PMU layout.
Read the global state after enabling the extension and build the
expected counter register list from the reported number of slots.
Exclude the time CSR and print symbolic names for the PMU registers.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 .../selftests/kvm/riscv/get-reg-list.c        | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/riscv/get-reg-list.c b/tools/testing/selftests/kvm/riscv/get-reg-list.c
index 71e5969142b3..8ff5e284134f 100644
--- a/tools/testing/selftests/kvm/riscv/get-reg-list.c
+++ b/tools/testing/selftests/kvm/riscv/get-reg-list.c
@@ -281,6 +281,19 @@ void finalize_vcpu(struct kvm_vcpu *vcpu, struct vcpu_reg_list *c)
 
 		/* Try to enable the desired extension */
 		__vcpu_set_reg(vcpu, feature, 1);
+		if (s->feature_type == VCPU_FEATURE_SBI_EXT &&
+		    s->feature == KVM_RISCV_SBI_EXT_PMU) {
+			struct kvm_riscv_sbi_pmu_state pmu;
+
+			rc = __vcpu_get_reg(vcpu, KVM_REG_RISCV_SBI_PMU_GLOBAL, &pmu);
+			__TEST_REQUIRE(!rc, "No SBI PMU migration state");
+			TEST_ASSERT(pmu.num_hw_ctrs <= KVM_RISCV_PMU_MAX_HW_CTRS,
+				    "Invalid PMU counter count");
+			s->regs_n = 2;
+			for (int j = 0; j < pmu.num_hw_ctrs; j++)
+				if (j != 1)
+					s->regs[s->regs_n++] = KVM_REG_RISCV_SBI_PMU_COUNTER(j);
+		}
 
 skip:
 		/* Double check whether the desired extension was enabled */
@@ -812,6 +825,16 @@ void print_reg(const char *prefix, __u64 id)
 	TEST_ASSERT((id & KVM_REG_ARCH_MASK) == KVM_REG_RISCV,
 		    "%s: KVM_REG_RISCV missing in reg id: 0x%llx", prefix, id);
 
+	if (id == KVM_REG_RISCV_SBI_PMU_GLOBAL) {
+		printf("\tKVM_REG_RISCV_SBI_PMU_GLOBAL,\n");
+		return;
+	}
+
+	if ((id & ~0xffffULL) == KVM_REG_RISCV_SBI_PMU_COUNTER(0)) {
+		printf("\tKVM_REG_RISCV_SBI_PMU_COUNTER(%llu),\n", id & 0xffffULL);
+		return;
+	}
+
 	switch (id & KVM_REG_SIZE_MASK) {
 	case KVM_REG_SIZE_U32:
 		reg_size = "KVM_REG_SIZE_U32";
@@ -961,6 +984,12 @@ static __u64 sbi_base_regs[] = {
 	KVM_REG_RISCV | KVM_REG_SIZE_ULONG | KVM_REG_RISCV_SBI_EXT | KVM_REG_RISCV_SBI_SINGLE | KVM_RISCV_SBI_EXT_VENDOR,
 };
 
+static __u64 sbi_pmu_regs[1 + KVM_RISCV_PMU_MAX_HW_CTRS] = {
+	KVM_REG_RISCV | KVM_REG_SIZE_ULONG | KVM_REG_RISCV_SBI_EXT |
+		KVM_REG_RISCV_SBI_SINGLE | KVM_RISCV_SBI_EXT_PMU,
+	KVM_REG_RISCV_SBI_PMU_GLOBAL,
+};
+
 static __u64 sbi_sta_regs[] = {
 	KVM_REG_RISCV | KVM_REG_SIZE_ULONG | KVM_REG_RISCV_SBI_EXT | KVM_REG_RISCV_SBI_SINGLE | KVM_RISCV_SBI_EXT_STA,
 	KVM_REG_RISCV | KVM_REG_SIZE_ULONG | KVM_REG_RISCV_SBI_STATE | KVM_REG_RISCV_SBI_STA | KVM_REG_RISCV_SBI_STA_REG(shmem_lo),
@@ -1225,7 +1254,7 @@ static struct vcpu_reg_list config_sbi_##ext = {		\
 
 KVM_SBI_EXT_SUBLIST_CONFIG(base, V01);
 KVM_SBI_EXT_SUBLIST_CONFIG(sta, STA);
-KVM_SBI_EXT_SIMPLE_CONFIG(pmu, PMU);
+KVM_SBI_EXT_SUBLIST_CONFIG(pmu, PMU);
 KVM_SBI_EXT_SIMPLE_CONFIG(dbcn, DBCN);
 KVM_SBI_EXT_SIMPLE_CONFIG(susp, SUSP);
 KVM_SBI_EXT_SIMPLE_CONFIG(mpxy, MPXY);
-- 
2.50.1

