Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017203;
	b=3bHRM8gToTenRUUg+gNu/A1bq0HJ7qSfxbsQS7h9tQPNeDUwmpJ1VEwBYzv7H7TQZU8y
	 HIH92scSNuYTme4XMhUY/p5nEEDoP8uQBXnFDvnW5WoWvWQ/8XUQdZgvK0U8/KsFII0KP
	 fEjdLpGv3izFSy4Onv/iRLJTbP7sLWiD4m9r0SHArjMNotXjathB9lSMAXjgR0kn/MxDJ
	 5RfPdBmwbTdaHu1qsiXp4puiPJ6Tro/d7HldUAcYknJsYRvYLsoQXtd9lAJg64ESdPK2Y
	 btak7UfI0bV8QRCZSZM4YaFFLqtRE9yxzHwTAFDB6mfL4y5kHrCLdNzXMuztXN1dvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017203;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1i51/Uj/lI2vaid4PE3ILD9WAgm8Ax5eb35xtxGJS1I=;
	b=qhnL0VovsKLXLKYtg3rYxzZYbiKDndjePwJvzCllP6CJ/XQe/QCG22jLzpOQjxbRJiQw
	 oHzK0rFmBCY7m9kRogeZDtKi8kET0zraMF9FZSwagfAeXImSNV2Y5ImPvCvOLFrvs1HD+
	 nDUYk+4Gd1Fre1CWyXsRt6RYj9HSc5fYgo4lsIOGvUj0EH/SUrlinn1YHyU1bffSA16Fa
	 rArg8xbtJkb6NVsfw+t27IP2L0JVeMAITbK7ix55GZ/tMvIaMblyERl7r9SLZr/T289Tl
	 6OU4DWrvDLztvlGqq1xyESNII2l+mIPbRLsIAg6lCKtc5wWVGe/JWjMFHPSgvGWUyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MS4nlKRX;
	arc=none smtp.remote-ip=95.215.58.147
Received: from mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC1D606A687
	for <linux-api@vger.kernel.org>; Fri, 11 Dec 2026 19:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC1D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MS4nlKRX
X-Envelope-To: linux-api@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FgMFtAe5xBhxOS4nRDNkWmsD8kEfgdYfDIRx4+zAqG4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797017200; v=1; x=1797622000;
 b=MS4nlKRXHy0iwa3CdTc8DXZ+q6b/BCOTK92u9jdTYbjPQD0+71l/1SC3kF0d6JBosXw5NkaU
 xtyKAT+Mp1jNo6tmTzKJsly7083W5sN6xTc+TSxqYCBBlrMcH9q6vh1f+2nt4n/EP1Y2JnFr9ar
 9vFEtFIk0eA72cgcr6CSlHY0=
X-Envelope-To: linux-api@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f336e9c8ab33c775;
	Fri, 11 Dec 2026 19:26:40 +0000
X-Mizu-Trace-ID: f336e9c8ab33c775
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 4/8] exit: split release_task() into pre, locked and post
Date: Fri, 11 Dec 2026 19:26:17 +0000
Message-ID: <20261211192621.1056520-5-bradley.morgan@linux.dev>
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

release_task() did work before tasklist_lock, work
under it, and work after it, all in one function with
a repeat loop for a zombie leader. A caller releasing
many dead children wants those phases apart, pre for
all of them, locked for all of them under one write
hold, post for all of them after.

Split it into release_task_pre(), release_task_locked()
and release_task_post_work(), state carried in a
wait_batch_event. release_task() itself is pre, lock,
locked, unlock, post, repeat for a zombie leader,
same order as before, same work in each phase.

A later patch in this series releases a batch through
these helpers, this one stands on its own.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 kernel/exit.c | 79 ++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 19 deletions(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af..bad65c76b 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -131,6 +131,23 @@ struct release_task_post {
 	struct pid *pids[PIDTYPE_MAX];
 };
 
+/* One claimed wait event, finished after tasklist_lock is dropped. */
+struct wait_batch_event {
+	struct task_struct *task;
+	struct waitid_info info;
+	struct rusage *rusage;
+	struct release_task_post post;
+	struct pid *thread_pid;
+	struct task_struct *leader;
+	u64 tgutime;
+	u64 tgstime;
+	int state;
+	int wo_stat;
+	bool have_cputime;
+	bool zap_leader;
+	bool defer_release;
+};
+
 static void __unhash_process(struct release_task_post *post, struct task_struct *p,
 			     bool group_dead)
 {
@@ -240,14 +257,12 @@ void __weak release_thread(struct task_struct *dead_task)
 {
 }
 
-void release_task(struct task_struct *p)
+static void release_task_pre(struct wait_batch_event *event)
 {
-	struct release_task_post post;
-	struct task_struct *leader;
-	struct pid *thread_pid;
-	int zap_leader;
-repeat:
-	memset(&post, 0, sizeof(post));
+	struct task_struct *p = event->task;
+
+	memset(&event->post, 0, sizeof(event->post));
+	event->zap_leader = false;
 
 	/* don't need to get the RCU readlock here - the process is dead and
 	 * can't be modifying its own credentials. */
@@ -260,19 +275,25 @@ void release_task(struct task_struct *p)
 	 * Pin @thread_pid before __unhash_process() clears it. The last
 	 * PIDTYPE detach can otherwise free it before proc_flush_pid().
 	 */
-	thread_pid = get_pid(task_pid(p));
+	event->thread_pid = get_pid(task_pid(p));
+}
+
+/* Caller holds tasklist_lock for writing. */
+static void release_task_locked(struct wait_batch_event *event)
+{
+	struct task_struct *p = event->task;
+	struct task_struct *leader;
 
-	write_lock_irq(&tasklist_lock);
 	ptrace_release_task(p);
-	__exit_signal(&post, p);
+	__exit_signal(&event->post, p);
 
 	/*
 	 * If we are the last non-leader member of the thread
 	 * group, and the leader is zombie, then notify the
 	 * group leader's parent process. (if it wants notification.)
 	 */
-	zap_leader = 0;
 	leader = p->group_leader;
+	event->leader = leader;
 	if (leader != p && thread_group_empty(leader)
 			&& leader->exit_state == EXIT_ZOMBIE) {
 		/* for pidfs_exit() and do_notify_parent() */
@@ -283,18 +304,25 @@ void release_task(struct task_struct *p)
 		 * exited already, and the leader's parent ignores SIGCHLD,
 		 * then we are the one who should release the leader.
 		 */
-		zap_leader = do_notify_parent(leader, leader->exit_signal);
-		if (zap_leader)
+		event->zap_leader = do_notify_parent(leader,
+						     leader->exit_signal);
+		if (event->zap_leader)
 			leader->exit_state = EXIT_DEAD;
 	}
+}
 
-	write_unlock_irq(&tasklist_lock);
-	proc_flush_pid(thread_pid);
-	put_pid(thread_pid);
+static void release_task_post_work(struct wait_batch_event *event,
+				   bool free_pids_now)
+{
+	struct task_struct *p = event->task;
+
+	proc_flush_pid(event->thread_pid);
+	put_pid(event->thread_pid);
 	exit_cred_namespaces(p);
 	add_device_randomness(&p->se.sum_exec_runtime,
 			      sizeof(p->se.sum_exec_runtime));
-	free_pids(post.pids);
+	if (free_pids_now)
+		free_pids(event->post.pids);
 	release_thread(p);
 	/*
 	 * This task was already removed from the process/thread/pid lists and
@@ -308,10 +336,23 @@ void release_task(struct task_struct *p)
 		flush_sigqueue(&p->signal->shared_pending);
 
 	put_task_struct_rcu_user(p);
+}
 
-	p = leader;
-	if (unlikely(zap_leader))
+void release_task(struct task_struct *p)
+{
+	struct wait_batch_event event = { .task = p };
+
+repeat:
+	release_task_pre(&event);
+	write_lock_irq(&tasklist_lock);
+	release_task_locked(&event);
+	write_unlock_irq(&tasklist_lock);
+	release_task_post_work(&event, true);
+
+	if (unlikely(event.zap_leader)) {
+		event.task = event.leader;
 		goto repeat;
+	}
 }
 
 int rcuwait_wake_up(struct rcuwait *w)
-- 
2.43.0

