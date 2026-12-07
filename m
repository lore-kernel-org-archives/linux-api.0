Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655390;
	b=3SxvD7tqBREGoqD+XFsmC9+y3s8ktVQIrTZ1+zfu2UGsOfGgxCwGaik3UJh/kUSAjw8u
	 thDgzAnVttqJEUPQwxi7KX66zgPac92/7qPwN+zJKBIUVS3XK0OAUQ7J3O7LKS+1yS53N
	 dMGKr1iyGZLreiXqF7B9t4eXRKlIjj8oLJ6X+tQLmhH4fPYpFoprTg+YNCm1UWBPvMkPQ
	 4GE0fJFrEH9f9Wq3JjQJb+lkIzVKcEL+ZB5rckXEsP45PsaJZVTCHMZUYXjzz0NRUjxAM
	 6799rVcz5vwz3RNcRsqVB4GwisuadCCyKQGeWdb/EOrTdLxSakCvX5QeL8hoSh716MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655390;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=9MMC1LQmsFJRsBK6yqIabgqG+G6UnpNV7YVkkXSZ+aQ=;
	b=Wkemjw4rrcmlNH1lPJSkN1bb45mGT7yvTPvzsSJLclp+CT6YUYqWSAwOrCObMLyruxOA
	 LvxbFMGwX981BUvDgf1VaBzLu6dECCt5FDPppXcmd+fr1mWphXPo3XlWWPx4if3NLbROh
	 WYRKICovUsPrBwVEEJKvLGIS130Rt0FFOdt/XQTQr9/OYHnlC/U3LYJPRe74btqlJMcnA
	 ViCeqLxntCx8Sk3o8wqYNpL5vZvzHuSsr0+LjCpk4towXX+EDzyW9C/YOSVF+/vw+FqWj
	 Q9/J0k/uWcCQ4Qob2dH/ZUyexObTg/Sw0wAFXcfvlDmF/w56QN3Tnlo9GXEXJSTcVMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC70606A6AE;
	Mon,  7 Dec 2026 14:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC70606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jjlWf30sdzpTtx;
	Mon,  7 Dec 2026 22:55:10 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 50F2C4055C;
	Mon,  7 Dec 2026 22:56:10 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0BmE9_cyBZrF9sCAA--.4487S3;
	Mon, 07 Dec 2026 15:56:09 +0100 (CET)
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
Subject: [PATCH v7 06/20] digest_cache: Initialize digest caches
Date: Mon,  7 Dec 2026 15:53:08 +0100
Message-ID: <20261207145329.405000-4-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:nRC2B0BmE9_cyBZrF9sCAA--.4487S3
X-Coremail-Antispam: 1UD129KBjvJXoW3Gr4DAr1rAw17tryxurWDXFb_yoW3Aw1Dp3
	9Fkw1UtrsYvr1fCw17Aa1Iyr4Fvr93tF47Jw4DX34ayr4rZr1Fv3W0kw15ZryUJr48ua17
	tr4UKw1UuryUXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPSb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26rWY6Fy7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWrXVW8Jr
	1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_GcCE3sUvcSsGvfC2KfnxnUUI43ZEXa7I
	UnwL05UUUUU==
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAGDWsWKetchQAAsv

From: Roberto Sassu <roberto.sassu@huawei.com>

Introduce digest_cache_init_wait_check() to initialize a digest cache in
digest_cache_create(). It takes as parameters the file descriptor of the
file for which the digest cache will be used, the digest list path
structure, the digest cache to initialize and whether or not the function
should initialize the digest cache or wait for its initialization. The last
parameter is true if the caller was the one which allocated dig_owner.

If the init parameter is true, digest_cache_init_wait_check() clears the
INIT_IN_PROGRESS bit in the digest cache flags and wakes up the waiters. In
a subsequent patch, it also calls digest_cache_init() to effectively
initialize the digest cache.

If the init parameter is false, the function waits until the process doing
the initialization clears the INIT_IN_PROGRESS bit in the digest cache
flags.

Finally, digest_cache_init_wait_check() checks if the INVALID_KEEP or
INVALID_CLEAR flags are set. The first causes dig_owner to be kept in the
inode mark (e.g. due to parsing error, because another attempt would not
change the situation). The second causes dig_owner to be replaced because
the error was transient (e.g. inaccessible digest list, out of memory).

If those flags are set, digest_cache_init_wait_check() releases the digest
cache reference and returns NULL to the caller. Otherwise, it returns the
passed digest cache pointer. If INVALID_CLEAR is set, dig_owner is also
replaced at the next digest_cache_create() call.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/internal.h |  7 ++++
 fs/digest_cache/main.c     | 68 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 74 insertions(+), 1 deletion(-)

diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index 90761c329584..68616dafecaa 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -13,6 +13,11 @@
 #include <linux/fsnotify_backend.h>
 #include <linux/digest_cache.h>
 
+/* Digest cache bits in flags. */
+#define INIT_IN_PROGRESS	0 /* Digest cache being initialized. */
+#define INVALID_KEEP		1 /* Digest cache invalid (keep dig_owner). */
+#define INVALID_CLEAR		2 /* Digest cache invalid (clear dig_owner). */
+
 /**
  * struct digest_cache - Digest cache
  * @rcu: RCU head for freeing the digest cache after the grace period
@@ -20,6 +25,7 @@
  * @path_str: Path of the digest list the digest cache was created from
  * @serial: Serial number
  * @seq_num: Sequence number for global changes
+ * @flags: Control flags
  *
  * This structure represents a cache of digests extracted from a digest list.
  */
@@ -29,6 +35,7 @@ struct digest_cache {
 	char *path_str;
 	u64 serial;
 	u64 seq_num;
+	unsigned long flags;
 };
 
 /**
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index 73e2762fb677..5820019de641 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -147,6 +147,7 @@ static struct digest_cache *digest_cache_alloc_init(const char *path_str,
 	refcount_set(&digest_cache->ref_count, 1);
 	digest_cache->serial = atomic64_inc_return(&digest_cache_next_serial);
 	digest_cache->seq_num = seq_num;
+	digest_cache->flags = BIT(INIT_IN_PROGRESS);
 
 	ret = xa_insert(&digest_cache_serials,
 			(unsigned long)digest_cache->serial, digest_cache,
@@ -164,6 +165,57 @@ static struct digest_cache *digest_cache_alloc_init(const char *path_str,
 	return digest_cache;
 }
 
+/**
+ * digest_cache_init_wait_check - Init or wait for digest cache initialization
+ * @file_user: File descriptor of the inode the digest cache will be used for
+ * @digest_list_path: Path structure of the digest list
+ * @digest_cache: Digest cache being created
+ * @init: Whether the digest cache should be initialized
+ *
+ * If the @init parameter is true, this function clears the INIT_IN_PROGRESS bit
+ * in the digest cache flags and wakes up the waiters. Otherwise, it waits for
+ * the INIT_IN_PROGRESS bit to be cleared. Finally, it checks if the initialized
+ * digest cache has the INVALID_KEEP or INVALID_CLEAR bits set, and releases the
+ * digest cache and returns NULL to the caller if they were.
+ *
+ * Return: The passed digest cache if valid, NULL otherwise.
+ */
+static struct digest_cache *
+digest_cache_init_wait_check(struct file *file_user,
+			     struct path *digest_list_path,
+			     struct digest_cache *digest_cache, bool init)
+{
+	if (!digest_cache)
+		return NULL;
+
+	if (!init) {
+		pr_debug("Digest cache %s:%llu, waiting for initialization\n",
+			 digest_cache->path_str, digest_cache->serial);
+		/* Pairs with clear_and_wake_up_bit() in the initializer. */
+		if (wait_on_bit(&digest_cache->flags, INIT_IN_PROGRESS,
+				TASK_KILLABLE)) {
+			digest_cache_put(digest_cache);
+			return NULL;
+		}
+		goto out;
+	}
+
+	/* Notify initialization complete. */
+	clear_and_wake_up_bit(INIT_IN_PROGRESS, &digest_cache->flags);
+	pr_debug("Digest cache %s:%llu, initialization completed\n",
+		 digest_cache->path_str, digest_cache->serial);
+out:
+	if (test_bit(INVALID_KEEP, &digest_cache->flags) ||
+	    test_bit(INVALID_CLEAR, &digest_cache->flags)) {
+		pr_debug("Digest cache %s:%llu is invalid, don't return it\n",
+			 digest_cache->path_str, digest_cache->serial);
+		digest_cache_put(digest_cache);
+		return NULL;
+	}
+
+	return digest_cache;
+}
+
 /**
  * digest_cache_get_path - Retrieve the digest list path
  * @file_user: File descriptor of the inode the digest cache will be used for
@@ -309,7 +361,8 @@ static void digest_cache_end_query(struct digest_cache_mark *dig_mark_user)
  * than zero. If either the request inode or the digest list inode check fails,
  * this function returns NULL.
  *
- * If the previous checks succeeded and dig_owner is NULL in the inode mark,
+ * After the checks, if dig_owner exists and has the INVALID_CLEAR flag set,
+ * this function releases and clears it. If dig_owner is NULL in the inode mark,
  * this function creates a new digest cache with reference count set to 1, sets
  * it to dig_owner (consumes the reference) and consequently increments again
  * the digest cache reference count for the reference returned to the caller.
@@ -331,6 +384,7 @@ struct digest_cache *digest_cache_create(struct file *file_user,
 	struct digest_cache_mark *dig_mark_user = NULL, *dig_mark;
 	struct path digest_list_path;
 	struct inode *inode;
+	bool init = false;
 	int ret;
 
 	ret = digest_cache_get_path(file_user, base_path, base_path_str,
@@ -353,6 +407,12 @@ struct digest_cache *digest_cache_create(struct file *file_user,
 	if (dig_mark->num_requests)
 		goto out_unlock;
 
+	if (dig_mark->dig_owner &&
+	    test_bit(INVALID_CLEAR, &dig_mark->dig_owner->flags)) {
+		digest_cache_put(dig_mark->dig_owner);
+		WRITE_ONCE(dig_mark->dig_owner, NULL);
+	}
+
 	if (!dig_mark->dig_owner) {
 		/* Ref. count is already 1 for dig_owner. */
 		new_cache = digest_cache_alloc_init(base_path_str, filename,
@@ -362,6 +422,7 @@ struct digest_cache *digest_cache_create(struct file *file_user,
 
 		/* For quick check of the pointer, without taking dig_mutex. */
 		WRITE_ONCE(dig_mark->dig_owner, new_cache);
+		init = true;
 	}
 
 	/* Increment ref. count for reference returned to the caller. */
@@ -370,6 +431,11 @@ struct digest_cache *digest_cache_create(struct file *file_user,
 	mutex_unlock(&dig_mark->dig_mutex);
 out_mark:
 	digest_cache_put_mark(dig_mark);
+
+	/* Release the path after digest cache initialization is complete. */
+	digest_cache = digest_cache_init_wait_check(file_user,
+						    &digest_list_path,
+						    digest_cache, init);
 out:
 	digest_cache_end_query(dig_mark_user);
 	path_put(&digest_list_path);
-- 
2.43.0

