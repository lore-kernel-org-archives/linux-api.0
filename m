Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456120;
	b=jjIkb9/S0DTGWIJ9wCAZd3tVIeZ70ebRo3qwj4Ma6A3ddwEj5Y9CaZuReATTTpKJ7QM9
	 +qRFX5u1/JlGWAIb8JEd3qQZhub8DrwgxR4yQXfLeO5S7NbIfojVOFpoy/zFFHbkQfXER
	 Ukv8ppLMCMCskwoYvnw/5/ko6zSES5QKkl0BuUj2YpFrNZmaSWsiEXs33pRm0xP5AKQ9V
	 RhqtwpZWPaY4RnwQJ2BXFP+xZWf0hpuY5+AGMh2Zgi2EJn517vz0hwkbHlKZa6iqNtVYw
	 Ut1PW9YSqrZA4D3GHqdVFyByhAbfHSzAUc8D6L9OISgxa/Go51BUQpZ8HW9AeD3xYWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456120;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=9LEesZi50IDEzIQLbR0/cELOsDDLZ3F8HJlEjpWHfIg=;
	b=sYM+EJBhzFRY0b45+KEHyyHyOjZqJlF01jJW1/blw6wggm4pZY2MKNqcTwIY7dN3micm
	 HqLVkqJZLueyMvvoJ6AJ5x32+r1fcI5SJtLVcPVeB7YsEURqqfon3zcZ/ihHkpgohYJGs
	 cIfsuZRd6RLoUoOdvmIpoFDVqVZRJmawAc6sSYv+lLB4X9BKf3f5kg8i7von8jeotoFTU
	 f4Mr3r7YPOhRMjnIMBw7v3zBNrY8sZG4WGJ4uyTJrf0ADueLQJHF3fy+XM3DxllyP2Ss+
	 BgOszOO4aLIrh298HZ4+gMTIxbn/O7yok09OSQeiL08qUkiFsl9XHzGAiw5s0bcDQGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=qnzoh+wR;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E43606A321;
	Wed, 16 Dec 2026 21:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E43606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=qnzoh+wR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=9LEesZi50IDEzIQLbR0/cELOsDDLZ3F8HJlEjpWHfIg=; t=1797456119; x=2112816119; 
	b=qnzoh+wR0SeYZ/5EZ7sqWw1N9RgJqzp0A61rNYkKCfSnQCIH77VJSHOXjJs+axhn91qdg7bv/Hu
	Wrd1XbDWTm4N8YIaw+OVdKgqNR1h5Y4qG1apBmbdarb9rJCJytePZWJvVeEcIr2f1WfFV+CvwjNBx
	Op91LT4eBaDJexG9MRu1sNMpK/IuvwqQKvZSXauw8VN95RbjvLsqMfnW/e72HGvV5eoL69u+ST9Sa
	R2mqJEKan3K+letx1ljbWKMtV12bxPdDNtz3OkOc7Q7cIjzzwPQcOxcY1djHDYTiS5WK0qi5wg1FA
	s2UlI46JxMIcje4UG//r3SfQbTE2luswe1Aw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRg-000000071VG-3bHR;
	Wed, 16 Dec 2026 22:21:57 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:17 -0300
Subject: [PATCH v10 8/9] selftests: prctl: Add test for long thread names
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
Message-Id: <20261216-tonyk-long_name-v10-8-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
In-Reply-To: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, 
 Shuah Khan <shuah@kernel.org>, willy@infradead.org, 
 mathieu.desnoyers@efficios.com, David Laight <david.laight.linux@gmail.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, akpm@linux-foundation.org, 
 Yafang Shao <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, 
 arnaldo.melo@gmail.com, Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org, kernel-dev@igalia.com, linux-mm@kvack.org, 
 linux-api@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2

Add tests for the new interface to set and get long thread names. The
kernel should accept the LONG_NAME and returning it accordingly. For the
old PR_GET_NAME interface, the kernel should truncate the name up to 16
chars. /proc/<task>/comm should return the same string ad PR_GET_NAME.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
Changes in v5:
 - fix check_is_name_correct() return logic
---
 tools/testing/selftests/prctl/set-process-name.c | 94 +++++++++++++++++++++++-
 1 file changed, 91 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/testing/selftests/prctl/set-process-name.c
index 843500051b13..e97cbaddde1a 100644
--- a/tools/testing/selftests/prctl/set-process-name.c
+++ b/tools/testing/selftests/prctl/set-process-name.c
@@ -9,9 +9,17 @@
 
 #include "kselftest_harness.h"
 
+#ifndef PR_SET_EXT_NAME
+# define PR_SET_EXT_NAME 17
+# define PR_GET_EXT_NAME 18
+#endif
+
 #define CHANGE_NAME "changename"
+#define LONG_NAME	"change_to_very_long_extended_name"
+#define LONG_NAME_CAP	"change_to_very_"
 #define EMPTY_NAME ""
 #define TASK_COMM_LEN 16
+#define TASK_COMM_EXT_LEN 64
 #define MAX_PATH_LEN 50
 
 int set_name(char *name)
@@ -25,6 +33,20 @@ int set_name(char *name)
 	return res;
 }
 
+int set_ext_name(char *name)
+{
+	int res;
+
+	res = prctl(PR_SET_EXT_NAME, name, NULL, NULL, NULL);
+
+	if (res < 0)
+		return -errno;
+	return res;
+}
+
+/*
+ * Return 0 if strings match
+ */
 int check_is_name_correct(char *check_name)
 {
 	char name[TASK_COMM_LEN];
@@ -35,7 +57,23 @@ int check_is_name_correct(char *check_name)
 	if (res < 0)
 		return -errno;
 
-	return !strcmp(name, check_name);
+	return strcmp(name, check_name);
+}
+
+/*
+ * Return 0 if strings match
+ */
+int check_is_ext_name_correct(char *check_name)
+{
+	char name[TASK_COMM_EXT_LEN];
+	int res;
+
+	res = prctl(PR_GET_EXT_NAME, name, NULL, NULL, NULL);
+
+	if (res < 0)
+		return -errno;
+
+	return strcmp(name, check_name);
 }
 
 int check_null_pointer(char *check_name)
@@ -56,8 +94,8 @@ int check_name(void)
 	pid = getpid();
 	FILE *fptr = NULL;
 	char path[MAX_PATH_LEN] = {};
-	char name[TASK_COMM_LEN] = {};
-	char output[TASK_COMM_LEN] = {};
+	char name[TASK_COMM_EXT_LEN] = {};
+	char output[TASK_COMM_EXT_LEN] = {};
 	int j;
 
 	j = snprintf(path, MAX_PATH_LEN, "/proc/self/task/%d/comm", pid);
@@ -91,4 +129,54 @@ TEST(rename_process) {
 	EXPECT_FALSE(check_name());
 }
 
+TEST(ext_process_name) {
+	char longer_name[TASK_COMM_EXT_LEN + 8];
+	char longer_name_cap[TASK_COMM_EXT_LEN];
+	int res;
+
+	/* Probe for support; skip if the kernel lacks PR_SET_EXT_NAME */
+	res = set_ext_name(LONG_NAME);
+	if (res == -EINVAL)
+		SKIP(return, "PR_SET_EXT_NAME not supported by this kernel");
+	EXPECT_GE(res, 0);
+
+	EXPECT_FALSE(check_is_ext_name_correct(LONG_NAME));
+	EXPECT_FALSE(check_is_name_correct(LONG_NAME_CAP));
+	EXPECT_FALSE(check_name());
+
+	/* PR_SET_NAME truncates to TASK_COMM_LEN and clears the tail */
+	EXPECT_GE(set_name(CHANGE_NAME), 0);
+	EXPECT_FALSE(check_is_ext_name_correct(CHANGE_NAME));
+
+	/* Names longer than TASK_COMM_EXT_LEN - 1 are truncated */
+	memset(longer_name, 'a', sizeof(longer_name) - 1);
+	longer_name[sizeof(longer_name) - 1] = '\0';
+	memcpy(longer_name_cap, longer_name, TASK_COMM_EXT_LEN - 1);
+	longer_name_cap[TASK_COMM_EXT_LEN - 1] = '\0';
+
+	EXPECT_GE(set_ext_name(longer_name), 0);
+	EXPECT_FALSE(check_is_ext_name_correct(longer_name_cap));
+
+	/* Reserved arguments must be zero */
+	res = prctl(PR_SET_EXT_NAME, LONG_NAME, 1, NULL, NULL);
+	EXPECT_EQ(res, -1);
+	EXPECT_EQ(errno, EINVAL);
+
+	res = prctl(PR_GET_EXT_NAME, longer_name_cap, 1, NULL, NULL);
+	EXPECT_EQ(res, -1);
+	EXPECT_EQ(errno, EINVAL);
+
+	/* NULL pointers fault */
+	res = prctl(PR_SET_EXT_NAME, NULL, NULL, NULL, NULL);
+	EXPECT_EQ(res, -1);
+	EXPECT_EQ(errno, EFAULT);
+
+	res = prctl(PR_GET_EXT_NAME, NULL, NULL, NULL, NULL);
+	EXPECT_EQ(res, -1);
+	EXPECT_EQ(errno, EFAULT);
+
+	/* leave a short name behind for subsequent tests */
+	EXPECT_GE(set_name(CHANGE_NAME), 0);
+}
+
 TEST_HARNESS_MAIN

-- 
2.56.1

