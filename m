Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017192;
	b=5t+Tkgs9zO9v4PKdRYB+yqzBk+HYOl9KVI7f9nZpwOMMkQKhT17oAXDpPbnMkbLa8Y2i
	 ocNRuIcJr8+rq0582NyjH1ZA2+cpkblFybPe+to/Hkf2mut2RiKAgX/6KF1r1D9e0jrLp
	 WEOmzBnFwhfpEqbQE4BSNr8ofE7oW58xKlGQQH8W54RvZ30AIVhJ2IUEb/r+T7RV3QCCT
	 KbP4KK4vgzz9dP0Hb4eQNQnUWH6vTuFa++J9XNBRXYicfrs2zfohwu3tQlqqdTpk5eGZG
	 8eWoI0Y6Fko6RtA7TiiNQ9wbo4yHhPW0siwKcWiAn3NXeU4YttS7mB21+Kx/jH016Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017192;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ILmxLMBHtK0GldGxp1wisDuHwQEH80rIrriWxiXKaxE=;
	b=LMARQyR2z6a8g0AK+U0Ejz2o7YNM6zbQNdBesUTjkgJokRbOi1bem3MkWLJVMNKTCRHQ
	 i13YmlN/Fo1fTO32Nnf5fcfX6jIfljaf6Mac9xPKeM2i6yWi3SUSVNmsE8xSqFgpy7xqQ
	 X2GiZos25W/l3a928TeXt8cnP6Fjxjp09Ju3JGIWSYAY/CiJRHp7cpxQKMg7mt8Nj0Mko
	 /gMi7VFX+fYMpxIItQcF2DqPHrrjgaZkUZfsbkN5UdDhQjhndCNoCeIhq4Zu+iQafDi0A
	 pRRW7ptycUc+DMQiTty+6n11dw+n/WoSm3qe8l4btmK3kPyhm6Ii+mEWByzTfqEWjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IR4A1Qh2;
	arc=none smtp.remote-ip=95.215.58.140
Received: from mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272B4606A338
	for <linux-api@vger.kernel.org>; Fri, 11 Dec 2026 19:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272B4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IR4A1Qh2
X-Envelope-To: linux-api@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+7rqjp2vzq7axmqgjtr7GpTM/xacHGrOq02W10lQ6O4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797017190; v=1; x=1797621990;
 b=IR4A1Qh2urebwCgHrUcgc6w7JaYWiXaZBO48WVOgj2OvVRjsP5oe1HvTheQZ4ku1ZX3eO0w2
 AO9bhc4+QLIutGSHkOUANmpj5TaDVVyXuUoHx/WKsbRiF4LI6yDyBEqV29lVjsWuh58+SydJgT0
 zlOm8UI6HfuNSSg/vshQdAAQ=
X-Envelope-To: linux-api@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id d8962258733607a3;
	Fri, 11 Dec 2026 19:26:30 +0000
X-Mizu-Trace-ID: d8962258733607a3
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 1/8] pid: add free_pids_batch()
Date: Fri, 11 Dec 2026 19:26:14 +0000
Message-ID: <20261211192621.1056520-2-bradley.morgan@linux.dev>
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

free_pid() took pidmap_lock once per pid, and free_pids()
just looped over it, the comment in there even said this
can batch pidmap_lock. So do that, free_pids_batch()
takes an array and a count, drops the namespace refs,
frees every pid under one pidmap_lock hold, then does
the pidfs and RCU bits after.

free_pid() is a batch of one, free_pids() is a batch of
PIDTYPE_MAX, same pids freed either way. A later patch
in this series frees a whole batch of dead children
through here, this one stands on its own.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/linux/pid.h |  1 +
 kernel/pid.c        | 49 ++++++++++++++++++++++++++++-----------------
 2 files changed, 32 insertions(+), 18 deletions(-)

diff --git a/include/linux/pid.h b/include/linux/pid.h
index 185bf0cde..e69054495 100644
--- a/include/linux/pid.h
+++ b/include/linux/pid.h
@@ -187,6 +187,7 @@ extern struct pid *alloc_pid(struct pid_namespace *ns, pid_t *set_tid,
 			     size_t set_tid_size);
 extern void free_pid(struct pid *pid);
 void free_pids(struct pid **pids);
+void free_pids_batch(struct pid **pids, unsigned int nr);
 extern void disable_pid_allocation(struct pid_namespace *ns);
 
 /*
diff --git a/kernel/pid.c b/kernel/pid.c
index adf721606..558ca3101 100644
--- a/kernel/pid.c
+++ b/kernel/pid.c
@@ -107,20 +107,14 @@ static void delayed_put_pid(struct rcu_head *rhp)
 	put_pid(pid);
 }
 
-void free_pid(struct pid *pid)
+static void free_pid_locked(struct pid *pid)
 {
 	int i;
-	struct pid_namespace *active_ns;
-
-	lockdep_assert_not_held(&tasklist_lock);
 
-	active_ns = pid->numbers[pid->level].ns;
-	ns_ref_active_put(active_ns);
-
-	spin_lock(&pidmap_lock);
 	for (i = 0; i <= pid->level; i++) {
 		struct upid *upid = pid->numbers + i;
 		struct pid_namespace *ns = upid->ns;
+
 		switch (--ns->pid_allocated) {
 		case 2:
 		case 1:
@@ -138,22 +132,41 @@ void free_pid(struct pid *pid)
 
 		idr_remove(&ns->idr, upid->nr);
 	}
+}
+
+void free_pids_batch(struct pid **pids, unsigned int nr)
+{
+	unsigned int i;
+
+	lockdep_assert_not_held(&tasklist_lock);
+
+	for (i = 0; i < nr; i++)
+		if (pids[i])
+			ns_ref_active_put(pids[i]->numbers[pids[i]->level].ns);
+
+	/* One pidmap_lock hold for the whole batch. */
+	spin_lock(&pidmap_lock);
+	for (i = 0; i < nr; i++)
+		if (pids[i])
+			free_pid_locked(pids[i]);
 	spin_unlock(&pidmap_lock);
 
-	pidfs_remove_pid(pid);
-	call_rcu(&pid->rcu, delayed_put_pid);
+	for (i = 0; i < nr; i++) {
+		if (!pids[i])
+			continue;
+		pidfs_remove_pid(pids[i]);
+		call_rcu(&pids[i]->rcu, delayed_put_pid);
+	}
 }
 
-void free_pids(struct pid **pids)
+void free_pid(struct pid *pid)
 {
-	int tmp;
+	free_pids_batch(&pid, 1);
+}
 
-	/*
-	 * This can batch pidmap_lock.
-	 */
-	for (tmp = PIDTYPE_MAX; --tmp >= 0; )
-		if (pids[tmp])
-			free_pid(pids[tmp]);
+void free_pids(struct pid **pids)
+{
+	free_pids_batch(pids, PIDTYPE_MAX);
 }
 
 struct pid *alloc_pid(struct pid_namespace *ns, pid_t *arg_set_tid,
-- 
2.43.0

