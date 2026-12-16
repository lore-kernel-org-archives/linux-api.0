Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456124;
	b=GzaGHE6hnyswAR0vQ3tgGIQ6Klf7GbI2w1hf0NCVVVWOGwGimsGQRW89E4+AHyQR3F1y
	 /0INZVSw4mANCFRPe2/je4MqrLvEoBEIp8CfaOqjqlVXGNbpal8Z4waIYpblqSW66Ezq1
	 NDNy189aKW6p8vZLwYQRzDvkbnsFHr2T587ki/JB45rspRNuq0yjBBvgPOQA3zVJ2V9Z9
	 ZnJaaZQV0qi8uxvqAElPuWNAasfMbCYNvqmTx0tRJPi28pC6rAEs2VevrLG3A5oenYmJu
	 AsLAmnLEL3uzpRPOx6d5fwWPZNSzIcN792AKl9VvQDCA4c3Lsi+hg2H72YsvrZMc53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456124;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=USaRpFrZQ0+bNtg711RSPqOPeZYRXzl4jb710Kq/K5s=;
	b=PUL04Sq7StbzvTrxWc6X9V33ywbzN/Hf9klAtra3lYQUk58oQPj63FkYYeG3V+wtVNgh
	 9zO+WIjzUo0qh+yzQx2/0qdlCaR11LG7uVTHyD74997+TT+cv+P0Qv0H1uroh/qydMCs8
	 MlE8njYbf7mv3UOvlOInNBtAkfZPOMkJXk1RDw0itt8dcUSzEqcwBavxqvd8NS8B+wjJ6
	 i8eO8n5RkcjYpHgTJ8etiycQa4+JNQTtt5XQnYx301yXkyqXpM4TFdZaKh3CAvbeiDCto
	 p5n7dJ/VNWvZLuCkDcstWCkGTVQybSWcGZVxXrUoX0TarKDstwYlbiYCSStMV3lBkdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=NsS7d9p6;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E45606A321;
	Wed, 16 Dec 2026 21:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E45606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=NsS7d9p6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=USaRpFrZQ0+bNtg711RSPqOPeZYRXzl4jb710Kq/K5s=; t=1797456123; x=2112816123; 
	b=NsS7d9p6NW6wU9bGTzf6opa45q/bjkH8rXl+RTBe1BNwoCIh8H8xDksZAhXFVooqshXlPBOPpI8
	JyNYE7qd0n34qq4NnrWooMUcJThrHCWc/io9nxJS3r3rztgGZuI8QajDIT8Ss2rGFxeiMYiCn3VUr
	0fFmwm0KjMtgzABLv0NpCyYAOskFvbEHpSEZZhlyPoEj0/ZLt7wV4PcUYTtmPrw20FofBd0hBPh++
	lxBwKsFR23qXMegsFmWZWMmeH1YlOlamICK7QOlzbtjnjgiltMwHQM8lWlz/JgS72DdFJC/TSGiVd
	mKmwj2shTC2vX7ffVHmW6oX6AnEPHOOuqM1A==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRl-000000071VG-2GVJ;
	Wed, 16 Dec 2026 22:22:01 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:18 -0300
Subject: [PATCH v10 9/9] selftests: bpf: Adapt test for new command name
 length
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
Message-Id: <20261216-tonyk-long_name-v10-9-84c6c6e7172c@igalia.com>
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

Growing task_struct::comm to 64 bytes in vmlinux BTF breaks bpf selftests,
specially the ones that tries to make out of bounds access:

- task_access_comm1: a 17-byte read of task->comm is now in bounds
- task_access_comm2: a 16-byte read at task->comm + 1 is now in
  bounds
- kernel_btf_array_out_of_bounds: a variable-offset access in [0, 31]
  is now in bounds

Add TASK_COMM_EXT_LEN to the bound limits to make the tests accessing out
of bounds memory again.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 tools/testing/selftests/bpf/progs/task_kfunc_failure.c        | 4 ++--
 tools/testing/selftests/bpf/progs/verifier_btf_array_access.c | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
index 12c8ac6099ca..992d0cf86249 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
@@ -320,7 +320,7 @@ SEC("tp_btf/task_newtask")
 __failure __msg("access beyond the end of member comm")
 int BPF_PROG(task_access_comm1, struct task_struct *task, u64 clone_flags)
 {
-	bpf_strncmp(task->comm, 17, "foo");
+	bpf_strncmp(task->comm, TASK_COMM_EXT_LEN + 1, "foo");
 	return 0;
 }
 
@@ -328,7 +328,7 @@ SEC("tp_btf/task_newtask")
 __failure __msg("access beyond the end of member comm")
 int BPF_PROG(task_access_comm2, struct task_struct *task, u64 clone_flags)
 {
-	bpf_strncmp(task->comm + 1, 16, "foo");
+	bpf_strncmp(task->comm + 1, TASK_COMM_EXT_LEN, "foo");
 	return 0;
 }
 
diff --git a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
index 9dc2c9a5f8b7..af7b08dec824 100644
--- a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
+++ b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
@@ -348,7 +348,7 @@ int kernel_btf_array_in_bounds(void *ctx)
 	return val;
 }
 
-/* task->comm[i], i in [0, 31]: max offset runs past comm. */
+/* task->comm[i], i in [64, 127]: min offset runs past comm. */
 SEC("syscall")
 __failure
 __msg("invalid variable offset access into struct task_struct")
@@ -363,7 +363,8 @@ int kernel_btf_array_out_of_bounds(void *ctx)
 	r1 = %[task];						\
 	r1 += %[off];						\
 	r2 = %[i];						\
-	r2 &= 31;						\
+	r2 &= 63;						\
+	r2 += 64;						\
 	r1 += r2;						\
 	%[val] = *(u8 *)(r1 + 0);				\
 "	: [val] "=r"(val)

-- 
2.56.1

