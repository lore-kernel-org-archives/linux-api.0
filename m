Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456115;
	b=hzs3PGy6FlCw/bB+EqXylATAau3b6j8nXB7ivdx/MRJzPbMxuBjp0EKjlZhfl7wivwSz
	 9ZULCv4aW9hXVeUP4YxUtWLhr1MWqWoKslij8OPO6uY7yyFzuqHR1pVtei8WCiSkS0Qpc
	 vnKnOetAKsmRM65FMqhQZb1qOHz7kTr4oF0D72aDK0yeDAOYzy2anZLzaJgPgYGTaj37C
	 mVDCasuo4wgbP2rI9dkO+KOcB9CmMzCJo/jm3sABlr79NDH6Oy9aztHXqoAXpsBkiMRHt
	 iRZvTyh+rmpv6sXXtTjyz0p9L+A3moLYI5jdhSY6nkSOdy8VCdM0eioK8nE6xIoDBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456115;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=oBjZ9GPAoKImZvMUsYGkH99qk0lie46BPuyrB1fUIYs=;
	b=YQMHunEjKGrRJXYnXkIMKsNnMhZxDQzpFPG0XQW+Cnh++LC8aj2nwnIkIp5m1LiSRK8C
	 b1ASQDFioRetG/DsSaslh+yq0Zj5xXiAzkAoL9RuCljk5iFMDCZHN/hQ4sTF/rvCAiYER
	 1Uti+7cChx4PM7J0qtGBGwaMsBJkOygGug0X+R201N5GpUZ9XCJvl2au/Y0JeEM6/df2C
	 6egKSSNxQnuq5Djnf9JiyIlSjri7y3rqUZvgn4D7ANCsi9D3zFGYhUfBg2QhXCS74JwJ6
	 rzCkimVZL3KQBHpyfpGQC9rl9SN0K6Emq4tCIT3JqF6k4J2ybS5ZKqyH1o9ssqSy6FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=M+2NxuTz;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A55606A321;
	Wed, 16 Dec 2026 21:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A55606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=M+2NxuTz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=oBjZ9GPAoKImZvMUsYGkH99qk0lie46BPuyrB1fUIYs=; t=1797456114; x=2112816114; 
	b=M+2NxuTzIYaViPzz/mWLT6Vpn5SHcOkNjMXXUUUYPm/oyv1RjQBfqH2zeX2INEgszWJvLyBPtxM
	hG22QPk7g9KdPof2FKkRSoLSaEpfpAgDGQe/x8NiCaM5sWg5ju+4Ksy64VAqMMiI36bMeyFJBXGYP
	jfwfdRv8BpqHS1HVG60sOLHzwUJ5CQyoeY+TzGqdCDbkR+jTX8IvBeCOCaohrYXFXVpT/qQZhnAaa
	0PPNELk7uaV9fLm391ZTAEFUBGEymubXgGHsWUb+IU91AGKbOKnlT9Dl7TAdM4VU3AfWXt+WC1Nfn
	QpiWA96Z95K6B03ECr61UvLQqXleA7LYI9kg==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRc-000000071VG-0jOF;
	Wed, 16 Dec 2026 22:21:52 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:16 -0300
Subject: [PATCH v10 7/9] selftests: prctl: Fix check_is_name_correct()
 logic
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
Message-Id: <20261216-tonyk-long_name-v10-7-84c6c6e7172c@igalia.com>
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

check_is_name_correct() returns 1 for success and a negative number for
error. However, it uses as assertion EXPECT_TRUE(), that evaluates any
non-zero value as true. As a result, this test would never fail. Fix this
by returning 0 on success and EXPECT_FALSE() accordingly.

Do the same for check_name(): return 0 for success, and non-zero on
failure.

Fixes: e0606daeaab4 ("selftests: prctl: Add new prctl test for PR_SET_NAME")
Fixes: d837813ff42e ("selftests: prctl: Add prctl test for PR_GET_NAME")
Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 tools/testing/selftests/prctl/set-process-name.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/testing/selftests/prctl/set-process-name.c
index 3f7b146d36df..843500051b13 100644
--- a/tools/testing/selftests/prctl/set-process-name.c
+++ b/tools/testing/selftests/prctl/set-process-name.c
@@ -74,21 +74,21 @@ int check_name(void)
 	if (res < 0)
 		return -errno;
 
-	return !strcmp(output, name);
+	return strcmp(output, name);
 }
 
 TEST(rename_process) {
 
 	EXPECT_GE(set_name(CHANGE_NAME), 0);
-	EXPECT_TRUE(check_is_name_correct(CHANGE_NAME));
+	EXPECT_FALSE(check_is_name_correct(CHANGE_NAME));
 
 	EXPECT_GE(set_name(EMPTY_NAME), 0);
-	EXPECT_TRUE(check_is_name_correct(EMPTY_NAME));
+	EXPECT_FALSE(check_is_name_correct(EMPTY_NAME));
 
 	EXPECT_GE(set_name(CHANGE_NAME), 0);
 	EXPECT_LT(check_null_pointer(CHANGE_NAME), 0);
 
-	EXPECT_TRUE(check_name());
+	EXPECT_FALSE(check_name());
 }
 
 TEST_HARNESS_MAIN

-- 
2.56.1

