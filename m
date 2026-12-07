Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655685;
	b=C1aWtf/mq8JF45PbKIS8cbKaGky+tOQ6derkdf2a+R+IyAuX6GhXeHJRjvOvedcK6fGK
	 A//vyfiV/vc/DOXs1AzBbrfhEF4AO2ULaA3b/PWXtIKTQjbl0u5GiczG7xQvhT9q/G8ZJ
	 vr2dhhnBJ/bSLr/gQd57O3uXbvrlQ9Gc2zFrUiq2QGJ80RhCeH899vY9CLGOaOwup1MwA
	 403ouVy34IEWcpB46I8LysxmGwOwDGvfJRnTEiCCzbb67b293hGJReq068BLdnmQKyuRm
	 mVnjXORAp79rN4uio/S0P9CopNnV//djpxS4bBPnQvYPcTYASl645N2FCD+4d0RhtBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655685;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6vU/qp5dOB3sNGrtSKcpSNtedkkHgzsLXCfAid7zmLE=;
	b=O1drwtMeyANaxbbIrWMvGiku7psjuPnaH60f1BsK/7IF78qYnDH9nuo51BTP45r3f5zy
	 kG2CxuiP+Bcqaa9qSWo8JgRiomT68h2PhOTkTMaL9fY3HTdYNTmCR9PtYLlonlPQ3jTTe
	 mDVFRQbxV4Ci7dP0LgwHQamyCUGNy5ZDyRAQyOoloNvAzH1KShhjwbfstEkIT1YXykYXP
	 8GPfzcaMrnfseT8B5b8hSvq2V9dW3jg+BWNEOQ69UUwVHdEZ2fDfNhaggXC1cjXwlr0KJ
	 3Ra7m6/MRO43rRaDRgUBA9boMW0cM92f7ATXHd6r1r8r6s6uwUn2gJ0yMeVd+RauUDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DF8606A680;
	Mon,  7 Dec 2026 15:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59DF8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jjldd60hQztQNj;
	Mon,  7 Dec 2026 23:00:21 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 42DAE4055C;
	Mon,  7 Dec 2026 23:01:17 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0CWj94lyhZrNd0CAA--.2284S2;
	Mon, 07 Dec 2026 16:01:16 +0100 (CET)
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
Subject: [PATCH v7 11/20] digest_cache: Populate the digest cache from a digest list
Date: Mon,  7 Dec 2026 15:53:13 +0100
Message-ID: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:nRC2B0CWj94lyhZrNd0CAA--.2284S2
X-Coremail-Antispam: 1UD129KBjvAXoW3Zw4kXrW5Xw4Uuw48CFW5Awb_yoW8Gw48Go
	Z0vF47Xw1FgFyUuF4kCF4xAa1UWw1rKw4xAr95WrWUZF18A34UX3ZrCanrJa45Xw48trZ7
	Z3W8Jw45J3y8tr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftcvAAGsD

From: Roberto Sassu <roberto.sassu@huawei.com>

Introduce digest_cache_populate() to populate the digest cache from a
digest list. Call it from digest_cache_init() if the inode is a regular
file.

It opens the file, adds a file/digest_cache pair to the digest_cache_files
xarray, so that digest_cache_from_file() can retrieve the digest cache from
the file, and schedules a work to read the content (with new file type
READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for now
handle it in SELinux and IPE). Scheduling a work solves the problem of
kernel_read_file() returning -EINTR.

Once the work is done, this function removes the file/digest cache pair
from the xarray, calls digest_cache_strip_modsig() to strip a module-style
appended signature, if present, and finally calls
digest_cache_parse_digest_list() to parse the data.

digest_cache_strip_modsig() does not verify the signature, it just prevents
parsing from failing due to the unexpected data. Data verification already
occurred during the kernel_read_file() call.

The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
considered transient and cause the INVALID_CLEAR flag to be set in the
digest cache, so that dig_owner is replaced at the next
digest_cache_create() call. The remaining errors are considered permanent
and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
mark and the population is not retried.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Makefile         |   2 +-
 fs/digest_cache/internal.h       |  26 ++++++
 fs/digest_cache/main.c           |  37 +++++++++
 fs/digest_cache/modsig.c         |  67 ++++++++++++++++
 fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
 include/linux/kernel_read_file.h |   1 +
 security/ipe/hooks.c             |   4 +
 security/selinux/hooks.c         |   4 +-
 8 files changed, 269 insertions(+), 3 deletions(-)
 create mode 100644 fs/digest_cache/modsig.c
 create mode 100644 fs/digest_cache/populate.c

diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index 24a39e506685..a5b1d3085f55 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -5,4 +5,4 @@
 obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
 obj-$(CONFIG_DIGEST_CACHE_TLV_PARSER) += parsers/tlv.o
 
-digest_cache-y := main.o new.o sysfs.o htable.o parsers.o
+digest_cache-y := main.o new.o sysfs.o htable.o parsers.o populate.o modsig.o
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index dbbf05677e2c..d72d47bb88a7 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -12,12 +12,30 @@
 
 #include <linux/fsnotify_backend.h>
 #include <linux/digest_cache.h>
+#include <linux/workqueue.h>
 
 /* Digest cache bits in flags. */
 #define INIT_IN_PROGRESS	0 /* Digest cache being initialized. */
 #define INVALID_KEEP		1 /* Digest cache invalid (keep dig_owner). */
 #define INVALID_CLEAR		2 /* Digest cache invalid (clear dig_owner). */
 
+/**
+ * struct digest_cache_read_work - Structure to schedule reading a digest list
+ * @work: Work structure
+ * @file: File descriptor of the digest list to read
+ * @data: Digest list data (updated)
+ * @ret: Return value from kernel_read_file() (updated)
+ *
+ * This structure contains the necessary information to schedule reading a
+ * digest list.
+ */
+struct digest_cache_read_work {
+	struct work_struct work;
+	struct file *file;
+	void *data;
+	int ret;
+};
+
 /**
  * struct digest_cache_entry - Entry of a digest cache hash table
  * @hnext: Pointer to the next element in the collision list
@@ -204,4 +222,12 @@ void digest_cache_htable_free(struct digest_cache *digest_cache);
 int digest_cache_parse_digest_list(struct digest_cache *digest_cache,
 				   const u8 *data, size_t data_len);
 
+/* populate.c */
+struct digest_cache *digest_cache_from_file(struct file *file);
+int digest_cache_populate(struct path *digest_list_path,
+			  struct digest_cache *digest_cache);
+
+/* modsig.c */
+size_t digest_cache_strip_modsig(const u8 *data, size_t data_len);
+
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index f6251296b40c..917763d3ae36 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -117,6 +117,41 @@ static void digest_cache_free(struct digest_cache *digest_cache)
 	kfree_rcu(digest_cache, rcu);
 }
 
+/**
+ * digest_cache_init - Initialize the digest cache
+ * @digest_list_path: Path structure of the digest list
+ * @digest_cache: Digest cache being created
+ *
+ * Initialize the digest cache by calling digest_cache_populate() for regular
+ * files. Set the INVALID_CLEAR digest cache flag on transient error, or
+ * INVALID_KEEP on the remaining ones (considered permanent).
+ */
+static void digest_cache_init(struct path *digest_list_path,
+			      struct digest_cache *digest_cache)
+{
+	struct inode *inode;
+	bool retry = true;
+	int ret = 0;
+
+	inode = d_backing_inode(digest_list_path->dentry);
+	if (S_ISREG(inode->i_mode))
+		ret = digest_cache_populate(digest_list_path, digest_cache);
+
+	if (ret < 0) {
+		if (ret == -ENOMEM || ret == -ETXTBSY || ret == -EBUSY ||
+		    ret == -EAGAIN || ret == -EINTR || ret == -ENOKEY) {
+			set_bit(INVALID_CLEAR, &digest_cache->flags);
+		} else {
+			set_bit(INVALID_KEEP, &digest_cache->flags);
+			retry = false;
+		}
+
+		pr_debug("Failed to initialize digest cache %s:%llu ret: %d (%s)\n",
+			 digest_cache->path_str, digest_cache->serial, ret,
+			 (retry) ? "retry" : "keep");
+	}
+}
+
 /**
  * digest_cache_alloc_init - Allocate and initialize a new digest cache
  * @path_str: Path string of the digest list
@@ -204,6 +239,8 @@ digest_cache_init_wait_check(struct file *file_user,
 		goto out;
 	}
 
+	digest_cache_init(digest_list_path, digest_cache);
+
 	/* Notify initialization complete. */
 	clear_and_wake_up_bit(INIT_IN_PROGRESS, &digest_cache->flags);
 	pr_debug("Digest cache %s:%llu, initialization completed\n",
diff --git a/fs/digest_cache/modsig.c b/fs/digest_cache/modsig.c
new file mode 100644
index 000000000000..d7cc2e284dbc
--- /dev/null
+++ b/fs/digest_cache/modsig.c
@@ -0,0 +1,67 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2012 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2019  IBM Corporation
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Strip module-style appended signatures.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+#include <linux/module.h>
+#include <linux/module_signature.h>
+#include <linux/unaligned.h>
+
+#include "internal.h"
+
+/**
+ * digest_cache_strip_modsig - Strip module-style appended sig from digest list
+ * @data: Data to parse
+ * @data_len: Length of @data
+ *
+ * This function strips the module-style appended signature from a digest list,
+ * if present.
+ *
+ * Return: Size of stripped data on success, original size otherwise.
+ */
+size_t digest_cache_strip_modsig(const u8 *data, size_t data_len)
+{
+	const size_t marker_len = strlen(MODULE_SIGNATURE_MARKER);
+	const struct module_signature *sig;
+	size_t parsed_data_len = data_len;
+	size_t sig_len;
+	const void *p;
+
+	/* From ima_modsig.c */
+	if (data_len <= marker_len + sizeof(*sig))
+		return data_len;
+
+	p = data + parsed_data_len - marker_len;
+	if (memcmp(p, MODULE_SIGNATURE_MARKER, marker_len))
+		return data_len;
+
+	parsed_data_len -= marker_len;
+	sig = (const struct module_signature *)(p - sizeof(*sig));
+	sig_len = get_unaligned_be32(&sig->sig_len);
+
+	/* From module_signature.c */
+	if (sig_len >= parsed_data_len - sizeof(*sig))
+		return data_len;
+
+	/* Unlike for module signatures, accept all signature types. */
+	if (sig->algo != 0 ||
+	    sig->hash != 0 ||
+	    sig->signer_len != 0 ||
+	    sig->key_id_len != 0 ||
+	    sig->__pad[0] != 0 ||
+	    sig->__pad[1] != 0 ||
+	    sig->__pad[2] != 0) {
+		pr_debug("Signature info has unexpected non-zero params\n");
+		return data_len;
+	}
+
+	parsed_data_len -= sig_len + sizeof(*sig);
+	return parsed_data_len;
+}
diff --git a/fs/digest_cache/populate.c b/fs/digest_cache/populate.c
new file mode 100644
index 000000000000..5046b9728a7a
--- /dev/null
+++ b/fs/digest_cache/populate.c
@@ -0,0 +1,131 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Implement the code to populate a digest cache.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+#include <linux/vmalloc.h>
+#include <linux/xarray.h>
+#include <linux/kernel_read_file.h>
+
+#include "internal.h"
+
+static DEFINE_XARRAY(digest_cache_files);
+
+/**
+ * digest_cache_from_file - Obtain the digest cache being created from file desc
+ * @file: File descriptor of the digest list
+ *
+ * This function returns the digest cache keyed by the file descriptor pointer
+ * value. There is no risk of pointer reuse because the xarray entry remains
+ * in the xarray only while the file descriptor is still referenced. Also, no
+ * digest cache reference is taken since the one from digest_cache_populate()
+ * is valid while the entry is in the xarray.
+ *
+ * Return: The digest cache keyed by the file descriptor on success,
+ *	   NULL otherwise.
+ */
+struct digest_cache *digest_cache_from_file(struct file *file)
+{
+	return xa_load(&digest_cache_files, (unsigned long)file);
+}
+
+/**
+ * digest_cache_read_digest_list - Read a digest list
+ * @work: Work structure
+ *
+ * This function is invoked by schedule_work() to read a digest list.
+ *
+ * It does not return a value, but stores the result in the passed structure.
+ */
+static void digest_cache_read_digest_list(struct work_struct *work)
+{
+	struct digest_cache_read_work *w;
+
+	w = container_of(work, struct digest_cache_read_work, work);
+
+	w->ret = kernel_read_file(w->file, 0, &w->data, INT_MAX, NULL,
+				  READING_DIGEST_LIST);
+}
+
+/**
+ * digest_cache_populate - Populate a digest cache from a digest list
+ * @digest_list_path: Path structure of the digest list
+ * @digest_cache: Digest cache
+ *
+ * This function opens the digest list for reading it, and adds the file
+ * descriptor/digest cache pair to an xarray so that the latter can be
+ * retrieved from the former (during the security hook kernel_post_read_file).
+ *
+ * There is no need to take a new digest cache reference because the passed
+ * one does not go away while this function is executed, and the xarray entry
+ * is added/deleted here.
+ *
+ * Then, this function schedules a work to read the digest list and, once the
+ * work is done, it removes the xarray entry, calls digest_cache_strip_modsig()
+ * to strip a module-style appended signature and
+ * digest_cache_parse_digest_list() for extracting and adding digests to the
+ * digest cache.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int digest_cache_populate(struct path *digest_list_path,
+			  struct digest_cache *digest_cache)
+{
+	struct digest_cache_read_work w;
+	struct file *file;
+	void *data;
+	size_t data_len;
+	int ret;
+
+	file = kernel_file_open(digest_list_path, O_RDONLY, digest_cache_cred);
+	if (IS_ERR(file)) {
+		pr_debug("Unable to open digest list %s, ret: %ld\n",
+			 digest_cache->path_str, PTR_ERR(file));
+		return PTR_ERR(file);
+	}
+
+	ret = xa_err(xa_store(&digest_cache_files, (unsigned long)file,
+			      digest_cache, GFP_KERNEL));
+	if (ret < 0) {
+		pr_debug("Cannot cache file descriptor of digest list %s, ret: %d\n",
+			 digest_cache->path_str, ret);
+		fput(file);
+		return ret;
+	}
+
+	w.data = NULL;
+	w.file = file;
+	INIT_WORK_ONSTACK(&w.work, digest_cache_read_digest_list);
+
+	queue_work(system_dfl_wq, &w.work);
+	flush_work(&w.work);
+	destroy_work_on_stack(&w.work);
+
+	xa_erase(&digest_cache_files, (unsigned long)file);
+	fput(file);
+
+	ret = w.ret;
+	data = w.data;
+
+	if (ret < 0) {
+		pr_debug("Unable to read digest list %s, ret: %d\n",
+			 digest_cache->path_str, ret);
+		return ret;
+	}
+
+	data_len = digest_cache_strip_modsig(data, ret);
+
+	/* Digest list parsers initialize the hash table and add the digests. */
+	ret = digest_cache_parse_digest_list(digest_cache, data, data_len);
+	if (ret < 0)
+		pr_debug("Error parsing digest list %s, ret: %d\n",
+			 digest_cache->path_str, ret);
+
+	vfree(data);
+	return ret;
+}
diff --git a/include/linux/kernel_read_file.h b/include/linux/kernel_read_file.h
index d613a7b4dd35..abfdb6b2c754 100644
--- a/include/linux/kernel_read_file.h
+++ b/include/linux/kernel_read_file.h
@@ -15,6 +15,7 @@
 	id(POLICY, security-policy)		\
 	id(X509_CERTIFICATE, x509-certificate)	\
 	id(MODULE_COMPRESSED, kernel-module-compressed) \
+	id(DIGEST_LIST, digest-list)	\
 	id(MAX_ID, )
 
 #define __fid_enumify(ENUM, dummy) READING_ ## ENUM,
diff --git a/security/ipe/hooks.c b/security/ipe/hooks.c
index d878b52ceec8..274d48476d07 100644
--- a/security/ipe/hooks.c
+++ b/security/ipe/hooks.c
@@ -161,6 +161,10 @@ int ipe_kernel_read_file(struct file *file, enum kernel_read_file_id id,
 	case READING_X509_CERTIFICATE:
 		op = IPE_OP_X509;
 		break;
+	case READING_DIGEST_LIST:
+		/* No dedicated operation yet, use the global default action. */
+		op = IPE_OP_INVALID;
+		break;
 	default:
 		op = IPE_OP_INVALID;
 		WARN(1, "no rule setup for kernel_read_file enum %d", id);
diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 3f4a6ddee322..f294a47586e9 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *file,
 {
 	int rc = 0;
 
-	BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
+	BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
 			 "New kernel_read_file_id introduced; update SELinux!");
 
 	switch (id) {
@@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_load_data_id id, bool contents)
 {
 	int rc = 0;
 
-	BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
+	BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
 			 "New kernel_load_data_id introduced; update SELinux!");
 
 	switch (id) {
-- 
2.43.0

