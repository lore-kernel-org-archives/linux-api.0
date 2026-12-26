Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267251;
	b=MoGUnheNkdzOpwc7qaOROihL76EyMRCusi8pDwlT9lPLqlkfhKp1o8hKgJohru06JHFO
	 QPygz4zueererF3OXVnBMFe4O8IxRi3BF2zAsj0G1G6bDZVQQk+Djzl28VsmTjX7MgGK2
	 E93p6V/yRIjJRoGN8DbvNgdAf37MZKUCmW5NuYpYk1FqjYcKf6n9s4Nmt5lXzBPPd0SsQ
	 qyY9b7wRO8H665aUnKnCv/LW1iDB1X6UsjjVYrMB92NRxOWUVy/zTFkYBh9F7dmyF3Ixv
	 EhL4uhgjnR6OePwIBBfLh4Lu/mxG8D3kaeodhVb8rSG5ZUs9wLRRIL0RaITMHgyw9NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0E31kutLzKySKlEYN2DiVD37yYIINMWqBzeKTK3Cjw=;
	b=2fBUe7hkGtYuz0mO7D4vcVX4neo43YZbremsbyvaybXFa9Qu2VKkx26FMSBu23rVFqgD
	 G4CRl58k5vhuaY30ujRAtxmXWgybHnSgz6uBpkn9bqZdRa288a/c+K8ydynEreaZXIPdI
	 1V+syh/CLcpbBN9fIcq3lZIhAmjPUBmDZkKMkAA4ujL3F02euPwmBW8cQ38vFJ0z9I4Sl
	 eoIiJd0Oky8j9cauQXghRnXO9aNuqPYq6SKYO028WpmQQqG+UL7g7PgthsFIxcXDXWT5U
	 FCiWTOU5zaUjhYmxIFK5hjcJv+6KqYSTqnDYIinhd1MkQLZh3xOuM8vU+08PJQyqSRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsiAGa3y;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AB0606A31A
	for <linux-api@vger.kernel.org>; Sat, 26 Dec 2026 06:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9AB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsiAGa3y
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f71743cfafso23808425ad.1
        for <linux-api@vger.kernel.org>; Fri, 25 Dec 2026 22:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267250; x=1798872050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0E31kutLzKySKlEYN2DiVD37yYIINMWqBzeKTK3Cjw=;
        b=KsiAGa3yF0v8hSVb9mr0PM2yKqZ3Ktoh1AY3nLE9x96pwH9XnEVernhGylzAyOUwjk
         BjxcmQMqbAOOP4PSg5MM2sIq23a2CnAPBLld5nhz7z+U1C10s/GNE32k5+zjgjgyeeCn
         6RIKKnRrASgCphwu6WWUX7Zqzxq/8AwrAe0N5N6tALSprip4/6IlwjarwzVgGYYHS65A
         Hv8CExrxl6ZHw+jVUn6IuAvI1jgvuRIQLft0kESDtiTqRwpYvT9CBzf4ONVIMJv1JP/7
         xbI0ySOnk4CKU08xtAX4gSLKHhIF1pfcZodiwjYP+nVanfU7Lz8UZCZ4aNg8D4Rl4aKD
         xrxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267250; x=1798872050;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0E31kutLzKySKlEYN2DiVD37yYIINMWqBzeKTK3Cjw=;
        b=UEcTkNPtw1eU8H7zRc6EhB/wf3x+ts+4FAuZzSavHGsbJjsFWetDlAJk1JVExEN+XO
         SgPq9iXxZJDnOl5mfPsfG6Zx6yniAI/0wdBaliVs2Hp1ewzQoaBHgw5CIKjhf6nUup3Y
         5FSvnQrzLFhwNZecbm7J/aX++/rJAeNS8MJSuHVRhDjx/Pbh/drSJPvLHWeamQQiLvJl
         +Ji5s6MO7HaxQjKdCckXNYXWCVuswk0nAfhBteGUdelTHrxtKjzXBA9zLADzxFBL2Y5G
         xs/0ylJKoxqkSqb/fM+akHGZh4pB1WBEFjGMu4MZcJqWb9gz7JCYw4fpBxV9nuV6AVkq
         YiVw==
X-Forwarded-Encrypted: i=1; AL+hErG7EOxjuzYDc72STWrd1NGYCefNuyYmee0tnRMInF8O7wGCw8gfDvearVRe5mObRT0DhzhBlboaxgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv8KTUI8tA0UOrN8+Bt/wf3rGt7rqebhLrgLidbYqKoVFEBf8L
	Hl6kf07pE85lxbZRyeuL1x1UNIRqI1w4TnHWAxJO4YufJeb+uLD0RL+g
X-Gm-Gg: AZFdTZeNOLuU3qwhMgfeZxz1h03Ol9P/u+jC74uhQjhmir7v5q9Kq7jwRLgtdDk35wV
	U9mFrKzCNfswAB/9Kxixs4UD4F1Dlm8C/8e11sqzCVN1ltsT5mo4Ap7k1Jj5N6e6ep2eO2t3laJ
	YI8EBF4gi73bzBEssJ7D39DU7plt4kG58BxYiqPyfF5AGFa89mI7cvwWDtCL8rSYtJva84RrAkl
	NAR8b60MMUIT+pXwSu6GyhsYBC/Ty3vK9FCVIYP9c33xWO5qMRg4d/OWVunMMC+/DLsn4wR/93S
	OH48bfB4kD+kdpbJs+WhNksJlym8ggo2CZ3x8HuUpUUvq8nZHOOa1mpc/rJVhZ0EpjcaqaE61MA
	EoLXmsihy70kDtQegAupW93X1mi9kkGOvF5UEiqHWqEz3HX6uH8YSmGF/xYzwowJQy+sdMT5WbV
	vpNtUGOA3szTgaUs8F7kSyJvVpkJKPEZIsqFzcow1r7Yur7Xi4SF1oHfXdg7zjE/1pk7aaXrEve
	foKdJu8pP0S1DcXctsi2pSqa2slsHpAlZlibVwe9ITnNYeymwcPDIPXwIH2PWvL+PuUkGArCHVA
	uVxzF8pSHcLyKfLffd9XkzCMHSSbRYwG7QAA3B2/vtRCn9ZUZ9vAj0jbkI5j4YnF77FqKxL1+sG
	TFAFUpjbPlIcVPg8iFQAb
X-Received: by 2002:a17:903:298f:b0:2f7:23a1:d67e with SMTP id d9443c01a7336-2f7722fdd4amr110656335ad.47.1798267249499;
        Fri, 25 Dec 2026 22:40:49 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:40:48 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 0/2] Report the expected attach type in BPF program info
Date: Sat, 26 Dec 2026 14:38:45 +0800
Message-ID: <20261226063847.400359-1-jt26wzz@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On older kernels, attaching a multi-kprobe program to a perf event
could succeed. A call to bpf_get_attach_cookie() could then crash the
kernel because the helper expected a different run context. Both the
perf link path [1] and the PERF_EVENT_IOC_SET_BPF ioctl [2] now reject
this combination. Userspace still cannot determine the correct
attachment mode from the program FD alone.

This came up while adding multi-kprobe support to Aya. When Aya
reopens a pinned program, both regular kprobes and multi-kprobes
report BPF_PROG_TYPE_KPROBE. Asking the caller to supply the original
attach mode still leaves room for the same mistake.

The kernel uses expected_attach_type to distinguish programs of the
same type that require different attachment mechanisms. Userspace
needs the same information to decide how to attach a program when
all it has is a program FD.

This series exposes expected_attach_type in bpf_prog_info so libraries
like Aya can choose between a perf event and a multi-kprobe link
without asking the caller or trying an attachment first.

Patch 1 extends bpf_prog_info, updates the padding test and checks
the expected attach type in the existing fentry_to_cgroup_bpf test.
Patch 2 adds plain and JSON output to bpftool.

This focused test run passed under QEMU on x86-64.

  test_progs -t bpf_attr_size,bpf_obj_id,fexit_bpf2bpf/fentry_to_cgroup_bpf

I also checked bpftool output for five pinned programs on the patched
kernel and an older kernel. On the older kernel bpftool omitted the
field in both output formats.

I used Codex to trace how the kernel stores the attach type, draft the
changes and commit messages, and run the builds and QEMU tests.

[1] bpf: Force kprobe multi expected_attach_type for kprobe_multi link
    https://git.kernel.org/linus/db8eae6bc5c702d8e3ab2d0c6bb5976c131576eb
[2] bpf: Reject multi kprobe programs in perf event attach
    https://git.kernel.org/linus/6a6beb501ee74e8cfdd6f620f0a1d1f97cae245e

Zhenzhong Wu (2):
  bpf: Expose expected_attach_type in bpf_prog_info
  bpftool: Show the expected attach type in prog show

 include/uapi/linux/bpf.h                      |  1 +
 kernel/bpf/syscall.c                          |  3 +-
 tools/bpf/bpftool/prog.c                      | 43 +++++++++++++++++--
 tools/include/uapi/linux/bpf.h                |  1 +
 .../selftests/bpf/prog_tests/bpf_attr_size.c  |  2 +-
 .../selftests/bpf/prog_tests/fexit_bpf2bpf.c  |  2 +
 6 files changed, 46 insertions(+), 6 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

