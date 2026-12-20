Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778035;
	b=WQdH5ANSfj2tkkMRk31jna8skdLqa6YmlPhaLiUclCqJTYT49W7dtdpxD5UKNsmHTiuE
	 vhwDTHOa0yJCuWVJ8j7khymr+DZ5IP7MVFNUmDeAHES/1loAQ3kHRlp03uAK2pmya3szQ
	 tAOGv7pde94weoeUbaiomOgmnjliKXta2QOFpq5/JZi9wMvkRPnylX0PkiV16wCVyhYeZ
	 u4Z/TlN9BwclMmNSkwP37wUVOvIdsImEWoSxhb74JdFRFnz347GoRaaeVnxftsmxqNDxw
	 tbVLtDVC26CHur9oloaHeKGV3uw3TGbF0MH98j0fqw6PDeJETI1/vvRgV9kR7R+wKrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778035;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8GW1jBfNuzaeDfYeiRLveSJqeA1Tn3fkcb4GLihF1qM=;
	b=4LAshsnWsRRE2qW8ufnAJs+mmL25P+N8Q4hZiErDZ8rJwGm/LeGuUh8Lz1oVq2Cy1orV
	 BZd1xNvkABGmEglyG5xwpkNNsim+AG4rCxNo7ftko9et3lcw//1/X2V40bN1YJb82IPyF
	 bmHaP+menoPd3iU1tfDKi3N/ZFWxiTuTqHwQQOkkEjfdMOcNyPmKG6SW6PRikgxpDPGj3
	 ynZJiwYLQvX33REL/haJL4Om5Xjdlwz6Zf3ZQMnJXmuaAmp6SvQkofC6K0H8wWoAuvrN5
	 A2J1zC2Ro9+229i3BlDi0Zi+qvgN157EqLdZD/u95W2A03hqoB1S+2konNlvBiVnAsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QgW4+5NQ;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6397660A260D;
	Sun, 20 Dec 2026 14:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6397660A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QgW4+5NQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778022; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=8GW1jBfNuzaeDfYeiRLveSJqeA1Tn3fkcb4GLihF1qM=;
	b=QgW4+5NQDfrK309AMRnbBHqIaNP12sUNlgg4+aK7OJo+fBFXo4lrGPf/rbR8pJMRkoxMExeXkFygyxIuW6X9WWLSJhtl1eHTgyGfzulj720kBP1GLSe+DeeYjAmxS1v9w/mtmpyhPOCJLuILdUtFRetaVlnUBa8V6ytkANWtMB0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi7F_1797778019;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi7F_1797778019 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:47:00 +0800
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
Subject: [RFC PATCH 3/7] RISC-V: KVM: Support larger SBI state registers in ONE_REG
Date: Sun, 20 Dec 2026 22:46:30 +0800
Message-Id: <20261220144634.46306-4-fangyu.yu@linux.alibaba.com>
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

The SBI ONE_REG helpers use temporary scalars of up to eight bytes,
although the extension callbacks already accept a buffer and its
length. SBI PMU migration needs 32 bytes per counter and 64 bytes
for the global state of each vCPU.

Let extensions opt in to larger registers with max_state_reg_size.
Keep the eight-byte default and check both the extension limit and
the 64-byte buffer size before accessing user memory. Each extension
still checks the exact size of its registers.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/include/asm/kvm_vcpu_sbi.h |  2 +
 arch/riscv/kvm/vcpu_sbi.c             | 73 ++++++++-------------------
 2 files changed, 24 insertions(+), 51 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi.h b/arch/riscv/include/asm/kvm_vcpu_sbi.h
index f01a2860c751..bbbf420b3025 100644
--- a/arch/riscv/include/asm/kvm_vcpu_sbi.h
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi.h
@@ -64,6 +64,8 @@ struct kvm_vcpu_sbi_extension {
 	void (*validate)(struct kvm_vcpu *vcpu);
 
 	unsigned long state_reg_subtype;
+	/* Maximum state register size in bytes. Zero retains the u64 limit. */
+	unsigned long max_state_reg_size;
 	unsigned long (*get_state_reg_count)(struct kvm_vcpu *vcpu);
 	int (*get_state_reg_id)(struct kvm_vcpu *vcpu, int index, u64 *reg_id);
 	int (*get_state_reg)(struct kvm_vcpu *vcpu, unsigned long reg_num,
diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
index 1c4f874368fb..bd2e3d6a6d08 100644
--- a/arch/riscv/kvm/vcpu_sbi.c
+++ b/arch/riscv/kvm/vcpu_sbi.c
@@ -450,8 +450,9 @@ int kvm_riscv_vcpu_reg_indices_sbi(struct kvm_vcpu *vcpu, u64 __user *uindices)
 	return count;
 }
 
-static const struct kvm_vcpu_sbi_extension *kvm_vcpu_sbi_find_ext_withstate(struct kvm_vcpu *vcpu,
-									    unsigned long subtype)
+static const struct kvm_vcpu_sbi_extension *
+kvm_vcpu_sbi_find_ext_withstate(struct kvm_vcpu *vcpu, unsigned long subtype,
+				unsigned long size)
 {
 	struct kvm_vcpu_sbi_context *scontext = &vcpu->arch.sbi_context;
 	const struct kvm_riscv_sbi_extension_entry *entry;
@@ -464,6 +465,7 @@ static const struct kvm_vcpu_sbi_extension *kvm_vcpu_sbi_find_ext_withstate(stru
 
 		if (ext->get_state_reg_count &&
 		    ext->state_reg_subtype == subtype &&
+		    size <= (ext->max_state_reg_size ?: sizeof(u64)) &&
 		    scontext->ext_status[entry->ext_idx] == KVM_RISCV_SBI_EXT_STATUS_ENABLED)
 			return ext;
 	}
@@ -471,6 +473,9 @@ static const struct kvm_vcpu_sbi_extension *kvm_vcpu_sbi_find_ext_withstate(stru
 	return NULL;
 }
 
+/* SBI state callbacks can access scalars or larger, naturally aligned records. */
+#define SBI_STATE_REG_MAX_SIZE	KVM_REG_SIZE(KVM_REG_SIZE_U512)
+
 int kvm_riscv_vcpu_set_reg_sbi(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
 {
 	unsigned long __user *uaddr =
@@ -480,40 +485,23 @@ int kvm_riscv_vcpu_set_reg_sbi(struct kvm_vcpu *vcpu, const struct kvm_one_reg *
 					    KVM_REG_RISCV_SBI_STATE);
 	const struct kvm_vcpu_sbi_extension *ext;
 	unsigned long reg_subtype;
-	void *reg_val;
-	u64 data64;
-	u32 data32;
-	u16 data16;
-	u8 data8;
-
-	switch (KVM_REG_SIZE(reg->id)) {
-	case 1:
-		reg_val = &data8;
-		break;
-	case 2:
-		reg_val = &data16;
-		break;
-	case 4:
-		reg_val = &data32;
-		break;
-	case 8:
-		reg_val = &data64;
-		break;
-	default:
-		return -EINVAL;
-	}
+	unsigned long size = KVM_REG_SIZE(reg->id);
+	u64 reg_val[SBI_STATE_REG_MAX_SIZE / sizeof(u64)];
 
-	if (copy_from_user(reg_val, uaddr, KVM_REG_SIZE(reg->id)))
-		return -EFAULT;
+	if (size > sizeof(reg_val))
+		return -EINVAL;
 
 	reg_subtype = reg_num & KVM_REG_RISCV_SUBTYPE_MASK;
 	reg_num &= ~KVM_REG_RISCV_SUBTYPE_MASK;
 
-	ext = kvm_vcpu_sbi_find_ext_withstate(vcpu, reg_subtype);
+	ext = kvm_vcpu_sbi_find_ext_withstate(vcpu, reg_subtype, size);
 	if (!ext || !ext->set_state_reg)
 		return -EINVAL;
 
-	return ext->set_state_reg(vcpu, reg_num, KVM_REG_SIZE(reg->id), reg_val);
+	if (copy_from_user(reg_val, uaddr, size))
+		return -EFAULT;
+
+	return ext->set_state_reg(vcpu, reg_num, size, reg_val);
 }
 
 int kvm_riscv_vcpu_get_reg_sbi(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
@@ -525,42 +513,25 @@ int kvm_riscv_vcpu_get_reg_sbi(struct kvm_vcpu *vcpu, const struct kvm_one_reg *
 					    KVM_REG_RISCV_SBI_STATE);
 	const struct kvm_vcpu_sbi_extension *ext;
 	unsigned long reg_subtype;
-	void *reg_val;
-	u64 data64;
-	u32 data32;
-	u16 data16;
-	u8 data8;
+	unsigned long size = KVM_REG_SIZE(reg->id);
+	u64 reg_val[SBI_STATE_REG_MAX_SIZE / sizeof(u64)] = {};
 	int ret;
 
-	switch (KVM_REG_SIZE(reg->id)) {
-	case 1:
-		reg_val = &data8;
-		break;
-	case 2:
-		reg_val = &data16;
-		break;
-	case 4:
-		reg_val = &data32;
-		break;
-	case 8:
-		reg_val = &data64;
-		break;
-	default:
+	if (size > sizeof(reg_val))
 		return -EINVAL;
-	}
 
 	reg_subtype = reg_num & KVM_REG_RISCV_SUBTYPE_MASK;
 	reg_num &= ~KVM_REG_RISCV_SUBTYPE_MASK;
 
-	ext = kvm_vcpu_sbi_find_ext_withstate(vcpu, reg_subtype);
+	ext = kvm_vcpu_sbi_find_ext_withstate(vcpu, reg_subtype, size);
 	if (!ext || !ext->get_state_reg)
 		return -EINVAL;
 
-	ret = ext->get_state_reg(vcpu, reg_num, KVM_REG_SIZE(reg->id), reg_val);
+	ret = ext->get_state_reg(vcpu, reg_num, size, reg_val);
 	if (ret)
 		return ret;
 
-	if (copy_to_user(uaddr, reg_val, KVM_REG_SIZE(reg->id)))
+	if (copy_to_user(uaddr, reg_val, size))
 		return -EFAULT;
 
 	return 0;
-- 
2.50.1

