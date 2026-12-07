Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655789;
	b=yn7fM92cfyxeEm15/eQm9rF8K1ysOZwBMU3IAeQidIkTD/hwaQyaBkQBxyY6uJBikswX
	 EUi5ICsDIku0MKw/LCa/Qir521TBOHBp4ZwtCnVOkUMLPyJn8QC3Y8NDpOqLp/YF/PE9D
	 jao9Vb/333XGBgg0L/vW2gvKdnI9eorHzqbZD6Y6kYiT2qRqV715Wd/8jcUXn0f+JolSQ
	 ZY37Z87gsol/jRdB+5E2Eg9H7xOzU4Jcn+ksvbnV6QKleDSKtd8Y7soSM796aBVJiYSiB
	 I9j7XgregsbYxi+pFYwaliDDLxwEBQnxDgdDhh/YbSDYhxBJ0/lANqTfQFx4j6Jxeaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655789;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EKVtUlR+6uVoabJCaOiUNOX/+jXK+9RTTa1UlI1HYeU=;
	b=ZrpOzkjU+rMMwBTgQWIK09GGSd8WJPwptDOd7wFGI7j/u/rocQiZQ1BVZmxb9wLQX5KR
	 QwEgwyxm1xVd8pWu0++dXZDFNOoIf4fVks0g6MifZhUqbWJIEwQGjCNPVYcnPrlQjqi/J
	 9N9AOEsN1rlD+vYd8lkpT/MK2NmeQUP1IZHGZjEpcG6LbnPeoeZHc3rRMjzOL84mNlY1b
	 yKr8/s5Csm1BQRFd1c9Xr9SlF2KaW4S0DUxUoVYeretJYXTd3fjRAWQxGzF8EMUJt9kVg
	 L0mWmovrGYAXMmg7bDTEhnTHnzxK9UcSOBjrLW151lNtWpdewEMzPplouOFEGWfr5Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563F6606A6A1;
	Mon,  7 Dec 2026 15:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 563F6606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jjlgd3xHyzpTqJ;
	Mon,  7 Dec 2026 23:02:05 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id 7470D4055C;
	Mon,  7 Dec 2026 23:03:05 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0DGZWWRyhZrzwcDAA--.2506S2;
	Mon, 07 Dec 2026 16:03:04 +0100 (CET)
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
Subject: [PATCH v7 13/20] digest_cache: Add support for directories
Date: Mon,  7 Dec 2026 15:53:15 +0100
Message-ID: <20261207145329.405000-11-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:2hC2B0DGZWWRyhZrzwcDAA--.2506S2
X-Coremail-Antispam: 1UD129KBjvAXoWfZrWkCF1UCryfGF1rGF4xXrb_yoW8Zw4rKo
	ZYyF4UAw18WFyUZF4DCF1xA3WUW34Fqw1xAr1kJFZ8Z3W8JFWUJ3ZrCF1DJFy5Jr18JrZ7
	A34xJw4DJFWUtr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftc8gAAsL

From: Roberto Sassu <roberto.sassu@huawei.com>

In the environments where xattrs are not available (e.g. in the initial ram
disk), the Integrity Digest Cache cannot precisely determine which digest
list in a directory contains the desired reference digest. However,
although slower, it would be desirable to search the digest in all digest
lists of that directory.

This is done in three steps. First, a directory digest cache is created
like the other digest caches. The only differences are that this digest
cache has the IS_DIR bit set, to distinguish it from those created from
regular files and, consequently, that it stores a list of directory entries
file names in addition to hash tables.

Also for the directory digest cache, the INVALID_CLEAR and INVALID_KEEP
flags are set in digest_cache_init() respectively for transient and
permanent errors.

Second, the directory digest cache is populated with current directory
entries file names, by calling digest_cache_dir_add_entries().

Finally, digest caches are created for the directory entries and their
digests are searched in them.

First, digest_cache_dir_lookup_digest() calls digest_cache_create() to
check if the passed directory digest cache is up to date, or a change
occurred in the directory.

If that was the case, it returns the -EAGAIN error pointer to signal to
the callers that the directory digest cache changed, and that they should
obtain a new one in order to perform the digest lookup.

If the directory digest cache didn't change,
digest_cache_dir_lookup_digest() calls digest_cache_dir_entry_create() to
create the directory entries digest caches, if they were not already
created.

digest_cache_dir_entry_create() optimistically calls digest_cache_create()
to create a digest cache for the directory entry and tries to pin the new
directory entry digest cache to the directory digest cache. If another
digest cache was pinned meanwhile, digest_cache_dir_entry_create() releases
the digest cache reference from digest_cache_create() and returns the
existing digest cache. Check and pin are protected by the directory digest
cache spinlock.

Then, digest_cache_dir_lookup_digest() calls digest_cache_htable_lookup(),
to lookup the digest in the directory entries digest cache, and returns
that digest cache if the digest is found.

Introduce a loop in digest_cache_lookup_digest(), to attempt to get a valid
digest cache (in case digest_cache_dir_lookup_digest() returns the -EAGAIN
error pointer), up to HTABLE_LOOKUP_MAX_ATTEMPTS times.

Lastly, digest_cache_dir_free() releases the digest cache references stored
in the list of directory entries, and frees the list itself.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Makefile   |   2 +-
 fs/digest_cache/dir.c      | 283 +++++++++++++++++++++++++++++++++++++
 fs/digest_cache/htable.c   |  43 ++++--
 fs/digest_cache/internal.h |  49 ++++++-
 fs/digest_cache/main.c     |  16 ++-
 5 files changed, 376 insertions(+), 17 deletions(-)
 create mode 100644 fs/digest_cache/dir.c

diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index 4b78931e2cba..4c703c2997a0 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -6,4 +6,4 @@ obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
 obj-$(CONFIG_DIGEST_CACHE_TLV_PARSER) += parsers/tlv.o
 
 digest_cache-y := main.o new.o sysfs.o htable.o parsers.o populate.o modsig.o \
-		  verif.o
+		  verif.o dir.o
diff --git a/fs/digest_cache/dir.c b/fs/digest_cache/dir.c
new file mode 100644
index 000000000000..05c9ccf80902
--- /dev/null
+++ b/fs/digest_cache/dir.c
@@ -0,0 +1,283 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Manage digest caches from directories.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+#include <linux/namei.h>
+#include <linux/file.h>
+
+#include "internal.h"
+
+/**
+ * digest_cache_dir_iter - Digest cache directory iterator
+ * @__ctx: iterate_dir() context
+ * @name: Name of file in the accessed directory
+ * @namelen: String length of @name
+ * @offset: Current position in the directory stream (see man readdir)
+ * @ino: Inode number
+ * @d_type: File type
+ *
+ * This function stores the names of the files in the containing directory in
+ * a linked list. If they are in the format
+ * <seq num>-<digest list format>-<digest list name>, this function orders them
+ * by seq num, so that digest lists are processed in the desired order.
+ * Otherwise, if <seq num>- is not included, it adds the name at the end of
+ * the list.
+ *
+ * If a dir_entry allocation fails, this function stores the error in the
+ * callback buffer, so that it can be returned by
+ * digest_cache_dir_add_entries().
+ *
+ * Return: True to continue processing, false to stop.
+ */
+static bool digest_cache_dir_iter(struct dir_context *__ctx, const char *name,
+				  int namelen, loff_t offset, u64 ino,
+				  unsigned int d_type)
+{
+	struct digest_cache_dir_entry *new_entry, *p;
+	struct digest_cache_readdir_cb *ctx;
+	unsigned int seq_num;
+	char *separator;
+	int ret;
+
+	ctx = container_of(__ctx, typeof(*ctx), ctx);
+
+	/* Ignore DT_UNKNOWN. */
+	if (d_type != DT_REG)
+		return true;
+
+	new_entry = kmalloc(struct_size(new_entry, name, namelen + 1),
+			    GFP_KERNEL);
+	if (!new_entry) {
+		ctx->ret = -ENOMEM;
+		return false;
+	}
+
+	memcpy(new_entry->name, name, namelen);
+	new_entry->name[namelen] = '\0';
+	new_entry->seq_num = UINT_MAX;
+	new_entry->digest_cache = NULL;
+
+	if (new_entry->name[0] < '0' || new_entry->name[0] > '9')
+		goto out;
+
+	separator = strchr(new_entry->name, '-');
+	if (!separator)
+		goto out;
+
+	*separator = '\0';
+	ret = kstrtouint(new_entry->name, 10, &seq_num);
+	*separator = '-';
+	if (ret < 0)
+		goto out;
+
+	new_entry->seq_num = seq_num;
+
+	list_for_each_entry(p, &ctx->digest_cache->dir_entries, list) {
+		if (seq_num < p->seq_num) {
+			list_add(&new_entry->list, p->list.prev);
+			pr_debug("Added %s before %s in dir list\n",
+				 new_entry->name, p->name);
+			return true;
+		}
+	}
+out:
+	list_add_tail(&new_entry->list, &ctx->digest_cache->dir_entries);
+	pr_debug("Added %s to tail of dir list\n", new_entry->name);
+	return true;
+}
+
+/**
+ * digest_cache_dir_add_entries - Add dir entries to a dir digest cache
+ * @digest_list_path: Path structure of the digest list directory
+ * @digest_cache: Dir digest cache
+ *
+ * This function iterates over the entries of a directory, creates a linked
+ * list of file names from that directory.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int digest_cache_dir_add_entries(struct path *digest_list_path,
+				 struct digest_cache *digest_cache)
+{
+	struct file *dir_file;
+	struct digest_cache_readdir_cb buf = {
+		.ctx.actor = digest_cache_dir_iter,
+		.ctx.pos = 0,
+		.digest_cache = digest_cache,
+		.ret = 0,
+	};
+	int ret;
+
+	dir_file = kernel_file_open(digest_list_path, O_RDONLY,
+				    digest_cache_cred);
+	if (IS_ERR(dir_file)) {
+		ret = PTR_ERR(dir_file);
+		pr_debug("Unable to open digest list directory %s, ret: %d\n",
+			 digest_cache->path_str, ret);
+		return ret;
+	}
+
+	ret = iterate_dir(dir_file, &buf.ctx);
+	if (ret < 0 || buf.ret < 0) {
+		pr_debug("Failed to iterate directory %s\n",
+			 digest_cache->path_str);
+		if (ret == 0)
+			ret = buf.ret;
+	}
+
+	fput(dir_file);
+	return ret;
+}
+
+/**
+ * digest_cache_dir_entry_create - Create a digest cache for a directory entry
+ * @file_user: File descriptor of the file whose digest is looked up
+ * @dir_cache: Directory digest cache
+ * @dir_path: Path structure of the directory
+ * @dir_entry: Directory entry
+ *
+ * This function attempts to create a digest cache for the passed directory
+ * entry. If the operation is successful, it tries to pin under the directory
+ * digest cache spinlock the directory entry digest cache to the directory
+ * digest cache. If pinning fails, it releases the reference returned by
+ * digest_cache_create().
+ *
+ * Return: The directory entry digest cache pointer on success, NULL otherwise.
+ */
+static struct digest_cache *
+digest_cache_dir_entry_create(struct file *file_user,
+			      struct digest_cache *dir_cache,
+			      struct path *dir_path,
+			      struct digest_cache_dir_entry *dir_entry)
+{
+	struct digest_cache *cache, *entry_cache;
+
+	cache = digest_cache_create(file_user, dir_path, dir_cache->path_str,
+				    dir_entry->name, dir_cache->seq_num);
+	if (!cache) {
+		pr_debug("Digest cache for directory entry %s/%s not created (ignore)\n",
+			 dir_cache->path_str, dir_entry->name);
+		return NULL;
+	}
+
+	spin_lock(&dir_cache->lock);
+	entry_cache = dir_entry->digest_cache;
+	if (!entry_cache)
+		dir_entry->digest_cache = cache;
+	spin_unlock(&dir_cache->lock);
+
+	if (entry_cache) {
+		digest_cache_put(cache);
+		return entry_cache;
+	}
+
+	return cache;
+}
+
+/**
+ * digest_cache_dir_lookup_digest - Lookup a digest
+ * @file_user: File descriptor of the file whose digest is looked up
+ * @digest_cache: Dir digest cache
+ * @digest: Digest to search
+ * @algo: Algorithm of the digest to search
+ * @type: Digest type
+ *
+ * This function obtains again the directory digest cache from the path string
+ * (to get the path structure for looking up the directory entries) and checks
+ * that the one passed to this function and the one obtained are the same.
+ *
+ * Then, it iterates over the linked list created by
+ * digest_cache_dir_add_entries(), obtains the digest cache of the
+ * others with digest_cache_dir_entry_create() if necessary, and searches the
+ * digest in them.
+ *
+ * Return: A digest cache pointer if the digest is found, NULL if not, the
+ *         -EAGAIN error pointer if the dir digest cache changed since get.
+ */
+struct digest_cache *
+digest_cache_dir_lookup_digest(struct file *file_user,
+			       struct digest_cache *digest_cache,
+			       const u8 *digest, enum hash_algo algo,
+			       enum digest_cache_types type)
+{
+	struct digest_cache *dir_cache, *cache, *found = NULL;
+	struct digest_cache_dir_entry *dir_entry;
+	struct path dir_path;
+	int ret;
+
+	if (list_empty(&digest_cache->dir_entries))
+		return NULL;
+
+	scoped_with_init_fs()
+		ret = kern_path(digest_cache->path_str, 0, &dir_path);
+	if (ret < 0) {
+		pr_debug("Cannot find path %s\n", digest_cache->path_str);
+		return NULL;
+	}
+
+	dir_cache = digest_cache_create(file_user, &dir_path,
+					digest_cache->path_str, NULL,
+					digest_cache->seq_num);
+	if (dir_cache != digest_cache) {
+		pr_debug("Dir digest cache mismatch for path %s\n",
+			 digest_cache->path_str);
+
+		if (dir_cache) {
+			digest_cache_put(dir_cache);
+			found = ERR_PTR(-EAGAIN);
+		}
+
+		path_put(&dir_path);
+		return found;
+	}
+
+	list_for_each_entry(dir_entry, &digest_cache->dir_entries, list) {
+		spin_lock(&dir_cache->lock);
+		cache = dir_entry->digest_cache;
+		spin_unlock(&dir_cache->lock);
+
+		if (!cache)
+			cache = digest_cache_dir_entry_create(file_user,
+							      dir_cache,
+							      &dir_path,
+							      dir_entry);
+
+		if (!cache)
+			continue;
+
+		found = digest_cache_htable_lookup(file_user, cache, digest,
+						   algo, type);
+		if (found)
+			break;
+	}
+
+	digest_cache_put(dir_cache);
+	path_put(&dir_path);
+	return found;
+}
+
+/**
+ * digest_cache_dir_free - Free the stored file list and put digest caches
+ * @digest_cache: Dir digest cache
+ *
+ * This function frees the file list created by digest_cache_dir_add_entries(),
+ * and puts the digest cache of each directory entry, if a reference exists.
+ */
+void digest_cache_dir_free(struct digest_cache *digest_cache)
+{
+	struct digest_cache_dir_entry *p, *q;
+
+	list_for_each_entry_safe(p, q, &digest_cache->dir_entries, list) {
+		if (p->digest_cache)
+			digest_cache_put(p->digest_cache);
+
+		list_del(&p->list);
+		kfree(p);
+	}
+}
diff --git a/fs/digest_cache/htable.c b/fs/digest_cache/htable.c
index db2b7d25cd40..7c011cf6fe11 100644
--- a/fs/digest_cache/htable.c
+++ b/fs/digest_cache/htable.c
@@ -257,11 +257,13 @@ EXPORT_SYMBOL_GPL(digest_cache_htable_lookup);
  * @type: Digest type
  * @digest_cache_serial: Serial of the found digest cache (updated)
  *
- * This function calls digest_cache_htable_lookup(), to perform the
- * digest lookup. If the latter returns a valid digest cache, this function
+ * This function calls digest_cache_htable_lookup(), or
+ * digest_cache_dir_lookup_digest() for directory digest caches, to perform the
+ * digest lookup. If those return a valid digest cache, this function
  * updates the digest cache serial.
  *
- * Return: Zero if the digest is found, -ENOENT otherwise.
+ * Return: Zero if the digest is found, -ENOENT if the digest is not found,
+ *	   -EAGAIN if the dir digest cache changed since get.
  */
 int digest_cache_lookup_digest_noretry(struct file *file_user,
 				       struct digest_cache *digest_cache,
@@ -271,8 +273,17 @@ int digest_cache_lookup_digest_noretry(struct file *file_user,
 {
 	struct digest_cache *found;
 
+	if (test_bit(IS_DIR, &digest_cache->flags)) {
+		found = digest_cache_dir_lookup_digest(file_user, digest_cache,
+						       digest, algo, type);
+		goto out;
+	}
+
 	found = digest_cache_htable_lookup(file_user, digest_cache, digest,
 					   algo, type);
+out:
+	if (IS_ERR(found))
+		return PTR_ERR(found);
 	if (!found)
 		return -ENOENT;
 
@@ -297,6 +308,9 @@ EXPORT_SYMBOL_GPL(digest_cache_lookup_digest_noretry);
  * Finally, this function releases the digest cache used for the lookup and
  * returns to the caller.
  *
+ * It retries the above up to HTABLE_LOOKUP_MAX_ATTEMPTS times, if
+ * digest_cache_lookup_digest_noretry() returns -EAGAIN.
+ *
  * Callers must not hold the inode lock of the request inode, due to possible
  * lock inversion with other VFS operations (e.g. rename).
  *
@@ -307,6 +321,7 @@ u64 digest_cache_lookup_digest(struct file *file_user, const u8 *digest,
 			       enum digest_cache_types type)
 {
 	struct digest_cache *digest_cache;
+	unsigned int num_attempts = 0;
 	u64 found_serial;
 	int ret;
 
@@ -316,17 +331,21 @@ u64 digest_cache_lookup_digest(struct file *file_user, const u8 *digest,
 
 	lockdep_assert_not_held(&file_inode(file_user)->i_rwsem);
 
-	digest_cache = digest_cache_get(file_user);
-	if (!digest_cache)
-		return 0;
+	do {
+		digest_cache = digest_cache_get(file_user);
+		if (!digest_cache)
+			return 0;
+
+		ret = digest_cache_lookup_digest_noretry(file_user,
+							 digest_cache, digest,
+							 algo, type,
+							 &found_serial);
+		if (ret < 0)
+			found_serial = 0;
 
-	ret = digest_cache_lookup_digest_noretry(file_user, digest_cache,
-						 digest, algo, type,
-						 &found_serial);
-	if (ret < 0)
-		found_serial = 0;
+		digest_cache_put(digest_cache);
+	} while (ret == -EAGAIN && ++num_attempts < HTABLE_LOOKUP_MAX_ATTEMPTS);
 
-	digest_cache_put(digest_cache);
 	return found_serial;
 }
 EXPORT_SYMBOL_GPL(digest_cache_lookup_digest);
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index e44eff99fcd4..0ca5ae99bdd1 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -14,10 +14,45 @@
 #include <linux/digest_cache.h>
 #include <linux/workqueue.h>
 
+#define HTABLE_LOOKUP_MAX_ATTEMPTS 10
+
 /* Digest cache bits in flags. */
 #define INIT_IN_PROGRESS	0 /* Digest cache being initialized. */
 #define INVALID_KEEP		1 /* Digest cache invalid (keep dig_owner). */
 #define INVALID_CLEAR		2 /* Digest cache invalid (clear dig_owner). */
+#define IS_DIR			3 /* Digest cache created from dir. */
+
+/**
+ * struct digest_cache_readdir_cb - Structure to store information for dir iter
+ * @ctx: Context structure
+ * @digest_cache: Directory digest cache
+ * @ret: Last result of directory iterator
+ *
+ * This structure stores information to be passed from the iterate_dir() caller
+ * to the directory iterator.
+ */
+struct digest_cache_readdir_cb {
+	struct dir_context ctx;
+	struct digest_cache *digest_cache;
+	int ret;
+};
+
+/**
+ * struct digest_cache_dir_entry - Directory entry
+ * @list: Linked list of directory entries
+ * @digest_cache: Digest cache associated to the directory entry
+ * @seq_num: Sequence number of the directory entry from file name
+ * @name: File name of the directory entry
+ *
+ * This structure represents a directory entry with a digest cache created
+ * from that entry.
+ */
+struct digest_cache_dir_entry {
+	struct list_head list;
+	struct digest_cache *digest_cache;
+	unsigned int seq_num;
+	char name[];
+};
 
 /**
  * struct digest_cache_verif - Verification data of a digest list
@@ -90,19 +125,21 @@ struct digest_cache_htable {
  * struct digest_cache - Digest cache
  * @rcu: RCU head for freeing the digest cache after the grace period
  * @htables: Hash tables (one per algorithm and digest type)
+ * @dir_entries: List of files in a directory and the digest cache
  * @ref_count: Number of references to the digest cache
  * @path_str: Path of the digest list the digest cache was created from
  * @serial: Serial number
  * @seq_num: Sequence number for global changes
  * @flags: Control flags
  * @verif_data: Verification data regarding the digest list
- * @lock: Protects verification data modifications
+ * @lock: Protects verification data and dir digest cache modifications
  *
  * This structure represents a cache of digests extracted from a digest list.
  */
 struct digest_cache {
 	struct rcu_head rcu;
 	struct list_head htables;
+	struct list_head dir_entries;
 	refcount_t ref_count;
 	char *path_str;
 	u64 serial;
@@ -254,4 +291,14 @@ size_t digest_cache_strip_modsig(const u8 *data, size_t data_len);
 /* verif.c */
 void digest_cache_verif_free(struct digest_cache *digest_cache);
 
+/* dir.c */
+int digest_cache_dir_add_entries(struct path *digest_list_path,
+				 struct digest_cache *digest_cache);
+struct digest_cache *
+digest_cache_dir_lookup_digest(struct file *file_user,
+			       struct digest_cache *digest_cache,
+			       const u8 *digest, enum hash_algo algo,
+			       enum digest_cache_types type);
+void digest_cache_dir_free(struct digest_cache *digest_cache);
+
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index cf31a1ff5310..f04de627e800 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -111,6 +111,7 @@ static void digest_cache_free(struct digest_cache *digest_cache)
 
 	digest_cache_htable_free(digest_cache);
 	digest_cache_verif_free(digest_cache);
+	digest_cache_dir_free(digest_cache);
 
 	pr_debug("Freed digest cache %s:%llu\n", digest_cache->path_str,
 		 digest_cache->serial);
@@ -124,8 +125,10 @@ static void digest_cache_free(struct digest_cache *digest_cache)
  * @digest_cache: Digest cache being created
  *
  * Initialize the digest cache by calling digest_cache_populate() for regular
- * files. Set the INVALID_CLEAR digest cache flag on transient error, or
- * INVALID_KEEP on the remaining ones (considered permanent).
+ * files, or by calling digest_cache_dir_add_entries() for the digest list
+ * directory (also the IS_DIR flag is set). Set the INVALID_CLEAR digest cache
+ * flag on transient errors, or INVALID_KEEP on the remaining ones (considered
+ * permanent).
  */
 static void digest_cache_init(struct path *digest_list_path,
 			      struct digest_cache *digest_cache)
@@ -135,8 +138,14 @@ static void digest_cache_init(struct path *digest_list_path,
 	int ret = 0;
 
 	inode = d_backing_inode(digest_list_path->dentry);
-	if (S_ISREG(inode->i_mode))
+	if (S_ISREG(inode->i_mode)) {
 		ret = digest_cache_populate(digest_list_path, digest_cache);
+	} else if (S_ISDIR(inode->i_mode)) {
+		set_bit(IS_DIR, &digest_cache->flags);
+
+		ret = digest_cache_dir_add_entries(digest_list_path,
+						   digest_cache);
+	}
 
 	if (ret < 0) {
 		if (ret == -ENOMEM || ret == -ETXTBSY || ret == -EBUSY ||
@@ -189,6 +198,7 @@ static struct digest_cache *digest_cache_alloc_init(const char *path_str,
 
 	INIT_LIST_HEAD(&digest_cache->htables);
 	INIT_LIST_HEAD(&digest_cache->verif_data);
+	INIT_LIST_HEAD(&digest_cache->dir_entries);
 	spin_lock_init(&digest_cache->lock);
 
 	ret = xa_insert(&digest_cache_serials,
-- 
2.43.0

