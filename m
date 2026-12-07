Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655704;
	b=XuyQTAMWQEDYAcFMBUAgic0oaoV1xmeNHIA0IETmgMl7g4sSWVT9Y+uFF9iY7doVyZFL
	 jSzYoWPcdwyGNzTYYa+9D7fblKzw2zTVHpCQbKPEZS6SJ5xVayKkC3wTdR9bKXa06Gvlo
	 RehNkcVRJp9w/tWChDSDOJXL66Zf2i/y443daKJPq7khrWPmui7ZMHDdoS04lKYpP97Jp
	 LP56R+zY7SmQqkn65j9XLzI9Zqi0lSUaCmt2eDeJr93FNB4JE/Mw+Qx1iYg8gGpiF70H9
	 CkdjZSKnTHG/rRLNQr/TFM1srjmoV2JVcYUvS6gdfE/nK20PoGPSqzgHjQcNTU5Uxnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655704;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OzNZp0sw4I3ZfyzTmsrjMxB0DnN6+8ivg946YzbsqZo=;
	b=mAkDRMyRIT2+GaJF+fJ+eaIUrt18V7RNZrOTnixsB497aST6ad1WiOvOrABPtDmctgpm
	 YA5p1Bgko2igCDj46rpE4iOjx4BRZA/TRcYlf7QYWc7sEPY9+bsAMz34B2cy89fzZFhtB
	 d+DZTnl8Yvu+v6zW6sjx0iOa/NE++zLDIbEWSsMvGWdYkzxr+Ks/N377ROauiF+sxQOiG
	 o8MlZpH5DSXl9Gb/o2ui9+0xlnhbX6kwr1jLH1kVUkhz7v0sJ19RwLLqBFnglz1p5DPAn
	 C5l5YMUzJvpyirL8azdstG8uLmwYbIl1H4wKAy0cDAzsmRk+FBya7yppnNu1vidTRyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCCF606A6AC;
	Mon,  7 Dec 2026 15:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCCF606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jjldy68KbzpTZK;
	Mon,  7 Dec 2026 23:00:38 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id BF80540559;
	Mon,  7 Dec 2026 23:01:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0CWj94lyhZrNd0CAA--.2284S3;
	Mon, 07 Dec 2026 16:01:38 +0100 (CET)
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
Subject: [PATCH v7 12/20] digest_cache: Add management of verification data
Date: Mon,  7 Dec 2026 15:53:14 +0100
Message-ID: <20261207145329.405000-10-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:nRC2B0CWj94lyhZrNd0CAA--.2284S3
X-Coremail-Antispam: 1UD129KBjvAXoWfGr15XFW5GFyDuF4xZr1kZrb_yoW8Jw43Ko
	Z0kay2yw48WFyUur4DAF17AayUWw1Sgw1xAr1kGFWUZFyxJ34UJayDGFsxJFW3Wr1rGrZ7
	Aw18AwsrJFWUtr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftc2gAAsj

From: Roberto Sassu <roberto.sassu@huawei.com>

The Integrity Digest Cache can support its users in their decisions of
granting access to file data and metadata.

However, the information alone about whether a digest was found in a digest
cache might not be sufficient, because for example the users wouldn't know
about the integrity of the digest list digests were extracted from. The
users might want to consider such information before making their
decisions.

Introduce digest_cache_verif_set() to the Client API, to let the chosen
Integrity Providers evaluate the digest list being used to create a digest
cache at the time the Integrity Digest Cache opens it. The Integrity
Providers can find that a digest list is being opened from the file type
(READING_DIGEST_LIST) passed to the security hooks.

digest_cache_verif_set() receives as argument the digest list file
descriptor opened by the Integrity Digest Cache, and retrieves the digest
cache the verification data should be attached to by calling
digest_cache_from_file().

digest_cache_verif_set() then calls digest_cache_verif_add(), which
searches if verification data were already provided for the verifier ID
also passed as argument and, if not present, proceeds adding a copy of the
supplied verification data to the digest cache.

Multiple providers are supported, in the event there are multiple
integrity security modules active. Each provider should also provide a
unique verifier ID as an argument to digest_cache_verif_set(), so that
verification data can be distinguished. Concurrent accesses to the
verification data are protected by the new spinlock lock added to the
digest cache (verification data can be added from a non-sleepable context,
such as a kprobe handler).

Also introduce digest_cache_verif_read() to the Client API, to read the
verification data with the passed verifier ID.

Finally, introduce digest_cache_verif_free() to the internal API, to free
all the verification data when the digest cache is freed.

Only file-based digest caches are expected to have verification data
attached, since verification data most likely come from the verification
of the content of the digest list file.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Makefile     |   3 +-
 fs/digest_cache/internal.h   |  24 ++++
 fs/digest_cache/main.c       |   3 +
 fs/digest_cache/verif.c      | 210 +++++++++++++++++++++++++++++++++++
 include/linux/digest_cache.h |  18 +++
 5 files changed, 257 insertions(+), 1 deletion(-)
 create mode 100644 fs/digest_cache/verif.c

diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index a5b1d3085f55..4b78931e2cba 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -5,4 +5,5 @@
 obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
 obj-$(CONFIG_DIGEST_CACHE_TLV_PARSER) += parsers/tlv.o
 
-digest_cache-y := main.o new.o sysfs.o htable.o parsers.o populate.o modsig.o
+digest_cache-y := main.o new.o sysfs.o htable.o parsers.o populate.o modsig.o \
+		  verif.o
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index d72d47bb88a7..e44eff99fcd4 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -19,6 +19,23 @@
 #define INVALID_KEEP		1 /* Digest cache invalid (keep dig_owner). */
 #define INVALID_CLEAR		2 /* Digest cache invalid (clear dig_owner). */
 
+/**
+ * struct digest_cache_verif - Verification data of a digest list
+ * @list: Linked list
+ * @verif_id: Identifier of who verified the digest list
+ * @data: Opaque data set by the digest list verifier
+ * @data_len: Length of @data
+ *
+ * This structure contains opaque data containing the result of verification
+ * of the digest list by a verifier.
+ */
+struct digest_cache_verif {
+	struct list_head list;
+	char *verif_id;
+	u8 *data;
+	size_t data_len;
+};
+
 /**
  * struct digest_cache_read_work - Structure to schedule reading a digest list
  * @work: Work structure
@@ -78,6 +95,8 @@ struct digest_cache_htable {
  * @serial: Serial number
  * @seq_num: Sequence number for global changes
  * @flags: Control flags
+ * @verif_data: Verification data regarding the digest list
+ * @lock: Protects verification data modifications
  *
  * This structure represents a cache of digests extracted from a digest list.
  */
@@ -89,6 +108,8 @@ struct digest_cache {
 	u64 serial;
 	u64 seq_num;
 	unsigned long flags;
+	struct list_head verif_data;
+	spinlock_t lock;
 };
 
 /**
@@ -230,4 +251,7 @@ int digest_cache_populate(struct path *digest_list_path,
 /* modsig.c */
 size_t digest_cache_strip_modsig(const u8 *data, size_t data_len);
 
+/* verif.c */
+void digest_cache_verif_free(struct digest_cache *digest_cache);
+
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index 917763d3ae36..cf31a1ff5310 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -110,6 +110,7 @@ static void digest_cache_free(struct digest_cache *digest_cache)
 		   digest_cache, NULL, 0);
 
 	digest_cache_htable_free(digest_cache);
+	digest_cache_verif_free(digest_cache);
 
 	pr_debug("Freed digest cache %s:%llu\n", digest_cache->path_str,
 		 digest_cache->serial);
@@ -187,6 +188,8 @@ static struct digest_cache *digest_cache_alloc_init(const char *path_str,
 	digest_cache->flags = BIT(INIT_IN_PROGRESS);
 
 	INIT_LIST_HEAD(&digest_cache->htables);
+	INIT_LIST_HEAD(&digest_cache->verif_data);
+	spin_lock_init(&digest_cache->lock);
 
 	ret = xa_insert(&digest_cache_serials,
 			(unsigned long)digest_cache->serial, digest_cache,
diff --git a/fs/digest_cache/verif.c b/fs/digest_cache/verif.c
new file mode 100644
index 000000000000..1ce57620ab35
--- /dev/null
+++ b/fs/digest_cache/verif.c
@@ -0,0 +1,210 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Manage verification data regarding digest lists.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+#include "internal.h"
+
+/**
+ * free_verif - Free a digest_cache_verif structure
+ * @verif: digest_cache_verif structure
+ *
+ * Free the space allocated for a digest_cache_verif structure.
+ */
+static void free_verif(struct digest_cache_verif *verif)
+{
+	kfree(verif->data);
+	kfree(verif->verif_id);
+	kfree(verif);
+}
+
+/**
+ * digest_cache_verif_add - Add digest cache verification data
+ * @digest_cache: Digest cache verification data are added to
+ * @verif_id: Verifier ID
+ * @data: Verification data (opaque)
+ * @data_len: Length of @data
+ * @flags: Allocation flags
+ *
+ * This function lets the caller supply verification data for the passed digest
+ * cache. Verifier ID must be unique.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int digest_cache_verif_add(struct digest_cache *digest_cache,
+				  const char *verif_id, const void *data,
+				  size_t data_len, gfp_t flags)
+{
+	struct digest_cache_verif *new_verif, *verif;
+	int ret = -ENOMEM;
+
+	new_verif = kzalloc_obj(*new_verif, flags);
+	if (!new_verif)
+		goto out;
+
+	new_verif->verif_id = kstrdup(verif_id, flags);
+	if (!new_verif->verif_id) {
+		free_verif(new_verif);
+		goto out;
+	}
+
+	new_verif->data = kmemdup(data, data_len, flags);
+	if (!new_verif->data) {
+		free_verif(new_verif);
+		goto out;
+	}
+
+	new_verif->data_len = data_len;
+
+	spin_lock(&digest_cache->lock);
+	list_for_each_entry(verif, &digest_cache->verif_data, list) {
+		if (!strcmp(verif->verif_id, verif_id)) {
+			spin_unlock(&digest_cache->lock);
+			free_verif(new_verif);
+			ret = -EEXIST;
+			goto out;
+		}
+	}
+
+	list_add_tail(&new_verif->list, &digest_cache->verif_data);
+	spin_unlock(&digest_cache->lock);
+	ret = 0;
+
+	pr_debug("Set verif %s with length %zu for digest cache %s:%llu\n",
+		 verif_id, data_len, digest_cache->path_str,
+		 digest_cache->serial);
+out:
+	if (ret < 0)
+		pr_debug("Cannot set verification data %s to digest cache %s:%llu\n",
+			 verif_id, digest_cache->path_str,
+			 digest_cache->serial);
+
+	return ret;
+}
+
+/**
+ * digest_cache_verif_set - Set digest cache verification data
+ * @file: File descriptor of the digest list used to populate digest cache
+ * @verif_id: Verifier ID
+ * @data: Verification data (opaque)
+ * @data_len: Length of @data
+ * @flags: Allocation flags
+ *
+ * This function lets a verifier supply verification data about a digest list
+ * being read to populate the digest cache. Verifier ID must be unique.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int digest_cache_verif_set(struct file *file, const char *verif_id,
+			   const void *data, size_t data_len, gfp_t flags)
+{
+	struct digest_cache *digest_cache;
+
+	/* File descriptor not opened by the Integrity Digest Cache. */
+	if (!digest_cache_managed_file(file))
+		return -EINVAL;
+
+	digest_cache = digest_cache_from_file(file);
+	if (!digest_cache)
+		return -ENOENT;
+
+	return digest_cache_verif_add(digest_cache, verif_id, data, data_len,
+				      flags);
+}
+EXPORT_SYMBOL_GPL(digest_cache_verif_set);
+
+/**
+ * digest_cache_verif_read - Read digest cache verification data
+ * @digest_cache_serial: Digest cache serial
+ * @verif_id: Verifier ID
+ * @buf: Buffer data are copied to (updated)
+ * @buf_len: Length of @buf
+ * @offset: Requested offset
+ *
+ * This function reads the verification data previously set by a verifier
+ * into the supplied buffer.
+ *
+ * Return: Amount of bytes read on success, a negative value otherwise.
+ */
+ssize_t digest_cache_verif_read(u64 digest_cache_serial,
+				const char *verif_id, void *buf, size_t buf_len,
+				loff_t offset)
+{
+	struct digest_cache *digest_cache = NULL;
+	struct digest_cache_verif *verif;
+	ssize_t ret = -ENOENT, to_read = 0;
+	size_t verif_data_len = 0;
+
+	if (buf_len > SSIZE_MAX) {
+		ret = -E2BIG;
+		goto out;
+	}
+
+	digest_cache = digest_cache_get_from_serial(digest_cache_serial);
+	if (!digest_cache) {
+		ret = -ENOENT;
+		goto out;
+	}
+
+	spin_lock(&digest_cache->lock);
+	list_for_each_entry(verif, &digest_cache->verif_data, list) {
+		if (!strcmp(verif->verif_id, verif_id)) {
+			verif_data_len = verif->data_len;
+			if (offset < 0 || (size_t)offset > verif_data_len) {
+				ret = -EINVAL;
+				break;
+			}
+
+			to_read = (ssize_t)min_t(size_t, buf_len,
+						 verif_data_len - offset);
+			memcpy(buf, verif->data + offset, to_read);
+			ret = 0;
+			break;
+		}
+	}
+	spin_unlock(&digest_cache->lock);
+out:
+	ret = (ret < 0) ? ret : to_read;
+
+	pr_debug("Read of %zu bytes at offset %lld (verif: %s, verif length: %zu) for digest cache %s:%llu, ret: %zd\n",
+		 buf_len, offset, verif_id, verif_data_len,
+		 (digest_cache) ? digest_cache->path_str : "",
+		 (digest_cache) ? digest_cache->serial : digest_cache_serial,
+		 ret);
+
+	if (digest_cache)
+		digest_cache_put(digest_cache);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(digest_cache_verif_read);
+
+/**
+ * digest_cache_verif_free - Free all digest_cache_verif structures
+ * @digest_cache: Digest cache
+ *
+ * This function frees the space allocated for all digest_cache_verif
+ * structures in the digest cache.
+ */
+void digest_cache_verif_free(struct digest_cache *digest_cache)
+{
+	struct digest_cache_verif *p, *q;
+
+	/*
+	 * No need to lock, called when nobody else has a reference to the
+	 * digest cache.
+	 */
+	list_for_each_entry_safe(p, q, &digest_cache->verif_data, list) {
+		pr_debug("Deleted verif %s from digest cache %s:%llu\n",
+			 p->verif_id, digest_cache->path_str,
+			 digest_cache->serial);
+
+		list_del(&p->list);
+		free_verif(p);
+	}
+}
diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
index cd5c1dc9f26b..ddabeca53879 100644
--- a/include/linux/digest_cache.h
+++ b/include/linux/digest_cache.h
@@ -73,6 +73,10 @@ bool digest_cache_managed_file(struct file *file);
 u64 digest_cache_lookup_digest(struct file *file_user, const u8 *digest,
 			       enum hash_algo algo,
 			       enum digest_cache_types type);
+int digest_cache_verif_set(struct file *file, const char *verif_id,
+			   const void *data, size_t data_len, gfp_t flags);
+ssize_t digest_cache_verif_read(u64 digest_cache_serial, const char *verif_id,
+				void *buf, size_t buf_len, loff_t offset);
 
 /* Parser API */
 int digest_cache_htable_init(struct digest_cache *digest_cache,
@@ -122,6 +126,20 @@ static inline u64 digest_cache_lookup_digest(struct file *file_user,
 	return 0;
 }
 
+static inline int digest_cache_verif_set(struct file *file,
+					 const char *verif_id, const void *data,
+					 size_t data_len, gfp_t flags)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline ssize_t digest_cache_verif_read(u64 digest_cache_serial,
+					      const char *verif_id, void *buf,
+					      size_t buf_len, loff_t offset)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline int digest_cache_htable_init(struct digest_cache *digest_cache,
 					   u64 num_digests, enum hash_algo algo,
 					   enum digest_cache_types type)
-- 
2.43.0

