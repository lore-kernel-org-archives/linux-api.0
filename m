Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655353;
	b=M25DcnQdcs1jvzqta7GP8rh4pInLO5uchcgNGgJwoc+10ReJHwhPTFcIMDc/xR0rPvEt
	 61rZruPGVUJKTeNL0hCCkhCDr+ioYC9kCfNd1E0BIsDLZtfeBFMjcJ4dd1ruSJZrPxVIV
	 AUPjRh+TRe6UwHrVLjvmMSS2MhY+XT6iAl+jI+lABOMKHGTSxJz0lI38LC3I5M7h/FxR1
	 uyRSwA0zISu1SDgYraEgg2KaYP9rM/yNzdjUv+DAVuDaU7fqNm37cR64DkCNLJSxCIvnV
	 G1gkGAJ+psRQdi3KdBYY6BMOVCYJGvPXQpAg0+2R2aree4DMq7wBvS1wlkosC8z3mHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655353;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VpiUHM4zhI1kXnXM6GxvA94n/ogu2DCeCbe4o9/dwbM=;
	b=T6prCv1MlgVAuCg6k2Oes2EGSBZwJW8tgyZS+bASharW6b3o0QoLZObu2MYLkmz7Msji
	 j+B6EZpFKK2tC28XKSZDBRMAS/swJClQP8Dz6XuUZXhPv79w9pMimpCPwMmbYtLR4F1MK
	 UaRie0lP0ulyOCYIE+0TVzp6MOojsclSmi0EaEuJXr3jF5VbZBChR1HfBT4KkHfMk7gCO
	 5LQLR0+ouUIgje7xckZBCGpryGcre/WHHpjGeyn1dOG26gd5tSUjyW630Jlm1rWbRYo2D
	 +C8e1JUc3mqDDbFwOza6ovNPwE1gM0/t0rYCVRH5ccZM2SoQ1YHOWRE8noqZnWRREng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203AF606A31D;
	Mon,  7 Dec 2026 14:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjlWC0Vzgz1HCZm;
	Mon,  7 Dec 2026 22:54:47 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 67738404A2;
	Mon,  7 Dec 2026 22:55:48 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0BmE9_cyBZrF9sCAA--.4487S2;
	Mon, 07 Dec 2026 15:55:47 +0100 (CET)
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
Subject: [PATCH v7 05/20] digest_cache: Create digest caches
Date: Mon,  7 Dec 2026 15:53:07 +0100
Message-ID: <20261207145329.405000-3-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:nRC2B0BmE9_cyBZrF9sCAA--.4487S2
X-Coremail-Antispam: 1UD129KBjvAXoWfZF4kXFWkCFy7JryfCr45Wrg_yoW8KrWxCo
	ZYvF4UJw10gFyUZF4DCFnrAa4UW3WF9w1xAr1kJFWDZ3W8XryUGasrC3WDJFy5Jr18Gr97
	A34kJw45JFWUJr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUY37kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4
	AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF
	7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6x
	kF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02
	F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4I
	kC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7Cj
	xVAaw2AFwI0_Wrv_ZF1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2
	IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v2
	6rWY6r4UJwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW0oVCq3bIYCTnIWIevJa73Uj
	IFyTuYvjxU3NeoUUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAGDWsWKetcgQAAsr

From: Roberto Sassu <roberto.sassu@huawei.com>

Introduce digest_cache_new() and digest_cache_create() to respectively
locate and create a digest cache. Introduce digest_cache_get() as a wrapper
of digest_cache_new(), to perform checks before calling digest_cache_new(),
and export it to the Debug API. digest_cache_get() accepts only regular
files and file descriptors not opened by the Integrity Digest Cache itself.
Introduce digest_cache_get_from_serial() to get a digest cache from its
serial (under RCU, taking a reference only if the digest cache is not being
freed).

digest_cache_new() determines from which path the digest cache should be
retrieved in the init mount namespace. If the default path (defined in the
kernel config, or at run-time in a later patch) is a file,
digest_cache_new() uses it as the final destination.

If the default path is a directory, digest_cache_new() attempts to read the
trusted.digest_cache.list xattr (introduced in the UAPI) and, if found,
uses its value as last path component. Lastly, if the xattr is not found or
empty, it uses the directory as the final destination.

Then, digest_cache_new() calls digest_cache_create() to obtain a digest
cache from the final destination, and it passes the current sequence
number, to be set in the new digest cache. Reading it and the path must be
done under the new RW semaphore digest_cache_change_sem, to ensure that
they are sampled consistently and that, if the new sequence number is
sampled, everything done on the change side before incrementing it is
visible.

digest_cache_create() calls digest_cache_get_path() to get the path
structure of the digest list the digest cache is created/obtained from,
depending on whether or not the digest list file name is found.

digest_cache_get_path() refuses to provide a digest list path if the digest
list inode is the same as the digest cache request (first nesting guarantee
of the Integrity Digest Cache), the file name is not a single path
component of the digest lists directory, or if the digest list inode is a
directory itself.

Then, to prevent an ABBA deadlock between the request inode and the digest
list inode if the digest lookup is done under an external lock,
digest_cache_create() calls digest_cache_begin/end_query() to respectively
increment/decrement the number of in-flight digest lookup requests
(consequently creating a digest cache mark for request inodes), if the
request inode does not have a digest cache attached to it (it is not a
digest list inode).

If the check passed, digest_cache_create() then proceeds if there are no
in-flight digest lookup requests in the digest cache mark of the digest
list inode. This might cause temporary digest lookup misses if the digest
list is accessed directly (which would make it become the request inode).

Finally, digest_cache_create() checks if dig_owner is set in the mark. If
not, then dig_owner is created by calling digest_cache_alloc_init() (the
reference count is already 1 for dig_owner). Each digest cache gets
assigned a monotonically increasing serial number, which is never reused
(zero is reserved for no serial), and is indexed in the
digest_cache_serials xarray. Then, either way, a reference to
dig_owner is returned to the caller with the reference count incremented.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Kconfig      |   8 +
 fs/digest_cache/Makefile     |   2 +-
 fs/digest_cache/internal.h   |  13 ++
 fs/digest_cache/main.c       | 319 ++++++++++++++++++++++++++++++++++-
 fs/digest_cache/new.c        | 104 ++++++++++++
 include/linux/digest_cache.h |   6 +
 include/uapi/linux/xattr.h   |   6 +
 7 files changed, 456 insertions(+), 2 deletions(-)
 create mode 100644 fs/digest_cache/new.c

diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
index 6748cab485d6..0569055e51ec 100644
--- a/fs/digest_cache/Kconfig
+++ b/fs/digest_cache/Kconfig
@@ -11,3 +11,11 @@ config INTEGRITY_DIGEST_CACHE
 	  Digests can be extracted from supported data formats (e.g. a
 	  TLV-based format). Support for more formats can be added through
 	  third-party kernel modules.
+
+config DIGEST_CACHE_DEFAULT_PATH
+	string "Default path of the digest lists"
+	depends on INTEGRITY_DIGEST_CACHE
+	default "/etc/digest_lists"
+	help
+	  Default path where the Integrity Digest Cache expects to find digest
+	  lists.
diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index e79adb6b2b89..09b5a50b4327 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -4,4 +4,4 @@
 
 obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
 
-digest_cache-y := main.o
+digest_cache-y := main.o new.o
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index ec9b4ff7a910..90761c329584 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -36,6 +36,7 @@ struct digest_cache {
  * @mark: Filesystem mark
  * @dig_owner: Digest cache created from this inode
  * @dig_mutex: Protects the other fields except for @mark
+ * @num_requests: Number of in-flight digest lookup requests (num tasks limit)
  *
  * This structure contains a reference to the created digest cache, protected
  * by a mutex.
@@ -44,10 +45,14 @@ struct digest_cache_mark {
 	struct fsnotify_mark mark;
 	struct digest_cache *dig_owner;
 	struct mutex dig_mutex;
+	unsigned int num_requests;
 };
 
 extern struct fsnotify_group *digest_cache_group;
 extern struct cred *digest_cache_cred;
+extern char *digest_cache_def_path_str;
+extern atomic64_t digest_cache_seq_num;
+extern struct rw_semaphore digest_cache_change_sem;
 
 /**
  * digest_cache_mark_inode - Get digest cache mark from inode
@@ -137,5 +142,13 @@ _digest_cache_unref(struct digest_cache *digest_cache, const char *caller,
 /* main.c */
 struct digest_cache_mark *digest_cache_get_mark(struct inode *inode,
 						bool alloc);
+struct digest_cache *digest_cache_create(struct file *file_user,
+					 struct path *base_path,
+					 const char *base_path_str,
+					 const char *filename, u64 seq_num);
+struct digest_cache *digest_cache_get_from_serial(u64 serial);
+
+/* new.c */
+struct digest_cache *digest_cache_new(struct file *file_user);
 
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index 14e44e429ced..73e2762fb677 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -12,12 +12,19 @@
 #include <linux/init_task.h>
 #include <linux/module.h>
 #include <linux/cred.h>
+#include <linux/namei.h>
 #include "internal.h"
 
+static atomic64_t digest_cache_next_serial;
+static DEFINE_XARRAY(digest_cache_serials);
+
 struct fsnotify_group *digest_cache_group __ro_after_init;
 static struct kmem_cache *digest_cache_mark_cachep __ro_after_init;
 
 struct cred *digest_cache_cred __ro_after_init;
+char *digest_cache_def_path_str = CONFIG_DIGEST_CACHE_DEFAULT_PATH;
+atomic64_t digest_cache_seq_num;
+DECLARE_RWSEM(digest_cache_change_sem);
 
 /**
  * digest_cache_get_mark - Get/set digest cache mark
@@ -94,16 +101,326 @@ EXPORT_SYMBOL_GPL(digest_cache_managed_file);
  * digest_cache_free - Free all memory occupied by the digest cache
  * @digest_cache: Digest cache
  *
- * This function frees the memory occupied by the digest cache.
+ * This function unindexes the digest cache from its serial, and frees the
+ * memory occupied by the digest cache.
  */
 static void digest_cache_free(struct digest_cache *digest_cache)
 {
+	xa_cmpxchg(&digest_cache_serials, (unsigned long)digest_cache->serial,
+		   digest_cache, NULL, 0);
+
 	pr_debug("Freed digest cache %s:%llu\n", digest_cache->path_str,
 		 digest_cache->serial);
 	kfree(digest_cache->path_str);
 	kfree_rcu(digest_cache, rcu);
 }
 
+/**
+ * digest_cache_alloc_init - Allocate and initialize a new digest cache
+ * @path_str: Path string of the digest list
+ * @filename: Digest list file name (can be NULL)
+ * @seq_num: Current sequence number
+ *
+ * This function allocates and initializes a new digest cache.
+ *
+ * Return: A new digest cache on success, NULL on error.
+ */
+static struct digest_cache *digest_cache_alloc_init(const char *path_str,
+						    const char *filename,
+						    u64 seq_num)
+{
+	struct digest_cache *digest_cache;
+	int ret;
+
+	digest_cache = kzalloc_obj(*digest_cache);
+	if (!digest_cache)
+		return NULL;
+
+	digest_cache->path_str = kasprintf(GFP_KERNEL, "%s%s%s", path_str,
+					   (filename) ? "/" : "",
+					   (filename) ? filename : "");
+	if (!digest_cache->path_str) {
+		kfree(digest_cache);
+		return NULL;
+	}
+
+	refcount_set(&digest_cache->ref_count, 1);
+	digest_cache->serial = atomic64_inc_return(&digest_cache_next_serial);
+	digest_cache->seq_num = seq_num;
+
+	ret = xa_insert(&digest_cache_serials,
+			(unsigned long)digest_cache->serial, digest_cache,
+			GFP_KERNEL);
+	if (ret < 0) {
+		pr_debug("Cannot add the digest cache to the serials xarray\n");
+		digest_cache_free(digest_cache);
+		return NULL;
+	}
+
+	pr_debug("New digest cache %s:%llu (ref count: %d)\n",
+		 digest_cache->path_str, digest_cache->serial,
+		 refcount_read(&digest_cache->ref_count));
+
+	return digest_cache;
+}
+
+/**
+ * digest_cache_get_path - Retrieve the digest list path
+ * @file_user: File descriptor of the inode the digest cache will be used for
+ * @base_path: Path structure of the base digest list path
+ * @base_path_str: Path string of the base digest list path
+ * @filename: Digest list file name (can be NULL)
+ * @digest_list_path: Path structure of the looked up digest list (updated)
+ *
+ * Retrieve the digest list path from the base path and the digest list
+ * filename. Reject requests for files which are the same as the ones the digest
+ * cache was requested for, for file names which are not a single path component
+ * of the default directory, or for nested directories.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int digest_cache_get_path(struct file *file_user,
+				 struct path *base_path,
+				 const char *base_path_str,
+				 const char *filename,
+				 struct path *digest_list_path)
+{
+	struct inode *inode = d_backing_inode(base_path->dentry);
+	struct dentry *dentry;
+
+	if (S_ISDIR(inode->i_mode) && filename) {
+		/* We want to lookup exactly a child of the directory. */
+		dentry = lookup_one_positive_unlocked(mnt_idmap(base_path->mnt),
+						      &QSTR(filename),
+						      base_path->dentry);
+		if (IS_ERR(dentry)) {
+			pr_debug("Cannot find digest list %s/%s\n",
+				 base_path_str, filename);
+			return PTR_ERR(dentry);
+		}
+
+		digest_list_path->dentry = dentry;
+		digest_list_path->mnt = mntget(base_path->mnt);
+		inode = d_backing_inode(dentry);
+
+		if (!S_ISREG(inode->i_mode)) {
+			pr_debug("%s/%s is not a regular file (no support for nested directories)\n",
+				 base_path_str, filename);
+			goto err_put;
+		}
+	} else {
+		digest_list_path->dentry = base_path->dentry;
+		digest_list_path->mnt = base_path->mnt;
+		path_get(digest_list_path);
+	}
+
+	if (file_inode(file_user) == inode) {
+		pr_debug("Cannot request a digest cache for %pd and create the digest cache from it\n",
+			 file_dentry(file_user));
+		goto err_put;
+	}
+
+	return 0;
+err_put:
+	path_put(digest_list_path);
+	digest_list_path->dentry = NULL;
+	digest_list_path->mnt = NULL;
+	return -EINVAL;
+}
+
+/**
+ * digest_cache_begin_query - Determine if a digest query may begin
+ * @file_user: File descriptor of the inode the digest cache will be used for
+ *
+ * Allow a query to begin if the request inode is not a digest list inode
+ * (identified by checking if it has a digest cache attached to it). Increment
+ * the number of in-flight digest lookup requests if the query is allowed.
+ *
+ * Paired with digest_cache_end_query() and the num_requests check in
+ * digest_cache_create(), it ensures that the request inode and digest list
+ * inode roles are mutually exclusive and prevents ABBA deadlock scenarios
+ * between them if the query is performed under an external lock.
+ *
+ * Return: The digest cache mark of the request inode if the query is allowed,
+ *	   NULL otherwise.
+ */
+static struct digest_cache_mark *
+digest_cache_begin_query(struct file *file_user)
+{
+	struct digest_cache_mark *dig_mark_user;
+	bool query_allowed;
+
+	dig_mark_user = digest_cache_get_mark(file_inode(file_user), true);
+	if (unlikely(!dig_mark_user))
+		return NULL;
+
+	mutex_lock(&dig_mark_user->dig_mutex);
+	query_allowed = !dig_mark_user->dig_owner;
+	if (query_allowed)
+		dig_mark_user->num_requests++;
+	mutex_unlock(&dig_mark_user->dig_mutex);
+
+	if (!query_allowed) {
+		digest_cache_put_mark(dig_mark_user);
+		return NULL;
+	}
+
+	return dig_mark_user;
+}
+
+/**
+ * digest_cache_end_query - Mark the query end
+ * @dig_mark_user: Digest cache mark of the request inode
+ *
+ * Decrement the number of in-flight digest lookup requests and release the
+ * digest cache mark if passed.
+ */
+static void digest_cache_end_query(struct digest_cache_mark *dig_mark_user)
+{
+	if (!dig_mark_user)
+		return;
+
+	mutex_lock(&dig_mark_user->dig_mutex);
+	dig_mark_user->num_requests--;
+	mutex_unlock(&dig_mark_user->dig_mutex);
+	digest_cache_put_mark(dig_mark_user);
+}
+
+/**
+ * digest_cache_create - Create a digest cache
+ * @file_user: File descriptor of the inode the digest cache will be used for
+ * @base_path: Path structure of the base path
+ * @base_path_str: Path string of the base path
+ * @filename: Digest list file name (can be NULL)
+ * @seq_num: Current sequence number
+ *
+ * This function first calls digest_cache_get_path() to get the inode the
+ * digest cache will be created or retrieved from (if it already exists).
+ *
+ * Then, it calls digest_cache_begin/end_query() to increment/decrement the
+ * number of in-flight digest lookup requests in the request inode for the time
+ * of the digest cache creation and initialization, if the request inode does
+ * not have a digest cache attached to it (is not a digest list inode). This
+ * prevents an ABBA deadlock between the request inode and the digest list inode
+ * if the digest lookup is done under an external lock.
+ *
+ * It also checks the number of in-flight digest lookup requests in the digest
+ * cache mark of the digest list inode, and refuses to continue if it is greater
+ * than zero. If either the request inode or the digest list inode check fails,
+ * this function returns NULL.
+ *
+ * If the previous checks succeeded and dig_owner is NULL in the inode mark,
+ * this function creates a new digest cache with reference count set to 1, sets
+ * it to dig_owner (consumes the reference) and consequently increments again
+ * the digest cache reference count for the reference returned to the caller.
+ *
+ * Otherwise, it simply increments the reference count of the existing
+ * dig_owner for the reference returned to the caller.
+ *
+ * This function locks/unlocks dig_mutex to protect against concurrent requests
+ * to obtain a digest cache from the same inode.
+ *
+ * Return: A digest cache on success, NULL on error.
+ */
+struct digest_cache *digest_cache_create(struct file *file_user,
+					 struct path *base_path,
+					 const char *base_path_str,
+					 const char *filename, u64 seq_num)
+{
+	struct digest_cache *digest_cache = NULL, *new_cache;
+	struct digest_cache_mark *dig_mark_user = NULL, *dig_mark;
+	struct path digest_list_path;
+	struct inode *inode;
+	int ret;
+
+	ret = digest_cache_get_path(file_user, base_path, base_path_str,
+				    filename, &digest_list_path);
+	if (ret < 0)
+		return NULL;
+
+	inode = d_backing_inode(digest_list_path.dentry);
+
+	dig_mark = digest_cache_get_mark(inode, true);
+	if (unlikely(!dig_mark))
+		goto out;
+
+	dig_mark_user = digest_cache_begin_query(file_user);
+	if (!dig_mark_user)
+		goto out_mark;
+
+	/* Serialize check and assignment of dig_owner. */
+	mutex_lock(&dig_mark->dig_mutex);
+	if (dig_mark->num_requests)
+		goto out_unlock;
+
+	if (!dig_mark->dig_owner) {
+		/* Ref. count is already 1 for dig_owner. */
+		new_cache = digest_cache_alloc_init(base_path_str, filename,
+						    seq_num);
+		if (!new_cache)
+			goto out_unlock;
+
+		/* For quick check of the pointer, without taking dig_mutex. */
+		WRITE_ONCE(dig_mark->dig_owner, new_cache);
+	}
+
+	/* Increment ref. count for reference returned to the caller. */
+	digest_cache = digest_cache_ref(dig_mark->dig_owner);
+out_unlock:
+	mutex_unlock(&dig_mark->dig_mutex);
+out_mark:
+	digest_cache_put_mark(dig_mark);
+out:
+	digest_cache_end_query(dig_mark_user);
+	path_put(&digest_list_path);
+	return digest_cache;
+}
+
+/**
+ * digest_cache_get - Retrieve digest list file name and request digest cache
+ * @file_user: File descriptor of the inode the digest cache will be used for
+ *
+ * Call digest_cache_new() to obtain a digest cache for regular files, if the
+ * file descriptor was not opened by the Integrity Digest Cache, to avoid
+ * nesting calls.
+ *
+ * Return: A digest cache on success, NULL on error.
+ */
+struct digest_cache *digest_cache_get(struct file *file_user)
+{
+	if (!S_ISREG(file_inode(file_user)->i_mode) ||
+	    digest_cache_managed_file(file_user))
+		return NULL;
+
+	return digest_cache_new(file_user);
+}
+EXPORT_SYMBOL_GPL(digest_cache_get);
+
+/**
+ * digest_cache_get_from_serial - Retrieve digest cache from serial
+ * @serial: Digest cache serial
+ *
+ * Obtain a digest_cache structure from its serial with the reference count
+ * incremented under the RCU read lock.
+ *
+ * Return: A digest cache on success, NULL on error.
+ */
+struct digest_cache *digest_cache_get_from_serial(u64 serial)
+{
+	struct digest_cache *digest_cache;
+
+	rcu_read_lock();
+	digest_cache = xa_load(&digest_cache_serials, (unsigned long)serial);
+	/* Truncated index on 32-bit, or cache being freed. */
+	if (digest_cache &&
+	    (digest_cache->serial != serial ||
+	     !digest_cache_ref_not_zero(digest_cache)))
+		digest_cache = NULL;
+	rcu_read_unlock();
+
+	return digest_cache;
+}
+
 /**
  * _digest_cache_put - Release a digest cache reference
  * @digest_cache: Digest cache
diff --git a/fs/digest_cache/new.c b/fs/digest_cache/new.c
new file mode 100644
index 000000000000..ca71ab948a15
--- /dev/null
+++ b/fs/digest_cache/new.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Implement the digest cache retrieval code of the Integrity Digest Cache.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+
+#include <linux/namei.h>
+#include <linux/xattr.h>
+#include "internal.h"
+
+/**
+ * digest_cache_new - Retrieve digest list file name and request digest cache
+ * @file_user: File descriptor of the inode the digest cache will be used for
+ *
+ * This function locates the default path. If it is a file, it directly creates
+ * a digest cache from it. Otherwise, it reads the digest list file name from
+ * the trusted.digest_cache.list xattr and requests the creation of a digest
+ * cache with that file name. If trusted.digest_cache.list is empty or not
+ * found, this function requests the creation of a digest cache on the default
+ * directory.
+ *
+ * Return: A digest cache on success, NULL on error.
+ */
+struct digest_cache *digest_cache_new(struct file *file_user)
+{
+	char digest_list_filename[NAME_MAX + 1] = {0};
+	struct digest_cache *digest_cache = NULL;
+	struct inode *default_inode;
+	struct dentry *dentry_user;
+	struct path default_path;
+	char *def_path_str;
+	u64 seq_num;
+	int ret;
+
+	/* All the changes must be done under down_write() for consistency. */
+	down_read(&digest_cache_change_sem);
+	def_path_str = kstrdup(digest_cache_def_path_str, GFP_KERNEL);
+	seq_num = atomic64_read(&digest_cache_seq_num);
+	up_read(&digest_cache_change_sem);
+
+	if (!def_path_str)
+		return NULL;
+
+	scoped_with_init_fs()
+		ret = kern_path(def_path_str, 0, &default_path);
+	if (ret < 0) {
+		pr_debug("Cannot find path %s\n", def_path_str);
+		kfree(def_path_str);
+		return NULL;
+	}
+
+	default_inode = d_backing_inode(default_path.dentry);
+	if (!S_ISREG(default_inode->i_mode) &&
+	    !S_ISDIR(default_inode->i_mode)) {
+		pr_debug("Default path %s must be either a file or a directory\n",
+			 def_path_str);
+		goto out;
+	}
+
+	/* The default path is a file, no need to get xattr. */
+	if (S_ISREG(default_inode->i_mode)) {
+		pr_debug("Default path %s is a file, not reading %s xattr\n",
+			 def_path_str, XATTR_NAME_DIGEST_LIST);
+		goto create;
+	}
+
+	dentry_user = file_dentry(file_user);
+
+	ret = __vfs_getxattr(dentry_user, d_backing_inode(dentry_user),
+			     XATTR_NAME_DIGEST_LIST, digest_list_filename,
+			     sizeof(digest_list_filename) - 1);
+	if (ret <= 0) {
+		if (ret && ret != -ENODATA && ret != -EOPNOTSUPP) {
+			pr_debug("Cannot get %s xattr from file %pd, ret: %d\n",
+				 XATTR_NAME_DIGEST_LIST, dentry_user, ret);
+			goto out;
+		}
+
+		digest_list_filename[0] = '\0';
+
+		pr_debug("Digest list file name not found for file %pd, using %s\n",
+			 dentry_user, def_path_str);
+		goto create;
+	}
+
+	pr_debug("Found %s xattr in %pd, default path: %s, digest list: %s\n",
+		 XATTR_NAME_DIGEST_LIST, dentry_user, def_path_str,
+		 digest_list_filename[0] != '\0' ? digest_list_filename : NULL);
+create:
+	digest_cache = digest_cache_create(file_user, &default_path,
+					   def_path_str,
+					   digest_list_filename[0] != '\0' ?
+					   digest_list_filename : NULL,
+					   seq_num);
+out:
+	path_put(&default_path);
+	kfree(def_path_str);
+	return digest_cache;
+}
diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
index 25988e615e47..0161298df18d 100644
--- a/include/linux/digest_cache.h
+++ b/include/linux/digest_cache.h
@@ -17,6 +17,7 @@ struct digest_cache;
 
 #ifdef CONFIG_INTEGRITY_DIGEST_CACHE
 /* Debug API */
+struct digest_cache *digest_cache_get(struct file *file_user);
 void digest_cache_put(struct digest_cache *digest_cache);
 
 /* Client API */
@@ -24,6 +25,11 @@ bool digest_cache_managed_file(struct file *file);
 
 #else
 
+static inline struct digest_cache *digest_cache_get(struct file *file_user)
+{
+	return NULL;
+}
+
 static inline void digest_cache_put(struct digest_cache *digest_cache)
 {
 }
diff --git a/include/uapi/linux/xattr.h b/include/uapi/linux/xattr.h
index 2e5aef48fa7e..13100d2fac2d 100644
--- a/include/uapi/linux/xattr.h
+++ b/include/uapi/linux/xattr.h
@@ -54,6 +54,12 @@ struct xattr_args {
 #define XATTR_USER_PREFIX "user."
 #define XATTR_USER_PREFIX_LEN (sizeof(XATTR_USER_PREFIX) - 1)
 
+/* Integrity digest cache */
+#define XATTR_DIG_CACHE_PREFIX XATTR_TRUSTED_PREFIX "digest_cache."
+
+#define XATTR_DIGEST_LIST_SUFFIX "list"
+#define XATTR_NAME_DIGEST_LIST XATTR_DIG_CACHE_PREFIX XATTR_DIGEST_LIST_SUFFIX
+
 /* Security namespace */
 #define XATTR_EVM_SUFFIX "evm"
 #define XATTR_NAME_EVM XATTR_SECURITY_PREFIX XATTR_EVM_SUFFIX
-- 
2.43.0

