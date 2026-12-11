Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017207;
	b=WjwqmSDMelljyicLvVqFdTNJyfqIe3nhbcgZEX577ERoltt88FXs/xOT200GS9X0HyRJ
	 2ZcTAkSLHu2FVs8TALu7Qk8eXDYfhF5tlzxH8+FDyFxsT3kK/YpFPgu+APZO2QOqbWEn+
	 4x9FAnKqOYwyMvzlae0PXwky6LR9ByfY7yxXDeKlQoI6s6rcsbqX7hk8udRzyuL8bhegY
	 NRU58//ecnIe1+Vgfd8062A8XavgP3v7/b3GbjOfoUKOpH/7zrU6LjoLTeWPSuiItGCYU
	 JcCWHFnxgqCKFPs7VQWNF6piIILvSXltcI/YpqGgbdlK/kokMQyuQwdNak0dyxLj4Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017207;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=swmIcKaPkOeeg0YuNDZHr5i/R48SUOJomeKWofI1gjo=;
	b=AFKVU5sbB3QM3+E2jGE4gnaLcGX7xIM82DewulsXkAvYS2zz5hudJMnffuW8dYNSR1Ez
	 uDgqEFCfwhqONjmCAtJvs980GlXyrU7J02XQuoBHSRm1FCHQLUPlWh9erbvBdJIP30pks
	 T0LVpx1nwUU5ls+l1fAr3zDtofxq5N/Yo6lW5IChv96d9LK7iBEvSxZ4tZuIe59jwjk/l
	 AegQ5jv6ZRWezBlSMjTWHs1T3PSTJV+qVaCiLz6Fr9T/fQPKZU2bvUCWJa1DG8czLZTkf
	 S4Ln2/Y83jFjfcWWhPMg3Rfw72MCajkQFpTkACcbLi3LDJUAfhOMHibuZZWKGw8JvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w2D0Q69p;
	arc=none smtp.remote-ip=91.218.175.30
Received: from mta0.migadu.com (out-30.mta0.migadu.com [91.218.175.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0EB606A336
	for <linux-api@vger.kernel.org>; Fri, 11 Dec 2026 19:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0EB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w2D0Q69p
X-Envelope-To: linux-api@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vGj7sIFkypa9BTCin8088jU05Vx13jhKcWMRpzN+GGM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797017203; v=1; x=1797622003;
 b=w2D0Q69pTFztFyVDkzi11rE5TbDVyglPu/LDWawO3mi3PChTVa4pMLAhGixtI7SKcbYGJxyM
 7S5Wwj5CMFqq95TvOSmYMUZP8Wp7UQWWCdw8aisQCN7sgLHLteRd5dZcP84KSC12+Pr1ya9Lwcc
 E5T4Z5n5TbWPl7cEnTapXjm0=
X-Envelope-To: linux-api@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id c56e0ba081a961bf;
	Fri, 11 Dec 2026 19:26:43 +0000
X-Mizu-Trace-ID: c56e0ba081a961bf
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 5/8] exit: split wait helpers into claim and finish
Date: Fri, 11 Dec 2026 19:26:18 +0000
Message-ID: <20261211192621.1056520-6-bradley.morgan@linux.dev>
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

wait_task_zombie(), wait_task_stopped() and
wait_task_continued() claimed a child, dropped
tasklist_lock, did accounting, rusage and release,
all inside the scan. A caller claiming many children
in one scan wants claim and finish apart, claim under
one read hold, finish after the lock is dropped.

So the helpers only claim now, into a wait_batch_event,
wait_event_finish() does rusage and release after,
wait_zombie_account() accumulates parent accounting
and wait_account_flush() adds it under stats_lock
once. Thread group cputime is worked out once in
accounting and rusage reuses it through
getrusage_cputime() from earlier in this series.

do_wait_scan() is one scan claiming up to wo_max_events
events, __do_wait() is a batch of one on top of it,
same info, same wo_stat, same pid back. One entry per
child per scan, a child seen again through the ptrace
list is not reported twice.

A later patch in this series claims a real batch
through here, this one stands on its own.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 kernel/exit.c | 472 ++++++++++++++++++++++++++++----------------------
 kernel/exit.h |   5 +
 2 files changed, 272 insertions(+), 205 deletions(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index bad65c76b..5bc141f74 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -1211,17 +1211,16 @@ eligible_child(struct wait_opts *wo, bool ptrace, struct task_struct *p)
 }
 
 /*
- * Handle sys_wait4 work for one task in state EXIT_ZOMBIE.  We hold
- * read_lock(&tasklist_lock) on entry.  If we return zero, we still hold
- * the lock and this task is uninteresting.  If we return nonzero, we have
- * released the lock and the system call should return.
+ * Claim sys_wait4 work for one task in state EXIT_ZOMBIE.  Caller
+ * holds read_lock(&tasklist_lock) and keeps holding it, event is
+ * finished after the lock is dropped.  Returns pid if claimed.
  */
-static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
+static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p,
+			    struct wait_batch_event *event)
 {
 	int state, status;
 	pid_t pid = task_pid_vnr(p);
 	uid_t uid = from_kuid_munged(current_user_ns(), task_uid(p));
-	struct waitid_info *infop;
 
 	if (!likely(wo->wo_flags & WEXITED))
 		return 0;
@@ -1230,11 +1229,7 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 		status = (p->signal->flags & SIGNAL_GROUP_EXIT)
 			? p->signal->group_exit_code : p->exit_code;
 		get_task_struct(p);
-		read_unlock(&tasklist_lock);
-		sched_annotate_sleep();
-		if (wo->wo_rusage)
-			getrusage(p, RUSAGE_BOTH, wo->wo_rusage);
-		put_task_struct(p);
+		event->state = 0;
 		goto out_info;
 	}
 	/*
@@ -1247,99 +1242,113 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 	/*
 	 * We own this thread, nobody else can reap it.
 	 */
-	read_unlock(&tasklist_lock);
-	sched_annotate_sleep();
-
-	/*
-	 * Check thread_group_leader() to exclude the traced sub-threads.
-	 */
-	if (state == EXIT_DEAD && thread_group_leader(p)) {
-		struct signal_struct *sig = p->signal;
-		struct signal_struct *psig = current->signal;
-		unsigned long maxrss;
-		u64 tgutime, tgstime;
+	event->state = state;
+	status = (p->signal->flags & SIGNAL_GROUP_EXIT)
+		? p->signal->group_exit_code : p->exit_code;
+	event->wo_stat = status;
 
-		/*
-		 * The resource counters for the group leader are in its
-		 * own task_struct.  Those for dead threads in the group
-		 * are in its signal_struct, as are those for the child
-		 * processes it has previously reaped.  All these
-		 * accumulate in the parent's signal_struct c* fields.
-		 *
-		 * We don't bother to take a lock here to protect these
-		 * p->signal fields because the whole thread group is dead
-		 * and nobody can change them.
-		 *
-		 * psig->stats_lock also protects us from our sub-threads
-		 * which can reap other children at the same time.
-		 *
-		 * We use thread_group_cputime_adjusted() to get times for
-		 * the thread group, which consolidates times for all threads
-		 * in the group including the group leader.
-		 */
-		thread_group_cputime_adjusted(p, &tgutime, &tgstime);
-		write_seqlock_irq(&psig->stats_lock);
-		psig->cutime += tgutime + sig->cutime;
-		psig->cstime += tgstime + sig->cstime;
-		psig->cgtime += task_gtime(p) + sig->gtime + sig->cgtime;
-		psig->cmin_flt +=
-			p->min_flt + sig->min_flt + sig->cmin_flt;
-		psig->cmaj_flt +=
-			p->maj_flt + sig->maj_flt + sig->cmaj_flt;
-		psig->cnvcsw +=
-			p->nvcsw + sig->nvcsw + sig->cnvcsw;
-		psig->cnivcsw +=
-			p->nivcsw + sig->nivcsw + sig->cnivcsw;
-		psig->cinblock +=
-			task_io_get_inblock(p) +
-			sig->inblock + sig->cinblock;
-		psig->coublock +=
-			task_io_get_oublock(p) +
-			sig->oublock + sig->coublock;
-		maxrss = max(sig->maxrss, sig->cmaxrss);
-		if (psig->cmaxrss < maxrss)
-			psig->cmaxrss = maxrss;
-		task_io_accounting_add(&psig->ioac, &p->ioac);
-		task_io_accounting_add(&psig->ioac, &sig->ioac);
-		write_sequnlock_irq(&psig->stats_lock);
+out_info:
+	event->task = p;
+	if ((status & 0x7f) == 0) {
+		event->info.cause = CLD_EXITED;
+		event->info.status = status >> 8;
+	} else {
+		event->info.cause = (status & 0x80) ? CLD_DUMPED : CLD_KILLED;
+		event->info.status = status & 0x7f;
 	}
+	event->info.pid = pid;
+	event->info.uid = uid;
+	return pid;
+}
 
-	if (wo->wo_rusage)
-		getrusage(p, RUSAGE_BOTH, wo->wo_rusage);
-	status = (p->signal->flags & SIGNAL_GROUP_EXIT)
-		? p->signal->group_exit_code : p->exit_code;
-	wo->wo_stat = status;
+/* Parent accounting for a batch, added under stats_lock once. */
+struct wait_batch_account {
+	u64 cutime;
+	u64 cstime;
+	u64 cgtime;
+	unsigned long cmin_flt;
+	unsigned long cmaj_flt;
+	unsigned long cnvcsw;
+	unsigned long cnivcsw;
+	unsigned long cinblock;
+	unsigned long coublock;
+	unsigned long cmaxrss;
+	struct task_io_accounting ioac;
+	bool any;
+};
 
-	if (state == EXIT_TRACE) {
-		write_lock_irq(&tasklist_lock);
-		/* We dropped tasklist, ptracer could die and untrace */
-		ptrace_unlink(p);
+static void wait_zombie_account(struct wait_batch_event *event,
+				struct wait_batch_account *account)
+{
+	struct task_struct *p = event->task;
+	struct signal_struct *sig = p->signal;
+	unsigned long maxrss;
 
-		/* If parent wants a zombie, don't release it now */
-		state = EXIT_ZOMBIE;
-		if (do_notify_parent(p, p->exit_signal))
-			state = EXIT_DEAD;
-		p->exit_state = state;
-		write_unlock_irq(&tasklist_lock);
-	}
-	if (state == EXIT_DEAD)
-		release_task(p);
+	if (event->state != EXIT_DEAD || !thread_group_leader(p))
+		return;
 
-out_info:
-	infop = wo->wo_info;
-	if (infop) {
-		if ((status & 0x7f) == 0) {
-			infop->cause = CLD_EXITED;
-			infop->status = status >> 8;
-		} else {
-			infop->cause = (status & 0x80) ? CLD_DUMPED : CLD_KILLED;
-			infop->status = status & 0x7f;
-		}
-		infop->pid = pid;
-		infop->uid = uid;
-	}
+	/*
+	 * The resource counters for the group leader are in its
+	 * own task_struct.  Those for dead threads in the group
+	 * are in its signal_struct, as are those for the child
+	 * processes it has previously reaped.  All these
+	 * accumulate in the parent's signal_struct c* fields.
+	 *
+	 * We don't bother to take a lock here to protect these
+	 * p->signal fields because the whole thread group is dead
+	 * and nobody can change them.
+	 *
+	 * thread_group_cputime_adjusted() consolidates times for
+	 * all threads in the group including the group leader.
+	 * Compute it once, rusage below reuses the same numbers.
+	 */
+	thread_group_cputime_adjusted(p, &event->tgutime, &event->tgstime);
+	event->have_cputime = true;
+
+	account->cutime += event->tgutime + sig->cutime;
+	account->cstime += event->tgstime + sig->cstime;
+	account->cgtime += task_gtime(p) + sig->gtime + sig->cgtime;
+	account->cmin_flt += p->min_flt + sig->min_flt + sig->cmin_flt;
+	account->cmaj_flt += p->maj_flt + sig->maj_flt + sig->cmaj_flt;
+	account->cnvcsw += p->nvcsw + sig->nvcsw + sig->cnvcsw;
+	account->cnivcsw += p->nivcsw + sig->nivcsw + sig->cnivcsw;
+	account->cinblock += task_io_get_inblock(p) +
+		sig->inblock + sig->cinblock;
+	account->coublock += task_io_get_oublock(p) +
+		sig->oublock + sig->coublock;
+	maxrss = max(sig->maxrss, sig->cmaxrss);
+	if (account->cmaxrss < maxrss)
+		account->cmaxrss = maxrss;
+	task_io_accounting_add(&account->ioac, &p->ioac);
+	task_io_accounting_add(&account->ioac, &sig->ioac);
+	account->any = true;
+}
+
+static void wait_account_flush(struct wait_batch_account *account)
+{
+	struct signal_struct *psig = current->signal;
+
+	if (!account->any)
+		return;
 
-	return pid;
+	/*
+	 * psig->stats_lock also protects us from our sub-threads
+	 * which can reap other children at the same time.
+	 */
+	write_seqlock_irq(&psig->stats_lock);
+	psig->cutime += account->cutime;
+	psig->cstime += account->cstime;
+	psig->cgtime += account->cgtime;
+	psig->cmin_flt += account->cmin_flt;
+	psig->cmaj_flt += account->cmaj_flt;
+	psig->cnvcsw += account->cnvcsw;
+	psig->cnivcsw += account->cnivcsw;
+	psig->cinblock += account->cinblock;
+	psig->coublock += account->coublock;
+	if (psig->cmaxrss < account->cmaxrss)
+		psig->cmaxrss = account->cmaxrss;
+	task_io_accounting_add(&psig->ioac, &account->ioac);
+	write_sequnlock_irq(&psig->stats_lock);
 }
 
 static int *task_stopped_code(struct task_struct *p, bool ptrace)
@@ -1355,30 +1364,25 @@ static int *task_stopped_code(struct task_struct *p, bool ptrace)
 }
 
 /**
- * wait_task_stopped - Wait for %TASK_STOPPED or %TASK_TRACED
+ * wait_task_stopped - Claim %TASK_STOPPED or %TASK_TRACED work
  * @wo: wait options
  * @ptrace: is the wait for ptrace
  * @p: task to wait for
- *
- * Handle sys_wait4() work for %p in state %TASK_STOPPED or %TASK_TRACED.
+ * @event: claimed event, finished after tasklist_lock is dropped
  *
  * CONTEXT:
- * read_lock(&tasklist_lock), which is released if return value is
- * non-zero.  Also, grabs and releases @p->sighand->siglock.
+ * read_lock(&tasklist_lock), kept held.  Also grabs and
+ * releases @p->sighand->siglock.
  *
  * RETURNS:
- * 0 if wait condition didn't exist and search for other wait conditions
- * should continue.  Non-zero return, -errno on failure and @p's pid on
- * success, implies that tasklist_lock is released and wait condition
- * search should terminate.
+ * 0 if wait condition didn't exist, pid if claimed.
  */
 static int wait_task_stopped(struct wait_opts *wo,
-				int ptrace, struct task_struct *p)
+				int ptrace, struct task_struct *p,
+				struct wait_batch_event *event)
 {
-	struct waitid_info *infop;
 	int exit_code, *p_code, why;
 	uid_t uid = 0; /* unneeded, required by compiler */
-	pid_t pid;
 
 	/*
 	 * Traditionally we see ptrace'd stopped tasks regardless of options.
@@ -1410,44 +1414,29 @@ static int wait_task_stopped(struct wait_opts *wo,
 		return 0;
 
 	/*
-	 * Now we are pretty sure this task is interesting.
-	 * Make sure it doesn't get reaped out from under us while we
-	 * give up the lock and then examine it below.  We don't want to
-	 * keep holding onto the tasklist_lock while we call getrusage and
-	 * possibly take page faults for user memory.
+	 * Pin it, rusage is read after tasklist_lock is dropped
+	 * and it must not be reaped out from under us first.
 	 */
 	get_task_struct(p);
-	pid = task_pid_vnr(p);
 	why = ptrace ? CLD_TRAPPED : CLD_STOPPED;
-	read_unlock(&tasklist_lock);
-	sched_annotate_sleep();
-	if (wo->wo_rusage)
-		getrusage(p, RUSAGE_BOTH, wo->wo_rusage);
-	put_task_struct(p);
-
+	event->task = p;
+	event->state = 0;
 	if (likely(!(wo->wo_flags & WNOWAIT)))
-		wo->wo_stat = (exit_code << 8) | 0x7f;
-
-	infop = wo->wo_info;
-	if (infop) {
-		infop->cause = why;
-		infop->status = exit_code;
-		infop->pid = pid;
-		infop->uid = uid;
-	}
-	return pid;
+		event->wo_stat = (exit_code << 8) | 0x7f;
+	event->info.cause = why;
+	event->info.status = exit_code;
+	event->info.pid = task_pid_vnr(p);
+	event->info.uid = uid;
+	return event->info.pid;
 }
 
 /*
- * Handle do_wait work for one task in a live, non-stopped state.
- * read_lock(&tasklist_lock) on entry.  If we return zero, we still hold
- * the lock and this task is uninteresting.  If we return nonzero, we have
- * released the lock and the system call should return.
+ * Claim do_wait work for one task in a live, non-stopped state.
+ * Caller holds read_lock(&tasklist_lock) and keeps holding it.
  */
-static int wait_task_continued(struct wait_opts *wo, struct task_struct *p)
+static int wait_task_continued(struct wait_opts *wo, struct task_struct *p,
+			       struct wait_batch_event *event)
 {
-	struct waitid_info *infop;
-	pid_t pid;
 	uid_t uid;
 
 	if (!unlikely(wo->wo_flags & WCONTINUED))
@@ -1467,34 +1456,70 @@ static int wait_task_continued(struct wait_opts *wo, struct task_struct *p)
 	uid = from_kuid_munged(current_user_ns(), task_uid(p));
 	spin_unlock_irq(&p->sighand->siglock);
 
-	pid = task_pid_vnr(p);
 	get_task_struct(p);
-	read_unlock(&tasklist_lock);
+	event->task = p;
+	event->state = 0;
+	event->wo_stat = 0xffff;
+	event->info.cause = CLD_CONTINUED;
+	event->info.pid = task_pid_vnr(p);
+	event->info.uid = uid;
+	event->info.status = SIGCONT;
+	return event->info.pid;
+}
+
+/*
+ * Finish one claimed event, tasklist_lock dropped.  Rusage is
+ * read here, accounting was accumulated by the caller, release
+ * is deferred to the batch when defer_release is set.
+ */
+static void wait_event_finish(struct wait_opts *wo,
+			      struct wait_batch_event *event)
+{
+	struct task_struct *p = event->task;
+
 	sched_annotate_sleep();
-	if (wo->wo_rusage)
-		getrusage(p, RUSAGE_BOTH, wo->wo_rusage);
-	put_task_struct(p);
+	if (event->rusage) {
+		if (event->have_cputime)
+			getrusage_cputime(p, RUSAGE_BOTH, event->rusage,
+					  event->tgutime, event->tgstime);
+		else
+			getrusage(p, RUSAGE_BOTH, event->rusage);
+	}
+
+	if (event->state == EXIT_TRACE) {
+		int state;
 
-	infop = wo->wo_info;
-	if (!infop) {
-		wo->wo_stat = 0xffff;
+		write_lock_irq(&tasklist_lock);
+		/* We dropped tasklist, ptracer could die and untrace */
+		ptrace_unlink(p);
+
+		/* If parent wants a zombie, don't release it now */
+		state = EXIT_ZOMBIE;
+		if (do_notify_parent(p, p->exit_signal))
+			state = EXIT_DEAD;
+		p->exit_state = state;
+		write_unlock_irq(&tasklist_lock);
+		if (state == EXIT_DEAD)
+			release_task(p);
+	} else if (event->state == EXIT_DEAD) {
+		if (!event->defer_release)
+			release_task(p);
 	} else {
-		infop->cause = CLD_CONTINUED;
-		infop->pid = pid;
-		infop->uid = uid;
-		infop->status = SIGCONT;
+		/* Stopped, continued or WNOWAIT, claim took a reference. */
+		put_task_struct(p);
 	}
-	return pid;
 }
 
 /*
  * Consider @p for a wait by @parent.
  *
  * -ECHILD should be in ->notask_error before the first call.
- * Returns nonzero for a final return, when we have unlocked tasklist_lock.
- * Returns zero if the search for a child should continue;
- * then ->notask_error is 0 if @p is an eligible child,
- * or still -ECHILD.
+ * Caller holds tasklist_lock for reading and keeps holding it.
+ * Returns pid if an event was claimed into the next batch slot,
+ * zero if the search for a child should continue; then
+ * ->notask_error is 0 if @p is an eligible child, or still
+ * -ECHILD.  One entry per child per call, a child seen again
+ * through the ptrace list is not reported twice.
  */
 static int wait_consider_task(struct wait_opts *wo, int ptrace,
 				struct task_struct *p)
@@ -1505,6 +1530,7 @@ static int wait_consider_task(struct wait_opts *wo, int ptrace,
 	 * can't confuse the checks below.
 	 */
 	int exit_state = READ_ONCE(p->exit_state);
+	struct wait_batch_event *event;
 	int ret;
 
 	if (unlikely(exit_state == EXIT_DEAD))
@@ -1514,6 +1540,20 @@ static int wait_consider_task(struct wait_opts *wo, int ptrace,
 	if (!ret)
 		return ret;
 
+	/* Same child through the ptrace list, already claimed. */
+	if (unlikely(ptrace && wo->wo_nr_events)) {
+		unsigned int i;
+
+		for (i = 0; i < wo->wo_nr_events; i++) {
+			if (wo->wo_events[i].task != p)
+				continue;
+			wo->notask_error = 0;
+			return 0;
+		}
+	}
+
+	event = &wo->wo_events[wo->wo_nr_events];
+
 	if (unlikely(exit_state == EXIT_TRACE)) {
 		/*
 		 * ptrace == 0 means we are the natural parent. In this case
@@ -1549,8 +1589,12 @@ static int wait_consider_task(struct wait_opts *wo, int ptrace,
 			 * Notification and reaping will be cascaded to the
 			 * real parent when the ptracer detaches.
 			 */
-			if (unlikely(ptrace) || likely(!p->ptrace))
-				return wait_task_zombie(wo, p);
+			if (unlikely(ptrace) || likely(!p->ptrace)) {
+				ret = wait_task_zombie(wo, p, event);
+				if (ret)
+					wo->wo_nr_events++;
+				return ret;
+			}
 		}
 
 		/*
@@ -1587,53 +1631,50 @@ static int wait_consider_task(struct wait_opts *wo, int ptrace,
 	 * Wait for stopped.  Depending on @ptrace, different stopped state
 	 * is used and the two don't interact with each other.
 	 */
-	ret = wait_task_stopped(wo, ptrace, p);
-	if (ret)
+	ret = wait_task_stopped(wo, ptrace, p, event);
+	if (ret) {
+		wo->wo_nr_events++;
 		return ret;
+	}
 
 	/*
 	 * Wait for continued.  There's only one continued state and the
 	 * ptracer can consume it which can confuse the real parent.  Don't
 	 * use WCONTINUED from ptracer.  You don't need or want it.
 	 */
-	return wait_task_continued(wo, p);
+	ret = wait_task_continued(wo, p, event);
+	if (ret)
+		wo->wo_nr_events++;
+	return ret;
 }
 
 /*
  * Do the work of do_wait() for one thread in the group, @tsk.
  *
  * -ECHILD should be in ->notask_error before the first call.
- * Returns nonzero for a final return, when we have unlocked tasklist_lock.
- * Returns zero if the search for a child should continue; then
- * ->notask_error is 0 if there were any eligible children,
- * or still -ECHILD.
+ * Claims events until the batch is full or the list ends,
+ * tasklist_lock held for reading throughout.
  */
-static int do_wait_thread(struct wait_opts *wo, struct task_struct *tsk)
+static void do_wait_thread(struct wait_opts *wo, struct task_struct *tsk)
 {
 	struct task_struct *p;
 
 	list_for_each_entry(p, &tsk->children, sibling) {
-		int ret = wait_consider_task(wo, 0, p);
-
-		if (ret)
-			return ret;
+		if (wo->wo_nr_events >= wo->wo_max_events)
+			return;
+		wait_consider_task(wo, 0, p);
 	}
-
-	return 0;
 }
 
-static int ptrace_do_wait(struct wait_opts *wo, struct task_struct *tsk)
+static void ptrace_do_wait(struct wait_opts *wo, struct task_struct *tsk)
 {
 	struct task_struct *p;
 
 	list_for_each_entry(p, &tsk->ptraced, ptrace_entry) {
-		int ret = wait_consider_task(wo, 1, p);
-
-		if (ret)
-			return ret;
+		if (wo->wo_nr_events >= wo->wo_max_events)
+			return;
+		wait_consider_task(wo, 1, p);
 	}
-
-	return 0;
 }
 
 bool pid_child_should_wake(struct wait_opts *wo, struct task_struct *p)
@@ -1706,51 +1747,66 @@ static int do_wait_pid(struct wait_opts *wo)
 	return 0;
 }
 
-long __do_wait(struct wait_opts *wo)
+/*
+ * One scan under one tasklist_lock read hold, claiming up to
+ * wo_max_events events.  Returns events claimed, or
+ * notask_error, 0 if a matching child exists but no event is
+ * ready yet.  Events are finished by the caller after the
+ * lock is dropped, except the single wait path in __do_wait().
+ */
+static long do_wait_scan(struct wait_opts *wo)
 {
-	long retval;
-
-	/*
-	 * If there is nothing that can match our criteria, just get out.
-	 * We will clear ->notask_error to zero if we see any child that
-	 * might later match our criteria, even if we are not able to reap
-	 * it yet.
-	 */
 	wo->notask_error = -ECHILD;
+	wo->wo_nr_events = 0;
 	if ((wo->wo_type < PIDTYPE_MAX) &&
 	   (!wo->wo_pid || !pid_has_task(wo->wo_pid, wo->wo_type)))
-		goto notask;
+		return wo->notask_error;
 
 	read_lock(&tasklist_lock);
-
 	if (wo->wo_type == PIDTYPE_PID) {
-		retval = do_wait_pid(wo);
-		if (retval)
-			return retval;
+		do_wait_pid(wo);
 	} else {
 		struct task_struct *tsk = current;
 
 		do {
-			retval = do_wait_thread(wo, tsk);
-			if (retval)
-				return retval;
-
-			retval = ptrace_do_wait(wo, tsk);
-			if (retval)
-				return retval;
-
+			do_wait_thread(wo, tsk);
+			if (wo->wo_nr_events < wo->wo_max_events)
+				ptrace_do_wait(wo, tsk);
+			if (wo->wo_nr_events >= wo->wo_max_events)
+				break;
 			if (wo->wo_flags & __WNOTHREAD)
 				break;
 		} while_each_thread(current, tsk);
 	}
 	read_unlock(&tasklist_lock);
 
-notask:
-	retval = wo->notask_error;
-	if (!retval && !(wo->wo_flags & WNOHANG))
-		return -ERESTARTSYS;
+	if (wo->wo_nr_events)
+		return wo->wo_nr_events;
+	return wo->notask_error;
+}
+
+long __do_wait(struct wait_opts *wo)
+{
+	struct wait_batch_event event = { .rusage = wo->wo_rusage };
+	struct wait_batch_account account = { };
+	long retval;
 
-	return retval;
+	wo->wo_events = &event;
+	wo->wo_max_events = 1;
+	retval = do_wait_scan(wo);
+	if (retval <= 0) {
+		if (!retval && !(wo->wo_flags & WNOHANG))
+			return -ERESTARTSYS;
+		return retval;
+	}
+
+	wait_zombie_account(&event, &account);
+	wait_account_flush(&account);
+	wait_event_finish(wo, &event);
+	if (wo->wo_info)
+		*wo->wo_info = event.info;
+	wo->wo_stat = event.wo_stat;
+	return event.info.pid;
 }
 
 static long do_wait(struct wait_opts *wo)
@@ -1832,6 +1888,9 @@ int kernel_waitid_prepare(struct wait_opts *wo, int which, pid_t upid,
 	wo->wo_flags	= options;
 	wo->wo_info	= infop;
 	wo->wo_rusage	= ru;
+	wo->wo_events	= NULL;
+	wo->wo_max_events = 0;
+	wo->wo_nr_events = 0;
 	if (f_flags & O_NONBLOCK)
 		wo->wo_flags |= WNOHANG;
 
@@ -1924,6 +1983,9 @@ long kernel_wait4(pid_t upid, int __user *stat_addr, int options,
 	wo.wo_info	= NULL;
 	wo.wo_stat	= 0;
 	wo.wo_rusage	= ru;
+	wo.wo_events	= NULL;
+	wo.wo_max_events = 0;
+	wo.wo_nr_events = 0;
 	ret = do_wait(&wo);
 	put_pid(pid);
 	if (ret > 0 && stat_addr && put_user(wo.wo_stat, stat_addr))
diff --git a/kernel/exit.h b/kernel/exit.h
index 278faa26a..98d2b13ea 100644
--- a/kernel/exit.h
+++ b/kernel/exit.h
@@ -9,6 +9,8 @@ struct waitid_info {
 	int cause;
 };
 
+struct wait_batch_event;
+
 struct wait_opts {
 	enum pid_type		wo_type;
 	int			wo_flags;
@@ -20,6 +22,9 @@ struct wait_opts {
 
 	wait_queue_entry_t		child_wait;
 	int			notask_error;
+	struct wait_batch_event *wo_events;
+	unsigned int		wo_max_events;
+	unsigned int		wo_nr_events;
 };
 
 bool pid_child_should_wake(struct wait_opts *wo, struct task_struct *p);
-- 
2.43.0

