Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456101;
	b=5m8I7YughW95KEhDm7C4SkRIE6H+AzRju7cNJ7CYJ4UmYdRtHUxrYB/4IF0H7JLibeJz
	 Y53NsRV4xRFVDr2PUuuQyKqjv9EVALrHYW/9HHJHaohgz1F9SReAHOD0cpW1Cwsek+BEr
	 jdQRXFtatx9LWZA81/+asc2e4iM3pul+CFpiwzLKwgzFBOi2kRAeVEPREevVldyLclnAI
	 lapLnci/REkBmbgfs1v06lTNjBRxX0QH4B7ePAQSLec0iz9qRJ/F0eTFff+mfwnaeniDM
	 vXn9cso84wcw9ji7YSyqlNN/4oMeBBrsqwqA/D100GksP2nI3giKuItSaGHmDEfPjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456101;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=9LkGG97sdbBGviWw0/Q3lzPe8MZNwZwkIQsdvnqy3io=;
	b=O8w0nz4EJlYBmBCSPl40sAs/CjbB/bWNxCLiCTvdyj8WgTUxx4AZpDh/nWkjZvOaDk3B
	 ByZD1Cc6EZBm8/7idg+Aw4XtsyVh9neMdnW4d6BlXBL18sqMribfOonVwdZtXvs7THxwI
	 0WmK8M0ykBItnncbg6P9vpqV/SxHxNVlfcfAVvN35x+OlOXfSyOuZoTf1TTkP7vTpfa2O
	 urZJA1O6/X+TjME5tuCwiZSgS+1M5VNlnvVWLf5ISKSiZXBSI7zXli/ji7BqQhX6l+sGw
	 f8Kv+GB5UDrcvHWUQUU6qeTFKqfF7SLSNDBhZX4sPC0YPa0cRb/h7C6vXUxFs+sVwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=TLdAl42p;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE927606A32A;
	Wed, 16 Dec 2026 21:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE927606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=TLdAl42p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=9LkGG97sdbBGviWw0/Q3lzPe8MZNwZwkIQsdvnqy3io=; t=1797456100; x=2112816100; 
	b=TLdAl42pklz0tWUUcXvit/6l3cJbVvUXwKASgE5XcK9LR6CbZf4uWcjK9uHO0S93C+Jwa/ufehd
	siFTpuKTM1TSjdVala4RaOxUweY3ZnYr2C4cSlH42iopY80Y/U74teQ7S1ShxsdSyVRBNXmSYya9o
	/V882ytF3xfcURzfUqaCFghjnwwO66fUgqlfejgEC+znwLzBO7eIBN/wE4tnraVoYO0YHDv2VjbuL
	mHj/7Jx7GezG/QyzOg3l1pHfEG+JyEBeZUUw+sjkNMMZqZkzNC/clhGojDdERkp4VPm3cBE3OxC6s
	0lddo222l5gjOQRRtVJ3EA4SIel8J04xCslw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRO-000000071VG-0VCm;
	Wed, 16 Dec 2026 22:21:38 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:13 -0300
Subject: [PATCH v10 4/9] lib/string_kunit: Add test for copy_task_comm()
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
Message-Id: <20261216-tonyk-long_name-v10-4-84c6c6e7172c@igalia.com>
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

Add a new test for copy_task_comm(). Check if a copy from a task_struct
works, and special cases when the size of source and destination buffer
mismatches.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 lib/tests/string_kunit.c | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
index 0819ace5b027..caa407b36073 100644
--- a/lib/tests/string_kunit.c
+++ b/lib/tests/string_kunit.c
@@ -881,6 +881,51 @@ static void string_bench_strrchr(struct kunit *test)
 	STRING_BENCH_BUF(test, buf, len, strrchr, buf, '\0');
 }
 
+#define TASK_NAME "task_name"
+#define TASK_NAME_LEN 9
+#define TASK_MAX_LEN TASK_COMM_LEN
+#define SMALLER_LEN (TASK_NAME_LEN - 3)
+#define BIGGER_LEN (TASK_MAX_LEN + 3)
+
+static void string_test_copy_task_comm(struct kunit *test)
+{
+	char str[TASK_MAX_LEN] = TASK_NAME, copy[TASK_MAX_LEN],
+	     smaller_buf[SMALLER_LEN], bigger_buf[BIGGER_LEN];
+	static struct task_struct task, *tsk = &task;
+	int len1, len2, i;
+
+	/* set and get task name */
+	strscpy_pad(tsk->comm, str);
+
+	memset(copy, 0xFF, sizeof(copy));
+	copy_task_comm(copy, tsk, TASK_COMM_LEN);
+
+	len1 = strlen(str);
+	len2 = strlen(copy);
+
+	KUNIT_ASSERT_EQ(test, len1, len2);
+	KUNIT_ASSERT_EQ(test, len2, TASK_NAME_LEN);
+	KUNIT_ASSERT_EQ(test, copy[len2], '\0');
+	KUNIT_ASSERT_TRUE(test, !strcmp(str, copy));
+
+	/* copy to a smaller dst buffer */
+	memset(smaller_buf, 0xFF, sizeof(smaller_buf));
+	copy_task_comm(smaller_buf, tsk, sizeof(smaller_buf));
+	KUNIT_ASSERT_TRUE(test, !strncmp(str, smaller_buf, SMALLER_LEN - 1));
+	KUNIT_ASSERT_EQ(test, smaller_buf[SMALLER_LEN - 1], '\0');
+
+	/* copy to a bigger dst buffer */
+	memset(bigger_buf, 0xFF, sizeof(bigger_buf));
+	copy_task_comm(bigger_buf, tsk, sizeof(bigger_buf));
+	KUNIT_ASSERT_TRUE(test, !strncmp(str, bigger_buf, TASK_NAME_LEN));
+	/* name is NUL-terminated and zero-padded up to TASK_MAX_LEN */
+	for (i = TASK_NAME_LEN; i < TASK_MAX_LEN; i++)
+		KUNIT_ASSERT_EQ(test, bigger_buf[i], '\0');
+	/* bytes past TASK_MAX_LEN are left untouched */
+	for (i = TASK_MAX_LEN; i < BIGGER_LEN; i++)
+		KUNIT_ASSERT_EQ(test, bigger_buf[i], 0xFF);
+}
+
 static struct kunit_case string_test_cases[] = {
 	KUNIT_CASE(string_test_memset16),
 	KUNIT_CASE(string_test_memset32),
@@ -910,6 +955,7 @@ static struct kunit_case string_test_cases[] = {
 	KUNIT_CASE(string_bench_strnlen),
 	KUNIT_CASE(string_bench_strchr),
 	KUNIT_CASE(string_bench_strrchr),
+	KUNIT_CASE(string_test_copy_task_comm),
 	{}
 };
 

-- 
2.56.1

