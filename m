Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456086;
	b=MxYys4obXvvLsN0LFud13rI5+fC/JFk0/edoGh6lT4aShbDgsQyr1dsEx5zDFEPiaNZB
	 2CUechSXj/Ansgd5tgbjbPDAJRUxWzslbpVDiZolbXGVCO1Zmyn71Fn5ZgTThX2pvAtDX
	 ScIrRQzxyWzxFSl8iB3bweK0bxKl8xglFowfqyl3UKWWKPrcJWaxxN1ck1VNYN8Ai1gez
	 /ehKcmDXWDSNDP2+fd5VPj0eS2iCOyOPQQOjkKW6WOmWhTgQdPg4FTsuzUZU1uOng2n/4
	 dQXOxh1jJ7wju4tybkHbHJpW57/p0l27FT1d1BCca0ZUoEmTfgW4dTrFTofxhx6dRrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456086;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=YaEkosIQasFhCG2MAOSL7JU1KprAf0RBO7B7IPi9/b8=;
	b=MH8QK+s7ca5Mzgw3Vb+tgOdBrTf/SSUIgA088Q1adXce7SyFKk26X4Sorz6wzvwHtnr2
	 1EsK9NreF5/NO7EbhvD0Ye7Uk9d7vFKk6GMSL2HQ8oR8r34MwQS1G5lXEfmnSLeiaZOfA
	 IyIEbXP+GXSSaY586q8wJyOwN5pYeOSuL2nsBt0Xe+RU9erif31uVyADdi9OfTUO35HNB
	 /FZGj3wp/n3ifwLiRerrmQ0wSP44hXQu3ivb7Q3q0quYbB+EFMEJlnCatCXsoo+B5vZPz
	 WTI46MGTRoNkft+SNdEh647LiH+YA/x/V3l9aBzgMPu9Xjri46Hj/jnaA5+9RPg97Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=C2ugGc1O;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2042A606A324;
	Wed, 16 Dec 2026 21:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2042A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=C2ugGc1O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:From:Reply-To;
	bh=YaEkosIQasFhCG2MAOSL7JU1KprAf0RBO7B7IPi9/b8=; t=1797456084; x=2112816084; 
	b=C2ugGc1OYz/RXQ9GmO1ShVy89XWIJNIl+MS7nUo3WynD9EGXunOpXbEfEIu1rQ9Yf/4DLX/pb/x
	RTDV3oDUOEiKsfwgL2dMCW0WbsI0q9CWSnO79QFZj9FKfShNH8k9TgEzpBX9aLDOia0q5ZegrfurW
	KKyFTzVItxlrlRfM4oKKMrJkij+grkTidi44Iji0qcJz8WzWlLN3QT8ZI4m5g4w+I6dsupUvxKITd
	qVNZ4isFAAuGYPTWZn0+ww//KPvVJuZ/zeWRQYrKGwhc9oA9lod1asFTUQjF9HH2wcZuRauEiaJkn
	1JVRWnjqpQibE5mhqFBEzDr5mlVEqh3E5sJw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwR5-000000071VG-0lvh;
	Wed, 16 Dec 2026 22:21:19 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Subject: [PATCH v10 0/9] sched: Add support for long task name
Date: Wed, 16 Dec 2026 18:21:09 -0300
Message-Id: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23RzU7DMAwA4FeZcqYodv534j0QQknqbIGtRW2pm
 Ka9O+kQdCg7OnY+O/GZjTRkGtl2c2YDzXnMfVcC4A8bFve+21GT23LAkKPmCnQz9d3pvTn03e6
 180dqgktCKk+BS2Dl1sdAKX9dyeeXn3j8DG8Up4VZKvZ5nPrhdO05w1L3q5tKn6HhjYhokbx3Q
 PiUd/6Q/WPsj2zhZ7wBUNYALoDApENbJoyyAsQKaMAaEAUwzrqgNVnvXAXIFTD3niALAInaFK3
 hLUIFqBWweAdQBVDJWymMRc95BegVcMBrQBegNdynkMDJqCrA3AJQA2b5RElABEpLTxVg/wDg4
 s4EtgDRhZIru0BVb8GtAHJVA64AzqKUzorWBvEPuFwu309tZFvKAgAA
X-Change-ID: 20260516-tonyk-long_name-b9f345aeb041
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

* Use case

When debugging and tracing complex programs with hundreds of threads, 16 bytes
long thread names are not enough anymore. cmd_line can show a lot of
characters, but it's not affected by pthread_setname_np() or
prctl(PR_SET_NAME), so let's give the same love kthreads got with commit
6b59808bfe48 ("workqueue: Show the latest workqueue name in
/proc/PID/{comm,stat,status}"). This patchset creates a new
PR_{SET,GET}_EXT_NAME that supports 64 bytes long names.

It also introduces a new function copy_task_comm() that ensures that the string
is always NUL-terminated despite of mismatching sizes of buffers. We can't just
use strscpy() because it proved to give some overhead [0] in tracing.

* Patchset

Patch 1, 2 and 3 do some prep work in order to avoid buffer overflows around
the kernel, now that current->comm is bigger. It also make sure that if
the destination buffer is smaller than TASK_COMM_EXT_LEN, it will
be NUL-terminated. I took a conservative approach: initially few places in
the kernel benefits from the extended length, most of the places are caped with
TASK_COMM_LEN. Subsystems should be converted slowly while checking for any
regressions.

Patch 4 adds a KUnit for the new function copy_task_comm()

Patch 5 sets current->comm length to TASK_COMM_EXT_LEN and take care of
making sure that current userspace APIs gets only TASK_COMM_LEN.

Patch 6 creates new prctl() to set and get all the TASK_COMM_EXT_LEN bytes.

Patch 7-8 adapt the existing selftest for this new interface.

Patch 9 adapts BPF selftests for the new length.

* Testing

selftests/prctl/set-process-name.c survives this patchset, and it was extended
to the new interface. KUnit test was modified to support copy_task_comm().

I ran the same benchmark as at [0], and no significant change was found.

* Changes

Changes in v10:
- Adapted bpf selftests to the extended length
- Various fixes for "treewide: Prepare for expanding comm length"
- Poison-fill buffer at tests to remove false positives
- prctl: extend selftests and rename TASK_COMM_EXT_LEN to PR_TASK_COMM_EXT_LEN
- Cap more interfaces to TASK_COMM_LEN (on audit, LSM, coredump, BPF, sound)
- Link to v9: https://patch.msgid.link/20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com

Changes in v9:
- Added preparatory commit to deal with parts with the code that depends on the
assumption that comm is sized as TASK_COMM_LEN.
- One corner case of this are strncmp() can could fail if one side of the
compare was copy[TASK_COMM_LEN] while current->comm[TASK_COMM_EXT_LEN]. To help
with that, I capped strncmp() to TASK_COMM_LEN - 1
- Fixed prctl() check for unused arg3, arg4 and arg5.
- Link to v8: https://patch.msgid.link/20261030-tonyk-long_name-v8-0-c9b030332254@igalia.com

Changes in v8:
- Rebased on top of 7.4 and collected tags
- Added a explanation about out of bounds read at patch 4/6.
- Link to v7: https://patch.msgid.link/20260911-tonyk-long_name-v7-0-34e1ee1564ae@igalia.com

Changes in v7:
- Fixed build errors (for good): bpf test and security/smack
- Link to v6: https://patch.msgid.link/20260910-tonyk-long_name-v6-0-d70afbf194c5@igalia.com

Since v6:
- Fix build error in security/
- Fix size of comm buffer for i915 and blktrace
- Fix KUnit test logic
- Link to v5: https://patch.msgid.link/20260827-tonyk-long_name-v5-0-5fa843782a00@igalia.com

Since v4:
- Remove copy_task_comm() calls for structs other than struct task_struct
- copy_task_comm(): Add checks for len > TASK_COMM_LEN and len < 0
- Link to v4: https://patch.msgid.link/20260717-tonyk-long_name-v4-0-1fedfc870d21@igalia.com

Since v3:
 - Simplify Get rid of get_task_comm() commit
 - Simplify copy_task_comm(): just do a memcpy + NUL char at the end
 - Link to v3: https://patch.msgid.link/20260612-tonyk-long_name-v3-0-7989b66e8a99@igalia.com

Since v2:
 - Add a custom function copy_task_comm() that uses memcpy when possible and
 fallback to strscpy(). It always ensures that the string in NUL-terminated
 - Add KUnit test for the new function
 - Link to v2: https://patch.msgid.link/20260524-tonyk-long_name-v2-0-332f6bd041c4@igalia.com

Since v1:
 - Replace new strtostr() with strscpy()
 - Don't replace memcpy in tools/
 - Link to v1: https://patch.msgid.link/20260517-tonyk-long_name-v1-0-3c282eaa91e2@igalia.com

[0] https://lore.kernel.org/lkml/20260526190625.3f4aca0a@gandalf.local.home/

---
André Almeida (9):
      treewide: Get rid of get_task_comm()
      treewide: Replace memcpy(..., current->comm) with copy_task_comm()
      treewide: Prepare for expanding comm length
      lib/string_kunit: Add test for copy_task_comm()
      sched: Extend task command name with TASK_COMM_EXT_LEN
      prctl: Add support for long user thread names
      selftests: prctl: Fix check_is_name_correct() logic
      selftests: prctl: Add test for long thread names
      selftests: bpf: Adapt test for new command name length

 drivers/connector/cn_proc.c                        |   2 +-
 drivers/dma-buf/sw_sync.c                          |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c   |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c    |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c       |   2 +-
 .../gpu/drm/i915/display/intel_display_driver.c    |   8 +-
 drivers/gpu/drm/i915/gem/i915_gem_context.c        |   4 +-
 drivers/gpu/drm/lima/lima_ctx.c                    |   2 +-
 drivers/gpu/drm/nouveau/nouveau_chan.c             |   2 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c              |   2 +-
 drivers/gpu/drm/panfrost/panfrost_gem.c            |   2 +-
 drivers/gpu/drm/panthor/panthor_gem.c              |   2 +-
 drivers/gpu/drm/panthor/panthor_sched.c            |   2 +-
 drivers/gpu/drm/tests/drm_framebuffer_test.c       |   2 +-
 drivers/gpu/drm/virtio/virtgpu_ioctl.c             |   2 +-
 drivers/hwtracing/stm/core.c                       |   4 +-
 drivers/tty/tty_audit.c                            |   2 +-
 fs/binfmt_elf.c                                    |   2 +-
 fs/binfmt_elf_fdpic.c                              |   2 +-
 fs/coredump.c                                      |   3 +-
 fs/proc/array.c                                    |   2 +-
 include/linux/coredump.h                           |   2 +-
 include/linux/sched.h                              |  33 +++----
 include/linux/tracepoint.h                         |   4 +-
 include/trace/events/block.h                       |  10 +-
 include/trace/events/coredump.h                    |   2 +-
 include/trace/events/f2fs.h                        |   4 +-
 include/trace/events/oom.h                         |   2 +-
 include/trace/events/osnoise.h                     |   2 +-
 include/trace/events/sched.h                       |  10 +-
 include/trace/events/signal.h                      |   2 +-
 include/trace/events/task.h                        |   4 +-
 include/uapi/linux/prctl.h                         |   4 +
 kernel/acct.c                                      |   2 +-
 kernel/audit.c                                     |  10 +-
 kernel/auditsc.c                                   |  10 +-
 kernel/bpf/helpers.c                               |   3 +-
 kernel/printk/printk.c                             |   2 +-
 kernel/sys.c                                       |  27 +++++-
 kernel/trace/blktrace.c                            |   6 +-
 kernel/trace/trace_events_filter.c                 |   2 +-
 kernel/tsacct.c                                    |   3 +-
 lib/tests/string_kunit.c                           |  46 ++++++++++
 net/bluetooth/hci_sock.c                           |   2 +-
 net/ipv6/ndisc.c                                   |   2 +-
 net/netfilter/nf_tables_api.c                      |   4 +-
 security/integrity/integrity_audit.c               |   3 +-
 security/ipe/audit.c                               |   5 +-
 security/landlock/domain.c                         |   2 +-
 security/lsm_audit.c                               |  11 ++-
 security/smack/smack_access.c                      |   4 +-
 security/smack/smack_lsm.c                         |   3 +-
 sound/core/oss/pcm_oss.c                           |   2 +-
 .../selftests/bpf/progs/task_kfunc_failure.c       |   4 +-
 .../bpf/progs/verifier_btf_array_access.c          |   5 +-
 .../selftests/bpf/test_kmods/bpf_testmod-events.h  |   2 +-
 tools/testing/selftests/prctl/set-process-name.c   | 102 +++++++++++++++++++--
 60 files changed, 287 insertions(+), 119 deletions(-)
---
base-commit: 1f9c740f15dae336d5dea23faf51e451e7e9f55b
change-id: 20260516-tonyk-long_name-b9f345aeb041

Best regards,
--  
André Almeida <andrealmeid@igalia.com>

