Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655264;
	b=fvBoCPtXnmyU5vpfwxjW0vk9TxybYyTzaX86jBv3WFpx+OdFD/yKyFCqqMRQqQaFpywZ
	 EdOLNRhlTGgn3z4eF1bw4PXf5W6Gm9LGYlw8JHKWZPesygFWjpmYfKp2hm906YN+zmCmS
	 rEzO13yCo6Swbp/GoriS8lp9EH+jp1GmwjsKPXkyNBeTM3BYN1XCtp0UgZte5NvP/XFzk
	 7WM7TrfLXj8unS7VtPDyIWpOhYo/oZQ8MhwSfWWaBhLTqM9wq4L9jB1+DiaOAK89NWcVF
	 QUM2fKreqUCTPKnZziol8AOXzw0iKatGt+7dz2ZIufITT8Clnk+r5GFjINM1WqOD31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655264;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6dlWCUWlbVldAW6mzKMGcx9HZbpdUJQfGLdfHlERtv4=;
	b=zPNyyiDmtQ8ZzZa4yoUuoU7E9PU0dSZliiWRdnANWbNX1adjSnet0sOSd9wm+3Huk1PO
	 9gDHnsZ7d1yLJwoilcJqPxVtIdPjtnihTuibnrBDW2Ub7FwUN3FHo1ws3jpnymy2PwcwO
	 GX1F2r16U/hlKG6/g9wNYUoPQfmKXQaOVeZrtNr9aBIaTc1pTRy9RvKQDchiT7MwjJye8
	 08bMkpMJJ3qdNVW9vEfLZrxi++lK2SwDS/eNp5R+3bwmrHEEJ9TgoxlNscpm7pE4t//JF
	 ekYqmiBbn0AqQmhBEuby1pxlIQDgtvpZIwTEp69KrhZ60dsMcN12RM/4Vfx5o5vaBoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C2C606A33D;
	Mon,  7 Dec 2026 14:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C2C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjlTX1Hbkz1HCK7;
	Mon,  7 Dec 2026 22:53:20 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id 838AE40491;
	Mon,  7 Dec 2026 22:54:21 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0DmhWVuyBZr5wMDAA--.2385S3;
	Mon, 07 Dec 2026 15:54:20 +0100 (CET)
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
Subject: [PATCH v7 04/20] digest_cache: Add nesting mechanism
Date: Mon,  7 Dec 2026 15:53:06 +0100
Message-ID: <20261207145329.405000-2-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:2hC2B0DmhWVuyBZr5wMDAA--.2385S3
X-Coremail-Antispam: 1UD129KBjvJXoW3Gr1fXrWfGr1UAFWDuFyUKFg_yoWxCF47p3
	9rCr1UKrs5Zr13Kw1fA3WIvr1Fy3s7tF47Jw45Wr13Aw429ryjvw18Aw15ZFyUGr48Wa12
	yr45Ka4Uur1UXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPSb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26rWY6Fy7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWrXVW8Jr
	1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_GcCE3sUvcSsGvfC2KfnxnUUI43ZEXa7I
	UnUKsUUUUUU==
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftccgAAsL

From: Roberto Sassu <roberto.sassu@huawei.com>

The Integrity Digest Cache is meant to be used by other kernel components
for evaluating operations on regular files.

A kernel component could invoke as Integrity User the Integrity Digest
Cache to verify a given inode but, before the call terminates, that
component can be recursively invoked as Integrity Provider to evaluate the
digest list opened by the Integrity Digest Cache itself with another digest
cache.

Particular care must be taken if the kernel component invokes the Integrity
Digest Cache in a critical section guarded by a mutex. If the Integrity
Digest Cache recursively invokes that component on the same inode, a
deadlock would occur because the mutex is still held for the initial call,
and could not be released because the kernel component attempts to take the
same lock again.

Introduce the global credentials digest_cache_cred (with all capabilities
dropped), to be used internally by the Integrity Digest Cache in the
subsequent patches to open all file descriptors. Choose this instead of the
current process credentials, since they might not be enough to open the
digest lists, and anyway they don't prevent the process from using already
created digest cache (if created by a process with enough privileges).
Process credentials are still used for path lookup in the init filesystem
root, since likely the directory search permission would be allowed by
security policies.

Since digest_cache_cred is attached to the f_cred member of the file
descriptor at the open, the newly introduced function
digest_cache_managed_file() in the Client API can reliably determine if the
file descriptor is managed by the Integrity Digest Cache or not.

As a contract with its users, the Integrity Digest Cache will provide three
guarantees: it will never try to open the same inode for which a digest
cache was requested; if the digest list inode differs from the inode of the
request, it will never recurse into itself anyway, to eliminate the
possibility of deadlock due to chaining inode locks (no AA on external
locks); and it will never concurrently allow the request inode to be
verified with the digest list inode and vice versa (no ABBA on external
locks).

As a consequence, the kernel components can use digest_cache_managed_file()
for their lockdep annotation of the nested inode mutex lock, to tell
lockdep that nesting is safe.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/internal.h   |  1 +
 fs/digest_cache/main.c       | 54 ++++++++++++++++++++++++++++++++++++
 include/linux/digest_cache.h |  8 ++++++
 3 files changed, 63 insertions(+)

diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index af61548d7a35..ec9b4ff7a910 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -47,6 +47,7 @@ struct digest_cache_mark {
 };
 
 extern struct fsnotify_group *digest_cache_group;
+extern struct cred *digest_cache_cred;
 
 /**
  * digest_cache_mark_inode - Get digest cache mark from inode
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index 78d062b0e324..14e44e429ced 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -9,12 +9,16 @@
 
 #define pr_fmt(fmt) "digest_cache: "fmt
 
+#include <linux/init_task.h>
 #include <linux/module.h>
+#include <linux/cred.h>
 #include "internal.h"
 
 struct fsnotify_group *digest_cache_group __ro_after_init;
 static struct kmem_cache *digest_cache_mark_cachep __ro_after_init;
 
+struct cred *digest_cache_cred __ro_after_init;
+
 /**
  * digest_cache_get_mark - Get/set digest cache mark
  * @inode: Inode the digest cache mark is obtained from/set to
@@ -71,6 +75,21 @@ struct digest_cache_mark *digest_cache_get_mark(struct inode *inode, bool alloc)
 	return digest_cache_mark_inode(inode_mark);
 }
 
+/**
+ * digest_cache_managed_file - Check if the passed file desc is managed by us
+ * @file: File descriptor to check
+ *
+ * Determine if the passed file descriptor is managed by the Integrity Digest
+ * Cache.
+ *
+ * Return: True if yes, false otherwise.
+ */
+bool digest_cache_managed_file(struct file *file)
+{
+	return (file->f_cred == digest_cache_cred);
+}
+EXPORT_SYMBOL_GPL(digest_cache_managed_file);
+
 /**
  * digest_cache_free - Free all memory occupied by the digest cache
  * @digest_cache: Digest cache
@@ -143,6 +162,31 @@ static const struct fsnotify_ops digest_cache_fsnotify_ops = {
 	.free_mark = digest_cache_free_mark,
 };
 
+/**
+ * digest_cache_init_cred - Initialize the Integrity Digest Cache credentials
+ *
+ * This function initializes the Integrity Digest Cache credentials, used for
+ * internal file open. It clears all the capabilities, since they are not
+ * necessary for the operations.
+ *
+ * Return: The created credentials on success, NULL on error.
+ */
+static struct cred *digest_cache_init_cred(void)
+{
+	struct cred *cred;
+
+	cred = prepare_kernel_cred(&init_task);
+	if (!cred)
+		return NULL;
+
+	cap_clear(cred->cap_inheritable);
+	cap_clear(cred->cap_permitted);
+	cap_clear(cred->cap_effective);
+	cap_clear(cred->cap_bset);
+	cap_clear(cred->cap_ambient);
+	return cred;
+}
+
 /**
  * digest_cache_do_init - Initialize the Integrity Digest Cache
  *
@@ -151,6 +195,7 @@ static const struct fsnotify_ops digest_cache_fsnotify_ops = {
 static int __init digest_cache_do_init(void)
 {
 	struct fsnotify_group *new_group;
+	int ret;
 
 	digest_cache_mark_cachep = KMEM_CACHE(digest_cache_mark, SLAB_PANIC);
 
@@ -158,8 +203,17 @@ static int __init digest_cache_do_init(void)
 	if (IS_ERR(new_group))
 		return PTR_ERR(new_group);
 
+	digest_cache_cred = digest_cache_init_cred();
+	if (!digest_cache_cred) {
+		ret = -ENOMEM;
+		goto out_group;
+	}
+
 	digest_cache_group = new_group;
 	return 0;
+out_group:
+	fsnotify_put_group(new_group);
+	return ret;
 }
 
 module_init(digest_cache_do_init);
diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
index 5bf562d10c6a..25988e615e47 100644
--- a/include/linux/digest_cache.h
+++ b/include/linux/digest_cache.h
@@ -19,11 +19,19 @@ struct digest_cache;
 /* Debug API */
 void digest_cache_put(struct digest_cache *digest_cache);
 
+/* Client API */
+bool digest_cache_managed_file(struct file *file);
+
 #else
 
 static inline void digest_cache_put(struct digest_cache *digest_cache)
 {
 }
 
+static inline bool digest_cache_managed_file(struct file *file)
+{
+	return false;
+}
+
 #endif /* CONFIG_INTEGRITY_DIGEST_CACHE */
 #endif /* _LINUX_DIGEST_CACHE_H */
-- 
2.43.0

