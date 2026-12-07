Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656038;
	b=r+fOxUcEZbhYogM+YEaNS1OldGXE9jfD6XWUBakcrNYhKyhECKXDTmGs5+1hvIvm8KCo
	 Bgck7rMtDjvRWmAqRoJWKXrwF6sG8PrEW7xxwygcmg01SInlLcZ1g887vT2X89m1LZw6c
	 v16HbPPnTwTxU5DUf1ch3+/VKp/V1y/SOb9cla3bpy/ZkClBQNXHeYNpZquP2GXL6OC9l
	 d/9i6DFEzit0YMHZakKHEnbZs5kIRvwoQq3olB6Su59SkDo/fi/A1/dhKhn4FxCPFbG6e
	 8VaqZlS/yt8/KR9X0WVMewHQQOTHFyd/B5lyITBJi6pk+o1AjQT1fNlqJjSMnuVgu0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656038;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=C7LtpI9LCi+liP7K0ocUAqcL9yiQGe8GcgBXERHayp8=;
	b=zV6K1QsyLIEoV0luWGv0ZClY+eL/SSnsKQJh6u/BHVKuUz2tYAb76glv+Kdf93JPkHbI
	 kIyfCfYPvQ8+qBRzvmZJSIMMLl4SiwyD2EJE8zCOK0YyGiCJYp8hL+5O78FaohWQ3PUvS
	 aKw8MEFzDYeMpp4n9YDsGcI7t9ChEg02L8aJD4h7rc5JXwrs/qwc01dKBm3xhDw5wKxhS
	 wKVLXdwExwBgroCukgejcU5FQO6af2dRQ5+SfbOPgZSdPJmRd3qRgae+JzYyqDRQWUkqN
	 MkbLvfRee7WWx9LHHPob0DHqdE5DUzIiKNwVWuYa/Uf2HZeBCea7PCxq4Ll0VUugX0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C96F606A69A;
	Mon,  7 Dec 2026 15:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C96F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jjlmF3XgxzpTcK;
	Mon,  7 Dec 2026 23:06:05 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id 67D494055C;
	Mon,  7 Dec 2026 23:07:05 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0AmxmVpyxZrWwkDAA--.2546S3;
	Mon, 07 Dec 2026 16:07:04 +0100 (CET)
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
Subject: [PATCH v7 18/20] selftests/digest_cache: Add kernel module for selftests
Date: Mon,  7 Dec 2026 15:53:20 +0100
Message-ID: <20261207145329.405000-16-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:2hC2B0AmxmVpyxZrWwkDAA--.2546S3
X-Coremail-Antispam: 1UD129KBjvAXoWfXr13trW8JFW3Gr15Ww17ZFb_yoW5Xw15Ao
	ZI9r4DXw1Fgr4DuFs5CF4xAay7Gw4Fyw1xAr95JrWYvFykGFyUWa4DCa1fJa45ZrWrGry8
	uF1xA3yaqa1UJr97n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftdLwAAsX

From: Roberto Sassu <roberto.sassu@huawei.com>

Add the digest_cache_kern.ko kernel module, to be able to execute commands
on the Integrity Digest Cache on behalf of the selftests program,
introduced in a subsequent patch.

The module exposes the debugging interface as
/sys/kernel/digest_cache_debug. If the kernel lacks
CONFIG_HAVE_REGS_AND_STACK_ACCESS_API, the kprobe is not registered, the
module loads anyway, and the verifier commands return -EOPNOTSUPP.

The kernel_post_read_file hook needs to be registered with kprobe because
the LSM framework does not allow plugging external modules.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 MAINTAINERS                                   |   1 +
 tools/testing/selftests/Makefile              |   1 +
 tools/testing/selftests/digest_cache/Makefile |  18 +
 tools/testing/selftests/digest_cache/common.c |  18 +
 tools/testing/selftests/digest_cache/common.h |  72 ++
 tools/testing/selftests/digest_cache/config   |   5 +
 .../selftests/digest_cache/testmod/Makefile   |  16 +
 .../selftests/digest_cache/testmod/kern.c     | 737 ++++++++++++++++++
 8 files changed, 868 insertions(+)
 create mode 100644 tools/testing/selftests/digest_cache/Makefile
 create mode 100644 tools/testing/selftests/digest_cache/common.c
 create mode 100644 tools/testing/selftests/digest_cache/common.h
 create mode 100644 tools/testing/selftests/digest_cache/config
 create mode 100644 tools/testing/selftests/digest_cache/testmod/Makefile
 create mode 100644 tools/testing/selftests/digest_cache/testmod/kern.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 16e866635105..8851be538947 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10659,6 +10659,7 @@ S:	Maintained
 F:	Documentation/ABI/testing/sysfs-kernel-digest_cache
 F:	fs/digest_cache/
 F:	include/linux/digest_cache.h
+F:	tools/testing/selftests/digest_cache/
 
 FSCRYPT: FILE SYSTEM LEVEL ENCRYPTION SUPPORT
 M:	Eric Biggers <ebiggers@kernel.org>
diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
index 273853937c25..a41c12482a22 100644
--- a/tools/testing/selftests/Makefile
+++ b/tools/testing/selftests/Makefile
@@ -18,6 +18,7 @@ TARGETS += damon
 TARGETS += dax
 TARGETS += devices/error_logs
 TARGETS += devices/probe
+TARGETS += digest_cache
 TARGETS += dmabuf-heaps
 TARGETS += drivers/dma-buf
 TARGETS += drivers/ntsync
diff --git a/tools/testing/selftests/digest_cache/Makefile b/tools/testing/selftests/digest_cache/Makefile
new file mode 100644
index 000000000000..a2581a740912
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/Makefile
@@ -0,0 +1,18 @@
+# SPDX-License-Identifier: GPL-2.0 OR MIT
+TEST_GEN_PROGS_EXTENDED = digest_cache_kern.ko
+
+$(OUTPUT)/%.ko: $(wildcard common.[ch]) testmod/Makefile testmod/kern.c
+	$(call msg,MOD,,$@)
+	$(Q)$(MAKE) -C testmod
+	$(Q)cp testmod/digest_cache_kern.ko $@
+
+LOCAL_HDRS += common.h
+CFLAGS += -ggdb -Wall -Wextra $(KHDR_INCLUDES)
+
+override define CLEAN
+	$(call msg,CLEAN)
+	$(Q)$(MAKE) -C testmod clean
+	rm -Rf *.o *.gcno .*.o.cmd
+endef
+
+include ../lib.mk
diff --git a/tools/testing/selftests/digest_cache/common.c b/tools/testing/selftests/digest_cache/common.c
new file mode 100644
index 000000000000..54e41b78bbd7
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/common.c
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Add common code for testing the Integrity Digest Cache.
+ */
+
+#include "common.h"
+
+const char *const commands_str[] = {
+	FOR_EACH_COMMAND(GENERATE_DIGEST_CACHE_STRING)
+};
+
+const char *const verifs_str[] = {
+	FOR_EACH_VERIF(GENERATE_DIGEST_CACHE_STRING)
+};
diff --git a/tools/testing/selftests/digest_cache/common.h b/tools/testing/selftests/digest_cache/common.h
new file mode 100644
index 000000000000..ab2c5b15f77d
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/common.h
@@ -0,0 +1,72 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Header of common.c.
+ */
+
+#ifndef _COMMON_H
+#define _COMMON_H
+#include <linux/types.h>
+
+#define MAX_DIGEST_SIZE 64
+
+#define FOR_EACH_COMMAND(CMD)			\
+	CMD(DIGEST_CACHE_GET)			\
+	CMD(DIGEST_CACHE_LOOKUP_DIGEST_NORETRY)	\
+	CMD(DIGEST_CACHE_PUT)			\
+	CMD(DIGEST_CACHE_LOOKUP_DIGEST)		\
+	CMD(DIGEST_CACHE_LOOKUP_REVALIDATE)	\
+	CMD(DIGEST_CACHE_ENABLE_VERIF)		\
+	CMD(DIGEST_CACHE_DISABLE_VERIF)		\
+	CMD(DIGEST_CACHE_SET_VERIF)		\
+	CMD(DIGEST_CACHE_GET_PUT)
+
+#define GENERATE_DIGEST_CACHE_ENUM(arg) arg,
+#define GENERATE_DIGEST_CACHE_STRING(arg) #arg,
+
+/**
+ * enum commands - Debug commands
+ * @DIGEST_CACHE_GET: Get a digest cache
+ * @DIGEST_CACHE_LOOKUP_DIGEST_NORETRY: Lookup a digest and get serial
+ * @DIGEST_CACHE_PUT: Put digest cache
+ * @DIGEST_CACHE_LOOKUP_DIGEST: Lookup a digest and handle -EAGAIN
+ * @DIGEST_CACHE_LOOKUP_REVALIDATE: Revalidate a lookup result
+ * @DIGEST_CACHE_ENABLE_VERIF: Enable a verifier
+ * @DIGEST_CACHE_DISABLE_VERIF: Disable a verifier
+ * @DIGEST_CACHE_SET_VERIF: Set verifier to read the output from
+ * @DIGEST_CACHE_GET_PUT: Do a sequence of digest cache get and put
+ *
+ * This enumerator contains the commands that can be sent to the debugging
+ * interface.
+ */
+enum commands {
+	FOR_EACH_COMMAND(GENERATE_DIGEST_CACHE_ENUM)
+	DIGEST_CACHE__LAST
+};
+
+#define FOR_EACH_VERIF(VERIF)	\
+	VERIF(VERIF_FILENAME)	\
+	VERIF(VERIF_NUMBER)	\
+	VERIF(VERIF_PREFETCH)
+
+/**
+ * enum VERIFS - Digest cache verifiers
+ * @VERIF_FILENAME: Attaches the digest list file name to the digest cache
+ * @VERIF_NUMBER: Attaches the digest list seq num suffix to the digest cache
+ * @VERIF_PREFETCH: Stores the file names of the digest lists read in a buffer
+ *
+ * This enumerator contains the verifiers evaluating the digest list used to
+ * create a digest cache.
+ */
+enum VERIFS {
+	FOR_EACH_VERIF(GENERATE_DIGEST_CACHE_ENUM)
+	VERIF__LAST
+};
+
+extern const char *const commands_str[DIGEST_CACHE__LAST];
+extern const char *const verifs_str[VERIF__LAST];
+
+#endif /* _COMMON_H */
diff --git a/tools/testing/selftests/digest_cache/config b/tools/testing/selftests/digest_cache/config
new file mode 100644
index 000000000000..b65bc2fdfb5d
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/config
@@ -0,0 +1,5 @@
+CONFIG_INTEGRITY_DIGEST_CACHE=y
+CONFIG_DIGEST_CACHE_TLV_PARSER=y
+CONFIG_KPROBES=y
+CONFIG_MODULES=y
+CONFIG_MODULE_UNLOAD=y
diff --git a/tools/testing/selftests/digest_cache/testmod/Makefile b/tools/testing/selftests/digest_cache/testmod/Makefile
new file mode 100644
index 000000000000..1ba1c7f08658
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/testmod/Makefile
@@ -0,0 +1,16 @@
+KDIR ?= ../../../../..
+
+MODULES = digest_cache_kern.ko
+
+obj-m += digest_cache_kern.o
+
+digest_cache_kern-y := kern.o ../common.o
+
+all:
+	+$(Q)$(MAKE) -C $(KDIR) M=$$PWD modules
+
+clean:
+	+$(Q)$(MAKE) -C $(KDIR) M=$$PWD clean
+
+install: all
+	+$(Q)$(MAKE) -C $(KDIR) M=$$PWD modules_install
diff --git a/tools/testing/selftests/digest_cache/testmod/kern.c b/tools/testing/selftests/digest_cache/testmod/kern.c
new file mode 100644
index 000000000000..7cd771f96dad
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/testmod/kern.c
@@ -0,0 +1,737 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Implement the kernel module to interact with the Integrity Digest Cache.
+ */
+
+#define pr_fmt(fmt) "digest_cache TESTMOD: "fmt
+#include <linux/module.h>
+#include <linux/namei.h>
+#include <linux/security.h>
+#include <linux/dynamic_debug.h>
+#include <linux/digest_cache.h>
+#include <linux/kprobes.h>
+#include <linux/hex.h>
+#include <linux/kernel_read_file.h>
+#include <crypto/hash_info.h>
+
+#include "../common.h"
+
+/**
+ * struct verif - Structure representing an Integrity Digest Cache verifier
+ * @update: Digest cache update method
+ * @read: Digest cache read method
+ * @enabled: Whether or not the verifier is enabled
+ *
+ * This structure represents an Integrity Digest Cache verifier, with the
+ * ability of attaching data to a digest cache and reading them back from it.
+ */
+struct verif {
+	int (*update)(struct file *file);
+	ssize_t (*read)(struct kobject *kobj, struct kobj_attribute *attr,
+			char *buf);
+	bool enabled;
+};
+
+static struct digest_cache *digest_cache;
+static struct file *lookup_filp;
+static enum hash_algo lookup_algo;
+static enum digest_cache_types lookup_digest_type;
+static bool kp_registered;
+static int cur_verif_index;
+static char prefetch_buf[PAGE_SIZE];
+static u64 prefetch_buf_off, found_serial;
+/* Protects concurrent prefetch buffer updates. */
+static DEFINE_SPINLOCK(prefetch_lock);
+/* Protect write/read requests (except for GET_PUT command). */
+static DEFINE_MUTEX(request_mutex);
+
+static const char * const digest_cache_types[DIGEST_CACHE_TYPE__LAST] = {
+	[DIGEST_CACHE_TYPE_CONTENT] = "content",
+	[DIGEST_CACHE_TYPE_FSVERITY] = "fsverity",
+};
+
+/**
+ * filename_update - 'Filename' verifier update method
+ * @file: Digest cache file descriptor
+ *
+ * Append the digest list file name to the digest cache associated to the
+ * passed file descriptor.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int filename_update(struct file *file)
+{
+	struct name_snapshot filename;
+	size_t flen;
+	int ret;
+
+	take_dentry_name_snapshot(&filename, file_dentry(file));
+	flen = strlen(filename.name.name);
+	if (!flen) {
+		pr_debug("Empty file name string\n");
+		release_dentry_name_snapshot(&filename);
+		return -EINVAL;
+	}
+
+	ret = digest_cache_verif_set(file, verifs_str[VERIF_FILENAME],
+				     filename.name.name, flen + 1, GFP_ATOMIC);
+	release_dentry_name_snapshot(&filename);
+	return ret;
+}
+
+/**
+ * number_update - 'Number' verifier update method
+ * @file: Digest cache file descriptor
+ *
+ * Append the digest list sequence number suffix from the file name to the
+ * digest cache associated to the passed file descriptor.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int number_update(struct file *file)
+{
+	struct name_snapshot filename;
+	unsigned long number = ULONG_MAX;
+	size_t flen;
+	int ret;
+
+	take_dentry_name_snapshot(&filename, file_dentry(file));
+	flen = strlen(filename.name.name);
+	if (!flen) {
+		pr_debug("Empty file name string\n");
+		release_dentry_name_snapshot(&filename);
+		return -EINVAL;
+	}
+
+	while (flen) {
+		if (filename.name.name[flen - 1] < '0' ||
+		    filename.name.name[flen - 1] > '9')
+			break;
+
+		flen--;
+	}
+
+	ret = kstrtoul(filename.name.name + flen, 10, &number);
+
+	release_dentry_name_snapshot(&filename);
+
+	if (ret < 0) {
+		pr_debug("Failed to convert filename %pd into number\n",
+			 file_dentry(file));
+		return ret;
+	}
+
+	return digest_cache_verif_set(file, verifs_str[VERIF_NUMBER], &number,
+				      sizeof(number), GFP_ATOMIC);
+}
+
+/**
+ * prefetch_update - 'Prefetch' verifier update method
+ * @file: Digest cache file descriptor
+ *
+ * Append the digest list file name to the prefetch buffer (not to the digest
+ * cache).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int prefetch_update(struct file *file)
+{
+	struct name_snapshot filename;
+	size_t flen;
+
+	take_dentry_name_snapshot(&filename, file_dentry(file));
+	flen = strlen(filename.name.name);
+	if (!flen) {
+		pr_debug("Empty file name string\n");
+		release_dentry_name_snapshot(&filename);
+		return -EINVAL;
+	}
+
+	spin_lock(&prefetch_lock);
+	prefetch_buf_off += scnprintf(prefetch_buf + prefetch_buf_off,
+				      sizeof(prefetch_buf) - prefetch_buf_off,
+				      "%s%s", prefetch_buf_off ? "," : "",
+				      filename.name.name);
+	spin_unlock(&prefetch_lock);
+	release_dentry_name_snapshot(&filename);
+	return 0;
+}
+
+/**
+ * filename_read - 'Filename' verifier read method
+ * @kobj: Kernel object of the sysfs interface
+ * @attr: Attributes of the kernel object
+ * @buf: Buffer to fill
+ *
+ * Read back the digest list file name from the looked up digest cache.
+ *
+ * Return: Number of bytes read on success, a negative value otherwise.
+ */
+static ssize_t filename_read(struct kobject *kobj, struct kobj_attribute *attr,
+			     char *buf)
+{
+	char filename[NAME_MAX + 1];
+	ssize_t ret;
+
+	ret = digest_cache_verif_read(found_serial, verifs_str[VERIF_FILENAME],
+				      filename, sizeof(filename), 0);
+	if (ret < 0)
+		return ret;
+
+	return sysfs_emit(buf, "%.*s", (int)ret, filename);
+}
+
+/**
+ * number_read - 'Number' verifier read method
+ * @kobj: Kernel object of the sysfs interface
+ * @attr: Attributes of the kernel object
+ * @buf: Buffer to fill
+ *
+ * Read back the sequence number suffix from the looked up digest cache.
+ *
+ * Return: Number of bytes read on success, a negative value otherwise.
+ */
+static ssize_t number_read(struct kobject *kobj, struct kobj_attribute *attr,
+			   char *buf)
+{
+	unsigned long number;
+	ssize_t ret;
+
+	ret = digest_cache_verif_read(found_serial, verifs_str[VERIF_NUMBER],
+				      &number, sizeof(number), 0);
+	if (ret < 0)
+		return ret;
+
+	return sysfs_emit(buf, "%lu", number);
+}
+
+/**
+ * prefetch_read - 'Prefetch' verifier read method
+ * @kobj: Kernel object of the sysfs interface
+ * @attr: Attributes of the kernel object
+ * @buf: Buffer to fill
+ *
+ * Read back the content of the prefetch buffer.
+ *
+ * Return: Number of bytes read on success, a negative value otherwise.
+ */
+static ssize_t prefetch_read(struct kobject *kobj, struct kobj_attribute *attr,
+			     char *buf)
+{
+	ssize_t ret;
+
+	spin_lock(&prefetch_lock);
+	ret = sysfs_emit(buf, "%.*s", (int)prefetch_buf_off, prefetch_buf);
+	memset(prefetch_buf, 0, sizeof(prefetch_buf));
+	prefetch_buf_off = 0;
+	spin_unlock(&prefetch_lock);
+	return ret;
+}
+
+static struct verif verifs_methods[] = {
+	[VERIF_FILENAME] = { .update = filename_update, .read = filename_read },
+	[VERIF_NUMBER] = { .update = number_update, .read = number_read },
+	[VERIF_PREFETCH] = { .update = prefetch_update, .read = prefetch_read },
+};
+
+/**
+ * handle_digest_cache_get_cmd - Handle the get command
+ * @data: Debug command arguments
+ * @cmd: Debug command identifier
+ * @cmd_str: Debug command string
+ *
+ * Obtain a digest cache from the passed path.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int handle_digest_cache_get_cmd(char *data, int cmd, const char *cmd_str)
+{
+	char *data_ptr = data, *path_str;
+	struct file *filp;
+	int ret;
+
+	if (digest_cache) {
+		pr_debug("Digest cache exists, doing a put\n");
+		digest_cache_put(digest_cache);
+		digest_cache = NULL;
+	}
+
+	path_str = strsep(&data_ptr, "|");
+	if (!path_str) {
+		pr_debug("No path\n");
+		return -EINVAL;
+	}
+
+	filp = filp_open(path_str, O_RDONLY, 0);
+	if (IS_ERR(filp)) {
+		pr_debug("Cannot open file %s\n", path_str);
+		return (int)PTR_ERR(filp);
+	}
+
+	digest_cache = digest_cache_get(filp);
+	ret = (digest_cache) ? 0 : -ENOENT;
+	pr_debug("digest cache get %s, ret: %d\n", path_str, ret);
+	fput(filp);
+	return ret;
+}
+
+/**
+ * handle_digest_cache_lookup_digest_cmd - Handle the lookup digest commands
+ * @data: Debug command arguments
+ * @cmd: Debug command identifier
+ * @cmd_str: Debug command string
+ *
+ * Perform a digest lookup in the digest cache created from the given path.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int handle_digest_cache_lookup_digest_cmd(char *data, int cmd,
+						 const char *cmd_str)
+{
+	char *data_ptr = data, *path_str, *algo_str, *digest_str;
+	char *algo_digest_str, *digest_type_str;
+	u8 digest[MAX_DIGEST_SIZE];
+	struct file *filp;
+	int ret, algo, digest_type;
+
+	if (cmd == DIGEST_CACHE_LOOKUP_DIGEST_NORETRY && !digest_cache) {
+		pr_debug("No digest cache\n");
+		return -ENOENT;
+	}
+
+	path_str = strsep(&data_ptr, "|");
+	if (!path_str) {
+		pr_debug("No path\n");
+		return -EINVAL;
+	}
+
+	algo_digest_str = strsep(&data_ptr, "|");
+
+	algo_str = strsep(&algo_digest_str, ":");
+	digest_str = algo_digest_str;
+
+	digest_type_str = strsep(&data_ptr, "|");
+	if (!algo_str || !digest_str || !digest_type_str) {
+		pr_debug("No algo or digest or digest type\n");
+		return -EINVAL;
+	}
+
+	algo = match_string(hash_algo_name, HASH_ALGO__LAST, algo_str);
+	if (algo < 0) {
+		pr_debug("Unknown algorithm %s\n", algo_str);
+		return algo;
+	}
+
+	lookup_algo = algo;
+
+	digest_type = match_string(digest_cache_types, DIGEST_CACHE_TYPE__LAST,
+				   digest_type_str);
+	if (digest_type < 0) {
+		pr_debug("Unknown digest type %s\n", digest_type_str);
+		return digest_type;
+	}
+
+	lookup_digest_type = digest_type;
+
+	ret = hex2bin(digest, digest_str, hash_digest_size[algo]);
+	if (ret < 0) {
+		pr_debug("Invalid digest %s:%s\n", algo_str, digest_str);
+		return ret;
+	}
+
+	filp = filp_open(path_str, O_RDONLY, 0);
+	if (IS_ERR(filp)) {
+		pr_debug("Cannot open file %s\n", path_str);
+		return (int)PTR_ERR(filp);
+	}
+
+	ret = -ENOENT;
+
+	if (cmd == DIGEST_CACHE_LOOKUP_DIGEST_NORETRY) {
+		ret = digest_cache_lookup_digest_noretry(filp, digest_cache,
+							 digest, algo,
+							 digest_type,
+							 &found_serial);
+		if (ret < 0)
+			found_serial = 0;
+	} else {
+		found_serial = digest_cache_lookup_digest(filp, digest, algo,
+							  digest_type);
+	}
+
+	/* Revalidation refers to the last lookup. */
+	if (lookup_filp)
+		fput(lookup_filp);
+
+	lookup_filp = filp;
+
+	if (found_serial)
+		ret = 0;
+
+	pr_debug("%s:%s digest_cache_lookup_digest%s %s, ret: %d\n", algo_str,
+		 digest_str, (cmd == DIGEST_CACHE_LOOKUP_DIGEST_NORETRY) ?
+		 "_noretry" : "", path_str, ret);
+	return ret;
+}
+
+/**
+ * handle_digest_cache_lookup_revalidate_cmd - Handle the lookup revalidate cmd
+ *
+ * Revalidate the currently found digest cache from its serial.
+ *
+ * Return: Zero if no revalidation is necessary, -EAGAIN otherwise.
+ */
+static int handle_digest_cache_lookup_revalidate_cmd(void)
+{
+	bool revalidate = true;
+	int ret;
+
+	if (lookup_filp)
+		revalidate = digest_cache_lookup_revalidate(lookup_filp,
+							    lookup_algo,
+							    lookup_digest_type,
+							    found_serial, true);
+
+	ret = (revalidate) ? -EAGAIN : 0;
+
+	pr_debug("digest cache lookup revalidate, ret: %d\n", ret);
+	return ret;
+}
+
+/**
+ * handle_digest_cache_put_cmd - Handle the put command
+ * @data: Debug command arguments
+ * @cmd: Debug command identifier
+ * @cmd_str: Debug command string
+ *
+ * Release the requested digest cache.
+ *
+ * Return: Zero.
+ */
+static int handle_digest_cache_put_cmd(char *data, int cmd, const char *cmd_str)
+{
+	if (digest_cache) {
+		digest_cache_put(digest_cache);
+		digest_cache = NULL;
+	}
+
+	pr_debug("digest cache put, ret: %d\n", 0);
+	return 0;
+}
+
+/**
+ * handle_digest_cache_verif_cmd - Handle the verif commands
+ * @data: Debug command arguments
+ * @cmd: Debug command identifier
+ * @cmd_str: Debug command string
+ *
+ * Enable, disable or set a verifier.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int handle_digest_cache_verif_cmd(char *data, int cmd,
+					 const char *cmd_str)
+{
+	char *data_ptr = data, *verif_name_str;
+	int verif_index;
+
+	if (!kp_registered)
+		return -EOPNOTSUPP;
+
+	verif_name_str = strsep(&data_ptr, "|");
+	if (!verif_name_str) {
+		pr_debug("No verifier name\n");
+		return -EINVAL;
+	}
+
+	verif_index = match_string(verifs_str, ARRAY_SIZE(verifs_str),
+				   verif_name_str);
+	if (verif_index < 0) {
+		pr_debug("Unknown verifier name %s\n", verif_name_str);
+		return verif_index;
+	}
+
+	if (cmd == DIGEST_CACHE_ENABLE_VERIF)
+		WRITE_ONCE(verifs_methods[verif_index].enabled, true);
+	else if (cmd == DIGEST_CACHE_DISABLE_VERIF)
+		WRITE_ONCE(verifs_methods[verif_index].enabled, false);
+	else
+		cur_verif_index = verif_index;
+
+	pr_debug("digest cache %s %s, ret: %d\n", cmd_str, verif_name_str,
+		 0);
+	return 0;
+}
+
+/**
+ * handle_digest_cache_get_put_cmd - Handle the get_put command
+ * @data: Debug command arguments
+ * @cmd: Debug command identifier
+ * @cmd_str: Debug command string
+ *
+ * Get and put a digest cache.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int handle_digest_cache_get_put_cmd(char *data, int cmd,
+					   const char *cmd_str)
+{
+	struct digest_cache *tmp_digest_cache;
+	char *data_ptr = data, *path_str;
+	struct file *filp;
+	int ret = -ENOENT;
+
+	path_str = strsep(&data_ptr, "|");
+	if (!path_str) {
+		pr_debug("No path\n");
+		return -EINVAL;
+	}
+
+	filp = filp_open(path_str, O_RDONLY, 0);
+	if (IS_ERR(filp)) {
+		pr_debug("Cannot open file %s\n", path_str);
+		return (int)PTR_ERR(filp);
+	}
+
+	tmp_digest_cache = digest_cache_get(filp);
+	if (tmp_digest_cache) {
+		digest_cache_put(tmp_digest_cache);
+		ret = 0;
+	}
+	fput(filp);
+	pr_debug("digest cache get_put %s, ret: %d\n", path_str, ret);
+	return ret;
+}
+
+/**
+ * digest_cache_debug_store - Write method of the debug interface
+ * @kobj: Kernel object of the sysfs interface
+ * @attr: Attributes of the kernel object
+ * @buf: Buffer with the new path
+ * @buf_len: Length of @buf
+ *
+ * Parse the command received from the user application and execute it.
+ *
+ * All the commands except DIGEST_CACHE_GET_PUT are serialized with the
+ * request_mutex lock.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static ssize_t digest_cache_debug_store(struct kobject *kobj,
+					struct kobj_attribute *attr,
+					const char *buf, size_t buf_len)
+{
+	char *data, *data_ptr, *cmd_str;
+	int ret, cmd;
+
+	data = kstrndup(buf, buf_len, GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data_ptr = data;
+
+	cmd_str = strsep(&data_ptr, "|");
+	if (!cmd_str) {
+		pr_debug("No command\n");
+		ret = -EINVAL;
+		goto out;
+	}
+
+	cmd = match_string(commands_str, DIGEST_CACHE__LAST, cmd_str);
+	if (cmd < 0) {
+		pr_debug("Unknown command %s\n", cmd_str);
+		ret = cmd;
+		goto out;
+	}
+
+	if (cmd != DIGEST_CACHE_GET_PUT)
+		mutex_lock(&request_mutex);
+
+	switch (cmd) {
+	case DIGEST_CACHE_GET:
+		ret = handle_digest_cache_get_cmd(data_ptr, cmd, cmd_str);
+		break;
+	case DIGEST_CACHE_LOOKUP_DIGEST_NORETRY:
+		fallthrough;
+	case DIGEST_CACHE_LOOKUP_DIGEST:
+		ret = handle_digest_cache_lookup_digest_cmd(data_ptr, cmd,
+							    cmd_str);
+		break;
+	case DIGEST_CACHE_LOOKUP_REVALIDATE:
+		ret = handle_digest_cache_lookup_revalidate_cmd();
+		break;
+	case DIGEST_CACHE_PUT:
+		ret = handle_digest_cache_put_cmd(data_ptr, cmd, cmd_str);
+		break;
+	case DIGEST_CACHE_ENABLE_VERIF:
+	case DIGEST_CACHE_DISABLE_VERIF:
+		if (!kp_registered) {
+			ret = -EOPNOTSUPP;
+			break;
+		}
+
+		spin_lock(&prefetch_lock);
+		memset(prefetch_buf, 0, sizeof(prefetch_buf));
+		prefetch_buf_off = 0;
+		spin_unlock(&prefetch_lock);
+		fallthrough;
+	case DIGEST_CACHE_SET_VERIF:
+		ret = handle_digest_cache_verif_cmd(data_ptr, cmd, cmd_str);
+		break;
+	case DIGEST_CACHE_GET_PUT:
+		ret = handle_digest_cache_get_put_cmd(data_ptr, cmd, cmd_str);
+		break;
+	default:
+		ret = -EINVAL;
+		break;
+	}
+
+	if (cmd != DIGEST_CACHE_GET_PUT)
+		mutex_unlock(&request_mutex);
+out:
+	kfree(data);
+
+	pr_debug("Return: %d\n", ret);
+
+	if (ret < 0)
+		return ret;
+
+	return (ssize_t)buf_len;
+}
+
+/**
+ * digest_cache_debug_show - Read method of the debug interface
+ * @kobj: Kernel object of the sysfs interface
+ * @attr: Attributes of the kernel object
+ * @buf: Buffer to fill
+ *
+ * Execute the read method of the currently selected verifier (through the
+ * cur_verif_index variable). The selected method is executed under the
+ * request_mutex lock.
+ *
+ * Return: Number of bytes emitted on success, a negative value otherwise.
+ */
+static ssize_t digest_cache_debug_show(struct kobject *kobj,
+				       struct kobj_attribute *attr, char *buf)
+{
+	ssize_t ret;
+
+	mutex_lock(&request_mutex);
+	ret = verifs_methods[cur_verif_index].read(kobj, attr, buf);
+	mutex_unlock(&request_mutex);
+	return ret;
+}
+
+#ifdef CONFIG_HAVE_REGS_AND_STACK_ACCESS_API
+
+/**
+ * kernel_post_read_file_hook - Test kernel_post_read_file security hook
+ * @p: Kprobe structure
+ * @regs: Kprobe registers
+ *
+ * Implement a kernel_post_read_file security hook and attach it with kprobe,
+ * to act as an Integrity Provider for the Integrity Digest Cache. Call the
+ * update method of the currently enabled verifiers.
+ *
+ * Return: Zero.
+ */
+static int __kprobes
+kernel_post_read_file_hook(struct kprobe *p __always_unused,
+			   struct pt_regs *regs)
+{
+	struct file *file = (struct file *)regs_get_kernel_argument(regs, 0);
+	enum kernel_read_file_id id = regs_get_kernel_argument(regs, 3);
+	int ret, i;
+
+	if (id != READING_DIGEST_LIST)
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(verifs_methods); i++) {
+		if (!READ_ONCE(verifs_methods[i].enabled))
+			continue;
+
+		ret = verifs_methods[i].update(file);
+		if (ret < 0)
+			return 0;
+	}
+
+	return 0;
+}
+
+#endif
+
+static struct kprobe kp = {
+	.symbol_name = "security_kernel_post_read_file",
+};
+
+static struct kobj_attribute debug_attr = __ATTR_RW_MODE(digest_cache_debug,
+							 0600);
+
+/**
+ * digest_cache_debug_init - Initialize the debugging module
+ *
+ * Initialize the debugging module.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int __init digest_cache_debug_init(void)
+{
+	int ret;
+
+#ifdef CONFIG_HAVE_REGS_AND_STACK_ACCESS_API
+	kp.pre_handler = kernel_post_read_file_hook;
+
+	ret = register_kprobe(&kp);
+	if (ret < 0) {
+		pr_err("register_kprobe failed, returned %d\n", ret);
+		return ret;
+	}
+
+	kp_registered = true;
+#else
+	pr_warn("No CONFIG_HAVE_REGS_AND_STACK_ACCESS_API, verifiers unavailable\n");
+#endif
+	ret = sysfs_create_file(kernel_kobj, &debug_attr.attr);
+	if (ret < 0) {
+		pr_err("Failed to create debug interface, ret: %d\n", ret);
+		if (kp_registered)
+			unregister_kprobe(&kp);
+	}
+
+	return ret;
+}
+
+/**
+ * digest_cache_debug_fini - Deinitialize the debugging module
+ *
+ * Deinitialize the debugging module.
+ */
+static void __exit digest_cache_debug_fini(void)
+{
+	sysfs_remove_file(kernel_kobj, &debug_attr.attr);
+
+	if (kp_registered) {
+		unregister_kprobe(&kp);
+		pr_debug("kprobe at %p unregistered\n", kp.addr);
+	}
+
+	if (digest_cache) {
+		digest_cache_put(digest_cache);
+		digest_cache = NULL;
+	}
+
+	if (lookup_filp) {
+		fput(lookup_filp);
+		lookup_filp = NULL;
+	}
+}
+
+module_init(digest_cache_debug_init);
+module_exit(digest_cache_debug_fini);
+MODULE_AUTHOR("Roberto Sassu <roberto.sassu@huawei.com>");
+MODULE_DESCRIPTION("Kernel module for testing Integrity Digest Cache");
+MODULE_LICENSE("Dual MIT/GPL");
-- 
2.43.0

