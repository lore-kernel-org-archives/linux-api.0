Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521186;
	b=dJXuoks+k2JSM1qyICpiFcFNmIQKlFPJYIavBRnTnRqag5gcH64+IKaKzR4eBapU7H0b
	 1JVqEWMx2xxgEoOh1FxNvuz8GWjoRueItjiRqYLnYwHU/WKRx1t4Tn9zBOomQQV5k6Fj9
	 2jJaNTKUSWc/sLDaAPO7Unb8dcpNKrHXU++R1jA6ckQuBocOU1ZhhTRl1A2vkmfewW4ig
	 RXl8hoCiHZSNHYAuliHWy8ucgNLHxDKbCmN8q+SCI+ERarjrl9gMGsUK+5B+AwJgyoGrI
	 VnawCdstBFxtgK+KztAi/p5SWTa9BXl9obEXMKxZxdZyMMkWDaVyW7220q5NwUIfwMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521186;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=OAgkjMJqbL4OmHodxsTquQs4F/1rjxf4wWFgbdNoHuI=;
	b=p/XtECqWJn1TKUusRi9Jp6GlxV35G6sh7wsHJPBVZaj1jlVvcPHz0MUw+IXXHfKyWbQr
	 vg2U1S3BvHYoKuCK9VLnVdtFbDzDKWzR2eWaYSJPk71cFJwXy6IkDUrZ96r1XsHKsytUO
	 X3WXNbjLJH3FXweyY3ZVCQ5p/3nIw+heRsQ+db2cr7RJUtjzXyJ2JiGB2AAvlWet1GoIP
	 9JgRpuYAJfxRMuEYnaDB4+YbXo3A2iC6Wdjb94owrd2AQ2dTzE1rPIgr8fZRxNxil9ASZ
	 n/qDAPSqO/ecsjVgixt79XjKHkFh0Pr7H/LXSpn1QGralE6cj06GW8YrD5iV9VrZj2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=MwfFsEgX;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A662D606A31F;
	Sun,  6 Dec 2026 01:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A662D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=MwfFsEgX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=OAgkjMJqbL4OmHodxsTquQs4F/1rjxf4wWFgbdNoHuI=; t=1796521185; x=2111881185; 
	b=MwfFsEgXDefKuOPjZbFgt8GY68usf5c9m2J5qYupQQBFZ4me38XLZ0e7TjAwoWsUbwYMoJ62+LO
	jb8qkru9iVNpJb1YA27k2Uou+tUkQraGPIUryVP0oqAC2BaZtiLwkiCWKM1Niap2mhWYgaAbZWuQQ
	fxDjZY6D+OmXMu50XwNNehCAqpRKy9OwPl6QNWD+hauoGknsy0zJr7PtlovuBiBQpTnu6eMkHD4Q3
	GkRgGxSW01tbU2KYh0colK8AVRFlDFQR3ymUFe8N9Y8HGERDhRsBifrZbZK4naUOJd+NZz7ODrgrp
	jUXkhUB2nTZpe6qL1cDf+djnYfpPZ/lmiFcA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xa1E6-00000002awx-1agO;
	Sun, 06 Dec 2026 02:39:42 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Sat, 05 Dec 2026 22:39:17 -0300
Subject: [PATCH v9 3/7] treewide: Prepare for expanding comm length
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
Message-Id: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
In-Reply-To: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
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

A lot of code make assumes correctly that current->comm has a length of
TASK_COMM_LEN. Before expanding struct task_struct::comm, prepare the code
to work with only the TASK_COMM_LEN subset of it.

Use the optional size argument for snprintf to make sure the copy will
match the destination size. For strncmps, set the compare to one less byte,
so the compare can work if one string is capped by TASK_COMM_LEN and have
a \n as the final byte, while the other string has a character on this
position.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 drivers/block/drbd/drbd_main.c                      | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c             | 4 ++--
 drivers/gpu/drm/i915/display/intel_display_driver.c | 4 ++--
 drivers/gpu/drm/i915/gem/i915_gem_context.c         | 4 ++--
 drivers/gpu/drm/nouveau/nouveau_chan.c              | 2 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c               | 2 +-
 drivers/gpu/drm/tests/drm_framebuffer_test.c        | 2 +-
 drivers/hwtracing/stm/core.c                        | 2 +-
 kernel/trace/blktrace.c                             | 6 ++++--
 kernel/trace/trace_events_filter.c                  | 2 +-
 net/ipv6/ndisc.c                                    | 2 +-
 11 files changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index 890d1c898f23..c2f4929a1028 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -304,7 +304,7 @@ static int drbd_thread_setup(void *arg)
 	unsigned long flags;
 	int retval;
 
-	snprintf(current->comm, sizeof(current->comm), "drbd_%c_%s",
+	snprintf(current->comm, TASK_COMM_LEN, "drbd_%c_%s",
 		 thi->name[0],
 		 resource->name);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index af5d2e939956..ce6748fe6587 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -271,12 +271,12 @@ static int amdgpu_check_address_validity(struct amdgpu_device *adev,
 			 */
 			if ((flags == BYPASS_ALLOCATED_ADDRESS) &&
 			    ((blk_info.task.pid != task_pid_nr(current)) ||
-				strncmp(blk_info.task.comm, current->comm, TASK_COMM_LEN))) {
+				strncmp(blk_info.task.comm, current->comm, TASK_COMM_LEN - 1))) {
 				ret = -EACCES;
 				goto out;
 			} else if ((flags == BYPASS_INITIALIZATION_ADDRESS) &&
 				(blk_info.task.pid == con->init_task_pid) &&
-				!strncmp(blk_info.task.comm, con->init_task_comm, TASK_COMM_LEN)) {
+				!strncmp(blk_info.task.comm, con->init_task_comm, TASK_COMM_LEN - 1)) {
 				ret = -EACCES;
 				goto out;
 			}
diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
index 204810a11e46..782d1590e7c6 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.c
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
@@ -443,8 +443,8 @@ bool intel_display_driver_check_access(struct intel_display *display)
 	    display->access.allowed_task == current)
 		return true;
 
-	snprintf(current_task, sizeof(current_task), "%s[%d]",
-		 current->comm, task_pid_vnr(current));
+	snprintf(current_task, sizeof(current_task), "%.*s[%d]",
+		 TASK_COMM_LEN - 1, current->comm, task_pid_vnr(current));
 
 	if (display->access.allowed_task)
 		snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",
diff --git a/drivers/gpu/drm/i915/gem/i915_gem_context.c b/drivers/gpu/drm/i915/gem/i915_gem_context.c
index c58ffa5a8fa6..b62b82c6de04 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_context.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_context.c
@@ -1730,8 +1730,8 @@ static void gem_context_register(struct i915_gem_context *ctx,
 	ctx->pid = get_task_pid(current, PIDTYPE_PID);
 	ctx->client = i915_drm_client_get(fpriv->client);
 
-	snprintf(ctx->name, sizeof(ctx->name), "%s[%d]",
-		 current->comm, pid_nr(ctx->pid));
+	snprintf(ctx->name, sizeof(ctx->name), "%.*s[%d]",
+		 TASK_COMM_LEN - 1, current->comm, pid_nr(ctx->pid));
 
 	spin_lock(&ctx->client->ctx_lock);
 	list_add_tail_rcu(&ctx->client_link, &ctx->client->ctx_list);
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nouveau/nouveau_chan.c
index f142f6310596..1dee99f91867 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.c
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
@@ -340,7 +340,7 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 		chan->userd = &chan->user;
 	}
 
-	snprintf(args->name, __member_size(args->name), "%s[%d]",
+	snprintf(args->name, __member_size(args->name), "%.*s[%d]", TASK_COMM_LEN - 1,
 		 current->comm, task_pid_nr(current));
 
 	ret = nvif_object_ctor(&device->object, "abi16ChanUser", 0, hosts[cid].oclass,
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 30311688618c..85edf6a28356 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -1258,7 +1258,7 @@ nouveau_drm_open(struct drm_device *dev, struct drm_file *fpriv)
 	}
 
 	rcu_read_lock();
-	snprintf(name, sizeof(name), "%s[%d]",
+	snprintf(name, sizeof(name), "%.*s[%d]", TASK_COMM_LEN - 1,
 		 current->comm, pid_nr(rcu_dereference(fpriv->pid)));
 	rcu_read_unlock();
 
diff --git a/drivers/gpu/drm/tests/drm_framebuffer_test.c b/drivers/gpu/drm/tests/drm_framebuffer_test.c
index 9b8e01e8cd91..efabe9667e91 100644
--- a/drivers/gpu/drm/tests/drm_framebuffer_test.c
+++ b/drivers/gpu/drm/tests/drm_framebuffer_test.c
@@ -592,7 +592,7 @@ static void drm_test_framebuffer_init(struct kunit *test)
 	KUNIT_EXPECT_PTR_EQ(test, fb1.funcs, &funcs);
 
 	/* The fb->comm must be set to the current running process */
-	KUNIT_EXPECT_STREQ(test, fb1.comm, current->comm);
+	KUNIT_EXPECT_FALSE(test, strncmp(fb1.comm, current->comm, TASK_COMM_LEN - 1));
 
 	/* The fb->base must be successfully initialized */
 	KUNIT_EXPECT_NE(test, fb1.base.id, 0);
diff --git a/drivers/hwtracing/stm/core.c b/drivers/hwtracing/stm/core.c
index c7715439964e..387f7596c0a9 100644
--- a/drivers/hwtracing/stm/core.c
+++ b/drivers/hwtracing/stm/core.c
@@ -634,7 +634,7 @@ static ssize_t stm_char_write(struct file *file, const char __user *buf,
 		char comm[sizeof(current->comm)];
 		char *ids[] = { comm, "default", NULL };
 
-		strscpy_pad(comm, current->comm);
+		strscpy_pad(comm, TASK_COMM_LEN);
 
 		err = stm_assign_first_policy(stmf->stm, &stmf->output, ids, 1);
 		/*
diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index 8cd2520b4c99..edc1377c3e3c 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -214,12 +214,14 @@ static void trace_note_tsk(struct task_struct *tsk)
 {
 	unsigned long flags;
 	struct blk_trace *bt;
+	char comm[TASK_COMM_LEN];
 
 	tsk->btrace_seq = blktrace_seq;
 	raw_spin_lock_irqsave(&running_trace_lock, flags);
 	list_for_each_entry(bt, &running_trace_list, running_list) {
-		trace_note(bt, tsk->pid, BLK_TN_PROCESS, tsk->comm,
-			   sizeof(tsk->comm), 0);
+		strscpy_pad(comm, tsk->comm);
+		trace_note(bt, tsk->pid, BLK_TN_PROCESS, comm,
+			   sizeof(comm), 0);
 	}
 	raw_spin_unlock_irqrestore(&running_trace_lock, flags);
 }
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index b3ac2519a62d..432269931147 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1010,7 +1010,7 @@ static int filter_pred_comm(struct filter_pred *pred, void *event)
 	int cmp;
 
 	cmp = pred->regex->match(current->comm, pred->regex,
-				TASK_COMM_LEN);
+				TASK_COMM_LEN - 1);
 	return cmp ^ pred->not;
 }
 
diff --git a/net/ipv6/ndisc.c b/net/ipv6/ndisc.c
index 0ed1a619372b..39c1b749ab85 100644
--- a/net/ipv6/ndisc.c
+++ b/net/ipv6/ndisc.c
@@ -1943,7 +1943,7 @@ static void ndisc_warn_deprecated_sysctl(const struct ctl_table *ctl,
 {
 	static char warncomm[TASK_COMM_LEN];
 	static int warned;
-	if (strcmp(warncomm, current->comm) && warned < 5) {
+	if (strncmp(warncomm, current->comm, TASK_COMM_LEN - 1) && warned < 5) {
 		strscpy(warncomm, current->comm);
 		pr_warn("process `%s' is using deprecated sysctl (%s) net.ipv6.neigh.%s.%s - use net.ipv6.neigh.%s.%s_ms instead\n",
 			warncomm, func,

-- 
2.56.1

