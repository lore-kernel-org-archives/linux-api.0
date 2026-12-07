Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654848;
	b=xFMg0KA5kGvEj4nTCdA+u6d+bPZ+10TD734LEvykFnJssFycc1Kwr3dtOTQseL/IhM/4
	 SzGcnUZ4KVQOPhUti6NJJ3Fc+r3vulQGK3F89xawouatO+AdWsi0LQpHyyEptycMSiACP
	 vkUtQqMiHWRXl057mgxNj25hgev3n9YE4peS+UXg0RUG7XNTcYa3hMgQw/Ey6uYvJya4a
	 qVPWHIEvIYqrL2HOpyy5bBUYkOiDkUzWG+xGcXWbCYcvYpHaqG+IffKo683k/qxxJ3suB
	 727oLfXiwLI+bSbEwmopwJibQOUBiF3R9HgJZeOwTPOrsrYApSId/504NQkCJheSmSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654848;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QB0X9V1LcMRBrRfj/AmrFzK3jvVwoL9cR4DwJazAqi4=;
	b=s2yLJGgcLm7EpMVkCNlVevTO40zNlvuaH+Y4TjWQhZme6PvFT/icIWrAxzuWcUsQA6vZ
	 5hf1jY4fDp1mjaNeetwrANhDtmgv9FSSk5wWSDU2XAt7gLTK1q4w7FMc4gT1WPtwlfvj5
	 LHHhc9YXX2n8g45DMaqwiRyCxEYO+uQmzpHjIcoR+qP1fCGqJBs188pICZ8vCVNSuh+Dn
	 2a2dcOu0tkqgkI7sRZtdNnIa7tzkZ95xRE0B5aNo/JnSgQn6AZT+jw/zn0Ur2P/zyJuS2
	 IlzhiDRXmw2QZ/j+9aN1vJ/QVvft6CgKVt0vtgXDyds0i3l4Xh6k5oIuZdd4felXavA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=none smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B6B606A321;
	Mon,  7 Dec 2026 14:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B6B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjlKX2M7hz1HCbC;
	Mon,  7 Dec 2026 22:46:24 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id A6C55404A2;
	Mon,  7 Dec 2026 22:47:25 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0BG9N+4xhZr3dcCAA--.5764S4;
	Mon, 07 Dec 2026 15:47:25 +0100 (CET)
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
Subject: [PATCH v7 02/20] module: Introduce ksys_finit_module()
Date: Mon,  7 Dec 2026 15:45:42 +0100
Message-ID: <20261207144609.401439-3-roberto.sassu@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:nRC2B0BG9N+4xhZr3dcCAA--.5764S4
X-Coremail-Antispam: 1UD129KBjvJXoW3GF1fCrW5XrW8CFWfWFWfXwb_yoWxWr4Upr
	s5G3Z8XFsagr4fZa1IyrWDWw1fKrW8Cr4a9FyrCrn3AFn0grWjkF1FyasI9a45GrWUCFs7
	GF4FqryUKFWUJF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPab4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26rWY6Fy7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWrXVW8Jr
	1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW0oVCq3bIYCTnIWIevJa73UjIFyTuYvjxU
	a3C7UUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftcDQAAs0

From: Roberto Sassu <roberto.sassu@huawei.com>

The Integrity Digest Cache makes it possible to appraise files by looking
up their digest in a digest list.

If the required digest list parser is not built-in in the kernel, the
Integrity Digest Cache takes care of doing the on demand loading of the
kernel module containing that parser.

Unfortunately, the existing on demand kernel module loading triggered by
request_module() is not suitable when appraisal is enforced at boot and no
digest list is currently loaded (since it requires the digest list parser).

Even though appraising a signed kernel module alone would work, appraising
the current user space infrastructure required to load the kernel module
would not, since the execution of modprobe would fail due to the lack of
the reference digest.

Given that the Integrity Digest Cache only needs to load a simple kernel
module without any dependency, overcome this particular problem by
introducing the ksys_finit_module() helper.

The new helper functionally behaves exactly the same as if the
finit_module() system call is executed, including CAP_SYS_MODULE and
modules_disabled checks. The only exception is to pass kernel space
parameters to load_module(), which are copied by the latter with kstrdup()
instead of strndup_user(). The init_module and finit_module() behavior
remains unchanged (except for the debug message, which now also prints
kargs).

Like the finit_module() system call, the new helper does not invoke
security_kernel_module_request() (invoked only by request_module()). It
still invokes the remaining hooks in the kernel module loading code path
(e.g. kernel_read_file and kernel_post_read_file).

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 include/linux/syscalls.h | 10 ++++++++
 kernel/module/main.c     | 51 ++++++++++++++++++++++++++++++++--------
 2 files changed, 51 insertions(+), 10 deletions(-)

diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
index 8413b624ad47..9624b167208b 100644
--- a/include/linux/syscalls.h
+++ b/include/linux/syscalls.h
@@ -1269,6 +1269,16 @@ int ksys_ipc(unsigned int call, int first, unsigned long second,
 int compat_ksys_ipc(u32 call, int first, int second,
 	u32 third, u32 ptr, u32 fifth);
 
+#ifdef CONFIG_MODULES
+int ksys_finit_module(struct file *f, const char *kargs, int flags);
+#else
+static inline int ksys_finit_module(struct file *f, const char *kargs,
+				    int flags)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
 /*
  * The following kernel syscall equivalents are just wrappers to fs-internal
  * functions. Therefore, provide stubs to be inlined at the callsites.
diff --git a/kernel/module/main.c b/kernel/module/main.c
index d0e1e0bd2ad0..6fdf8953bae0 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -3431,7 +3431,7 @@ static int early_mod_check(struct load_info *info, int flags)
  * zero, and we rely on this for optional sections.
  */
 static int load_module(struct load_info *info, const char __user *uargs,
-		       int flags)
+		       const char *kargs, int flags)
 {
 	struct module *mod;
 	bool module_allocated = false;
@@ -3534,7 +3534,13 @@ static int load_module(struct load_info *info, const char __user *uargs,
 	flush_module_icache(mod);
 
 	/* Now copy in args */
-	args = strndup_user(uargs, ~0UL >> 1);
+	if (kargs) {
+		args = kstrdup(kargs, GFP_KERNEL);
+		if (!args)
+			args = ERR_PTR(-ENOMEM);
+	} else {
+		args = strndup_user(uargs, ~0UL >> 1);
+	}
 	if (IS_ERR(args)) {
 		err = PTR_ERR(args);
 		goto free_arch_cleanup;
@@ -3664,7 +3670,7 @@ SYSCALL_DEFINE3(init_module, void __user *, umod,
 		return err;
 	}
 
-	return load_module(&info, uargs, 0);
+	return load_module(&info, uargs, NULL, 0);
 }
 
 struct idempotent {
@@ -3751,7 +3757,8 @@ static int idempotent_wait_for_completion(struct idempotent *u)
 	return u->ret;
 }
 
-static int init_module_from_file(struct file *f, const char __user * uargs, int flags)
+static int init_module_from_file(struct file *f, const char __user *uargs,
+				 const char *kargs, int flags)
 {
 	bool compressed = !!(flags & MODULE_INIT_COMPRESSED_FILE);
 	struct load_info info = { };
@@ -3787,10 +3794,11 @@ static int init_module_from_file(struct file *f, const char __user * uargs, int
 		info.len = len;
 	}
 
-	return load_module(&info, uargs, flags);
+	return load_module(&info, uargs, kargs, flags);
 }
 
-static int idempotent_init_module(struct file *f, const char __user * uargs, int flags)
+static int idempotent_init_module(struct file *f, const char __user *uargs,
+				  const char *kargs, int flags)
 {
 	struct idempotent idem;
 
@@ -3799,7 +3807,7 @@ static int idempotent_init_module(struct file *f, const char __user * uargs, int
 
 	/* Are we the winners of the race and get to do this? */
 	if (!idempotent(&idem, file_inode(f))) {
-		int ret = init_module_from_file(f, uargs, flags);
+		int ret = init_module_from_file(f, uargs, kargs, flags);
 		return idempotent_complete(&idem, ret);
 	}
 
@@ -3809,23 +3817,46 @@ static int idempotent_init_module(struct file *f, const char __user * uargs, int
 	return idempotent_wait_for_completion(&idem);
 }
 
-SYSCALL_DEFINE3(finit_module, int, fd, const char __user *, uargs, int, flags)
+static int finit_module_check(int fd, const char __user *uargs,
+			      const char *kargs, int flags)
 {
 	int err = may_init_module();
+
 	if (err)
 		return err;
 
-	pr_debug("finit_module: fd=%d, uargs=%p, flags=%i\n", fd, uargs, flags);
+	pr_debug("finit_module: fd=%d, uargs=%p, kargs=%p, flags=%i\n", fd,
+		 uargs, kargs, flags);
 
 	if (flags & ~(MODULE_INIT_IGNORE_MODVERSIONS
 		      |MODULE_INIT_IGNORE_VERMAGIC
 		      |MODULE_INIT_COMPRESSED_FILE))
 		return -EINVAL;
 
+	return 0;
+}
+
+int ksys_finit_module(struct file *f, const char *kargs, int flags)
+{
+	int err = finit_module_check(-1, NULL, kargs, flags);
+
+	if (err)
+		return err;
+
+	return idempotent_init_module(f, NULL, kargs ?: "", flags);
+}
+
+SYSCALL_DEFINE3(finit_module, int, fd, const char __user *, uargs, int, flags)
+{
+	int err = finit_module_check(fd, uargs, NULL, flags);
+
+	if (err)
+		return err;
+
 	CLASS(fd, f)(fd);
 	if (fd_empty(f))
 		return -EBADF;
-	return idempotent_init_module(fd_file(f), uargs, flags);
+	return idempotent_init_module(fd_file(f), uargs, NULL, flags);
 }
 
 /* Keep in sync with MODULE_FLAGS_BUF_SIZE !!! */
-- 
2.43.0

