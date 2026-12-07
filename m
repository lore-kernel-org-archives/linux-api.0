Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656011;
	b=4pM9E/+71OVlAbQNQjig4RNl9FHGAD975gFbq1sT+l/ePFLQ8xrLunmiiNfmwLbVVaZp
	 TjhNBX3zUQ/ym20bN4BLyjOppwGBUgL8Ra7NoKd1pyeZdQmJb2r4qnGuYWRa4R7+z6zn9
	 +xQiIkNN6EukU5yeu+viOgX2kW19MV1qSo1Q0xB26M7G3BQ+2KMeOuI+yRwvYWramtWLv
	 TUTsTi2BdUVcUIRcfVQut7dyYvKwaxXjWFOft3yc7aDted92v+Umyd19PM+M4BBaD0kKX
	 ZgXVdEb/HQiHMUQitLLPu1d/JjcX8stujlF6LDzkH0xFzjmP3p2mQAJ1tT1w7zQ9wgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656011;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Cbu5Ibkmp9/uCVJcEQZk53WmLej92V0zguOoCAeiL3c=;
	b=UxltYM/LjzSChO6D8PbPQ2hLAtC7nYDSAjO+Ovz4FtG8yIe6xLodzuVV+1FJ6QVEGPT9
	 TNZWcBhSc6K0CtzWny4Wk4db8zwZxulVPclwlvpevrt199DlqUy04m6XI5RPP6R8ZPGwO
	 8ZFpIJn8NZyY7Q7nn7l9jUOUWx/JlM8fYltkvzYw3W/kusPf8D7UE2zssIG4mrjmpjxri
	 pyBrjd3w3YczYTcTJS01suroxDDZ/1WSPKIbnOuj+mHjUD3fOow/hCc6mw02qxfXRTyj3
	 jQE5oLx8FuaSiVpy+3f8yArepIbCH6AzJtnb/pNba0FkgOGIVjTJnL6otvvT6aSgnZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A350606A683;
	Mon,  7 Dec 2026 15:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A350606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjlln34r9z1HCZK;
	Mon,  7 Dec 2026 23:05:41 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id C354340545;
	Mon,  7 Dec 2026 23:06:42 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0AmxmVpyxZrWwkDAA--.2546S2;
	Mon, 07 Dec 2026 16:06:42 +0100 (CET)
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
Subject: [PATCH v7 17/20] digest_cache: Track digest lookup results
Date: Mon,  7 Dec 2026 15:53:19 +0100
Message-ID: <20261207145329.405000-15-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:2hC2B0AmxmVpyxZrWwkDAA--.2546S2
X-Coremail-Antispam: 1UD129KBjvAXoWfAw4fKr1fZw13Cw47uw4UArb_yoW5WryUGo
	Z0vF4UAw10gFyUZr1ku3Z7Aa47W3yF9w1xAr1kJ3y5Za18WrWUCa4DuFnrJFy5Jr18Gr97
	Z348Jw45JFWUJr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYs7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4
	AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF
	7I0E14v26F4UJVW0owA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIEc7
	CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4
	IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x02
	62kKe7AKxVWrXVW3AwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	Wrv_Gr1UMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2
	IY6xkF7I0E14v26F4UJVW0owCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280
	aVAFwI0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_GcCE3sUvcSsGvfC2KfnxnUUI43
	ZEXa7IUn7CztUUUUU==
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAGDWsWKetdHQAAs2

From: Roberto Sassu <roberto.sassu@huawei.com>

Resetting the owned digest cache depending on the digest list or digest
list directory events is not enough. Setting or removing the
trusted.digest_cache.list xattr on the request inodes does not cause a
digest cache reset (no digest cache is stored in the request inodes), and
users that made a decision based on a digest lookup would not know that the
lookup result might have changed.

Introduce the digest_cache_result structure, to keep track of the lookup
results for the request inodes, and store them in the results linked list
in the digest cache mark of the request inodes, so that events can be
delivered by fsnotify for them. A lookup result stores the serial of the
found digest cache, without holding a reference to it. There is one lookup
result per digest algorithm and type, since lookups of different digests of
the same file can find different digest caches, if the digest lists are
taken from a directory.

Rename digest_cache_lookup_digest() to _digest_cache_lookup_digest() and
wrap it with the original function name. In the wrapper, get the digest
cache mark of the request inode and sample the generation of its xattr
(xattr_gen), before the lookup reads the trusted.digest_cache.list xattr.
After a successful lookup, call digest_cache_result_set() to store the
serial of the found digest cache in the lookup result for the digest
algorithm and type, replacing the previous one, unless xattr_gen changed
meanwhile.

Before the full lookup, the wrapper also tries a fast path: it calls
digest_cache_result_get() to get the digest cache of the lookup result for
the digest algorithm and type, if still valid (without checking the digest
cache path, can be done on revalidation), and searches the digest there.
If found, it returns the serial of that digest cache without walking paths,
reading the xattr or reading digest lists. This benefits the users that do
not cache the lookup result themselves (e.g. IPE). For digest lists in a
directory, the fast path returns the digest cache where the digest was
previously found, even if another digest list processed earlier contains
the same digest, which is still a valid result.

If there is an FS_ATTRIB event on a regular file (possible
set/removexattr() on the trusted.digest_cache.list xattr), increment
xattr_gen and remove all the lookup results of the request inode, by
calling digest_cache_result_changed(). Lookups in progress do not store
their result, since they sampled the previous generation.

If the mark is being attached while the event is emitted (i.e. on the
first lookup for the request inode), the event might not be delivered,
and the lookup relies on reading the updated xattr value. That is
guaranteed if the filesystem serializes xattr reads and writes, but not
if it reads xattrs locklessly, in which case the lookup might miss both
the event and the update. Reading the xattr under the shared inode lock
would close this window, but is currently not done.

Introduce digest_cache_lookup_revalidate() in the Client API. Users keep
the query parameters (digest algorithm and type) and the serial returned by
digest_cache_lookup_digest() and, later, pass them to
digest_cache_lookup_revalidate() to know if they have to call
digest_cache_lookup_digest() again.

A lookup must be redone if there is no lookup result with those criteria
(e.g. the trusted.digest_cache.list xattr might have changed, or a new
lookup found a different digest cache), or if the digest cache with that
serial does not exist anymore or is reset (then the lookup result is also
removed by digest_cache_result_check(), since it cannot become valid
again).

Users can also request to check that the digest cache path still resolves
to the digest list the digest cache was created from (if they are not
holding the inode lock). Users must also discard their query parameters and
serial if the file content might have changed, since the Integrity Digest
Cache does not track it.

The remaining lookup results are freed together with the request inode mark
by calling digest_cache_result_free().

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Makefile     |   2 +-
 fs/digest_cache/htable.c     |  96 ++++++++--
 fs/digest_cache/internal.h   |  38 ++++
 fs/digest_cache/main.c       |   2 +
 fs/digest_cache/reset.c      |   7 +-
 fs/digest_cache/result.c     | 345 +++++++++++++++++++++++++++++++++++
 include/linux/digest_cache.h |  13 ++
 7 files changed, 488 insertions(+), 15 deletions(-)
 create mode 100644 fs/digest_cache/result.c

diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index 6f910e4ab88c..031c3f9fd58a 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -6,4 +6,4 @@ obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
 obj-$(CONFIG_DIGEST_CACHE_TLV_PARSER) += parsers/tlv.o
 
 digest_cache-y := main.o new.o sysfs.o htable.o parsers.o populate.o modsig.o \
-		  verif.o dir.o reset.o
+		  verif.o dir.o reset.o result.o
diff --git a/fs/digest_cache/htable.c b/fs/digest_cache/htable.c
index c55d2f111403..25b57dfa62e9 100644
--- a/fs/digest_cache/htable.c
+++ b/fs/digest_cache/htable.c
@@ -301,7 +301,7 @@ int digest_cache_lookup_digest_noretry(struct file *file_user,
 EXPORT_SYMBOL_GPL(digest_cache_lookup_digest_noretry);
 
 /**
- * digest_cache_lookup_digest - Retrieve digest cache and search a digest
+ * _digest_cache_lookup_digest - Retrieve digest cache and search a digest
  * @file_user: File descriptor of the inode whose digest is looked up
  * @digest: Digest to search
  * @algo: Algorithm of the digest to search
@@ -319,26 +319,17 @@ EXPORT_SYMBOL_GPL(digest_cache_lookup_digest_noretry);
  * It retries the above up to HTABLE_LOOKUP_MAX_ATTEMPTS times, if
  * digest_cache_lookup_digest_noretry() returns -EAGAIN.
  *
- * Callers must not hold the inode lock of the request inode, due to possible
- * lock inversion with other VFS operations (e.g. rename).
- *
  * Return: The digest cache serial if the digest is found, zero if not.
  */
-u64 digest_cache_lookup_digest(struct file *file_user, const u8 *digest,
-			       enum hash_algo algo,
-			       enum digest_cache_types type)
+static u64 _digest_cache_lookup_digest(struct file *file_user,
+				       const u8 *digest, enum hash_algo algo,
+				       enum digest_cache_types type)
 {
 	struct digest_cache *digest_cache;
 	unsigned int num_attempts = 0;
 	u64 found_serial;
 	int ret;
 
-	if (!S_ISREG(file_inode(file_user)->i_mode) ||
-	    digest_cache_managed_file(file_user))
-		return 0;
-
-	lockdep_assert_not_held(&file_inode(file_user)->i_rwsem);
-
 	do {
 		digest_cache = digest_cache_get(file_user);
 		if (!digest_cache)
@@ -356,6 +347,85 @@ u64 digest_cache_lookup_digest(struct file *file_user, const u8 *digest,
 
 	return found_serial;
 }
+
+/**
+ * digest_cache_lookup_digest - Search a digest and track the lookup result
+ * @file_user: File descriptor of the inode whose digest is looked up
+ * @digest: Digest to search
+ * @algo: Algorithm of the digest to search
+ * @type: Digest type
+ *
+ * This function first searches the digest in the digest cache of the lookup
+ * result for @algo and @type of the request inode, if the lookup result is
+ * still valid, and returns its serial if the digest is found. For performance
+ * reasons, it does not check if the digest cache is attached to its path.
+ *
+ * Otherwise, it samples the generation of the request inode xattr and calls
+ * _digest_cache_lookup_digest() to perform the full lookup. If the digest was
+ * found, it calls digest_cache_result_set() to store the digest cache serial
+ * in the lookup result for @algo and @type of the request inode, unless the
+ * xattr generation changed meanwhile.
+ *
+ * Callers can later check if the lookup result is still valid by calling
+ * digest_cache_lookup_revalidate() with the same @algo and @type and the
+ * returned serial. Callers can specify at this point if they want to check if
+ * the digest cache is attached to its path.
+ *
+ * Callers must not hold the inode lock of the request inode, due to possible
+ * lock inversion with other VFS operations (e.g. rename).
+ *
+ * Return: The digest cache serial if the digest is found, zero if not.
+ */
+u64 digest_cache_lookup_digest(struct file *file_user, const u8 *digest,
+			       enum hash_algo algo,
+			       enum digest_cache_types type)
+{
+	struct digest_cache *digest_cache, *found;
+	struct digest_cache_mark *dig_mark;
+	u64 found_serial = 0;
+	u64 xattr_gen;
+
+	if (!S_ISREG(file_inode(file_user)->i_mode) ||
+	    digest_cache_managed_file(file_user))
+		return 0;
+
+	lockdep_assert_not_held(&file_inode(file_user)->i_rwsem);
+
+	/* Attach the mark first, to receive the events during the lookup. */
+	dig_mark = digest_cache_get_mark(file_inode(file_user), true);
+	if (!dig_mark)
+		return 0;
+
+	/* Fast path: search in the digest cache of a valid lookup result. */
+	digest_cache = digest_cache_result_get(file_user, dig_mark, algo, type,
+					       false);
+	if (digest_cache) {
+		found = digest_cache_htable_lookup(file_user, digest_cache,
+						   digest, algo, type);
+		if (!IS_ERR_OR_NULL(found))
+			found_serial = found->serial;
+
+		digest_cache_put(digest_cache);
+
+		/* The lookup result already contains the serial. */
+		if (found_serial)
+			goto out;
+	}
+
+	/* Before reading trusted.digest_cache.list during the lookup. */
+	mutex_lock(&dig_mark->dig_mutex);
+	xattr_gen = dig_mark->xattr_gen;
+	mutex_unlock(&dig_mark->dig_mutex);
+
+	found_serial = _digest_cache_lookup_digest(file_user, digest, algo,
+						   type);
+	if (found_serial)
+		digest_cache_result_set(file_user, dig_mark, xattr_gen, algo,
+					type, found_serial);
+out:
+	digest_cache_put_mark(dig_mark);
+	return found_serial;
+}
 EXPORT_SYMBOL_GPL(digest_cache_lookup_digest);
 
 /**
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index 710750c57132..6259bfe3e7d1 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -36,6 +36,26 @@
 #define DIG_EV_INFO_BUF_LEN 128
 #define DIG_EV_INFO_NAME_SELF "self"
 
+/**
+ * struct digest_cache_result - Digest cache lookup result
+ * @list: Entry in the request inode lookup result list
+ * @algo: Algorithm of the digest looked up
+ * @type: Type of the digest looked up
+ * @serial: Serial of the found digest cache
+ *
+ * This structure contains the serial of the digest cache found by the last
+ * successful lookup of a digest with algorithm @algo and type @type for the
+ * request inode. Lookups of different digests of the same file can find
+ * different digest caches, if the digest lists are taken from a directory,
+ * hence there is one lookup result per digest algorithm and type.
+ */
+struct digest_cache_result {
+	struct hlist_node list;
+	enum hash_algo algo;
+	enum digest_cache_types type;
+	u64 serial;
+};
+
 /**
  * struct digest_cache_ev_info - Info about an fsnotify event
  * @bit: Event bit
@@ -203,6 +223,8 @@ struct digest_cache {
  * @dig_mutex: Protects the other fields except for @mark
  * @num_requests: Number of in-flight digest lookup requests (num tasks limit)
  * @flags: Inode-specific flags
+ * @results: Lookup results for the inode, one per digest algorithm and type
+ * @xattr_gen: Generation of the inode xattr, incremented on FS_ATTRIB
  *
  * This structure contains a reference to the created digest cache, protected
  * by a mutex. It also contains inode-specific flags.
@@ -213,6 +235,8 @@ struct digest_cache_mark {
 	struct mutex dig_mutex;
 	unsigned int num_requests;
 	u32 flags;
+	struct hlist_head results;
+	u64 xattr_gen;
 };
 
 extern struct fsnotify_group *digest_cache_group;
@@ -374,4 +398,18 @@ int digest_cache_handle_inode_event(struct fsnotify_mark *mark, u32 mask,
 bool digest_cache_check_reset(struct digest_cache *digest_cache,
 			      bool check_path);
 
+/* result.c */
+void digest_cache_result_set(struct file *file_user,
+			     struct digest_cache_mark *dig_mark, u64 xattr_gen,
+			     enum hash_algo algo, enum digest_cache_types type,
+			     u64 digest_cache_serial);
+struct digest_cache *
+digest_cache_result_get(struct file *file_user,
+			struct digest_cache_mark *dig_mark, enum hash_algo algo,
+			enum digest_cache_types type, bool check_path);
+void digest_cache_result_changed(const char *filename,
+				 unsigned int filename_len,
+				 struct digest_cache_mark *dig_mark);
+void digest_cache_result_free(struct digest_cache_mark *dig_mark);
+
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index cac578d2b14b..a1d4754d1310 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -62,6 +62,7 @@ struct digest_cache_mark *digest_cache_get_mark(struct inode *inode, bool alloc)
 		return NULL;
 
 	mutex_init(&dig_mark->dig_mutex);
+	INIT_HLIST_HEAD(&dig_mark->results);
 
 	fsnotify_init_mark(&dig_mark->mark, digest_cache_group);
 	dig_mark->mark.flags |= FSNOTIFY_MARK_FLAG_NO_IREF;
@@ -600,6 +601,7 @@ static void digest_cache_free_mark(struct fsnotify_mark *inode_mark)
 	struct digest_cache_mark *dig_mark;
 
 	dig_mark = digest_cache_mark_inode(inode_mark);
+	digest_cache_result_free(dig_mark);
 	mutex_destroy(&dig_mark->dig_mutex);
 	if (dig_mark->dig_owner) {
 		set_bit(RESET, &dig_mark->dig_owner->flags);
diff --git a/fs/digest_cache/reset.c b/fs/digest_cache/reset.c
index d8e0053aa174..2247d7ed4b16 100644
--- a/fs/digest_cache/reset.c
+++ b/fs/digest_cache/reset.c
@@ -96,9 +96,14 @@ int digest_cache_handle_inode_event(struct fsnotify_mark *mark, u32 mask,
 
 	/* trusted.digest_cache.prefetch may have changed, force new check. */
 	if ((mask & FS_ATTRIB) && !(mask & FS_EVENT_ON_CHILD)) {
-		if (S_ISDIR(inode->i_mode))
+		if (S_ISDIR(inode->i_mode)) {
 			dig_mark->flags &= ~(BIT(DIG_PREFETCH_ENABLED) |
 					     BIT(DIG_PREFETCH_CHECKED));
+		} else {
+			/* trusted.digest_cache.list may have changed. */
+			digest_cache_result_changed(file_name_str,
+						    file_name_len, dig_mark);
+		}
 	}
 	mutex_unlock(&dig_mark->dig_mutex);
 
diff --git a/fs/digest_cache/result.c b/fs/digest_cache/result.c
new file mode 100644
index 000000000000..7b6c21202476
--- /dev/null
+++ b/fs/digest_cache/result.c
@@ -0,0 +1,345 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Manage lookup results.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+
+#include "internal.h"
+
+/**
+ * digest_cache_result_find - Find the lookup result for algorithm and type
+ * @file_user: File descriptor of the request inode
+ * @dig_mark: Digest cache mark of the request inode
+ * @algo: Digest algorithm
+ * @type: Digest type
+ *
+ * This function searches the lookup result for @algo and @type among the
+ * lookup results of the request inode. Must be called with dig_mutex held.
+ *
+ * Return: The lookup result if found, NULL otherwise.
+ */
+static struct digest_cache_result *
+digest_cache_result_find(struct file *file_user,
+			 struct digest_cache_mark *dig_mark,
+			 enum hash_algo algo, enum digest_cache_types type)
+{
+	struct digest_cache_result *result, *found = NULL;
+
+	lockdep_assert_held(&dig_mark->dig_mutex);
+
+	hlist_for_each_entry(result, &dig_mark->results, list) {
+		if (result->algo == algo && result->type == type) {
+			found = result;
+			break;
+		}
+	}
+
+	pr_debug("%s lookup result for file %pd, algo %s and type %s, serial %llu\n",
+		 (found) ? "Found" : "Not found", file_dentry(file_user),
+		 hash_algo_name[algo], digest_cache_types_str[type],
+		 (found) ? found->serial : 0);
+
+	return found;
+}
+
+/**
+ * digest_cache_result_set - Store the found digest cache serial
+ * @file_user: File descriptor of the request inode
+ * @dig_mark: Digest cache mark of the request inode
+ * @xattr_gen: Generation of the request inode xattr sampled before the lookup
+ * @algo: Algorithm of the digest looked up
+ * @type: Type of the digest looked up
+ * @digest_cache_serial: Serial of the found digest cache
+ *
+ * This function stores @digest_cache_serial in the lookup result for @algo and
+ * @type of the request inode, replacing the previous serial, or creates the
+ * lookup result if it does not exist.
+ *
+ * Nothing is stored if the generation of the request inode xattr changed
+ * since @xattr_gen was sampled, since the trusted.digest_cache.list xattr
+ * might have changed after the lookup read it. A missing lookup result is
+ * not an error, it only causes a new lookup.
+ */
+void digest_cache_result_set(struct file *file_user,
+			     struct digest_cache_mark *dig_mark, u64 xattr_gen,
+			     enum hash_algo algo, enum digest_cache_types type,
+			     u64 digest_cache_serial)
+{
+	struct digest_cache_result *result, *new_result;
+	bool stored = false;
+
+	/* May be NULL, the existing lookup result can still be updated. */
+	new_result = kzalloc_obj(*new_result);
+
+	mutex_lock(&dig_mark->dig_mutex);
+	if (dig_mark->xattr_gen != xattr_gen) {
+		pr_debug("File %pd, digest cache mark (%llu)/current(%llu) xattr gen mismatch\n",
+			 file_dentry(file_user), dig_mark->xattr_gen,
+			 xattr_gen);
+		goto out;
+	}
+
+	result = digest_cache_result_find(file_user, dig_mark, algo, type);
+	if (result) {
+		result->serial = digest_cache_serial;
+		stored = true;
+	} else if (new_result) {
+		new_result->algo = algo;
+		new_result->type = type;
+		new_result->serial = digest_cache_serial;
+		hlist_add_head(&new_result->list, &dig_mark->results);
+		new_result = NULL;
+		stored = true;
+	}
+out:
+	mutex_unlock(&dig_mark->dig_mutex);
+
+	pr_debug("%s serial %llu to lookup result of file %pd\n",
+		 (stored) ? "Set" : "Not setting", digest_cache_serial,
+		 file_dentry(file_user));
+
+	kfree(new_result);
+}
+
+/**
+ * digest_cache_result_del - Delete a lookup result with the given serial
+ * @file_user: File descriptor of the request inode
+ * @dig_mark: Digest cache mark of the request inode
+ * @algo: Digest algorithm
+ * @type: Digest type
+ * @digest_cache_serial: Serial of the digest cache in the lookup result
+ *
+ * This function deletes the lookup result for @algo and @type, if it still
+ * contains @digest_cache_serial (a new lookup might have replaced it).
+ */
+static void digest_cache_result_del(struct file *file_user,
+				    struct digest_cache_mark *dig_mark,
+				    enum hash_algo algo,
+				    enum digest_cache_types type,
+				    u64 digest_cache_serial)
+{
+	struct digest_cache_result *result;
+
+	mutex_lock(&dig_mark->dig_mutex);
+	result = digest_cache_result_find(file_user, dig_mark, algo, type);
+	if (result && result->serial == digest_cache_serial)
+		hlist_del(&result->list);
+	else
+		result = NULL;
+	mutex_unlock(&dig_mark->dig_mutex);
+
+	pr_debug("%s lookup result for file %pd, algo %s, type %s and serial %llu\n",
+		 (result) ? "Deleted" : "Not found or replaced",
+		 file_dentry(file_user), hash_algo_name[algo],
+		 digest_cache_types_str[type], digest_cache_serial);
+
+	kfree(result);
+}
+
+/**
+ * digest_cache_result_check - Check the digest cache of a lookup result
+ * @file_user: File descriptor of the request inode
+ * @dig_mark: Digest cache mark of the request inode
+ * @algo: Digest algorithm of the lookup result
+ * @type: Digest type of the lookup result
+ * @digest_cache_serial: Serial of the digest cache in the lookup result
+ * @check_path: Whether to check that the digest cache path still resolves
+ *
+ * This function returns a reference of the digest cache with
+ * @digest_cache_serial, if the digest cache still exists and is not reset
+ * (also checking its path, if @check_path is true). Otherwise, it deletes the
+ * lookup result for @algo and @type, since it cannot become valid again.
+ *
+ * Return: A digest cache reference if the lookup result is valid, NULL
+ *	   otherwise.
+ */
+static struct digest_cache *
+digest_cache_result_check(struct file *file_user,
+			  struct digest_cache_mark *dig_mark,
+			  enum hash_algo algo, enum digest_cache_types type,
+			  u64 digest_cache_serial, bool check_path)
+{
+	struct digest_cache *digest_cache;
+
+	digest_cache = digest_cache_get_from_serial(digest_cache_serial);
+	if (digest_cache &&
+	    !digest_cache_check_reset(digest_cache, check_path)) {
+		pr_debug("Lookup result with serial %llu still valid\n",
+			 digest_cache_serial);
+		return digest_cache;
+	}
+
+	pr_debug("Lookup result with serial %llu of file %pd not valid anymore\n",
+		 digest_cache_serial, file_dentry(file_user));
+
+	if (digest_cache)
+		digest_cache_put(digest_cache);
+
+	digest_cache_result_del(file_user, dig_mark, algo, type,
+				digest_cache_serial);
+	return NULL;
+}
+
+/**
+ * digest_cache_result_get - Get the digest cache of a valid lookup result
+ * @file_user: File descriptor of the request inode
+ * @dig_mark: Digest cache mark of the request inode
+ * @algo: Digest algorithm
+ * @type: Digest type
+ * @check_path: Whether to check that the digest cache path still resolves
+ *
+ * This function searches the lookup result for @algo and @type, and calls
+ * digest_cache_result_check() to get a reference of its digest cache, if the
+ * lookup result is still valid.
+ *
+ * Return: A digest cache reference if the lookup result is valid, NULL
+ *	   otherwise.
+ */
+struct digest_cache *
+digest_cache_result_get(struct file *file_user,
+			struct digest_cache_mark *dig_mark, enum hash_algo algo,
+			enum digest_cache_types type, bool check_path)
+{
+	struct digest_cache_result *result;
+	u64 digest_cache_serial = 0;
+
+	mutex_lock(&dig_mark->dig_mutex);
+	result = digest_cache_result_find(file_user, dig_mark, algo, type);
+	if (result)
+		digest_cache_serial = result->serial;
+	mutex_unlock(&dig_mark->dig_mutex);
+
+	if (!digest_cache_serial)
+		return NULL;
+
+	return digest_cache_result_check(file_user, dig_mark, algo, type,
+					 digest_cache_serial, check_path);
+}
+
+/**
+ * digest_cache_lookup_revalidate - Check if a lookup must be redone
+ * @file_user: File descriptor of the inode whose digest was looked up
+ * @algo: Digest algorithm of the lookup result to revalidate
+ * @type: Digest type of the lookup result to revalidate
+ * @digest_cache_serial: Serial returned by digest_cache_lookup_digest()
+ * @check_path: Whether to check that the digest cache path still resolves
+ *
+ * This function checks if the lookup result found with a previous
+ * digest_cache_lookup_digest() call for @file_user is still valid.
+ *
+ * A lookup result is not valid anymore if the trusted.digest_cache.list xattr
+ * of the request inode might have changed, if a new lookup for the same
+ * digest algorithm and type found a different digest cache, or if the digest
+ * cache with @digest_cache_serial was reset or freed. In the latter case, the
+ * lookup result is removed, since it cannot become valid again. If
+ * @check_path is true, this function also checks that the path of the digest
+ * cache still resolves to the digest list the digest cache was created from
+ * (e.g. after renaming or mounting on its parent directories, which do not
+ * cause a reset).
+ *
+ * Callers must call digest_cache_lookup_digest() again if this function
+ * returns true. They must also discard @digest_cache_serial if the file
+ * content might have changed, since the Integrity Digest Cache does not
+ * track it.
+ *
+ * It does not read files, and walks paths only if @check_path is true. It
+ * takes dig_mutex, so it must be called in process context.
+ *
+ * If @check_path is true, callers must not hold the inode lock of the
+ * request inode, due to possible lock inversion with other VFS operations
+ * (e.g. rename).
+ *
+ * Return: True if the lookup must be redone (also if @digest_cache_serial is
+ *	   zero), false otherwise.
+ */
+bool digest_cache_lookup_revalidate(struct file *file_user,
+				    enum hash_algo algo,
+				    enum digest_cache_types type,
+				    u64 digest_cache_serial, bool check_path)
+{
+	struct digest_cache_mark *dig_mark;
+	struct digest_cache *digest_cache;
+	bool valid = false;
+
+	if (!digest_cache_serial)
+		return true;
+
+	if (!S_ISREG(file_inode(file_user)->i_mode) ||
+	    digest_cache_managed_file(file_user))
+		return true;
+
+	/* The path walk might take directory locks. */
+	if (check_path)
+		lockdep_assert_not_held(&file_inode(file_user)->i_rwsem);
+
+	dig_mark = digest_cache_get_mark(file_inode(file_user), false);
+	if (!dig_mark)
+		return true;
+
+	digest_cache = digest_cache_result_get(file_user, dig_mark, algo, type,
+					       check_path);
+	if (digest_cache) {
+		valid = (digest_cache->serial == digest_cache_serial);
+		digest_cache_put(digest_cache);
+	}
+
+	digest_cache_put_mark(dig_mark);
+	return !valid;
+}
+EXPORT_SYMBOL_GPL(digest_cache_lookup_revalidate);
+
+/**
+ * digest_cache_result_changed - Remove all the lookup results
+ * @filename: File name of the file whose results changed
+ * @filename_len: Length of @filename
+ * @dig_mark: Digest cache mark of the request inode
+ *
+ * This function increments the generation of the request inode xattr and
+ * removes all the lookup results, since the trusted.digest_cache.list xattr
+ * might have changed. Lookups in progress do not store their result, since
+ * they sampled the previous generation.
+ *
+ * Must be called with dig_mutex held.
+ */
+void digest_cache_result_changed(const char *filename,
+				 unsigned int filename_len,
+				 struct digest_cache_mark *dig_mark)
+{
+	struct digest_cache_result *result;
+	struct hlist_node *tmp;
+
+	lockdep_assert_held(&dig_mark->dig_mutex);
+
+	dig_mark->xattr_gen++;
+
+	pr_debug("File %.*s, bumped xattr gen to %llu\n", (int)filename_len,
+		 filename, dig_mark->xattr_gen);
+
+	hlist_for_each_entry_safe(result, tmp, &dig_mark->results, list) {
+		hlist_del(&result->list);
+		kfree(result);
+	}
+}
+
+/**
+ * digest_cache_result_free - Free the lookup results
+ * @dig_mark: Digest cache mark of the request inode
+ *
+ * This function frees all the lookup results stored in the digest cache mark.
+ * Called by free_mark(). The mark is no longer reachable, no locking needed.
+ */
+void digest_cache_result_free(struct digest_cache_mark *dig_mark)
+{
+	struct digest_cache_result *result;
+	struct hlist_node *tmp;
+
+	hlist_for_each_entry_safe(result, tmp, &dig_mark->results, list) {
+		hlist_del(&result->list);
+		kfree(result);
+	}
+}
diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
index 6dc9dd06d26e..67b7b1acba97 100644
--- a/include/linux/digest_cache.h
+++ b/include/linux/digest_cache.h
@@ -73,6 +73,10 @@ bool digest_cache_managed_file(struct file *file);
 u64 digest_cache_lookup_digest(struct file *file_user, const u8 *digest,
 			       enum hash_algo algo,
 			       enum digest_cache_types type);
+bool digest_cache_lookup_revalidate(struct file *file_user,
+				    enum hash_algo algo,
+				    enum digest_cache_types type,
+				    u64 digest_cache_serial, bool check_path);
 int digest_cache_verif_set(struct file *file, const char *verif_id,
 			   const void *data, size_t data_len, gfp_t flags);
 ssize_t digest_cache_verif_read(u64 digest_cache_serial, const char *verif_id,
@@ -127,6 +131,15 @@ static inline u64 digest_cache_lookup_digest(struct file *file_user,
 	return 0;
 }
 
+static inline bool digest_cache_lookup_revalidate(struct file *file_user,
+						  enum hash_algo algo,
+						  enum digest_cache_types type,
+						  u64 digest_cache_serial,
+						  bool check_path)
+{
+	return true;
+}
+
 static inline int digest_cache_verif_set(struct file *file,
 					 const char *verif_id, const void *data,
 					 size_t data_len, gfp_t flags)
-- 
2.43.0

