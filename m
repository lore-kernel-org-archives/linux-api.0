Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655903;
	b=CVTkFDqqQNrzjE+0ww9Tu1gnaobx8hzALK5p91pFz/f8iM/m9e7lRBLjOtygDLgLflEC
	 LTrsKDrLidqzq9mdCIfSdZuWJasxuJUzsU6BHTGkStUCVlD/k0U7p4oO1agZKJvFgcOnI
	 79T7btcvxCfH316jzEupe5f9Xxvfh0ZouOeV4MC3Du7VrJduwoClTMrpEW7fPNeAqRri/
	 BwkNvy8aBu3TCNKt0Vv10VcoagW82rpxrVPSC/jNCYJqlzE7p/hsAfn2BAQX9MlPbUN9V
	 FViGzRpxbRbKMfOFNb0I86Rfo9J9XYpml7JH+2vua4kbRpjHittbJ4TH3DB+K+CIx9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655903;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=NjmDUmBoGwMueNuBkDwkJs5n/jdl6OJrcpHpHnBerA4=;
	b=xM9o+ajHPlGRaagIl7C2e/X1BM0poELcC/ed9kNwJcc99Vc+pOVAM2H6wosK0rFqhBZH
	 HHMl46W3WDU5tdJntNITVxR72YMacVrq7cDCXyEEw+F4bRdOZ0JmSCNLAI1y5O+ONYQuw
	 +sVz0RKh1A8zMUnzRvCTAfn62nM8j+yPbc6Bd51go/SOaK9lMrOWN9C3LcSfmOrjKxqjj
	 /18UzwwpiZYZhLzTGdJv9OpI1ukYXx6srbF+eE17LD0S6NGFFYuCgZkq0djlDgrH7CHd0
	 O6ZWlUfyP8RPQcsNDhURjBNoJmotgXdnLAuI1qmxIw6nMdtQM2qKWSekhM6tU9wiMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22A5606A69E;
	Mon,  7 Dec 2026 15:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22A5606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jjljj3Y4ZzpTtJ;
	Mon,  7 Dec 2026 23:03:53 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id 6833E4055F;
	Mon,  7 Dec 2026 23:04:53 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0Dm7Wb+yhZrlwgDAA--.6832S2;
	Mon, 07 Dec 2026 16:04:52 +0100 (CET)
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
Subject: [PATCH v7 15/20] digest_cache: Prefetch digest lists if requested
Date: Mon,  7 Dec 2026 15:53:17 +0100
Message-ID: <20261207145329.405000-13-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:2hC2B0Dm7Wb+yhZrlwgDAA--.6832S2
X-Coremail-Antispam: 1UD129KBjvAXoWfJr4kJw17tr1DXFyrAF17Awb_yoW8Gw1xCo
	ZY9F4UAw18WFyUCFs8uFn7Aay5W34Fg34xArn5GFWDX3WkXFWUGasrC3WDXFy3Jr18GF97
	A3s7J3y5JFWUtr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAGDWsWKetdAAACsp

From: Roberto Sassu <roberto.sassu@huawei.com>

A desirable goal when doing integrity measurements is that they are done
always in the same order across boots, so that the PCR value resulting from
recording those measurements becomes predictable and suitable for sealing
policies. However, due to parallel execution of system services at boot,
achieving a deterministic order of measurements is difficult.

The Integrity Digest Cache is not exempted from this issue. If its users
call it in an unpredictable way, this very likely will result in reading
digest lists in an unpredictable order too.

Overcome this issue by introducing digest_cache_dir_lookup_filename(), to
sequentially search the digest list the digest cache will be populated from
by matching the file name in the parent directory, instead of directly
accessing it with a path lookup in the VFS.

digest_cache_dir_lookup_filename(), similarly to
digest_cache_dir_lookup_digest() iteratively searches the matching filename
among the directory entries. If no digest cache was pinned for the current
directory entry (checked under the directory digest cache spinlock), it
calls digest_cache_dir_entry_create() to create and pin the digest cache,
and index its digests in the directory digest cache hash table.

If the passed name matches a directory entry file name,
digest_cache_dir_lookup_filename() takes a new reference of the pinned
digest cache (if exists) and returns it to the caller. Before returning, it
calls digest_cache_prefetch_disable() if the digests of all directory
entries digest cache were added to the directory digest cache hash table.

This approach ensures that digest lists are always measured in the same
order as they appear in the directory, regardless of when they are
requested. However, prefetching digest caches might introduce a delay due
to processing additional files other than the desired one.

While the order in which digest lists are measured is now deterministic,
the PCR value still depends on how many digest lists in the directory have
been read at a certain time, and if the directory content changed for
example due to software updates. These issues remain out of scope of this
patch.

Prefetching can be enabled by setting the newly introduced
'trusted.digest_cache.prefetch' xattr to '1'.

Introduce the flags member in the digest_cache_mark structure and the
DIG_PREFETCH_CHECKED and DIG_PREFETCH_ENABLED flags to keep track of
whether or not prefetching has been checked and is enabled. Also introduce
digest_cache_prefetch_is_enabled() to check if prefetching is enabled from
those flags (the xattr is read only at the first check).

If digest_cache_prefetch_is_enabled() returns true, digest_cache_new()
calls digest_cache_dir_lookup_filename() to create a digest cache from a
digest list found by iterating on the directory entries, rather than
calling digest_cache_create() to directly create a digest cache from a
digest list found by the VFS with a path lookup. If the first method fails,
fall back to directly creating the digest cache.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/dir.c      |  76 +++++++++++++++++++++++++
 fs/digest_cache/internal.h |  16 +++++-
 fs/digest_cache/new.c      | 111 +++++++++++++++++++++++++++++++++++++
 include/uapi/linux/xattr.h |   3 +
 4 files changed, 205 insertions(+), 1 deletion(-)

diff --git a/fs/digest_cache/dir.c b/fs/digest_cache/dir.c
index a6ccc6b1a03a..0d850af2e61a 100644
--- a/fs/digest_cache/dir.c
+++ b/fs/digest_cache/dir.c
@@ -317,6 +317,82 @@ digest_cache_dir_lookup_digest(struct file *file_user,
 	return found;
 }
 
+/**
+ * digest_cache_dir_lookup_filename - Lookup a file name
+ * @file_user: File descriptor of the inode the digest cache will be used for
+ * @dir_path: Path structure of the digest list directory
+ * @path_str: Path string of the digest list directory
+ * @filename: File name of the digest list to search
+ * @seq_num: Digest cache sequence number
+ *
+ * This function iterates over the linked list created by
+ * digest_cache_dir_add_entries() and searches for a directory entry with name
+ * matching the passed file name.
+ *
+ * If no digest cache was pinned for the current directory entry (checked under
+ * the directory digest cache spinlock), it calls
+ * digest_cache_dir_entry_create() to create and pin the digest cache, and add
+ * its digests to the directory digest cache hash table.
+ *
+ * If the name matches, this function takes a new reference of the directory
+ * entry digest cache (if exists) and returns it to the caller.
+ *
+ * After the digests of all directory entries digest cache are added to the
+ * directory digest cache hash table, this function calls
+ * digest_cache_prefetch_disable() to disable prefetching.
+ *
+ * Return: A digest cache reference if the file name is found, NULL if not.
+ */
+struct digest_cache *
+digest_cache_dir_lookup_filename(struct file *file_user, struct path *dir_path,
+				 const char *path_str, const char *filename,
+				 u64 seq_num)
+{
+	struct digest_cache *dir_cache, *cache, *found = NULL;
+	struct digest_cache_dir_entry *dir_entry;
+	bool filename_found;
+
+	/* Always lookup on the current dir digest cache, even if it changed. */
+	dir_cache = digest_cache_create(file_user, dir_path, path_str, NULL,
+					seq_num);
+	if (!dir_cache) {
+		pr_debug("Cannot create dir digest cache for %s\n", path_str);
+		return NULL;
+	}
+
+	list_for_each_entry(dir_entry, &dir_cache->dir_entries, list) {
+		filename_found = !strcmp(dir_entry->name, filename);
+
+		spin_lock(&dir_cache->lock);
+		cache = dir_entry->digest_cache;
+		spin_unlock(&dir_cache->lock);
+
+		if (!cache)
+			cache = digest_cache_dir_entry_create(file_user,
+							      dir_cache,
+							      dir_path,
+							      dir_entry);
+
+		if (filename_found) {
+			if (cache)
+				found = digest_cache_ref(cache);
+			break;
+		}
+	}
+
+	/*
+	 * All entries pinned and indexed: nothing left to prefetch.
+	 * No acquire needed: nothing here depends on the data published
+	 * before the _release() in dir entry create.
+	 */
+	if (atomic_read(&dir_cache->dir_entries_added) ==
+	    dir_cache->dir_num_entries)
+		digest_cache_prefetch_disable(dir_path, path_str);
+
+	digest_cache_put(dir_cache);
+	return found;
+}
+
 /**
  * digest_cache_dir_free - Free the stored file list and put digest caches
  * @digest_cache: Dir digest cache
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index 3b46e8c47bac..63c13fc9b2d4 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -22,6 +22,10 @@
 #define INVALID_CLEAR		2 /* Digest cache invalid (clear dig_owner). */
 #define IS_DIR			3 /* Digest cache created from dir. */
 
+/* Digest cache inode metadata bits in flags. */
+#define DIG_PREFETCH_CHECKED	0 /* Checked if prefetching enabled. */
+#define DIG_PREFETCH_ENABLED	1 /* Prefetching enabled. */
+
 /**
  * struct digest_cache_entry_dir - Entry of a directory digest cache hash table
  * @hnext: Pointer to the next element in the collision list
@@ -176,15 +180,17 @@ struct digest_cache {
  * @dig_owner: Digest cache created from this inode
  * @dig_mutex: Protects the other fields except for @mark
  * @num_requests: Number of in-flight digest lookup requests (num tasks limit)
+ * @flags: Inode-specific flags
  *
  * This structure contains a reference to the created digest cache, protected
- * by a mutex.
+ * by a mutex. It also contains inode-specific flags.
  */
 struct digest_cache_mark {
 	struct fsnotify_mark mark;
 	struct digest_cache *dig_owner;
 	struct mutex dig_mutex;
 	unsigned int num_requests;
+	u32 flags;
 };
 
 extern struct fsnotify_group *digest_cache_group;
@@ -289,6 +295,10 @@ struct digest_cache *digest_cache_create(struct file *file_user,
 struct digest_cache *digest_cache_get_from_serial(u64 serial);
 
 /* new.c */
+bool digest_cache_prefetch_is_enabled(struct path *digest_list_path,
+				      const char *path_str);
+void digest_cache_prefetch_disable(struct path *digest_list_path,
+				   const char *path_str);
 struct digest_cache *digest_cache_new(struct file *file_user);
 
 /* sysfs.c */
@@ -329,6 +339,10 @@ digest_cache_dir_lookup_digest(struct file *file_user,
 			       struct digest_cache *digest_cache,
 			       const u8 *digest, enum hash_algo algo,
 			       enum digest_cache_types type);
+struct digest_cache *
+digest_cache_dir_lookup_filename(struct file *file_user, struct path *dir_path,
+				 const char *path_str, const char *filename,
+				 u64 seq_num);
 void digest_cache_dir_free(struct digest_cache *digest_cache);
 
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/new.c b/fs/digest_cache/new.c
index ca71ab948a15..55ad190f0dfc 100644
--- a/fs/digest_cache/new.c
+++ b/fs/digest_cache/new.c
@@ -13,6 +13,97 @@
 #include <linux/xattr.h>
 #include "internal.h"
 
+/**
+ * digest_cache_prefetch_is_enabled - Verify if prefetching is enabled for dir
+ * @digest_list_path: Path structure of the digest list directory
+ * @path_str: Path string of the digest list directory
+ *
+ * This function verifies under the dig_mutex lock whether or not digest list
+ * prefetching is enabled for the default directory. If the DIG_PREFETCH_CHECKED
+ * bit is not set, this function reads the trusted.digest_cache.prefetch xattr
+ * and sets the DIG_PREFETCH_ENABLED bit if the value is '1'.
+ *
+ * Then, in either case, this function tests the DIG_PREFETCH_ENABLED bit and
+ * returns the result to the caller.
+ *
+ * Return: True if prefetching is enabled, false otherwise.
+ */
+bool digest_cache_prefetch_is_enabled(struct path *digest_list_path,
+				      const char *path_str)
+{
+	struct digest_cache_mark *dig_mark;
+	char prefetch_value;
+	struct inode *inode;
+	bool is_enabled;
+	int ret;
+
+	inode = d_backing_inode(digest_list_path->dentry);
+	if (!S_ISDIR(inode->i_mode))
+		return false;
+
+	dig_mark = digest_cache_get_mark(inode, true);
+	if (unlikely(!dig_mark))
+		return false;
+
+	/*
+	 * __vfs_getxattr() is called without i_rwsem (per VFS doc), so
+	 * dig_mutex can be held here without inverting with callers that hold
+	 * i_rwsem and take dig_mutex (e.g. fsnotify event handlers).
+	 */
+	mutex_lock(&dig_mark->dig_mutex);
+	if (dig_mark->flags & BIT(DIG_PREFETCH_CHECKED))
+		goto out;
+
+	ret = __vfs_getxattr(digest_list_path->dentry, inode,
+			     XATTR_NAME_DIG_PREFETCH, &prefetch_value,
+			     sizeof(prefetch_value));
+	if (ret == sizeof(prefetch_value) && prefetch_value == '1') {
+		pr_debug("Prefetching has been enabled for directory %s\n",
+			 path_str);
+		dig_mark->flags |= BIT(DIG_PREFETCH_ENABLED);
+	}
+
+	dig_mark->flags |= BIT(DIG_PREFETCH_CHECKED);
+out:
+	is_enabled = (dig_mark->flags & BIT(DIG_PREFETCH_ENABLED));
+	mutex_unlock(&dig_mark->dig_mutex);
+	digest_cache_put_mark(dig_mark);
+	return is_enabled;
+}
+
+/**
+ * digest_cache_prefetch_disable - Disable prefetching for dir
+ * @digest_list_path: Path structure of the digest list directory
+ * @path_str: Path string of the digest list directory
+ *
+ * This function clears the DIG_PREFETCH_ENABLED bit under the dig_mutex lock,
+ * to disable prefetching.
+ */
+void digest_cache_prefetch_disable(struct path *digest_list_path,
+				   const char *path_str)
+{
+	struct digest_cache_mark *dig_mark;
+	struct inode *inode;
+
+	inode = d_backing_inode(digest_list_path->dentry);
+	if (!S_ISDIR(inode->i_mode))
+		return;
+
+	dig_mark = digest_cache_get_mark(inode, false);
+	if (!dig_mark)
+		return;
+
+	mutex_lock(&dig_mark->dig_mutex);
+	if (dig_mark->flags & BIT(DIG_PREFETCH_ENABLED)) {
+		pr_debug("Prefetching has been disabled for directory %s\n",
+			 path_str);
+		dig_mark->flags &= ~BIT(DIG_PREFETCH_ENABLED);
+	}
+	mutex_unlock(&dig_mark->dig_mutex);
+
+	digest_cache_put_mark(dig_mark);
+}
+
 /**
  * digest_cache_new - Retrieve digest list file name and request digest cache
  * @file_user: File descriptor of the inode the digest cache will be used for
@@ -24,6 +115,17 @@
  * found, this function requests the creation of a digest cache on the default
  * directory.
  *
+ * Before creating a digest list, this function calls
+ * digest_cache_prefetch_is_enabled() to check if prefetching has been
+ * requested on the parent directory.
+ *
+ * If prefetching has been requested, this function creates the digest cache
+ * through the intermediate function digest_cache_dir_lookup_filename(), which
+ * iterates over the default directory, creates and pins the digest caches of
+ * the directory entries until the desired file name is found, and returns a
+ * reference of the matching one. If it fails, it calls digest_cache_create()
+ * to create the digest cache directly.
+ *
  * Return: A digest cache on success, NULL on error.
  */
 struct digest_cache *digest_cache_new(struct file *file_user)
@@ -92,6 +194,15 @@ struct digest_cache *digest_cache_new(struct file *file_user)
 		 XATTR_NAME_DIGEST_LIST, dentry_user, def_path_str,
 		 digest_list_filename[0] != '\0' ? digest_list_filename : NULL);
 create:
+	if (digest_list_filename[0] != '\0' &&
+	    digest_cache_prefetch_is_enabled(&default_path, def_path_str)) {
+		digest_cache = digest_cache_dir_lookup_filename(file_user,
+						&default_path, def_path_str,
+						digest_list_filename, seq_num);
+		if (digest_cache)
+			goto out;
+	}
+
 	digest_cache = digest_cache_create(file_user, &default_path,
 					   def_path_str,
 					   digest_list_filename[0] != '\0' ?
diff --git a/include/uapi/linux/xattr.h b/include/uapi/linux/xattr.h
index 13100d2fac2d..33fe09ed1ef5 100644
--- a/include/uapi/linux/xattr.h
+++ b/include/uapi/linux/xattr.h
@@ -60,6 +60,9 @@ struct xattr_args {
 #define XATTR_DIGEST_LIST_SUFFIX "list"
 #define XATTR_NAME_DIGEST_LIST XATTR_DIG_CACHE_PREFIX XATTR_DIGEST_LIST_SUFFIX
 
+#define XATTR_DIG_PREFETCH_SUFFIX "prefetch"
+#define XATTR_NAME_DIG_PREFETCH XATTR_DIG_CACHE_PREFIX XATTR_DIG_PREFETCH_SUFFIX
+
 /* Security namespace */
 #define XATTR_EVM_SUFFIX "evm"
 #define XATTR_NAME_EVM XATTR_SECURITY_PREFIX XATTR_EVM_SUFFIX
-- 
2.43.0

