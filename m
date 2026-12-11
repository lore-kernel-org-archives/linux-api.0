Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017690;
	b=QB29B0LbqOQZIUOMNPG0MGJb40bBJC7rOfyZ1clU2T6RVe0mO1CS0AO76+vWv18Q8Kvj
	 6iM1qJGVtgaWLjHiyGBZm6u6ADx9O3ORFReu8wiQaWkMR2oxB1PN+6zV8qGfaneDmj3JC
	 J72xVBoOJ4owKhdLMARg6AQitpAygX4ti42zPKh3BxaWeZALcN+Ud/RGJJlmFUu5PL/vg
	 Yrt1utqz3S6vJ2+lU5F16/lMyPUHm5wxGl6oE8sRdk0UF9MR/eAGtNowCmlcKZJgMTsMM
	 lKRdSj8wdXIAk20IjxGGg5wQRiwl4x4avkFlzoE2K+FptH4KuPWwKb1VtMonWjiivOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017690;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+aRUkvOPrE7NYJuirl7vYqgAOaZsXKJFJagRTsMlJJE=;
	b=CZbK0VQFEgcY7mCMw9ajuG1CtWoUg5nrL1zxgQ82vzSrUCAiSwNBbJdRwfI7wmE4sxU2
	 e6UR5ytH4rj5F9h9VXa2PhsQJRKdtf6FZttF36P4SRy/pbSWZRInVqmCOWuOtKd+ksZ91
	 TneGl0+rrCgZxw3uG+XR83fixa+qFbIf5k7ZTp1IGLt/hSN7mlfm/qiw0DBJJwUnPfIxT
	 ns4GmpTzyX6KqD4dmxFRceD6xZUAeJT4YXlV2zuDVYEZMDAcxFXbbI0cWz5l0lBP9FoCC
	 gCnIr+b/t4GKcTjX7wHl5kAQg627BzHWl30Bi8txvo8F9b4ALR/XkuUlhS4dblQt1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=weHYYnUM;
	arc=none smtp.remote-ip=95.215.58.215
Received: from mta1.migadu.com (out-215.mta1.migadu.com [95.215.58.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C94606A31D
	for <linux-api@vger.kernel.org>; Fri, 11 Dec 2026 19:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=weHYYnUM
X-Envelope-To: linux-api@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BelfAfVgOAV9bJqfb9vA1qUAGMsnNLjNbreR5pZcAzw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797017687; v=1; x=1797622487;
 b=weHYYnUM1H6qXGEkusYqgGOiCRnEnOOo/NHU2bPCg2t+3miUPXTChCcAScxDEC/rr/Ntzxde
 raiM2QhH8wVhg7c7H8svT4tLNxBNfdtxDfPa0nvFO25svFrS2llU1ax2cC9T4meOy+PzgBdSAj8
 PJDuDz52/hiWfK56vVF6NinU=
X-Envelope-To: linux-api@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 51a97ca5bde267f4;
	Fri, 11 Dec 2026 19:34:47 +0000
X-Mizu-Trace-ID: 51a97ca5bde267f4
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 19:34:47 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>, Christian Brauner <brauner@kernel.org>
CC: linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BRFC_PATCH_0/8=5D_exit=3A_Add_NANA_-_Not?=
 =?US-ASCII?Q?ification_Aggregator_for_Nested_Activity?=
In-Reply-To: <20261211192621.1056520-1-bradley.morgan@linux.dev>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
Message-ID: <4ECD7C59-97FE-44B1-979E-97813249EACA@linux.dev>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 11 December 2026 19:26:13 GMT, Bradley Morgan <bradley.morgan@linux.dev>
wrote:
>Oleg, Christian,

ahh crap I forgot to CC the arch maintainers. Sorry.


>
>waitid() is one child per call and thats just silly if
>you spawn thousands of the things. Say a build system,
>or an init, or a container runtime, you pay a syscall
>entry, a waitqueue round trip, and a scan of the
>children list from the head, every single child. The
>reaping is cheap, its the round trip that costs you.
>
>So NANA, waitid_batch(), one call, up to 128 children
>back, pid, uid, status, cause, and that childs own
>rusage each. Same which and upid as waitid(), P_ALL,
>P_PID, P_PGID, P_PIDFD, all of it. Same options too,
>WEXITED, WSTOPPED, WCONTINUED, WNOWAIT, WNOHANG,
>__WALL, __WCLONE, __WNOTHREAD, nothing cut. No
>WNOHANG, it sleeps till at least one matching event
>is there, then drains whats already there. It does
>not wait till the batch is full, e.g. 3 dead children
>and a cap of 128, you would just sit there forever.
>WNOHANG and nothing ready, 0 back at once. Pidfd
>opened O_NONBLOCK and nothing ready, EAGAIN, same as
>waitid(). No children, ECHILD.
>
>Like this, say 10,000 dead children waiting on you:
>
>  today, loop waitid(), one at a time:
>
>    +----------+    call    +----------+
>    |  parent  | ---------> | 1 child  |
>    |          | <--------- |          |
>    +----------+   status   +----------+
>         ^         rusage
>         |
>         +---- ... x 10,000 calls, scan from
>                   the head every single time
>
>  NANA, waitid_batch(), bulk:
>
>    +----------+  waitid_batch()  +-------------------+
>    |  parent  | ----------------> | kernel            |
>    |          |                   |  sleep till first |
>    |          |                   |  event is ready   |
>    |          |                   |  then claim up to |
>    |          |                   |  128 in one scan, |
>    |          |                   |  finish after,    |
>    |          |                   |  release in batch |
>    |          |  up to 128 back   |                   |
>    |          | <---------------- | [child][child]... |
>    +----------+  status, rusage   +-------------------+
>         ^        each, one entry
>         |
>         +---- ... x 79 calls, same 10,000
>
>WNOWAIT was the fiddly bit. It leaves the event where
>it found it, zombie stays, stopped code stays,
>continued flag stays, so a naive drain hands you the
>same child over and over. Batch claims in one scan
>under one tasklist_lock read hold, one entry per child
>per call, then finishes after the lock is dropped.
>Next call you get them again, thats WNOWAIT. Stopped
>and continued both pending on one child, one now,
>other next call.
>
>Claim and finish are shared with the single wait path,
>the zombie, stopped and continued helpers only claim,
>accounting, rusage and release happen in finish. Batch
>accounting goes to the parent under stats_lock once,
>thread group cputime is worked out once and rusage
>reuses it, dead children are released under one
>tasklist_lock write hold, pids freed under one
>pidmap_lock hold. Single path is a batch of one, no
>duplicated accounting logic anywhere.
>
>Compat is in there too, compat entry, compat rusage,
>built in the kernel and copied out once, x32 native
>copy like compat waitid. Series is split so the
>refactor is reviewable on its own, patches 1 to 5
>stand alone, patch 6 is NANA itself, arch tables
>patch 7, selftest patch 8. Mapped off
>fchroot, last syscall in, next number checked free in
>each table:
>
>  arch                    number   compat
>  asm generic             473      riscv, loongarch, rest
>  x86 64 and 32           473      yes
>  powerpc                 473      yes
>  arm64 64 and 32         473      yes
>  arm                     473      native 32
>  alpha                   583      native 64
>  mips n64, n32, o32      473      yes
>  parisc, sparc           473      yes
>  s390                    473      no compat layer
>  m68k, microblaze        473      native 32
>  sh, xtensa              473      native 32
>
>Tell me if I missed one, easy? right?
>
>You would be wondering why not just loop waitid(),
>thats what killed waitfd in 2009, fair. So numbers,
>not a paragraph. KVM guest on a Power10 box, one core
>SMT8, loop against batch on the same patched kernel,
>fork them all first, let them die, time reaping only:
>
>  children   loop       batch      change   calls
>  10,000     34.43 ms   27.05 ms   -21%     10000 -> 79
>  100,000    481.06 ms  342.25 ms  -29%     100000 -> 782
>
>128x fewer calls, wall time is about 20% or so at
>10,000, not 2x, wont pretend otherwise. Means of 10
>runs at 10,000 and 6 at 100,000, guest is noisy, I
>can share the raw runs. Profiled first btw, function
>profiler on reaping only, release_task was about 60
>percent of wait_consider_task time, thread group
>cputime got worked out twice per child, and every
>child took the tasklist, stats and pidmap locks on
>its own. Thats what the batching above is aimed at.
>Selftest passes 8 of 8 in the guest, twice per boot,
>two boots.
>
>Guest numbers btw, not bare metal, host never got
>rebooted. Stock guest looped about the same, loop
>didnt regress or anything. Numbers are exited
>children, stopped and continued go through the same
>drain, I dont have separate numbers for those.
>
>CLONE_AUTOREAP is not this, that throws the status
>away, fire and forget. This is if you need the status
>and rusage of every child, fast. Liveness only, you
>already have autoreap and PIDFD_GET_INFO.
>
>io_uring then, IORING_OP_WAITID is one wait per
>request, same as waitid just async. Batch op on top
>of that is the other shape, tell me if you would
>rather have that. systemd, crun, build systems, they
>arent setting up a ring just to reap children, so a
>plain syscall has a case. Or something.
>
>Entry is four plain fields, not a siginfo_t, no uapi
>header uses siginfo_t as a field type and those four
>are all waitid() actually reports anyway. Want
>siginfo_t per entry, I will change it.
>
>So.. syscall or io_uring op? Plain fields or
>siginfo_t? 128 the right cap? And holding
>tasklist_lock for writing across releasing up to 128
>dead children, is that too long a hold, or fine
>since each release is the same work the loop did
>under the lock one at a time anyway?
>
>Selftest in patch 8, 8 tests, exited, stopped,
>continued, WNOWAIT, mixed, bad arguments, the lot.
>
>Bradley Morgan (8):
>  pid: add free_pids_batch()
>  sys: add getrusage_cputime()
>  compat: split compat_rusage_convert() out of put_compat_rusage()
>  exit: split release_task() into pre, locked and post
>  exit: split wait helpers into claim and finish
>  exit: Add NANA - Notification Aggregator for Nested Activity
>  exit: implement waitid_batch() on every arch
>  selftests: add a waitid_batch() selftest
>
> Documentation/userspace-api/index.rst         |   1 +
> Documentation/userspace-api/waitid_batch.rst  | 112 +++
> arch/alpha/kernel/syscalls/syscall.tbl        |   1 +
> arch/arm/tools/syscall.tbl                    |   1 +
> arch/arm64/tools/syscall_32.tbl               |   1 +
> arch/m68k/kernel/syscalls/syscall.tbl         |   1 +
> arch/microblaze/kernel/syscalls/syscall.tbl   |   1 +
> arch/mips/kernel/syscalls/syscall_n32.tbl     |   1 +
> arch/mips/kernel/syscalls/syscall_n64.tbl     |   1 +
> arch/mips/kernel/syscalls/syscall_o32.tbl     |   1 +
> arch/parisc/kernel/syscalls/syscall.tbl       |   1 +
> arch/powerpc/kernel/syscalls/syscall.tbl      |   1 +
> arch/s390/kernel/syscalls/syscall.tbl         |   1 +
> arch/sh/kernel/syscalls/syscall.tbl           |   1 +
> arch/sparc/kernel/syscalls/syscall.tbl        |   1 +
> arch/x86/entry/syscalls/syscall_32.tbl        |   1 +
> arch/x86/entry/syscalls/syscall_64.tbl        |   1 +
> arch/xtensa/kernel/syscalls/syscall.tbl       |   1 +
> include/linux/compat.h                        |  13 +
> include/linux/pid.h                           |   1 +
> include/linux/resource.h                      |   2 +
> include/linux/syscalls.h                      |   3 +
> include/uapi/asm-generic/unistd.h             |   5 +-
> include/uapi/linux/wait.h                     |  15 +
> kernel/compat.c                               |  45 +-
> kernel/exit.c                                 | 770 +++++++++++++-----
> kernel/exit.h                                 |   5 +
> kernel/pid.c                                  |  49 +-
> kernel/sys.c                                  |  19 +-
> scripts/syscall.tbl                           |   1 +
> tools/testing/selftests/Makefile              |   1 +
> tools/testing/selftests/wait_batch/Makefile   |   6 +
> .../selftests/wait_batch/wait_batch_test.c    | 327 ++++++++
> 33 files changed, 1126 insertions(+), 265 deletions(-)
> create mode 100644 Documentation/userspace-api/waitid_batch.rst
> create mode 100644 tools/testing/selftests/wait_batch/Makefile
> create mode 100644 tools/testing/selftests/wait_batch/wait_batch_test.c
>
>---
>Thanks!
>
>

--- Thanks!
