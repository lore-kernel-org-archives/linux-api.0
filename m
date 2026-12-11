Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017212;
	b=Lr2zRBwTefsLtZtBxsy0dwXDuh2WfpodvQwOYISA6xAdMxWf47cnfF+xQ0+BrWjALIPv
	 fBVpo3IkNuwdJSQTSkPcFet+FApquDC1u/3CvWg3D3nx3R0npWpU+mT8pSE+bItJwV9n1
	 US9uuvdfAMOSOuQvyE+wUXNWX9DxgnMGi9rljSke3hmLpTwuLNQ17KXBXBkuKGjNNZy0B
	 zj7WxHCsKALMXDV0FaFcr5aG9nPoOarKBYkg0HSbxKvTHZgF5ENYWZQjOwOQWXmuLZZbX
	 Elehr873ab/YeClUc8J3zIQnH3sB15Zt/1ylfyveiZWitV0nxCcVNZN0JhhN6cVQ0dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017212;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r4imw6RW+CF8hTCE1fU8ixuScS1T3C7PKCJ0HGELES8=;
	b=0DWvVSQS/WA2whiMfAT6PxfauTZuvJS35Q5QGbLkn5FI8tCSbBUesrlnBZxAlnI9J5bN
	 GdgY7YDqiE/FTf7AdlczNEIPI4mQemCtjDD7LhOIxkwYghCjd/1QcT2al1JBc90I+k/Fz
	 s+HujkzGIkywp3XAFhQXJvN2mPhOyX84EgXb3IudTR4HZwrngtrY19YdMceVi/1qzui+H
	 x7zvtXvVEOMk+dQeYn3ZBryaceypTyPVC6lNdGKuhqDbfQW+mk/Lp1DCvXTOr1h5X7Y/o
	 Q/dXeSon2GEqIz9qgwSioeA80SnSCEQrcWmO1bWp/j8Rsu9ROGRBMtxbbXXS5cxkm+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OEIK0uGg;
	arc=none smtp.remote-ip=91.218.175.39
Received: from mta0.migadu.com (out-39.mta0.migadu.com [91.218.175.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E25606A6A7
	for <linux-api@vger.kernel.org>; Fri, 11 Dec 2026 19:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E25606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OEIK0uGg
X-Envelope-To: linux-api@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=W7NKiFeYR6Eo1naANL9L9vQSyOQePvbir3RFNj60+os=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797017210; v=1; x=1797622010;
 b=OEIK0uGgVmQHJUH3rlJhtb+tT91jBTTM4nw81m3l4ruqQmcFlWWTAF2Zb/INhEMAAw3ONSfG
 1hAab5ctWaeP8za8Tk01xSqoRGYk20aZNhEZbuRIgkl4jYxsfxIxWhBPJOvHE72dRZUG4iRHINE
 fPILFfKfbIqb2F0sA18OfWKg=
X-Envelope-To: linux-api@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 589b4656915c46d7;
	Fri, 11 Dec 2026 19:26:50 +0000
X-Mizu-Trace-ID: 589b4656915c46d7
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 8/8] selftests: add a waitid_batch() selftest
Date: Fri, 11 Dec 2026 19:26:21 +0000
Message-ID: <20261211192621.1056520-9-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211192621.1056520-1-bradley.morgan@linux.dev>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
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

8 tests. Empty parent gets ECHILD, WNOHANG with a live
child returns 0, a batch of 8 reaps all 8 with the right
status and pids, a partial batch reaps 4 then 2, a
stopped child then a continued child, WNOWAIT reports
each zombie once per call and leaves them there to reap
for real, a mixed batch of 2 exited and 1 stopped, and
bad arguments are all rejected. Skips with
ENOSYS on a kernel without the syscall.

The test builds against the tree headers, since the
system headers do not know the new syscall yet.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 tools/testing/selftests/Makefile              |   1 +
 tools/testing/selftests/wait_batch/Makefile   |   6 +
 .../selftests/wait_batch/wait_batch_test.c    | 327 ++++++++++++++++++
 3 files changed, 334 insertions(+)
 create mode 100644 tools/testing/selftests/wait_batch/Makefile
 create mode 100644 tools/testing/selftests/wait_batch/wait_batch_test.c

diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
index 07c3719f8..bdf2e20a3 100644
--- a/tools/testing/selftests/Makefile
+++ b/tools/testing/selftests/Makefile
@@ -145,6 +145,7 @@ TARGETS += tty
 TARGETS += ublk
 TARGETS += uevent
 TARGETS += user_events
+TARGETS += wait_batch
 TARGETS += vDSO
 TARGETS += mm
 TARGETS += vfio
diff --git a/tools/testing/selftests/wait_batch/Makefile b/tools/testing/selftests/wait_batch/Makefile
new file mode 100644
index 000000000..381377eb1
--- /dev/null
+++ b/tools/testing/selftests/wait_batch/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0
+CFLAGS += -g -std=gnu99 $(KHDR_INCLUDES)
+
+TEST_GEN_PROGS := wait_batch_test
+
+include ../lib.mk
diff --git a/tools/testing/selftests/wait_batch/wait_batch_test.c b/tools/testing/selftests/wait_batch/wait_batch_test.c
new file mode 100644
index 000000000..855681d6e
--- /dev/null
+++ b/tools/testing/selftests/wait_batch/wait_batch_test.c
@@ -0,0 +1,327 @@
+// SPDX-License-Identifier: GPL-2.0
+/* waitid_batch() selftest, reap a batch, status and rusage each. */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+/* sys/wait.h first, its P_ALL enum breaks if linux/wait.h comes first. */
+#include <linux/wait.h>
+
+#include "../kselftest.h"
+
+#ifndef __NR_waitid_batch
+#define __NR_waitid_batch 473
+#endif
+
+static long sys_waitid_batch(int which, pid_t upid,
+			     struct wait_batch_entry *entries,
+			     unsigned int max_entries, int options)
+{
+	return syscall(__NR_waitid_batch, which, upid, entries,
+		       max_entries, options);
+}
+
+static int spawn_exiter(int code)
+{
+	pid_t pid = fork();
+
+	if (pid < 0)
+		ksft_exit_fail_perror("fork");
+	if (pid == 0)
+		_exit(code);
+	return pid;
+}
+
+static int spawn_sleeper(void)
+{
+	pid_t pid = fork();
+
+	if (pid < 0)
+		ksft_exit_fail_perror("fork");
+	if (pid == 0) {
+		for (;;)
+			sleep(5);
+	}
+	return pid;
+}
+
+static int cmp_pid(const void *a, const void *b)
+{
+	pid_t x = *(const pid_t *)a, y = *(const pid_t *)b;
+
+	return (x > y) - (x < y);
+}
+
+static void test_echild_empty(void)
+{
+	struct wait_batch_entry entries[4];
+	long ret;
+
+	ret = sys_waitid_batch(P_ALL, 0, entries, 4, WEXITED | WNOHANG);
+	if (ret == -1 && errno == ENOSYS)
+		ksft_exit_skip("waitid_batch() not in this kernel\n");
+	if (ret == -1 && errno == ECHILD)
+		ksft_test_result_pass("empty parent gets ECHILD\n");
+	else
+		ksft_test_result_fail("empty parent, ret %ld errno %d\n",
+				      ret, errno);
+}
+
+static void test_wnohang_not_ready(void)
+{
+	struct wait_batch_entry entries[4];
+	pid_t pid;
+	long ret;
+	int status;
+
+	pid = fork();
+	if (pid < 0)
+		ksft_exit_fail_perror("fork");
+	if (pid == 0) {
+		sleep(5);
+		_exit(0);
+	}
+
+	ret = sys_waitid_batch(P_ALL, 0, entries, 4, WEXITED | WNOHANG);
+	if (ret == 0)
+		ksft_test_result_pass("WNOHANG with live child returns 0\n");
+	else
+		ksft_test_result_fail("WNOHANG with live child, ret %ld errno %d\n",
+				      ret, errno);
+
+	if (waitpid(pid, &status, 0) != pid)
+		ksft_exit_fail_perror("waitpid cleanup");
+}
+
+static void test_batch_reap(void)
+{
+	struct wait_batch_entry entries[8];
+	pid_t want[8], got[8];
+	int codes[8] = { 1, 2, 3, 4, 5, 6, 7, 8 };
+	long ret;
+	int i, seen[9] = { 0 };
+
+	for (i = 0; i < 8; i++)
+		want[i] = spawn_exiter(codes[i]);
+	/* Let them all turn into zombies first. */
+	usleep(500000);
+
+	ret = sys_waitid_batch(P_ALL, 0, entries, 8, WEXITED);
+	if (ret != 8) {
+		ksft_test_result_fail("batch of 8, ret %ld errno %d\n",
+				      ret, errno);
+		return;
+	}
+	for (i = 0; i < 8; i++) {
+		if (entries[i].cause != CLD_EXITED ||
+		    entries[i].status < 1 || entries[i].status > 8 ||
+		    seen[entries[i].status]) {
+			ksft_test_result_fail("batch entry %d bad, cause %d status %d\n",
+					      i, entries[i].cause,
+					      entries[i].status);
+			return;
+		}
+		seen[entries[i].status] = 1;
+		got[i] = entries[i].pid;
+	}
+	qsort(want, 8, sizeof(pid_t), cmp_pid);
+	qsort(got, 8, sizeof(pid_t), cmp_pid);
+	if (memcmp(want, got, sizeof(want))) {
+		ksft_test_result_fail("batch pids do not match spawned children\n");
+		return;
+	}
+	ksft_test_result_pass("batch of 8 reaped, status and pid all check out\n");
+}
+
+static void test_partial_batch(void)
+{
+	struct wait_batch_entry entries[4];
+	long ret;
+	int i;
+
+	for (i = 0; i < 6; i++)
+		spawn_exiter(40 + i);
+	/* Let them all turn into zombies first. */
+	usleep(500000);
+
+	ret = sys_waitid_batch(P_ALL, 0, entries, 4, WEXITED | WNOHANG);
+	if (ret != 4) {
+		ksft_test_result_fail("partial batch first call, ret %ld errno %d\n",
+				      ret, errno);
+		return;
+	}
+	ret = sys_waitid_batch(P_ALL, 0, entries, 4, WEXITED | WNOHANG);
+	if (ret != 2) {
+		ksft_test_result_fail("partial batch second call, ret %ld errno %d\n",
+				      ret, errno);
+		return;
+	}
+	ksft_test_result_pass("partial batch reaps 4 then 2\n");
+}
+
+static void test_stopped_continued(void)
+{
+	struct wait_batch_entry entries[4];
+	pid_t pid = spawn_sleeper();
+	long ret;
+	int status;
+
+	if (kill(pid, SIGSTOP))
+		ksft_exit_fail_perror("kill SIGSTOP");
+	ret = sys_waitid_batch(P_PID, pid, entries, 4, WSTOPPED);
+	if (ret != 1 || entries[0].pid != pid ||
+	    entries[0].cause != CLD_STOPPED ||
+	    entries[0].status != SIGSTOP) {
+		ksft_test_result_fail("stopped, ret %ld cause %d status %d\n",
+				      ret, entries[0].cause,
+				      entries[0].status);
+		goto cleanup;
+	}
+	if (kill(pid, SIGCONT))
+		ksft_exit_fail_perror("kill SIGCONT");
+	ret = sys_waitid_batch(P_PID, pid, entries, 4, WCONTINUED);
+	if (ret != 1 || entries[0].pid != pid ||
+	    entries[0].cause != CLD_CONTINUED ||
+	    entries[0].status != SIGCONT) {
+		ksft_test_result_fail("continued, ret %ld cause %d status %d\n",
+				      ret, entries[0].cause,
+				      entries[0].status);
+		goto cleanup;
+	}
+	ksft_test_result_pass("stopped then continued, one entry each\n");
+cleanup:
+	kill(pid, SIGKILL);
+	if (waitpid(pid, &status, 0) != pid)
+		ksft_exit_fail_perror("waitpid cleanup");
+}
+
+static void test_wnowait(void)
+{
+	struct wait_batch_entry entries[8];
+	pid_t want[4], got[4];
+	long ret;
+	int i, j, dup = 0;
+
+	for (i = 0; i < 4; i++)
+		want[i] = spawn_exiter(50 + i);
+	/* Let them all turn into zombies first. */
+	usleep(500000);
+
+	for (j = 0; j < 2; j++) {
+		ret = sys_waitid_batch(P_ALL, 0, entries, 8,
+				       WEXITED | WNOWAIT | WNOHANG);
+		if (ret != 4) {
+			ksft_test_result_fail("WNOWAIT call %d, ret %ld errno %d\n",
+					      j, ret, errno);
+			return;
+		}
+		for (i = 0; i < 4; i++)
+			got[i] = entries[i].pid;
+		qsort(want, 4, sizeof(pid_t), cmp_pid);
+		qsort(got, 4, sizeof(pid_t), cmp_pid);
+		if (memcmp(want, got, sizeof(want)))
+			dup++;
+	}
+	if (dup) {
+		ksft_test_result_fail("WNOWAIT pids wrong or duplicated\n");
+		return;
+	}
+	/* Still there to reap for real, thats the whole point. */
+	ret = sys_waitid_batch(P_ALL, 0, entries, 8, WEXITED | WNOHANG);
+	if (ret != 4) {
+		ksft_test_result_fail("reap after WNOWAIT, ret %ld errno %d\n",
+				      ret, errno);
+		return;
+	}
+	ksft_test_result_pass("WNOWAIT reports each zombie once, twice over\n");
+}
+
+static void test_mixed(void)
+{
+	struct wait_batch_entry entries[8];
+	pid_t pid = spawn_sleeper();
+	long ret;
+	int i, exited = 0, stopped = 0, status;
+
+	spawn_exiter(60);
+	spawn_exiter(61);
+	if (kill(pid, SIGSTOP))
+		ksft_exit_fail_perror("kill SIGSTOP");
+	/* Let the exits and the stop all land first. */
+	usleep(500000);
+
+	ret = sys_waitid_batch(P_ALL, 0, entries, 8,
+			       WEXITED | WSTOPPED | WNOHANG);
+	if (ret != 3) {
+		ksft_test_result_fail("mixed batch, ret %ld errno %d\n",
+				      ret, errno);
+		goto cleanup;
+	}
+	for (i = 0; i < ret; i++) {
+		if (entries[i].cause == CLD_EXITED)
+			exited++;
+		else if (entries[i].cause == CLD_STOPPED &&
+			 entries[i].pid == pid)
+			stopped++;
+	}
+	if (exited != 2 || stopped != 1)
+		ksft_test_result_fail("mixed batch, exited %d stopped %d\n",
+				      exited, stopped);
+	else
+		ksft_test_result_pass("mixed batch, 2 exited and 1 stopped\n");
+cleanup:
+	kill(pid, SIGCONT);
+	kill(pid, SIGKILL);
+	if (waitpid(pid, &status, 0) != pid)
+		ksft_exit_fail_perror("waitpid cleanup");
+}
+
+static void test_bad_args(void)
+{
+	struct wait_batch_entry entries[4];
+	long ret;
+	int bad = 0;
+
+	ret = sys_waitid_batch(P_ALL, 0, entries, 4, WNOHANG);
+	if (!(ret == -1 && errno == EINVAL))
+		bad++;
+	ret = sys_waitid_batch(P_ALL, 0, entries, 4, WEXITED | 0x10000000);
+	if (!(ret == -1 && errno == EINVAL))
+		bad++;
+	ret = sys_waitid_batch(P_ALL, 0, entries, 0, WEXITED);
+	if (!(ret == -1 && errno == EINVAL))
+		bad++;
+	ret = sys_waitid_batch(P_ALL, 0, entries, WAIT_BATCH_MAX + 1, WEXITED);
+	if (!(ret == -1 && errno == EINVAL))
+		bad++;
+	ret = sys_waitid_batch(P_ALL, 0, NULL, 4, WEXITED);
+	if (!(ret == -1 && errno == EFAULT))
+		bad++;
+	if (bad)
+		ksft_test_result_fail("%d bad argument cases not rejected\n", bad);
+	else
+		ksft_test_result_pass("bad arguments all rejected\n");
+}
+
+int main(void)
+{
+	ksft_set_plan(8);
+
+	test_echild_empty();
+	test_wnohang_not_ready();
+	test_batch_reap();
+	test_partial_batch();
+	test_stopped_continued();
+	test_wnowait();
+	test_mixed();
+	test_bad_args();
+
+	ksft_finished();
+}
-- 
2.43.0

