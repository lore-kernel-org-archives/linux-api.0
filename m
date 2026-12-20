Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778030;
	b=HwbXrr7C5cATlCJhD8rYoZrlq5FzkrpbcGkb1k9yKPR/uhS6eLucuGE4QPayaJij5uFh
	 9TObJjx/HRghsNidUzWGnFYnqHje4zKSwhoyvCMs0TbC2Y9kRxcm5Dlri/OnFeYdWTEGP
	 6k8cIF3nZ5Vmt4r6yhYzoAkPievmEWaszD5fpTRPEjRWLGr3Oy0tk4gSFCwIMTI0Dmr5m
	 zZxutpK+LmU/IPKRBu4G3qmGixMx3buk5S/LqWPCTniYyNzEJtJeTm+QUTVa/oLaO7noX
	 iDDYwuTLC2466rsv5TeEwG77GKPFjKQ0QjCod03OiZv8EzCY7el7aClCNugGM7m4+Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778030;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d4r7rhjzaKxo6y1/DipDJzo9/7y2MjdemRr9GOi6iQg=;
	b=vqMsjJiDFzRV1kUPSCp2CCJ/kcDcX3YLMCQDhBCRnOVzspgOp53iFC0fyO8DgwlEdHnp
	 6i9jggJQEScfzGbCUzwK0EVMw6USFF5nyOz3FmRp51UJTYAjcFTEdjMvzBEWBblhujwEa
	 BBjp80NNNJrhJFeE87PKj1Zz6muEFbMZwtS3Vm6BpZN+onONPnJPGre9umoG4HUd3Qhrr
	 BaQcjKxugP3aEeNvOD7tN3xakdBjgX/12RWTzBnF2pweTniZgeuqHhODDcPAY9QPHIQsf
	 l0i2OXgg5IKkAH7eRz6jlorD3ccv6eIqBRn2M9NypVRtVh3m0Hai7aD7bpMxvqokmvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eSORJcX2;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206A8606A332;
	Sun, 20 Dec 2026 14:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206A8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eSORJcX2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778019; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=d4r7rhjzaKxo6y1/DipDJzo9/7y2MjdemRr9GOi6iQg=;
	b=eSORJcX25w6O9KE4ng7WP3TaSXN1I+1VYyKqYS73e38O4FI2hRlirwt4JPh8x0NU/O0F3ZjCcg4bL7mDUiUX3iuZvoSziLqXZ1TXVKLxZnc9YOWcA5kMeahgjojFHS0GKHXx67oEJRylScTaln7TNWQbMwdJPiHUqVNAYggsWTY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R511e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi6T_1797778016;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi6T_1797778016 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:46:57 +0800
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
Subject: [RFC PATCH 1/7] RISC-V: KVM: Track auto-started PMU counters
Date: Sun, 20 Dec 2026 22:46:28 +0800
Message-Id: <20261220144634.46306-2-fangyu.yu@linux.alibaba.com>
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

SBI_PMU_CFG_FLAG_AUTO_START enables the perf event without setting
pmc->started. A subsequent COUNTER_STOP can therefore report that
the counter is already stopped while the event is still running.
Saving the started mask would also lose the running state.

Mark the counter started when enabling the event. Clear the flag
when replacing the event or tearing down the PMU so that a new
binding cannot inherit the previous state.

Fixes: 0cb74b65d2e5 ("RISC-V: KVM: Implement perf support without sampling")
Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/kvm/vcpu_pmu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea788619091a..704a67aa5875 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -341,6 +341,7 @@ static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, struct perf_event_att
 	struct perf_event *event;
 
 	kvm_pmu_release_perf_event(pmc);
+	pmc->started = false;
 	attr->config = kvm_pmu_get_perf_event_config(eidx, evtdata);
 	if (flags & SBI_PMU_CFG_FLAG_CLEAR_VALUE) {
 		//TODO: Do we really want to clear the value in hardware counter
@@ -360,8 +361,10 @@ static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, struct perf_event_att
 	}
 
 	pmc->perf_event = event;
-	if (flags & SBI_PMU_CFG_FLAG_AUTO_START)
-		perf_event_enable(pmc->perf_event);
+	if (flags & SBI_PMU_CFG_FLAG_AUTO_START) {
+		perf_event_enable(event);
+		pmc->started = true;
+	}
 
 	return 0;
 }
@@ -932,6 +935,7 @@ void kvm_riscv_vcpu_pmu_deinit(struct kvm_vcpu *vcpu)
 	for_each_set_bit(i, kvpmu->pmc_in_use, RISCV_KVM_MAX_COUNTERS) {
 		pmc = &kvpmu->pmc[i];
 		pmc->counter_val = 0;
+		pmc->started = false;
 		kvm_pmu_release_perf_event(pmc);
 		pmc->event_idx = SBI_PMU_EVENT_IDX_INVALID;
 	}
-- 
2.50.1

