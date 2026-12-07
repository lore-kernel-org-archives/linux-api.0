Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655465;
	b=bAvewJa6hl/gWoVIxwSvl04vc8L+nKSexcPyIS91BQyqGMLXmkdsS6mH4rSlRkpzp8ZT
	 u3dSA83OiwstmS/BMKlHqD5mNA1ttECU9VhSX6vV8tCDs7g9OQPdzQij3xN7NYAeBIEx+
	 0kFXcD6LG8BoO2v84sSmsD0A8fgqNKB1icuauLDVD+usyxrkHxCM+8gx3UmgyRAtyc9uC
	 YUqMUkAYwaFfvVsf3KYLyROKTMsUcM/UFFou+Fe8XgL2h1EffNNlxcRPCCiul0sRuEilm
	 UlepyuJTC5QiHm+Ew0puyZBs1YwgAOMfNir5KcrD9bUle7EyWmMGm8ogZtQaMlc974w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655465;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6YFo63pctWOMuJVt8SDrIzRFGQ3LaH6Q6Q63OSoIdQM=;
	b=QHTCLfstm1zggr9CbQ68XEmkVp3X8+8Wz39AssBb+GdkZLQyMC3ECN/wK4bTwopl9U/E
	 Qn31rjFGU7Md8JISKzLKXPZJy3u1Lvh/OuGkSpSaOz/ucq8Cv/wkaPiDFBtZLBW0GI+tD
	 aFFnlaC6LpZLC1qNFvPph2zMRF/BIcEF1zO3PBLQ8zvgGed/7hWULbnVtz9NA9P6dCx8N
	 yWL8y9KOR2aEC+nnOAoTANqsaYlKUjqkW2j+CUxhr0Myx1uX2sBsh4TjpPC/ZQGIrnNBb
	 cRSFt7VI1J50Zf/MeaWYj6MNdvCAH6+B8na4q8I4Q3ohMk4aiP0JfKLPFWY9cvlVWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CE1606A338;
	Mon,  7 Dec 2026 14:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CE1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjlYL0FFBz1HCYp;
	Mon,  7 Dec 2026 22:56:38 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 5EFA44055C;
	Mon,  7 Dec 2026 22:57:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0CWROBKyRZrtdsCAA--.5753S2;
	Mon, 07 Dec 2026 15:57:38 +0100 (CET)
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
Subject: [PATCH v7 07/20] digest_cache: Add sysfs interface
Date: Mon,  7 Dec 2026 15:53:09 +0100
Message-ID: <20261207145329.405000-5-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:nRC2B0CWROBKyRZrtdsCAA--.5753S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Ar4DJw4ktF18ZF4DKw4UJwb_yoWfAF17p3
	9rCr1jgws5Zw43Jwn3C3W2vF1rtrWktF47uw4DXry3Aw4UZrn0va10yw1UZFyUJr4UWayx
	AF4UKF1UurWDWaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIEc7
	CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4
	IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x02
	62kKe7AKxVWrXVW3AwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	Wrv_Gr1UMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2
	IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26rxl6s0DYxBIdaVFxhVjvjDU0x
	ZFpf9x07jyPfdUUUUU=
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftcnQAAsk

From: Roberto Sassu <roberto.sassu@huawei.com>

Create the digest_cache directory in <sysfs>/kernel, and add the
default_path file, to let root change/read the default path (file or
directory) from where digest lists are looked up. Allocate
digest_cache_def_path_str at init, so that it can always be freed with
kfree() when it is replaced.

Use the existing RW semaphore digest_cache_change_sem to modify the default
path and bump the digest_cache_seq_num sequence number, and to read a
stable value in default_path_show() (a reader side is already taken in
digest_cache_new()).

Bumping digest_cache_seq_num will be used to invalidate all the digest
caches created up to this point, so that they are recreated based on the
new default path.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 .../ABI/testing/sysfs-kernel-digest_cache     |  21 +++
 MAINTAINERS                                   |   1 +
 fs/digest_cache/Kconfig                       |   3 +
 fs/digest_cache/Makefile                      |   2 +-
 fs/digest_cache/internal.h                    |   3 +
 fs/digest_cache/main.c                        |  19 ++-
 fs/digest_cache/sysfs.c                       | 128 ++++++++++++++++++
 7 files changed, 175 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-digest_cache
 create mode 100644 fs/digest_cache/sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-digest_cache b/Documentation/ABI/testing/sysfs-kernel-digest_cache
new file mode 100644
index 000000000000..d8d929b785f9
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-digest_cache
@@ -0,0 +1,21 @@
+What:		/sys/kernel/digest_cache/default_path
+Date:		November 2026
+KernelVersion:	7.6
+Contact:	Roberto Sassu <roberto.sassu@huawei.com>
+Description:
+		(RW) Default path where the Integrity Digest Cache looks for
+		digest lists. The initial value is set by the
+		DIGEST_CACHE_DEFAULT_PATH kernel configuration option
+		(/etc/digest_lists by default).
+
+		The path must be absolute and must refer to either a regular
+		file or a directory. If it is a regular file, the digest cache
+		is created from that file. If it is a directory, the digest
+		list is the file in that directory named by the
+		trusted.digest_cache.list extended attribute of the file a
+		digest cache is requested for. If the extended attribute is not
+		set, the digest list is the directory itself.
+
+		A trailing newline is rejected when writing. Writing requires
+		CAP_SYS_ADMIN, and the file is only accessible to root (mode
+		0600).
diff --git a/MAINTAINERS b/MAINTAINERS
index 164a6bb12565..16e866635105 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10656,6 +10656,7 @@ FS: INTEGRITY DIGEST CACHE
 M:	Roberto Sassu <roberto.sassu@huawei.com>
 L:	linux-fsdevel@vger.kernel.org
 S:	Maintained
+F:	Documentation/ABI/testing/sysfs-kernel-digest_cache
 F:	fs/digest_cache/
 F:	include/linux/digest_cache.h
 
diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
index 0569055e51ec..708181ac7767 100644
--- a/fs/digest_cache/Kconfig
+++ b/fs/digest_cache/Kconfig
@@ -19,3 +19,6 @@ config DIGEST_CACHE_DEFAULT_PATH
 	help
 	  Default path where the Integrity Digest Cache expects to find digest
 	  lists.
+
+	  It can be changed at run-time, by writing the new path to the
+	  sysfs interface.
diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index 09b5a50b4327..a6aca6901386 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -4,4 +4,4 @@
 
 obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
 
-digest_cache-y := main.o new.o
+digest_cache-y := main.o new.o sysfs.o
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index 68616dafecaa..e345c6d9edd0 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -158,4 +158,7 @@ struct digest_cache *digest_cache_get_from_serial(u64 serial);
 /* new.c */
 struct digest_cache *digest_cache_new(struct file *file_user);
 
+/* sysfs.c */
+int __init digest_cache_sysfs_init(void);
+
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
index 5820019de641..f02049f45c32 100644
--- a/fs/digest_cache/main.c
+++ b/fs/digest_cache/main.c
@@ -22,7 +22,7 @@ struct fsnotify_group *digest_cache_group __ro_after_init;
 static struct kmem_cache *digest_cache_mark_cachep __ro_after_init;
 
 struct cred *digest_cache_cred __ro_after_init;
-char *digest_cache_def_path_str = CONFIG_DIGEST_CACHE_DEFAULT_PATH;
+char *digest_cache_def_path_str;
 atomic64_t digest_cache_seq_num;
 DECLARE_RWSEM(digest_cache_change_sem);
 
@@ -592,8 +592,25 @@ static int __init digest_cache_do_init(void)
 		goto out_group;
 	}
 
+	digest_cache_def_path_str = kstrdup(CONFIG_DIGEST_CACHE_DEFAULT_PATH,
+					    GFP_KERNEL);
+	if (!digest_cache_def_path_str) {
+		ret = -ENOMEM;
+		goto out_cred;
+	}
+
+	ret = digest_cache_sysfs_init();
+	if (ret < 0)
+		goto out_path;
+
 	digest_cache_group = new_group;
 	return 0;
+out_path:
+	kfree(digest_cache_def_path_str);
+	digest_cache_def_path_str = NULL;
+out_cred:
+	put_cred(digest_cache_cred);
+	digest_cache_cred = NULL;
 out_group:
 	fsnotify_put_group(new_group);
 	return ret;
diff --git a/fs/digest_cache/sysfs.c b/fs/digest_cache/sysfs.c
new file mode 100644
index 000000000000..2594c8caa780
--- /dev/null
+++ b/fs/digest_cache/sysfs.c
@@ -0,0 +1,128 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Implement the sysfs interface of the Integrity Digest Cache.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+
+#include <linux/kobject.h>
+#include <linux/sysfs.h>
+
+#include "internal.h"
+
+static struct kobject *digest_cache_kobj;
+
+/**
+ * default_path_store - Store default path
+ * @kobj: Kernel object of the sysfs interface
+ * @attr: Attributes of the kernel object
+ * @buf: Buffer with the new path
+ * @buf_len: Length of @buf
+ *
+ * This function sets the new default path where digest lists can be found.
+ * Can be either a regular file or a directory.
+ *
+ * Return: Length of path written on success, a negative value otherwise.
+ */
+static ssize_t default_path_store(struct kobject *kobj,
+				  struct kobj_attribute *attr,
+				  const char *buf, size_t buf_len)
+{
+	char *new_default_path_str, *old_default_path_str;
+	u64 seq_num;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (buf[0] != '/') {
+		pr_err("Default path must be absolute\n");
+		return -EINVAL;
+	}
+
+	if (buf[buf_len - 1] == '\n') {
+		pr_err("Default path ending with newline\n");
+		return -EINVAL;
+	}
+
+	new_default_path_str = kstrndup(buf, buf_len, GFP_KERNEL);
+	if (!new_default_path_str)
+		return -ENOMEM;
+
+	down_write(&digest_cache_change_sem);
+	old_default_path_str = digest_cache_def_path_str;
+	digest_cache_def_path_str = new_default_path_str;
+	seq_num = atomic64_inc_return(&digest_cache_seq_num);
+
+	pr_debug("New path %s, sequence number %llu\n",
+		 digest_cache_def_path_str, seq_num);
+	up_write(&digest_cache_change_sem);
+	kfree(old_default_path_str);
+
+	return buf_len;
+}
+
+/**
+ * default_path_show - Show default path
+ * @kobj: Kernel object of the sysfs interface
+ * @attr: Attributes of the kernel object
+ * @buf: Buffer to fill
+ *
+ * This function returns the current default path where digest lists can be
+ * found. Can be either a regular file or a directory.
+ *
+ * Return: Length of path read on success, a negative value otherwise.
+ */
+static ssize_t default_path_show(struct kobject *kobj,
+				 struct kobj_attribute *attr, char *buf)
+{
+	int ret;
+
+	down_read(&digest_cache_change_sem);
+	ret = sysfs_emit(buf, "%s\n", digest_cache_def_path_str);
+	up_read(&digest_cache_change_sem);
+	return ret;
+}
+
+static struct kobj_attribute default_path_attr =
+					__ATTR_RW_MODE(default_path, 0600);
+
+static struct attribute *digest_cache_attrs[] = {
+	&default_path_attr.attr,
+	NULL,
+};
+
+static const struct attribute_group digest_cache_attr_group = {
+	.attrs = digest_cache_attrs,
+};
+
+/**
+ * digest_cache_sysfs_init - Initialize the sysfs interface
+ *
+ * This function initializes the sysfs interfaces, for configuration
+ * by user space.
+ *
+ * It creates 'default_path', allowing user space to change the default
+ * directory where digest lists are searched.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int __init digest_cache_sysfs_init(void)
+{
+	int ret;
+
+	digest_cache_kobj = kobject_create_and_add("digest_cache", kernel_kobj);
+	if (!digest_cache_kobj)
+		return -ENOMEM;
+
+	ret = sysfs_create_group(digest_cache_kobj, &digest_cache_attr_group);
+	if (ret < 0) {
+		kobject_put(digest_cache_kobj);
+		return ret;
+	}
+
+	return 0;
+}
-- 
2.43.0

