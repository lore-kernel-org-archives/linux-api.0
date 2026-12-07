Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655924;
	b=3hr7QnGz+hI3xPjnAl4s7tjKVIsQg6OcrFYteQDfB2H/k/xiu4BEHzeyyH34IqsbnPO3
	 JCWKhPE6X7DEYqxCkR8naTSvVqhnsZUMm4NnTF0j5XYFu5mHoVrFNrM/j3ei/9eJB9xxH
	 qoHHolZP38VJ7d+cz+WpMfO7ZkrPiYNslFjdu1m24rLpmcnTqO0LrZeht1fFVA1Loed3j
	 Zq/2JSkLrL8IpsV2911a7s/wgZ8TAMIx89x/vQJO9gvdIlLYuQ7PzLX0cHSj8qZ5GmDwj
	 oWZRB27dwOS9idSpO69/fcP7WAF962nd6yNv87NjzIPyi2BMjGC6XQXjk7159SQ2qMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655924;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KUluQFaCiQz7Uln+y/yAUy+5YVNZzEtJSYurpGC8EVI=;
	b=NEdpZw79tU7pv4XlIxORBhps0NSV+12kVHmIHAaWNRQ9VNvfIPtl6HExj6n/4N88EdJs
	 EgAhFBy/7GPIcQeISvKv2q7ehdLNU/8Ygz1ICuApr21UT3ublAHlnI4jeyypNGo6Pf3Qn
	 XLIDELwa/NZHovbzs9hqzgK9grugLUdkImp2Noe7LHWF3M17PWZxXpJPOeqCF2FAnrW/+
	 V+/qwK8J9eicjc51s4zyK+IShg7UClW1fuErVy3VE5ZQmDFGyKMiKvgvXyoCKvajm4gee
	 vHqCu2jgWSVAwY7mN26VYYdXaH+AkSk4DXq5iM4NO/yS42tSIbQQPZQt1SfmX0ofGXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B978606A6B5;
	Mon,  7 Dec 2026 15:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B978606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jjlkC2RGGztQFm;
	Mon,  7 Dec 2026 23:04:19 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id BCBA04055C;
	Mon,  7 Dec 2026 23:05:14 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0Dm7Wb+yhZrlwgDAA--.6832S3;
	Mon, 07 Dec 2026 16:05:14 +0100 (CET)
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
To: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	mcgrof@kernel.org,
	petr.pavlu@suse.com,
	da.gomez@kernel.org,
	samitolvanen@google.com,
	atomlin@atomlin.com,
	akpm@linux-foundation.org,
	wufan@kernel.org,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	stephen.smalley.work@gmail.com,
	omosnacek@gmail.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-modules@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	zohar@linux.ibm.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	linux-integrity@vger.kernel.org,
	pbrobinson@gmail.com,
	zbyszek@in.waw.pl,
	hch@lst.de,
	mjg59@srcf.ucam.org,
	pmatilai@redhat.com,
	jannh@google.com,
	dhowells@redhat.com,
	jikos@kernel.org,
	mkoutny@suse.com,
	petr.vorel@gmail.com,
	lennart@poettering.net,
	kgold@linux.ibm.com,
	linux@weissschuh.net,
	Roberto Sassu <roberto.sassu@huawei.com>
Subject: [PATCH v7 16/20] digest_cache: Reset digest cache on file/directory change
Date: Mon,  7 Dec 2026 15:53:18 +0100
Message-ID: <20261207145329.405000-14-roberto.sassu@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:2hC2B0Dm7Wb+yhZrlwgDAA--.6832S3
X-Coremail-Antispam: 1UD129KBjvAXoWfWr1fCryUWr1fuw47tr1rXrb_yoW8tF4fuo
	ZYvF4UJw10gFy5Zrs8CFnrAa4UWw1F9w1xAr1kJFWDZ3WkWFyUJasrC3WDJFy5Jr18Gr97
	A348Xw4rJFW5Jr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUO07kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr
	4l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Cr1j6rxdM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26rWY6Fy7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWrXVW8Jr
	1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Cr1j6rxdMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	WxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW0oVCq3bIYCTnIWIevJa73UjIFyTuYvjxU
	a8nYUUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftdEwABsq

From: Roberto Sassu <roberto.sassu@huawei.com>

Define the fsnotify mask for file and directory events respectively in
DIGEST_CACHE_FILE_MASK and DIGEST_CACHE_DIR_MASK, and set those masks in
digest_cache_get_mark().

DIGEST_CACHE_FILE_MASK includes FS_OPEN for file write request, FS_MODIFY
for file write and truncate, FS_ATTRIB for unlink notification (via change
of i_nlink) and set/removexattr notification, and FS_MOVE_SELF for file
rename. File descriptors opened with FMODE_NONOTIFY (e.g. fanotify) will
not generate notifications. This gap will be addressed with a different
mechanism (such as an LSM, anyway fanotify requires CAP_SYS_ADMIN). While
request inodes get the full mask, only the FS_ATTRIB event is processed.

DIGEST_CACHE_DIR_MASK includes all the events for the file mask, so that
a directory digest cache is reset on entry reset. In addition, it includes
FS_CREATE and FS_DELETE for directory entry creation and removal,
FS_MOVED_FROM and FS_MOVED_TO for directory entry rename, FS_DELETE_SELF
for the directory itself (FS_MOVE_SELF is already in the file mask),
FS_ATTRIB additionally for trusted.digest_cache.prefetch changes.

DIGEST_CACHE_DIR_MASK also includes FS_EVENT_ON_CHILD, for the directory
to receive a notification about its children, so that the directory can
be reset due to their changes.

Introduce the event handler digest_cache_handle_inode_event() which, for
the events above, attempts to find dig_owner attached to the mark and sets
the RESET bit on that digest cache. It also clears the DIG_PREFETCH_ENABLED
and DIG_PREFETCH_CHECKED digest cache mark flags on FS_ATTRIB of the
directory mark. Introduce also digest_cache_event_str() and the
digest_cache_events array, to print the event as a string in debug
messages.

Set the RESET bit also after inode eviction, since the digest cache could
not receive notifications after freeing the mark.

Setting the RESET bit on the digest cache causes it to be replaced with a
new one the next time it is retrieved with digest_cache_create(). Also, if
a digest cache is found reset by digest_cache_htable_lookup(), the latter
returns the ERR_PTR(-EAGAIN) error pointer, and
digest_cache_lookup_digest() retries the lookup after obtaining a new
digest cache.

If digest_cache_dir_lookup_digest() and digest_cache_dir_lookup_filename()
find the matching digest cache reset, they reset the directory digest cache
too (which cannot be done by digest_cache_free_mark() due to not having
access to the directory inode). This causes the directory digest cache to
be rebuilt with fresh directory entries digest caches. The latter also
releases the found digest cache and returns NULL to fall back to direct
digest cache creation.

Introduce the digest_cache_check_reset() helper, to check the RESET bit in
the passed digest cache, to force rebuilding it. Check also (and set the
RESET bit) when there is a mismatch between the digest cache sequence
number and the global sequence number (the default directory changed, or
all digest caches are reset) and, optionally, if the digest cache is not
connected anymore to its path (in the digest_cache_check_path() function).
Checking the path is not done internally in the Integrity Digest Cache for
performance reasons.

Finally, introduce digest_cache_reset_all() to reset all digest caches
created up to this point, by bumping digest_cache_seq_num. It will be used
to force digest cache revalidation after a policy change by a security
module.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Makefile     |   2 +-
 fs/digest_cache/dir.c        |  26 +++++
 fs/digest_cache/htable.c     |  15 ++-
 fs/digest_cache/internal.h   |  29 +++++
 fs/digest_cache/main.c       |  23 +++-
 fs/digest_cache/reset.c      | 215 +++++++++++++++++++++++++++++++++++
 include/linux/digest_cache.h |   5 +
 7 files changed, 305 insertions(+), 10 deletions(-)
 create mode 100644 fs/digest_cache/reset.c

diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index 4c703c2997a0..6f910e4ab88c 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -6,4 +6,4 @@ obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
 obj-$(CONFIG_DIGEST_CACHE_TLV_PARSER) += parsers/tlv.o
 
 digest_cache-y := main.o new.o sysfs.o htable.o parsers.o populate.o modsig.o \
-		  verif.o dir.o
+		  verif.o dir.o reset.o
diff --git a/fs/digest_cache/dir.c b/fs/digest_cache/dir.c
index 0d850af2e61a..989f56ec5757 100644
--- a/fs/digest_cache/dir.c
+++ b/fs/digest_cache/dir.c
@@ -237,6 +237,10 @@ digest_cache_dir_entry_create(struct file *file_user,
  * before the directory lookup, and searches the digest in the remaining
  * directory entries digest caches.
  *
+ * Finally, it resets the directory digest cache if the digest cache with the
+ * matching digest is reset, to rebuild the directory digest cache with fresh
+ * directory entries digest caches.
+ *
  * Return: A digest cache pointer if the digest is found, NULL if not, the
  *         -EAGAIN error pointer if the dir digest cache changed since get.
  */
@@ -255,6 +259,9 @@ digest_cache_dir_lookup_digest(struct file *file_user,
 	if (list_empty(&digest_cache->dir_entries))
 		return NULL;
 
+	if (digest_cache_check_reset(digest_cache, false))
+		return ERR_PTR(-EAGAIN);
+
 	scoped_with_init_fs()
 		ret = kern_path(digest_cache->path_str, 0, &dir_path);
 	if (ret < 0) {
@@ -312,6 +319,12 @@ digest_cache_dir_lookup_digest(struct file *file_user,
 			break;
 	}
 out:
+	if (found == ERR_PTR(-EAGAIN)) {
+		pr_debug("Resetting %s due to dir entry RESET\n",
+			 digest_cache->path_str);
+		set_bit(RESET, &digest_cache->flags);
+	}
+
 	digest_cache_put(dir_cache);
 	path_put(&dir_path);
 	return found;
@@ -341,6 +354,11 @@ digest_cache_dir_lookup_digest(struct file *file_user,
  * directory digest cache hash table, this function calls
  * digest_cache_prefetch_disable() to disable prefetching.
  *
+ * Finally, it resets the directory digest cache if the digest cache with the
+ * matching file name is reset, to rebuild the directory digest cache with fresh
+ * directory entries digest caches. It also releases the found digest cache and
+ * returns NULL to fall back to direct digest cache creation.
+ *
  * Return: A digest cache reference if the file name is found, NULL if not.
  */
 struct digest_cache *
@@ -389,6 +407,14 @@ digest_cache_dir_lookup_filename(struct file *file_user, struct path *dir_path,
 	    dir_cache->dir_num_entries)
 		digest_cache_prefetch_disable(dir_path, path_str);
 
+	if (found && digest_cache_check_reset(found, false)) {
+		pr_debug("Resetting %s due to dir entry RESET\n",
+			 dir_cache->path_str);
+		set_bit(RESET, &dir_cache->flags);
+		digest_cache_put(found);
+		found = NULL;
+	}
+
 	digest_cache_put(dir_cache);
 	return found;
 }
diff --git a/fs/digest_cache/htable.c b/fs/digest_cache/htable.c
index 60ac5f21e97f..c55d2f111403 100644
--- a/fs/digest_cache/htable.c
+++ b/fs/digest_cache/htable.c
@@ -202,7 +202,8 @@ EXPORT_SYMBOL_GPL(digest_cache_htable_add);
  * This function searches the passed digest, algorithm and digest type in the
  * digest cache.
  *
- * Return: The passed digest cache if the digest is found, NULL if not.
+ * Return: The passed digest cache if the digest is found, NULL if not,
+ *	   or the -EAGAIN error pointer if a digest cache reset occurred.
  */
 struct digest_cache *
 digest_cache_htable_lookup(struct file *file_user,
@@ -219,6 +220,12 @@ digest_cache_htable_lookup(struct file *file_user,
 	if (algo >= HASH_ALGO__LAST || type >= DIGEST_CACHE_TYPE__LAST)
 		return NULL;
 
+	if (digest_cache_check_reset(digest_cache, false)) {
+		pr_debug("Returning ERR_PTR(-EAGAIN) for %s\n",
+			 digest_cache->path_str);
+		return ERR_PTR(-EAGAIN);
+	}
+
 	digest_len = hash_digest_size[algo];
 
 	h = lookup_htable(digest_cache, algo, type);
@@ -263,7 +270,8 @@ EXPORT_SYMBOL_GPL(digest_cache_htable_lookup);
  * updates the digest cache serial.
  *
  * Return: Zero if the digest is found, -ENOENT if the digest is not found,
- *	   -EAGAIN if the dir digest cache changed since get.
+ *	   -EAGAIN if the dir digest cache changed since get, or a digest cache
+ *	   reset occurred.
  */
 int digest_cache_lookup_digest_noretry(struct file *file_user,
 				       struct digest_cache *digest_cache,
@@ -458,7 +466,8 @@ int digest_cache_dir_htable_add(struct digest_cache *dir_cache,
  * This function retrieves under RCU read lock the directory entries digest
  * caches indexed by the passed digests, and then searches the digests in them.
  *
- * Return: A file digest cache if the digest is found, NULL if not.
+ * Return: A file digest cache if the digest is found, NULL if not,
+ *	   or the -EAGAIN error pointer if a digest cache reset occurred.
  */
 struct digest_cache *
 digest_cache_dir_htable_lookup(struct file *file_user,
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index 63c13fc9b2d4..710750c57132 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -16,16 +16,38 @@
 
 #define HTABLE_LOOKUP_MAX_ATTEMPTS 10
 
+#define DIGEST_CACHE_FILE_MASK	(FS_OPEN | FS_MODIFY | FS_ATTRIB | FS_MOVE_SELF)
+#define DIGEST_CACHE_DIR_MASK	(DIGEST_CACHE_FILE_MASK | FS_CREATE | \
+				 FS_DELETE | FS_MOVED_FROM | FS_MOVED_TO | \
+				 FS_DELETE_SELF | FS_EVENT_ON_CHILD)
+
 /* Digest cache bits in flags. */
 #define INIT_IN_PROGRESS	0 /* Digest cache being initialized. */
 #define INVALID_KEEP		1 /* Digest cache invalid (keep dig_owner). */
 #define INVALID_CLEAR		2 /* Digest cache invalid (clear dig_owner). */
 #define IS_DIR			3 /* Digest cache created from dir. */
+#define RESET			4 /* Digest cache to be recreated. */
 
 /* Digest cache inode metadata bits in flags. */
 #define DIG_PREFETCH_CHECKED	0 /* Checked if prefetching enabled. */
 #define DIG_PREFETCH_ENABLED	1 /* Prefetching enabled. */
 
+#define DIG_EV_INFO(x) { x, #x }
+#define DIG_EV_INFO_BUF_LEN 128
+#define DIG_EV_INFO_NAME_SELF "self"
+
+/**
+ * struct digest_cache_ev_info - Info about an fsnotify event
+ * @bit: Event bit
+ * @name: Event name
+ *
+ * This structure contains info about an fsnotify event.
+ */
+struct digest_cache_ev_info {
+	u32 bit;
+	const char *name;
+};
+
 /**
  * struct digest_cache_entry_dir - Entry of a directory digest cache hash table
  * @hnext: Pointer to the next element in the collision list
@@ -345,4 +367,11 @@ digest_cache_dir_lookup_filename(struct file *file_user, struct path *dir_path,
 				 u64 seq_num);
 void digest_cache_dir_free(struct digest_cache *digest_cache);
 
+/* reset.c */
+int digest_cache_handle_inode_event(struct fsnotify_mark *mark, u32 mask,
+				    struct inode *inode, struct inode *dir,
+				    const struct qstr *file_name, u32 cookie);
+bool digest_cache_check_reset(struct digest_cache *digest_cache,
+			      bool check_path);
+
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index bb5a5186bd2f..cac578d2b14b 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -65,6 +65,8 @@ struct digest_cache_mark *digest_cache_get_mark(struct inode *inode, bool alloc)
 
 	fsnotify_init_mark(&dig_mark->mark, digest_cache_group);
 	dig_mark->mark.flags |= FSNOTIFY_MARK_FLAG_NO_IREF;
+	dig_mark->mark.mask = S_ISDIR(inode->i_mode) ? DIGEST_CACHE_DIR_MASK :
+						       DIGEST_CACHE_FILE_MASK;
 
 	ret = fsnotify_add_inode_mark(&dig_mark->mark, inode, 0);
 	if (!ret)
@@ -417,10 +419,11 @@ static void digest_cache_end_query(struct digest_cache_mark *dig_mark_user)
  * this function returns NULL.
  *
  * After the checks, if dig_owner exists and has the INVALID_CLEAR flag set,
- * this function releases and clears it. If dig_owner is NULL in the inode mark,
- * this function creates a new digest cache with reference count set to 1, sets
- * it to dig_owner (consumes the reference) and consequently increments again
- * the digest cache reference count for the reference returned to the caller.
+ * or the digest cache is reset, this function releases and clears it. If
+ * dig_owner is NULL in the inode mark, this function creates a new digest cache
+ * with reference count set to 1, sets it to dig_owner (consumes the reference)
+ * and consequently increments again the digest cache reference count for the
+ * reference returned to the caller.
  *
  * Otherwise, it simply increments the reference count of the existing
  * dig_owner for the reference returned to the caller.
@@ -463,7 +466,8 @@ struct digest_cache *digest_cache_create(struct file *file_user,
 		goto out_unlock;
 
 	if (dig_mark->dig_owner &&
-	    test_bit(INVALID_CLEAR, &dig_mark->dig_owner->flags)) {
+	    (test_bit(INVALID_CLEAR, &dig_mark->dig_owner->flags) ||
+	     digest_cache_check_reset(dig_mark->dig_owner, false))) {
 		digest_cache_put(dig_mark->dig_owner);
 		WRITE_ONCE(dig_mark->dig_owner, NULL);
 	}
@@ -586,6 +590,10 @@ EXPORT_SYMBOL_GPL(digest_cache_put);
  * On inode eviction/unlink/fs unmount, this function releases the reference
  * to the digest cache stored in the digest_cache_mark structure, and puts the
  * digest_cache_mark itself.
+ *
+ * For dig_owner, also set the RESET bit, to force users to rebuild it,
+ * otherwise they will not get notifications on operations on the corresponding
+ * digest list.
  */
 static void digest_cache_free_mark(struct fsnotify_mark *inode_mark)
 {
@@ -593,13 +601,16 @@ static void digest_cache_free_mark(struct fsnotify_mark *inode_mark)
 
 	dig_mark = digest_cache_mark_inode(inode_mark);
 	mutex_destroy(&dig_mark->dig_mutex);
-	if (dig_mark->dig_owner)
+	if (dig_mark->dig_owner) {
+		set_bit(RESET, &dig_mark->dig_owner->flags);
 		digest_cache_put(dig_mark->dig_owner);
+	}
 
 	kmem_cache_free(digest_cache_mark_cachep, dig_mark);
 }
 
 static const struct fsnotify_ops digest_cache_fsnotify_ops = {
+	.handle_inode_event = digest_cache_handle_inode_event,
 	.free_mark = digest_cache_free_mark,
 };
 
diff --git a/fs/digest_cache/reset.c b/fs/digest_cache/reset.c
new file mode 100644
index 000000000000..d8e0053aa174
--- /dev/null
+++ b/fs/digest_cache/reset.c
@@ -0,0 +1,215 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Reset digest cache on digest lists/directory modifications.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+#include <linux/namei.h>
+
+#include "internal.h"
+
+static const struct digest_cache_ev_info digest_cache_events[] = {
+	DIG_EV_INFO(FS_MODIFY), DIG_EV_INFO(FS_ATTRIB), DIG_EV_INFO(FS_OPEN),
+	DIG_EV_INFO(FS_MOVE_SELF), DIG_EV_INFO(FS_DELETE_SELF),
+	DIG_EV_INFO(FS_CREATE), DIG_EV_INFO(FS_DELETE),
+	DIG_EV_INFO(FS_MOVED_FROM), DIG_EV_INFO(FS_MOVED_TO),
+	DIG_EV_INFO(FS_EVENT_ON_CHILD)
+};
+
+/**
+ * digest_cache_event_str - Print a string of the inode mark event
+ * @mask: Event mask
+ * @buf: Buffer the string is written to
+ * @buf_len: Length of @buf
+ *
+ * This function writes in the passed buffer a string of the event, taken from
+ * the digest_cache_events array.
+ *
+ * Return: The passed buffer.
+ */
+static const char *digest_cache_event_str(u32 mask, char *buf, size_t buf_len)
+{
+	size_t n = 0, i;
+
+	buf[0] = '\0';
+	for (i = 0; i < ARRAY_SIZE(digest_cache_events); i++)
+		if (mask & digest_cache_events[i].bit)
+			n += scnprintf(buf + n, buf_len - n, "%s%s",
+				       (n) ? "|" : "",
+				       digest_cache_events[i].name);
+	return buf;
+}
+
+/**
+ * digest_cache_handle_inode_event - Handle an inode mark event
+ * @mark: Inode mark
+ * @mask: Event mask
+ * @inode: Inode for which the event is generated
+ * @dir: Parent directory of @inode
+ * @file_name: File name (can be NULL)
+ * @cookie: Event cookie
+ *
+ * This function attempts to find the digest cache mark from the inode mark and
+ * to set the RESET bit in dig_owner, if found in the digest cache mark. For
+ * the open event, RESET is done only if there is a write (and digest cache
+ * can be recreated only when all the writers are gone or kernel_read_file()
+ * returns an error).
+ *
+ * Return immediately if the event is not FS_ATTRIB and the inode is a request
+ * inode (for which only set/removexattr events are relevant).
+ *
+ * This function also clears DIG_PREFETCH_ENABLED and DIG_PREFETCH_CHECKED on
+ * the FS_ATTRIB event of the digest list directory.
+ *
+ * Return: Zero.
+ */
+int digest_cache_handle_inode_event(struct fsnotify_mark *mark, u32 mask,
+				    struct inode *inode, struct inode *dir,
+				    const struct qstr *file_name, u32 cookie)
+{
+	struct digest_cache_mark *dig_mark =
+		container_of(mark, struct digest_cache_mark, mark);
+	char evbuf[DIG_EV_INFO_BUF_LEN];
+	const char *file_name_str = (file_name) ?
+				    (const char *)file_name->name :
+				    DIG_EV_INFO_NAME_SELF;
+	unsigned int file_name_len = (file_name) ? file_name->len :
+				     (sizeof(DIG_EV_INFO_NAME_SELF) - 1);
+
+	if (mask & FS_OPEN && !inode_is_open_for_write(inode))
+		return 0;
+
+	if (!(mask & FS_ATTRIB) && !READ_ONCE(dig_mark->dig_owner))
+		return 0;
+
+	mutex_lock(&dig_mark->dig_mutex);
+	if (dig_mark->dig_owner &&
+	    !test_and_set_bit(RESET, &dig_mark->dig_owner->flags)) {
+		pr_debug("Resetting %.*s, reason: %s\n", (int)file_name_len,
+			 file_name_str, digest_cache_event_str(mask, evbuf,
+							       sizeof(evbuf)));
+	}
+
+	/* trusted.digest_cache.prefetch may have changed, force new check. */
+	if ((mask & FS_ATTRIB) && !(mask & FS_EVENT_ON_CHILD)) {
+		if (S_ISDIR(inode->i_mode))
+			dig_mark->flags &= ~(BIT(DIG_PREFETCH_ENABLED) |
+					     BIT(DIG_PREFETCH_CHECKED));
+	}
+	mutex_unlock(&dig_mark->dig_mutex);
+
+	return 0;
+}
+
+/**
+ * digest_cache_check_path - Check if a digest cache is connected to its path
+ * @digest_cache: Digest cache to check
+ *
+ * This function resolves the digest cache path string into the inode and checks
+ * if the passed digest cache is the same as the digest cache attached to that
+ * inode.
+ *
+ * Return: True if the digest cache is still connected to the inode the digest
+ *         cache path resolves to, false otherwise.
+ */
+static bool digest_cache_check_path(struct digest_cache *digest_cache)
+{
+	struct digest_cache_mark *dig_mark;
+	struct path digest_list_path;
+	struct inode *inode;
+	bool match = false;
+	int ret;
+
+	scoped_with_init_fs()
+		ret = kern_path(digest_cache->path_str, 0, &digest_list_path);
+	if (ret < 0) {
+		pr_debug("Cannot find path %s\n", digest_cache->path_str);
+		return false;
+	}
+
+	inode = d_backing_inode(digest_list_path.dentry);
+
+	dig_mark = digest_cache_get_mark(inode, false);
+	if (unlikely(!dig_mark)) {
+		path_put(&digest_list_path);
+		return false;
+	}
+
+	match = (READ_ONCE(dig_mark->dig_owner) == digest_cache);
+	digest_cache_put_mark(dig_mark);
+	path_put(&digest_list_path);
+	return match;
+}
+
+/**
+ * digest_cache_check_reset - Check if a digest cache must be reset
+ * @digest_cache: Digest cache to check
+ * @check_path: Whether or not to check if digest cache is connected to its path
+ *
+ * This function tests the RESET bit to determine if the current digest cache
+ * must be reset. It also checks if the digest cache is outdated (the default
+ * path changed, or all digest caches are reset) and, optionally, if the digest
+ * cache is still connected to its path.
+ *
+ * Return: True if a reset occurred in the digest cache, false otherwise.
+ */
+bool digest_cache_check_reset(struct digest_cache *digest_cache,
+			      bool check_path)
+{
+	u64 seq_num;
+
+	if (!digest_cache)
+		return false;
+
+	if (test_bit(RESET, &digest_cache->flags)) {
+		pr_debug("Digest cache %s:%llu, found RESET\n",
+			 digest_cache->path_str, digest_cache->serial);
+		return true;
+	}
+
+	seq_num = atomic64_read(&digest_cache_seq_num);
+
+	if (digest_cache->seq_num != seq_num) {
+		pr_debug("Digest cache %s:%llu seq num mismatch (found: %llu, current: %llu)\n",
+			 digest_cache->path_str, digest_cache->serial,
+			 digest_cache->seq_num, seq_num);
+		set_bit(RESET, &digest_cache->flags);
+		return true;
+	}
+
+	if (check_path && !digest_cache_check_path(digest_cache)) {
+		pr_debug("Digest cache %s:%llu not connected to its path\n",
+			 digest_cache->path_str, digest_cache->serial);
+		set_bit(RESET, &digest_cache->flags);
+		return true;
+	}
+
+	pr_debug("Digest cache %s:%llu, no RESET\n", digest_cache->path_str,
+		 digest_cache->serial);
+	return false;
+}
+
+/**
+ * digest_cache_reset_all - Reset all digest caches
+ *
+ * This function resets all the digest caches by bumping the global digest
+ * cache sequence number, under digest_cache_change_sem in write mode. It must
+ * be called after the change requiring the reset is visible (e.g. after a new
+ * security policy is active), so that the digest caches created after the
+ * reset observe the change.
+ */
+void digest_cache_reset_all(void)
+{
+	u64 seq_num;
+
+	down_write(&digest_cache_change_sem);
+	seq_num = atomic64_inc_return(&digest_cache_seq_num);
+	up_write(&digest_cache_change_sem);
+
+	pr_debug("Reset all digest caches, new seq num %llu\n", seq_num);
+}
+EXPORT_SYMBOL_GPL(digest_cache_reset_all);
diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
index ddabeca53879..6dc9dd06d26e 100644
--- a/include/linux/digest_cache.h
+++ b/include/linux/digest_cache.h
@@ -77,6 +77,7 @@ int digest_cache_verif_set(struct file *file, const char *verif_id,
 			   const void *data, size_t data_len, gfp_t flags);
 ssize_t digest_cache_verif_read(u64 digest_cache_serial, const char *verif_id,
 				void *buf, size_t buf_len, loff_t offset);
+void digest_cache_reset_all(void);
 
 /* Parser API */
 int digest_cache_htable_init(struct digest_cache *digest_cache,
@@ -140,6 +141,10 @@ static inline ssize_t digest_cache_verif_read(u64 digest_cache_serial,
 	return -EOPNOTSUPP;
 }
 
+static inline void digest_cache_reset_all(void)
+{
+}
+
 static inline int digest_cache_htable_init(struct digest_cache *digest_cache,
 					   u64 num_digests, enum hash_algo algo,
 					   enum digest_cache_types type)
-- 
2.43.0

