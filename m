Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655812;
	b=W8htUK888ioS3H8JB/3+Z+B0v7SoDostk7QibmrEPpTUHKuryYcCshWxaMoOjYP5Z6S/
	 lLJRbz89Kmp3h2aVRUCcU0IE6FZGw62K+ftHXwp2DwUVFlfVjwFxrDN7tS0IMnAoBU5N+
	 GbdJoLc9RIbvLH9K0J+GjsgErp9BQHHO2UCD8t0OoTBTm9eK82kObQDBHLMd7l96xpEX2
	 GIoWs0ZVpiPYL3pUBKwkiZIYs4WM9wDhdmxY99+e3G6KwEIeUpodxrws/qO3t1RL7DPcJ
	 AG0qVwKyAYab2IMvnJsesSe1gRcDqoNqFmlEF6hvsaLeDsosf65ajDdLjad5zzot3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655812;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=rzmdpnUvBfMzoPu6u8v2s0WimTYhzdvchrDUOFdttGY=;
	b=3a6/m6q0Do851xD3uKkjDTBlX3qvoICofz3gPePUsj8EWwNVAvjNT39SRyEW8WtmImO3
	 uXryZVFSR9QKEckcauHhgzS5BUjbxLtwMkHICYSMfhZmSwNlAiM8OENKQOskN3bZTNjWC
	 kJ4N0kFeB9ykfJwfxfMksXESAOAY9Bwn3ZIC6dPiFwCaHDskat6N/8dM/E942yc8+Rd1Y
	 wR/KcD+rLBVldwX81P7X4TosRxxYHdHlnq+0IOjwn2wY1niLylH/2QqhdNp2aQWClos1G
	 o5OP+kwkw+ReAmvSXfQjs7lU7jqzks1x09hSgbSKpFq+t40mR0Pgyq9ebvRa2r8OEaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AB9606A6A2;
	Mon,  7 Dec 2026 15:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AB9606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jjlh31yC3zpTqJ;
	Mon,  7 Dec 2026 23:02:27 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id 322D1404A2;
	Mon,  7 Dec 2026 23:03:27 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0DGZWWRyhZrzwcDAA--.2506S3;
	Mon, 07 Dec 2026 16:03:26 +0100 (CET)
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
Subject: [PATCH v7 14/20] digest_cache: Optimize digest lookup for directory digest caches
Date: Mon,  7 Dec 2026 15:53:16 +0100
Message-ID: <20261207145329.405000-12-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:2hC2B0DGZWWRyhZrzwcDAA--.2506S3
X-Coremail-Antispam: 1UD129KBjvAXoW3CF4fArWrJF48Cw45GF4Durg_yoW8ArW8Co
	ZYyF4UAw18WFyUAF4DuFn7Aa45W34Fqw4xAr4kJFZ8Xa18XrWUA3ZrGF1DJFy3Jr18GrZ7
	Aw1xJws8JFW8tr97n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftc8gABsK

From: Roberto Sassu <roberto.sassu@huawei.com>

Linearly searching a digest in each digest cache pinned in the directory
digest cache can be time consuming. In the worst case, it would be
necessary to search in all digest caches before finding the digests.

To mitigate such problem, introduce a new hash table for directory digest
cache (dir_slots member of digest_cache), and fill it with the new
digest_cache_entry_dir structures, containing the directory entry digest
cache pointer, and indexed by the digest similarly to the file digest
caches counterparts. The number of hash table slots can be defined in the
kernel configuration with CONFIG_DIGEST_CACHE_DIR_SLOTS.

Introduce the digest_cache_dir_htable_init/add/lookup/free() helpers, to
respectively initialize the directory digest cache hash table, add, lookup
and free the digests and the hash table itself. Concurrent adds are
protected with the digest cache spin lock, lookup is under RCU.

Call digest_cache_dir_htable_add() in digest_cache_dir_entry_create() after
pinning a directory entry digest cache, to index its digests in the
directory digest cache, and store under the directory digest cache spinlock
the current number of indexed directory entries in the directory entry
itself. Set the number to INT_MAX on error, to force doing a digest lookup
in the file digest cache.

Incrementing dir_entries_added with release and reading it with acquire
ensures that a lookup that observes the counter also observes all the
digests added before it.

Call digest_cache_dir_htable_lookup() in digest_cache_dir_lookup_digest()
after having checked for the directory digest cache mismatch, and having
acquired the current number of added directory entries digest caches in the
directory digest cache hash table.

If digest_cache_dir_htable_lookup() does not return a digest cache and the
current number of directory entries is equal to the total number of
entries (stored in the new dir_num_entries member of the digest cache,
capped to INT_MAX - 1 and populated during the digest cache
initialization), return from digest_cache_dir_lookup_digest() since there
are no more directory entries to search.

Otherwise, when scanning the linked list of directory entries, obtain under
the directory digest cache spinlock the number of directory entries added
to them after pinning the digest cache and indexing the file digest cache
digests, and skip the directory entries with value lower and equal than the
value obtained from the directory digest cache before the optimized lookup
(because the digest of those entries was already searched).

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Kconfig    |  17 +++++
 fs/digest_cache/dir.c      |  69 ++++++++++++++++++--
 fs/digest_cache/htable.c   | 126 +++++++++++++++++++++++++++++++++++++
 fs/digest_cache/internal.h |  30 +++++++++
 fs/digest_cache/main.c     |   1 +
 5 files changed, 237 insertions(+), 6 deletions(-)

diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
index 9fb9781a55ea..c044582e6479 100644
--- a/fs/digest_cache/Kconfig
+++ b/fs/digest_cache/Kconfig
@@ -50,3 +50,20 @@ config DIGEST_CACHE_TLV_PARSER
 
 	  The format is flexible enough to introduce more fields without
 	  changing the TLV parser itself.
+
+config DIGEST_CACHE_DIR_SLOTS
+	int "Number of hash table slots in a directory digest cache"
+	range 1 65536
+	default 16384
+	help
+	  Specify the number of hash table slots in the directory digest cache
+	  hash table. This hash table indexes the directory entries digest
+	  caches by the digests they hold.
+
+	  Values above 65536 are not in range, since the number of possible
+	  slots derives from the first two bytes of the digest (set in
+	  HASH_KEY_BYTES).
+
+	  The default of 16384 gives about 4 candidate digest caches per slot
+	  with 65536 digests across the directory entries. Larger values trade
+	  memory (8 bytes per slot) for shorter lookups.
diff --git a/fs/digest_cache/dir.c b/fs/digest_cache/dir.c
index 05c9ccf80902..a6ccc6b1a03a 100644
--- a/fs/digest_cache/dir.c
+++ b/fs/digest_cache/dir.c
@@ -51,6 +51,11 @@ static bool digest_cache_dir_iter(struct dir_context *__ctx, const char *name,
 	if (d_type != DT_REG)
 		return true;
 
+	if (ctx->digest_cache->dir_num_entries == INT_MAX - 1) {
+		ctx->ret = -E2BIG;
+		return false;
+	}
+
 	new_entry = kmalloc(struct_size(new_entry, name, namelen + 1),
 			    GFP_KERNEL);
 	if (!new_entry) {
@@ -62,6 +67,8 @@ static bool digest_cache_dir_iter(struct dir_context *__ctx, const char *name,
 	new_entry->name[namelen] = '\0';
 	new_entry->seq_num = UINT_MAX;
 	new_entry->digest_cache = NULL;
+	new_entry->cur_entries_added = 0;
+	ctx->digest_cache->dir_num_entries++;
 
 	if (new_entry->name[0] < '0' || new_entry->name[0] > '9')
 		goto out;
@@ -114,6 +121,10 @@ int digest_cache_dir_add_entries(struct path *digest_list_path,
 	};
 	int ret;
 
+	ret = digest_cache_dir_htable_init(digest_cache);
+	if (ret < 0)
+		return ret;
+
 	dir_file = kernel_file_open(digest_list_path, O_RDONLY,
 				    digest_cache_cred);
 	if (IS_ERR(dir_file)) {
@@ -148,7 +159,17 @@ int digest_cache_dir_add_entries(struct path *digest_list_path,
  * digest cache. If pinning fails, it releases the reference returned by
  * digest_cache_create().
  *
- * Return: The directory entry digest cache pointer on success, NULL otherwise.
+ * Then, after pinning, this function calls digest_cache_dir_htable_add() to
+ * associate the file digest cache digests to the respective file digest caches
+ * in the directory digest cache hash table.
+ *
+ * Finally, it increases the number of directory entries added and stores the
+ * number in the directory entry under the directory digest cache spinlock.
+ * Incrementing the number of directory entries for which the digests were
+ * indexed is done with release, to ensure that digest_cache_dir_lookup_digest()
+ * sees the updated value before lookup.
+ *
+ * Return: A digest cache pointer on success, NULL otherwise.
  */
 static struct digest_cache *
 digest_cache_dir_entry_create(struct file *file_user,
@@ -157,6 +178,8 @@ digest_cache_dir_entry_create(struct file *file_user,
 			      struct digest_cache_dir_entry *dir_entry)
 {
 	struct digest_cache *cache, *entry_cache;
+	unsigned int cur_added = INT_MAX;
+	int ret;
 
 	cache = digest_cache_create(file_user, dir_path, dir_cache->path_str,
 				    dir_entry->name, dir_cache->seq_num);
@@ -177,6 +200,17 @@ digest_cache_dir_entry_create(struct file *file_user,
 		return entry_cache;
 	}
 
+	ret = digest_cache_dir_htable_add(dir_cache, cache);
+
+	spin_lock(&dir_cache->lock);
+	if (!ret)
+		/* Pairs with atomic_read_acquire() in dir lookup digest. */
+		cur_added =
+		  atomic_inc_return_release(&dir_cache->dir_entries_added);
+
+	dir_entry->cur_entries_added = cur_added;
+	spin_unlock(&dir_cache->lock);
+
 	return cache;
 }
 
@@ -192,10 +226,16 @@ digest_cache_dir_entry_create(struct file *file_user,
  * (to get the path structure for looking up the directory entries) and checks
  * that the one passed to this function and the one obtained are the same.
  *
- * Then, it iterates over the linked list created by
- * digest_cache_dir_add_entries(), obtains the digest cache of the
- * others with digest_cache_dir_entry_create() if necessary, and searches the
- * digest in them.
+ * Then, this function calls digest_cache_dir_htable_lookup() to find the
+ * directory entry digest cache from the digest, by using the directory digest
+ * cache hash table first.
+ *
+ * If the digest is not found, and not all directory entries digest caches were
+ * in the directory hash table before the lookup, it iterates over the linked
+ * list created by digest_cache_dir_add_entries(), skips the directory entries
+ * whose number of added directory entries is lower or equal than the value read
+ * before the directory lookup, and searches the digest in the remaining
+ * directory entries digest caches.
  *
  * Return: A digest cache pointer if the digest is found, NULL if not, the
  *         -EAGAIN error pointer if the dir digest cache changed since get.
@@ -207,6 +247,7 @@ digest_cache_dir_lookup_digest(struct file *file_user,
 			       enum digest_cache_types type)
 {
 	struct digest_cache *dir_cache, *cache, *found = NULL;
+	unsigned int cur_added, cur_entries_added;
 	struct digest_cache_dir_entry *dir_entry;
 	struct path dir_path;
 	int ret;
@@ -237,8 +278,22 @@ digest_cache_dir_lookup_digest(struct file *file_user,
 		return found;
 	}
 
+	/* Pairs with atomic_inc_return_release() in dir entry create. */
+	cur_added = atomic_read_acquire(&digest_cache->dir_entries_added);
+
+	found = digest_cache_dir_htable_lookup(file_user, digest_cache, digest,
+					       algo, type);
+	if (found || cur_added == digest_cache->dir_num_entries)
+		goto out;
+
 	list_for_each_entry(dir_entry, &digest_cache->dir_entries, list) {
 		spin_lock(&dir_cache->lock);
+		cur_entries_added = dir_entry->cur_entries_added;
+		if (cur_entries_added && cur_entries_added <= cur_added) {
+			spin_unlock(&dir_cache->lock);
+			continue;
+		}
+
 		cache = dir_entry->digest_cache;
 		spin_unlock(&dir_cache->lock);
 
@@ -256,7 +311,7 @@ digest_cache_dir_lookup_digest(struct file *file_user,
 		if (found)
 			break;
 	}
-
+out:
 	digest_cache_put(dir_cache);
 	path_put(&dir_path);
 	return found;
@@ -280,4 +335,6 @@ void digest_cache_dir_free(struct digest_cache *digest_cache)
 		list_del(&p->list);
 		kfree(p);
 	}
+
+	digest_cache_dir_htable_free(digest_cache);
 }
diff --git a/fs/digest_cache/htable.c b/fs/digest_cache/htable.c
index 7c011cf6fe11..60ac5f21e97f 100644
--- a/fs/digest_cache/htable.c
+++ b/fs/digest_cache/htable.c
@@ -382,3 +382,129 @@ void digest_cache_htable_free(struct digest_cache *digest_cache)
 		kfree(h);
 	}
 }
+
+/**
+ * digest_cache_dir_htable_init - Initialize the dir digest cache hash table
+ * @dir_cache: Directory digest cache
+ *
+ * This function initializes the directory digest cache hash table from the
+ * pre-defined number of slots.
+ *
+ * Return: Zero on success, -ENOMEM on failure.
+ */
+int digest_cache_dir_htable_init(struct digest_cache *dir_cache)
+{
+	dir_cache->dir_slots = kvcalloc(CONFIG_DIGEST_CACHE_DIR_SLOTS,
+					sizeof(*dir_cache->dir_slots),
+					GFP_KERNEL);
+	if (!dir_cache->dir_slots)
+		return -ENOMEM;
+
+	return 0;
+}
+
+/**
+ * digest_cache_dir_htable_add - Add dir entry digest caches to dir htable
+ * @dir_cache: Directory digest cache
+ * @file_cache: Directory entry digest cache
+ *
+ * This function adds the directory entries digest cache keyed by their digests
+ * in the directory digest cache hash table.
+ *
+ * It takes the digest cache spinlock to protect against concurrent hash table
+ * additions.
+ *
+ * Return: Zero on success, -ENOMEM on failure.
+ */
+int digest_cache_dir_htable_add(struct digest_cache *dir_cache,
+				struct digest_cache *file_cache)
+{
+	struct digest_cache_entry_dir *entry_dir;
+	struct digest_cache_entry *entry;
+	struct digest_cache_htable *h;
+	unsigned int key;
+	u32 i;
+
+	list_for_each_entry(h, &file_cache->htables, next) {
+		for (i = 0; i < h->num_slots; i++) {
+			hlist_for_each_entry(entry, &h->slots[i], hnext) {
+				entry_dir = kmalloc_obj(*entry_dir, GFP_KERNEL);
+				if (!entry_dir)
+					return -ENOMEM;
+
+				entry_dir->cache = file_cache;
+
+				key = digest_cache_hash_key(entry->digest,
+						CONFIG_DIGEST_CACHE_DIR_SLOTS);
+				spin_lock(&dir_cache->lock);
+				hlist_add_head_rcu(&entry_dir->hnext,
+						   &dir_cache->dir_slots[key]);
+				spin_unlock(&dir_cache->lock);
+			}
+		}
+	}
+
+	return 0;
+}
+
+/**
+ * digest_cache_dir_htable_lookup - Lookup digest by dir digest cache hash table
+ * @file_user: File descriptor of the file whose digest is looked up
+ * @dir_cache: Dir digest cache
+ * @digest: Digest to search
+ * @algo: Algorithm of the digest to search
+ * @type: Digest type
+ *
+ * This function retrieves under RCU read lock the directory entries digest
+ * caches indexed by the passed digests, and then searches the digests in them.
+ *
+ * Return: A file digest cache if the digest is found, NULL if not.
+ */
+struct digest_cache *
+digest_cache_dir_htable_lookup(struct file *file_user,
+			       struct digest_cache *dir_cache, const u8 *digest,
+			       enum hash_algo algo,
+			       enum digest_cache_types type)
+{
+	struct digest_cache_entry_dir *entry_dir;
+	struct digest_cache *found = NULL;
+	unsigned int key;
+
+	key = digest_cache_hash_key(digest, CONFIG_DIGEST_CACHE_DIR_SLOTS);
+
+	rcu_read_lock();
+	hlist_for_each_entry_rcu(entry_dir, &dir_cache->dir_slots[key], hnext) {
+		found = digest_cache_htable_lookup(file_user, entry_dir->cache,
+						   digest, algo, type);
+		if (found)
+			break;
+	}
+	rcu_read_unlock();
+	return found;
+}
+
+/**
+ * digest_cache_dir_htable_free - Free the directory digest cache hash table
+ * @dir_cache: Dir digest cache
+ *
+ * Free the directory digest cache hash table and the slots.
+ */
+void digest_cache_dir_htable_free(struct digest_cache *dir_cache)
+{
+	struct digest_cache_entry_dir *entry_dir;
+	struct hlist_node *q;
+	unsigned int i;
+
+	if (!dir_cache->dir_slots)
+		return;
+
+	for (i = 0; i < CONFIG_DIGEST_CACHE_DIR_SLOTS; i++) {
+		hlist_for_each_entry_safe(entry_dir, q,
+					  &dir_cache->dir_slots[i], hnext) {
+			hlist_del(&entry_dir->hnext);
+			kfree(entry_dir);
+		}
+	}
+
+	kvfree(dir_cache->dir_slots);
+}
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index 0ca5ae99bdd1..3b46e8c47bac 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -22,6 +22,19 @@
 #define INVALID_CLEAR		2 /* Digest cache invalid (clear dig_owner). */
 #define IS_DIR			3 /* Digest cache created from dir. */
 
+/**
+ * struct digest_cache_entry_dir - Entry of a directory digest cache hash table
+ * @hnext: Pointer to the next element in the collision list
+ * @cache: File digest cache containing the digest
+ *
+ * This structure represents an entry of a directory digest cache hash table,
+ * storing the file digest cache containing the digest used as index.
+ */
+struct digest_cache_entry_dir {
+	struct hlist_node hnext;
+	struct digest_cache *cache;
+};
+
 /**
  * struct digest_cache_readdir_cb - Structure to store information for dir iter
  * @ctx: Context structure
@@ -41,6 +54,7 @@ struct digest_cache_readdir_cb {
  * struct digest_cache_dir_entry - Directory entry
  * @list: Linked list of directory entries
  * @digest_cache: Digest cache associated to the directory entry
+ * @cur_entries_added: Current num of dir entry caches added to dir hash table
  * @seq_num: Sequence number of the directory entry from file name
  * @name: File name of the directory entry
  *
@@ -50,6 +64,7 @@ struct digest_cache_readdir_cb {
 struct digest_cache_dir_entry {
 	struct list_head list;
 	struct digest_cache *digest_cache;
+	unsigned int cur_entries_added;
 	unsigned int seq_num;
 	char name[];
 };
@@ -126,6 +141,9 @@ struct digest_cache_htable {
  * @rcu: RCU head for freeing the digest cache after the grace period
  * @htables: Hash tables (one per algorithm and digest type)
  * @dir_entries: List of files in a directory and the digest cache
+ * @dir_slots: Directory digest cache hash table
+ * @dir_num_entries: Num of dir entries
+ * @dir_entries_added: Num of dir entries whose digests were added to dir htable
  * @ref_count: Number of references to the digest cache
  * @path_str: Path of the digest list the digest cache was created from
  * @serial: Serial number
@@ -140,6 +158,9 @@ struct digest_cache {
 	struct rcu_head rcu;
 	struct list_head htables;
 	struct list_head dir_entries;
+	struct hlist_head *dir_slots;
+	unsigned int dir_num_entries;
+	atomic_t dir_entries_added;
 	refcount_t ref_count;
 	char *path_str;
 	u64 serial;
@@ -275,6 +296,15 @@ int __init digest_cache_sysfs_init(void);
 
 /* htable.c */
 void digest_cache_htable_free(struct digest_cache *digest_cache);
+int digest_cache_dir_htable_init(struct digest_cache *dir_cache);
+int digest_cache_dir_htable_add(struct digest_cache *dir_cache,
+				struct digest_cache *file_cache);
+struct digest_cache *
+digest_cache_dir_htable_lookup(struct file *file_user,
+			       struct digest_cache *dir_cache, const u8 *digest,
+			       enum hash_algo algo,
+			       enum digest_cache_types type);
+void digest_cache_dir_htable_free(struct digest_cache *dir_cache);
 
 /* parsers.c */
 int digest_cache_parse_digest_list(struct digest_cache *digest_cache,
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index f04de627e800..bb5a5186bd2f 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -200,6 +200,7 @@ static struct digest_cache *digest_cache_alloc_init(const char *path_str,
 	INIT_LIST_HEAD(&digest_cache->verif_data);
 	INIT_LIST_HEAD(&digest_cache->dir_entries);
 	spin_lock_init(&digest_cache->lock);
+	atomic_set(&digest_cache->dir_entries_added, 0);
 
 	ret = xa_insert(&digest_cache_serials,
 			(unsigned long)digest_cache->serial, digest_cache,
-- 
2.43.0

