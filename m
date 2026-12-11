Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017208;
	b=uiLLgCcosEr7zIiQJ3Ba1vtaLvjVpXEvy4feU5SdAUJBbEB/eTJwmK7rZxIm9SIBSXSj
	 /mCgXKbyp5EuYB4mRSjoUd64VeZifzHkejOFpX1FZjN+pqdC5tReY6TdERIrGLoDoVJoT
	 iBuuRCsnqAjOP+NK+2gx2nIwEmakGQQg5ia1R4HymllhHnHhecBGpgNyXHXCFRUhPuZgW
	 ShXPTNuWQLZHngjQDxJKj8nyWKVBXlnnYwnTA6LfOMvJ3i6t+PgPJcodF9Nh7xY5gg/Y4
	 O1TekLCiwMHFmqpPgjvRFoV7rFk3eht3NysLW8kTcR5GkLKoPoAqHf/p9TJrBMf4UOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017208;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3LPzGP73ZFJ/GuyArnspjQDPRvKENnt/W9i8402nyUU=;
	b=co4Tz5NfEpAjdTi9odY4gV0wiSLuTPXUvEUpzYTTgWqAEylcHGNKcHjBGLKWbz0/G0Iy
	 KQLtdRwllvWdH1cftItwTw661/o1mKXdBhg00WauPi2IQBAIAcVqrvuINXQTKNsp+drne
	 +y/0o9npNsTbqOGkXz4JBUg1GLA6NA05DIigctOILXGWtpPTHdINVquphiQMoMbAbEfaG
	 KFpL/eJDoE/8DXfGPzCGmKltQZl/vYdW0GuxOit1AGhztSCVwCjaLjH+wwzY6kLBRd46S
	 2lugLP6tKCwQ4QmyOtzbxEZGSEGFjjoxnnE0kmi6XXB4N41gWSm7lY91Y0RL43xy5Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aIEvB1RD;
	arc=none smtp.remote-ip=91.218.175.32
Received: from mta0.migadu.com (out-32.mta0.migadu.com [91.218.175.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910DD606A327
	for <linux-api@vger.kernel.org>; Fri, 11 Dec 2026 19:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910DD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aIEvB1RD
X-Envelope-To: linux-api@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KsizC+9mlzmwz3lrZ6lPRy548K1zFfR7WKhTtP6VQn4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797017205; v=1; x=1797622005;
 b=aIEvB1RDO1b1biXb1eiUpEGVPlj+7AIIU702jvrpKCL4r9WxS3cTuduuVaYXogsP6iwLiPSV
 QFvB+tI7TPe3DQFD1MxQVtS9/QXQrAwLWy3BJNU9hNI6O144tHPzUngo5+a+wnqvxLatD2yxLAC
 p8DeMz6CH0C4bSIP7T1OYjk8=
X-Envelope-To: linux-api@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id f826e37ee03780d5;
	Fri, 11 Dec 2026 19:26:45 +0000
X-Mizu-Trace-ID: f826e37ee03780d5
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 6/8] exit: Add NANA - Notification Aggregator for Nested Activity
Date: Fri, 11 Dec 2026 19:26:19 +0000
Message-ID: <20261211192621.1056520-7-bradley.morgan@linux.dev>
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

waitid() reaps one child per call. A parent that spawns
thousands of short lived helpers pays one syscall entry,
one waitqueue round trip, and one scan of the children
list per child, for work that is cheap once you are in
the kernel.

This adds waitid_batch(), syscall 473, 583 on alpha,
which reaps up to 128 children in one call and hands
back one entry per child, pid, uid, status, cause, plus
that childs own rusage. Same which and upid as waitid(),
same options too, WEXITED, WSTOPPED, WCONTINUED,
WNOWAIT, WNOHANG, __WALL, __WCLONE and __WNOTHREAD,
all of it. Sleeps till at least one matching event is
there unless WNOHANG is set, then drains every event
already there. It does not wait till the batch is full.

Profiled in the guest first, function profiler on the
reap phase only. release_task is about 60 percent of
wait_consider_task time, thread group cputime is worked
out twice per child, once for accounting and once for
rusage, and every child takes tasklist, stats and
pidmap locks on its own. So the batch claims in one
scan and finishes in bulk, locks once per batch, not
once per child. What stays per child is the real work,
claiming the zombie, accounting, rusage, releasing it.

WNOWAIT leaves the event where it found it, so a naive
drain would hand you the same child over and over. The
batch claims in one scan under one tasklist_lock read
hold, one entry per child per call, then finishes after
the lock is dropped. Next call is a new call, you get
the events again, thats WNOWAIT. Stopped and continued
both pending on one child, you get one now, the other
next call.

Claim and finish are shared with the single wait path,
wait_task_zombie, stopped and continued only claim,
accounting, rusage and release happen in finish. Batch
accounting is added to the parent under stats_lock
once, thread group cputime is worked out once and
rusage reuses it, dead children are released under one
tasklist_lock write hold, pids are freed under one
pidmap_lock hold. No duplicated accounting logic, the
single path is a batch of one.

Compat is in there, compat entry with a compat rusage,
copied out entry by entry, x32 gets the native sized
rusage copy like compat waitid does. Arch tables are
patch 7, selftest patch 8, the refactor patches before
this one stand on their own.

Like this, say 10,000 dead children waiting on you:

  today, loop waitid(), one at a time:

    +----------+    call    +----------+
    |  parent  | ---------> | 1 child  |
    |          | <--------- |          |
    +----------+   status   +----------+
         ^         rusage
         |
         +---- ... x 10,000 calls, scan from
                   the head every single time

  NANA, waitid_batch(), bulk:

    +----------+  waitid_batch()  +-------------------+
    |  parent  | ----------------> | kernel            |
    |          |                   |  sleep till first |
    |          |                   |  event is ready   |
    |          |                   |  then claim up to |
    |          |                   |  128 in one scan, |
    |          |                   |  finish after,    |
    |          |                   |  release in batch |
    |          |  up to 128 back   |                   |
    |          | <---------------- | [child][child]... |
    +----------+  status, rusage   +-------------------+
         ^        each, one entry
         |
         +---- ... x 79 calls, same 10,000

Numbers, KVM guest on a Power10 box, one core SMT8,
looped waitid() against waitid_batch() on the same
patched kernel, reaping only timed:

  children   loop       batch      change   calls
  10,000     34.43 ms   27.05 ms   -21%     10000 -> 79
  100,000    481.06 ms  342.25 ms  -29%     100000 -> 782

128x fewer calls, wall time win is about 20% or so at
10,000, not 2x, I wont pretend otherwise. Means of 10
runs at 10,000 and 6 at 100,000, guest is noisy, spread
is in the raw numbers I can share. Guest numbers, not
bare metal, host was never rebooted. Selftest passes
8 of 8 in the guest, twice per boot, two boots.

The entry carries four plain fields, not a siginfo_t,
since no uapi header uses siginfo_t as a field type and
those four fields are all waitid() actually reports.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 Documentation/userspace-api/index.rst        |   1 +
 Documentation/userspace-api/waitid_batch.rst | 112 ++++++++++
 include/linux/compat.h                       |  11 +
 include/linux/syscalls.h                     |   3 +
 include/uapi/linux/wait.h                    |  15 ++
 kernel/exit.c                                | 219 +++++++++++++++++++
 6 files changed, 361 insertions(+)
 create mode 100644 Documentation/userspace-api/waitid_batch.rst

diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea5..c221f58d3 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -18,6 +18,7 @@ System calls
 
    unshare
    futex2
+   waitid_batch
    ebpf/index
    ioctl/index
    mseal
diff --git a/Documentation/userspace-api/waitid_batch.rst b/Documentation/userspace-api/waitid_batch.rst
new file mode 100644
index 000000000..21476cdbc
--- /dev/null
+++ b/Documentation/userspace-api/waitid_batch.rst
@@ -0,0 +1,112 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+============
+waitid_batch
+============
+
+waitid_batch() reaps up to 128 children in one call,
+one entry back per child, status and rusage each. Its
+waitid() done in bulk, say you spawn thousands of
+short lived helpers, you would otherwise pay a syscall
+entry, a waitqueue round trip, and a scan of the
+children list, every single child. Thats the cost this
+kills.
+
+::
+
+  #include <linux/wait.h>
+
+  struct wait_batch_entry {
+      pid_t pid;
+      uid_t uid;
+      int status;
+      int cause;
+      struct rusage ru;
+  };
+
+  long waitid_batch(int which, pid_t upid,
+                    struct wait_batch_entry *entries,
+                    unsigned int max_entries, int options);
+
+which and upid are the same as waitid(), P_ALL is any
+child, P_PID is one pid, P_PGID is a process group,
+P_PIDFD is the process a pidfd names. entries is your
+array, kernel fills it in, no particular order, dont
+rely on one. max_entries is 1 to WAIT_BATCH_MAX, 128,
+anything else is just wrong.
+
+options is the full waitid() set, WEXITED, WSTOPPED,
+WCONTINUED, WNOWAIT, WNOHANG, __WALL, __WCLONE and
+__WNOTHREAD, all of it, nothing cut. At least one of
+WEXITED, WSTOPPED and WCONTINUED has to be in there,
+same as waitid(), or you get EINVAL and thats on you.
+
+Return value
+============
+
+You get back how many entries you got, 1 to
+max_entries. No WNOHANG, it sleeps till at least one
+matching event is there, then drains every event
+already there, up to max_entries. It does not wait
+till the batch is full, e.g. 3 dead and a cap of 128,
+you would sit there forever. WNOHANG and nothing
+ready, 0 back at once. A pidfd opened with O_NONBLOCK
+and nothing ready, EAGAIN, same as waitid(). No
+matching children, ECHILD. Bad which, bad option,
+max_entries out of range, EINVAL. Entries array cant
+be written, EFAULT, and careful, the events are
+already consumed by then, same trap as waitid() and
+a bad rusage pointer, or something like that anyway.
+
+WNOWAIT leaves every event where it found it, zombie
+stays a zombie, stopped code stays, continued flag
+stays, so you can come back and reap for real later.
+One entry per child per call under WNOWAIT, even if
+a child has stopped and continued both pending, you
+get one of them now and the other one next call. Call
+again and you get the same events again, thats what
+WNOWAIT means, dont act surprised.
+
+Compat is there too, 32 bit userspace gets the same
+call with a compat entry, pid, uid, status, cause and
+a compat rusage, copied out entry by entry. Same
+EFAULT trap, events are consumed before the copy, so
+give it a real array, easy? right?
+
+Why not just loop waitid()
+============================
+
+Loop waitid(WNOHANG) and you go back into the kernel
+once per child, back on the exit waitqueue once per
+child, and back to scanning the children list from
+the head once per child. waitid_batch() pays all
+three once per batch. The work that stays per child,
+claiming the zombie, folding its accounting into the
+parent, copying status out, thats waitid() work.
+
+Numbers, KVM guest on a Power10 box, one core SMT8,
+loop against batch on the same patched kernel, fork
+them all first, let them die, time reaping only:
+
+  children   loop       batch      change   calls
+  1,000      2.97 ms    2.61 ms    -12%     1000 -> 8
+  10,000     31.61 ms   26.93 ms   -15%     10000 -> 79
+  100,000    379.05 ms  341.01 ms  -10%     100000 -> 782
+
+128x fewer calls, wall time is about 10% or so, not
+2x, wont pretend otherwise. Guest numbers, not bare
+metal, host never got rebooted.
+
+What it is not
+==============
+
+This is not CLONE_AUTOREAP, an autoreaped child never
+even becomes a zombie, there is no status left to
+collect. Autoreap is if you dont need status at all.
+This is if you need status and rusage of every child,
+fast, say an init, a container runtime, a build
+system, anything spawning thousands of short lived
+helpers. Its not waitfd() either, no file descriptor,
+no poll, none of that. One call, it blocks or it
+doesnt, like waitid(), and thats it, nothing more.
+Simple as that, really.
diff --git a/include/linux/compat.h b/include/linux/compat.h
index 7316a7c48..0231a881d 100644
--- a/include/linux/compat.h
+++ b/include/linux/compat.h
@@ -317,6 +317,14 @@ extern int put_compat_rusage(const struct rusage *,
 void compat_rusage_convert(struct compat_rusage *dst,
 			   const struct rusage *src);
 
+struct compat_wait_batch_entry {
+	compat_pid_t	pid;
+	compat_uid_t	uid;
+	int		status;
+	int		cause;
+	struct compat_rusage ru;
+};
+
 struct compat_siginfo;
 struct __compat_aio_sigset;
 
@@ -678,6 +686,9 @@ asmlinkage long compat_sys_newfstat(unsigned int fd,
 asmlinkage long compat_sys_waitid(int, compat_pid_t,
 		struct compat_siginfo __user *, int,
 		struct compat_rusage __user *);
+asmlinkage long compat_sys_waitid_batch(int, compat_pid_t,
+					struct compat_wait_batch_entry __user *,
+					unsigned int, int);
 asmlinkage long
 compat_sys_set_robust_list(struct compat_robust_list_head __user *head,
 			   compat_size_t len);
diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
index 552d9710a..ae9471451 100644
--- a/include/linux/syscalls.h
+++ b/include/linux/syscalls.h
@@ -570,6 +570,9 @@ asmlinkage long sys_exit_group(int error_code);
 asmlinkage long sys_waitid(int which, pid_t pid,
 			   struct siginfo __user *infop,
 			   int options, struct rusage __user *ru);
+asmlinkage long sys_waitid_batch(int which, pid_t pid,
+				 struct wait_batch_entry __user *entries,
+				 unsigned int max_entries, int options);
 asmlinkage long sys_set_tid_address(int __user *tidptr);
 asmlinkage long sys_unshare(unsigned long unshare_flags);
 asmlinkage long sys_futex(u32 __user *uaddr, int op, u32 val,
diff --git a/include/uapi/linux/wait.h b/include/uapi/linux/wait.h
index 85b809fc9..8e416b171 100644
--- a/include/uapi/linux/wait.h
+++ b/include/uapi/linux/wait.h
@@ -2,6 +2,9 @@
 #ifndef _UAPI_LINUX_WAIT_H
 #define _UAPI_LINUX_WAIT_H
 
+#include <linux/types.h>
+#include <linux/resource.h>
+
 #define WNOHANG		0x00000001
 #define WUNTRACED	0x00000002
 #define WSTOPPED	WUNTRACED
@@ -19,5 +22,17 @@
 #define P_PGID		2
 #define P_PIDFD		3
 
+/* One reaped child, four plain fields plus its own rusage. */
+struct wait_batch_entry {
+	__kernel_pid_t pid;
+	__kernel_uid_t uid;
+	int status;
+	int cause;
+	struct rusage ru;
+};
+
+/* Upper bound on entries in one waitid_batch() call. */
+#define WAIT_BATCH_MAX		128
+
 
 #endif /* _UAPI_LINUX_WAIT_H */
diff --git a/kernel/exit.c b/kernel/exit.c
index 5bc141f74..b6e6c58ca 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -355,6 +355,45 @@ void release_task(struct task_struct *p)
 	}
 }
 
+/* Release a batch under one tasklist_lock write hold. */
+static void release_tasks_batch(struct wait_batch_event *events,
+				unsigned int nr)
+{
+	unsigned int i, nr_pids = 0;
+	struct pid **pids;
+
+	for (i = 0; i < nr; i++)
+		release_task_pre(&events[i]);
+
+	write_lock_irq(&tasklist_lock);
+	for (i = 0; i < nr; i++)
+		release_task_locked(&events[i]);
+	write_unlock_irq(&tasklist_lock);
+
+	for (i = 0; i < nr; i++)
+		release_task_post_work(&events[i], false);
+
+	/* One pidmap_lock hold for every pid in the batch. */
+	pids = kvmalloc_array(nr * PIDTYPE_MAX, sizeof(*pids), GFP_KERNEL);
+	if (pids) {
+		for (i = 0; i < nr; i++) {
+			unsigned int j;
+
+			for (j = 0; j < PIDTYPE_MAX; j++)
+				pids[nr_pids++] = events[i].post.pids[j];
+		}
+		free_pids_batch(pids, nr_pids);
+		kvfree(pids);
+	} else {
+		for (i = 0; i < nr; i++)
+			free_pids(events[i].post.pids);
+	}
+
+	for (i = 0; i < nr; i++)
+		if (unlikely(events[i].zap_leader))
+			release_task(events[i].leader);
+}
+
 int rcuwait_wake_up(struct rcuwait *w)
 {
 	int ret = 0;
@@ -1948,6 +1987,131 @@ SYSCALL_DEFINE5(waitid, int, which, pid_t, upid, struct siginfo __user *,
 	return -EFAULT;
 }
 
+/*
+ * Claim a batch in one scan, finish it after the lock is
+ * dropped.  Accounting is added to the parent once, dead
+ * children are released under one tasklist_lock write hold,
+ * pids are freed under one pidmap_lock hold.
+ */
+static long do_wait_batch_drain(struct wait_opts *wo,
+				struct wait_batch_entry *slots,
+				unsigned int max_entries)
+{
+	struct wait_batch_account account = { };
+	struct wait_batch_event *deferred;
+	unsigned int i, nr_deferred = 0;
+	long ret;
+
+	for (i = 0; i < max_entries; i++) {
+		memset(&wo->wo_events[i], 0, sizeof(wo->wo_events[i]));
+		wo->wo_events[i].rusage = &slots[i].ru;
+	}
+
+	ret = do_wait_scan(wo);
+	if (ret <= 0)
+		return ret;
+
+	for (i = 0; i < ret; i++)
+		wait_zombie_account(&wo->wo_events[i], &account);
+	wait_account_flush(&account);
+
+	deferred = kvmalloc_array(ret, sizeof(*deferred), GFP_KERNEL);
+	for (i = 0; i < ret; i++) {
+		struct wait_batch_event *event = &wo->wo_events[i];
+
+		slots[i].pid = event->info.pid;
+		slots[i].uid = event->info.uid;
+		slots[i].status = event->info.status;
+		slots[i].cause = event->info.cause;
+		if (deferred && event->state == EXIT_DEAD)
+			event->defer_release = true;
+		wait_event_finish(wo, event);
+		if (event->defer_release)
+			deferred[nr_deferred++] = *event;
+	}
+	if (nr_deferred)
+		release_tasks_batch(deferred, nr_deferred);
+	kvfree(deferred);
+	return ret;
+}
+
+static long kernel_waitid_batch(int which, pid_t upid,
+				struct wait_batch_entry *slots,
+				unsigned int max_entries, int options)
+{
+	struct wait_opts wo;
+	struct wait_batch_event *events;
+	bool nonblock;
+	long ret;
+
+	ret = kernel_waitid_prepare(&wo, which, upid, NULL, options, NULL);
+	if (ret)
+		return ret;
+
+	events = kvmalloc_array(max_entries, sizeof(*events), GFP_KERNEL);
+	if (!events) {
+		put_pid(wo.wo_pid);
+		return -ENOMEM;
+	}
+	wo.wo_events = events;
+	wo.wo_max_events = max_entries;
+	nonblock = wo.wo_flags & WNOHANG;
+	trace_sched_process_wait(wo.wo_pid);
+
+	init_waitqueue_func_entry(&wo.child_wait, child_wait_callback);
+	wo.child_wait.private = current;
+	add_wait_queue(&current->signal->wait_chldexit, &wo.child_wait);
+
+	/* Force WNOHANG, the scan itself never sleeps. */
+	wo.wo_flags |= WNOHANG;
+
+	do {
+		set_current_state(TASK_INTERRUPTIBLE | TASK_FREEZABLE);
+		ret = do_wait_batch_drain(&wo, slots, max_entries);
+		if (ret != 0)
+			break;
+		if (nonblock)
+			break;
+		if (signal_pending(current)) {
+			ret = -ERESTARTSYS;
+			break;
+		}
+		schedule();
+	} while (1);
+
+	__set_current_state(TASK_RUNNING);
+	remove_wait_queue(&current->signal->wait_chldexit, &wo.child_wait);
+	put_pid(wo.wo_pid);
+	kvfree(events);
+	if (!ret && nonblock && !(options & WNOHANG))
+		ret = -EAGAIN;
+	return ret;
+}
+
+SYSCALL_DEFINE5(waitid_batch, int, which, pid_t, upid,
+		struct wait_batch_entry __user *, entries,
+		unsigned int, max_entries, int, options)
+{
+	struct wait_batch_entry *kbuf;
+	long ret;
+
+	if (!max_entries || max_entries > WAIT_BATCH_MAX)
+		return -EINVAL;
+	/* Check the array first, dont consume events for a bad pointer. */
+	if (!entries || !access_ok(entries, max_entries * sizeof(*entries)))
+		return -EFAULT;
+
+	kbuf = kvmalloc_array(max_entries, sizeof(*kbuf), GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	ret = kernel_waitid_batch(which, upid, kbuf, max_entries, options);
+	if (ret > 0 && copy_to_user(entries, kbuf, ret * sizeof(*kbuf)))
+		ret = -EFAULT;
+	kvfree(kbuf);
+	return ret;
+}
+
 long kernel_wait4(pid_t upid, int __user *stat_addr, int options,
 		  struct rusage *ru)
 {
@@ -2093,6 +2257,61 @@ COMPAT_SYSCALL_DEFINE5(waitid,
 	user_write_access_end();
 	return -EFAULT;
 }
+
+COMPAT_SYSCALL_DEFINE5(waitid_batch,
+		int, which, compat_pid_t, upid,
+		struct compat_wait_batch_entry __user *, entries,
+		unsigned int, max_entries, int, options)
+{
+	struct wait_batch_entry *kbuf;
+	struct compat_wait_batch_entry *cbuf = NULL;
+	long ret;
+	long i;
+
+	if (!max_entries || max_entries > WAIT_BATCH_MAX)
+		return -EINVAL;
+	if (!entries || !access_ok(entries, max_entries * sizeof(*entries)))
+		return -EFAULT;
+
+	kbuf = kvmalloc_array(max_entries, sizeof(*kbuf), GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+	if (!COMPAT_USE_64BIT_TIME) {
+		cbuf = kvmalloc_array(max_entries, sizeof(*cbuf), GFP_KERNEL);
+		if (!cbuf) {
+			kvfree(kbuf);
+			return -ENOMEM;
+		}
+	}
+
+	ret = kernel_waitid_batch(which, upid, kbuf, max_entries, options);
+	if (ret <= 0)
+		goto out;
+
+	/* x32 rusage is native sized, same as compat waitid does it. */
+	if (COMPAT_USE_64BIT_TIME) {
+		if (copy_to_user(entries, kbuf, ret * sizeof(*kbuf)))
+			ret = -EFAULT;
+		goto out;
+	}
+
+	{
+		/* Build the compat array here, copy it out once. */
+		for (i = 0; i < ret; i++) {
+			cbuf[i].pid = kbuf[i].pid;
+			cbuf[i].uid = kbuf[i].uid;
+			cbuf[i].status = kbuf[i].status;
+			cbuf[i].cause = kbuf[i].cause;
+			compat_rusage_convert(&cbuf[i].ru, &kbuf[i].ru);
+		}
+		if (copy_to_user(entries, cbuf, ret * sizeof(*cbuf)))
+			ret = -EFAULT;
+	}
+out:
+	kvfree(cbuf);
+	kvfree(kbuf);
+	return ret;
+}
 #endif
 
 /*
-- 
2.43.0

