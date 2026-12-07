Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654832;
	b=GXqYuAqFXmdB6heGUdQ++nfaPEgsTpjVfhTR8bp0rfRXiZSeu0USJDJxDZ9yMEqrH5qo
	 iYYGg11RX6VYW8wSC811RVmiTioLjbOXuVmfQKFlPA1pJKW2Zj0PmBsLuxM7ssDiPnE/C
	 xAQxpxSHPrd7xIfxxBsvc+nlZdefAPzWRv4o3RcHXzZHlFyi4rGk/cFnDn9GLFGv7puED
	 RPKYE+Kn6K5JANC9xUXJfHxT1/LvITV1HUT/jQ3UZYPnaBFoijyRwRm5+ucHVDuJuT5a1
	 HO6EDjCLKyW6PeVWEo/5VTse7WK3iCgk6Vm+2VTRTb1tXpUhHp5i5Lga++e5CkFDNCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654832;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=9gq4whkrihGQGZ7EKBY12/Athpm4+Ghcii76p+ZowDA=;
	b=Y4NdNfoLo4tMDyhIeRRo1hXRKkWfaqbZpGHQ3ueh1yxg2LaCMLV1qVqHMxzAuI76iPlR
	 hKDFG1w28RAFMPd9jl5J9KrI+f9LWsZ3OsPWtiTDQXoSDpWE/D8OFdAr1CBok+c+Vwrau
	 XQdi7FdnD41W+zKZOHMqQpACVIrgqRr61Bhtca7aG8Gc6Yl49/2yeHPXvK68NUrt02a0h
	 69hvyjF9lDDM/mAYnzcrez2OhoKXVMEtH6YvbYhTHnmFDHn8IrFTJ+xZftZl6WgpY6SXL
	 0H79ZwNA4w+YScWRmtwJ86pMivZPQNXH4jHveZ9BSgRUZ15XV/L1PAbps24PVv1dq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=none smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB111606A324;
	Mon,  7 Dec 2026 14:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB111606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jjlKD43F7ztQDC;
	Mon,  7 Dec 2026 22:46:08 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id EDE0940560;
	Mon,  7 Dec 2026 22:47:03 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0BG9N+4xhZr3dcCAA--.5764S3;
	Mon, 07 Dec 2026 15:47:03 +0100 (CET)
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
Subject: [PATCH v7 01/20] lib: Add TLV parser
Date: Mon,  7 Dec 2026 15:45:41 +0100
Message-ID: <20261207144609.401439-2-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:nRC2B0BG9N+4xhZr3dcCAA--.5764S3
X-Coremail-Antispam: 1UD129KBjvJXoW3Jr4DWF48WF1rWr4fAr1kXwb_yoW3CFyrpF
	nxWr1fGr4UJw1xCr4fGr4Utr1fXws5urW7KF1xWryFvrZ7Cr1kCrWDGryIgry7try8Gr4D
	ta4agFy5KryDJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPab4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26rWY6Fy7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWrXVW8Jr
	1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	W8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26F4UJVW0obIYCTnIWIevJa73UjIFyTuYvjxU
	a2-eUUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftcCAAAsx

From: Roberto Sassu <roberto.sassu@huawei.com>

Add a parser of a generic Type-Length-Value (TLV) format:

+-----------------+---------------+------------------+
| field1 (__be16) | len1 (__be32) | value1 (u8 len1) |
+-----------------+---------------+------------------+
|       ...       |      ...      |       ...        |
+-----------------+---------------+------------------+
| fieldN (__be16) | lenN (__be32) | valueN (u8 lenN) |
+-----------------+---------------+------------------+

Each user can define its own fields. The TLV parser does not need to be
aware of those, but lets the user obtain the data and decide how to
continue. Both the fields IDs and lengths are in big endian.

After processing a TLV entry, call the callback function also with the
callback data provided by the user. The latter can decide how to
interpret the TLV entry depending on the field ID.

Nesting TLVs is also possible, the callback function can call tlv_parse()
to parse the inner structure.

Netlink cannot be used here, since it is host order and the digest lists
can be generated with a different byte order. Also, its length is limited
to 16 bits.

Expose the tlv_parser.h header as UAPI, so that user space tools can
generate a digest list based on this format.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 MAINTAINERS                     |  8 ++++
 include/linux/tlv_parser.h      | 33 +++++++++++++++
 include/uapi/linux/tlv_parser.h | 42 +++++++++++++++++++
 lib/Kconfig                     |  3 ++
 lib/Makefile                    |  1 +
 lib/tlv_parser.c                | 74 +++++++++++++++++++++++++++++++++
 6 files changed, 161 insertions(+)
 create mode 100644 include/linux/tlv_parser.h
 create mode 100644 include/uapi/linux/tlv_parser.h
 create mode 100644 lib/tlv_parser.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 72294ddfa5b7..f5ef90c79030 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27562,6 +27562,14 @@ W:	http://sourceforge.net/projects/tlan/
 F:	Documentation/networking/device_drivers/ethernet/ti/tlan.rst
 F:	drivers/net/ethernet/ti/tlan.*
 
+TLV PARSER
+M:	Roberto Sassu <roberto.sassu@huawei.com>
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/tlv_parser.h
+F:	include/uapi/linux/tlv_parser.h
+F:	lib/tlv_parser.*
+
 TMIO/SDHI MMC DRIVER
 M:	Wolfram Sang <wsa+renesas@sang-engineering.com>
 L:	linux-mmc@vger.kernel.org
diff --git a/include/linux/tlv_parser.h b/include/linux/tlv_parser.h
new file mode 100644
index 000000000000..aaa6a3e4ceca
--- /dev/null
+++ b/include/linux/tlv_parser.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Header file of TLV parser.
+ */
+
+#ifndef _LINUX_TLV_PARSER_H
+#define _LINUX_TLV_PARSER_H
+
+#include <uapi/linux/tlv_parser.h>
+
+/**
+ * typedef tlv_callback - Callback after parsing TLV entry
+ * @callback_data: Opaque data to supply to the callback function
+ * @field: Field identifier
+ * @field_data: Field data
+ * @field_len: Length of @field_data
+ *
+ * This callback is invoked after a TLV entry is parsed.
+ *
+ * Return: Zero on success, a negative value on error causing the whole parsing
+ *         to halt.
+ */
+typedef int (*tlv_callback)(void *callback_data, u16 field,
+			    const u8 *field_data, u32 field_len);
+
+int tlv_parse(tlv_callback callback, void *callback_data, const u8 *data,
+	      size_t data_len);
+
+#endif /* _LINUX_TLV_PARSER_H */
diff --git a/include/uapi/linux/tlv_parser.h b/include/uapi/linux/tlv_parser.h
new file mode 100644
index 000000000000..4f24e923da71
--- /dev/null
+++ b/include/uapi/linux/tlv_parser.h
@@ -0,0 +1,42 @@
+/* SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR MIT) */
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Implement the user space interface for the TLV parser. User space tools can
+ * include <linux/tlv_parser.h> to generate and parse this structure.
+ */
+
+#ifndef _UAPI_LINUX_TLV_PARSER_H
+#define _UAPI_LINUX_TLV_PARSER_H
+
+#include <linux/types.h>
+
+/*
+ * TLV format:
+ *
+ * +-----------------+---------------+------------------+
+ * | field1 (__be16) | len1 (__be32) | value1 (u8 len1) |
+ * +-----------------+---------------+------------------+
+ * |       ...       |      ...      |       ...        |
+ * +-----------------+---------------+------------------+
+ * | fieldN (__be16) | lenN (__be32) | valueN (u8 lenN) |
+ * +-----------------+---------------+------------------+
+ */
+
+/**
+ * struct tlv_entry - Entry of TLV format
+ * @field: Field identifier
+ * @length: Data length
+ * @data: Data
+ *
+ * This structure represents an entry of the TLV format.
+ */
+struct tlv_entry {
+	__be16 field;
+	__be32 length;
+	__u8 data[];
+} __attribute__((packed));
+
+#endif /* _UAPI_LINUX_TLV_PARSER_H */
diff --git a/lib/Kconfig b/lib/Kconfig
index 4e6b34c3346d..9252efc49a48 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -630,3 +630,6 @@ config UNION_FIND
 
 config MIN_HEAP
 	bool
+
+config TLV_PARSER
+	bool
diff --git a/lib/Makefile b/lib/Makefile
index dfab958327c5..2cb5ce2c197d 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -345,6 +345,7 @@ obj-$(CONFIG_PLDMFW) += pldmfw/
 obj-$(CONFIG_GENERIC_LIB_DEVMEM_IS_ALLOWED) += devmem_is_allowed.o
 
 obj-$(CONFIG_FIRMWARE_TABLE) += fw_table.o
+obj-$(CONFIG_TLV_PARSER) += tlv_parser.o
 
 CONTEXT_ANALYSIS_test_context-analysis.o := y
 obj-$(CONFIG_CONTEXT_ANALYSIS_TEST) += test_context-analysis.o
diff --git a/lib/tlv_parser.c b/lib/tlv_parser.c
new file mode 100644
index 000000000000..96a91e6c49c5
--- /dev/null
+++ b/lib/tlv_parser.c
@@ -0,0 +1,74 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Implement the TLV parser.
+ */
+
+#define pr_fmt(fmt) "tlv_parser: "fmt
+#include <linux/kernel.h>
+#include <linux/export.h>
+#include <linux/string.h>
+#include <linux/tlv_parser.h>
+
+/**
+ * tlv_parse - Parse TLV data
+ * @callback: Callback function to call to parse the entries
+ * @callback_data: Opaque data to supply to the callback function
+ * @data: Data to parse
+ * @data_len: Length of @data
+ *
+ * Parse the TLV data format and call the supplied callback function for each
+ * entry, passing also the opaque data pointer. The callback function decides
+ * how to process data depending on the field.
+ *
+ * A callback error halts the whole parsing. Also, empty fields (with zero
+ * length) are accepted, so callback implementers must not read past the end of
+ * the buffer. Finally, since field IDs are not validated, callback implementers
+ * must ignore the unknown ones.
+ *
+ * Return: Zero on success, a negative value on error.
+ */
+int tlv_parse(tlv_callback callback, void *callback_data, const u8 *data,
+	      size_t data_len)
+{
+	const u8 *data_ptr = data;
+	struct tlv_entry entry;
+	u16 parsed_field;
+	u32 field_len;
+	int ret;
+
+	while (data_len) {
+		if (data_len < sizeof(entry))
+			return -EBADMSG;
+
+		memcpy(&entry, data_ptr, sizeof(entry));
+		data_ptr += sizeof(entry);
+		data_len -= sizeof(entry);
+
+		parsed_field = be16_to_cpu(entry.field);
+		field_len = be32_to_cpu(entry.length);
+
+		if (data_len < field_len)
+			return -EBADMSG;
+
+		pr_debug("Data: field: %u, len: %u\n", parsed_field, field_len);
+
+		/* Zero field_len is allowed (e.g. for flags). */
+		ret = callback(callback_data, parsed_field, data_ptr,
+			       field_len);
+		if (ret < 0) {
+			pr_debug("Parsing of field %u failed, ret: %d\n",
+				 parsed_field, ret);
+			return ret;
+		}
+
+		data_ptr += field_len;
+		data_len -= field_len;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(tlv_parse);
-- 
2.43.0

