Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046060;
	b=yHcJ+VBezlXkJxiNfrqKoahW6eoigzQyeKErFVem1wz0omKHFTc0YbZU/5BM0fn/czsC
	 0xForx4nmeLUc2/4kwAakvKNBm2oj4wzhGno7IQJhBQGN+DD1FrizB7HOTdn6qglW2M2M
	 DOehHryy/FHxeJ1cFxmm90Kx1JchK+aHi7WMcI93oA9AciT2czInjNyRKhC50pQQxk1Y2
	 sV8ZmUJlDtyrdCDjHAPaOXNlpU0zX5GYsDDSzvPsxC56vqDP1Tzq6XAN3q6pt8k9lEytE
	 V8JgJ2AWcErAl2mXHJXhU6IPBoDruLe6SzNx9QDQ65TSD4O6W9L8o93ktGY7DwDQOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l+kJ/WvaoOOAZixd0YCydfiMyyrcOAhrNnawukwHaJw=;
	b=4l3bLt5d430FVn/KE6zo2VSB3FOzE/nWvkCcFggDqq9BMMw4oATtEeBnfS0a/KoHN6yi
	 bIiv2rtUuckAs0NZqZ/Odplif0glvpMnaMVUkzcRTxulkqQ96IY4sVIW9GBS8WLtWlZz3
	 1K258TnXSUFUs7hkhpDgO1i2X2cqEbQFW39RCFyHCxZ8SHQNcYAcrpTSdP7U54GRU7vRp
	 26LagsK1SN+gijehQO1O+qSlXG0lS+N6hHNjJixAs0yVDLlk0ZXpul6+m1G2dUZTwKtbz
	 8RtVMShL9bi3H41t/3THRL/aungA8jECgV02d/LUMEqP3zQLckAhM3oxLhMDMrBb6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rtcp8Nw3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30256606A337;
	Wed, 23 Dec 2026 17:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rtcp8Nw3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38C01F000DA;
	Wed, 23 Dec 2026 17:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046059;
	bh=l+kJ/WvaoOOAZixd0YCydfiMyyrcOAhrNnawukwHaJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rtcp8Nw3bc/yMRTuO9IUv6NnHNqzKPrwBlT3xEPuyjvH6HrODxA/2w6Y2bUW2JQD6
	 gQdAf4dj325gIt4tRTig4Rbc8KT36SR42FFFKTDKslK4LBlNSL0Q+v2dQDR40s0055
	 /rxi0rs/rXfmd6JL6f9+HzWzm396hODAMw1u8n0i4WCepO52jtO1kz/qspS8OQJ5W8
	 vjvl+J3xFt9rinROCexKJhLWfiHTe7WyT+vei1v/fF61Qp7+q7jJp0ypnXrGumIlTA
	 X3vAK7hj/wgV12m+5UU3++g0S4S5fjWqq5xeIL38jnlkmFrLB2J1y3VN95L1ST3Uuz
	 En9/Wnx0kVO6g==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	corbet@lwn.net,
	linux-api@vger.kernel.org,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: graf@amazon.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH v7 2/6] liveupdate: luo_session: support incremental session serialization
Date: Wed, 23 Dec 2026 12:13:56 -0500
Message-ID: <20261223171414.2923988-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223171414.2923988-1-tatashin@kernel.org>
References: <20261223171414.2923988-1-tatashin@kernel.org>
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

To allow sessions to be committed before reboot, keep the append
iterator in the outgoing session header and skip sessions that have
already been serialized.

At kexec, reserve a slot for each remaining session, freeze its files
and fill in the slot. Mark the sessions serialized in a second pass,
only after all reservations and freeze callbacks have succeeded.
Otherwise, a failure in a later session would leave earlier sessions
frozen and cause a retry to reuse their stale state.

Save the iterator before the first pass. A reservation also updates
the entry count in the block header, so restoring the iterator alone
is not enough. Replace kho_block_set_it_prev() with
kho_block_set_it_truncate() to restore the block counts on failure
and undo only the freezes performed during this attempt.

Reset the iterator when the last outgoing session is removed so it
cannot retain a pointer to a freed block after a failed kexec.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 include/linux/kho/block.h        |   2 +-
 kernel/liveupdate/kho_block.c    |  27 +++-----
 kernel/liveupdate/luo_internal.h |   3 +
 kernel/liveupdate/luo_session.c  | 106 +++++++++++++++++++++----------
 4 files changed, 88 insertions(+), 50 deletions(-)

diff --git a/include/linux/kho/block.h b/include/linux/kho/block.h
index 93a7cc2be5f5..ce160392abec 100644
--- a/include/linux/kho/block.h
+++ b/include/linux/kho/block.h
@@ -101,6 +101,6 @@ static inline bool kho_block_set_is_empty(struct kho_block_set *bs)
 void kho_block_set_it_init(struct kho_block_set_it *it, struct kho_block_set *bs);
 void *kho_block_set_it_reserve_entry(struct kho_block_set_it *it);
 void *kho_block_set_it_read_entry(struct kho_block_set_it *it);
-void *kho_block_set_it_prev(struct kho_block_set_it *it);
+void kho_block_set_it_truncate(const struct kho_block_set_it *it);
 
 #endif /* _LINUX_KHO_BLOCK_H */
diff --git a/kernel/liveupdate/kho_block.c b/kernel/liveupdate/kho_block.c
index 6cedcd36bfd2..962042ebf312 100644
--- a/kernel/liveupdate/kho_block.c
+++ b/kernel/liveupdate/kho_block.c
@@ -391,26 +391,19 @@ void *kho_block_set_it_read_entry(struct kho_block_set_it *it)
 }
 
 /**
- * kho_block_set_it_prev - Return the previous entry slot in the block set.
- * @it: The block iterator.
- *
- * If the current index is at the start of a block, it automatically moves to
- * the end of the previous block.
+ * kho_block_set_it_truncate - Discard entries appended since a saved position.
+ * @it: Iterator saved before appending to the block set.
  *
- * Return: A pointer to the previous entry slot, or NULL if at the very
- * beginning of the block set.
+ * Restore the block counts without freeing storage or clearing the slots.
  */
-void *kho_block_set_it_prev(struct kho_block_set_it *it)
+void kho_block_set_it_truncate(const struct kho_block_set_it *it)
 {
-	if (!it->block)
-		return NULL;
+	struct kho_block *block = it->block;
 
-	if (it->i == 0) {
-		if (list_is_first(&it->block->list, &it->bs->blocks))
-			return NULL;
-		it->block = list_prev_entry(it->block, list);
-		it->i = it->bs->count_per_block;
-	}
+	if (!block)
+		return;
 
-	return kho_block_entry(it, --it->i);
+	block->ser->count = it->i;
+	list_for_each_entry_continue(block, &it->bs->blocks, list)
+		block->ser->count = 0;
 }
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 4d67d94db2bb..afca10c473d4 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -64,6 +64,8 @@ struct luo_file_set {
  *              previous kernel) sessions.
  * @retrieved:  A boolean flag indicating whether this session has been
  *              retrieved by a consumer in the new kernel.
+ * @serialized: A boolean flag indicating whether this outgoing session has
+ *              been serialized into KHO.
  * @file_set:   A set of files that belong to this session.
  * @mutex:      protects fields in the luo_session.
  */
@@ -71,6 +73,7 @@ struct luo_session {
 	char name[LIVEUPDATE_SESSION_NAME_LENGTH];
 	struct list_head list;
 	bool retrieved;
+	bool serialized;
 	struct luo_file_set file_set;
 	struct mutex mutex;
 };
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 5f51022bf05e..24f5cfa2cd6f 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -94,6 +94,7 @@
 #include <linux/kho/abi/luo.h>
 #include <linux/list.h>
 #include <linux/liveupdate.h>
+#include <linux/lockdep.h>
 #include <linux/mutex.h>
 #include <linux/rwsem.h>
 #include <linux/slab.h>
@@ -108,6 +109,8 @@ static DECLARE_RWSEM(luo_session_serialize_rwsem);
  * @rwsem:       A read-write semaphore providing synchronized access to the
  *               session list and other fields in this structure.
  * @block_set:   The set of serialization blocks.
+ * @it:          Iterator tracking the next slot in @block_set for outgoing
+ *               session serialization.
  * @sessions_pa: Points to the location of sessions_pa within struct luo_ser.
  * @active:      Set to true when first initialized. If previous kernel did not
  *               send session data, active stays false for incoming.
@@ -117,6 +120,7 @@ struct luo_session_header {
 	struct list_head list;
 	struct rw_semaphore rwsem;
 	struct kho_block_set block_set;
+	struct kho_block_set_it it;
 	u64 *sessions_pa;
 	bool active;
 };
@@ -203,14 +207,59 @@ static int luo_session_insert(struct luo_session_header *sh,
 	return 0;
 }
 
+/*
+ * If freezing fails, the slot remains reserved. The caller must restore
+ * sh->it and truncate the block set to the saved position.
+ */
+static int luo_session_prepare_one(struct luo_session *session)
+{
+	struct luo_session_header *sh = &luo_session_global.outgoing;
+	struct luo_session_ser *ser;
+	int err;
+
+	lockdep_assert_held_write(&sh->rwsem);
+	lockdep_assert_held(&session->mutex);
+
+	/* Reserve the preallocated slot before freezing this session. */
+	ser = kho_block_set_it_reserve_entry(&sh->it);
+	if (WARN_ON_ONCE(!ser))
+		return -ENOSPC;
+
+	err = luo_file_freeze(&session->file_set);
+	if (err)
+		return err;
+
+	strscpy_pad(ser->name, session->name, sizeof(ser->name));
+	ser->file_set_ser.count = session->file_set.count;
+	ser->file_set_ser.files =
+		kho_block_set_head_pa(&session->file_set.block_set);
+
+	return 0;
+}
+
+static void luo_session_commit_one(struct luo_session *session)
+{
+	struct luo_session_header *sh = &luo_session_global.outgoing;
+
+	lockdep_assert_held_write(&sh->rwsem);
+	lockdep_assert_held(&session->mutex);
+
+	if (!*sh->sessions_pa)
+		*sh->sessions_pa = kho_block_set_head_pa(&sh->block_set);
+	session->serialized = true;
+}
+
 static void luo_session_remove(struct luo_session_header *sh,
 			       struct luo_session *session)
 {
 	guard(rwsem_write)(&sh->rwsem);
 	list_del(&session->list);
 	sh->count--;
-	if (sh == &luo_session_global.outgoing)
+	if (sh == &luo_session_global.outgoing) {
 		kho_block_set_shrink(&sh->block_set, sh->count);
+		if (!sh->count)
+			kho_block_set_it_init(&sh->it, &sh->block_set);
+	}
 }
 
 static int luo_session_finish_one(struct luo_session *session)
@@ -225,12 +274,6 @@ static void luo_session_unfreeze_one(struct luo_session *session)
 	luo_file_unfreeze(&session->file_set);
 }
 
-static int luo_session_freeze_one(struct luo_session *session)
-{
-	guard(mutex)(&session->mutex);
-	return luo_file_freeze(&session->file_set);
-}
-
 static int luo_session_release(struct inode *inodep, struct file *filep)
 {
 	struct luo_session *session = filep->private_data;
@@ -634,49 +677,48 @@ int luo_session_deserialize(void)
 int luo_session_serialize(void)
 {
 	struct luo_session_header *sh = &luo_session_global.outgoing;
+	struct kho_block_set_it saved;
 	struct luo_session *session;
-	struct kho_block_set_it it;
 	int err;
 
 	down_write(&luo_session_serialize_rwsem);
 	down_write(&sh->rwsem);
-	*sh->sessions_pa = 0;
 
-	kho_block_set_it_init(&it, &sh->block_set);
+	if (!*sh->sessions_pa)
+		kho_block_set_it_init(&sh->it, &sh->block_set);
+	saved = sh->it;
 
 	list_for_each_entry(session, &sh->list, list) {
-		struct luo_session_ser *ser = kho_block_set_it_reserve_entry(&it);
+		if (session->serialized)
+			continue;
 
-		/* This should not fail normally as blocks were pre-allocated */
-		if (WARN_ON_ONCE(!ser)) {
-			err = -ENOSPC;
-			goto err_undo;
-		}
+		mutex_lock(&session->mutex);
+		err = luo_session_prepare_one(session);
+		mutex_unlock(&session->mutex);
+		if (err)
+			goto err_unfreeze;
+	}
 
-		err = luo_session_freeze_one(session);
-		if (err) {
-			kho_block_set_it_prev(&it);
-			goto err_undo;
-		}
+	/* Commit only after all reservations and freeze callbacks succeed. */
+	list_for_each_entry(session, &sh->list, list) {
+		if (session->serialized)
+			continue;
 
-		strscpy(ser->name, session->name, sizeof(ser->name));
-		ser->file_set_ser.count = session->file_set.count;
-		ser->file_set_ser.files =
-			kho_block_set_head_pa(&session->file_set.block_set);
+		mutex_lock(&session->mutex);
+		luo_session_commit_one(session);
+		mutex_unlock(&session->mutex);
 	}
 
-	if (sh->count > 0)
-		*sh->sessions_pa = kho_block_set_head_pa(&sh->block_set);
 	up_write(&sh->rwsem);
 
 	return 0;
 
-err_undo:
+err_unfreeze:
+	sh->it = saved;
+	kho_block_set_it_truncate(&sh->it);
 	list_for_each_entry_continue_reverse(session, &sh->list, list) {
-		struct luo_session_ser *ser = kho_block_set_it_prev(&it);
-
-		luo_session_unfreeze_one(session);
-		memset(ser, 0, sizeof(*ser));
+		if (!session->serialized)
+			luo_session_unfreeze_one(session);
 	}
 	up_write(&sh->rwsem);
 	up_write(&luo_session_serialize_rwsem);
-- 
2.98.0.rc2.307.g244b56dba8-goog

