Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046059;
	b=Eve+wyi6LFHsCRmvcpg3EciDIKjb1UYYOVX3tNv3vnY4+HxLsQH3f77qk5pxgwCLmJo/
	 raTtQOM+SLWqm8B4ZN/4oI8H1I9zT26gtH9rGFMKmLtoezG8RNWsOBs0XdYQvDdzBeNP/
	 HbPLQcDOZPO3srERH2GAMXAhh/V8ylfPE74r9GEPTP9jjZTWx5FKaQ2duxfE/vKwh2Zsl
	 0mR4oNoDXZOEJFdo7Ih0NzTZaY2KGX3l9u5drHAeDLZspQG7M76B5QVjEcx60Q2+9HSrf
	 yYtq0sJ1+i8VpgN/TyqY1fOJ3VHbgihPqastWgxAyoDDAOqGvGaMs61Ev9dx5MgV/7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TGQ4rD8n+R+kOmGdge5M0BrIJUgoCQSE7fjAmsCp/LU=;
	b=OH2XxDbalUlPs2/WREIquX359WZua4ECzFZrBf/fWzSnglonnlVfJcsmrIkMIQys0+ST
	 fo9CITi90+seSvaa2R04soH+/Qsber6Jxlnf726FDbL0We6P1Q1wp2lbTT0R4LFU/MmCb
	 9I6daiHT0Wj8yk4MYtFOP1eM0GZm9yK4EPfgeSeKtPgtzb9PAen9ZbwcZ+dG6Eal+TH47
	 F6GnRpUzT4bZnxFlnTFC+4lCdljXK3tYLaAwIHgvb77BV7aj9Vo1GEEfICFmIM+4+PQk2
	 flmJI+cZTzFDJ04M4V9i/5/jG7w3vjJbYXMho+9D9e1zGNQX+L0ntsDJgf+QE1Bep/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/laQvbK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E593A606A31F;
	Wed, 23 Dec 2026 17:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/laQvbK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838F81F000DC;
	Wed, 23 Dec 2026 17:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046058;
	bh=TGQ4rD8n+R+kOmGdge5M0BrIJUgoCQSE7fjAmsCp/LU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z/laQvbK5yNTqoHx47bBeCQiyucSGjbigw5OMh4Sn30KIK1NH1DSR1Zmlb8iHH2TW
	 aDgzmzs6J2ZwPqwGSe0aCTTXOWGDT569b8DYOOSJZx+ZEqmAXaOIC6yJw7z0gNcxyj
	 tFw/noQ3xT6dF60A6T75KVENaXGsQMernjDKvIP48Aj6OMScSejcc4HUvSJZf39jK3
	 WFm0UMQtYJbZRRXbSr29L3LXNEMhmA631bns+wdql5q24f42+cJjSyad+3P7EOi8fV
	 DQlUPkHmMBJEMpNeqqzhK51h7DoSUzm+wwN1quz81g3f9qwvmDv58DHPMl/trg0cxw
	 1d6ANssS/pLpg==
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
Subject: [PATCH v7 1/6] liveupdate: Move file_set_ser handling to luo_session_serialize()
Date: Wed, 23 Dec 2026 12:13:55 -0500
Message-ID: <20261223171414.2923988-2-tatashin@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Early freeze must work without a reserved session entry. Move the file
count and block address into luo_session_serialize() and clear the whole
entry on rollback. The file freeze and unfreeze helpers now operate
only on the file set.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 kernel/liveupdate/luo_file.c     | 72 +++++++++-----------------------
 kernel/liveupdate/luo_internal.h |  6 +--
 kernel/liveupdate/luo_session.c  | 19 +++++----
 3 files changed, 31 insertions(+), 66 deletions(-)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..7b8eab21e2b8 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -48,10 +48,9 @@
  *    handler, calls its .preserve() operation, and creates an internal &struct
  *    luo_file to track the live state.
  *
- * 2. Freeze (Pre-Reboot): Just before the kexec, luo_file_freeze() is called.
- *    It iterates through all preserved files, calls their respective .freeze()
- *    operation, and serializes their final metadata (compatible string, token,
- *    and data handle) into a contiguous memory block for KHO.
+ * 2. Freeze: luo_file_freeze() calls each file's optional .freeze() callback
+ *    and saves the compatible string, token and data handle in preallocated
+ *    KHO blocks.
  *
  * 3. Deserialize: After kexec, luo_file_deserialize() runs when session gets
  *    deserialized (which is when /dev/liveupdate is first opened). It reads the
@@ -442,39 +441,18 @@ static void __luo_file_unfreeze(struct luo_file_set *file_set,
 
 /**
  * luo_file_freeze - Freezes all preserved files and serializes their metadata.
- * @file_set:     The file_set whose files are to be frozen.
- * @file_set_ser: Where to put the serialized file_set.
- *
- * This function is called from the reboot() syscall path, just before the
- * kernel transitions to the new image via kexec. Its purpose is to perform the
- * final preparation and serialization of all preserved files in the file_set.
- *
- * It iterates through each preserved file in FIFO order (the order of
- * preservation) and performs two main actions:
- *
- * 1. Freezes the File: It calls the handler's .freeze() callback for each
- *    file. This gives the handler a final opportunity to quiesce the device or
- *    prepare its state for the upcoming reboot. The handler may update its
- *    private data handle during this step.
- *
- * 2. Serializes Metadata: After a successful freeze, it copies the final file
- *    metadata—the handler's compatible string, the user token, and the final
- *    private data handle—into the pre-allocated contiguous memory buffer
- *    (file_set->files) that will be handed over to the next kernel via KHO.
- *
- * Error Handling (Rollback):
- * This function is atomic. If any handler's .freeze() operation fails, the
- * entire live update is aborted. The __luo_file_unfreeze() helper is
- * immediately called to invoke the .unfreeze() op on all files that were
- * successfully frozen before the point of failure, rolling them back to a
- * running state. The function then returns an error, causing the reboot()
- * syscall to fail.
- *
- * Context: Called only from the liveupdate_reboot() path.
+ * @file_set: The file_set whose files are to be frozen.
+ *
+ * Visit files in preservation order. Call each handler's optional .freeze()
+ * callback before saving its compatible string, token and final data handle
+ * in @file_set->block_set. Handlers must not assume the file is quiescent.
+ *
+ * On failure, undo successful freezes in this file set and clear its blocks.
+ *
+ * Context: Caller holds the session mutex.
  * Return: 0 on success, or a negative errno on failure.
  */
-int luo_file_freeze(struct luo_file_set *file_set,
-		    struct luo_file_set_ser *file_set_ser)
+int luo_file_freeze(struct luo_file_set *file_set)
 {
 	struct luo_file *luo_file;
 	struct kho_block_set_it it;
@@ -508,9 +486,6 @@ int luo_file_freeze(struct luo_file_set *file_set,
 		file_ser->token = luo_file->token;
 	}
 
-	file_set_ser->count = file_set->count;
-	file_set_ser->files = kho_block_set_head_pa(&file_set->block_set);
-
 	return 0;
 
 err_unfreeze:
@@ -520,29 +495,20 @@ int luo_file_freeze(struct luo_file_set *file_set,
 }
 
 /**
- * luo_file_unfreeze - Unfreezes all files in a file_set and clear serialization
- * @file_set:     The file_set whose files are to be unfrozen.
- * @file_set_ser: Serialized file_set.
- *
- * This function rolls back the state of all files in a file_set after the
- * freeze phase has begun but must be aborted. It is the counterpart to
- * luo_file_freeze().
+ * luo_file_unfreeze - Undo a successful luo_file_freeze().
+ * @file_set: The file set to unfreeze.
  *
- * It invokes the __luo_file_unfreeze() helper with a NULL argument, which
- * signals the helper to iterate through all files in the file_set and call
- * their respective .unfreeze() handler callbacks.
+ * Call each handler's optional .unfreeze() callback and clear the serialized
+ * entries.
  *
- * Context: This is called when the live update is aborted during
- *          the reboot() syscall, after luo_file_freeze() has been called.
+ * Context: Caller holds the session mutex.
  */
-void luo_file_unfreeze(struct luo_file_set *file_set,
-		       struct luo_file_set_ser *file_set_ser)
+void luo_file_unfreeze(struct luo_file_set *file_set)
 {
 	if (!file_set->count)
 		return;
 
 	__luo_file_unfreeze(file_set, NULL);
-	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
 /**
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 6c034be2d390..4d67d94db2bb 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -103,10 +103,8 @@ int luo_session_deserialize(void);
 
 int luo_preserve_file(struct luo_file_set *file_set, u64 token, int fd);
 void luo_file_unpreserve_files(struct luo_file_set *file_set);
-int luo_file_freeze(struct luo_file_set *file_set,
-		    struct luo_file_set_ser *file_set_ser);
-void luo_file_unfreeze(struct luo_file_set *file_set,
-		       struct luo_file_set_ser *file_set_ser);
+int luo_file_freeze(struct luo_file_set *file_set);
+void luo_file_unfreeze(struct luo_file_set *file_set);
 int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 		      struct file **filep);
 int luo_file_finish(struct luo_file_set *file_set);
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..5f51022bf05e 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -219,18 +219,16 @@ static int luo_session_finish_one(struct luo_session *session)
 	return luo_file_finish(&session->file_set);
 }
 
-static void luo_session_unfreeze_one(struct luo_session *session,
-				     struct luo_session_ser *ser)
+static void luo_session_unfreeze_one(struct luo_session *session)
 {
 	guard(mutex)(&session->mutex);
-	luo_file_unfreeze(&session->file_set, &ser->file_set_ser);
+	luo_file_unfreeze(&session->file_set);
 }
 
-static int luo_session_freeze_one(struct luo_session *session,
-				  struct luo_session_ser *ser)
+static int luo_session_freeze_one(struct luo_session *session)
 {
 	guard(mutex)(&session->mutex);
-	return luo_file_freeze(&session->file_set, &ser->file_set_ser);
+	return luo_file_freeze(&session->file_set);
 }
 
 static int luo_session_release(struct inode *inodep, struct file *filep)
@@ -655,13 +653,16 @@ int luo_session_serialize(void)
 			goto err_undo;
 		}
 
-		err = luo_session_freeze_one(session, ser);
+		err = luo_session_freeze_one(session);
 		if (err) {
 			kho_block_set_it_prev(&it);
 			goto err_undo;
 		}
 
 		strscpy(ser->name, session->name, sizeof(ser->name));
+		ser->file_set_ser.count = session->file_set.count;
+		ser->file_set_ser.files =
+			kho_block_set_head_pa(&session->file_set.block_set);
 	}
 
 	if (sh->count > 0)
@@ -674,8 +675,8 @@ int luo_session_serialize(void)
 	list_for_each_entry_continue_reverse(session, &sh->list, list) {
 		struct luo_session_ser *ser = kho_block_set_it_prev(&it);
 
-		luo_session_unfreeze_one(session, ser);
-		memset(ser->name, 0, sizeof(ser->name));
+		luo_session_unfreeze_one(session);
+		memset(ser, 0, sizeof(*ser));
 	}
 	up_write(&sh->rwsem);
 	up_write(&luo_session_serialize_rwsem);
-- 
2.98.0.rc2.307.g244b56dba8-goog

