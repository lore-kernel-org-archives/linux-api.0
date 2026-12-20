Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778039;
	b=gvM6b3QvgK+RbbEKUXxIaZPjOmSWEcxT5mu1ERo4xcGxp0OIDm6Y9X8cQSgqkuQdxzYl
	 FSTeRyKMg/GnzvHMlEbF+CgZmL6TavfBRJGC5nFCoi64o2HDfJ3R/JebEDudJ7Y+DxM/X
	 ySyFjqjhhmFji59Osq/qbs7P7RlK0xcXtq1T9GRwjLNnhy27xTNx0qMVQM+UbvvI0UKPV
	 3kTsyMQzsWGcNapyQzcLH6hRA3wSTa5OEPA3yhAG4FjoL42A3QhPvIVHS7hmVOfaXIPQ2
	 kayr8LHBjKleP2/RKok+YgFPrvdk99yIDNuq1M9FDSJLg4FWm490t2mgP9HFcMnalWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778039;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UKcJQlStpdOeKdhsC+3BkWnhu6tEH+WyN7zGf2W1Ohw=;
	b=NCppZUI613C07+YmPf2wl2Kb0LoagrRoO2vaDGZIHhV01YOXVEslq5NjKgq0Knv5qVp8
	 LOxWAzG0S6comDnUL9Za6Tckn7qhe4+r3EGI1KQNiVYleWaqa0zWm6p2r3jfRf+ypuFeJ
	 6VBvpn93E2zCYB1jZ/wyGBVRQ4OyXO0TcWhtKjAAwN0LGUfKvplZ34hI9Zb/HscacYtKK
	 FR9z5DjNn+1/tA7m1mbRZVVJPOsjSloqPXfJNTUplUpj22oTTSKNSjPgIK0qjfk1omQBy
	 J7OliuMcTNhRnxqXNT3cGMyLyWi3fAi8Uxz5nxhE58mWeARRoHH1azG9SaK+7a+zfrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eqNJMZYL;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5323A606A335;
	Sun, 20 Dec 2026 14:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5323A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eqNJMZYL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778028; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=UKcJQlStpdOeKdhsC+3BkWnhu6tEH+WyN7zGf2W1Ohw=;
	b=eqNJMZYLEvk/eILrCUl7d8jfcMnZiPuM8Xe9tJdM3vHxrh2FOll6dce3oY6jiym7T8uuqJOgbbRGOvZ0JLbLoYcbCNtYV+HKhXcNvuB7Qybond0Z0q0TsdW5bJjPfTqM9Du8PH9j9aqQxMh0DgFiqrP/HIqOs9J+2GHVbX5xD7w=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R951e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi9U_1797778025;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi9U_1797778025 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:47:06 +0800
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
Subject: [RFC PATCH 7/7] KVM: riscv: selftests: Test SBI PMU state save and restore
Date: Sun, 20 Dec 2026 22:46:34 +0800
Message-Id: <20261220144634.46306-8-fangyu.yu@linux.alibaba.com>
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

Extend sbi_pmu_test with a state subtest. Save the PMU registers of
a guest with cycle running and instret stopped, then restore them on
a fresh vCPU. Check that an incomplete set of counters is rejected
and that userspace can retry the restore.

Verify that cycle keeps counting and instret retains its value until
restarted. Take a snapshot without registering the shared page again
to check that KVM restored the snapshot GPA.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 .../selftests/kvm/riscv/sbi_pmu_test.c        | 120 +++++++++++++++++-
 1 file changed, 117 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/kvm/riscv/sbi_pmu_test.c b/tools/testing/selftests/kvm/riscv/sbi_pmu_test.c
index 20388f0b959d..aa4ae32296b3 100644
--- a/tools/testing/selftests/kvm/riscv/sbi_pmu_test.c
+++ b/tools/testing/selftests/kvm/riscv/sbi_pmu_test.c
@@ -38,6 +38,9 @@ static bool illegal_handler_invoked;
 #define SBI_PMU_TEST_EVENTS	BIT(1)
 #define SBI_PMU_TEST_SNAPSHOT	BIT(2)
 #define SBI_PMU_TEST_OVERFLOW	BIT(3)
+#define SBI_PMU_TEST_STATE	BIT(4)
+#define SBI_PMU_TEST_ALL	(SBI_PMU_TEST_BASIC | SBI_PMU_TEST_EVENTS | \
+				 SBI_PMU_TEST_SNAPSHOT | SBI_PMU_TEST_OVERFLOW | SBI_PMU_TEST_STATE)
 
 #define SBI_PMU_OVERFLOW_IRQNUM_DEFAULT 5
 struct test_args {
@@ -661,11 +664,118 @@ static void test_vm_events_overflow(void *guest_code)
 	test_vm_destroy(vm);
 }
 
+static void guest_pmu_save(void)
+{
+	update_counter_info(get_num_counters());
+	snapshot_set_shmem(snapshot_gpa, 0);
+
+	/* Leave cycle running and instret stopped with a nonzero count. */
+	get_counter_index(0, BIT(0), SBI_PMU_CFG_FLAG_AUTO_START, SBI_PMU_HW_CPU_CYCLES);
+	get_counter_index(0, BIT(2), 0, SBI_PMU_HW_INSTRUCTIONS);
+	start_counter(2, SBI_PMU_START_FLAG_SET_INIT_VALUE, 100);
+	dummy_func_loop(10000);
+	stop_counter(2, 0);
+	GUEST_SYNC(0);
+}
+
+static void guest_pmu_restore(unsigned long cycles, unsigned long instret)
+{
+	struct riscv_pmu_snapshot_data *data = snapshot_gva;
+	unsigned long now = csr_read(CSR_CYCLE);
+
+	GUEST_ASSERT(now >= cycles);
+	dummy_func_loop(10000);
+	GUEST_ASSERT(csr_read(CSR_CYCLE) > now);
+	GUEST_ASSERT_EQ(csr_read(CSR_INSTRET), instret);
+
+	/* Use the restored binding and snapshot page without configuring either. */
+	start_counter(2, 0, 0);
+	dummy_func_loop(10000);
+	stop_counter(2, SBI_PMU_STOP_FLAG_TAKE_SNAPSHOT);
+	GUEST_ASSERT(READ_ONCE(data->ctr_values[0]) > instret);
+	GUEST_ASSERT_EQ(READ_ONCE(data->ctr_values[0]), csr_read(CSR_INSTRET));
+	GUEST_DONE();
+}
+
+static bool has_pmu_state(struct kvm_vcpu *vcpu)
+{
+	struct kvm_reg_list *list = vcpu_get_reg_list(vcpu);
+	bool found = false;
+	unsigned int i;
+
+	for (i = 0; i < list->n; i++) {
+		if (list->reg[i] == KVM_REG_RISCV_SBI_PMU_GLOBAL) {
+			found = true;
+			break;
+		}
+	}
+	free(list);
+	return found;
+}
+
+static void test_vm_pmu_state(void)
+{
+	struct kvm_riscv_sbi_pmu_state state;
+	struct kvm_riscv_pmu_event cycles, instret;
+	struct kvm_one_reg global = {
+		.id = KVM_REG_RISCV_SBI_PMU_GLOBAL, .addr = (u64)&state,
+	};
+	struct kvm_one_reg cycle_reg = {
+		.id = KVM_REG_RISCV_SBI_PMU_COUNTER(0), .addr = (u64)&cycles,
+	};
+	struct kvm_one_reg instret_reg = {
+		.id = KVM_REG_RISCV_SBI_PMU_COUNTER(2), .addr = (u64)&instret,
+	};
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	int ret;
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_pmu_save);
+	if (!has_pmu_state(vcpu)) {
+		test_vm_destroy(vm);
+		if ((SBI_PMU_TEST_ALL & ~targs.disabled_tests) == SBI_PMU_TEST_STATE)
+			ksft_exit_skip("SBI PMU state not available\n");
+		print_skip("SBI PMU state not available");
+		return;
+	}
+
+	test_vm_setup_snapshot_mem(vm, vcpu);
+	run_vcpu(vcpu);
+
+	vcpu_ioctl(vcpu, KVM_GET_ONE_REG, &global);
+	TEST_ASSERT_EQ(state.counter_mask, BIT(0) | BIT(2));
+	TEST_ASSERT_EQ(state.counter_started, BIT(0));
+	TEST_ASSERT_EQ(state.snapshot_addr, snapshot_gpa);
+	vcpu_ioctl(vcpu, KVM_GET_ONE_REG, &cycle_reg);
+	vcpu_ioctl(vcpu, KVM_GET_ONE_REG, &instret_reg);
+	TEST_ASSERT_EQ(cycles.event_idx, SBI_PMU_HW_CPU_CYCLES);
+	TEST_ASSERT_EQ(instret.event_idx, SBI_PMU_HW_INSTRUCTIONS);
+	TEST_ASSERT(cycles.value, "Auto-started counter did not advance");
+	TEST_ASSERT(instret.value >= 100, "Lost stopped counter value");
+	test_vm_destroy(vm);
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_pmu_restore);
+	test_vm_setup_snapshot_mem(vm, vcpu);
+	vcpu_args_set(vcpu, 2, cycles.value, instret.value);
+
+	/* GLOBAL must reject an incomplete restore and allow a full retry. */
+	vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &cycle_reg);
+	ret = __vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &global);
+	TEST_ASSERT(ret == -1 && errno == EINVAL, "Expected incomplete restore to fail");
+
+	vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &cycle_reg);
+	vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &instret_reg);
+	vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &global);
+	run_vcpu(vcpu);
+	test_vm_destroy(vm);
+	pr_info("SBI PMU state restore test : PASS\n");
+}
+
 static void test_print_help(char *name)
 {
 	pr_info("Usage: %s [-h] [-t <test name>] [-n <number of LCOFI interrupt for overflow test>]\n",
 		name);
-	pr_info("\t-t: Test to run (default all). Available tests are 'basic', 'events', 'snapshot', 'overflow'\n");
+	pr_info("\t-t: Test to run (default all): basic, events, snapshot, overflow, state\n");
 	pr_info("\t-n: Number of LCOFI interrupt to trigger for each event in overflow test (default: %d)\n",
 		SBI_PMU_OVERFLOW_IRQNUM_DEFAULT);
 	pr_info("\t-h: print this help screen\n");
@@ -674,8 +784,7 @@ static void test_print_help(char *name)
 static bool parse_args(int argc, char *argv[])
 {
 	int opt;
-	int temp_disabled_tests = SBI_PMU_TEST_BASIC | SBI_PMU_TEST_EVENTS | SBI_PMU_TEST_SNAPSHOT |
-				  SBI_PMU_TEST_OVERFLOW;
+	int temp_disabled_tests = SBI_PMU_TEST_ALL;
 	int overflow_interrupts = 0;
 
 	while ((opt = getopt(argc, argv, "ht:n:")) != -1) {
@@ -689,6 +798,8 @@ static bool parse_args(int argc, char *argv[])
 				temp_disabled_tests &= ~SBI_PMU_TEST_SNAPSHOT;
 			else if (!strncmp("overflow", optarg, 8))
 				temp_disabled_tests &= ~SBI_PMU_TEST_OVERFLOW;
+			else if (!strcmp("state", optarg))
+				temp_disabled_tests &= ~SBI_PMU_TEST_STATE;
 			else
 				goto done;
 			targs.disabled_tests = temp_disabled_tests;
@@ -745,5 +856,8 @@ int main(int argc, char *argv[])
 		pr_info("SBI PMU event verification with overflow test : PASS\n");
 	}
 
+	if (!(targs.disabled_tests & SBI_PMU_TEST_STATE))
+		test_vm_pmu_state();
+
 	return 0;
 }
-- 
2.50.1

