Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046064;
	b=CwoNbxzYScbL33kYduflCpHWK54i5H7mDNRDEv3F3a/xBeCUeNgDeZf2twNVRFLxW0ST
	 vwdgoglwaZlPAmUDiHNfX4XB/ide/CvnV9sZ7rSGMS5BKDluLEuDaDKz4Czbibc9D+kme
	 0qxNTA2rAcXonbdnJZtQ5nLdodc5jKO5D2FxIGFVUbr8LL0enksdP1/sMUCp1ivxLaOc4
	 HUI9yDBb/kc2Ukaumpolq0gx7rJRHyJhFjHEtgUwOuCgJK3q8kWb/hOrOGWSviZfnO6Dp
	 rQYhq3ZcXexktsRk0heD4avasKijFSLgz8ASdJAYyVCrfOdZURYmAkSZjKkCbari7bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AtXrN4E8NjhvRSVC5z1O6d0vUSEYsfct57MMXjKQRNw=;
	b=lGXbxHnko2sbsbdFEx2B4L6vOavPQmnXFTllLaA49HqPDXWO7Pv/iMK83meEvsdEAzV4
	 XJSmMCPamsKFR+RE8wMFkNdcpKRPtA0JbVsM2OE1btXtNrYdY7UZ9aphF0UMR6AgNYjcL
	 VmMEp+7fGpNHzq+yaKspP6kIt2q4TUMPIZkMZjQzOg69MSkWerhSUVegSgubXtveshYMT
	 2AM2ln0QgJZM5/JWjszqhl4em97XOVaQoMUp3E6eFN/ATtIOiH/fROyNKBcCltgpfPblE
	 27cIpX43sOfLlba+u9fp9709PNCPeJOZrEdBbDNriCX+pkBirpHIu/zzD48rLP/laBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knSrpJ47;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4CC606A687;
	Wed, 23 Dec 2026 17:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knSrpJ47
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899891F00AE7;
	Wed, 23 Dec 2026 17:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046064;
	bh=AtXrN4E8NjhvRSVC5z1O6d0vUSEYsfct57MMXjKQRNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=knSrpJ4761vK5mVGa/fXvM0ZeIOL/FGY7X2vFfv9Mxsom/acEebco/clqrpiCGiYp
	 eBCHZheosnw6Mg9uph394M0+oEe6li0maZEygE9b89YGzcBCdnAs5LVe+S1DYN9gfi
	 FzKuVHElQ5TG2UU+uIfl48HZ6wVLAu9mIq7Dct1ATHyM1GsrsSaLqzqn+KjIruRJLl
	 1lt/yk96jzQrsaJxD+tutAzJ1I+p/NmsU++SyIGOdraAeD/0MX/F1om15I/JzGr2+r
	 hb7cwe9FxkEq/7e0FUJ61bbx+aDwnl7L+KuS9B/5yR8P5lp+5ol2voVgAbFtRXjR+B
	 Ehu+mdjucSghQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	corbet@lwn.net,
	linux-api@vger.kernel.org,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: graf@amazon.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH v7 6/6] selftests: liveupdate: Test LIVEUPDATE_SESSION_FREEZE across kexec
Date: Wed, 23 Dec 2026 12:14:00 -0500
Message-ID: <20261223171414.2923988-7-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223171414.2923988-1-tatashin@kernel.org>
References: <20261223171414.2923988-1-tatashin@kernel.org>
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

Exercise both one-step and two-step commit in the multi-session VM
test. Check that a committed session rejects further freezes and new
files, and that closing it releases neither its name nor its memfds.

Change a memfd's position between FREEZE and COMMIT and check that
kexec restores the position captured by FREEZE, not the later one.

Verify across kexec that committed sessions and frozen sessions left
open are restored alongside automatically frozen sessions, while a
closed uncommitted session is not. Check that freezing an incoming
session returns -EINVAL.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/luo_multi_session.c  | 150 +++++++++++++++++-
 1 file changed, 148 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_multi_session.c b/tools/testing/selftests/liveupdate/luo_multi_session.c
index aac24a5f5ce3..9fb16d2d456b 100644
--- a/tools/testing/selftests/liveupdate/luo_multi_session.c
+++ b/tools/testing/selftests/liveupdate/luo_multi_session.c
@@ -9,28 +9,103 @@
  * files.
  */
 
+#include <errno.h>
+#include <stdbool.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
 #include <libliveupdate.h>
 
 #define SESSION_EMPTY_1 "multi-test-empty-1"
 #define SESSION_EMPTY_2 "multi-test-empty-2"
 #define SESSION_FILES_1 "multi-test-files-1"
 #define SESSION_FILES_2 "multi-test-files-2"
+#define SESSION_FROZEN_COMMIT "multi-test-frozen-commit"
+#define SESSION_CLOSED "multi-test-closed"
 
 #define MFD1_TOKEN 0x1001
 #define MFD2_TOKEN 0x2002
 #define MFD3_TOKEN 0x3003
+#define MFD_CLOSED_TOKEN 0x4004
+#define MFD_FROZEN_COMMIT_TOKEN 0x5005
+#define MFD_CHECK_TOKEN 0x6006
+#define MFD_EXTRA_TOKEN 0x7007
+
+#define MFD_FREEZE_POS 111
+#define MFD_COMMIT_POS 222
 
 #define MFD1_DATA "Data for session files 1"
 #define MFD2_DATA "First file for session files 2"
 #define MFD3_DATA "Second file for session files 2"
+#define MFD_CLOSED_DATA "Closed session data"
+#define MFD_FROZEN_COMMIT_DATA "Two-step frozen then committed data"
 
 #define STATE_SESSION_NAME "kexec_multi_state"
 #define STATE_MEMFD_TOKEN 998
 
+static void expect_error(int ret, int expected, const char *op, const char *name)
+{
+	if (ret != expected)
+		ksft_exit_fail_msg("%s '%s': expected %d, got %d\n",
+				   op, name, expected, ret);
+}
+
+/* COMMIT retains the session until reboot, so only test it in the VM. */
+static void commit_and_check(int luo_fd, int session_fd, const char *name,
+			     bool freeze_first)
+{
+	int mfd, extra_fd, check_fd;
+
+	/* Keep this memfd open to check ownership after closing the session. */
+	mfd = memfd_create("commit-check", 0);
+	if (mfd < 0 || luo_session_preserve_fd(session_fd, mfd, MFD_CHECK_TOKEN))
+		fail_exit("Failed to preserve check memfd for '%s'", name);
+
+	if (freeze_first) {
+		if (lseek(mfd, MFD_FREEZE_POS, SEEK_SET) != MFD_FREEZE_POS)
+			fail_exit("Set position before freezing '%s'", name);
+		if (luo_session_freeze(session_fd, 0))
+			fail_exit("Failed to freeze '%s'", name);
+		expect_error(luo_session_freeze(session_fd, 0), -EBUSY,
+			     "repeat freeze on", name);
+
+		/* COMMIT must not take a second snapshot. */
+		if (lseek(mfd, MFD_COMMIT_POS, SEEK_SET) != MFD_COMMIT_POS)
+			fail_exit("Change position after freezing '%s'", name);
+	}
+
+	if (luo_session_freeze(session_fd, LIVEUPDATE_SESSION_FREEZE_COMMIT))
+		fail_exit("Failed to commit '%s'", name);
+	expect_error(luo_session_freeze(session_fd, 0), -EBUSY,
+		     "freeze committed session", name);
+	expect_error(luo_session_freeze(session_fd, LIVEUPDATE_SESSION_FREEZE_COMMIT),
+		     -EBUSY, "repeat commit on", name);
+
+	extra_fd = memfd_create("extra", 0);
+	if (extra_fd < 0)
+		fail_exit("Failed to create extra memfd for '%s'", name);
+	expect_error(luo_session_preserve_fd(session_fd, extra_fd, MFD_EXTRA_TOKEN),
+		     -EBUSY, "add file to committed session", name);
+	close(extra_fd);
+	if (close(session_fd))
+		fail_exit("Failed to close committed session '%s'", name);
+
+	expect_error(luo_create_session(luo_fd, name), -EEXIST,
+		     "reuse session name", name);
+	check_fd = luo_create_session(luo_fd, "commit-check");
+	if (check_fd < 0)
+		fail_exit("Failed to create check session for '%s'", name);
+	expect_error(luo_session_preserve_fd(check_fd, mfd, MFD_CHECK_TOKEN),
+		     -EBUSY, "reuse memfd from committed session", name);
+	close(check_fd);
+	close(mfd);
+}
+
 /* Stage 1: Executed before the kexec reboot. */
 static void run_stage_1(int luo_fd)
 {
 	int s_empty1_fd, s_empty2_fd, s_files1_fd, s_files2_fd;
+	int s_frozen_commit_fd, s_closed_fd;
 
 	ksft_print_msg("[STAGE 1] Starting pre-kexec setup for multi-session test...\n");
 
@@ -57,8 +132,10 @@ static void run_stage_1(int luo_fd)
 		fail_exit("create_and_preserve_memfd for token %#x",
 			  MFD1_TOKEN);
 	}
+	if (luo_session_freeze(s_files1_fd, 0) < 0)
+		fail_exit("luo_session_freeze for '%s'", SESSION_FILES_1);
 
-	ksft_print_msg("[STAGE 1] Creating session '%s' with two memfds...\n",
+	ksft_print_msg("[STAGE 1] Creating session '%s' for single-step commit...\n",
 		       SESSION_FILES_2);
 
 	s_files2_fd = luo_create_session(luo_fd, SESSION_FILES_2);
@@ -72,6 +149,34 @@ static void run_stage_1(int luo_fd)
 		fail_exit("create_and_preserve_memfd for token %#x",
 			  MFD3_TOKEN);
 	}
+	commit_and_check(luo_fd, s_files2_fd, SESSION_FILES_2, false);
+
+	ksft_print_msg("[STAGE 1] Creating session '%s' for two-step freeze and commit...\n",
+		       SESSION_FROZEN_COMMIT);
+	s_frozen_commit_fd = luo_create_session(luo_fd, SESSION_FROZEN_COMMIT);
+	if (s_frozen_commit_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_FROZEN_COMMIT);
+	if (create_and_preserve_memfd(s_frozen_commit_fd,
+				      MFD_FROZEN_COMMIT_TOKEN,
+				      MFD_FROZEN_COMMIT_DATA) < 0) {
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_FROZEN_COMMIT_TOKEN);
+	}
+	commit_and_check(luo_fd, s_frozen_commit_fd, SESSION_FROZEN_COMMIT, true);
+
+	ksft_print_msg("[STAGE 1] Creating frozen uncommitted session '%s' and closing FD...\n",
+		       SESSION_CLOSED);
+	s_closed_fd = luo_create_session(luo_fd, SESSION_CLOSED);
+	if (s_closed_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_CLOSED);
+	if (create_and_preserve_memfd(s_closed_fd, MFD_CLOSED_TOKEN,
+				      MFD_CLOSED_DATA) < 0) {
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_CLOSED_TOKEN);
+	}
+	if (luo_session_freeze(s_closed_fd, 0) < 0)
+		fail_exit("luo_session_freeze for '%s'", SESSION_CLOSED);
+	close(s_closed_fd);
 
 	close(luo_fd);
 	daemonize_and_wait();
@@ -81,7 +186,9 @@ static void run_stage_1(int luo_fd)
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
 	int s_empty1_fd, s_empty2_fd, s_files1_fd, s_files2_fd;
-	int mfd1, mfd2, mfd3, stage;
+	int s_frozen_commit_fd;
+	int mfd1, mfd2, mfd3, mfd_fc, stage;
+	off_t pos;
 
 	ksft_print_msg("[STAGE 2] Starting post-kexec verification...\n");
 
@@ -91,6 +198,11 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  stage);
 	}
 
+	ksft_print_msg("[STAGE 2] Verifying closed uncommitted session '%s' was not preserved...\n",
+		       SESSION_CLOSED);
+	expect_error(luo_retrieve_session(luo_fd, SESSION_CLOSED), -ENOENT,
+		     "retrieve closed uncommitted session", SESSION_CLOSED);
+
 	ksft_print_msg("[STAGE 2] Retrieving all sessions...\n");
 	s_empty1_fd = luo_retrieve_session(luo_fd, SESSION_EMPTY_1);
 	if (s_empty1_fd < 0)
@@ -108,6 +220,15 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (s_files2_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_FILES_2);
 
+	s_frozen_commit_fd = luo_retrieve_session(luo_fd,
+						  SESSION_FROZEN_COMMIT);
+	if (s_frozen_commit_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'",
+			  SESSION_FROZEN_COMMIT);
+
+	expect_error(luo_session_freeze(s_files2_fd, 0), -EINVAL,
+		     "freeze incoming session", SESSION_FILES_2);
+
 	ksft_print_msg("[STAGE 2] Verifying contents of session '%s'...\n",
 		       SESSION_FILES_1);
 	mfd1 = restore_and_verify_memfd(s_files1_fd, MFD1_TOKEN, MFD1_DATA);
@@ -128,6 +249,27 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 		fail_exit("restore_and_verify_memfd for token %#x", MFD3_TOKEN);
 	close(mfd3);
 
+	ksft_print_msg("[STAGE 2] Verifying contents of session '%s'...\n",
+		       SESSION_FROZEN_COMMIT);
+	mfd_fc = restore_and_verify_memfd(s_frozen_commit_fd,
+					  MFD_FROZEN_COMMIT_TOKEN,
+					  MFD_FROZEN_COMMIT_DATA);
+	if (mfd_fc < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_FROZEN_COMMIT_TOKEN);
+	close(mfd_fc);
+
+	mfd_fc = luo_session_retrieve_fd(s_frozen_commit_fd, MFD_CHECK_TOKEN);
+	if (mfd_fc < 0)
+		fail_exit("Retrieve check memfd for '%s'", SESSION_FROZEN_COMMIT);
+	pos = lseek(mfd_fc, 0, SEEK_CUR);
+	if (pos < 0)
+		fail_exit("Read restored position");
+	if (pos != MFD_FREEZE_POS)
+		ksft_exit_fail_msg("Expected freeze position %d, got %lld\n",
+				   MFD_FREEZE_POS, (long long)pos);
+	close(mfd_fc);
+
 	ksft_print_msg("[STAGE 2] Test data verified successfully.\n");
 
 	ksft_print_msg("[STAGE 2] Finalizing all test sessions...\n");
@@ -147,6 +289,10 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 		fail_exit("luo_session_finish for '%s'", SESSION_FILES_2);
 	close(s_files2_fd);
 
+	if (luo_session_finish(s_frozen_commit_fd) < 0)
+		fail_exit("luo_session_finish for '%s'", SESSION_FROZEN_COMMIT);
+	close(s_frozen_commit_fd);
+
 	ksft_print_msg("[STAGE 2] Finalizing state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
 		fail_exit("luo_session_finish for state session");
-- 
2.98.0.rc2.307.g244b56dba8-goog

