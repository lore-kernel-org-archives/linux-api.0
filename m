Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655488;
	b=Db4i35+aMJV9LTYizLsIHPxqIcQMdUDcfDRpYaabHv7U4xq/An0WhcieilOqUCkiYFsi
	 SdgBonQfVobyPrVzSDRD2z1QflW5s8evJsHMW+FqAYWuvKgKKSmoc+ieuLP9I1SRAvQuj
	 pgC888ZgYX1WgR0g5EBngG4UGqHM5BMmjMPmicIgbT6vqhPdrG008/iQpg3oCYpm/aJAq
	 kfuHeA/NbMbqqf1D5jsvDH4d+LQozZ392Uh9YRDwo68xlf4FTicesGNeveSq2XUA3CSi/
	 38B6i72qTBGs3RN7bu2vQeHLmkvRcu2Iu1Fbv1oFhxn7SJgjUhOcu1YJQd8fGkJ5DkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655488;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=addDDn/n30/QSiqK6Ggy78cfWeDR90Oqgq8kbPv4oFU=;
	b=XVnCu8kbyMjf/MPIqn/rJiTFgP5rXgWrKC89+Kpuqq+LaF1O3ZPQUO9odlp5l08dlfQW
	 9OoUhSMY4tAaPTNqi19fEO+fRNIxa4/VgZSpyCvfOVK2PgbgvA+WH292xx4uASncx6/R0
	 Vbcvmo6ggG3BaVf4R5I4a0U9avH9sTBYONKPxu1q08q2nb8p40bzUXZc+spZXTfYKCdUh
	 FPFGTym6uhzjIftGmnjdLeSz0qdrIA6+0ZkKRFsEzSaqhcAlptVkGiNZ4A/tFQZUU5Axv
	 q6Jq5zNEXRodM/VQsSkdZ7Hy52+eTFrHgsZ+XMb2aziU3AGJf6OWKfdhoErzbyrK3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEEF606A33A;
	Mon,  7 Dec 2026 14:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEEF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jjlYt0sMrztQPV;
	Mon,  7 Dec 2026 22:57:06 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 803DE4055C;
	Mon,  7 Dec 2026 22:58:01 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0CWROBKyRZrtdsCAA--.5753S3;
	Mon, 07 Dec 2026 15:58:00 +0100 (CET)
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
Subject: [PATCH v7 08/20] digest_cache: Add hash tables and operations
Date: Mon,  7 Dec 2026 15:53:10 +0100
Message-ID: <20261207145329.405000-6-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:nRC2B0CWROBKyRZrtdsCAA--.5753S3
X-Coremail-Antispam: 1UD129KBjvAXoWfWw4rtryDtrW3Jr4ruF47twb_yoW8uw17Go
	Z0kF4UJw48WFyDur4DuF17A3WUW34rtw1xAr1kJrWDZ3WktryUJ3WDCFn8Jry5Jr18GrZ7
	Aw1kJw4UJr4UJr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUOe7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr
	4l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAF
	wI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2
	WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkE
	bVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7
	AKxVWrXVW3AwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Wrv_Gr
	1UMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26rxl6s0DYxBIdaVFxhVjvjDU0xZFpf9x
	07jyHqcUUUUU=
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftcnQABsl

From: Roberto Sassu <roberto.sassu@huawei.com>

Add a linked list of hash tables to the digest cache, one per algorithm and
digest type, containing the digests extracted from digest lists. Currently
defined digest types are DIGEST_CACHE_TYPE_CONTENT and
DIGEST_CACHE_TYPE_FSVERITY.

Introduce digest_cache_hash_key() to compute the hash table key from the
first two bytes of the digest (modulo the number of slots).

The number of hash table slots is determined by dividing the number of
digests to add by the average depth of the collision list defined with
CONFIG_DIGEST_CACHE_HTABLE_DEPTH (currently set to 30). The number of slots
is capped to 65536, the maximum number of possible keys (from two bytes).
The average depth can be changed in the build-time configuration.

Add digest_cache_htable_init(), digest_cache_htable_add() and
digest_cache_htable_lookup() to the Parser API, so that digest list parsers
can allocate the hash tables and add/lookup extracted digests.

Add digest_cache_htable_free(), to let the Integrity Digest Cache free the
hash tables at the time a digest cache is freed.

Add digest_cache_lookup_digest_noretry() to the Debug API, to search a
digest with digest_cache_htable_lookup(). If digest_cache_htable_lookup()
returns a non-NULL digest cache, digest_cache_lookup_digest_noretry()
sets the digest cache serial in the passed parameter.

Add digest_cache_lookup_digest() to the Client API, to get a digest cache
for regular files not managed by the Integrity Digest Cache with
digest_cache_get(), search the passed digest with
digest_cache_lookup_digest_noretry() and release the digest cache with
digest_cache_put(). digest_cache_lookup_digest() also returns the digest
cache serial number if the digest is found, zero if not.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Kconfig      |  12 ++
 fs/digest_cache/Makefile     |   2 +-
 fs/digest_cache/htable.c     | 365 +++++++++++++++++++++++++++++++++++
 fs/digest_cache/internal.h   |  39 ++++
 fs/digest_cache/main.c       |   7 +
 include/linux/digest_cache.h |  74 +++++++
 6 files changed, 498 insertions(+), 1 deletion(-)
 create mode 100644 fs/digest_cache/htable.c

diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
index 708181ac7767..0bb3611cf220 100644
--- a/fs/digest_cache/Kconfig
+++ b/fs/digest_cache/Kconfig
@@ -22,3 +22,15 @@ config DIGEST_CACHE_DEFAULT_PATH
 
 	  It can be changed at run-time, by writing the new path to the
 	  sysfs interface.
+
+config DIGEST_CACHE_HTABLE_DEPTH
+	int "Desired average depth of digest cache hash tables"
+	range 1 1024
+	default 30
+	help
+	  Desired average depth of the collision list in the digest cache
+	  hash tables.
+
+	  A smaller number will increase the amount of hash table slots, and
+	  make the search faster. A bigger number will decrease the number of
+	  hash table slots, but make the search slower.
diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index a6aca6901386..77c2015dd47e 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -4,4 +4,4 @@
 
 obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
 
-digest_cache-y := main.o new.o sysfs.o
+digest_cache-y := main.o new.o sysfs.o htable.o
diff --git a/fs/digest_cache/htable.c b/fs/digest_cache/htable.c
new file mode 100644
index 000000000000..db2b7d25cd40
--- /dev/null
+++ b/fs/digest_cache/htable.c
@@ -0,0 +1,365 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Implement hash table operations for the digest cache.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+
+#include "internal.h"
+
+#define HASH_KEY_BYTES 2
+
+const char * const digest_cache_types_str[DIGEST_CACHE_TYPE__LAST] = {
+	[DIGEST_CACHE_TYPE_CONTENT] = "content",
+	[DIGEST_CACHE_TYPE_FSVERITY] = "fsverity",
+};
+
+/**
+ * digest_cache_hash_key - Compute hash key
+ * @digest: Digest
+ * @num_slots: Number of slots in the hash table
+ *
+ * This function computes a hash key based on the first two bytes of the
+ * digest and the number of slots of the hash table. The HASH_KEY_BYTES define
+ * must be updated if this changes.
+ *
+ * Return: Hash key.
+ */
+static unsigned int digest_cache_hash_key(const u8 *digest, u32 num_slots)
+{
+	/* Same as ima_hash_key() but parametrized. */
+	return (digest[0] | (digest[1] << BITS_PER_BYTE)) % num_slots;
+}
+
+/**
+ * lookup_htable - Lookup a hash table
+ * @digest_cache: Digest cache
+ * @algo: Algorithm of the desired hash table
+ * @type: Digest type
+ *
+ * This function searches the hash table for a given algorithm and digest type
+ * in the digest cache.
+ *
+ * Return: A hash table if found, NULL otherwise.
+ */
+static struct digest_cache_htable *
+lookup_htable(struct digest_cache *digest_cache, enum hash_algo algo,
+	      enum digest_cache_types type)
+{
+	struct digest_cache_htable *h;
+
+	list_for_each_entry(h, &digest_cache->htables, next)
+		if (h->algo == algo && h->type == type)
+			return h;
+
+	return NULL;
+}
+
+/**
+ * digest_cache_htable_init - Allocate and initialize the hash table
+ * @digest_cache: Digest cache
+ * @num_digests: Number of digests to add to the hash table
+ * @algo: Algorithm of the digests
+ * @type: Digest type
+ *
+ * This function allocates and initializes the hash table for a given algorithm
+ * and digest type. The number of slots depends on the number of digests to add
+ * to the digest cache, and the constant CONFIG_DIGEST_CACHE_HTABLE_DEPTH
+ * stating the desired average depth of the collision list.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int digest_cache_htable_init(struct digest_cache *digest_cache, u64 num_digests,
+			     enum hash_algo algo, enum digest_cache_types type)
+{
+	struct digest_cache_htable *h;
+	u32 i;
+
+	if (num_digests == 0)
+		return -EINVAL;
+
+	if (algo >= HASH_ALGO__LAST || type >= DIGEST_CACHE_TYPE__LAST)
+		return -EINVAL;
+
+	h = lookup_htable(digest_cache, algo, type);
+	if (h) {
+		pr_debug("Hash table for algorithm %s and type %s already exists for digest cache %s:%llu\n",
+			 hash_algo_name[algo], digest_cache_types_str[type],
+			 digest_cache->path_str, digest_cache->serial);
+		return 0;
+	}
+
+	h = kmalloc_obj(*h);
+	if (!h)
+		return -ENOMEM;
+
+	h->num_slots = min_t(u64,
+			     DIV_ROUND_UP_ULL(num_digests,
+					      CONFIG_DIGEST_CACHE_HTABLE_DEPTH),
+			     BIT(HASH_KEY_BYTES * BITS_PER_BYTE));
+	h->slots = kvmalloc_array(h->num_slots, sizeof(*h->slots), GFP_KERNEL);
+	if (!h->slots) {
+		kfree(h);
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < h->num_slots; i++)
+		INIT_HLIST_HEAD(&h->slots[i]);
+
+	h->num_digests = 0;
+	h->algo = algo;
+	h->type = type;
+
+	list_add_tail(&h->next, &digest_cache->htables);
+
+	pr_debug("Initialized hash table for digest cache %s:%llu, digests: %llu, slots: %u, algo: %s, type: %s\n",
+		 digest_cache->path_str, digest_cache->serial, num_digests,
+		 h->num_slots, hash_algo_name[algo],
+		 digest_cache_types_str[type]);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(digest_cache_htable_init);
+
+/**
+ * _digest_cache_htable_add - Add a digest entry to the digest cache
+ * @digest_cache: Digest cache
+ * @h: Hash table the digest entry is added to
+ * @entry: Digest entry
+ *
+ * This function adds a digest entry to the digest cache.
+ */
+static void _digest_cache_htable_add(struct digest_cache *digest_cache,
+				     struct digest_cache_htable *h,
+				     struct digest_cache_entry *entry)
+{
+	unsigned int key;
+
+	key = digest_cache_hash_key(entry->digest, h->num_slots);
+	hlist_add_head(&entry->hnext, &h->slots[key]);
+	h->num_digests++;
+	pr_debug("Added digest %s:%*phN of type %s to digest cache %s:%llu, num of %s %s digests: %llu\n",
+		 hash_algo_name[h->algo], hash_digest_size[h->algo],
+		 entry->digest, digest_cache_types_str[h->type],
+		 digest_cache->path_str, digest_cache->serial,
+		 hash_algo_name[h->algo], digest_cache_types_str[h->type],
+		 h->num_digests);
+}
+
+/**
+ * digest_cache_htable_add - Add a new digest to the digest cache
+ * @digest_cache: Digest cache
+ * @digest: Digest to add
+ * @algo: Algorithm of the digest
+ * @type: Digest type
+ *
+ * This function adds a digest extracted from a digest list to the digest cache.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int digest_cache_htable_add(struct digest_cache *digest_cache, const u8 *digest,
+			    enum hash_algo algo, enum digest_cache_types type)
+{
+	struct digest_cache_entry *entry;
+	struct digest_cache_htable *h;
+	int digest_len;
+
+	if (algo >= HASH_ALGO__LAST || type >= DIGEST_CACHE_TYPE__LAST)
+		return -EINVAL;
+
+	h = lookup_htable(digest_cache, algo, type);
+	if (!h) {
+		pr_debug("No hash table for algorithm %s and type %s was found in digest cache %s:%llu, please initialize one\n",
+			 hash_algo_name[algo], digest_cache_types_str[type],
+			 digest_cache->path_str, digest_cache->serial);
+		return -ENOENT;
+	}
+
+	digest_len = hash_digest_size[algo];
+
+	entry = kmalloc(struct_size(entry, digest, digest_len), GFP_KERNEL);
+	if (!entry)
+		return -ENOMEM;
+
+	memcpy(entry->digest, digest, digest_len);
+
+	_digest_cache_htable_add(digest_cache, h, entry);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(digest_cache_htable_add);
+
+/**
+ * digest_cache_htable_lookup - Search a digest in the digest cache
+ * @file_user: File descriptor of the inode whose digest is looked up
+ * @digest_cache: Digest cache
+ * @digest: Digest to search
+ * @algo: Algorithm of the digest to search
+ * @type: Digest type
+ *
+ * This function searches the passed digest, algorithm and digest type in the
+ * digest cache.
+ *
+ * Return: The passed digest cache if the digest is found, NULL if not.
+ */
+struct digest_cache *
+digest_cache_htable_lookup(struct file *file_user,
+			   struct digest_cache *digest_cache, const u8 *digest,
+			   enum hash_algo algo, enum digest_cache_types type)
+{
+	struct dentry *dentry_user = file_dentry(file_user);
+	struct digest_cache_entry *entry;
+	struct digest_cache_htable *h;
+	unsigned int key;
+	int digest_len;
+	int search_depth = 0;
+
+	if (algo >= HASH_ALGO__LAST || type >= DIGEST_CACHE_TYPE__LAST)
+		return NULL;
+
+	digest_len = hash_digest_size[algo];
+
+	h = lookup_htable(digest_cache, algo, type);
+	if (!h)
+		goto out;
+
+	key = digest_cache_hash_key(digest, h->num_slots);
+
+	hlist_for_each_entry(entry, &h->slots[key], hnext) {
+		if (!memcmp(entry->digest, digest, digest_len)) {
+			pr_debug("Cache hit at depth %d for file %pd, digest %s:%*phN of type %s in digest cache %s:%llu\n",
+				 search_depth, dentry_user,
+				 hash_algo_name[algo], digest_len, digest,
+				 digest_cache_types_str[type],
+				 digest_cache->path_str, digest_cache->serial);
+			return digest_cache;
+		}
+
+		search_depth++;
+	}
+out:
+	pr_debug("Cache miss for file %pd, digest %s:%*phN of type %s not in digest cache %s:%llu\n",
+		 dentry_user, hash_algo_name[algo], digest_len, digest,
+		 digest_cache_types_str[type], digest_cache->path_str,
+		 digest_cache->serial);
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(digest_cache_htable_lookup);
+
+/**
+ * digest_cache_lookup_digest_noretry - Search a digest in digest cache
+ * @file_user: File descriptor of the inode whose digest is looked up
+ * @digest_cache: Digest cache
+ * @digest: Digest to search
+ * @algo: Algorithm of the digest to search
+ * @type: Digest type
+ * @digest_cache_serial: Serial of the found digest cache (updated)
+ *
+ * This function calls digest_cache_htable_lookup(), to perform the
+ * digest lookup. If the latter returns a valid digest cache, this function
+ * updates the digest cache serial.
+ *
+ * Return: Zero if the digest is found, -ENOENT otherwise.
+ */
+int digest_cache_lookup_digest_noretry(struct file *file_user,
+				       struct digest_cache *digest_cache,
+				       const u8 *digest, enum hash_algo algo,
+				       enum digest_cache_types type,
+				       u64 *digest_cache_serial)
+{
+	struct digest_cache *found;
+
+	found = digest_cache_htable_lookup(file_user, digest_cache, digest,
+					   algo, type);
+	if (!found)
+		return -ENOENT;
+
+	*digest_cache_serial = found->serial;
+	return 0;
+}
+EXPORT_SYMBOL_GPL(digest_cache_lookup_digest_noretry);
+
+/**
+ * digest_cache_lookup_digest - Retrieve digest cache and search a digest
+ * @file_user: File descriptor of the inode whose digest is looked up
+ * @digest: Digest to search
+ * @algo: Algorithm of the digest to search
+ * @type: Digest type
+ *
+ * This function first calls digest_cache_get(), to retrieve the digest cache
+ * for the digest lookup.
+ *
+ * Then, it calls digest_cache_lookup_digest_noretry() to perform the digest
+ * lookup.
+ *
+ * Finally, this function releases the digest cache used for the lookup and
+ * returns to the caller.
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
+	struct digest_cache *digest_cache;
+	u64 found_serial;
+	int ret;
+
+	if (!S_ISREG(file_inode(file_user)->i_mode) ||
+	    digest_cache_managed_file(file_user))
+		return 0;
+
+	lockdep_assert_not_held(&file_inode(file_user)->i_rwsem);
+
+	digest_cache = digest_cache_get(file_user);
+	if (!digest_cache)
+		return 0;
+
+	ret = digest_cache_lookup_digest_noretry(file_user, digest_cache,
+						 digest, algo, type,
+						 &found_serial);
+	if (ret < 0)
+		found_serial = 0;
+
+	digest_cache_put(digest_cache);
+	return found_serial;
+}
+EXPORT_SYMBOL_GPL(digest_cache_lookup_digest);
+
+/**
+ * digest_cache_htable_free - Free the hash tables
+ * @digest_cache: Digest cache
+ *
+ * This function removes all digests from all hash tables in the digest cache,
+ * and frees the memory.
+ */
+void digest_cache_htable_free(struct digest_cache *digest_cache)
+{
+	struct digest_cache_htable *h, *h_tmp;
+	struct digest_cache_entry *p;
+	struct hlist_node *q;
+	u32 i;
+
+	list_for_each_entry_safe(h, h_tmp, &digest_cache->htables, next) {
+		for (i = 0; i < h->num_slots; i++) {
+			hlist_for_each_entry_safe(p, q, &h->slots[i], hnext) {
+				hlist_del(&p->hnext);
+				pr_debug("Removed digest %s:%*phN from digest cache %s:%llu\n",
+					 hash_algo_name[h->algo],
+					 hash_digest_size[h->algo], p->digest,
+					 digest_cache->path_str,
+					 digest_cache->serial);
+				kfree(p);
+			}
+		}
+
+		list_del(&h->next);
+		kvfree(h->slots);
+		kfree(h);
+	}
+}
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index e345c6d9edd0..89a241e88b6d 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -18,9 +18,43 @@
 #define INVALID_KEEP		1 /* Digest cache invalid (keep dig_owner). */
 #define INVALID_CLEAR		2 /* Digest cache invalid (clear dig_owner). */
 
+/**
+ * struct digest_cache_entry - Entry of a digest cache hash table
+ * @hnext: Pointer to the next element in the collision list
+ * @digest: Stored digest
+ *
+ * This structure represents an entry of a digest cache hash table, storing a
+ * digest.
+ */
+struct digest_cache_entry {
+	struct hlist_node hnext;
+	u8 digest[];
+};
+
+/**
+ * struct digest_cache_htable - Hash table
+ * @next: Next hash table in the linked list
+ * @slots: Hash table slots
+ * @num_slots: Number of slots
+ * @num_digests: Number of digests stored in the hash table
+ * @algo: Algorithm of the digests
+ * @type: Digest type
+ *
+ * This structure is a hash table storing digests of file data or metadata.
+ */
+struct digest_cache_htable {
+	struct list_head next;
+	struct hlist_head *slots;
+	u32 num_slots;
+	u64 num_digests;
+	enum hash_algo algo;
+	enum digest_cache_types type;
+};
+
 /**
  * struct digest_cache - Digest cache
  * @rcu: RCU head for freeing the digest cache after the grace period
+ * @htables: Hash tables (one per algorithm and digest type)
  * @ref_count: Number of references to the digest cache
  * @path_str: Path of the digest list the digest cache was created from
  * @serial: Serial number
@@ -31,6 +65,7 @@
  */
 struct digest_cache {
 	struct rcu_head rcu;
+	struct list_head htables;
 	refcount_t ref_count;
 	char *path_str;
 	u64 serial;
@@ -60,6 +95,7 @@ extern struct cred *digest_cache_cred;
 extern char *digest_cache_def_path_str;
 extern atomic64_t digest_cache_seq_num;
 extern struct rw_semaphore digest_cache_change_sem;
+extern const char * const digest_cache_types_str[DIGEST_CACHE_TYPE__LAST];
 
 /**
  * digest_cache_mark_inode - Get digest cache mark from inode
@@ -161,4 +197,7 @@ struct digest_cache *digest_cache_new(struct file *file_user);
 /* sysfs.c */
 int __init digest_cache_sysfs_init(void);
 
+/* htable.c */
+void digest_cache_htable_free(struct digest_cache *digest_cache);
+
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index f02049f45c32..f6251296b40c 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -109,6 +109,8 @@ static void digest_cache_free(struct digest_cache *digest_cache)
 	xa_cmpxchg(&digest_cache_serials, (unsigned long)digest_cache->serial,
 		   digest_cache, NULL, 0);
 
+	digest_cache_htable_free(digest_cache);
+
 	pr_debug("Freed digest cache %s:%llu\n", digest_cache->path_str,
 		 digest_cache->serial);
 	kfree(digest_cache->path_str);
@@ -149,6 +151,8 @@ static struct digest_cache *digest_cache_alloc_init(const char *path_str,
 	digest_cache->seq_num = seq_num;
 	digest_cache->flags = BIT(INIT_IN_PROGRESS);
 
+	INIT_LIST_HEAD(&digest_cache->htables);
+
 	ret = xa_insert(&digest_cache_serials,
 			(unsigned long)digest_cache->serial, digest_cache,
 			GFP_KERNEL);
@@ -502,6 +506,9 @@ static void _digest_cache_put(struct digest_cache *digest_cache,
 {
 	struct digest_cache *to_free;
 
+	/* Due to kvfree() of the hash tables. */
+	might_sleep();
+
 	to_free = _digest_cache_unref(digest_cache, caller, line);
 	if (!to_free)
 		return;
diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
index 0161298df18d..9d6faf3199e7 100644
--- a/include/linux/digest_cache.h
+++ b/include/linux/digest_cache.h
@@ -15,13 +15,47 @@
 
 struct digest_cache;
 
+/**
+ * enum digest_cache_types - Type of digest in a digest cache
+ * @DIGEST_CACHE_TYPE_CONTENT: Digest of the file content
+ * @DIGEST_CACHE_TYPE_FSVERITY: fsverity file digest
+ * @DIGEST_CACHE_TYPE__LAST: Last element
+ *
+ * This enumerator contains the type of digests stored in a digest cache.
+ */
+enum digest_cache_types {
+	DIGEST_CACHE_TYPE_CONTENT,
+	DIGEST_CACHE_TYPE_FSVERITY,
+	DIGEST_CACHE_TYPE__LAST
+};
+
 #ifdef CONFIG_INTEGRITY_DIGEST_CACHE
 /* Debug API */
 struct digest_cache *digest_cache_get(struct file *file_user);
 void digest_cache_put(struct digest_cache *digest_cache);
+int digest_cache_lookup_digest_noretry(struct file *file_user,
+				       struct digest_cache *digest_cache,
+				       const u8 *digest, enum hash_algo algo,
+				       enum digest_cache_types type,
+				       u64 *digest_cache_serial);
 
 /* Client API */
 bool digest_cache_managed_file(struct file *file);
+u64 digest_cache_lookup_digest(struct file *file_user, const u8 *digest,
+			       enum hash_algo algo,
+			       enum digest_cache_types type);
+
+/* Parser API */
+int digest_cache_htable_init(struct digest_cache *digest_cache,
+			     u64 num_digests, enum hash_algo algo,
+			     enum digest_cache_types type);
+int digest_cache_htable_add(struct digest_cache *digest_cache, const u8 *digest,
+			    enum hash_algo algo, enum digest_cache_types type);
+struct digest_cache *
+digest_cache_htable_lookup(struct file *file_user,
+			   struct digest_cache *digest_cache,
+			   const u8 *digest, enum hash_algo algo,
+			   enum digest_cache_types type);
 
 #else
 
@@ -34,10 +68,50 @@ static inline void digest_cache_put(struct digest_cache *digest_cache)
 {
 }
 
+static inline int
+digest_cache_lookup_digest_noretry(struct file *file_user,
+				   struct digest_cache *digest_cache,
+				   const u8 *digest, enum hash_algo algo,
+				   enum digest_cache_types type,
+				   u64 *digest_cache_serial)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline bool digest_cache_managed_file(struct file *file)
 {
 	return false;
 }
 
+static inline u64 digest_cache_lookup_digest(struct file *file_user,
+					     const u8 *digest,
+					     enum hash_algo algo,
+					     enum digest_cache_types type)
+{
+	return 0;
+}
+
+static inline int digest_cache_htable_init(struct digest_cache *digest_cache,
+					   u64 num_digests, enum hash_algo algo,
+					   enum digest_cache_types type)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int digest_cache_htable_add(struct digest_cache *digest_cache,
+					  const u8 *digest, enum hash_algo algo,
+					  enum digest_cache_types type)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline struct digest_cache *
+digest_cache_htable_lookup(struct file *file_user,
+			   struct digest_cache *digest_cache, const u8 *digest,
+			   enum hash_algo algo, enum digest_cache_types type)
+{
+	return NULL;
+}
+
 #endif /* CONFIG_INTEGRITY_DIGEST_CACHE */
 #endif /* _LINUX_DIGEST_CACHE_H */
-- 
2.43.0

