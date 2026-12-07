Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655598;
	b=Kau/mq4kEeUuY3a077tnx3CPX/ikf+BQyX+Fiw0DlrmgAzjmlz+kHLA2kGhikK+6Wwxz
	 NKWR0QVZwzDz5MN+Lb1eTQF6q9tQIJOxpsEavSodrp019e5qt2VNawrFG18EnYIiHQDrJ
	 AJZ+F11lSjs2eZdT1fO/JgVKIr6VRopcfEOdGZMB98wtB7jVcBDqcP3WuwgDfoR4fslv2
	 RUFgrXSSSespaWNoeYFWDahSaQ/7X9cdsHTmoClta8Y7dIQ/DSWRfOYfUUZrnTi6hfK6P
	 ncbH2J7TvYkWLvHXOJ9u+NAWurzvaG+iMFY/02cNkUBv4TKH/b+u+WoyCg9o2BnwpUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655598;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Bz8m46/LLSmfRL3ByTMS3vCZ09+nh6D0mJxFkQUhjAg=;
	b=IDUl8V9O2xo7YaR3mdftSJjECCDkt0yeIGk3MHemcv5VQMcGUKq9YsiSTILZ9Unsusb5
	 uXf7KrMv1Lf88Lnz3A3RO0XpCaZT2VEiwBowE02oRCuDW9FGX5rRJhg8YX0WClcLY3tMG
	 nZ2Ntc2BPJDqJ2SOIGlviF7f9MC+nA1rSC8ncuJtUZUpr6bzWdjqwhHGYVAsvuQMcgzRh
	 StvSELCXtnF6U/k0akled9leO4WnERcC8GfNTFhF6bSjScigpGp+E5WcqaJj4L5+lZGpW
	 SPVRmr+MF+CvJ+hEbxSi/4aAbj1tlZPoIXipzU0y//duKdlsEx2LBzH0s6ZjOD1LEQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED51606A68A;
	Mon,  7 Dec 2026 14:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED51606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjlbs3lkVz1HCMY;
	Mon,  7 Dec 2026 22:58:49 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id D8466404A4;
	Mon,  7 Dec 2026 22:59:50 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0D2lWW4yRZrKgYDAA--.2440S3;
	Mon, 07 Dec 2026 15:59:50 +0100 (CET)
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
Subject: [PATCH v7 10/20] digest_cache: Parse tlv digest lists
Date: Mon,  7 Dec 2026 15:53:12 +0100
Message-ID: <20261207145329.405000-8-roberto.sassu@huaweicloud.com>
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
X-CM-TRANSID:2hC2B0D2lWW4yRZrKgYDAA--.2440S3
X-Coremail-Antispam: 1UD129KBjvAXoW3uF17XFW3uFy3Gr48Zry8Grg_yoW8Cr4fXo
	Z0vF4UJw4rtrsI9F48AF17t34rG3yYqFWrA3yfGr4UXa48tF45tanFka15Kas0vw48tF9F
	yry8J3yagw40qrs7n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAGDWsWKftcvAACsH

From: Roberto Sassu <roberto.sassu@huawei.com>

Add digest_list_parse_tlv(), to parse TLV-formatted (Type Length Value)
digest lists. Their structure is:

[field: TLV_DIGEST_LIST_ALGO, length, value]
[field: TLV_DIGEST_LIST_DIGEST_TYPE, length, value]
[field: TLV_DIGEST_LIST_NUM_ENTRIES, length, value]
[field: TLV_DIGEST_LIST_ENTRY#1, length, value (below)]
 |- [TLV_DIGEST_LIST_ENTRY_DIGEST#1, length, file digest]
 |- [TLV_DIGEST_LIST_ENTRY_PATH#1, length, file path]
[field: TLV_DIGEST_LIST_ENTRY#N, length, value (below)]
 |- [TLV_DIGEST_LIST_ENTRY_DIGEST#N, length, file digest]
 |- [TLV_DIGEST_LIST_ENTRY_PATH#N, length, file path]

TLV_DIGEST_LIST_ALGO, TLV_DIGEST_LIST_DIGEST_TYPE and
TLV_DIGEST_LIST_NUM_ENTRIES must have a fixed length respectively of
sizeof(u16), sizeof(u16) and sizeof(u32), they are all mandatory, must
not be duplicated, and can appear in any order.

The data of the TLV_DIGEST_LIST_ENTRY field are itself in TLV format, for
which the TLV_DIGEST_LIST_ENTRY_DIGEST and TLV_DIGEST_LIST_ENTRY_PATH
fields are defined. A TLV_DIGEST_LIST_ENTRY entry must come after the ones
mentioned above.

Currently defined fields are sufficient for measurement/appraisal of file
data. More fields will be introduced later for file metadata.

Introduce digest_list_callback() to handle the digest list fields,
TLV_DIGEST_LIST_ALGO, TLV_DIGEST_LIST_DIGEST_TYPE,
TLV_DIGEST_LIST_NUM_ENTRIES and TLV_DIGEST_LIST_ENTRY, and the
respective field parsers parse_digest_list_algo(),
parse_digest_list_digest_type(), parse_digest_list_num_entries() and
parse_digest_list_entry().

Introduce digest_list_entry_callback(), to handle the TLV_DIGEST_LIST_ENTRY
fields, TLV_DIGEST_LIST_ENTRY_DIGEST and TLV_DIGEST_LIST_ENTRY_PATH, and
the respective field parsers parse_digest_list_entry_digest() and
parse_digest_list_entry_path().

Ensure that the common fields have been parsed before parsing
TLV_DIGEST_LIST_ENTRY in parse_digest_list_entry() at the first entry, and
initialize the hash table.

Check mismatch of TLV_DIGEST_LIST_NUM_ENTRIES and the parsed
TLV_DIGEST_LIST_ENTRY entries. TLV_DIGEST_LIST_NUM_ENTRIES set to zero
is rejected by parse_digest_list_num_entries().

The TLV parser itself is implemented in lib/tlv_parser.c.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 fs/digest_cache/Kconfig              |  11 +
 fs/digest_cache/Makefile             |   1 +
 fs/digest_cache/parsers/tlv.c        | 445 +++++++++++++++++++++++++++
 include/uapi/linux/tlv_digest_list.h |  62 ++++
 4 files changed, 519 insertions(+)
 create mode 100644 fs/digest_cache/parsers/tlv.c
 create mode 100644 include/uapi/linux/tlv_digest_list.h

diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
index 61571afd9939..9fb9781a55ea 100644
--- a/fs/digest_cache/Kconfig
+++ b/fs/digest_cache/Kconfig
@@ -39,3 +39,14 @@ config DIGEST_CACHE_HTABLE_DEPTH
 	  A smaller number will increase the amount of hash table slots, and
 	  make the search faster. A bigger number will decrease the number of
 	  hash table slots, but make the search slower.
+
+config DIGEST_CACHE_TLV_PARSER
+	tristate "TLV digest list parser"
+	depends on INTEGRITY_DIGEST_CACHE
+	select TLV_PARSER
+	help
+	  Add support for parsing TLV-formatted (Type Length Value)
+	  digest list.
+
+	  The format is flexible enough to introduce more fields without
+	  changing the TLV parser itself.
diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
index 86dcb472fd97..24a39e506685 100644
--- a/fs/digest_cache/Makefile
+++ b/fs/digest_cache/Makefile
@@ -3,5 +3,6 @@
 # Makefile for building the Integrity Digest Cache.
 
 obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
+obj-$(CONFIG_DIGEST_CACHE_TLV_PARSER) += parsers/tlv.o
 
 digest_cache-y := main.o new.o sysfs.o htable.o parsers.o
diff --git a/fs/digest_cache/parsers/tlv.c b/fs/digest_cache/parsers/tlv.c
new file mode 100644
index 000000000000..a871b2e9bff1
--- /dev/null
+++ b/fs/digest_cache/parsers/tlv.c
@@ -0,0 +1,445 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2017-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Parse a tlv digest list.
+ */
+
+#define pr_fmt(fmt) "digest_cache TLV PARSER: "fmt
+#include <linux/module.h>
+#include <linux/unaligned.h>
+#include <linux/tlv_parser.h>
+#include <linux/digest_cache.h>
+#include <uapi/linux/tlv_digest_list.h>
+
+#define kenter(FMT, ...) \
+	pr_debug("==> %s(" FMT ")\n", __func__, ##__VA_ARGS__)
+#define kleave(FMT, ...) \
+	pr_debug("<== %s()" FMT "\n", __func__, ##__VA_ARGS__)
+
+struct tlv_callback_data {
+	struct digest_cache *digest_cache;
+	enum hash_algo algo;
+	enum digest_cache_types digest_type;
+	u32 exp_num_entries;
+	bool exp_num_entries_parsed;
+	u32 cur_num_entries;
+};
+
+static const char * const tlv_digest_types[TLV_DIGEST_TYPE__LAST] = {
+	[TLV_DIGEST_TYPE_CONTENT] = "content",
+	[TLV_DIGEST_TYPE_FSVERITY] = "fsverity",
+};
+
+static_assert((unsigned int)TLV_DIGEST_TYPE__LAST ==
+	      (unsigned int)DIGEST_CACHE_TYPE__LAST);
+
+static const enum digest_cache_types
+tlv_digest_types_map[TLV_DIGEST_TYPE__LAST] = {
+	[TLV_DIGEST_TYPE_CONTENT] = DIGEST_CACHE_TYPE_CONTENT,
+	[TLV_DIGEST_TYPE_FSVERITY] = DIGEST_CACHE_TYPE_FSVERITY,
+};
+
+/**
+ * parse_digest_list_entry_digest - Parse TLV_DIGEST_LIST_ENTRY_DIGEST field
+ * @tlv_data: Callback data
+ * @field: Field identifier
+ * @field_data: Field data
+ * @field_data_len: Length of @field_data
+ *
+ * This function parses the TLV_DIGEST_LIST_ENTRY_DIGEST field (file digest).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int
+parse_digest_list_entry_digest(struct tlv_callback_data *tlv_data,
+			       enum tlv_digest_list_entry_fields field,
+			       const u8 *field_data, u32 field_data_len)
+{
+	int ret;
+
+	kenter(",%u,%u", field, field_data_len);
+
+	if (field_data_len != hash_digest_size[tlv_data->algo]) {
+		pr_debug("Unexpected data length %u, expected %d\n",
+			 field_data_len, hash_digest_size[tlv_data->algo]);
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	ret = digest_cache_htable_add(tlv_data->digest_cache, field_data,
+				      tlv_data->algo, tlv_data->digest_type);
+out:
+	kleave(" = %d", ret);
+	return ret;
+}
+
+/**
+ * parse_digest_list_entry_path - Parse TLV_DIGEST_LIST_ENTRY_PATH field
+ * @tlv_data: Callback data
+ * @field: Field identifier
+ * @field_data: Field data
+ * @field_data_len: Length of @field_data
+ *
+ * This function handles the TLV_DIGEST_LIST_ENTRY_PATH field (file path). It
+ * currently does not parse the data.
+ *
+ * Return: Zero.
+ */
+static int
+parse_digest_list_entry_path(struct tlv_callback_data *tlv_data,
+			     enum tlv_digest_list_entry_fields field,
+			     const u8 *field_data, u32 field_data_len)
+{
+	kenter(",%u,%u", field, field_data_len);
+
+	kleave(" = 0");
+	return 0;
+}
+
+/**
+ * digest_list_entry_callback - TLV_DIGEST_LIST_ENTRY callback
+ * @callback_data: Callback data
+ * @field: Field identifier
+ * @field_data: Field data
+ * @field_data_len: Length of @field_data
+ *
+ * This callback handles the fields of TLV_DIGEST_LIST_ENTRY (nested) data, and
+ * calls the appropriate parser.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int digest_list_entry_callback(void *callback_data, u16 field,
+				      const u8 *field_data, u32 field_data_len)
+{
+	struct tlv_callback_data *tlv_data;
+	int ret;
+
+	tlv_data = callback_data;
+
+	switch (field) {
+	case TLV_DIGEST_LIST_ENTRY_DIGEST:
+		ret = parse_digest_list_entry_digest(tlv_data, field,
+						     field_data,
+						     field_data_len);
+		break;
+	case TLV_DIGEST_LIST_ENTRY_PATH:
+		ret = parse_digest_list_entry_path(tlv_data, field, field_data,
+						   field_data_len);
+		break;
+	default:
+		pr_debug("Unhandled field %u\n", field);
+		/* Just ignore non-relevant fields. */
+		ret = 0;
+		break;
+	}
+
+	return ret;
+}
+
+/**
+ * parse_digest_list_algo - Parse TLV_DIGEST_LIST_ALGO field
+ * @tlv_data: Callback data
+ * @field: Field identifier
+ * @field_data: Field data
+ * @field_data_len: Length of @field_data
+ *
+ * This function parses the TLV_DIGEST_LIST_ALGO field (digest algorithm).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int parse_digest_list_algo(struct tlv_callback_data *tlv_data,
+				  enum tlv_digest_list_fields field,
+				  const u8 *field_data, u32 field_data_len)
+{
+	u16 algo;
+	int ret = 0;
+
+	kenter(",%u,%u", field, field_data_len);
+
+	if (tlv_data->algo != HASH_ALGO__LAST) {
+		pr_debug("Duplicate TLV_DIGEST_LIST_ALGO\n");
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	if (field_data_len != sizeof(algo)) {
+		pr_debug("Unexpected data length %u, expected %zu\n",
+			 field_data_len, sizeof(algo));
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	algo = get_unaligned_be16(field_data);
+	if (algo >= HASH_ALGO__LAST) {
+		pr_debug("Unexpected digest algo %u\n", algo);
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	tlv_data->algo = algo;
+
+	pr_debug("Digest algo: %s\n", hash_algo_name[algo]);
+out:
+	kleave(" = %d", ret);
+	return ret;
+}
+
+/**
+ * parse_digest_list_digest_type - Parse TLV_DIGEST_LIST_DIGEST_TYPE field
+ * @tlv_data: Callback data
+ * @field: Field identifier
+ * @field_data: Field data
+ * @field_data_len: Length of @field_data
+ *
+ * This function parses the TLV_DIGEST_LIST_DIGEST_TYPE field (digest type).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int parse_digest_list_digest_type(struct tlv_callback_data *tlv_data,
+					 enum tlv_digest_list_fields field,
+					 const u8 *field_data,
+					 u32 field_data_len)
+{
+	u16 tlv_type;
+	int ret = 0;
+
+	kenter(",%u,%u", field, field_data_len);
+
+	if (tlv_data->digest_type != DIGEST_CACHE_TYPE__LAST) {
+		pr_debug("Duplicate TLV_DIGEST_LIST_DIGEST_TYPE\n");
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	if (field_data_len != sizeof(tlv_type)) {
+		pr_debug("Unexpected data length %u, expected %zu\n",
+			 field_data_len, sizeof(tlv_type));
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	tlv_type = get_unaligned_be16(field_data);
+	if (tlv_type >= TLV_DIGEST_TYPE__LAST) {
+		pr_debug("Unexpected digest type %u\n", tlv_type);
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	tlv_data->digest_type = tlv_digest_types_map[tlv_type];
+
+	pr_debug("Digest type: %s\n", tlv_digest_types[tlv_type]);
+out:
+	kleave(" = %d", ret);
+	return ret;
+}
+
+/**
+ * parse_digest_list_num_entries - Parse TLV_DIGEST_LIST_NUM_ENTRIES field
+ * @tlv_data: Callback data
+ * @field: Field identifier
+ * @field_data: Field data
+ * @field_data_len: Length of @field_data
+ *
+ * This function parses the TLV_DIGEST_LIST_NUM_ENTRIES field (digest list
+ * entries).
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int parse_digest_list_num_entries(struct tlv_callback_data *tlv_data,
+					 enum tlv_digest_list_fields field,
+					 const u8 *field_data,
+					 u32 field_data_len)
+{
+	u32 num_entries;
+	int ret = 0;
+
+	kenter(",%u,%u", field, field_data_len);
+
+	if (tlv_data->exp_num_entries_parsed) {
+		pr_debug("Duplicate TLV_DIGEST_LIST_NUM_ENTRIES\n");
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	if (field_data_len != sizeof(num_entries)) {
+		pr_debug("Unexpected data length %u, expected %zu\n",
+			 field_data_len, sizeof(num_entries));
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	num_entries = get_unaligned_be32(field_data);
+	if (!num_entries) {
+		pr_debug("Number of entries cannot be zero\n");
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	tlv_data->exp_num_entries = num_entries;
+	tlv_data->exp_num_entries_parsed = true;
+out:
+	kleave(" = %d", ret);
+	return ret;
+}
+
+/**
+ * parse_digest_list_entry - Parse TLV_DIGEST_LIST_ENTRY field
+ * @tlv_data: Callback data
+ * @field: Field identifier
+ * @field_data: Field data
+ * @field_data_len: Length of @field_data
+ *
+ * This function parses the TLV_DIGEST_LIST_ENTRY field.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int parse_digest_list_entry(struct tlv_callback_data *tlv_data,
+				   enum tlv_digest_list_fields field,
+				   const u8 *field_data, u32 field_data_len)
+{
+	int ret;
+
+	kenter(",%u,%u", field, field_data_len);
+
+	if (tlv_data->algo == HASH_ALGO__LAST ||
+	    tlv_data->digest_type == DIGEST_CACHE_TYPE__LAST) {
+		pr_debug("Digest algo/type not set\n");
+		ret = -EBADMSG;
+		goto out;
+	}
+
+	if (tlv_data->cur_num_entries == 1) {
+		ret = digest_cache_htable_init(tlv_data->digest_cache,
+					       tlv_data->exp_num_entries,
+					       tlv_data->algo,
+					       tlv_data->digest_type);
+		if (ret < 0)
+			goto out;
+	}
+
+	ret = tlv_parse(digest_list_entry_callback, tlv_data, field_data,
+			field_data_len);
+out:
+	kleave(" = %d", ret);
+	return ret;
+}
+
+/**
+ * digest_list_callback - Digest list callback
+ * @callback_data: Callback data
+ * @field: Field identifier
+ * @field_data: Field data
+ * @field_data_len: Length of @field_data
+ *
+ * This callback handles the digest list fields, and calls the appropriate
+ * parser.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int digest_list_callback(void *callback_data, u16 field,
+				const u8 *field_data, u32 field_data_len)
+{
+	struct tlv_callback_data *tlv_data;
+	int ret;
+
+	tlv_data = callback_data;
+
+	switch (field) {
+	case TLV_DIGEST_LIST_ALGO:
+		ret = parse_digest_list_algo(tlv_data, field, field_data,
+					     field_data_len);
+		break;
+	case TLV_DIGEST_LIST_DIGEST_TYPE:
+		ret = parse_digest_list_digest_type(tlv_data, field, field_data,
+						    field_data_len);
+		break;
+	case TLV_DIGEST_LIST_NUM_ENTRIES:
+		ret = parse_digest_list_num_entries(tlv_data, field, field_data,
+						    field_data_len);
+		break;
+	case TLV_DIGEST_LIST_ENTRY:
+		if (++tlv_data->cur_num_entries > tlv_data->exp_num_entries) {
+			pr_debug("Excess of digest list entries\n");
+			return -EBADMSG;
+		}
+
+		ret = parse_digest_list_entry(tlv_data, field, field_data,
+					      field_data_len);
+		break;
+	default:
+		pr_debug("Unhandled field %u\n", field);
+		/* Just ignore non-relevant fields. */
+		ret = 0;
+		break;
+	}
+
+	return ret;
+}
+
+/**
+ * digest_list_parse_tlv - Parse a tlv digest list
+ * @digest_cache: Digest cache
+ * @data: Data to parse
+ * @data_len: Length of @data
+ *
+ * This function parses a tlv digest list.
+ *
+ * Return: Zero on success, a negative value otherwise.
+ */
+static int digest_list_parse_tlv(struct digest_cache *digest_cache,
+				 const u8 *data, size_t data_len)
+{
+	struct tlv_callback_data tlv_data = {
+		.digest_cache = digest_cache,
+		.algo = HASH_ALGO__LAST,
+		.digest_type = DIGEST_CACHE_TYPE__LAST,
+		.exp_num_entries = 0,
+		.exp_num_entries_parsed = false,
+		.cur_num_entries = 0,
+	};
+	int ret;
+
+	ret = tlv_parse(digest_list_callback, &tlv_data, data, data_len);
+	if (ret < 0)
+		return ret;
+
+	if (tlv_data.algo == HASH_ALGO__LAST ||
+	    tlv_data.digest_type == DIGEST_CACHE_TYPE__LAST ||
+	    !tlv_data.exp_num_entries_parsed) {
+		pr_debug("Missing mandatory fields\n");
+		return -EBADMSG;
+	}
+
+	if (tlv_data.cur_num_entries != tlv_data.exp_num_entries) {
+		pr_debug("Mismatch of declared and parsed number of digest list entries\n");
+		return -EBADMSG;
+	}
+
+	return 0;
+}
+
+static struct digest_list_parser tlv_parser = {
+	.name = "tlv",
+	.owner = THIS_MODULE,
+	.func = digest_list_parse_tlv,
+};
+
+static int __init tlv_parser_init(void)
+{
+	return digest_cache_register_parser(&tlv_parser);
+}
+
+static void __exit tlv_parser_exit(void)
+{
+	digest_cache_unregister_parser(&tlv_parser);
+}
+
+module_init(tlv_parser_init);
+module_exit(tlv_parser_exit);
+
+MODULE_AUTHOR("Roberto Sassu <roberto.sassu@huawei.com>");
+MODULE_DESCRIPTION("TLV digest list parser");
+MODULE_LICENSE("Dual MIT/GPL");
diff --git a/include/uapi/linux/tlv_digest_list.h b/include/uapi/linux/tlv_digest_list.h
new file mode 100644
index 000000000000..96ecf34f0405
--- /dev/null
+++ b/include/uapi/linux/tlv_digest_list.h
@@ -0,0 +1,62 @@
+/* SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR MIT) */
+/*
+ * Copyright (C) 2017-2026 Huawei Technologies Duesseldorf GmbH
+ *
+ * Author: Roberto Sassu <roberto.sassu@huawei.com>
+ *
+ * Export definitions of the tlv digest list.
+ */
+
+#ifndef _UAPI_LINUX_TLV_DIGEST_LIST_H
+#define _UAPI_LINUX_TLV_DIGEST_LIST_H
+
+#include <linux/types.h>
+
+/**
+ * enum tlv_digest_list_fields - TLV digest list fields
+ * @TLV_DIGEST_LIST_ALGO: Digest algorithm
+ * @TLV_DIGEST_LIST_NUM_ENTRIES: Number of TLV_DIGEST_LIST_ENTRY records
+ * @TLV_DIGEST_LIST_ENTRY: Digest list entry record
+ * @TLV_DIGEST_LIST_DIGEST_TYPE: Type of digest
+ * @TLV_DIGEST_LIST_FIELD__LAST: Last element
+ *
+ * Enumerates the digest list fields.
+ */
+enum tlv_digest_list_fields {
+	TLV_DIGEST_LIST_ALGO,
+	TLV_DIGEST_LIST_NUM_ENTRIES,
+	TLV_DIGEST_LIST_ENTRY,
+	TLV_DIGEST_LIST_DIGEST_TYPE,
+	TLV_DIGEST_LIST_FIELD__LAST
+};
+
+/**
+ * enum tlv_digest_list_entry_fields - TLV_DIGEST_LIST_ENTRY fields
+ * @TLV_DIGEST_LIST_ENTRY_DIGEST: File digest
+ * @TLV_DIGEST_LIST_ENTRY_PATH: File path
+ * @TLV_DIGEST_LIST_ENTRY_FIELD__LAST: Last element
+ *
+ * Enumerates the TLV_DIGEST_LIST_ENTRY fields.
+ */
+enum tlv_digest_list_entry_fields {
+	TLV_DIGEST_LIST_ENTRY_DIGEST,
+	TLV_DIGEST_LIST_ENTRY_PATH,
+	TLV_DIGEST_LIST_ENTRY_FIELD__LAST
+};
+
+/**
+ * enum tlv_digest_types - Digest types
+ * @TLV_DIGEST_TYPE_CONTENT: Digest of the file content
+ * @TLV_DIGEST_TYPE_FSVERITY: fsverity file digest
+ * @TLV_DIGEST_TYPE__LAST: Last element
+ *
+ * Enumerates the type of digests (written as big endian in
+ * TLV_DIGEST_LIST_DIGEST_TYPE).
+ */
+enum tlv_digest_types {
+	TLV_DIGEST_TYPE_CONTENT,
+	TLV_DIGEST_TYPE_FSVERITY,
+	TLV_DIGEST_TYPE__LAST
+};
+
+#endif /* _UAPI_LINUX_TLV_DIGEST_LIST_H */
-- 
2.43.0

