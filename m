Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046062;
	b=jWtGIT3QzwVriUSV0SkhrLi6sVyEYU5FSrHZJJ8thW5seuFRniF8JW5Ja9kAloMpmZ2U
	 wDpqrqCdX5O5uH+QzgKQnMm4/H1T3WdYSileHBw1HGek8Hc00iQ2zOf5a5RTqYStjBg9H
	 v+AuB7UF6tygBAQDSDGeZWVs5O/qstPzoKyDcUlGtsY2iPGFiKg0/vTVtfseTZ23dPMBE
	 5ugdutAZeKnroB8gD3/KA6SsxYU8Cl+1Ov4Z0ANpERuBNorbBenWVfYriDNydmHU+7Iuz
	 Hdk+ClFlFkLdB2VFXEZMJUwAW319F+hNar66FrwV7xd7G8PihyeVd7ivuGWBUybMZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ux+acvnK1t1fvRJ1SjacvfA70o4imH9MJfHLK2cCUTk=;
	b=C+vhK+TupsN8D0EKqwr8yBsYWQqgqmr9oDwimJ1wkSZ5DA3gGGDVmne+/ZWJrw57HBYa
	 9ubXNW1b6998lJWCc+cNIaRrd14FpsTRTTfsxqwx+ohaBbm59ANY0/86TAxL2XmWboDLK
	 ECMvFJUUrqKHc+aM/S/x75ZZb+VtDxxWgi1sWSvDS10J/AT+qc4xtfpvWujoW7999v72H
	 dmA8DtwqUGOuWX3ROky8sRl0NPKaCtI8V5qbphrO1lwA4A/JVdmKgm7WCE9vO3So0kN8n
	 cVbDiKYe7/L2S8v+ww+nF13NK+iRtnYZndMhQLeCHNNuzDLh+Tp2AJ1uDVZYoY28spQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAT248M0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639AD606A6A9;
	Wed, 23 Dec 2026 17:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAT248M0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29EBA1F000DA;
	Wed, 23 Dec 2026 17:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046062;
	bh=Ux+acvnK1t1fvRJ1SjacvfA70o4imH9MJfHLK2cCUTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kAT248M0qy3wkqxdOWzpSJV204I4sFdmamlyJOZBcvRGHuEHLLSfkAkxLqTBXvPXA
	 GfcagIHP2lWQB204DnINIdf2GlmuP4Mgvg5W3JKOkNOb2bb4THc2hcn8QftBAEEo3y
	 OhPLVnDYyorHo5Q1vCMRfCG2H7xNg3AuFqnBV1T2RYt5Ky+es4SgwSwbGiUqm/5ywr
	 44NQbFNMZM0ChdpJ++uPpopeFAHTrn9NVf7XXxWA+JgZ3dvlJBdL4957hUfJdqrlVA
	 ahYu/y7vJ6Xo43ib7SVatfiLsIW6JFHfuYAHScvLfYc5xOyHKGpM2Q9pnJjJV+5iaB
	 gxv5cWvFm0KUw==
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
Subject: [PATCH v7 4/6] liveupdate: Add LIVEUPDATE_SESSION_FREEZE ioctl to freeze sessions early
Date: Wed, 23 Dec 2026 12:13:58 -0500
Message-ID: <20261223171414.2923988-5-tatashin@kernel.org>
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

LUO freezes sessions serially during kexec. Allow userspace to freeze
outgoing sessions in parallel ahead of reboot to reduce blackout time.

Skip the freeze callbacks at kexec for explicitly frozen sessions.
Closing the last session FD rolls back an uncommitted freeze.

Allow LIVEUPDATE_SESSION_FREEZE_COMMIT on the initial freeze or a
subsequent call to serialize the session and its FLBs immediately
and transfer ownership to LUO. Commit is irreversible and allows
the owning process to exit before kexec.

Reject new files on frozen or committed sessions. If a one-step
commit fails, undo the freeze. If the session was already frozen,
leave it frozen so userspace can retry the commit or close the FD.

Document that handlers must not assume files are quiescent during or
after .freeze() and that memfd captures its file position at freeze
time.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 Documentation/userspace-api/liveupdate.rst |  9 ++
 include/linux/liveupdate.h                 |  4 +-
 include/uapi/linux/liveupdate.h            | 47 ++++++++++-
 kernel/liveupdate/luo_file.c               | 32 +++----
 kernel/liveupdate/luo_internal.h           |  3 +
 kernel/liveupdate/luo_session.c            | 98 ++++++++++++++++++----
 mm/memfd_luo.c                             |  5 +-
 7 files changed, 158 insertions(+), 40 deletions(-)

diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index cdd74627ab75..a0eb97cf2332 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -22,6 +22,15 @@ change, so compatibility is not guaranteed when kexec rebooting between
 different kernel versions. This is expected to change and stabilize in a future
 version.
 
+Session Freeze
+==============
+
+By default, LUO freezes sessions serially during kexec. To freeze them in
+parallel before reboot, call ``LIVEUPDATE_SESSION_FREEZE`` on each session
+with ``flags`` set to zero. If preparation fails, close the session FDs to
+roll back. If the owners need to exit before kexec, repeat the ioctl with
+``LIVEUPDATE_SESSION_FREEZE_COMMIT`` once rollback is no longer needed.
+
 Userspace Integration
 =====================
 
diff --git a/include/linux/liveupdate.h b/include/linux/liveupdate.h
index 3837739d2d72..c1d33d0abb31 100644
--- a/include/linux/liveupdate.h
+++ b/include/linux/liveupdate.h
@@ -62,7 +62,9 @@ struct liveupdate_file_op_args {
  *                compatible with the given file.
  * @preserve:     Required. Performs state-saving for the file.
  * @unpreserve:   Required. Cleans up any resources allocated by @preserve.
- * @freeze:       Optional. Final actions just before kernel transition.
+ * @freeze:       Optional. Prepare the file for kexec. Userspace may access
+ *                the file concurrently with or after @freeze, so handlers
+ *                must not assume it is quiescent.
  * @unfreeze:     Optional. Undo freeze operations.
  * @retrieve:     Required. Restores the file in the new kernel.
  * @can_finish:   Optional. Check if this FD can finish, i.e. all restoration
diff --git a/include/uapi/linux/liveupdate.h b/include/uapi/linux/liveupdate.h
index 4043d4038712..e69fc559e0d3 100644
--- a/include/uapi/linux/liveupdate.h
+++ b/include/uapi/linux/liveupdate.h
@@ -60,6 +60,7 @@ enum {
 	LIVEUPDATE_CMD_SESSION_RETRIEVE_FD = 0x41,
 	LIVEUPDATE_CMD_SESSION_FINISH = 0x42,
 	LIVEUPDATE_CMD_SESSION_GET_NAME = 0x43,
+	LIVEUPDATE_CMD_SESSION_FREEZE = 0x44,
 };
 
 /**
@@ -133,9 +134,8 @@ struct liveupdate_ioctl_retrieve_session {
  * (e.g., memfd, kvm, iommufd, VFIO). The kernel validates if this FD type
  * and its dependencies are supported for preservation. If validation passes,
  * the kernel marks the FD internally and *initiates the process* of preparing
- * its state for saving. The actual snapshotting of the state typically occurs
- * during the subsequent %LIVEUPDATE_IOCTL_PREPARE execution phase, though
- * some finalization might occur during freeze.
+ * its state for saving. The handler may save additional state when the
+ * session is frozen.
  * On successful validation and initiation, the kernel uses the @token
  * field with an opaque identifier representing the resource being preserved.
  * This token confirms the FD is targeted for preservation and is required for
@@ -236,4 +236,45 @@ struct liveupdate_session_get_name {
 #define LIVEUPDATE_SESSION_GET_NAME					\
 	_IO(LIVEUPDATE_IOCTL_TYPE, LIVEUPDATE_CMD_SESSION_GET_NAME)
 
+/**
+ * enum liveupdate_session_freeze_flags - Flags for LIVEUPDATE_SESSION_FREEZE
+ * @LIVEUPDATE_SESSION_FREEZE_COMMIT: Transfer ownership of the session to LUO.
+ */
+enum liveupdate_session_freeze_flags {
+	LIVEUPDATE_SESSION_FREEZE_COMMIT = 1 << 0,
+};
+
+/**
+ * struct liveupdate_session_freeze - ioctl(LIVEUPDATE_SESSION_FREEZE)
+ * @size:  Input; sizeof(struct liveupdate_session_freeze)
+ * @flags: Input; Bitmask of enum liveupdate_session_freeze_flags.
+ *
+ * Freeze an outgoing session before kexec. Finish modifying preserved files
+ * first: LUO does not refresh state captured at freeze time, such as a
+ * memfd's file position. Preserving more files after freeze returns -EBUSY.
+ *
+ * With @flags set to 0, closing the last session FD before reboot unfreezes
+ * and unpreserves the files. If kexec is aborted, the session stays frozen
+ * while the FD remains open.
+ *
+ * Set %LIVEUPDATE_SESSION_FREEZE_COMMIT to freeze and commit in one call
+ * or to commit an already frozen session without freezing it again.
+ * Commit is irreversible: LUO serializes the session immediately and keeps
+ * its memory and name reserved even after the last FD is closed. Reusing
+ * the name returns -EEXIST. If the update is aborted, the session cannot
+ * be discarded in the running kernel and is handed over on the next
+ * KHO-enabled kexec.
+ *
+ * Return: 0 on success, -EINVAL for an incoming session, -EOPNOTSUPP for
+ * unknown flags, -EBUSY for a repeated freeze without commit or a freeze
+ * of a committed session, or another negative errno on failure.
+ */
+struct liveupdate_session_freeze {
+	__u32		size;
+	__u32		flags;
+};
+
+#define LIVEUPDATE_SESSION_FREEZE					\
+	_IO(LIVEUPDATE_IOCTL_TYPE, LIVEUPDATE_CMD_SESSION_FREEZE)
+
 #endif /* _UAPI_LIVEUPDATE_H */
diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 3efa0222e5ff..793050a4eecd 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -28,14 +28,11 @@
  *     returns an opaque u64 handle. This is typically performed while the
  *     workload is still active to minimize the downtime during the
  *     actual reboot transition.
- *   - unpreserve(): Cleans up any resources allocated by .preserve(), called
- *     if the preservation process is aborted before the reboot (i.e. session is
- *     closed).
- *   - freeze(): A final pre-reboot opportunity to prepare the state for kexec.
- *     We are already in reboot syscall, and therefore userspace cannot mutate
- *     the file anymore.
- *   - unfreeze(): Undoes the actions of .freeze(), called if the live update
- *     is aborted after the freeze phase.
+ *   - unpreserve(): Releases resources allocated by .preserve() when an
+ *     uncommitted session is closed.
+ *   - freeze(): Prepares the file for kexec on explicit freeze or reboot.
+ *     Userspace may access the file during or after .freeze().
+ *   - unfreeze(): Undoes the actions of .freeze() on rollback.
  *   - retrieve(): Reconstructs the file in the new kernel from the preserved
  *     handle.
  *   - finish(): Performs final check and cleanup in the new kernel. After
@@ -71,17 +68,13 @@
  *
  * File Preservation Lifecycle unhappy paths:
  *
- * 1. Abort Before Reboot: If the userspace agent aborts the live update
- *    process before calling reboot (e.g., by closing the session file
- *    descriptor), the session's release handler calls
- *    luo_file_unpreserve_files(). This invokes the .unpreserve() callback on
- *    all preserved files, ensuring all allocated resources are cleaned up and
- *    returning the system to a clean state.
+ * 1. Abort Before Reboot: Closing the last FD of an uncommitted session
+ *    unfreezes its files if needed, then unpreserves them. Committed sessions
+ *    survive closing the FD.
  *
- * 2. Freeze Failure: During the reboot() syscall, if any handler's .freeze()
- *    op fails, the .unfreeze() op is invoked on all previously *successful*
- *    freezes to roll back their state. The reboot() syscall then returns an
- *    error to userspace, canceling the live update.
+ * 2. Freeze Failure: LUO undoes successful freezes in the failing session.
+ *    At reboot, it also unfreezes earlier sessions frozen during that reboot
+ *    attempt. Sessions explicitly frozen by userspace stay frozen.
  *
  * 3. Finish Failure: In the new kernel, if a handler's .finish() op fails,
  *    the luo_file_finish() operation is aborted. LUO retains ownership of
@@ -518,7 +511,8 @@ int luo_file_freeze(struct luo_file_set *file_set)
  * @file_set: The file set to unfreeze.
  *
  * Call each handler's optional .unfreeze() callback and clear the serialized
- * entries.
+ * entries. LUO does this on reboot rollback, if a one-step commit fails,
+ * or before unpreserving files when a frozen, uncommitted session is closed.
  *
  * Context: Caller holds the session mutex.
  */
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 9acc428d63e8..d108d567adc1 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -66,6 +66,8 @@ struct luo_file_set {
  *              retrieved by a consumer in the new kernel.
  * @serialized: A boolean flag indicating whether this outgoing session has
  *              been serialized into KHO.
+ * @user_frozen: A boolean flag indicating whether this session has been
+ *               frozen explicitly from userspace.
  * @file_set:   A set of files that belong to this session.
  * @mutex:      protects fields in the luo_session.
  */
@@ -74,6 +76,7 @@ struct luo_session {
 	struct list_head list;
 	bool retrieved;
 	bool serialized;
+	bool user_frozen;
 	struct luo_file_set file_set;
 	struct mutex mutex;
 };
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 0ad4d218d48f..7aab3762583d 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -23,21 +23,18 @@
  * - Userspace Interface: Session management is driven from userspace via
  *   ioctls on /dev/liveupdate.
  *
- * - Serialization: Session metadata is preserved using the KHO framework. When
- *   a live update is triggered via kexec, session metadata is serialized into
- *   a chain of linked-blocks and placed in a preserved memory region. The
- *   physical address of the first block header is stored in the centralized
- *   `struct luo_ser` structure.
+ * - Serialization: KHO preserves session metadata in a chain of blocks.
+ *   `struct luo_ser` stores the physical address of the first block.
  *
  * Session Lifecycle:
  *
  * 1.  Creation: A userspace agent calls `luo_session_create()` to create a
  *     new, empty session and receives a file descriptor for it.
  *
- * 2.  Serialization: When the `reboot(LINUX_REBOOT_CMD_KEXEC)` syscall is
- *     made, `luo_session_serialize()` is called. It iterates through all
- *     active sessions and writes their metadata into a memory area preserved
- *     by KHO.
+ * 2.  Serialization: Userspace can freeze a session before reboot with
+ *     `LIVEUPDATE_SESSION_FREEZE`. Committing the session serializes its
+ *     metadata immediately. At kexec, `luo_session_serialize()` freezes
+ *     sessions not already frozen and serializes all uncommitted sessions.
  *
  * 3.  Deserialization (in new kernel): After kexec, `luo_session_deserialize()`
  *     runs, reading the serialized data and creating a list of `struct
@@ -68,7 +65,7 @@
  *    Synchronizes list-level operations for the incoming and outgoing session headers.
  *
  *    - Writer: Taken during list mutation operations (inserting or removing a
- *      session from the list).
+ *      session from the list) and outgoing session serialization.
  *    - Reader: Taken when traversing the list (e.g., retrieving a session by name).
  *
  * 3. `luo_session->mutex` (per-session mutex):
@@ -232,9 +229,11 @@ static int luo_session_prepare_one(struct luo_session *session)
 	if (WARN_ON_ONCE(!ser))
 		return -ENOSPC;
 
-	err = luo_file_freeze(&session->file_set);
-	if (err)
-		return err;
+	if (!session->user_frozen) {
+		err = luo_file_freeze(&session->file_set);
+		if (err)
+			return err;
+	}
 
 	strscpy_pad(ser->name, session->name, sizeof(ser->name));
 	ser->file_set_ser.count = session->file_set.count;
@@ -279,7 +278,9 @@ static int luo_session_finish_one(struct luo_session *session)
 static void luo_session_unfreeze_one(struct luo_session *session)
 {
 	guard(mutex)(&session->mutex);
-	luo_file_unfreeze(&session->file_set);
+	/* Only undo freezes performed during this reboot attempt. */
+	if (!session->user_frozen)
+		luo_file_unfreeze(&session->file_set);
 }
 
 static int luo_session_release(struct inode *inodep, struct file *filep)
@@ -299,8 +300,13 @@ static int luo_session_release(struct inode *inodep, struct file *filep)
 		}
 		sh = &luo_session_global.incoming;
 	} else {
-		scoped_guard(mutex, &session->mutex)
+		scoped_guard(mutex, &session->mutex) {
+			if (session->serialized)
+				return 0;
+			if (session->user_frozen)
+				luo_file_unfreeze(&session->file_set);
 			luo_file_unpreserve_files(&session->file_set);
+		}
 		sh = &luo_session_global.outgoing;
 	}
 
@@ -317,6 +323,9 @@ static int luo_session_preserve_fd(struct luo_session *session,
 	int err;
 
 	guard(mutex)(&session->mutex);
+	if (session->serialized || session->user_frozen)
+		return -EBUSY;
+
 	err = luo_preserve_file(&session->file_set, argp->token, argp->fd);
 	if (err)
 		return err;
@@ -390,11 +399,68 @@ static int luo_session_get_name(struct luo_session *session,
 	return luo_ucmd_respond(ucmd, sizeof(*argp));
 }
 
+static int luo_session_freeze(struct luo_session *session,
+			      struct luo_ucmd *ucmd)
+{
+	struct luo_session_header *sh = &luo_session_global.outgoing;
+	const struct liveupdate_session_freeze *argp = ucmd->cmd;
+	bool commit = argp->flags & LIVEUPDATE_SESSION_FREEZE_COMMIT;
+	bool froze = false;
+	int err;
+
+	if (argp->flags & ~LIVEUPDATE_SESSION_FREEZE_COMMIT)
+		return -EOPNOTSUPP;
+
+	scoped_guard(mutex, &session->mutex) {
+		if (session->serialized || (session->user_frozen && !commit))
+			return -EBUSY;
+
+		if (!session->user_frozen) {
+			err = luo_file_freeze(&session->file_set);
+			if (err)
+				return err;
+
+			session->user_frozen = true;
+			froze = true;
+		}
+	}
+
+	if (!commit)
+		return 0;
+
+	guard(rwsem_write)(&sh->rwsem);
+	guard(mutex)(&session->mutex);
+
+	if (session->serialized)
+		return -EBUSY;
+
+	/*
+	 * A concurrent one-step commit may have failed and undone its freeze.
+	 * For a frozen session, preparation can only fail to reserve a slot
+	 * (-ENOSPC), leaving the iterator and block counts unchanged.
+	 */
+	if (!session->user_frozen)
+		return -ENOSPC;
+
+	if (!*sh->sessions_pa)
+		kho_block_set_it_init(&sh->it, &sh->block_set);
+	err = luo_session_prepare_one(session);
+	if (!err) {
+		luo_session_commit_one(session);
+	} else if (froze) {
+		luo_file_unfreeze(&session->file_set);
+		session->user_frozen = false;
+	}
+
+	return err;
+}
+
 union ucmd_buffer {
 	struct liveupdate_session_finish finish;
 	struct liveupdate_session_preserve_fd preserve;
 	struct liveupdate_session_retrieve_fd retrieve;
 	struct liveupdate_session_get_name get_name;
+	struct liveupdate_session_freeze freeze;
 };
 
 /* Type of sessions the ioctl applies to. */
@@ -432,6 +498,8 @@ static const struct luo_ioctl_op luo_session_ioctl_ops[] = {
 		 struct liveupdate_session_retrieve_fd, token, LUO_IOCTL_INCOMING),
 	IOCTL_OP(LIVEUPDATE_SESSION_GET_NAME, luo_session_get_name,
 		 struct liveupdate_session_get_name, name, LUO_IOCTL_ALL),
+	IOCTL_OP(LIVEUPDATE_SESSION_FREEZE, luo_session_freeze,
+		 struct liveupdate_session_freeze, flags, LUO_IOCTL_OUTGOING),
 };
 
 static bool luo_ioctl_type_valid(struct luo_session *session,
diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..81bd6901c8bf 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -43,8 +43,9 @@
  *   allocating pages for them during preservation.
  *
  * File Position
- *   The current file position is preserved, allowing applications to continue
- *   reading/writing from their last position.
+ *   LUO samples the file position when the session is frozen, either via
+ *   ``LIVEUPDATE_SESSION_FREEZE`` or during reboot. If the position changes
+ *   concurrently with freeze, the restored position is unspecified.
  *
  * File Status Flags
  *   memfds are always opened with ``O_RDWR`` and ``O_LARGEFILE``. This property
-- 
2.98.0.rc2.307.g244b56dba8-goog

