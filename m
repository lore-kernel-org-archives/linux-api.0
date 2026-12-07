Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655577;
	b=D0hQ5bVVYjO1bZ8LxxvFHAnbrTE4Z1/8MSKne+Z/AycPwJ/7KS0h6qqzZq48lI8fOkgG
	 8Wk2mSsitFF4mx/o7U02snJMK+wJGerT8bJ8QAIDUEGWyeB2dclrwaywvBTQnXxWykNht
	 whhyN9sqZIX5+FpoDm7Jhlxv+ODo7jf6hYzkCaXTbEt+SpXbKLPkXcPUm9A/VEEj2sdA7
	 esXaA8UQ6o8YYTJbbE5B8zdFE7cXzcv3U4WXoxcismaeOtffd3Z4mjWHPq0iGK51A88K/
	 jXwH6V0rgf7BogX45i1n0Us5Sxmi5/Fa3YR2PwyRo6mWZg1c1imojoKrDcQBXofiyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655577;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EsgZgaVxvOd+DbLsY2uWB+E/5zXPX3r0o6/DS3HPF4A=;
	b=uZAxwI2BwRb17ZK3FYo1W4ttkO/SNckszrV2Lf8xL+9+8PqW/LrU8N2G4+WJpq3nX27p
	 AAm7M7V47b6bddgPoE2GG1RRjH7RR4rX2Er42UCSAlkuRuEzyI3qTKhDciJFRgYuygPI8
	 bfGlw2Odx6vpArQQnQBetnBSsDnNh1I0RxD/88wtoRZQMIFIwOelVBdWmgYvD9zUBo1gy
	 7ulhP19BjqyViTNJKDwIdXLSvGF7qxM/pheW66Y9DVNj6dkFgRPLKQ1ByNA93VX/Tih11
	 cs4i6HXvHjOr8hCeCVWweVxc//vDJmVMrwt/hk1DnCOi7EFRLNsUGkWWWTB2gWnuvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2283C606A333;
	Mon,  7 Dec 2026 14:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2283C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjlbR2W82z1HCL6;
	Mon,  7 Dec 2026 22:58:27 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id AE0D940009;
	Mon,  7 Dec 2026 22:59:28 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0D2lWW4yRZrKgYDAA--.2440S2;
	Mon, 07 Dec 2026 15:59:28 +0100 (CET)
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
Subject: [PATCH v7 09/20] digest_cache: Allow registration of digest list parsers
Date: Mon,  7 Dec 2026 15:53:11 +0100
Message-ID: <20261207145329.405000-7-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:2hC2B0D2lWW4yRZrKgYDAA--.2440S2
X-Coremail-Antispam: 1UD129KBjvAXoWfGr4xAryxJF43WFWUXry7ZFb_yoW8Xw1DWo
	Za9F4UWw18u3429F1kCF1xAay3W39Yqw1rAr93WrW5Z3W8Ary5J3ZrCa1UXayUJr48GrZx
	Ar1xXw4UJa1rJr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUY37kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4
	AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF
	7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6x
	kF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02
	F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVW8JVWxJwAm72CE4I
	kC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7Cj
	xVAaw2AFwI0_Wrv_ZF1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2
	IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v2
	6rWY6r4UJwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW0oVCq3bIYCTnIWIevJa73Uj
	IFyTuYvjxUa1xRDUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAGDWsWKetcmgACsy

From: Roberto Sassu <roberto.sassu@huawei.com>

Allow kernel modules to register/deregister new digest list parsers,
respectively through digest_cache_register_parser() and
digest_cache_unregister_parser().

Those functions pass the new digest_list_parser structure holding the
linked list pointers, the parser name and a parsing function with the new
type parser_func.

Introduce digest_cache_parse_digest_list(), which determines the desired
parser from the file name, looks up the parser among the registered ones
with lookup_get_parser() (with retry, after trying to load it from a kernel
module), calls the parser-specific function along with the digest list data
read by the kernel, and finally releases the kernel module reference with
put_parser().

Parsers must only process the digest list data passed by the Integrity
Digest Cache, and must not access the filesystem (e.g. by calling
kernel_read_file()).

The expected digest list file name format is:

[<seq num>-]<digest list format>-<digest list name>

<seq num>- is an optional prefix to impose in which order digest lists in
a directory should be parsed.

Introduce load_parser() to allow a process with CAP_SYS_MODULE to find and
load a kernel module containing a parser for the requested digest list
format (compressed kernel modules are supported). Kernel modules are
searched in /lib/modules/<kernel release>/kernel/fs/digest_cache/parsers in
the init mount namespace, and the files must be regular files.
load_parser() tries both the file name with the compress suffix, and
without if the file is not found.

load_parser() calls ksys_finit_module() to load a kernel module directly
from the kernel. request_module() cannot be used at this point, since the
reference digests of modprobe and the linked libraries (required for IMA
appraisal) might not be yet available, resulting in modprobe execution
being denied.

When load_parser() opens the kernel module, recursion into the Integrity
Digest Cache is avoided by opening the file descriptor with the
digest_cache_cred credentials obtained at initialization time.

If the process does not have CAP_SYS_MODULE, the digest cache creation
fails with the transient error -EAGAIN, so that creation can be attempted
again with a process with enough privileges.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Kconfig      |   7 +-
 fs/digest_cache/Makefile     |   2 +-
 fs/digest_cache/internal.h   |   4 +
 fs/digest_cache/parsers.c    | 308 +++++++++++++++++++++++++++++++++++
 include/linux/digest_cache.h |  42 +++++
 5 files changed, 361 insertions(+), 2 deletions(-)
 create mode 100644 fs/digest_cache/parsers.c

diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
index 0bb3611cf220..61571afd9939 100644
--- a/fs/digest_cache/Kconfig
+++ b/fs/digest_cache/Kconfig
@@ -2,6 +2,7 @@
 config INTEGRITY_DIGEST_CACHE
 	bool "Integrity Digest Cache"
 	select FSNOTIFY
+	select MODULE_DECOMPRESS if MODULE_COMPRESS
 	help
 	  This option enables a new component able to maintain a per inode cache
 	  of reference digests extracted from digest list files. It allows its
@@ -10,7 +11,11 @@ config INTEGRITY_DIGEST_CACHE
 
 	  Digests can be extracted from supported data formats (e.g. a
 	  TLV-based format). Support for more formats can be added through
-	  third-party kernel modules.
+	  third-party kernel modules, named <format>.ko and installed in
+	  /lib/modules/<kernel ver>/kernel/fs/digest_cache/parsers, either
+	  compressed with the configured algorithm, or uncompressed
+	  (e.g. make M=<dir> INSTALL_MOD_DIR=kernel/fs/digest_cache/parsers
+	  modules_install).
 
 config DIGEST_CACHE_DEFAULT_PATH
 	string "Default path of the digest lists"
diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index 77c2015dd47e..86dcb472fd97 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -4,4 +4,4 @@
 
 obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
 
-digest_cache-y := main.o new.o sysfs.o htable.o
+digest_cache-y := main.o new.o sysfs.o htable.o parsers.o
diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
index 89a241e88b6d..dbbf05677e2c 100644
--- a/fs/digest_cache/internal.h
+++ b/fs/digest_cache/internal.h
@@ -200,4 +200,8 @@ int __init digest_cache_sysfs_init(void);
 /* htable.c */
 void digest_cache_htable_free(struct digest_cache *digest_cache);
 
+/* parsers.c */
+int digest_cache_parse_digest_list(struct digest_cache *digest_cache,
+				   const u8 *data, size_t data_len);
+
 #endif /* _DIGEST_CACHE_INTERNAL_H */
diff --git a/fs/digest_cache/parsers.c b/fs/digest_cache/parsers.c
new file mode 100644
index 000000000000..1726f447e794
--- /dev/null
+++ b/fs/digest_cache/parsers.c
@@ -0,0 +1,308 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2024-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Implement the code to register digest list parsers.
+ */
+
+#define pr_fmt(fmt) "digest_cache: "fmt
+#include <linux/namei.h>
+#include <uapi/linux/module.h>
+#include <linux/capability.h>
+#include <linux/user_namespace.h>
+#include <linux/syscalls.h>
+#include <linux/vmalloc.h>
+#include <linux/fs_struct.h>
+#include <linux/init_task.h>
+#include <generated/utsrelease.h>
+
+#include "internal.h"
+
+#define PARSERS_DIR \
+	"/lib/modules/" UTS_RELEASE "/kernel/fs/digest_cache/parsers"
+
+static DEFINE_RWLOCK(parsers_rwlock);
+static LIST_HEAD(parsers);
+
+/**
+ * load_parser - Load kernel module containing a parser
+ * @name: Name of the parser to load
+ * @name_len: Length of @name
+ *
+ * This function opens a kernel module file in
+ * /lib/modules/<kernel release>/kernel/fs/digest_cache/parsers (tries both
+ * with the compress suffix and without), and executes ksys_finit_module() to
+ * load the kernel module. After kernel module initialization, the parser
+ * should be found in the linked list of parsers.
+ *
+ * Return: Zero if kernel module is loaded, a negative value otherwise.
+ */
+static int load_parser(const char *name, size_t name_len)
+{
+	const char *compress_suffix = "";
+	char *parser_path;
+	struct file *file;
+	struct path path;
+	int ret = 0, flags = 0;
+
+	/* Must be kept in sync with kernel/module/Kconfig. */
+	if (IS_ENABLED(CONFIG_MODULE_COMPRESS_GZIP))
+		compress_suffix = ".gz";
+	else if (IS_ENABLED(CONFIG_MODULE_COMPRESS_XZ))
+		compress_suffix = ".xz";
+	else if (IS_ENABLED(CONFIG_MODULE_COMPRESS_ZSTD))
+		compress_suffix = ".zst";
+
+	if (strlen(compress_suffix))
+		flags |= MODULE_INIT_COMPRESSED_FILE;
+
+	parser_path = kasprintf(GFP_KERNEL, "%s/%.*s.ko%s", PARSERS_DIR,
+				(int)name_len, name, compress_suffix);
+	if (!parser_path)
+		return -ENOMEM;
+
+	scoped_with_init_fs()
+		ret = kern_path(parser_path, 0, &path);
+	if (ret == -ENOENT && flags) {
+		parser_path[strlen(parser_path) -
+			    strlen(compress_suffix)] = '\0';
+		scoped_with_init_fs()
+			ret = kern_path(parser_path, 0, &path);
+		if (!ret)
+			flags &= ~MODULE_INIT_COMPRESSED_FILE;
+	}
+
+	if (ret < 0) {
+		pr_debug("Cannot access %s\n", parser_path);
+		goto out;
+	}
+
+	if (!S_ISREG(d_backing_inode(path.dentry)->i_mode)) {
+		ret = -EINVAL;
+		goto out_path;
+	}
+
+	/* No recursion, digest_cache_get() rejects fds opened by us. */
+	file = kernel_file_open(&path, O_RDONLY, digest_cache_cred);
+	if (IS_ERR(file)) {
+		pr_debug("Cannot open %s\n", parser_path);
+		ret = PTR_ERR(file);
+		goto out_path;
+	}
+
+	ret = ksys_finit_module(file, "", flags);
+	if (ret < 0)
+		pr_debug("Cannot load module %s\n", parser_path);
+
+	fput(file);
+out_path:
+	path_put(&path);
+out:
+	kfree(parser_path);
+	return ret;
+}
+
+/**
+ * lookup_get_parser - Lookup and get parser among registered ones
+ * @name: Name of the parser to search
+ * @name_len: Length of @name
+ *
+ * This function searches a parser among the registered ones, and returns it
+ * to the caller, after incrementing the kernel module reference count.
+ *
+ * Must be called with parsers_rwlock held for reading.
+ *
+ * Return: A parser structure if parser is found and available, NULL otherwise.
+ */
+static struct digest_list_parser *lookup_get_parser(const char *name,
+						    size_t name_len)
+{
+	struct digest_list_parser *entry, *found = NULL;
+
+	list_for_each_entry(entry, &parsers, list) {
+		if (name_len == strlen(entry->name) &&
+		    !strncmp(entry->name, name, name_len) &&
+		    try_module_get(entry->owner)) {
+			found = entry;
+			break;
+		}
+	}
+
+	return found;
+}
+
+/**
+ * put_parser - Put parser
+ * @parser: Parser to put
+ *
+ * This function decreases the kernel module reference count.
+ */
+static void put_parser(struct digest_list_parser *parser)
+{
+	module_put(parser->owner);
+}
+
+/**
+ * digest_cache_parse_digest_list - Parse a digest list
+ * @digest_cache: Digest cache
+ * @data: Data to parse
+ * @data_len: Length of @data
+ *
+ * This function selects a parser for a digest list depending on its file name,
+ * and calls the appropriate parsing function. It expects the file name to be
+ * in the format: [<seq num>-]<digest list format>-<digest list name>.
+ * <seq num>- is optional.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int digest_cache_parse_digest_list(struct digest_cache *digest_cache,
+				   const u8 *data, size_t data_len)
+{
+	char *filename, *format, *next_sep;
+	struct digest_list_parser *parser;
+	char *path_str = digest_cache->path_str;
+	size_t format_len;
+	bool retried = false, mod_capable = false;
+	int ret = -EINVAL;
+
+	filename = strrchr(path_str, '/');
+	if (!filename)
+		return ret;
+
+	/*
+	 * Since no digest list parser name starts with a digit (forbidden),
+	 * this is a reliable way to detect if <seq num> has been prepended to
+	 * the digest list file name.
+	 */
+	for (format = ++filename; *format >= '0' && *format <= '9'; format++)
+		;
+
+	if (format != filename) {
+		if (*format != '-')
+			return ret;
+
+		format++;
+	}
+
+	next_sep = strchr(format, '-');
+	if (!next_sep)
+		return ret;
+
+	format_len = next_sep - format;
+	if (!format_len) {
+		pr_debug("Format length must be greater than zero\n");
+		return ret;
+	}
+
+	pr_debug("Parsing %s, format: %.*s, size: %zd\n", path_str,
+		 (int)format_len, format, data_len);
+retry:
+	read_lock(&parsers_rwlock);
+	parser = lookup_get_parser(format, format_len);
+	read_unlock(&parsers_rwlock);
+
+	if (!parser && !retried) {
+		mod_capable = ns_capable_noaudit(&init_user_ns, CAP_SYS_MODULE);
+		if (mod_capable) {
+			ret = load_parser(format, format_len);
+			if (ret < 0 && ret != -EEXIST)
+				return ret;
+
+			retried = true;
+			goto retry;
+		}
+	}
+
+	if (!parser) {
+		pr_debug("Digest list parser %.*s not found%s\n",
+			 (int)format_len, format,
+			 mod_capable ? "" : " (cannot load module)");
+		return mod_capable ? -ENOENT : -EAGAIN;
+	}
+
+	ret = parser->func(digest_cache, data, data_len);
+	put_parser(parser);
+
+	return ret;
+}
+
+/**
+ * digest_cache_parser_name_valid - Check if the parser name is valid
+ * @name: Parser name
+ * @name_len: Length of @name
+ *
+ * This function checks if the passed parser name is valid.
+ *
+ * Return: True if the passed parser name is valid, false otherwise.
+ */
+static bool digest_cache_parser_name_valid(const char *name,
+					   unsigned int name_len)
+{
+	if ((name[0] >= '0' && name[0] <= '9') || strchr(name, '-')) {
+		pr_debug("Digest list parser name \'%s\' cannot start with a digit and cannot contain '-'\n",
+			 name);
+		return false;
+	}
+
+	if (name_len >= PARSER_MAX_NAME_LENGTH) {
+		pr_debug("Parser name \'%s\' too long, current: %u, max: %d\n",
+			 name, name_len, PARSER_MAX_NAME_LENGTH);
+		return false;
+	}
+
+	return true;
+}
+
+/**
+ * digest_cache_register_parser - Register new parser
+ * @parser: Parser structure to register
+ *
+ * This function searches the parser name among the registered ones and, if not
+ * found, appends the parser to the linked list of parsers.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int digest_cache_register_parser(struct digest_list_parser *parser)
+{
+	unsigned int name_len = strlen(parser->name);
+	struct digest_list_parser *p;
+	int ret = 0;
+
+	if (!digest_cache_parser_name_valid(parser->name, name_len))
+		return -EINVAL;
+
+	write_lock(&parsers_rwlock);
+	p = lookup_get_parser(parser->name, name_len);
+	if (p) {
+		put_parser(p);
+		ret = -EEXIST;
+		goto out;
+	}
+
+	list_add_tail(&parser->list, &parsers);
+out:
+	pr_debug("Digest list parser \'%s\' %s registered\n", parser->name,
+		 (ret < 0) ? "cannot be" : "successfully");
+	write_unlock(&parsers_rwlock);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(digest_cache_register_parser);
+
+/**
+ * digest_cache_unregister_parser - Unregister parser
+ * @parser: Parser structure to unregister
+ *
+ * This function removes the passed parser from the linked list of parsers.
+ */
+void digest_cache_unregister_parser(struct digest_list_parser *parser)
+{
+	write_lock(&parsers_rwlock);
+	list_del(&parser->list);
+	write_unlock(&parsers_rwlock);
+
+	pr_debug("Digest list parser \'%s\' successfully unregistered\n",
+		 parser->name);
+}
+EXPORT_SYMBOL_GPL(digest_cache_unregister_parser);
diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
index 9d6faf3199e7..cd5c1dc9f26b 100644
--- a/include/linux/digest_cache.h
+++ b/include/linux/digest_cache.h
@@ -13,6 +13,8 @@
 #include <linux/fs.h>
 #include <crypto/hash_info.h>
 
+#define PARSER_MAX_NAME_LENGTH 64
+
 struct digest_cache;
 
 /**
@@ -29,6 +31,33 @@ enum digest_cache_types {
 	DIGEST_CACHE_TYPE__LAST
 };
 
+/**
+ * typedef parser_func - Function to parse digest lists
+ * @digest_cache: Digest cache digests are added to
+ * @data: Digest list data
+ * @data_len: Length of @data
+ *
+ * Define a function type to parse digest lists.
+ */
+typedef int (*parser_func)(struct digest_cache *digest_cache, const u8 *data,
+			   size_t data_len);
+
+/**
+ * struct digest_list_parser - Structure to parse digest lists
+ * @list: Linked list
+ * @owner: Kernel module owning the parser
+ * @name: Parser name (must match the format in the digest list file name)
+ * @func: Function pointer for parsing
+ *
+ * This structure stores a function pointer to parse a digest list.
+ */
+struct digest_list_parser {
+	struct list_head list;
+	struct module *owner;
+	const char *name;
+	parser_func func;
+};
+
 #ifdef CONFIG_INTEGRITY_DIGEST_CACHE
 /* Debug API */
 struct digest_cache *digest_cache_get(struct file *file_user);
@@ -56,6 +85,8 @@ digest_cache_htable_lookup(struct file *file_user,
 			   struct digest_cache *digest_cache,
 			   const u8 *digest, enum hash_algo algo,
 			   enum digest_cache_types type);
+int digest_cache_register_parser(struct digest_list_parser *parser);
+void digest_cache_unregister_parser(struct digest_list_parser *parser);
 
 #else
 
@@ -113,5 +144,16 @@ digest_cache_htable_lookup(struct file *file_user,
 	return NULL;
 }
 
+static inline int
+digest_cache_register_parser(struct digest_list_parser *parser)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void
+digest_cache_unregister_parser(struct digest_list_parser *parser)
+{
+}
+
 #endif /* CONFIG_INTEGRITY_DIGEST_CACHE */
 #endif /* _LINUX_DIGEST_CACHE_H */
-- 
2.43.0

