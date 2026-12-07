Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656126;
	b=oRMuRItnTEt9tjdDYqqaQnrzkY4M3q3OmGGE0hGCNRgJoqhHRiUCAPJiW90k8QhOfGKd
	 DiK5u+ibmnoB0c+oelfQfpp/gNTWBGET3mYBIU6HC2iPft3MR6IMnBzhYdnqGAhlRZdtk
	 Gyq5tD9dsPBqdoZQTvFxX20zbEzWapjNBgOsOJNtVgpge2OtrdME13xpZmg91vv75p5tM
	 PnjtLmwytFryedUVi8rxKxvvbEy21IYTE1OJY/sQux+Cb6VoGB/lOdxVwxUHVCnrWtfr9
	 +SqNE7YQ+99+WWhZTv1idmiJI16UUl926TXR9cwyEf7Js1jaJ4m3RiwqRQydHLb8M5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656126;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=l3vD2iDlvissfm6+UJQ2ujcGkozjsGIjojb7mxbuTC4=;
	b=ChLVlsBl3OeIedBjcNbu5+bgIyf9s4a6IvfVGYVtn6ahHzvj0JGZU6d4gGZGLg6s64F1
	 rkCr1uOoICU4tOW029nU6kF4fUoDpqIiUeG+6bqs0L6lam90LWqPTCJknqMOUvycC6hJ2
	 UugrBF1aMETJtEImY4unKmno+G/RaXdqPwUW0nxkDUs1w0MhFW6N4+LB4MN06N9UrpzFE
	 W05v2h63X2AqTMHWw+NMSgJwOrJNRjsZHS6gym42zzAkkb1X+0m1BfRD0HurTEi1uzF2S
	 Ph1Yttzi+xbYky/NpqyYeRUDVHeB7x3UenfC1/9npymdJsrKklNbJjGCcOTubOHk5lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C70F606A33F;
	Mon,  7 Dec 2026 15:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C70F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjlnz0gfNz1HCW4;
	Mon,  7 Dec 2026 23:07:35 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 6DDF6404A2;
	Mon,  7 Dec 2026 23:08:36 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0C2r97ZyxZrVeACAA--.2322S2;
	Mon, 07 Dec 2026 16:08:35 +0100 (CET)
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
Subject: [PATCH v7 19/20] selftests/digest_cache: Add selftests for the Integrity Digest Cache
Date: Mon,  7 Dec 2026 15:53:21 +0100
Message-ID: <20261207145329.405000-17-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:nRC2B0C2r97ZyxZrVeACAA--.2322S2
X-Coremail-Antispam: 1UD129KBjvAXoWDKw1UKF17tF4fWF1Dtr1fZwb_yoWfWr13Go
	Za9r4UJw1rJw17uFWDCF13Ja45Ga13t34UCryrXF4qqF1rJF48Kas2ka1UX34DW3yFgF9I
	vr92q343ArWxtrZ7n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAGDWsWKetdQQAAsq

From: Roberto Sassu <roberto.sassu@huawei.com>

Add tests to verify the correctness of the Integrity Digest Cache, in
all_test.c. Also add the digest information in common_user.c, and the
digest list generator in generators.c.

The test program loads and unloads the digest_cache_kern.ko kernel module,
which is expected to be in the current directory.

The tests which require verification data are skipped if the kernel does
not have CONFIG_HAVE_REGS_AND_STACK_ACCESS_API enabled.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 .../testing/selftests/digest_cache/.gitignore |    1 +
 tools/testing/selftests/digest_cache/Makefile |    8 +-
 .../testing/selftests/digest_cache/all_test.c | 2327 +++++++++++++++++
 tools/testing/selftests/digest_cache/common.h |   75 +
 .../selftests/digest_cache/common_user.c      |   83 +
 .../selftests/digest_cache/common_user.h      |   39 +
 .../selftests/digest_cache/generators.c       |  261 ++
 .../selftests/digest_cache/generators.h       |   45 +
 8 files changed, 2837 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/digest_cache/.gitignore
 create mode 100644 tools/testing/selftests/digest_cache/all_test.c
 create mode 100644 tools/testing/selftests/digest_cache/common_user.c
 create mode 100644 tools/testing/selftests/digest_cache/common_user.h
 create mode 100644 tools/testing/selftests/digest_cache/generators.c
 create mode 100644 tools/testing/selftests/digest_cache/generators.h

diff --git a/tools/testing/selftests/digest_cache/.gitignore b/tools/testing/selftests/digest_cache/.gitignore
new file mode 100644
index 000000000000..bd68f6c3fd07
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/.gitignore
@@ -0,0 +1 @@
+/*_test
diff --git a/tools/testing/selftests/digest_cache/Makefile b/tools/testing/selftests/digest_cache/Makefile
index a2581a740912..4b1a5fb3674e 100644
--- a/tools/testing/selftests/digest_cache/Makefile
+++ b/tools/testing/selftests/digest_cache/Makefile
@@ -1,18 +1,22 @@
 # SPDX-License-Identifier: GPL-2.0 OR MIT
 TEST_GEN_PROGS_EXTENDED = digest_cache_kern.ko
+TEST_GEN_PROGS := all_test
 
 $(OUTPUT)/%.ko: $(wildcard common.[ch]) testmod/Makefile testmod/kern.c
 	$(call msg,MOD,,$@)
 	$(Q)$(MAKE) -C testmod
 	$(Q)cp testmod/digest_cache_kern.ko $@
 
-LOCAL_HDRS += common.h
+LOCAL_HDRS += common.h common_user.h generators.h
 CFLAGS += -ggdb -Wall -Wextra $(KHDR_INCLUDES)
+LDLIBS += -pthread
 
 override define CLEAN
 	$(call msg,CLEAN)
 	$(Q)$(MAKE) -C testmod clean
-	rm -Rf *.o *.gcno .*.o.cmd
+	rm -Rf $(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED) *.o *.gcno .*.o.cmd
 endef
 
 include ../lib.mk
+
+$(OUTPUT)/all_test: $(LOCAL_HDRS) common.c common_user.c generators.c
diff --git a/tools/testing/selftests/digest_cache/all_test.c b/tools/testing/selftests/digest_cache/all_test.c
new file mode 100644
index 000000000000..5188d4fd5bd2
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/all_test.c
@@ -0,0 +1,2327 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Implement the tests of the Integrity Digest Cache.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <string.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <limits.h>
+#include <pthread.h>
+#include <fts.h>
+#include <time.h>
+#include <sys/types.h>
+#include <sys/stat.h>
+#include <sys/xattr.h>
+#include <sys/syscall.h>
+
+#include "generators.h"
+
+#include "../kselftest_harness.h"
+#include "../../../../include/uapi/linux/xattr.h"
+
+#define TEST_F_CUSTOM(fixture, func) \
+	TEST_F(fixture, func) { \
+		ASSERT_EQ(0, func(self, _metadata)); \
+	}
+
+#define DIGEST_CACHE_DIR "/sys/kernel/digest_cache"
+#define DIGEST_CACHE_PATH_INTERFACE DIGEST_CACHE_DIR "/default_path"
+#define DIGEST_CACHE_DEBUG_INTERFACE "/sys/kernel/digest_cache_debug"
+
+#define BASE_DIR_TEMPLATE "/tmp/digest_cache_test_dirXXXXXX"
+#define DIGEST_LISTS_SUBDIR "digest_lists"
+#define NUM_DIGEST_LISTS_PREFETCH 102
+#define BUF_SIZE 4096
+#define FTS_ARGS 2
+#define TRUNCATE_OFFSET 4
+#define PREFETCH_GROUP 3
+#define UINT64_STRLEN_NUL 21
+
+#define DIR_NUM_FILES 10
+#define DIR_NUM_FILES_STR "10"
+#define DIR_FIRST_REMOVED 7
+#define DIR_FIRST_REMOVED_STR "7"
+#define DIR_SECOND_REMOVED 6
+#define DIR_SECOND_REMOVED_STR "6"
+#define DIR_NUM_REMOVED 2
+
+#define DIGEST_NUM_0 0
+#define DIGEST_NUM_NUMBERS_1 1
+#define DIGEST_NUM_NUMBERS_5 5
+
+#define TLV_FILE_PREFIX "tlv-"
+
+#define write_log TH_LOG
+
+#ifndef fallthrough
+#define fallthrough __attribute__((__fallthrough__))
+#endif
+
+static const char * const digest_cache_types[DIGEST_CACHE_TYPE__LAST] = {
+	[DIGEST_CACHE_TYPE_CONTENT] = "content",
+	[DIGEST_CACHE_TYPE_FSVERITY] = "fsverity",
+};
+
+/**
+ * struct thread_arg - Data passed to a thread for async prefetch
+ * @suffix: File suffix
+ * @delay: Thread start delay
+ * @base_dir: Test base directory
+ *
+ * This structure contains the information for a thread for async prefetch.
+ */
+struct thread_arg {
+	unsigned int suffix;
+	unsigned int delay;
+	char *base_dir;
+};
+
+/**
+ * struct shared_data - Data shared within a test
+ * @base_dir: Test base directory
+ * @digest_lists_dir: Digest lists directory
+ * @base_dirfd: Test base directory file descriptor
+ * @digest_lists_dirfd: Digest lists directory file descriptor
+ * @debugfd: Debug interface file descriptor
+ * @pathfd: Default path interface file descriptor
+ * @no_kprobe: Whether or not kprobe is available
+ * @buffer: Buffer used for the communication with VFS
+ * @orig_path: Default path before running the tests
+ * @module_loaded: Whether or not the kernel module has been loaded
+ *
+ * This structure contains the information shared within a test.
+ */
+FIXTURE(shared_data) {
+	char base_dir[sizeof(BASE_DIR_TEMPLATE)];
+	char digest_lists_dir[sizeof(BASE_DIR_TEMPLATE) +
+			      sizeof(DIGEST_LISTS_SUBDIR)];
+	int base_dirfd, digest_lists_dirfd, debugfd, pathfd, no_kprobe;
+	char buffer[BUF_SIZE * 2];
+	char orig_path[PATH_MAX];
+	bool module_loaded;
+};
+
+/**
+ * set_default_path - Set the default path
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @path: Default path to set
+ * @path_len: Length of @path
+ *
+ * This function sets the default path from the passed buffer.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int set_default_path(struct _test_data_shared_data *self,
+			    struct __test_metadata *_metadata,
+			    const char *path, int path_len)
+{
+	int ret;
+
+	(void)lseek(self->pathfd, 0, SEEK_SET);
+
+	ret = write(self->pathfd, path, path_len);
+	if (ret != path_len) {
+		write_log("Failed to write to %s (%s)\n",
+			  DIGEST_CACHE_PATH_INTERFACE, strerror(errno));
+		return (ret >= 0) ? -EIO : -errno;
+	}
+
+	return 0;
+}
+
+/**
+ * get_default_path - Get the default path
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @path: Buffer the current path is written into
+ * @path_len: Length of @path
+ *
+ * This function gets the default path from the VFS and writes it into the
+ * passed buffer.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int get_default_path(struct _test_data_shared_data *self,
+			    struct __test_metadata *_metadata, char *path,
+			    int path_len)
+{
+	int ret;
+
+	(void)lseek(self->pathfd, 0, SEEK_SET);
+
+	ret = read(self->pathfd, path, path_len - 1);
+	if (ret < 0) {
+		write_log("Failed to read the default path from %s (%s)\n",
+			  DIGEST_CACHE_PATH_INTERFACE, strerror(errno));
+		return -errno;
+	}
+
+	path[ret] = '\0';
+
+	/* Strip newline from sysfs output. */
+	strsep(&path, "\n");
+	return 0;
+}
+
+/**
+ * send_cmd - Send debugging command to the VFS
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @fmt: Command format
+ * @...: Command format arguments
+ *
+ * This function writes the command with the passed format in the provided
+ * buffer and sends the command to the VFS.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+__attribute__((__format__(__printf__, 3, 4)))
+static int send_cmd(struct _test_data_shared_data *self,
+		    struct __test_metadata *_metadata, const char *fmt, ...)
+{
+	va_list args;
+	int ret, cmd_len;
+
+	va_start(args, fmt);
+	cmd_len = vsnprintf(self->buffer, sizeof(self->buffer), fmt, args);
+	va_end(args);
+
+	if (cmd_len < 0 || (size_t)cmd_len >= sizeof(self->buffer)) {
+		write_log("Failed to set cmd\n");
+		return -ENOSPC;
+	}
+
+	(void)lseek(self->debugfd, 0, SEEK_SET);
+
+	ret = write(self->debugfd, self->buffer, cmd_len);
+	if (ret != cmd_len)
+		return (ret >= 0) ? -EIO : -errno;
+
+	return 0;
+}
+
+/**
+ * recv_cmd - Receive debugging command result from the VFS
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @buffer: Buffer the command result is written into
+ * @buffer_len: Length of @buffer
+ * @len: Length of the result (updated)
+ *
+ * This function reads the command result from the VFS and writes it into the
+ * provided buffer.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int recv_cmd(struct _test_data_shared_data *self,
+		    struct __test_metadata *_metadata, void *buffer,
+		    size_t buffer_len, ssize_t *len)
+{
+	ssize_t ret;
+
+	(void)lseek(self->debugfd, 0, SEEK_SET);
+
+	ret = read(self->debugfd, buffer, buffer_len);
+	if (ret == -1) {
+		write_log("Failed to read from %s (%s)\n",
+			  DIGEST_CACHE_DEBUG_INTERFACE, strerror(errno));
+		return -EIO;
+	}
+
+	*len = ret;
+	return 0;
+}
+
+/**
+ * test_init - Test initialization
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function performs the initialization steps necessary to execute a test.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int test_init(struct _test_data_shared_data *self,
+		     struct __test_metadata *_metadata)
+{
+	char *base_dir;
+	unsigned int i;
+	int ret, fd;
+
+	self->base_dirfd = -1;
+	self->digest_lists_dirfd = -1;
+	self->debugfd = -1;
+	self->pathfd = -1;
+
+	/* Create the base directory. */
+	ret = snprintf(self->base_dir, sizeof(self->base_dir),
+		       BASE_DIR_TEMPLATE);
+	if (ret < 0) {
+		write_log("Failed to set self->base_dir\n");
+		return -ENOSPC;
+	}
+
+	base_dir = mkdtemp(self->base_dir);
+	if (!base_dir) {
+		write_log("Failed to create %s temp directory (%s)\n",
+			  self->base_dir, strerror(errno));
+		return -errno;
+	}
+
+	/* Open base directory. */
+	self->base_dirfd = open(self->base_dir, O_RDONLY | O_DIRECTORY);
+	if (self->base_dirfd == -1) {
+		write_log("Failed to access %s temp directory (%s)\n",
+			  self->base_dir, strerror(errno));
+		return -errno;
+	}
+
+	/* Create the digest_lists subdirectory. */
+	ret = snprintf(self->digest_lists_dir, sizeof(self->digest_lists_dir),
+		       "%s/%s", self->base_dir, DIGEST_LISTS_SUBDIR);
+	if (ret < 0) {
+		write_log("Failed to set self->digest_lists_dir\n");
+		return -ENOSPC;
+	}
+
+	ret = mkdirat(self->base_dirfd, DIGEST_LISTS_SUBDIR, 0700);
+	if (ret < 0) {
+		write_log("Failed to create %s subdir in %s (%s)\n",
+			  DIGEST_LISTS_SUBDIR, self->base_dir,
+			  strerror(errno));
+		return -errno;
+	}
+
+	self->digest_lists_dirfd = openat(self->base_dirfd, DIGEST_LISTS_SUBDIR,
+					  O_RDONLY | O_DIRECTORY);
+	if (self->digest_lists_dirfd == -1) {
+		write_log("Failed to open %s subdir in %s (%s)\n",
+			  DIGEST_LISTS_SUBDIR, self->base_dir,
+			  strerror(errno));
+		return -errno;
+	}
+
+	fd = open("digest_cache_kern.ko", O_RDONLY);
+	if (fd == -1) {
+		write_log("Unable to open the test kernel module\n");
+		return -errno;
+	}
+
+	ret = syscall(SYS_finit_module, fd, "", 0);
+	if (ret == -1 && errno == EEXIST) {
+		(void)syscall(SYS_delete_module, "digest_cache_kern", 0);
+
+		ret = syscall(SYS_finit_module, fd, "", 0);
+	}
+
+	if (ret < 0)
+		ret = -errno;
+
+	close(fd);
+
+	if (ret < 0) {
+		write_log("Failed to load the test kernel module\n");
+		return ret;
+	}
+
+	self->module_loaded = true;
+
+	/* Open Integrity Digest Cache debug interface. */
+	self->debugfd = open(DIGEST_CACHE_DEBUG_INTERFACE, O_RDWR, 0);
+	if (self->debugfd == -1) {
+		write_log("Failed to open %s (%s)\n",
+			  DIGEST_CACHE_DEBUG_INTERFACE, strerror(errno));
+		return -errno;
+	}
+
+	/* Open Integrity Digest Cache path interface. */
+	self->pathfd = open(DIGEST_CACHE_PATH_INTERFACE, O_RDWR, 0);
+	if (self->pathfd == -1) {
+		write_log("Failed to open %s (%s)\n",
+			  DIGEST_CACHE_PATH_INTERFACE, strerror(errno));
+		return -errno;
+	}
+
+	/* Read the original path, to restore it at cleanup time. */
+	ret = get_default_path(self, _metadata, self->orig_path,
+			       sizeof(self->orig_path));
+	if (ret < 0)
+		return ret;
+
+	/* Write the path of the digest lists directory. */
+	ret = set_default_path(self, _metadata, self->digest_lists_dir,
+			       strlen(self->digest_lists_dir));
+	if (ret < 0)
+		return ret;
+
+	/* Ensure that no verifier is enabled at the beginning of a test. */
+	for (i = 0; i < VERIF__LAST; i++) {
+		ret = send_cmd(self, _metadata, "%s|%s",
+			       commands_str[DIGEST_CACHE_DISABLE_VERIF],
+			       verifs_str[i]);
+		if (ret == -EOPNOTSUPP)
+			self->no_kprobe = 1;
+		else if (ret < 0)
+			return ret;
+	}
+
+	/* Clear the temporary buffer. */
+	memset(self->buffer, 0, sizeof(self->buffer));
+
+	return 0;
+}
+
+FIXTURE_SETUP(shared_data)
+{
+	ASSERT_EQ(0, test_init(self, _metadata));
+}
+
+/**
+ * test_cleanup - Test cleanup
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function performs the cleanup steps after executing a test.
+ */
+static void test_cleanup(struct _test_data_shared_data *self,
+			 struct __test_metadata *_metadata)
+{
+	FTS *fts = NULL;
+	FTSENT *ftsent;
+	int fts_flags = (FTS_PHYSICAL | FTS_COMFOLLOW | FTS_NOCHDIR | FTS_XDEV);
+	char *paths[FTS_ARGS] = { self->base_dir, NULL };
+	unsigned int i;
+	int ret;
+
+	/* Close digest_lists subdirectory. */
+	if (self->digest_lists_dirfd != -1)
+		close(self->digest_lists_dirfd);
+
+	/* Close base directory. */
+	if (self->base_dirfd != -1)
+		close(self->base_dirfd);
+
+	/* Delete files and directories. */
+	fts = fts_open(paths, fts_flags, NULL);
+	while (fts && (ftsent = fts_read(fts))) {
+		switch (ftsent->fts_info) {
+		case FTS_D:
+			fallthrough;
+		case FTS_DP:
+			ret = rmdir(ftsent->fts_accpath);
+			if (ftsent->fts_info == FTS_DP && ret == -1)
+				write_log("Failed to rmdir %s (%s)\n",
+					  ftsent->fts_accpath, strerror(errno));
+			break;
+		case FTS_F:
+			fallthrough;
+		case FTS_SL:
+			fallthrough;
+		case FTS_SLNONE:
+			fallthrough;
+		case FTS_DEFAULT:
+			ret = unlink(ftsent->fts_accpath);
+			if (ret == -1)
+				write_log("Failed to unlink %s (%s)\n",
+					  ftsent->fts_accpath, strerror(errno));
+			break;
+		default:
+			break;
+		}
+	}
+
+	if (fts)
+		fts_close(fts);
+
+	/* Release digest cache reference, if the test was interrupted. */
+	(void)send_cmd(self, _metadata, "%s", commands_str[DIGEST_CACHE_PUT]);
+
+	/* Disable all the verifiers. */
+	for (i = 0; i < VERIF__LAST; i++) {
+		(void)send_cmd(self, _metadata, "%s|%s",
+			       commands_str[DIGEST_CACHE_DISABLE_VERIF],
+			       verifs_str[i]);
+	}
+
+	/* Restore the original default path. */
+	(void)set_default_path(self, _metadata, self->orig_path,
+			       strlen(self->orig_path));
+
+	/* Close Integrity Digest Cache debug interface. */
+	if (self->debugfd != -1)
+		close(self->debugfd);
+
+	/* Close Integrity Digest Cache path interface. */
+	if (self->pathfd != -1)
+		close(self->pathfd);
+
+	if (self->module_loaded)
+		(void)syscall(SYS_delete_module, "digest_cache_kern", 0);
+}
+
+FIXTURE_TEARDOWN(shared_data)
+{
+	test_cleanup(self, _metadata);
+}
+
+/**
+ * _query_test - Perform a query of digests
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @filename: Name of the file with the digest list to use for the query
+ * @algo: Digest algorithm
+ * @digest_type: Digest type
+ * @start_number: Start number set in the digest to query
+ * @num_numbers: Number of numbers to query
+ * @cmd: Debug command to execute
+ *
+ * This function performs a lookup with the digests containing the values in the
+ * specified interval (@start_number and @num_numbers parameters), on the digest
+ * cache whose digest list file name is set in @filename.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int _query_test(struct _test_data_shared_data *self,
+		       struct __test_metadata *_metadata, const char *filename,
+		       enum hash_algo algo, enum digest_cache_types digest_type,
+		       unsigned int start_number, unsigned int num_numbers,
+		       enum commands cmd)
+{
+	uint8_t digest[MAX_DIGEST_SIZE] = { 0 };
+	char digest_str[MAX_DIGEST_SIZE * HEX_PER_BYTE + 1] = { 0 };
+	int digest_len = hash_digest_size[algo];
+	unsigned int i, val;
+	int ret = 0;
+
+	memcpy(digest, &start_number, sizeof(start_number));
+
+	for (i = start_number; i < start_number + num_numbers; i++) {
+		bin2hex(digest_str, digest, digest_len);
+
+		ret = send_cmd(self, _metadata, "%s|%s/%s|%s:%s|%s",
+			       commands_str[cmd], self->base_dir, filename,
+			       hash_algo_name[algo], digest_str,
+			       digest_cache_types[digest_type]);
+		if (ret < 0)
+			return ret;
+
+		memcpy(&val, digest, sizeof(val));
+		val++;
+		memcpy(digest, &val, sizeof(val));
+	}
+
+	return 0;
+}
+
+/**
+ * query_test - Perform a query of digests with lookup digest
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @filename: Name of the file with the digest list to use for the query
+ * @algo: Digest algorithm
+ * @digest_type: Digest type
+ * @start_number: Start number set in the digest to query
+ * @num_numbers: Number of numbers to query
+ *
+ * This function performs digests lookup with the DIGEST_CACHE_LOOKUP_DIGEST
+ * command, which hides from the user retrying the lookup if
+ * digest_cache_lookup_digest_noretry() returns -EAGAIN.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int query_test(struct _test_data_shared_data *self,
+		      struct __test_metadata *_metadata, const char *filename,
+		      enum hash_algo algo, enum digest_cache_types digest_type,
+		      unsigned int start_number, unsigned int num_numbers)
+{
+	return _query_test(self, _metadata, filename, algo, digest_type,
+			   start_number, num_numbers,
+			   DIGEST_CACHE_LOOKUP_DIGEST);
+}
+
+/**
+ * query_test_write - Perform a query of digests with a write in between
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @filename: Name of the file with the digest list to use for the query
+ * @digest_list_filename: Digest list file name
+ * @algo: Digest algorithm
+ * @start_number: Start number set in the digest to query
+ * @num_numbers: Number of numbers to query
+ *
+ * This function performs digests lookup by using the lower-level API, using
+ * DIGEST_CACHE_GET to get a digest cache, DIGEST_CACHE_LOOKUP_DIGEST_NORETRY
+ * to perform the query, and DIGEST_CACHE_PUT.
+ *
+ * This function also performs a write between the get and the lookup, to check
+ * whether or not the lookup function returns -EAGAIN.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int query_test_write(struct _test_data_shared_data *self,
+			    struct __test_metadata *_metadata,
+			    const char *filename,
+			    const char *digest_list_filename,
+			    enum hash_algo algo, unsigned int start_number,
+			    unsigned int num_numbers)
+{
+	int ret, fd;
+
+	ret = send_cmd(self, _metadata, "%s|%s/%s",
+		       commands_str[DIGEST_CACHE_GET], self->base_dir,
+		       filename);
+	if (ret < 0)
+		return ret;
+
+	fd = openat(self->digest_lists_dirfd, digest_list_filename, O_WRONLY);
+	if (fd < 0) {
+		write_log("Failed to open %s in %s directory (%s)\n",
+			  digest_list_filename, self->digest_lists_dir,
+			  strerror(errno));
+		return -errno;
+	}
+
+	close(fd);
+
+	ret = _query_test(self, _metadata, filename, algo,
+			  DIGEST_CACHE_TYPE_CONTENT, start_number,
+			  num_numbers, DIGEST_CACHE_LOOKUP_DIGEST_NORETRY);
+	if (ret < 0)
+		return ret;
+
+	return send_cmd(self, _metadata, "%s", commands_str[DIGEST_CACHE_PUT]);
+}
+
+/**
+ * query_test_rename - Perform a query of digests with a rename in between
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @filename: Name of the file with the digest list to use for the query
+ * @digest_list_filename: Digest list file name
+ * @algo: Digest algorithm
+ * @start_number: Start number set in the digest to query
+ * @num_numbers: Number of numbers to query
+ *
+ * This function performs digests lookup by using the lower-level API, using
+ * DIGEST_CACHE_GET to get a digest cache, DIGEST_CACHE_LOOKUP_DIGEST_NORETRY
+ * to perform the query, and DIGEST_CACHE_PUT.
+ *
+ * This function renames the digest lists directory, creates a new digest lists
+ * directory with the same name as the renamed one, and moves the digest list
+ * from the renamed directory to the new one.
+ *
+ * Then, this function checks whether or not the lookup function returns
+ * -EAGAIN.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int query_test_rename(struct _test_data_shared_data *self,
+			     struct __test_metadata *_metadata,
+			     const char *filename,
+			     const char *digest_list_filename,
+			     enum hash_algo algo, unsigned int start_number,
+			     unsigned int num_numbers)
+{
+	int ret, fd;
+
+	ret = send_cmd(self, _metadata, "%s|%s/%s",
+		       commands_str[DIGEST_CACHE_GET], self->base_dir,
+		       filename);
+	if (ret < 0)
+		return ret;
+
+	ret = renameat(self->base_dirfd, DIGEST_LISTS_SUBDIR, self->base_dirfd,
+		       "renamed");
+	if (ret < 0) {
+		write_log("Failed to rename %s directory (%s)\n",
+			  self->digest_lists_dir, strerror(errno));
+		return -errno;
+	}
+
+	ret = mkdirat(self->base_dirfd, DIGEST_LISTS_SUBDIR, 0700);
+	if (ret < 0) {
+		write_log("Failed to create %s subdir in %s (%s)\n",
+			  DIGEST_LISTS_SUBDIR, self->base_dir, strerror(errno));
+		return -errno;
+	}
+
+	fd = openat(self->base_dirfd, DIGEST_LISTS_SUBDIR, O_RDONLY, 0);
+	if (fd < 0) {
+		write_log("Failed to obtain a file desc for %s/%s (%s)\n",
+			  self->base_dir, DIGEST_LISTS_SUBDIR, strerror(errno));
+		return -errno;
+	}
+
+	ret = renameat(self->digest_lists_dirfd, digest_list_filename, fd,
+		       digest_list_filename);
+
+	close(fd);
+
+	if (ret < 0) {
+		write_log("Failed to rename %s (%s)\n", digest_list_filename,
+			  strerror(errno));
+		return -errno;
+	}
+
+	ret = _query_test(self, _metadata, filename, algo,
+			  DIGEST_CACHE_TYPE_CONTENT, start_number, num_numbers,
+			  DIGEST_CACHE_LOOKUP_DIGEST_NORETRY);
+	if (ret < 0)
+		return ret;
+
+	return send_cmd(self, _metadata, "%s", commands_str[DIGEST_CACHE_PUT]);
+}
+
+/**
+ * test_parser - Test a digest list parser
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @digest_list_filename: Digest list file name
+ * @filename: Name of the file with the digest list to use for the query
+ * @algo: Digest algorithm
+ * @digest_type_gen: Digest type used for digest list generation
+ * @digest_type_query: Digest type used for digest list query
+ * @start_number: Start number set in the digest to query
+ * @num_numbers: Number of numbers to query
+ * @failure: Digest list failure to inject
+ *
+ * This function generates a tlv digest list, creates a file and connects it to
+ * the generated digest list, performs a query with the digests containing a
+ * number in the specified interval, and deletes both the digest list and the
+ * file.
+ *
+ * This function sets the expected result of query_test() depending whether or
+ * not a failure is being injected. The test is successful if the return value
+ * of query_test() matches the expected return value.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int test_parser(struct _test_data_shared_data *self,
+		       struct __test_metadata *_metadata,
+		       const char *digest_list_filename,
+		       const char *filename, enum hash_algo algo,
+		       enum digest_cache_types digest_type_gen,
+		       enum digest_cache_types digest_type_query,
+		       unsigned int start_number, unsigned int num_numbers,
+		       unsigned int failure)
+{
+	int expected_ret = (failure != 0 ||
+			    digest_type_gen != digest_type_query) ? -ENOENT : 0;
+	int ret = -ENOENT;
+
+	if (strncmp(digest_list_filename, TLV_FILE_PREFIX,
+		    sizeof(TLV_FILE_PREFIX) - 1) == 0) {
+		ret = gen_tlv_list_seq(self->digest_lists_dirfd,
+				       digest_list_filename, algo,
+				       digest_type_gen, start_number,
+				       num_numbers, failure);
+	}
+
+	if (ret < 0) {
+		write_log("Failed to generate digest list %s/%s (%s)\n",
+			  self->digest_lists_dir, digest_list_filename,
+			  strerror(-ret));
+		return ret;
+	}
+
+	ret = create_file(self->base_dirfd, filename, digest_list_filename);
+	if (ret < 0) {
+		write_log("Failed to create %s/%s linked to %s (%s)\n",
+			  self->base_dir, filename, digest_list_filename,
+			  strerror(-ret));
+		return ret;
+	}
+
+	ret = query_test(self, _metadata, filename, algo, digest_type_query,
+			 start_number, num_numbers);
+	if (ret != expected_ret) {
+		write_log("query_test() returned unexpected result, expected: %d, returned: %d\n",
+			  expected_ret, ret);
+		return -EINVAL;
+	}
+
+	ret = unlinkat(self->digest_lists_dirfd, digest_list_filename, 0);
+	if (ret == -1) {
+		write_log("Failed to unlink %s/%s (%s)\n",
+			  self->digest_lists_dir, digest_list_filename,
+			  strerror(errno));
+		return -errno;
+	}
+
+	ret = unlinkat(self->base_dirfd, filename, 0);
+	if (ret == -1) {
+		write_log("Failed to unlink %s/%s (%s)\n",
+			  self->base_dir, filename, strerror(errno));
+		ret = -errno;
+	}
+
+	return ret;
+}
+
+/**
+ * tlv_parser_ok - Test tlv digest list parser without failures
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function checks that the tlv parser correctly parses the digest list
+ * by performing a query of digests containing a number in the interval
+ * provided. For this test, no failure is injected.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int tlv_parser_ok(struct _test_data_shared_data *self,
+			 struct __test_metadata *_metadata)
+{
+	enum hash_algo algo;
+	int ret;
+
+	/* Test every known algorithm. */
+	for (algo = 0; algo < HASH_ALGO__LAST; algo++) {
+		ret = test_parser(self, _metadata, "tlv-digest_list", "file",
+				  algo, DIGEST_CACHE_TYPE_CONTENT,
+				  DIGEST_CACHE_TYPE_CONTENT, DIGEST_NUM_0,
+				  DIGEST_NUM_NUMBERS_5, TLV_NO_FAILURE);
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
+TEST_F_CUSTOM(shared_data, tlv_parser_ok)
+
+/**
+ * tlv_parser_error - Test tlv digest list parser with failures
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function checks that the tlv parser detects the failures injected
+ * during the generation of the digest lists.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int tlv_parser_error(struct _test_data_shared_data *self,
+			    struct __test_metadata *_metadata)
+{
+	enum tlv_failures failure;
+	int ret;
+
+	/* Test every failure. */
+	for (failure = 0; failure < TLV_FAILURE__LAST; failure++) {
+		ret = test_parser(self, _metadata, "tlv-digest_list", "file",
+				  HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_CONTENT,
+				  DIGEST_CACHE_TYPE_CONTENT, DIGEST_NUM_0,
+				  DIGEST_NUM_NUMBERS_1, failure);
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
+TEST_F_CUSTOM(shared_data, tlv_parser_error)
+
+/**
+ * tlv_digest_type_check - Test digest list query with digest type combinations
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function ensures that the digest type is taken into account in a query,
+ * by generating a digest list and querying its digest with all the possible
+ * combinations of the first two digest types (content and fsverity).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int tlv_digest_type_check(struct _test_data_shared_data *self,
+				 struct __test_metadata *_metadata)
+{
+	int ret;
+
+	ret = test_parser(self, _metadata, "tlv-digest_list", "file",
+			  HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_CONTENT,
+			  DIGEST_CACHE_TYPE_CONTENT, DIGEST_NUM_0,
+			  DIGEST_NUM_NUMBERS_1, TLV_NO_FAILURE);
+	if (ret < 0)
+		return ret;
+
+	ret = test_parser(self, _metadata, "tlv-digest_list", "file",
+			  HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_CONTENT,
+			  DIGEST_CACHE_TYPE_FSVERITY, DIGEST_NUM_0,
+			  DIGEST_NUM_NUMBERS_1, TLV_NO_FAILURE);
+	if (ret < 0)
+		return ret;
+
+	ret = test_parser(self, _metadata, "tlv-digest_list", "file",
+			  HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_FSVERITY,
+			  DIGEST_CACHE_TYPE_CONTENT, DIGEST_NUM_0,
+			  DIGEST_NUM_NUMBERS_1, TLV_NO_FAILURE);
+	if (ret < 0)
+		return ret;
+
+	ret = test_parser(self, _metadata, "tlv-digest_list", "file",
+			  HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_FSVERITY,
+			  DIGEST_CACHE_TYPE_FSVERITY, DIGEST_NUM_0,
+			  DIGEST_NUM_NUMBERS_1, TLV_NO_FAILURE);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+TEST_F_CUSTOM(shared_data, tlv_digest_type_check)
+
+/**
+ * test_default_path - Test querying digest cache built from default path
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @file: Whether or not the default path is a file or directory
+ *
+ * This function checks that digests query can be successfully performed when
+ * building a digest cache from the default path, either file or directory.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int test_default_path(struct _test_data_shared_data *self,
+			     struct __test_metadata *_metadata, bool file)
+{
+	ssize_t path_len;
+	char *path;
+	int ret;
+
+	if (file) {
+		path_len = asprintf(&path, "%s/%s/tlv-digest_list",
+				    self->base_dir, DIGEST_LISTS_SUBDIR);
+		if (path_len == -1) {
+			write_log("Failed to set path\n");
+			return -ENOMEM;
+		}
+
+		ret = set_default_path(self, _metadata, path, path_len);
+
+		free(path);
+
+		if (ret < 0)
+			return ret;
+	}
+
+	ret = gen_tlv_list_seq(self->digest_lists_dirfd, "tlv-digest_list",
+			       HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_CONTENT,
+			       DIGEST_NUM_0, DIGEST_NUM_NUMBERS_1,
+			       TLV_NO_FAILURE);
+	if (ret < 0) {
+		write_log("Failed to generate digest list %s/tlv-digest_list (%s)\n",
+			  self->digest_lists_dir, strerror(-ret));
+		return ret;
+	}
+
+	ret = create_file(self->base_dirfd, "file", NULL);
+	if (ret < 0) {
+		write_log("Failed to create %s/file linked to NULL (%s)\n",
+			  self->base_dir, strerror(-ret));
+		return ret;
+	}
+
+	ret = query_test(self, _metadata, "file", HASH_ALGO_SHA256,
+			 DIGEST_CACHE_TYPE_CONTENT, DIGEST_NUM_0,
+			 DIGEST_NUM_NUMBERS_1);
+	if (ret < 0) {
+		write_log("query_test() returned unexpected result, expected: %d, returned: %d\n",
+			  0, ret);
+		return -EINVAL;
+	}
+
+	return ret;
+}
+
+/**
+ * default_path_file - Test querying digest cache built from default path (file)
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function checks that digests query can be successfully performed when
+ * building a digest cache from the default path, which points to the digest
+ * list (file).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int default_path_file(struct _test_data_shared_data *self,
+			     struct __test_metadata *_metadata)
+{
+	return test_default_path(self, _metadata, true);
+}
+
+TEST_F_CUSTOM(shared_data, default_path_file)
+
+/**
+ * default_path_dir - Test querying digest cache built from default path (dir)
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function checks that digests query can be successfully performed when
+ * building a digest cache from the default path, which points to the digest
+ * list directory.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int default_path_dir(struct _test_data_shared_data *self,
+			    struct __test_metadata *_metadata)
+{
+	return test_default_path(self, _metadata, false);
+}
+
+TEST_F_CUSTOM(shared_data, default_path_dir)
+
+/**
+ * test_file_changes - Test querying digest cache before/after file changes
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @change: Type of change
+ *
+ * This function first ensures that the digests query is successful after the
+ * generation of the digest list. Then, it performs the desired file change
+ * and verifies that the digests query fails (except for removexattr, since
+ * the digests query succeeds by falling back on the directory digest cache).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int test_file_changes(struct _test_data_shared_data *self,
+			     struct __test_metadata *_metadata,
+			     enum file_changes change)
+{
+	char digest_list_filename[] = "tlv-digest_list";
+	char digest_list_filename_new[] = "tlv-digest_list6";
+	char digest_list_filename_xattr[] = "tlv-digest_list7";
+	char digest_list_path[sizeof(self->digest_lists_dir) +
+			      sizeof(digest_list_filename)];
+	const char *test_str = "1234";
+	int ret, fd;
+
+	ret = gen_tlv_list_seq(self->digest_lists_dirfd, digest_list_filename,
+			       HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_CONTENT,
+			       DIGEST_NUM_0, DIGEST_NUM_NUMBERS_1,
+			       TLV_NO_FAILURE);
+	if (ret < 0) {
+		write_log("Failed to generate digest list %s/%s (%s)\n",
+			  self->digest_lists_dir, digest_list_filename,
+			  strerror(-ret));
+		return ret;
+	}
+
+	ret = create_file(self->base_dirfd, "file", digest_list_filename);
+	if (ret < 0) {
+		write_log("Failed to create %s/file linked to %s (%s)\n",
+			  self->base_dir, digest_list_filename, strerror(-ret));
+		return ret;
+	}
+
+	ret = query_test(self, _metadata, "file", HASH_ALGO_SHA256,
+			 DIGEST_CACHE_TYPE_CONTENT, DIGEST_NUM_0,
+			 DIGEST_NUM_NUMBERS_1);
+	if (ret < 0) {
+		write_log("query_test() returned unexpected result, expected: %d, returned: %d\n",
+			  0, ret);
+		return -EINVAL;
+	}
+
+	switch (change) {
+	case FILE_WRITE:
+		fd = openat(self->digest_lists_dirfd, digest_list_filename,
+			    O_WRONLY);
+		if (fd == -1) {
+			write_log("Failed to open %s/%s (%s)\n",
+				  self->digest_lists_dir, digest_list_filename,
+				  strerror(errno));
+			return -errno;
+		}
+
+		ret = write(fd, test_str, strlen(test_str));
+		if (ret != (int)strlen(test_str)) {
+			write_log("Failed to write to %s/%s (%s)\n",
+				  self->digest_lists_dir, digest_list_filename,
+				  strerror(errno));
+			return (ret >= 0) ? -EIO : -errno;
+		}
+
+		close(fd);
+		break;
+	case FILE_TRUNCATE:
+		ret = snprintf(digest_list_path, sizeof(digest_list_path),
+			       "%s/%s", self->digest_lists_dir,
+			       digest_list_filename);
+		if (ret < 0) {
+			write_log("Failed to set digest_list_path\n");
+			return -ENOSPC;
+		}
+
+		ret = truncate(digest_list_path, TRUNCATE_OFFSET);
+		if (ret == -1) {
+			write_log("Failed to truncate %s (%s)\n",
+				  digest_list_path, strerror(errno));
+			return -errno;
+		}
+		break;
+	case FILE_FTRUNCATE:
+		fd = openat(self->digest_lists_dirfd, digest_list_filename,
+			    O_WRONLY);
+		if (fd == -1) {
+			write_log("Failed to open %s/%s (%s)\n",
+				  self->digest_lists_dir, digest_list_filename,
+				  strerror(errno));
+			return -errno;
+		}
+
+		ret = ftruncate(fd, TRUNCATE_OFFSET);
+		if (ret == -1) {
+			write_log("Failed to truncate %s/%s at offset %u (%s)\n",
+				  self->digest_lists_dir, digest_list_filename,
+				  TRUNCATE_OFFSET, strerror(errno));
+			return -errno;
+		}
+
+		close(fd);
+		break;
+	case FILE_UNLINK:
+		ret = unlinkat(self->digest_lists_dirfd, digest_list_filename,
+			       0);
+		if (ret == -1) {
+			write_log("Failed to unlink %s/%s (%s)\n",
+				  self->digest_lists_dir, digest_list_filename,
+				  strerror(errno));
+			return -errno;
+		}
+
+		break;
+	case FILE_RENAME:
+		ret = renameat(self->digest_lists_dirfd, digest_list_filename,
+			       self->digest_lists_dirfd,
+			       digest_list_filename_new);
+		if (ret == -1) {
+			write_log("Failed to rename %s/%s to %s/%s (%s)\n",
+				  self->digest_lists_dir, digest_list_filename,
+				  self->digest_lists_dir,
+				  digest_list_filename_new, strerror(errno));
+			return -errno;
+		}
+
+		break;
+	case FILE_SETXATTR:
+		fd = openat(self->base_dirfd, "file", O_WRONLY);
+		if (fd == -1) {
+			write_log("Failed to open %s/file (%s)\n",
+				  self->base_dir, strerror(errno));
+			return -errno;
+		}
+
+		ret = fsetxattr(fd, XATTR_NAME_DIGEST_LIST,
+				digest_list_filename_xattr,
+				strlen(digest_list_filename_xattr) + 1, 0);
+		if (ret == -1) {
+			write_log("Failed to set xattr %s to %s/file (%s)\n",
+				  XATTR_NAME_DIGEST_LIST, self->base_dir,
+				  strerror(errno));
+			return -errno;
+		}
+		close(fd);
+		break;
+	case FILE_REMOVEXATTR:
+		fd = openat(self->base_dirfd, "file", O_WRONLY);
+		if (fd == -1) {
+			write_log("Failed to open %s/file (%s)\n",
+				  self->base_dir, strerror(errno));
+			return -errno;
+		}
+
+		ret = fremovexattr(fd, XATTR_NAME_DIGEST_LIST);
+		if (ret == -1) {
+			write_log("Failed to remove xattr %s from %s/file (%s)\n",
+				  XATTR_NAME_DIGEST_LIST, self->base_dir,
+				  strerror(errno));
+			return -errno;
+		}
+		close(fd);
+
+		/*
+		 * Removing trusted.digest_cache.list does not cause a failure,
+		 * the digest can be still retrieved via directory lookup.
+		 */
+		ret = query_test(self, _metadata, "file", HASH_ALGO_SHA256,
+				 DIGEST_CACHE_TYPE_CONTENT, DIGEST_NUM_0,
+				 DIGEST_NUM_NUMBERS_1);
+		if (ret < 0) {
+			write_log("query_test() returned unexpected result, expected: %d, returned: %d\n",
+				  0, ret);
+			ret = -EINVAL;
+		}
+
+		return ret;
+	default:
+		break;
+	}
+
+	ret = query_test(self, _metadata, "file", HASH_ALGO_SHA256,
+			 DIGEST_CACHE_TYPE_CONTENT, DIGEST_NUM_0,
+			 DIGEST_NUM_NUMBERS_1);
+	if (ret == 0) {
+		write_log("query_test() returned unexpected result, expected: != %d, returned: %d\n",
+			  0, ret);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/**
+ * file_reset - Test digest cache reset due to file changes
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function calls test_file_changes() to ensure that all the types of
+ * file changes are successfully detected.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int file_reset(struct _test_data_shared_data *self,
+		      struct __test_metadata *_metadata)
+{
+	enum file_changes change;
+	int ret;
+
+	/* Test for every file change. */
+	for (change = 0; change < FILE_CHANGE__LAST; change++) {
+		ret = test_file_changes(self, _metadata, change);
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
+TEST_F_CUSTOM(shared_data, file_reset)
+
+/**
+ * file_reset_write - Test file digest cache reset with file write
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function calls query_test_write() to ensure that the digests lookup
+ * fails if a digest list is modified between the digest cache get and
+ * lookup noretry get.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int file_reset_write(struct _test_data_shared_data *self,
+			    struct __test_metadata *_metadata)
+{
+	char digest_list_filename[] = "tlv-digest_list";
+	int ret;
+
+	ret = gen_tlv_list_seq(self->digest_lists_dirfd, digest_list_filename,
+			       HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_CONTENT,
+			       DIGEST_NUM_0, DIGEST_NUM_NUMBERS_1,
+			       TLV_NO_FAILURE);
+	if (ret < 0) {
+		write_log("Failed to generate digest list %s/%s (%s)\n",
+			  self->digest_lists_dir, digest_list_filename,
+			  strerror(-ret));
+		return ret;
+	}
+
+	ret = create_file(self->base_dirfd, "file", digest_list_filename);
+	if (ret < 0) {
+		write_log("Failed to create %s/file linked to %s (%s)\n",
+			  self->base_dir, digest_list_filename, strerror(-ret));
+		return ret;
+	}
+
+	ret = query_test_write(self, _metadata, "file", digest_list_filename,
+			       HASH_ALGO_SHA256, DIGEST_NUM_0,
+			       DIGEST_NUM_NUMBERS_1);
+	if (ret != -EAGAIN) {
+		write_log("query_test_write() returned unexpected result, expected: %d, returned: %d\n",
+			  -EAGAIN, ret);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+TEST_F_CUSTOM(shared_data, file_reset_write)
+
+/**
+ * query_test_revalidate - Test file digest cache revalidation
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @revalidate_change: Change to make before revalidation
+ * @revalidate: Whether or not revalidation is requested (updated)
+ *
+ * This function performs a digest lookup, executes the revalidation change
+ * passed as argument, and determines if revalidation is requested.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int query_test_revalidate(struct _test_data_shared_data *self,
+				 struct __test_metadata *_metadata,
+				 enum revalidate_changes revalidate_change,
+				 bool *revalidate)
+{
+	char digest_list_filename[] = "tlv-digest_list";
+	uint8_t digest[MAX_DIGEST_SIZE] = { 0 };
+	char digest_str[MAX_DIGEST_SIZE * HEX_PER_BYTE + 1] = { 0 };
+	unsigned int start_number = DIGEST_NUM_0;
+	enum hash_algo algo = HASH_ALGO_SHA256;
+	int ret, fd;
+
+	*revalidate = false;
+
+	ret = gen_tlv_list_seq(self->digest_lists_dirfd, digest_list_filename,
+			       algo, DIGEST_CACHE_TYPE_CONTENT, start_number,
+			       DIGEST_NUM_NUMBERS_1, TLV_NO_FAILURE);
+	if (ret < 0) {
+		write_log("Failed to generate digest list %s/%s (%s)\n",
+			  self->digest_lists_dir, digest_list_filename,
+			  strerror(-ret));
+		return ret;
+	}
+
+	ret = create_file(self->base_dirfd, "file",
+			  (revalidate_change == REVALIDATE_REMOVEXATTR ?
+			  digest_list_filename : NULL));
+	if (ret < 0) {
+		write_log("Failed to create %s/file (%s)\n", self->base_dir,
+			  strerror(-ret));
+		return ret;
+	}
+
+	memcpy(digest, &start_number, sizeof(start_number));
+	bin2hex(digest_str, digest, hash_digest_size[algo]);
+
+	ret = send_cmd(self, _metadata, "%s|%s/file|%s:%s|%s",
+		       commands_str[DIGEST_CACHE_LOOKUP_DIGEST], self->base_dir,
+		       hash_algo_name[algo], digest_str,
+		       digest_cache_types[DIGEST_CACHE_TYPE_CONTENT]);
+	if (ret < 0)
+		return ret;
+
+	switch (revalidate_change) {
+	case REVALIDATE_NO_CHANGE:
+		break;
+	case REVALIDATE_SETXATTR:
+		fallthrough;
+	case REVALIDATE_REMOVEXATTR:
+		fallthrough;
+	case REVALIDATE_CHMOD:
+		fd = openat(self->base_dirfd, "file", O_WRONLY);
+		if (fd == -1) {
+			write_log("Failed to open %s/file (%s)\n",
+				  self->base_dir, strerror(errno));
+			return -errno;
+		}
+
+		if (revalidate_change == REVALIDATE_SETXATTR)
+			ret = fsetxattr(fd, XATTR_NAME_DIGEST_LIST,
+					digest_list_filename,
+					strlen(digest_list_filename) + 1, 0);
+		else if (revalidate_change == REVALIDATE_REMOVEXATTR)
+			ret = fremovexattr(fd, XATTR_NAME_DIGEST_LIST);
+		else
+			ret = fchmod(fd, 0644);
+
+		if (ret == -1)
+			ret = -errno;
+
+		close(fd);
+
+		if (ret < 0)
+			return ret;
+
+		break;
+	case REVALIDATE_NEW_DIR_ENTRY:
+		fd = openat(self->digest_lists_dirfd, "new",
+			    O_WRONLY | O_CREAT, 0600);
+		if (fd == -1) {
+			write_log("Failed to open %s/new (%s)\n",
+				  self->digest_lists_dir, strerror(errno));
+			return -errno;
+		}
+
+		close(fd);
+		ret = unlinkat(self->digest_lists_dirfd, "new", 0);
+		if (ret == -1)
+			return -errno;
+
+		break;
+	case REVALIDATE_RESET:
+		fd = openat(self->digest_lists_dirfd, digest_list_filename,
+			    O_WRONLY, 0);
+		if (fd == -1) {
+			write_log("Failed to open %s/%s for writing (%s)\n",
+				  self->digest_lists_dir,
+				  digest_list_filename, strerror(errno));
+			return -errno;
+		}
+
+		close(fd);
+		break;
+	default:
+		break;
+	}
+
+	ret = send_cmd(self, _metadata, "%s",
+		       commands_str[DIGEST_CACHE_LOOKUP_REVALIDATE]);
+	if (ret == -EAGAIN) {
+		*revalidate = true;
+		ret = 0;
+	}
+
+	if (ret < 0)
+		return ret;
+
+	ret = unlinkat(self->base_dirfd, "file", 0);
+	if (ret == -1)
+		return -errno;
+
+	return 0;
+}
+
+/**
+ * file_revalidate - Test file digest cache revalidation
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function calls query_test_revalidate() and ensures that revalidation
+ * is requested as expected.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int file_revalidate(struct _test_data_shared_data *self,
+			   struct __test_metadata *_metadata)
+{
+	bool expected_revalidates[REVALIDATE__LAST] = {
+		[REVALIDATE_NO_CHANGE] = false,
+		[REVALIDATE_SETXATTR] = true,
+		[REVALIDATE_REMOVEXATTR] = true,
+		[REVALIDATE_NEW_DIR_ENTRY] = false,
+		[REVALIDATE_RESET] = true,
+		[REVALIDATE_CHMOD] = true,
+	};
+	bool revalidate;
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < REVALIDATE__LAST; i++) {
+		ret = query_test_revalidate(self, _metadata, i, &revalidate);
+		if (ret < 0)
+			return ret;
+
+		if (revalidate != expected_revalidates[i]) {
+			write_log("Revalidate mismatch, current: %u, expected: %u\n",
+				  revalidate, expected_revalidates[i]);
+			return -EINVAL;
+		}
+	}
+
+	return 0;
+}
+
+TEST_F_CUSTOM(shared_data, file_revalidate)
+
+/**
+ * query_test_with_failures - Perform a query with deleted files as failures
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @start_number: Start number set in the digest to query
+ * @num_numbers: Number of numbers to query
+ * @removed: Array of digest lists that have been removed
+ * @num_removed: Number of elements of @removed
+ *
+ * This function performs a digest lookup for the specified number interval.
+ * Each digest list contains a digest with the same number that is used as
+ * prefix and suffix of the digest list file name.
+ *
+ * The query should succeed unless the number used as prefix/suffix of the
+ * digest list file name is found in the @removed array (the digest list is
+ * deleted on purpose). In that case, the expected return value for query_test()
+ * is -ENOENT.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int query_test_with_failures(struct _test_data_shared_data *self,
+				    struct __test_metadata *_metadata,
+				    unsigned int start_number,
+				    unsigned int num_numbers,
+				    unsigned int *removed,
+				    unsigned int num_removed)
+{
+	char filename[NAME_MAX + 1];
+	unsigned int i, j;
+	int ret, expected_ret;
+
+	for (i = start_number; i < start_number + num_numbers; i++) {
+		expected_ret = 0;
+
+		for (j = 0; j < num_removed; j++) {
+			if (removed[j] == i) {
+				expected_ret = -ENOENT;
+				break;
+			}
+		}
+
+		ret = snprintf(filename, sizeof(filename), "file%u", i);
+		if (ret < 0) {
+			write_log("Failed to set filename\n");
+			return -ENOSPC;
+		}
+
+		ret = query_test(self, _metadata, filename, HASH_ALGO_SHA256,
+				 DIGEST_CACHE_TYPE_CONTENT, i, 1);
+		if (ret != expected_ret) {
+			write_log("query_test() returned unexpected result, expected: %d, returned: %d\n",
+				  expected_ret, ret);
+			return -EINVAL;
+		}
+	}
+
+	return 0;
+}
+
+/**
+ * dir_reset - Test directory digest cache reset with directory changes
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function first ensures that the digests lookup works on a directory
+ * with the desired digest lists generated. Then, it progressively starts to
+ * make changes in the directory and ensures that the query succeeds for the
+ * digest lists that are still present in the directory.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int dir_reset(struct _test_data_shared_data *self,
+		     struct __test_metadata *_metadata)
+{
+	char filename[NAME_MAX + 1];
+	unsigned int i, removed[DIR_NUM_FILES];
+	int ret;
+
+	for (i = 0; i < DIR_NUM_FILES; i++) {
+		ret = snprintf(filename, sizeof(filename), "file%u", i);
+		if (ret < 0) {
+			write_log("Failed to set filename\n");
+			return -ENOSPC;
+		}
+
+		ret = create_file(self->base_dirfd, filename, NULL);
+		if (ret < 0) {
+			write_log("Failed to create %s/%s linked to NULL (%s)\n",
+				  self->base_dir, filename, strerror(-ret));
+			return ret;
+		}
+
+		ret = snprintf(filename, sizeof(filename), "tlv-digest_list%u",
+			       i);
+		if (ret < 0) {
+			write_log("Failed to set filename\n");
+			return -ENOSPC;
+		}
+
+		ret = gen_tlv_list_seq(self->digest_lists_dirfd, filename,
+				       HASH_ALGO_SHA256,
+				       DIGEST_CACHE_TYPE_CONTENT, i, 1,
+				       TLV_NO_FAILURE);
+		if (ret < 0) {
+			write_log("Failed to generate digest list %s/%s (%s)\n",
+				  self->digest_lists_dir, filename,
+				  strerror(-ret));
+			return ret;
+		}
+	}
+
+	ret = query_test_with_failures(self, _metadata, 0, DIR_NUM_FILES,
+				       removed, 0);
+	if (ret < 0) {
+		write_log("query_test_with_failures() returned unexpected result, expected: %d, returned: %d\n",
+			  0, ret);
+		return -EINVAL;
+	}
+
+	ret = unlinkat(self->digest_lists_dirfd,
+		       "tlv-digest_list" DIR_FIRST_REMOVED_STR, 0);
+	if (ret == -1) {
+		write_log("Failed to unlink %s/%s (%s)\n",
+			  self->digest_lists_dir,
+			  "tlv-digest_list" DIR_FIRST_REMOVED_STR,
+			  strerror(errno));
+		return -errno;
+	}
+
+	removed[0] = DIR_FIRST_REMOVED;
+
+	ret = query_test_with_failures(self, _metadata, 0, DIR_NUM_FILES,
+				       removed, 1);
+	if (ret < 0) {
+		write_log("query_test_with_failures() returned unexpected result, expected: %d, returned: %d\n",
+			  0, ret);
+		return -EINVAL;
+	}
+
+	ret = renameat(self->digest_lists_dirfd,
+		       "tlv-digest_list" DIR_SECOND_REMOVED_STR,
+		       self->base_dirfd,
+		       "tlv-digest_list" DIR_SECOND_REMOVED_STR);
+	if (ret == -1) {
+		write_log("Failed to rename %s/%s to %s/%s (%s)\n",
+			  self->digest_lists_dir,
+			  "tlv-digest_list" DIR_SECOND_REMOVED_STR,
+			  self->base_dir,
+			  "tlv-digest_list" DIR_SECOND_REMOVED_STR,
+			  strerror(errno));
+		return -errno;
+	}
+
+	removed[1] = DIR_SECOND_REMOVED;
+
+	ret = query_test_with_failures(self, _metadata, 0, DIR_NUM_FILES,
+				       removed, DIR_NUM_REMOVED);
+	if (ret < 0) {
+		write_log("query_test_with_failures() returned unexpected result, expected: %d, returned: %d\n",
+			  0, ret);
+		return -EINVAL;
+	}
+
+	ret = renameat(self->base_dirfd,
+		       "tlv-digest_list" DIR_SECOND_REMOVED_STR,
+		       self->digest_lists_dirfd,
+		       "tlv-digest_list" DIR_SECOND_REMOVED_STR);
+	if (ret == -1) {
+		write_log("Failed to rename %s/%s to %s/%s (%s)\n",
+			  self->base_dir,
+			  "tlv-digest_list" DIR_SECOND_REMOVED_STR,
+			  self->digest_lists_dir,
+			  "tlv-digest_list" DIR_SECOND_REMOVED_STR,
+			strerror(errno));
+		return -errno;
+	}
+
+	ret = query_test_with_failures(self, _metadata, 0, DIR_NUM_FILES,
+				       removed, 1);
+	if (ret < 0) {
+		write_log("query_test_with_failures() returned unexpected result, expected: %d, returned: %d\n",
+			  0, ret);
+		return -EINVAL;
+	}
+
+	ret = create_file(self->base_dirfd, "file" DIR_NUM_FILES_STR, NULL);
+	if (ret < 0) {
+		write_log("Failed to create %s/%s linked to NULL (%s)\n",
+			  self->base_dir, "file" DIR_NUM_FILES_STR,
+			  strerror(-ret));
+		return ret;
+	}
+
+	ret = gen_tlv_list_seq(self->digest_lists_dirfd,
+			       "tlv-digest_list" DIR_NUM_FILES_STR,
+			       HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_CONTENT,
+			       DIR_NUM_FILES, 1, TLV_NO_FAILURE);
+	if (ret < 0) {
+		write_log("Failed to generate digest list %s/%s (%s)\n",
+			  self->digest_lists_dir,
+			  "tlv-digest_list" DIR_NUM_FILES_STR, strerror(-ret));
+		return ret;
+	}
+
+	ret = query_test_with_failures(self, _metadata, 0, DIR_NUM_FILES + 1,
+				       removed, 1);
+	if (ret < 0) {
+		write_log("query_test_with_failures() returned unexpected result, expected: %d, returned: %d\n",
+			  0, ret);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+TEST_F_CUSTOM(shared_data, dir_reset)
+
+/**
+ * dir_move - Test directory digest cache reset with directory move
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function generates a digest list and swaps the current digest lists
+ * directory with another and moves the generated digest list from the old
+ * directory to the new one.
+ *
+ * This function ensures that the lookup on the directory returns an error,
+ * despite there is in the filesystem a directory with the same path and
+ * content, but the actual directory inode changed.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int dir_move(struct _test_data_shared_data *self,
+		    struct __test_metadata *_metadata)
+{
+	char digest_list_filename[] = "tlv-digest_list";
+	int ret;
+
+	ret = gen_tlv_list_seq(self->digest_lists_dirfd, digest_list_filename,
+			       HASH_ALGO_SHA256, DIGEST_CACHE_TYPE_CONTENT,
+			       DIGEST_NUM_0, DIGEST_NUM_NUMBERS_1,
+			       TLV_NO_FAILURE);
+	if (ret < 0) {
+		write_log("Failed to generate digest list %s/%s (%s)\n",
+			  self->digest_lists_dir, digest_list_filename,
+			  strerror(-ret));
+		return ret;
+	}
+
+	ret = create_file(self->base_dirfd, "file", NULL);
+	if (ret < 0) {
+		write_log("Failed to create %s/file linked to NULL (%s)\n",
+			  self->base_dir, strerror(-ret));
+		return ret;
+	}
+
+	ret = query_test_rename(self, _metadata, "file", digest_list_filename,
+				HASH_ALGO_SHA256, DIGEST_NUM_0,
+				DIGEST_NUM_NUMBERS_1);
+	if (ret != -EAGAIN) {
+		write_log("query_test_rename() returned unexpected result, expected: %d, returned: %d\n",
+			  -EAGAIN, ret);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+TEST_F_CUSTOM(shared_data, dir_move)
+
+/**
+ * _check_verif_data - Test verification data with the filenames verifier
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @digest_list_filename: Digest list file name
+ * @num: Number in the digest to query
+ * @algo: Digest algorithm
+ *
+ * This function performs a digest lookup and checks whether or not the found
+ * digest cache has the correct digest list file name attached (the 'filenames'
+ * verifier was enabled before the digest cache was created).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int _check_verif_data(struct _test_data_shared_data *self,
+			     struct __test_metadata *_metadata,
+			     char *digest_list_filename, unsigned int num,
+			     enum hash_algo algo)
+{
+	char digest_list_filename_debug[NAME_MAX + 1];
+	char number[UINT64_STRLEN_NUL];
+	uint8_t digest[MAX_DIGEST_SIZE] = { 0 };
+	char digest_str[MAX_DIGEST_SIZE * HEX_PER_BYTE + 1] = { 0 };
+	unsigned long num_digest_cache;
+	ssize_t len;
+	int ret;
+
+	memcpy(digest, &num, sizeof(num));
+
+	bin2hex(digest_str, digest, hash_digest_size[algo]);
+
+	ret = send_cmd(self, _metadata, "%s|%s/file|%s:%s|%s",
+		       commands_str[DIGEST_CACHE_LOOKUP_DIGEST], self->base_dir,
+		       hash_algo_name[algo], digest_str,
+		       digest_cache_types[DIGEST_CACHE_TYPE_CONTENT]);
+	if (ret < 0)
+		return ret;
+
+	ret = send_cmd(self, _metadata, "%s|%s",
+		       commands_str[DIGEST_CACHE_SET_VERIF],
+		       verifs_str[VERIF_FILENAME]);
+	if (ret < 0)
+		return ret;
+
+	ret = recv_cmd(self, _metadata, digest_list_filename_debug,
+		       sizeof(digest_list_filename_debug) - 1, &len);
+	if (ret < 0)
+		return ret;
+
+	digest_list_filename_debug[len] = '\0';
+
+	if (strcmp(digest_list_filename, digest_list_filename_debug)) {
+		write_log("Digest list filenames mismatch: expected: %s, debug: %s\n",
+			  digest_list_filename, digest_list_filename_debug);
+		return -EINVAL;
+	}
+
+	ret = send_cmd(self, _metadata, "%s|%s",
+		       commands_str[DIGEST_CACHE_SET_VERIF],
+		       verifs_str[VERIF_NUMBER]);
+	if (ret < 0)
+		return ret;
+
+	ret = recv_cmd(self, _metadata, number, sizeof(number) - 1, &len);
+	if (ret < 0)
+		return ret;
+
+	number[len] = '\0';
+
+	num_digest_cache = strtoul(number, NULL, 0);
+	if (num_digest_cache != num) {
+		write_log("Digest list number mismatch: expected: %u, digest cache: %lu\n",
+			  num, num_digest_cache);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/**
+ * check_verif_data - Test verification data with the filenames verifier
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function generates several digest lists and checks the verification
+ * data first by doing a digest lookup on the file digest cache directly
+ * (by setting the digest list in the trusted.digest_cache.list xattr of file),
+ * and then by doing a digest lookup on the directory.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int check_verif_data(struct _test_data_shared_data *self,
+			    struct __test_metadata *_metadata)
+{
+	char digest_list_filename[NAME_MAX + 1];
+	int ret, i;
+
+	ret = send_cmd(self, _metadata, "%s|%s",
+		       commands_str[DIGEST_CACHE_ENABLE_VERIF],
+		       verifs_str[VERIF_FILENAME]);
+	if (ret < 0)
+		return ret;
+
+	ret = send_cmd(self, _metadata, "%s|%s",
+		       commands_str[DIGEST_CACHE_ENABLE_VERIF],
+		       verifs_str[VERIF_NUMBER]);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * Reverse order is intentional, so that directory entries are created
+	 * in the opposite order as when they are searched (when prefetching is
+	 * requested).
+	 */
+	for (i = NUM_DIGEST_LISTS_PREFETCH; i >= 0; i--) {
+		ret = snprintf(digest_list_filename,
+			       sizeof(digest_list_filename),
+			       "%d-tlv-digest_list%d", i, i);
+		if (ret < 0) {
+			write_log("Failed to set filename\n");
+			return -ENOSPC;
+		}
+
+		ret = gen_tlv_list_seq(self->digest_lists_dirfd,
+				       digest_list_filename,
+				       HASH_ALGO_SHA256,
+				       DIGEST_CACHE_TYPE_CONTENT, i, 1,
+				       TLV_NO_FAILURE);
+		if (ret < 0) {
+			write_log("Failed to generate digest list %s/%s (%s)\n",
+				  self->digest_lists_dir, digest_list_filename,
+				  strerror(-ret));
+			return ret;
+		}
+
+		ret = create_file(self->base_dirfd, "file",
+				  digest_list_filename);
+		if (ret < 0) {
+			write_log("Failed to create %s/file linked to %s (%s)\n",
+				  self->base_dir, digest_list_filename,
+				  strerror(-ret));
+			return ret;
+		}
+
+		/* Perform the test with the digest list set in the xattr. */
+		ret = _check_verif_data(self, _metadata, digest_list_filename,
+					i, HASH_ALGO_SHA256);
+		if (ret < 0) {
+			write_log("_check_verif_data() returned unexpected result, expected: %d, returned: %d\n",
+				  0, ret);
+			return -EINVAL;
+		}
+
+		ret = unlinkat(self->base_dirfd, "file", 0);
+		if (ret == -1) {
+			write_log("Failed to unlink %s/file (%s)\n",
+				  self->base_dir, strerror(errno));
+			return -errno;
+		}
+	}
+
+	for (i = 0; i < NUM_DIGEST_LISTS_PREFETCH + 1; i++) {
+		ret = create_file(self->base_dirfd, "file", NULL);
+		if (ret < 0) {
+			write_log("Failed to create %s/file linked to NULL (%s)\n",
+				  self->base_dir, strerror(-ret));
+			return ret;
+		}
+
+		ret = snprintf(digest_list_filename,
+			       sizeof(digest_list_filename),
+			       "%d-tlv-digest_list%d", i, i);
+		if (ret < 0) {
+			write_log("Failed to set filename\n");
+			return -ENOSPC;
+		}
+
+		/* Perform the test without the digest list set in the xattr. */
+		ret = _check_verif_data(self, _metadata, digest_list_filename,
+					i, HASH_ALGO_SHA256);
+		if (ret < 0) {
+			write_log("_check_verif_data() returned unexpected result, expected: %u, returned: %d\n",
+				  0, ret);
+			return -EINVAL;
+		}
+
+		ret = unlinkat(self->base_dirfd, "file", 0);
+		if (ret == -1) {
+			write_log("Failed to unlink %s/file (%s)\n",
+				  self->base_dir, strerror(errno));
+			return -errno;
+		}
+	}
+
+	return 0;
+}
+
+/**
+ * verif_data_no_prefetch - Test verification data without prefetching
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function checks the verification data without enabling prefetching
+ * of the parent directory of the digest lists.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int verif_data_no_prefetch(struct _test_data_shared_data *self,
+				  struct __test_metadata *_metadata)
+{
+	if (self->no_kprobe)
+		SKIP(return 0, "kprobe-based verifiers not available");
+
+	return check_verif_data(self, _metadata);
+}
+
+TEST_F_CUSTOM(shared_data, verif_data_no_prefetch)
+
+/**
+ * verif_data_prefetch - Test verification data with prefetching
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * This function checks the verification data after enabling prefetching
+ * of the parent directory of the digest lists.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int verif_data_prefetch(struct _test_data_shared_data *self,
+			       struct __test_metadata *_metadata)
+{
+	int ret;
+
+	if (self->no_kprobe)
+		SKIP(return 0, "kprobe-based verifiers not available");
+
+	ret = lsetxattr(self->digest_lists_dir, XATTR_NAME_DIG_PREFETCH, "1", 1,
+			0);
+	if (ret == -1) {
+		write_log("Failed to set xattr %s to %s (%s)\n",
+			  XATTR_NAME_DIG_PREFETCH, self->digest_lists_dir,
+			  strerror(errno));
+		return -errno;
+	}
+
+	return check_verif_data(self, _metadata);
+}
+
+TEST_F_CUSTOM(shared_data, verif_data_prefetch)
+
+/**
+ * check_digest_list_filenames - Check prefetched/parsed digest list file names
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @start_number: Start sequence number of the digest list
+ * @num_digest_lists: Number of digest lists to prefetch
+ *
+ * This function reads the prefetch buffer in the VFS containing the list of
+ * prefetched and parsed digest lists, and compares it with the expected list
+ * of digest lists, generated from the @start_number and @num_digest_lists
+ * parameters.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int check_digest_list_filenames(struct _test_data_shared_data *self,
+				       struct __test_metadata *_metadata,
+				       unsigned int start_number,
+				       unsigned int num_digest_lists)
+{
+	size_t buf_len = sizeof(self->buffer) / 2;
+	char *digest_lists = self->buffer;
+	char *digest_lists_debug = self->buffer + buf_len;
+	size_t offset = 0;
+	unsigned int i;
+	ssize_t len;
+	int ret;
+
+	memset(digest_lists_debug, 0, buf_len);
+	memset(digest_lists, 0, buf_len);
+
+	ret = recv_cmd(self, _metadata, digest_lists_debug, buf_len - 1, &len);
+	if (ret < 0)
+		return ret;
+
+	for (i = start_number; i < start_number + num_digest_lists; i++) {
+		len = snprintf(digest_lists + offset, buf_len - offset,
+			       "%s%u-tlv-digest_list%u", offset ? "," : "", i,
+			       i);
+		if (len < 0 || (size_t)len >= buf_len - offset) {
+			write_log("Not enough space to store digest list file names\n");
+			return -ENOSPC;
+		}
+
+		offset += len;
+	}
+
+	if (strcmp(digest_lists, digest_lists_debug) != 0) {
+		write_log("Digest list filenames mismatch: expected: %s, debug: %s\n",
+			  digest_lists, digest_lists_debug);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/**
+ * check_prefetch_list_sync - Check prefetched/parsed digest lists (sync)
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @start_number: Start sequence number of the digest list
+ * @num_digest_lists: Number of digest lists to prefetch
+ *
+ * Check the prefetching buffer for the digest lists interval specified with the
+ * @start_number and @num_digest_lists parameters. Setup a file linked to the
+ * last digest list in the interval, to see if a digest cache is created from it
+ * and the previous ones are prefetched. It is the synchronous version, there
+ * are no concurrent requests.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int check_prefetch_list_sync(struct _test_data_shared_data *self,
+				    struct __test_metadata *_metadata,
+				    unsigned int start_number,
+				    unsigned int num_digest_lists)
+{
+	char digest_list_filename[NAME_MAX + 1], filename[NAME_MAX + 1];
+	unsigned int last_number = start_number + num_digest_lists - 1;
+	int ret;
+
+	ret = snprintf(filename, sizeof(filename), "file%u", last_number);
+	if (ret < 0) {
+		write_log("Failed to set filename\n");
+		return -ENOSPC;
+	}
+
+	ret = snprintf(digest_list_filename, sizeof(digest_list_filename),
+		       "%u-tlv-digest_list%u", last_number, last_number);
+	if (ret < 0) {
+		write_log("Failed to set filename\n");
+		return -ENOSPC;
+	}
+
+	ret = create_file(self->base_dirfd, filename, digest_list_filename);
+	if (ret < 0) {
+		write_log("Failed to create %s/%s linked to %s (%s)\n",
+			  self->base_dir, filename, digest_list_filename,
+			  strerror(-ret));
+		return ret;
+	}
+
+	ret = send_cmd(self, _metadata, "%s|%s/%s",
+		       commands_str[DIGEST_CACHE_GET], self->base_dir,
+		       filename);
+	if (ret < 0) {
+		write_log("send_cmd() returned unexpected result, expected: %d, returned: %d\n",
+			  0, ret);
+		return -EINVAL;
+	}
+
+	ret = check_digest_list_filenames(self, _metadata, start_number,
+					  num_digest_lists);
+	if (ret < 0)
+		return ret;
+
+	ret = unlinkat(self->base_dirfd, filename, 0);
+	if (ret == -1) {
+		write_log("Failed to unlink %s/%s (%s)\n", self->base_dir,
+			  filename, strerror(errno));
+		return -errno;
+	}
+
+	return send_cmd(self, _metadata, "%s", commands_str[DIGEST_CACHE_PUT]);
+}
+
+/**
+ * digest_cache_async_req - Execute a DIGEST_CACHE_GET_PUT command in a thread
+ * @arg: Thread argument
+ *
+ * Execute a DIGEST_CACHE_GET_PUT command in a thread with the passed argument.
+ *
+ * Return: NULL on success, an error pointer otherwise.
+ */
+static void *digest_cache_async_req(void *arg)
+{
+	struct thread_arg *t_arg = arg;
+	char buffer[BUF_SIZE];
+	int ret, cmd_len, debugfd;
+
+	usleep(t_arg->delay);
+
+	cmd_len = snprintf(buffer, sizeof(buffer), "%s|%s/file%u",
+			   commands_str[DIGEST_CACHE_GET_PUT], t_arg->base_dir,
+			   t_arg->suffix);
+	if (cmd_len < 0)
+		return (void *)(long)-ENOSPC;
+
+	debugfd = open(DIGEST_CACHE_DEBUG_INTERFACE, O_RDWR, 0);
+	if (debugfd == -1)
+		return (void *)(long)-EIO;
+
+	ret = write(debugfd, buffer, cmd_len);
+
+	close(debugfd);
+
+	if (ret != cmd_len)
+		return (void *)(long)-EIO;
+
+	return NULL;
+}
+
+/**
+ * check_prefetch_list_async - Check prefetched/parsed digest lists (async)
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @start_number: Start sequence number of the digest list
+ * @num_digest_lists: Number of digest lists to prefetch
+ *
+ * Check the prefetching buffer for the digest lists interval specified with the
+ * @start_number and @num_digest_lists parameters. For each number in the
+ * interval, create a file with the number as suffix, and link it to a digest
+ * list with the same number as prefix/suffix. Send the number interval to the
+ * VFS, so that the latter can do a batch of asynchronous and concurrent get/put
+ * requests on the created files. Prefetching should always return the same list
+ * of digest list file names, regardless of which get/put request is served
+ * first.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int check_prefetch_list_async(struct _test_data_shared_data *self,
+				     struct __test_metadata *_metadata,
+				     unsigned int start_number,
+				     unsigned int num_digest_lists)
+{
+	char digest_list_filename[NAME_MAX + 1], filename[NAME_MAX + 1];
+	pthread_t t[NUM_DIGEST_LISTS_PREFETCH];
+	struct thread_arg t_arg[NUM_DIGEST_LISTS_PREFETCH];
+	unsigned int i, j, seed = time(NULL);
+	void *res;
+	int ret = 0;
+
+	for (i = start_number; i < start_number + num_digest_lists; i++) {
+		ret = snprintf(filename, sizeof(filename), "file%u",
+			       NUM_DIGEST_LISTS_PREFETCH - 1 - i);
+		if (ret < 0) {
+			write_log("Failed to set filename\n");
+			return -ENOSPC;
+		}
+
+		ret = snprintf(digest_list_filename,
+			       sizeof(digest_list_filename),
+			       "%u-tlv-digest_list%u", i, i);
+		if (ret < 0) {
+			write_log("Failed to set filename\n");
+			return -ENOSPC;
+		}
+
+		ret = create_file(self->base_dirfd, filename,
+				  digest_list_filename);
+		if (ret < 0) {
+			write_log("Failed to create %s/%s linked to %s (%s)\n",
+				  self->base_dir, filename,
+				  digest_list_filename, strerror(-ret));
+			return ret;
+		}
+	}
+
+	srand(seed);
+
+	/* Do batch of get/put to test with concurrent requests. */
+	for (i = 0; i < NUM_DIGEST_LISTS_PREFETCH; i++) {
+		t_arg[i].suffix = i;
+		t_arg[i].delay = rand() % 100000;
+		t_arg[i].base_dir = self->base_dir;
+
+		ret = pthread_create(&t[i], 0, digest_cache_async_req,
+				     &t_arg[i]);
+		if (ret != 0)
+			break;
+	}
+
+	for (j = 0; j < i; j++) {
+		pthread_join(t[j], &res);
+		if (res && ret == 0)
+			ret = -EINVAL;
+	}
+
+	if (ret != 0)
+		return ret > 0 ? -ret : ret;
+
+	return check_digest_list_filenames(self, _metadata, start_number,
+					   num_digest_lists);
+}
+
+/**
+ * prepare_prefetch - Generate digest lists and setup env for prefetch tests
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ * @start_number: Start sequence number of the digest list
+ * @num_digest_lists: Number of digest lists to generate
+ *
+ * Generate the digest lists and enable prefetching in the parent directory.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int prepare_prefetch(struct _test_data_shared_data *self,
+			    struct __test_metadata *_metadata,
+			    unsigned int start_number,
+			    unsigned int num_digest_lists)
+{
+	char digest_list_filename[NAME_MAX + 1];
+	int ret, i;
+
+	ret = send_cmd(self, _metadata, "%s|%s",
+		       commands_str[DIGEST_CACHE_ENABLE_VERIF],
+		       verifs_str[VERIF_PREFETCH]);
+	if (ret < 0)
+		return ret;
+
+	ret = send_cmd(self, _metadata, "%s|%s",
+		       commands_str[DIGEST_CACHE_SET_VERIF],
+		       verifs_str[VERIF_PREFETCH]);
+	if (ret < 0)
+		return ret;
+
+	for (i = (int)(start_number + num_digest_lists - 1);
+	     i >= (int)start_number; i--) {
+		ret = snprintf(digest_list_filename,
+			       sizeof(digest_list_filename),
+			       "%d-tlv-digest_list%d", i, i);
+		if (ret < 0) {
+			write_log("Failed to set filename\n");
+			return -ENOSPC;
+		}
+
+		ret = gen_tlv_list_seq(self->digest_lists_dirfd,
+				       digest_list_filename,
+				       HASH_ALGO_SHA256,
+				       DIGEST_CACHE_TYPE_CONTENT, i, 1,
+				       TLV_NO_FAILURE);
+		if (ret < 0) {
+			write_log("Failed to generate digest list %s/%s (%s)\n",
+				  self->digest_lists_dir, digest_list_filename,
+				  strerror(-ret));
+			return ret;
+		}
+	}
+
+	ret = fsetxattr(self->digest_lists_dirfd, XATTR_NAME_DIG_PREFETCH, "1",
+			1, 0);
+	if (ret == -1) {
+		write_log("Failed to set xattr %s to %s (%s)\n",
+			  XATTR_NAME_DIG_PREFETCH, self->digest_lists_dir,
+			  strerror(errno));
+		return -errno;
+	}
+
+	return 0;
+}
+
+/**
+ * prefetch_sync - Test prefetch with synchronous requests
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * Test the prefetching functionality with synchronous requests.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int prefetch_sync(struct _test_data_shared_data *self,
+			 struct __test_metadata *_metadata)
+{
+	unsigned int i;
+	int ret;
+
+	if (self->no_kprobe)
+		SKIP(return 0, "kprobe-based verifiers not available");
+
+	ret = prepare_prefetch(self, _metadata, 0, NUM_DIGEST_LISTS_PREFETCH);
+	if (ret < 0)
+		return ret;
+
+	for (i = 0; i < NUM_DIGEST_LISTS_PREFETCH; i += PREFETCH_GROUP) {
+		ret = check_prefetch_list_sync(self, _metadata, i,
+					       PREFETCH_GROUP);
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
+TEST_F_CUSTOM(shared_data, prefetch_sync)
+
+/**
+ * prefetch_async - Test prefetch with asynchronous requests
+ * @self: Test shared state
+ * @_metadata: Test metadata
+ *
+ * Test the prefetching functionality with asynchronous requests.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int prefetch_async(struct _test_data_shared_data *self,
+			  struct __test_metadata *_metadata)
+{
+	int ret;
+
+	if (self->no_kprobe)
+		SKIP(return 0, "kprobe-based verifiers not available");
+
+	ret = prepare_prefetch(self, _metadata, 0, NUM_DIGEST_LISTS_PREFETCH);
+	if (ret < 0)
+		return ret;
+
+	return check_prefetch_list_async(self, _metadata, 0,
+					 NUM_DIGEST_LISTS_PREFETCH);
+}
+
+TEST_F_CUSTOM(shared_data, prefetch_async)
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/digest_cache/common.h b/tools/testing/selftests/digest_cache/common.h
index ab2c5b15f77d..e418dedf398e 100644
--- a/tools/testing/selftests/digest_cache/common.h
+++ b/tools/testing/selftests/digest_cache/common.h
@@ -66,6 +66,81 @@ enum VERIFS {
 	VERIF__LAST
 };
 
+/**
+ * enum tlv_failures - TLV failure to inject
+ * @TLV_NO_FAILURE: No failure
+ * @TLV_FAILURE_ALGO_LEN: Wrong length of algorithm field
+ * @TLV_FAILURE_ALGO_MISMATCH: Mismatch between algorithm and digests
+ * @TLV_FAILURE_NUM_DIGESTS: Mismatch between number of digests and TLV entries
+ * @TLV_FAILURE_DIGEST_TYPE: Invalid digest type
+ * @TLV_FAILURE_DUP_ALGO: Duplicate TLV_DIGEST_LIST_ALGO record
+ * @TLV_FAILURE_DUP_DIGEST_TYPE: Duplicate TLV_DIGEST_LIST_DIGEST_TYPE record
+ * @TLV_FAILURE_DUP_NUM_ENTRIES: Duplicate TLV_DIGEST_LIST_NUM_ENTRIES record
+ * @TLV_FAILURE__LAST: Last
+ *
+ * This enumerator contains the failures to inject during the generation of
+ * a tlv digest list.
+ */
+enum tlv_failures {
+	TLV_NO_FAILURE,
+	TLV_FAILURE_ALGO_LEN,
+	TLV_FAILURE_ALGO_MISMATCH,
+	TLV_FAILURE_NUM_DIGESTS,
+	TLV_FAILURE_DIGEST_TYPE,
+	TLV_FAILURE_DUP_ALGO,
+	TLV_FAILURE_DUP_DIGEST_TYPE,
+	TLV_FAILURE_DUP_NUM_ENTRIES,
+	TLV_FAILURE__LAST
+};
+
+/**
+ * enum file_changes - File changes to perform
+ * @FILE_WRITE: Write a file
+ * @FILE_TRUNCATE: Truncate a file from the path
+ * @FILE_FTRUNCATE: Truncate a file from the file descriptor
+ * @FILE_UNLINK: Unlink a file
+ * @FILE_RENAME: Rename a file
+ * @FILE_SETXATTR: Set trusted.digest_cache.list xattr
+ * @FILE_REMOVEXATTR: Remove trusted.digest_cache.list xattr
+ * @FILE_CHANGE__LAST: Last
+ *
+ * This enumerator contains the type of file changes to perform when testing
+ * digest cache reset.
+ */
+enum file_changes {
+	FILE_WRITE,
+	FILE_TRUNCATE,
+	FILE_FTRUNCATE,
+	FILE_UNLINK,
+	FILE_RENAME,
+	FILE_SETXATTR,
+	FILE_REMOVEXATTR,
+	FILE_CHANGE__LAST
+};
+
+/**
+ * enum revalidate_changes - Revalidate changes to perform
+ * @REVALIDATE_NO_CHANGE: No change
+ * @REVALIDATE_SETXATTR: Set trusted.digest_cache.list xattr
+ * @REVALIDATE_REMOVEXATTR: Remove trusted.digest_cache.list xattr
+ * @REVALIDATE_NEW_DIR_ENTRY: Add new directory entry
+ * @REVALIDATE_RESET: Reset digest cache
+ * @REVALIDATE_CHMOD: Change file attribute
+ * @REVALIDATE__LAST: Last
+ *
+ * This enumerator contains the type of changes to do before revalidating a
+ * digest lookup result.
+ */
+enum revalidate_changes {
+	REVALIDATE_NO_CHANGE,
+	REVALIDATE_SETXATTR,
+	REVALIDATE_REMOVEXATTR,
+	REVALIDATE_NEW_DIR_ENTRY,
+	REVALIDATE_RESET,
+	REVALIDATE_CHMOD,
+	REVALIDATE__LAST
+};
+
 extern const char *const commands_str[DIGEST_CACHE__LAST];
 extern const char *const verifs_str[VERIF__LAST];
 
diff --git a/tools/testing/selftests/digest_cache/common_user.c b/tools/testing/selftests/digest_cache/common_user.c
new file mode 100644
index 000000000000..46079534cadf
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/common_user.c
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Code taken from lib/hexdump.c and lib/crypto/hash_info.c.
+ *
+ * Add common code in user space for testing the Integrity Digest Cache.
+ */
+
+#include <stddef.h>
+
+#include "common_user.h"
+
+static const char hex_asc[] = "0123456789abcdef";
+
+#define hex_asc_lo(x)   hex_asc[((x) & 0x0f)]
+#define hex_asc_hi(x)   hex_asc[((x) & 0xf0) >> 4]
+
+static inline char *hex_byte_pack(char *buf, unsigned char byte)
+{
+	*buf++ = hex_asc_hi(byte);
+	*buf++ = hex_asc_lo(byte);
+	return buf;
+}
+
+char *bin2hex(char *dst, const void *src, size_t count)
+{
+	const unsigned char *_src = src;
+
+	while (count--)
+		dst = hex_byte_pack(dst, *_src++);
+	return dst;
+}
+
+const char *const hash_algo_name[HASH_ALGO__LAST] = {
+	[HASH_ALGO_MD4]		= "md4",
+	[HASH_ALGO_MD5]		= "md5",
+	[HASH_ALGO_SHA1]	= "sha1",
+	[HASH_ALGO_RIPE_MD_160]	= "rmd160",
+	[HASH_ALGO_SHA256]	= "sha256",
+	[HASH_ALGO_SHA384]	= "sha384",
+	[HASH_ALGO_SHA512]	= "sha512",
+	[HASH_ALGO_SHA224]	= "sha224",
+	[HASH_ALGO_RIPE_MD_128]	= "rmd128",
+	[HASH_ALGO_RIPE_MD_256]	= "rmd256",
+	[HASH_ALGO_RIPE_MD_320]	= "rmd320",
+	[HASH_ALGO_WP_256]	= "wp256",
+	[HASH_ALGO_WP_384]	= "wp384",
+	[HASH_ALGO_WP_512]	= "wp512",
+	[HASH_ALGO_TGR_128]	= "tgr128",
+	[HASH_ALGO_TGR_160]	= "tgr160",
+	[HASH_ALGO_TGR_192]	= "tgr192",
+	[HASH_ALGO_SM3_256]	= "sm3",
+	[HASH_ALGO_STREEBOG_256] = "streebog256",
+	[HASH_ALGO_STREEBOG_512] = "streebog512",
+	[HASH_ALGO_SHA3_256]    = "sha3-256",
+	[HASH_ALGO_SHA3_384]    = "sha3-384",
+	[HASH_ALGO_SHA3_512]    = "sha3-512",
+};
+
+const int hash_digest_size[HASH_ALGO__LAST] = {
+	[HASH_ALGO_MD4]		= MD5_DIGEST_SIZE,
+	[HASH_ALGO_MD5]		= MD5_DIGEST_SIZE,
+	[HASH_ALGO_SHA1]	= SHA1_DIGEST_SIZE,
+	[HASH_ALGO_RIPE_MD_160]	= RMD160_DIGEST_SIZE,
+	[HASH_ALGO_SHA256]	= SHA256_DIGEST_SIZE,
+	[HASH_ALGO_SHA384]	= SHA384_DIGEST_SIZE,
+	[HASH_ALGO_SHA512]	= SHA512_DIGEST_SIZE,
+	[HASH_ALGO_SHA224]	= SHA224_DIGEST_SIZE,
+	[HASH_ALGO_RIPE_MD_128]	= RMD128_DIGEST_SIZE,
+	[HASH_ALGO_RIPE_MD_256]	= RMD256_DIGEST_SIZE,
+	[HASH_ALGO_RIPE_MD_320]	= RMD320_DIGEST_SIZE,
+	[HASH_ALGO_WP_256]	= WP256_DIGEST_SIZE,
+	[HASH_ALGO_WP_384]	= WP384_DIGEST_SIZE,
+	[HASH_ALGO_WP_512]	= WP512_DIGEST_SIZE,
+	[HASH_ALGO_TGR_128]	= TGR128_DIGEST_SIZE,
+	[HASH_ALGO_TGR_160]	= TGR160_DIGEST_SIZE,
+	[HASH_ALGO_TGR_192]	= TGR192_DIGEST_SIZE,
+	[HASH_ALGO_SM3_256]	= SM3256_DIGEST_SIZE,
+	[HASH_ALGO_STREEBOG_256] = STREEBOG256_DIGEST_SIZE,
+	[HASH_ALGO_STREEBOG_512] = STREEBOG512_DIGEST_SIZE,
+	[HASH_ALGO_SHA3_256]    = SHA3_256_DIGEST_SIZE,
+	[HASH_ALGO_SHA3_384]    = SHA3_384_DIGEST_SIZE,
+	[HASH_ALGO_SHA3_512]    = SHA3_512_DIGEST_SIZE,
+};
diff --git a/tools/testing/selftests/digest_cache/common_user.h b/tools/testing/selftests/digest_cache/common_user.h
new file mode 100644
index 000000000000..d114f2c0c51a
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/common_user.h
@@ -0,0 +1,39 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Header of common_user.c. */
+
+#include <linux/types.h>
+#include <stddef.h>
+#include <stdint.h>
+
+#include "../../../../include/uapi/linux/hash_info.h"
+#include "common.h"
+
+#define MD5_DIGEST_SIZE 16
+#define SHA1_DIGEST_SIZE 20
+#define RMD160_DIGEST_SIZE 20
+#define SHA256_DIGEST_SIZE 32
+#define SHA384_DIGEST_SIZE 48
+#define SHA512_DIGEST_SIZE 64
+#define SHA224_DIGEST_SIZE 28
+#define RMD128_DIGEST_SIZE 16
+#define RMD256_DIGEST_SIZE 32
+#define RMD320_DIGEST_SIZE 40
+#define WP256_DIGEST_SIZE 32
+#define WP384_DIGEST_SIZE 48
+#define WP512_DIGEST_SIZE 64
+#define TGR128_DIGEST_SIZE 16
+#define TGR160_DIGEST_SIZE 20
+#define TGR192_DIGEST_SIZE 24
+#define SM3256_DIGEST_SIZE 32
+#define STREEBOG256_DIGEST_SIZE 32
+#define STREEBOG512_DIGEST_SIZE 64
+#define SHA3_224_DIGEST_SIZE	(224 / 8)
+#define SHA3_256_DIGEST_SIZE	(256 / 8)
+#define SHA3_384_DIGEST_SIZE	(384 / 8)
+#define SHA3_512_DIGEST_SIZE	(512 / 8)
+
+#define HEX_PER_BYTE 2U
+
+char *bin2hex(char *dst, const void *src, size_t count);
+extern const char *const hash_algo_name[HASH_ALGO__LAST];
+extern const int hash_digest_size[HASH_ALGO__LAST];
diff --git a/tools/testing/selftests/digest_cache/generators.c b/tools/testing/selftests/digest_cache/generators.c
new file mode 100644
index 000000000000..91227dc46b76
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/generators.c
@@ -0,0 +1,261 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Generate digest lists for testing.
+ */
+
+#include <stddef.h>
+#include <fcntl.h>
+#include <errno.h>
+#include <limits.h>
+#include <string.h>
+#include <unistd.h>
+#include <stdlib.h>
+#include <endian.h>
+#include <sys/xattr.h>
+
+#include "generators.h"
+#include "../../../../include/uapi/linux/hash_info.h"
+#include "../../../../include/uapi/linux/xattr.h"
+#include "../../../../include/uapi/linux/tlv_digest_list.h"
+#include "../../../../include/uapi/linux/tlv_parser.h"
+
+static const enum tlv_digest_types
+digest_cache_types_map[DIGEST_CACHE_TYPE__LAST] = {
+	[DIGEST_CACHE_TYPE_CONTENT] = TLV_DIGEST_TYPE_CONTENT,
+	[DIGEST_CACHE_TYPE_FSVERITY] = TLV_DIGEST_TYPE_FSVERITY,
+};
+
+/**
+ * get_digests - Get a digest array with each digest containing a seq. number
+ * @start_number: Starting number of the sequence
+ * @num_numbers: Num of numbers in the sequence
+ *
+ * This function generates an array of digests containing sequence numbers.
+ *
+ * Return: An array of digests on success, NULL otherwise.
+ */
+static struct digest *get_digests(unsigned int start_number,
+				  unsigned int num_numbers)
+{
+	struct digest *digests;
+	unsigned int i, val;
+
+	digests = calloc(num_numbers, sizeof(*digests));
+	if (!digests)
+		return NULL;
+
+	for (i = 0; i < num_numbers; i++) {
+		val = start_number + i;
+		memcpy(digests[i].d, &val, sizeof(val));
+	}
+
+	return digests;
+}
+
+/**
+ * gen_tlv_list - Generate a tlv digest list
+ * @temp_dirfd: Digest lists directory file descriptor
+ * @digest_list_filename: Digest list file name
+ * @algo: Digest algorithm
+ * @digest_type: Digest type
+ * @digests: Array of digests to add to the digest list
+ * @num_digests: Num of @digests
+ * @failure: Tlv digest list failure to inject
+ *
+ * This function generates a tlv digest list.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int gen_tlv_list(int temp_dirfd, const char *digest_list_filename,
+		 enum hash_algo algo, enum digest_cache_types digest_type,
+		 struct digest *digests, unsigned int num_digests,
+		 enum tlv_failures failure)
+{
+	unsigned int _num_digests = num_digests;
+	uint16_t _algo = htobe16(algo);
+	uint16_t _digest_type = htobe16(digest_cache_types_map[digest_type]);
+	uint32_t _num_entries = htobe32(_num_digests);
+	unsigned int i, digest_len = hash_digest_size[algo];
+	unsigned int algo_entries = 1, digest_type_entries = 1;
+	unsigned int num_entries_entries = 1;
+	ssize_t len;
+	int ret, fd;
+
+	struct tlv_entry algo_entry = {
+		.field = htobe16(TLV_DIGEST_LIST_ALGO),
+		.length = htobe32(sizeof(_algo)),
+	};
+
+	struct tlv_entry digest_type_entry = {
+		.field = htobe16(TLV_DIGEST_LIST_DIGEST_TYPE),
+		.length = htobe32(sizeof(_digest_type)),
+	};
+
+	struct tlv_entry num_entries_entry = {
+		.field = htobe16(TLV_DIGEST_LIST_NUM_ENTRIES),
+		.length = htobe32(sizeof(_num_entries)),
+	};
+
+	struct tlv_entry entry_digest = {
+		.field = htobe16(TLV_DIGEST_LIST_ENTRY_DIGEST),
+		.length = htobe32(digest_len),
+	};
+
+	struct tlv_entry entry_entry = {
+		.field = htobe16(TLV_DIGEST_LIST_ENTRY),
+		.length = htobe32(sizeof(entry_digest) + digest_len),
+	};
+
+	switch (failure) {
+	case TLV_FAILURE_ALGO_LEN:
+		algo_entry.length = htobe32(sizeof(_algo) / 2);
+		break;
+	case TLV_FAILURE_ALGO_MISMATCH:
+		_algo = htobe16(algo - 1);
+		break;
+	case TLV_FAILURE_NUM_DIGESTS:
+		_num_digests = 0;
+		break;
+	case TLV_FAILURE_DIGEST_TYPE:
+		_digest_type = htobe16(TLV_DIGEST_TYPE__LAST);
+		break;
+	case TLV_FAILURE_DUP_ALGO:
+		algo_entries++;
+		break;
+	case TLV_FAILURE_DUP_DIGEST_TYPE:
+		digest_type_entries++;
+		break;
+	case TLV_FAILURE_DUP_NUM_ENTRIES:
+		num_entries_entries++;
+		break;
+	default:
+		break;
+	}
+
+	fd = openat(temp_dirfd, digest_list_filename,
+		    O_WRONLY | O_CREAT | O_TRUNC, 0600);
+	if (fd == -1)
+		return -errno;
+
+	ret = -EIO;
+
+	for (i = 0; i < algo_entries; i++) {
+		len = write(fd, (uint8_t *)&algo_entry, sizeof(algo_entry));
+		if (len != sizeof(algo_entry))
+			goto out;
+
+		len = write(fd, (uint8_t *)&_algo, sizeof(_algo));
+		if (len != sizeof(_algo))
+			goto out;
+	}
+
+	for (i = 0; i < digest_type_entries; i++) {
+		len = write(fd, (uint8_t *)&digest_type_entry,
+			    sizeof(digest_type_entry));
+		if (len != sizeof(digest_type_entry))
+			goto out;
+
+		len = write(fd, (uint8_t *)&_digest_type, sizeof(_digest_type));
+		if (len != sizeof(_digest_type))
+			goto out;
+	}
+
+	for (i = 0; i < num_entries_entries; i++) {
+		len = write(fd, (uint8_t *)&num_entries_entry,
+			    sizeof(num_entries_entry));
+		if (len != sizeof(num_entries_entry))
+			goto out;
+
+		len = write(fd, (uint8_t *)&_num_entries, sizeof(_num_entries));
+		if (len != sizeof(_num_entries))
+			goto out;
+	}
+
+	for (i = 0; i < _num_digests; i++) {
+		len = write(fd, (uint8_t *)&entry_entry, sizeof(entry_entry));
+		if (len != sizeof(entry_entry))
+			goto out;
+
+		len = write(fd, (uint8_t *)&entry_digest, sizeof(entry_digest));
+		if (len != sizeof(entry_digest))
+			goto out;
+
+		len = write(fd, digests[i].d, digest_len);
+		if (len != (ssize_t)digest_len)
+			goto out;
+	}
+
+	ret = 0;
+out:
+	close(fd);
+	return ret;
+}
+
+/**
+ * gen_tlv_list_seq - Generate a tlv digest list from sequence numbers
+ * @temp_dirfd: Digest lists directory file descriptor
+ * @digest_list_filename: Digest list file name
+ * @algo: Digest algorithm
+ * @digest_type: Digest type
+ * @start_number: Starting number of the sequence
+ * @num_numbers: Num of numbers in the sequence
+ * @failure: Tlv digest list failure to inject
+ *
+ * This function generates a tlv digest list from sequence numbers.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int gen_tlv_list_seq(int temp_dirfd, const char *digest_list_filename,
+		     enum hash_algo algo, enum digest_cache_types digest_type,
+		     unsigned int start_number, unsigned int num_numbers,
+		     enum tlv_failures failure)
+{
+	struct digest *digests;
+	int ret;
+
+	digests = get_digests(start_number, num_numbers);
+	if (!digests)
+		return -ENOMEM;
+
+	ret = gen_tlv_list(temp_dirfd, digest_list_filename, algo, digest_type,
+			   digests, num_numbers, failure);
+
+	free(digests);
+	return ret;
+}
+
+/**
+ * create_file - Create a file to query with a digest cache
+ * @temp_dirfd: Digest lists directory file descriptor
+ * @filename: File name
+ * @digest_list_filename: Digest list file name
+ *
+ * This function creates a file and links it to the digest list specified as
+ * argument, if any (can be NULL).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+int create_file(int temp_dirfd, const char *filename,
+		const char *digest_list_filename)
+{
+	int ret = 0, fd;
+
+	fd = openat(temp_dirfd, filename, O_WRONLY | O_CREAT | O_TRUNC, 0600);
+	if (fd == -1)
+		return -errno;
+
+	if (!digest_list_filename)
+		goto out;
+
+	ret = fsetxattr(fd, XATTR_NAME_DIGEST_LIST, digest_list_filename,
+			strlen(digest_list_filename) + 1, 0);
+	if (ret == -1)
+		ret = -errno;
+out:
+	close(fd);
+	return ret;
+}
diff --git a/tools/testing/selftests/digest_cache/generators.h b/tools/testing/selftests/digest_cache/generators.h
new file mode 100644
index 000000000000..46a044a3e891
--- /dev/null
+++ b/tools/testing/selftests/digest_cache/generators.h
@@ -0,0 +1,45 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Header of generators.c.
+ */
+
+#include "common.h"
+#include "common_user.h"
+
+/**
+ * struct digest - Structure containing a digest
+ * @d: Digest value
+ *
+ * This structure contains a fixed-length digest value.
+ */
+struct digest {
+	uint8_t d[MAX_DIGEST_SIZE];
+};
+
+/**
+ * enum digest_cache_types - Type of digest in a digest cache
+ * @DIGEST_CACHE_TYPE_CONTENT: Digest of the file content
+ * @DIGEST_CACHE_TYPE_FSVERITY: fsverity file digest
+ *
+ * This enumerator contains the type of digests stored in a digest cache.
+ */
+enum digest_cache_types {
+	DIGEST_CACHE_TYPE_CONTENT,
+	DIGEST_CACHE_TYPE_FSVERITY,
+	DIGEST_CACHE_TYPE__LAST
+};
+
+int gen_tlv_list(int temp_dirfd, const char *digest_list_filename,
+		 enum hash_algo algo, enum digest_cache_types digest_type,
+		 struct digest *digests, unsigned int num_digests,
+		 enum tlv_failures failure);
+int gen_tlv_list_seq(int temp_dirfd, const char *digest_list_filename,
+		     enum hash_algo algo, enum digest_cache_types digest_type,
+		     unsigned int start_number, unsigned int num_numbers,
+		     enum tlv_failures failure);
+int create_file(int temp_dirfd, const char *filename,
+		const char *digest_list_filename);
-- 
2.43.0

