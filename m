Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656152;
	b=bASWRbT8ltjeb8ikyTf+DyGoO4Wvr3oeMgBoxrQ98s7POQAbqjTiqIExrlH9IFjx2x2o
	 Yr2L5FlJ7WrUxCXIs5lfz7DKau9UIw0VzfORY8DeQAFTkJZZlzQm2Fs4x2maArw51B5TE
	 x5WL+H+Lw8B0qe1cr9rEc1omnukm3ciJcZ9c63+maYC/CYxBV9E8JoHjuSh68rQajQa5r
	 xzfECYIoaycer0cUTnU+g8PODAjfRM9Xf28qMa2SyMUG5BNlYoVcD96htFcY9IHg6p8hM
	 GoGeI6lAvwR5YTnHmGTOTZp+XkiWQfDXcXOKvuwBpzjqcg7QOrUh5xJ3J8qGdnjOMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656152;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XK/h/FAS+Mm+wskKg9pNhqat813TLNqkwqtI6LVK9cc=;
	b=wzCGO3/D1H2PA7STPbvxHK/RVOz8FVd9e2DLPdX2IJq5xlz8qjjUNprUE3XGjROvwii6
	 ObS3iWa0SQ09D1ErVSlr3t5yfNv1aoyFiA7Qomo3c/4QVNSuShkyN9qXCA+tn7JBwg9N2
	 N5wXAPmg6NMQWh2JmytIXAXI8OsZsDZWGIyc/8NUcEqC80fm4HazD1wJ7unOwih6bIRQo
	 PyBr/3OaiGYTCK21w/9qsFfEeGiRVuGbdQk5Di6NPCCj4g4EcIMamUf/8SEYHypg6sIHp
	 +AafA0KzxLWRsFt4UEGRYZtCy6YgqJZK5yvokmnKR0FCwDY9nQOxTpENc5BzQJGBphA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BDF60A2601;
	Mon,  7 Dec 2026 15:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BDF60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jjlpS1tgGzpTvq;
	Mon,  7 Dec 2026 23:08:00 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 26BBB40009;
	Mon,  7 Dec 2026 23:09:00 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0C2r97ZyxZrVeACAA--.2322S3;
	Mon, 07 Dec 2026 16:08:58 +0100 (CET)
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
Subject: [PATCH v7 20/20] docs: Add documentation and admin guide of the Integrity Digest Cache
Date: Mon,  7 Dec 2026 15:53:22 +0100
Message-ID: <20261207145329.405000-18-roberto.sassu@huaweicloud.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:nRC2B0C2r97ZyxZrVeACAA--.2322S3
X-Coremail-Antispam: 1UD129KBjvAXoWkWrWUJr4rCw1kWw4xGw1fXrb_yoW3uFWxZo
	ZYvr4jyw17K3W5Aay8CFnrJry7JrsYgw1kJrn7Gw15WFy8XF4UJasrC3WUWFy3Jr4rGry7
	Aw18J398Jr1Utrs3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYT7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr
	4l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Cr1j6rxdM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26rWY6Fy7MxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWrXVW8Jr1lIxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6x
	IIjxv20xvEc7CjxVAFwI0_Cr1j6rxdMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW0oVCq3bIYCTnIWIevJa
	73UjIFyTuYvjxUa8nYUUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAGDWsWKetdRgAAst

From: Roberto Sassu <roberto.sassu@huawei.com>

Add the documentation of the Integrity Digest Cache in
Documentation/filesystems/digest_cache, and the admin guide in
Documentation/admin-guide/digest_cache.rst.

Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 Documentation/admin-guide/digest_cache.rst    |  103 +
 Documentation/admin-guide/index.rst           |    1 +
 .../filesystems/digest_cache/api.rst          |  173 ++
 .../filesystems/digest_cache/digest_list.rst  |   80 +
 .../digest_cache/high_level_design.rst        | 1263 +++++++++++
 .../filesystems/digest_cache/index.rst        |   18 +
 .../filesystems/digest_cache/intro.rst        |   58 +
 .../digest_cache/low_level_design.rst         | 1983 +++++++++++++++++
 .../filesystems/digest_cache/performance.rst  |  341 +++
 .../digest_cache/practical_examples.rst       |  318 +++
 .../filesystems/digest_cache/use_cases.rst    |  350 +++
 Documentation/filesystems/index.rst           |    1 +
 MAINTAINERS                                   |    2 +
 13 files changed, 4691 insertions(+)
 create mode 100644 Documentation/admin-guide/digest_cache.rst
 create mode 100644 Documentation/filesystems/digest_cache/api.rst
 create mode 100644 Documentation/filesystems/digest_cache/digest_list.rst
 create mode 100644 Documentation/filesystems/digest_cache/high_level_design.rst
 create mode 100644 Documentation/filesystems/digest_cache/index.rst
 create mode 100644 Documentation/filesystems/digest_cache/intro.rst
 create mode 100644 Documentation/filesystems/digest_cache/low_level_design.rst
 create mode 100644 Documentation/filesystems/digest_cache/performance.rst
 create mode 100644 Documentation/filesystems/digest_cache/practical_examples.rst
 create mode 100644 Documentation/filesystems/digest_cache/use_cases.rst

diff --git a/Documentation/admin-guide/digest_cache.rst b/Documentation/admin-guide/digest_cache.rst
new file mode 100644
index 000000000000..0ab0d7feb8ea
--- /dev/null
+++ b/Documentation/admin-guide/digest_cache.rst
@@ -0,0 +1,103 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+====================================
+Integrity Digest Cache Configuration
+====================================
+
+Regular setup
+=============
+
+Follow these steps to configure the Integrity Digest Cache:
+
+1. *Generate the digest lists*: use the appropriate tools, such as
+   `digest-cache-tools <digest_cache_tools_>`_, to generate the digest
+   lists with the digests to be matched;
+
+2. *Set digest list xattr (optional)*: for each file to verify whose digest
+   is in the digest list, add the trusted.digest_cache.list xattr with the
+   file name of the digest list, to retrieve a digest list faster (it can
+   be done also automatically with digest-cache-tools);
+
+3. *Define the Integrity User policy*: define a new policy in the Integrity
+   User (e.g. IMA, IPE, BPF LSM) with the rules to use the Integrity Digest
+   Cache and to evaluate the digest lists;
+
+4. *Set digest list default location*: ensure that the digest lists are in
+   the default digest list location or that the default location is set at
+   boot-time before the Integrity User accesses the files to verify; the
+   default location must be on a filesystem where all modifications go
+   through the local VFS (can be enforced by the Integrity Provider
+   evaluating the digest lists only if the filesystem is suitable);
+
+5. *Enable prefetching (optional)*: if prefetching is desired, set the
+   trusted.digest_cache.prefetch xattr to the single character 1 as the
+   value for the directory containing the digest lists.
+
+
+Performance tuning
+==================
+
+The :doc:`Integrity Digest Cache documentation
+</filesystems/digest_cache/index>` discusses different digest list
+lookup models and can be used as guidance for performance tuning. The
+fastest method to retrieve a digest list is the collaborative model where
+every file to verify has the trusted.digest_cache.list xattr with the
+digest list file name to use.
+
+However, in both the collaborative with prefetching and non-collaborative
+cases, the digest list lookup can incur a significant delay due to the need
+to process many digest lists before the one actually containing the queried
+digest.
+
+The solution is depicted in the figure below.
+
+::
+
+ Before performance tuning:              After performance tuning:
+
+ /etc/digest_lists                       /etc/digest_lists
+ |-- tlv-digest-list-X <-- prefetched    |-- 0-tlv-digest-list-Z <-- (*)
+ |-- tlv-digest-list-Y <-- prefetched    |-- 1-tlv-digest-list-X
+ `-- tlv-digest-list-Z <-- (*)           `-- 2-tlv-digest-list-Y
+
+                                         No digest lists to prefetch
+
+ (*) Digest of file to verify is here
+
+If the digest list containing the digest of the file to verify
+(tlv-digest-list-Z) comes last in directory order, tlv-digest-list-X and
+tlv-digest-list-Y need to be prefetched first (left side).
+
+Performance tuning consists of prepending a sequence number to the digest
+list file name to influence how digest lists are searched. After prepending
+the sequence numbers (right side), tlv-digest-list-Z (now
+0-tlv-digest-list-Z) is the first to be searched, so there won't be a
+delay.
+
+The condition for the performance tuning to work is that the order in which
+digest lists are searched is approximately the same. There can be small
+differences (for example due to parallel system services start) resulting
+in the prefetching of a few digest lists.
+
+A possible source where to check how digest lists are accessed is the IMA
+measurements list. The sequence numbers can reflect the order in which
+digest lists appear in the measurements list.
+
+The performance tuning workflow is the following:
+
+1. *Boot the system with collaborative lookup*: boot the system after
+   performing the regular setup workflow (with step 2 and without step 5);
+
+2. *Obtain the IMA measurements list*: obtain the IMA measurements list
+   (with a policy to use digest caches) to see in which order digest lists
+   are accessed;
+
+3. *Add digest list file name prefix*: prepend the appropriate sequence
+   number to the accessed digest lists to make them be accessed in the same
+   order as when they were measured;
+
+4. *Update files to verify xattr*: set the updated digest list file name in
+   the trusted.digest_cache.list xattr of the files to verify.
+
+
+.. _digest_cache_tools: https://github.com/linux-integrity/digest-cache-tools/tree/dev
diff --git a/Documentation/admin-guide/index.rst b/Documentation/admin-guide/index.rst
index cd28dfe91b06..cd1e72e25206 100644
--- a/Documentation/admin-guide/index.rst
+++ b/Documentation/admin-guide/index.rst
@@ -127,6 +127,7 @@ Block-layer and filesystem administration
    device-mapper/index
    ext4
    filesystem-monitoring
+   digest_cache
    nfs/index
    iostats
    jfs
diff --git a/Documentation/filesystems/digest_cache/api.rst b/Documentation/filesystems/digest_cache/api.rst
new file mode 100644
index 000000000000..a31319a87775
--- /dev/null
+++ b/Documentation/filesystems/digest_cache/api.rst
@@ -0,0 +1,173 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+===
+API
+===
+
+The Integrity Digest Cache interfaces are represented in the figure below.
+
+::
+
+ +--------------------+                            +--------------+
+ |   Integrity User   |                            |  Integrity   |
+ +--------------------+                            |   Provider   |
+          | Client API                             +--------------+
+          +---------------+---------------+                |
+          |               |               |                | Client API
+          |               |               |                |
+          |               |               |                |
+ +--------v---------------v---------------v----------------|--------+
+ |        v               v               v                |        |
+ | +------------+  +------------+  +------------+          |        |
+ | |   Lookup   |  |   Result   |  |Verification|          |        |
+ | |   Module   |  |   Module   |  |   Module   |<<--------+        |
+ | +------------+  +------------+  +------------+                   |
+ |                                                                  |
+ |                                          Integrity Digest Cache  |
+ | +------------+  +------------+  +------------+  +--------------+ |
+ | | Debugging  |  | Management |  |Modification|  |Initialization| |
+ | |   Module   |  |   Module   |  |   Module   |  |    Module    | |
+ | +------------+  +------------+  +------------+  +--------------+ |
+ |        ^               ^               ^               ^         |
+ +--------^---------------^---------------^---------------^---------+
+          | Debug API     | Path API      | Modification  | Parser API
+          |               |               | API           |
+          |               |               |               |
+     +--------+   +---------------+    +-----+     +-------------+
+     | Tester |   |     System    |    | VFS |     |   External  |
+     +--------+   | Administrator |    +-----+     | Digest List |
+                  +---------------+       ^        |    Parser   |
+                                          :        +-------------+
+                                          :               ^
+                                          :               :
+                                          v               v
+                                     Digest lists (DEB, RPM, Flatpak)
+
+ -->>  API call
+  :    Data exchange
+
+Client API
+==========
+
+The Client API is used by the Integrity Users to query a digest, revalidate
+the result (including to check if the digest cache is still attached to its
+path), and to obtain the integrity of the digest lists, and by the
+Integrity Providers to report about the integrity of the digest lists. It
+also allows Integrity Users and Providers to determine if they can nest
+their mutexes (yes, if they are invoked by the Integrity Digest Cache).
+
+.. kernel-doc:: fs/digest_cache/main.c
+		:identifiers: digest_cache_managed_file
+
+.. kernel-doc:: fs/digest_cache/result.c
+		:identifiers: digest_cache_lookup_revalidate
+
+.. kernel-doc:: fs/digest_cache/htable.c
+		:identifiers: digest_cache_lookup_digest
+
+.. kernel-doc:: fs/digest_cache/verif.c
+		:identifiers: digest_cache_verif_set digest_cache_verif_read
+
+All Client API functions might sleep, and must not be called under RCU
+read lock or with spinlocks held, except for digest_cache_verif_set(),
+which can be called from non-sleepable context with the appropriate
+allocation flags.
+
+
+Path API
+========
+
+The Path API is used by the System Administrator to change the default
+digest list location.
+
+.. kernel-doc:: fs/digest_cache/sysfs.c
+		:identifiers: default_path_store default_path_show
+
+
+Parser API
+==========
+
+The Parser API is used to register/unregister an external digest list
+parser, and to parse the supplied digest list content, and to add the
+extracted digests to the digest cache. The Integrity Digest Cache natively
+supports the tlv format.
+
+.. kernel-doc:: fs/digest_cache/parsers.c
+		:identifiers: digest_cache_register_parser
+			      digest_cache_unregister_parser
+
+.. kernel-doc:: fs/digest_cache/htable.c
+		:identifiers: digest_cache_htable_init
+			      digest_cache_htable_add
+			      digest_cache_htable_lookup
+
+
+Modification API
+================
+
+The Modification API is used by the VFS to notify the Integrity Digest
+Cache about a modification of a file to verify, digest list or digest list
+directory. It is also used by the Integrity Users to globally reset all the
+digest caches, following a policy update.
+
+Finally, it is used by the System Administrator to modify the directory
+prefetching preference.
+
+.. kernel-doc:: fs/digest_cache/reset.c
+		:identifiers: digest_cache_handle_inode_event
+			      digest_cache_reset_all
+
+
+.. _debug_api:
+
+Debug API
+=========
+
+The Debug API allows a Tester to submit a debugging command impersonating
+the different actors of the Integrity Digest Cache. The debugging commands
+can be sent to the /sys/kernel/digest_cache_debug interface.
+
+The syntax of each debugging command is the following::
+
+ command|param #1|…|param #N
+
+The Digest Cache Debugging module supports three Testing Integrity
+Providers:
+
+- *VERIF_FILENAME*: writes the digest list file name as verification data
+  in the digest cache;
+
+- *VERIF_NUMBER*: writes the file name suffix (number) as verification data
+  in the digest cache;
+
+- *VERIF_PREFETCH*: writes the prefetched/read digest list file name in a
+  global buffer.
+
+The supported commands are the following:
+
+- *DIGEST_CACHE_GET*: get a digest cache
+
+- *DIGEST_CACHE_LOOKUP_DIGEST_NORETRY*: lookup a digest and get serial
+
+- *DIGEST_CACHE_PUT*: put digest cache
+
+- *DIGEST_CACHE_LOOKUP_DIGEST*: Lookup a digest and handle -EAGAIN
+
+- *DIGEST_CACHE_LOOKUP_REVALIDATE*: revalidate a lookup result
+
+- *DIGEST_CACHE_ENABLE_VERIF*: enable a verifier
+
+- *DIGEST_CACHE_DISABLE_VERIF*: disable a verifier
+
+- *DIGEST_CACHE_SET_VERIF*: set verifier to read the output from
+
+- *DIGEST_CACHE_GET_PUT*: do a sequence of digest cache get and put
+
+The Debug API also includes functions that are meant to be used internally
+for testing.
+
+.. kernel-doc:: fs/digest_cache/main.c
+		:identifiers: digest_cache_get digest_cache_put
+
+.. kernel-doc:: fs/digest_cache/htable.c
+		:identifiers: digest_cache_lookup_digest_noretry
diff --git a/Documentation/filesystems/digest_cache/digest_list.rst b/Documentation/filesystems/digest_cache/digest_list.rst
new file mode 100644
index 000000000000..09fd877bbb71
--- /dev/null
+++ b/Documentation/filesystems/digest_cache/digest_list.rst
@@ -0,0 +1,80 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+===========
+Digest list
+===========
+
+.. _digest_list_format:
+
+Digest list format
+==================
+
+In order to create a digest cache, the Integrity Digest Cache must be able
+to parse the digest list format. Currently, it supports (built-in or as a
+kernel module) the tlv digest list format.
+
+The layout of a tlv digest list is the following::
+
+ [field: TLV_DIGEST_LIST_ALGO, length, value]
+ [field: TLV_DIGEST_LIST_DIGEST_TYPE, length, value]
+ [field: TLV_DIGEST_LIST_NUM_ENTRIES, length, value]
+ [field: TLV_DIGEST_LIST_ENTRY#1, length, value (below)]
+  |- [TLV_DIGEST_LIST_ENTRY_DIGEST#1, length, file digest]
+  |- [TLV_DIGEST_LIST_ENTRY_PATH#1, length, file path]
+ [field: TLV_DIGEST_LIST_ENTRY#N, length, value (below)]
+  |- [TLV_DIGEST_LIST_ENTRY_DIGEST#N, length, file digest]
+  |- [TLV_DIGEST_LIST_ENTRY_PATH#N, length, file path]
+
+The supported fields are the following:
+
+- *TLV_DIGEST_LIST_ALGO*: digest algorithm;
+
+- *TLV_DIGEST_LIST_DIGEST_TYPE*: digest type;
+
+- *TLV_DIGEST_LIST_NUM_ENTRIES*: number of TLV_DIGEST_LIST_ENTRY records;
+
+- *TLV_DIGEST_LIST_ENTRY*: nested TLV data structure describing a file
+  entry;
+
+- *TLV_DIGEST_LIST_ENTRY_DIGEST (nested)*: file digest;
+
+- *TLV_DIGEST_LIST_ENTRY_PATH (nested)*: file path.
+
+The parser is simpler and extensible (it only requires to implement a parse
+callback for the new field).
+
+
+.. _digest_list_convention:
+
+Digest list naming convention
+=============================
+
+The Integrity Digest Cache expects the digest list file name to be in the
+following format::
+
+ [<seq_num>-]<digest list format>-<file name suffix>
+
+The first field *seq_num* is optional, and contains a numeric value to
+describe in which order digest lists are looked up or prefetched in the
+default digest list directory. Prefetching is done in ascending order. If
+*seq_num* is not specified, the sequence is OS implementation-dependent.
+
+The second field *digest list format* describes the format of the digest
+list, so that it can be parsed appropriately.
+
+The third field *file name suffix* can be anything.
+
+
+Digest list and directory extended attributes
+=============================================
+
+The Integrity Digest Cache defines two extended attributes for the digest
+lists and the digest list directory:
+
+- *trusted.digest_cache.list*: it is the label for files to verify
+  containing the digest list file name with respect to the digest list
+  directory;
+
+- *trusted.digest_cache.prefetch*: it is the label for the digest list
+  directory defining whether digest list prefetching is enabled (value: 1)
+  or disabled (value: 0).
diff --git a/Documentation/filesystems/digest_cache/high_level_design.rst b/Documentation/filesystems/digest_cache/high_level_design.rst
new file mode 100644
index 000000000000..f11e53cf2826
--- /dev/null
+++ b/Documentation/filesystems/digest_cache/high_level_design.rst
@@ -0,0 +1,1263 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+=================
+High Level Design
+=================
+
+Functionality
+=============
+
+The Integrity Digest Cache offers the following functionality:
+
+1. *Digest lookup*: it allows the existing kernel components to evaluate
+a file to verify by querying its calculated digest among reference digest
+values extracted from a source called digest list. It extracts the
+reference digest values from any supported format, and store them in their
+in-memory representation, called digest cache. It then allows the existing
+integrity components to perform a digest query on the digest cache.
+
+::
+
+                   +-------------+   +-------------+   +-------------+
+                   |     RPM     |   |     DEB     |   |   Flatpak   |
+                   | digest list |   | digest list |   | digest list |
+                   +-------------+   +-------------+   +-------------+
+                          |                 |                 |
+                          v                 v                 v
+ +------------+    +-------------------------------------------------+
+ |  Existing  |    |                                                 |
+ |   Kernel   |<-->|              Integrity Digest Cache             |
+ | Components |    |                                                 |
+ +------------+    +-------------------------------------------------+
+                          |                 |                 |
+                          v                 v                 v
+                   +-------------+   +-------------+   +-------------+
+                   |    Digest   |   |    Digest   |   |    Digest   |
+                   |    cache    |   |    cache    |   |    cache    |
+                   +-------------+   +-------------+   +-------------+
+
+
+2. *Verification data storage and retrieval*: doing a digest lookup is not
+enough to rely on it for reporting/access control. The existing kernel
+components need also to know whether the digest list the digest is searched
+into can be trusted (i.e., its integrity was evaluated).
+
+The Integrity Digest Cache allows the existing kernel components to store
+in the digest cache the integrity evaluation of the digest list the digest
+cache was created from, so that it can be obtained back by the same or
+other components at the time of the digest lookup.
+
+
+3. *Digest list monitoring*: the digest lists are usually not immutable and
+can be freely modified, deleted and renamed by users with adequate
+permissions. If that happens, any evaluation done by the existing kernel
+components on the modified digest list should be invalidated. If a write
+occurs in a digest list, the corresponding digest cache created from that
+digest list is marked as reset, forcing the existing kernel components to
+evaluate the file to verify again. For this to work, the digest lists and
+their directory must reside on a filesystem where all modifications can be
+seen locally (by the VFS).
+
+
+4. *Prefetching*: IMA cannot produce per-se a deterministic measurement
+list due to how files are accessed across the boot sessions. Measuring the
+digest lists instead of the individual files if their digest is found in
+them only partially solved the problem.
+
+If two files belong to the same digest list and their order of access is
+swapped at the next boot, the digest lists appear in the measurements list
+in the same order. If instead two files belong to different digest list, a
+swapped file access order results also in swapped digest list measurements.
+
+The Integrity Digest Cache solves this problem with the prefetching
+feature. Instead of directly reading the requested digest list, the
+Integrity Digest Cache sequentially reads all the digest lists as they
+appear in the directory until the desired one is found. The measurement
+order will be equal to directory order, regardless of the boot sequence.
+
+
+Workflow
+========
+
+The figure below depicts the Integrity Digest Cache workflow::
+
+ File to verify            Digest cache
+        :                        :
+        :         1.             :
+        :         5.             :
+        v         6.             v
+ +------------+   9.   +------------------+           4.
+ | Integrity  |------>>| Integrity Digest |<<---------------------+
+ |    User    |        |      Cache       |                       |
+ +------------+        +------------------+                       |
+                               ^   |                              |
+                           8.  ^   v   2.                         |
+                               |   v                              |
+ +------------+      7.      +-------+         3.          +------------+
+ |   Other    |------------>>|  VFS  |------------------->>| Integrity  |
+ | Components |              +-------+                     |  Provider  |
+ +------------+                  ^                         +------------+
+                                 :
+                                 v
+                            Digest list
+
+Legend:
+
+- -->>  external component interaction (vertically: stacked v or ^)
+-  :    data exchange
+
+
+The actor/resources are:
+
+- *File to verify (R)*: it represents a file whose integrity is verified
+  with the Integrity Digest Cache; it might have a label indicating which
+  digest list to use for the verification;
+
+- *Integrity User (A)*: it represents an existing integrity component
+  (e.g., IMA) willing to verify a file with the Integrity Digest Cache;
+  verification consists in looking up a digest among a set of reference
+  values and ensuring that the reference values are taken from an
+  integrity-verified source;
+
+- *Integrity Digest Cache (A)*: it represents the component performing the
+  digest lookup and providing the evidence about the integrity of reference
+  values;
+
+- *Digest lists (R)*: it represents the archives containing the digests to
+  be looked up (e.g., reference digest values collected from authentic
+  software packages); digest lists can be for example the file checksums in
+  software packages or image manifests;
+
+- *Integrity Provider (A)*: it represents an existing integrity component
+  verifying the integrity of the digest list; the Integrity Provider and
+  Integrity User can be implemented by the same component, for example IMA;
+  there can also be multiple dedicated Integrity Providers making their
+  independent evaluation of the digest list;
+
+- *Digest cache (R)*: it is an in-memory data structure containing digests
+  extracted from a digest list and the result of the integrity evaluation
+  (the verification data) by the Integrity Providers;
+
+- *Other components (A)*: they are the components in the OS that
+  modify/delete the digest lists;
+
+- *VFS (A)*: it reads the digest lists, notifies the Integrity Providers
+  about the read of the digest lists by the Integrity Digest Cache, and
+  notify the Integrity Digest Cache about the modifications/deletion of the
+  digest lists by the Other Components;
+
+- *System Administrator (A)*: can change the location digest lists are read
+  from, and add support for new digest list formats;
+
+- *Tester (A)*: can submit debugging commands to test the Integrity Digest
+  Cache functionality.
+
+
+The system workflow with the introduced actors and resources is the
+following:
+
+1. *Get digest cache*: the Integrity User requests the Integrity Digest
+   Cache to provide a digest cache to lookup the calculated digest of file
+   to verify;
+
+2. *Read digest list*: the Integrity Digest Cache starts to read the digest
+   list;
+
+3. *Evaluate digest list*: after reading the digest list, and before
+   returning its content to the Integrity Digest Cache, the VFS passes the
+   digest list (through the LSM infrastructure) to the Integrity Providers,
+   which evaluate the integrity of the digest list according to their
+   policy (measurement and/or appraisal);
+
+4. *Set verification data in digest cache*: the Integrity Providers attach
+   to the digest cache the result of their evaluation (stored in the digest
+   cache as verification data);
+
+5. *Lookup digest*: the Integrity User then looks up the digest of file
+   with the Integrity Digest Cache, and the latter returns a digest cache
+   if the digest is found;
+
+6. *Evaluate verification data*: the Integrity User checks the verification
+   data in the returned digest cache and verifies that it meets its
+   requirements (i.e., the digest list has been measured and/or appraised);
+
+7. *Modify/delete digest list*: at any point in time, the Other Components
+   can modify/delete the digest list the digest cache was created from;
+
+8. *Notify digest list change*: the VFS notifies the Integrity Digest Cache
+   about the digest list changes so that it can reset the digest cache;
+
+9. *Re-check digest cache*: if the Integrity User cached the file to verify
+   evaluation result, it re-evaluates that result for every file to verify
+   access; if the Integrity Digest Cache reports that the digest cache used
+   for the lookup has been reset, the Integrity User repeats the entire
+   workflow.
+
+For simplicity, the workflow starts when the Integrity User interacts with
+the Integrity Digest Cache for verifying file to verify. In reality, the
+Integrity User is also notified by the LSM infrastructure about the access
+of file to verify by another system entity, and evaluates that file upon
+that event.
+
+
+Internal architecture
+=====================
+
+The Integrity Digest Cache internal architecture is depicted in the figure
+below.
+
+::
+
+                                         Digest cache
+                                               ^
+                                               :
+               +-------------------------------:---------------+
+               | Integrity Digest Cache        :               |
+               |                               :               |
+               |              +------------+   :               |
+          +----------------->>|Verification|<<---------------------+
+ File to  |    |              |   Module   |   :               |   |
+ verify   |    |              +------------+   :               |   |
+    :     |    |                     |         :               |   |
+    v     |    |                     v         :               |   |
+ +----------+  | +---------+  +------------------+             |   |
+ |Integrity |-->>|  Lookup |->|    Management    |-----+       |   |
+ |   User   |  | |  Module |  |      Module      |     |       |   |
+ +----------+  | +---------+  +------------------+     |       |   |
+               |      ^              ^                 |       |   |
+               |      v              |                 |       |   |
+               | +---------+         |                 |       |   |
+               | |  Result |<--------|                 |       |   |
+               | |  Module |         |                 |       |   |
+               | +---------+         |                 |       |   |
+               |                     |                 v       |   |
+               | +---------+  +------------+  +--------------+ |   |
+               | |Debugging|  |Modification|  |Initialization| |   |
+               | |  Module |  |   Module   |  |    Module    | |   |
+               | +---------+  +------------+  +--------------+ |   |
+               |                     ^                |        |   |
+               |                     ^                |        |   |
+               +---------------------|----------------v--------+   |
+                                     |                v            |
+ +----------+                 +-------------------------+    +----------+
+ |  Other   |--------------->>|           VFS           |-->>|Integrity |
+ |Components|                 |                         |    | Provider |
+ +----------+                 +-------------------------+    +----------+
+                                           ^
+                                           :
+                                           v
+                                      Digest list
+
+Legend:
+
+- -->>  external interaction (vertically: stacked v or ^)
+- --->  internal component interaction
+-  :    data exchange
+
+The included modules are:
+
+- *Digest Cache Management module*: it retrieves/stores the digest caches
+  from/to the VFS;
+
+- *Digest Cache Initialization module*: it initializes a new digest cache
+  from a digest list or a directory;
+
+- *Digest Cache Lookup module*: it retrieves the digests from the digest
+  cache;
+
+- *Digest Cache Verification module*: it receives the verification data
+  information from the Integrity Providers and gives them back to the
+  Integrity Users;
+
+- *Digest Cache Modification module*: it handles the notifications about
+  digest lists changes, resets the digest cache and invalidates the digest
+  lookup results;
+
+- *Digest Cache Result module*: stores the result of digest lookup by the
+  Integrity Users, for later revalidation;
+
+- *Digest Cache Debugging module*: it exposes an interface for user space
+  processes to send commands to the Integrity Digest Cache.
+
+
+Management Module
+-----------------
+
+The Digest Cache Management module provides a digest cache to the
+Lookup/Verification/Modification/Result modules from a file to verify, a
+digest list or a digest cache serial.
+
+Digest cache retrieval
+~~~~~~~~~~~~~~~~~~~~~~
+
+The process of retrieving a digest cache is depicted in the figure below.
+
+::
+
+                                +----------------+
+                                | Initialization |
+                                |     Module     |
+                                +----------------+
+                                         ^
+                                         |  Digest list OR directory,
+                                         |  Digest cache
+                 Digest list             |
+                 OR             +----------------+
+                 File to verify |   Management   |
+ +-------------+ OR             |     Module     |
+ |   Lookup/   | Serial         |                |  Digest list   +-----+
+ |Verification/|--------------->|Retrieve/create |-------------->>|     |
+ |Modification/|                |  digest cache  |                | VFS |
+ |    Result   |                |                |                |     |
+ |    Module   |<---------------|                |<<--------------|     |
+ +-------------+ Digest cache   | Default digest |  Digest cache  +-----+
+                                | list location  |
+                                +----------------+
+                                         ^
+                                         ^
+                                         |
+                                  +-------------+
+                                  |    System   |
+                                  |Administrator|
+                                  +-------------+
+
+
+The Digest Cache Lookup module passes the file to verify, the Digest Cache
+Verification and Modification modules pass the digest list (or directory),
+and the Digest Cache Verification and Result modules pass the digest cache
+serial to the Digest Cache Management module. The latter is responsible to
+determine the digest list to use for file to verify and to retrieve the
+digest cache from the VFS.
+
+The Digest Cache Management module is also responsible to create a new
+digest cache, if requested, and to pass it to the Digest Cache
+Initialization module for its initialization.
+
+
+Digest list default location
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The Digest Cache Management module needs to know where to take the digest
+list from, in case the file to verify is given as an input. It uses the
+default digest list location and the file to verify label to find the
+digest list. The lookup process is depicted in the figure below.
+
+::
+
+ File to verify ---> Default location: file ---> Digest list (DEB)
+                              ^
+                              ^
+                              |                  Digest list directory
+ File to verify ---> Default location: dir  ---> DEB  RPM  Flatpak
+ label: RPM                   ^                        ^
+    |                         ^                        |
+    +-------------------------|------------------------+
+                              |
+                       +-------------+
+                       |    System   |
+                       |Administrator|
+                       +-------------+
+
+In the first case (top), the default digest list location is a file. In
+this case, the same digest list is used to verify all files to verify. In
+the second case (bottom), the default digest list location is a directory.
+In this case, the digest list to use for file to verify is one in that
+directory (specified as label in file to verify), or the directory itself.
+
+The default digest list location is pre-defined at build-time, and can be
+changed at run-time by the System Administrator. The file to verify label
+can be added by the software package manager or by the software image
+builder.
+
+
+.. _digest_cache_lookup_models:
+
+Digest list lookup models
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+If the default digest list location is a directory, the Digest Cache
+Management module can retrieve the digest lists by using three models:
+collaborative, collaborative with prefetching, and non-collaborative. They
+are depicted in the figure below.
+
+::
+
+ Collaborative model
+
+                                Directory/
+ File to verify                 |
+ label: DEB                     |-- DEB
+                                |
+ File to verify                 |
+ label: RPM  ---file lookup-->  |-- RPM
+                                |
+ File to verify                 |
+ label: Flatpak                 `-- Flatpak
+
+
+ Collaborative with prefetching
+
+                 +-dir lookup-> Directory/
+ File to verify  |              |
+ label: DEB      |              |-- DEB       <-- 1. file lookup
+                 |              |                    label mismatch
+ File to verify  |              |
+ label: RPM   ---+              |-- RPM       <-- 2. file lookup
+                                |                    label match
+ File to verify                 |
+ label: Flatpak                 `-- Flatpak
+
+
+ Non-collaborative model
+
+                 +-dir lookup-> Directory/
+                 |              |
+ File to verify  |              |-- DEB
+                 |              |
+                 |              |
+ File to verify -+              |-- RPM
+                                |
+                                |
+ File to verify                 `-- Flatpak
+
+In the collaborative model, the file name of the digest list to use for the
+query is specified as a label attached to the file to verify itself and is
+relative to the current default digest list location.
+
+Adding a label to every file seems more suitable in OSes where files are
+installed through a package, and where storage space is not a concern.
+
+This model gives the best performance, since the digest lookup is done on a
+restricted number of digests, at the cost of an increased storage overhead
+due to adding a label to every file.
+
+In the collaborative with prefetching model, the digest list to use is
+still determined from the file to verify label, but unlike the
+collaborative model, that digest list is found through a sequential and
+deterministic search in the digest list directory.
+
+Non-matching digest lists are still read (prefetched) and a digest cache is
+created from them, despite they are not used for the query, so that they
+appear in the measurements list always in the same order regardless of
+which file to verify is queried.
+
+This model introduces some latency due to the necessity of reading the
+digest lists before the designated one is found. The longer is the search
+for the matching digest list, the longer is the latency. However, it is
+necessary to solve the non-deterministic measurement list problem described
+in the introduction.
+
+In the non-collaborative model, the digest of file to verify is queried in
+all the digest lists in the digest list directory, since the exact one to
+query is not specified. Thus the digest lookup can be significantly slower
+due to the necessity of processing many digest lists before the one that
+actually contains the digest. Digests extracted from the queried digest
+lists are cached in the directory, to make the next queries faster.
+
+This model gives the best flexibility, since it does not require any file
+label, and it does not introduce storage overhead. However it has lower
+performance than the collaborative models, due to the sequential digest
+search.
+
+This model might be more appropriate for embedded OSes or for environments
+(such as the initial ram disk) where it is not possible or impractical to
+add a label for the files to verify.
+
+Like the collaborative with prefetching model, this model also achieve the
+goal of making the measurements list deterministic, since digest lists are
+read sequentially and deterministically from the default digest list
+location.
+
+
+.. _digest_cache_types_refs:
+
+Digest cache types and references
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Depending on the digest list lookup model adopted, the Digest Cache
+Management module creates two different types of digest caches, the
+in-memory representation of a digest list or directory. They are depicted
+in the figure below.
+
+::
+
+ Digest list ---> File digest cache
+                  |-- digests
+                  `-- verif. data
+
+
+ Directory/ -----------------------------> Directory digest cache
+ |                                         |-- dir entries caches
+ |                                         |   (indexed by file digests)
+ |                                         `-- dir entries
+ |                                               |  |  |
+ |-- DEB       ---> File digest cache <----------+  |  |
+ |                                                  |  |
+ |                                                  |  |
+ |-- RPM       ---> File digest cache <-------------+  |
+ |                                                  |
+ |                                                     |
+ `-- Flatpak   ---> File digest cache <----------------+
+
+
+The digest cache types are:
+
+- *File digest cache*: it is created from a digest list and contains the
+  digests extracted from it and the verification data with the evaluation
+  result by the Integrity Providers on the digest list;
+
+- *Directory digest cache*: it is created from the digest list directory
+  and contains the file name of the directory entries found at creation
+  time; these file names are used during digest lookup for retrieving the
+  digest caches of the directory entries and searching the digest in them;
+  the directory entries digest caches are also indexed by their digests to
+  speed up the next queries.
+
+Creating the digest caches every time a digest query needs to be performed
+would incur a significant performance overhead. To avoid such situation,
+the Digest Cache Management module stores a reference (maintained by the
+VFS with fsnotify) of the already created digest cache in the digest list
+and the digest list directory, as depicted in the figure below.
+
+::
+
+ Digest list --sref--> File digest cache
+                       |-- digests
+                       `-- verif. data
+
+
+ Directory/ ------sref-----> Directory digest cache
+ |                           |-- dir entries caches
+ |                           |   (indexed by file digests)
+ |                           `-- dir entries
+ |
+ |-- DEB     --sref--> File digest cache
+ |
+ |
+ |-- RPM     --sref--> File digest cache
+ |
+ |
+ `-- Flatpak --sref--> File digest cache
+
+
+ --sref-->  Storage reference
+
+
+At the first request, the Digest Cache Management module does not find a
+reference in the digest list/digest list directory. It performs the digest
+list lookup, as described in :ref:`digest_cache_lookup_models`, creates the
+digest cache and sets a new reference in the digest list, or digest list
+directory.
+
+If there is another request for file to verify, the Digest Cache Management
+module still needs to do the digest list lookup, but can return the storage
+reference in the digest list or digest list directory.
+
+Before returning a new or an existing reference, the Digest Cache
+Management module still needs to initialize it before returning it to the
+request module. In order to accomplish that, it passes the digest cache
+reference to the Digest Cache Initialization module.
+
+For the non-collaborative model, it is also important to be able to quickly
+retrieve a digest cache from the corresponding directory entry. This can be
+achieved with the directory reference, as depicted in the figure below.
+
+::
+
+ Directory/                            Directory digest cache
+ |                                     |-- dir entries caches
+ |                                     |   (indexed by file digests)
+ |                                     `-- dir entries
+ |                                          |  |  |
+ |-- DEB         File digest cache <-dref---+  |  |
+ |                                             |  |
+ |                                             |  |
+ |-- RPM         File digest cache <-dref------+  |
+ |                                                |
+ |                                                |
+ `-- Flatpak     File digest cache <-dref---------+
+
+
+ --dref-->  Directory reference
+
+
+At the first lookup, the Digest Cache Management module scans the digest
+list directory and creates a digest cache for each directory entry until
+the queried digest is found, and connects the former to the latter with a
+directory reference.
+
+At the next lookups, the Digest Cache Management module can simply iterate
+over the already created digest caches for each directory entry, unless the
+directory entry digest cache is found by the digest (index). In the latter
+case, no directory entries iteration takes place.
+
+Regardless of the different reference types, a digest cache is an ephemeral
+object, living as long as it is referenced. The figure below shows the case
+of a reference and non-referenced digest cache.
+
+::
+
+ Directory digest cache
+ |-- dir entries caches
+ |   (indexed by file digests)
+ `-- dir entries
+           |
+           | dref
+           v
+     Digest cache                      --ref-X-->  Digest cache (freed)
+           ^                       Last reference released
+           | sref
+           |
+    Digest list (DEB)
+
+
+In the left side, there are active references to the digest cache, and the
+digest cache remains allocated in memory. The indexed directory entries
+remain valid because of the directory references held by the directory
+digest cache.
+
+In the right side, when the last reference is released, the digest cache is
+automatically freed. In this way, it is possible to obtain back the memory
+of the digest caches that are not used anymore.
+
+The digest lists and the digest list directory are the only holders of
+references. However, the Integrity User and the Result module also need to
+use the digest caches respectively to obtain verification data and for
+revalidating a lookup result.
+
+To let them use a digest cache, a third reference type has been introduced,
+called temporary reference (tref), to be taken only for the time of the
+operation. A digest cache can be referred to from its serial number, which
+is monotonic and can never be reused (zero is reserved for no digest
+cache).
+
+The temporary reference is acquired as depicted in the figure below.
+
+::
+
+                            Serials mapping table
+                            #1  ------->  Digest cache (serial #1)
+ #2  ---------tref------->  #2  ------->  Digest cache (serial #2)
+     Grab ref if refs > 0   #3  ------->  Digest cache (serial #3)
+                            #4
+                            ...
+                            #N  ---X--->  Digest cache (freed)
+
+First, a serial mapping table maintains the association between a digest
+cache and its serial. Entries are added when digest caches are created, and
+removed when digest caches are freed (there are no more references to it).
+
+A temporary reference is acquired from the serial if the number of digest
+cache references did not become zero, which guarantees that the digest
+cache cannot be freed even if both holders disappear.
+
+
+.. _digest_cache_init:
+
+Initialization module
+---------------------
+
+The Digest Cache Initialization module is depicted in the figure below.
+
+::
+
+                 +------------+
+                 | Management |
+                 |   Module   |
+                 +------------+
+                        |  Digest list OR directory,
+                        |  Digest cache
+                        v
+ +----------------------------------------------+
+ | Initialization Module                        |
+ |                                              |
+ | Case dir: populate dir digest cache          |  Digest list
+ |                                              |  OR directory  +-----+
+ |   Directory digest cache <--- Dir entries    |-------------->>|     |
+ |   `-- dir entries                            |                | VFS |
+ |                                              |<<--------------|     |
+ |                                              |  Digest list   +-----+
+ | Case file: populate file digest cache        |  content OR
+ |                                              |  dir entries
+ |   File digest cache                          |
+ |   `-- digests                                |
+ |           ^                                  |
+ |           |                                  |
+ |   +-----------------------+                  |
+ |   |    Parser Framework   |                  |
+ |   |      +---+ +---+      |                  |
+ |   |      |tlv| |...|      | <--- Digest list |
+ |   |      +---+ +---+      |      content     |
+ |   +-----------------------+                  |
+ |                                              |
+ +----------------------------------------------+
+
+The Digest Cache Management module passes the just created digest cache,
+and the digest list or directory the digest cache was created from to the
+Digest Cache Initialization module. The latter requests the VFS to read
+the digest list content or the directory entries file name.
+
+If the Digest Cache Management module passed a directory, the Digest Cache
+Initialization module populates the directory digest cache with the
+directory entries file name. Otherwise, it invokes the Parser Framework to
+interpret the digest list format, to extract the digests and to add them to
+the file digest cache.
+
+Opening a digest list might cause the Integrity Digest Cache to be
+recursively invoked. This situation is depicted in the figure below.
+
+::
+
+ +-----------+    File to verify     +-----------+
+ | Integrity |    label              | Integrity |
+ |   User &  |--------------------->>|   Digest  |
+ |  Provider |                       |   Cache   |
+ +-----------+                       +-----------+
+       ^                                   |
+       ^                                   |  Digest list OR
+       |                                   |  directory
+       |  Digest list OR                   v
+       |  directory                        v
+       |                             +-----------+
+       |                             |           |
+       +-----------------------------|    VFS    |
+                                     |           |
+                                     +-----------+
+
+
+ Allowed:
+
+    File to verify     +-> DEB digest list
+                       |
+    label: DEB  -------+
+
+
+ Valid but not supported:
+
+    File to verify     +-> File to verify        +-> Flatpak digest list
+                       |   (DEB digest list)     |
+    label: DEB  -------+   label: Flatpak  ------+
+
+
+ Not allowed:
+
+    +-> File to verify
+    |   (DEB digest list)
+    |   label: DEB  -----+
+    |                    |
+    +---------X----------+
+
+
+ Not allowed:
+
+    +-> File to verify          +-> File to verify
+    |   (DEB digest list)       |   (Flatpak digest list)
+    |   label: Flatpak  --------+   label: DEB  -----+
+    |                                                |
+    +----------------------X-------------------------+
+
+In the top half, if the Integrity User and the Integrity Provider are
+implemented by the same component, it might end up requesting the Integrity
+Digest Cache to verify with a digest list the digest list that was
+originally requested to verify the file to verify.
+
+In the bottom half, there are the allowed and not allowed cases. The only
+allowed case is when the file to verify is not a digest list and it needs
+to be verified with a digest list. Verifying digest lists with other digest
+lists that don't cause loops could be allowed but it is currently not
+supported. On the other hand, any digest list opening sequence that causes
+a loop is not allowed.
+
+The main reason is that opening a digest list might require taking internal
+locks, and reopening the same file would wait forever for the same lock to
+be released. Another reason is digest cache circular dependency, which
+would cause a digest cache initialization wait forever on a digest cache
+already waiting the former digest cache to be initialized.
+
+The previous scenarios cover one single Integrity User interacting with the
+Integrity Digest Cache. A further scenario to consider is when two
+Integrity Users take their own lock on a file before calling the Integrity
+Digest Cache and cross their paths causing an ABBA deadlock type, as
+depicted in the figure below.
+
+::
+
+                         ABBA deadlock
+ +----------+                                     +----------+
+ |Integrity |            +-----------+            |Integrity |
+ |  User A  |   Lock A   | Integrity |   Lock B   |  User B  |
+ |          |------------|   Digest  |------------|          |
+ |Integrity |            |   Cache   |            |Integrity |
+ |Provider B|            +-----------+            |Provider A|
+ +----------+                |   |                +----------+
+       ^       Waiting for A |   | Waiting for B        ^
+       :                     |   |                      :
+       :                     |   |                      :
+ File to verify <-----X------+   +------X-----> File to verify
+ (Flatpak       if A before B     if B before A (DEB
+ digest list)                                   digest list)
+ label: DEB                                     label: Flatpak
+
+Deadlock avoidance is enforced internally by the Integrity Digest Cache by
+assigning a role to the files being accessed. If a query is performed on a
+file, then the file is labeled as file to verify. If the digest is looked
+in a file, the file is labeled as digest list. A file cannot have
+simultaneously both roles, so the ABBA is avoided because if A locks first
+B cannot use the A's file as digest list and vice-versa.
+
+
+.. _digest_cache_lookup_module:
+
+Lookup module
+-------------
+
+The Digest Cache Lookup module is responsible to obtain a digest cache from
+the Digest Cache Management module and lookup a digest in it. The lookup
+process is depicted in the figure below.
+
+::
+
+ File to verify
+ label
+      :
+      v
+ +-------------------+
+ |  Integrity User   |
+ |                   |
+ | Calculate digest  |
+ | of file to verify |
+ +-------------------+
+      |            ^
+      | File to    ^  Digest cache serial
+      | verify,    |
+      | label,     |
+      | Query      |
+      | parameters |
+      v            |
+      v            |
+ +---------------------------------------------------------------------+
+ | Lookup Module                                                       |
+ |                                                                     |
+ | Method #1: dir entries lookup                                       |
+ |                                                                     |
+ |   Directory digest cache                                            |
+ |   |-- dir entries caches (indexed by file digests)                  |
+ |   `-- dir entries  --dref--> each file digest cache                 |
+ |        |                                                            |
+ |        | file lookup (each directory entry)                         |
+ |        v                                                            |
+ |   Directory/                                                        |
+ |   |-- DEB      --sref--> File digest cache                          |
+ |   |                      `-- digests                                |
+ |   |-- RPM      --sref--> File digest cache                          |
+ |   |                      `-- digests                                |
+ |   `-- Flatpak  --sref--> File digest cache                          |
+ |                          `-- digests                                |
+ |                                                                     |
+ | Method #2: dir cache lookup                                         |
+ |                                                                     |
+ |   Directory digest cache                                            |
+ |   |-- dir entries caches (indexed by file digests)                  |
+ |   `-- dir entries  --dref--> File digest cache                      |
+ |                              `-- digests                            |
+ |                                                                     |
+ | Method #3: file cache lookup                                        |
+ |                                                                     |
+ |   File digest cache                                                 |
+ |   `-- digests                                                       |
+ |                                                                     |
+ +---------------------------------------------------------------------+
+    |          ^           |            ^                |
+    | File to  | Digest    | Query      | Digest         | Query
+    | verify,  | cache     | parameters | cache          | parameters,
+    | label    |           | (before    | (before        | Digest cache
+    |          |           | lookup)    | lookup)        | serial
+    |          |           |            |                | (after
+    |          |           |            |                | lookup)
+    v          |           v            |                v
+ +------------------+  +----------------------------------------------+
+ |    Management    |  |                    Result                    |
+ |      Module      |  |                    Module                    |
+ +------------------+  +----------------------------------------------+
+
+ --sref-->  Storage reference
+ --dref-->  Directory reference
+
+The Integrity User requests to the Digest Cache Lookup module to lookup the
+digest of file to verify, calculated at the time of file to verify access.
+The Digest Cache Lookup module first checks with the Digest Cache Result
+module if a query for the file to verify with the same parameters was
+already performed, and gets back the matching digest cache if it was.
+
+Then, if there is no previous result, the Digest Cache Lookup module
+requests the Digest Cache Management module to return a digest cache for
+file to verify.
+
+At this point the Digest Cache Lookup module looks up the file to verify
+digest with three methods, depending on the type of digest cache (either
+file or directory) returned by the Digest Cache Management/Result module:
+
+- *Directory entry digest cache hash table lookup (slow)*: the Digest Cache
+  Lookup module iterates over the directory entries of the directory digest
+  cache; for each directory entry, it requests the Digest Cache Management
+  module to provide a file digest cache for it (unless the directory entry
+  has already a directory reference to it); it then adds a directory
+  reference from the directory entry to the file digest cache and indexes
+  the file digest cache by the digests the latter contains; finally, it
+  performs the digest lookup in the file digest cache and returns its
+  serial to the Integrity User if the digest is found;
+
+- *Directory digest cache hash table lookup (fast)*: the Digest Cache
+  Lookup module searches the digest in the directory digest cache hash
+  table; if the digest is found, it returns immediately the serial of the
+  indexed file digest cache to the Integrity User;
+
+- *File digest cache hash table lookup*: if the Digest Cache Management
+  module returned a file digest cache for file to verify, or the Digest
+  Cache Result module returned one for an already performed query, the
+  Digest Cache Lookup module simply searches the digest in the file
+  digest cache hash table and if found, returns the serial of the file
+  digest cache to the Integrity User.
+
+In order to speed up the next queries, and to revalidate the query results,
+the Digest Cache Lookup module also sends on query success the query
+parameters and the found digest cache serial to the Digest Cache Result
+module.
+
+An example of when the slow or fast directory digest cache lookup are
+selected is depicted in the figure below.
+
+::
+
+ Query #1: File to verify #1 (RPM)
+
+   Directory digest cache
+   |-- file lookup: DEB      --dref--> File digest cache (DEB)
+   |                                   `-- digests
+   |-- file lookup: RPM      --dref--> File digest cache (RPM)
+   |                                   `-- digests: Digest found
+   `-- file lookup: Flatpak  (not needed)
+
+
+ Query #2: File to verify #2 (RPM)
+
+   Directory digest cache
+   |-- indexed DEB
+   `-- indexed RPM           --------> File digest cache (RPM)
+                                       `-- digests: Digest found
+
+
+ Query #3: File to verify #3 (Flatpak)
+
+   Directory digest cache
+   |-- indexed DEB
+   |-- indexed RPM
+   |-- file lookup: DEB      (already done)
+   |-- file lookup: RPM      (already done)
+   `-- file lookup: Flatpak  --dref--> File digest cache (Flatpak)
+                                       `-- digests: Digest found
+
+
+ Query #4: File to verify #4 (Flatpak)
+
+   Directory digest cache
+   |-- indexed DEB
+   |-- indexed RPM
+   `-- indexed Flatpak       --------> File digest cache (Flatpak)
+                                       `-- digests: Digest found
+
+Initially the directory digest cache is empty (it just contains the
+directory entries). When query #1 is executed, the Digest Cache Lookup does
+the slow lookup, adds a directory reference of the iterated digest caches
+to the directory digest cache and indexes each directory entry digest cache
+by the digests it contains.
+
+At query #2, the digest of the passed file to verify is in the same digest
+list as the previous one. Then, the Digest Cache Lookup module does the
+fast lookup, since the digest of the queried file to verify is found as an
+index in the directory digest cache. It returns the serial of the indexed
+file digest cache.
+
+At query #3, the queried digest is not in the directory digest cache. The
+Digest Cache Lookup module does again the slow lookup, resumes the
+iteration from after the directory entry of query #1, adds a directory
+reference for the found file digest cache and indexes its digests.
+
+Finally, during query #4, the Digest Cache Lookup module does again the
+fast lookup, since the digest is found as an index in the directory digest
+cache, and returns the serial of indexed file digest cache.
+
+
+Verification module
+-------------------
+
+.. _verif_data_set:
+
+Setting verification data
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+When the Digest Cache Initialization module requests the VFS to read the
+digest list, the latter passes the digest list content through the LSM
+infrastructure to the Integrity Providers, after the read and before
+returning the content to the Digest Cache Initialization module.
+
+The Integrity Providers might or might not process the digest list,
+depending on the loaded policy. IMA could for example measure or appraise
+the digest list.
+
+After the digest list evaluation, each Integrity Provider invokes the
+Digest Cache Verification module, as depicted in the figure below.
+
+::
+
+ +------------+                  +-----------------------------+
+ | Integrity  |  Digest list,    | Verification Module         |
+ |  Provider  |  Integrity       |                             |
+ |            |  Provider ID,    | Add new verification data   |
+ |  measure/  |  Verification    |                             |
+ |  appraise  |  data            |   File digest cache         |
+ |            |---------------->>|   `-- verif. data           |
+ +------------+                  +-----------------------------+
+       ^                               |              ^
+       ^  Digest list                  | Digest list  | File digest
+       |                               v              | cache
+ +------------+                  +-----------------------------+
+ |            |                  |         Management          |
+ |  VFS+LSM   |                  |           Module            |
+ |            |                  +-----------------------------+
+ +------------+
+
+First, the Digest Cache Verification module passes the digest list from the
+Integrity Provider to the Digest Cache Management module, so that the
+latter can return the file digest cache being created.
+
+Then, the Digest Cache Verification module adds the verification data
+supplied by the Integrity Provider, keyed by the Integrity Provider ID, to
+the digest cache. An error is returned if verification data with the same
+ID already exist in the file digest cache (IDs should be unique).
+
+
+Getting verification data
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+After obtaining a digest cache serial by the Digest Cache Lookup module,
+the Integrity User requests to the Digest Cache Verification module the
+verification data with a given Provider ID, as depicted in the figure
+below.
+
+::
+
+ +------------+  Digest cache    +-----------------------------+
+ |            |  serial,         | Verification Module         |
+ |            |  Integrity       |                             |
+ | Integrity  |  Provider ID     | Search verification data    |
+ |    User    |---------------->>|                             |
+ |            |                  |   File digest cache         |
+ |            |<<----------------|   `-- verif. data           |
+ |            |  Verification    |                             |
+ +------------+  data            +-----------------------------+
+                 (Provider ID)         |              ^
+                                       | Digest cache | File digest
+                                       | serial       | cache
+                                       v              |
+                                 +-----------------------------+
+                                 |         Management          |
+                                 |           Module            |
+                                 +-----------------------------+
+
+The Digest Cache Verification module first forwards the digest cache serial
+to the Digest Cache Management module to get a temporary reference of the
+file digest cache from its serial for the search.
+
+Then, it simply searches the verification data in the digest cache, drops
+the temporary reference, and returns the verification data to the Integrity
+User.
+
+At this point, the Integrity User can verify from the returned verification
+data if the digest list the file digest cache was created from was
+processed by the selected Integrity Provider (can be the same component
+implementing the Integrity User).
+
+If the digest list was not processed, the Integrity User ignores the digest
+cache and continues its processing as if the Integrity Digest Cache didn't
+exist.
+
+
+Modification module
+-------------------
+
+Normally, the digest lists are stored in a persistent storage but they are
+not write-protected. Thus, it can happen after a write of a digest list its
+in-memory representation (the digest cache) is no longer synchronized due
+to the modified content. The same applies for the directory digest cache,
+when directory entries are renamed or removed.
+
+Finally, it is possible that change does not affect the digest cache
+itself, but the link between the file to verify and the digest list, or the
+prefetching preference.
+
+All these events must cause the previous lookup results to be declared as
+invalid, and the new lookup requests must take into account the change.
+
+This is the task of the Digest Cache Modification module, and it is done
+as depicted in the figure below.
+
+::
+
+                                       +----------------+
+                                       |   Management   |
+                                       |     Module     |
+                                       +----------------+
+                                          ^          |
+                             Digest list  |          | Digest
+                            directory OR  |          | cache
+                             Digest list  |          |
+              Digest list                 |          v
+              directory OR   +-----------------------------------------+
+              Digest list OR | Modification Module                     |
+              File to        |                                         |
+ +----------+ verify,        | Mark digest cache as reset:             |
+ |          | label          |   Digest cache (RESET)                  |
+ |   VFS    |-------------->>|                                         |
+ |          |                | Notify digest list location change      |
+ |          |                |                                         |
+ |          |                | Reset prefetching preference            |
+ +----------+                |                                         |
+       ^                     |                                         |
+       ^ Digest list         +-----------------------------------------+
+       | directory OR                            |
+       | Digest list OR                          | File to verify,
+       | File to                                 | label
+       | verify,                                 v
+       | label                          +-----------------+
+       |                                |      Result     |
+       |                                |      Module     |
+ +----------+                           +-----------------+
+ |  Other   |
+ |Components|
+ +----------+
+
+When the Other Components request to the VFS to write/create a digest list,
+to rename/delete a directory entry or to modify/delete the file to verify
+label, the latter informs the Digest Cache Modification module about the
+change.
+
+The Digest Cache Modification module first invokes the Digest Cache
+Management module to obtain the file or directory digest cache from the
+filesystem object supplied by the VFS.
+
+If the change affects the digest cache itself, the Digest Cache
+Modification module marks the affected digest cache as reset, which causes
+all the previous lookup results based on it invalid, and the storage
+references from the digest list and digest list directory to be released.
+
+If the change affects the link between the file to verify and the digest
+list, the Digest Cache Modification Module invokes the Digest Cache Result
+module, to clear all the previous cached query results.
+
+If the change affects the prefetching preference, the current preference is
+reset and will be evaluated at the next digest cache request.
+
+
+Result module
+-------------
+
+The Digest Cache Result module has two purposes. First, help the Integrity
+Users which don't cache the serial of the found digest cache, to not incur
+the overhead of the digest lookup. Second, to report to the Integrity Users
+that cache the found digest cache serial whether that lookup result is
+still valid or not.
+
+The Digest Cache Result module is depicted in the figure below.
+
+::
+
+                          +--------------+      +----------------+
+                          |    Lookup    |      |   Management   |
+                          |    Module    |      |     Module     |
+                          +--------------+      +----------------+
+                                 | Query           ^          |
+                                 | parameters,     | Digest   | File
+                                 | Digest cache    | cache    | digest
+                                 | serial          | serial   | cache
+                                 v                 |          v
+                        +----------------------------------------------+
+ +---------+            | Result Module                                |
+ |Integrity| File to    |                                              |
+ |   User  | verify,    | File to verify, label                        |
+ |         | label,     | |-- Query parameters | Digest cache serial   |
+ |         | Digest     | `-- Query parameters | Digest cache serial   |
+ |         | cache      |                                              |
+ |         | serial     | File to verify, label                        |
+ |         |---------->>| `-- Query parameters | Digest cache serial   |
+ |         |            |                                              |
+ |         |<<----------|                                              |
+ |         | Result     |                                              |
+ |         | valid/     |                                              |
+ |         | not        |                                              |
+ +---------+ valid      +----------------------------------------------+
+                                         ^
+                                         | File to verify,
+                                         | label
+                                         |
+                                 +---------------+
+                                 |  Modification |
+                                 |     Module    |
+                                 +---------------+
+
+As already mentioned in :ref:`digest_cache_lookup_module`, the Digest Cache
+Lookup Module stores in the Digest Cache Result module, the result of the
+successful queries. They are stored and organized per file to verify.
+
+Whenever Integrity Users want to check if the previous lookup result is
+still valid, they request the Digest Cache Result module to check if the
+query parameters (digest algorithm and digest type) and the digest cache
+serial they passed are still in the per file to verify list of query
+results.
+
+The per file to verify list will be cleared upon invocation by the Digest
+Cache Modification module, when the link between the file to verify and the
+digest list changed.
+
+The Digest Cache Result module will additionally use the Digest Cache
+Management module to obtain the found file digest cache from the passed
+digest cache serial and check if the digest cache was reset by the Digest
+Cache Modification module.
+
+
+Debugging module
+----------------
+
+The last module to introduce is the Digest Cache Debugging module. It
+allows a tester to act on behalf of the Digest Cache modules or the
+Integrity User. It is depicted in the figure below.
+
+::
+
+                      +-------------------------+
+                      | Debugging Module        |
+                      |                         |
+ +--------+  Test     | Parse and execute       |       +--------------+
+ |        |  commands | commands (stateful)     |       |              |
+ |        |--------->>|                         |------>| Digest Cache |
+ | Tester |           |   Module state          |       |   Modules    |
+ |        |<<---------|                         |<------|              |
+ |        |  Command  |                         |       |              |
+ +--------+  result   |                         |       +--------------+
+                      +-------------------------+
+
+
+The testing scenarios that can be realized with the Digest Cache Debugging
+module are:
+
+- Act on behalf of the Digest Cache Lookup module and request a digest
+  cache to the Digest Cache Management module;
+
+- Act as an Integrity Provider and supply verification data for a digest
+  cache;
+
+- Act as an Integrity User and request to lookup a digest or to read
+  verification data.
+
+The obtained digest caches references or serials and data are retained in
+the Digest Cache Debugging module as the module state.
diff --git a/Documentation/filesystems/digest_cache/index.rst b/Documentation/filesystems/digest_cache/index.rst
new file mode 100644
index 000000000000..7e0b6594ea40
--- /dev/null
+++ b/Documentation/filesystems/digest_cache/index.rst
@@ -0,0 +1,18 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+======================
+Integrity Digest Cache
+======================
+
+.. toctree::
+   :maxdepth: 3
+   :numbered:
+
+   intro
+   use_cases
+   high_level_design
+   api
+   digest_list
+   low_level_design
+   performance
+   practical_examples
diff --git a/Documentation/filesystems/digest_cache/intro.rst b/Documentation/filesystems/digest_cache/intro.rst
new file mode 100644
index 000000000000..e8276af023e2
--- /dev/null
+++ b/Documentation/filesystems/digest_cache/intro.rst
@@ -0,0 +1,58 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+============
+Introduction
+============
+
+Integrity detection and protection has long been a desirable feature, to
+reach a large user base and mitigate the risk of flaws in the software
+and attacks. However, excessive overhead or cumbersome lifecycle management
+hinder their application in a wider audience.
+
+For example, IMA-Measure introduces a noticeable overhead (up to 10x slower
+in a microbenchmark with ftrace) with a physical TPM as trust anchor on
+frequently used system calls, like open() or mmap(). Integrity measurements
+done on a concurrent system are also unsuitable for TPM object sealing.
+
+IMA-Appraisal currently requires individual files to be signed (with a
+separate CA on Fedora), introducing computational and storage overhead on
+the software vendor side and the user side for the signature management.
+
+IPE can do access control based on a set of fsverity digests, which need to
+be specified one by one in the policy. As they already mention in the
+documentation, this approach is unsuitable for general-purpose systems. A
+similar problem is faced when developing BPF LSM programs where they need
+to take the reference values from a source.
+
+The real problem is not the lack of reporting/enforcement mechanisms but
+more the availability of the reference values the security decisions are
+based on. Reference values do exist (e.g., the signed file checksums in the
+packages), but reporting/enforcement mechanisms cannot make use of them due
+to format incompatibility.
+
+The Integrity Digest Cache bridges the gap between the two worlds by
+providing to the reporting/enforcement mechanisms a simple API to query a
+digest extracted from a software vendor-provided source and to verify its
+trust, and by abstracting from them the work necessary to extract the
+digests from the sources.
+
+It does so by creating on demand a set of objects, called digest caches,
+containing the digests parsed from a generic source (digest list) and
+their integrity evaluation by third parties, and by leveraging fsnotify to
+attach the digest caches to the inode the digests were extracted from and
+to the queried inodes, and to notify its users about digest lists changes,
+so that they can revalidate their security decision.
+
+The Integrity Digest Cache is also able to coordinate the digest queries
+and read the digest lists in a deterministic and sequential fashion, so
+that TPM PCRs can be also extended deterministically and can be used for
+sealing policies.
+
+The Integrity Digest Cache brings significant performance improvements to
+IMA: up to 75.8% and 84.5% for measurement respectively in sequential and
+parallel file reads; up to 71.6% and 48.3% for appraisal respectively in
+sequential and parallel file reads.
+
+It also significantly simplifies the development of IPE and BPF LSM
+policies, which now can be written with package-granularity rather than
+file granularity.
diff --git a/Documentation/filesystems/digest_cache/low_level_design.rst b/Documentation/filesystems/digest_cache/low_level_design.rst
new file mode 100644
index 000000000000..627031e8b95c
--- /dev/null
+++ b/Documentation/filesystems/digest_cache/low_level_design.rst
@@ -0,0 +1,1983 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+================
+Low Level Design
+================
+
+VFS and LSM
+===========
+
+Before delving into the details of the Integrity Digest Cache low level
+design, this section introduces the low level design architecture including
+the VFS and LSM infrastructure. It is depicted in the figure below.
+
+::
+
+             +-------------------+  +-------------+
+             | LSM infrastructure|  |  Integrity  |  query digest
+             |     +------+      |  |    Users    |---------------+
+             |     | hook |-------->|    (LSMs)   |               |
+             |     +------+      |  +-------------+               |
+             +--------^----------+         |                      |
+                      |                    |                      |
+                      |                    v                      v
+             +--------|----------+  +-------------+          +---------+
+             |  |     |   VFS    |  |  Integrity  |          |Integrity|
+             |  |     |          |  |  Providers  |          |  Digest |
+             |  | +-----------+  |  |    (LSMs)   |          |  Cache  |
+ open()   -->|V | |  syscall  |  |  +-------------+          +---------+
+             |F | | implemen- |  |         |          Add marks   ^
+ unlink() -->|S | |   tation  |  |         |          to: file to |
+             |  | +-----------+  |         v          verify and  |
+ ...      -->|A |       |        |  +-------------+   digest list |
+             |P |       |        |  |    Other    |   inodes      |
+             |I |       |        |  |     LSMs    |               |
+             |  |       |        |  +-------------+               |
+             |  |       v        |                                |
+             |  | +-----------+  |                                |
+             |  | |  fsnotify |<----------------------------------+
+             |  | +-----------+  |  Notify events to marked inodes
+             |  |                |
+             +-------------------+
+
+The VFS serves the requests (syscalls) for file and directory accesses by
+the user and system processes, through its API. Each syscall implementation
+contains a call to a security hook, defined by the LSM infrastructure.
+
+The purpose of the security hook is to ask the LSMs interested in that hook
+to have a say if the operation should be allowed or denied.
+
+Calling the security hook causes the Integrity Users, the Integrity
+Providers, and the other LSMs to be invoked (assuming that they are
+interested).
+
+If the Integrity Users wish to use the Integrity Digest Cache to query a
+digest, the latter attaches an fsnotify mark to the file to verify and
+digest list inodes.
+
+Whenever there are operations on the inodes with the mark, fsnotify
+notifies the Integrity Digest Cache about them. This is how for example the
+Integrity Digest Cache is notified about the unlink of a file.
+
+
+Software stack
+==============
+
+The Integrity Digest Cache high level modules are translated in several low
+level units.
+
+::
+
+ +---------------+ +---------------+ +---------------+ +---------------+
+ |     Lookup    | |   Management  | | Initialization| |  Verification |
+ |     Module    | |     Module    | |     Module    | |     Module    |
+ | ------------- | | ------------- | | ------------- | | ------------- |
+ |               | |               | |               | |               |
+ |      dir      | |      dir      | |  htable (file | |     verif     |
+ |    (lookup)   | |   (prefetch)  | |   init/add,   | |               |
+ |               | |               | |   dir init)   | |               |
+ |  htable (dir  | |      main     | |               | |               |
+ |  add/lookup)  | |               | |      dir      | |               |
+ |               | |      new      | | (add entries) | |               |
+ |     htable    | |               | |               | |               |
+ | (file lookup) | |               | |     modsig    | |               |
+ |               | |               | |               | |               |
+ |               | |               | |    populate   | |               |
+ |               | |               | |               | |               |
+ |               | |               | |    parsers    | |               |
+ +---------------+ +---------------+ +---------------+ +---------------+
+
+ +---------------+ +---------------+ +---------------+
+ |   Debugging   | |  Modification | |     Result    |
+ |     Module    | |     Module    | |     Module    |
+ | ------------- | | ------------- | | ------------- |
+ |               | |               | |               |
+ |    testmod    | |     reset     | |     result    |
+ |  (selftests)  | |               | |               |
+ +---------------+ +---------------+ +---------------+
+
+ +---------------------------------------------------------------------+
+ | Interface                         +-------+                         |
+ |                                   | sysfs |                         |
+ |                                   +-------+                         |
+ +---------------------------------------------------------------------+
+
+Most of the units are mapped 1:1 to the respective modules, with the
+exception of the Digest Cache Management module, the Digest Cache
+Initialization module, and Digest Cache Lookup module, which are realized
+through multiple units.
+
+The htable unit is used by the Digest Cache Lookup module, for the digest
+lookup in the file digest cache, digest add/lookup in the directory digest
+cache, and by the Digest Cache Initialization module, for populating a
+file digest cache with the digests extracted from the digest lists, and for
+initializing the htable in the directory digest cache.
+
+The dir unit is used by the Digest Cache Lookup module, to add and lookup a
+digest in the directory digest cache, by the Digest Cache Management
+module, to lookup a digest list with the prefetching method, and by the
+Digest Cache Initialization module to initialize the directory digest cache
+with the directory entries.
+
+At the bottom of the software stack there is the sysfs unit, which
+implements the Path API.
+
+
+Data structures
+===============
+
+digest_cache_mark and digest_cache_result
+-----------------------------------------
+
+Section :ref:`digest_cache_types_refs` introduced the storage reference
+type as a way to bind the digest lists and the digest list directory to a
+digest cache. The Integrity Digest Cache implements this reference type by
+introducing a new data structure called digest_cache_mark. The new data
+structure is dynamically allocated when the reference needs to be
+established, and is attached to the list of inode marks.
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_mark
+
+The digest_cache_mark has also other purposes. Section
+:ref:`digest_cache_init` described the possible ABBA deadlock between two
+inodes if the two concurrent Integrity Users attempt to call the Integrity
+Digest Cache under their own lock. The Integrity Digest Cache avoids this
+situation by introducing the concept of exclusive roles for an inode: an
+inode cannot be a file to verify and a digest list at the same time.
+
+The digest_cache_mark assumes the role of file to verify if the
+num_requests field is greater than zero. It assumes the role of digest list
+if the dig_owner pointer is not NULL. The field update and exclusivity
+check are atomically done under dig_mutex.
+
+The flags member is currently used for the prefetching feature:
+
+- *DIG_PREFETCH_CHECKED*: whether or not the trusted.digest_cache.prefetch
+  xattr was checked;
+
+- *DIG_PREFETCH_ENABLED*: whether or not prefetching is enabled.
+
+The results member, as mentioned in the structure documentation, contains
+a linked list of successful query results. It is described as follows.
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_result
+
+Finally, the xattr_gen member is used to check if the
+trusted.digest_cache.list xattr changed during the execution of a query, so
+that the result is not stored in the results member.
+
+
+digest_cache and related data structures
+----------------------------------------
+
+Structures
+~~~~~~~~~~
+
+The digest_cache data structure is the low level representation of the
+digest cache. It is an ephemeral dynamically allocated object; after being
+created, it exists as long as there are references to it.
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache
+
+The defined digest_cache flags are:
+
+- *INIT_IN_PROGRESS*: the digest cache is being initialized;
+
+- *INVALID_KEEP*: the digest cache is incomplete due to an error during
+  initialization, and the Integrity Digest Cache will not attempt to create
+  it again;
+
+- *INVALID_CLEAR*: the digest cache is incomplete due to an error during
+  initialization, but the Integrity Digest Cache will attempt to create
+  it again because the error is transient (e.g., out of memory);
+
+- *IS_DIR*: the digest cache is a directory digest cache;
+
+- *RESET*: the digest cache has been reset.
+
+
+As mentioned in section :ref:`digest_cache_types_refs`, there are two types
+of digest caches: file digest caches (IS_DIR flag clear) and directory
+digest caches (IS_DIR flag set). A file digest cache is depicted in the
+figure below.
+
+::
+
+  +----+------------------------------+------------------------------+
+  |    |                              |                              |
+  |    v                              v                              v
+  |  +---+   +---+   +---+   +---+  +---+   +---+   +---+   +---+  +---+
+  |  |   |-->|   |-->|   |-->|   |  |   |-->|   |-->|   |-->|   |  |   |
+  |  +---+   +---+   +---+   +---+  +---+   +---+   +---+   +---+  +---+
+  |  |   |-->|   |                  |   |-->|   |                  |   |
+  |  +---+   +---+   +--------+     +---+   +---+                  +---+
+  |  |   |-->|   |-->| digest |     |   |                          |   |
+  |  +---+   +---+   +--------+     +---+                          +---+
+  |
+  |         Hash table                     Hash table               ...
+  |         (SHA256/content)               (SHA384/fsverity)
+  |
+  |             +-------------+   +-------------+   +-------------+
+ File digest -->| Verification|-->| Verification|-->| Verification|
+ cache          |     data    |   |     data    |   |     data    |
+                |(Provider #1)|   |(Provider #2)|   |(Provider #N)|
+                +-------------+   +-------------+   +-------------+
+
+It contains a linked list of hash tables (one per hash algorithm and digest
+type) (the htables field) and a linked list of verification data (the
+verif_data field).
+
+The hash tables are represented with the htable structure, which contains
+the following information.
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_htable
+
+
+The digests in the hash table are represented with the digest_cache_entry
+structure, which contain the following information.
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_entry
+
+Verification data are represented with the digest_cache_verif structure,
+which contains the following information.
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_verif
+
+A directory digest cache is depicted in the figure below.
+
+::
+
+  +----+
+  |    |
+  |    v
+  |  +---+   +---+   +---+   +---+
+  |  |   |-->|   |-->|   |-->|   |
+  |  +---+   +---+   +---+   +---+
+  |  |   |-->|   |
+  |  +---+   +---+   +--------------+
+  |  |   |-->|   |-->| dir entry #1 |...
+  |  +---+   +---+   +--------------+  :
+  |                                    :
+  |         Hash table                 :
+  |                                    :
+  |            +-------------+         v          +---+   +---+   +---+
+ Dir digest -->| Dir entry #1|-->  File digest -->|   |-->|   |-->|   |
+ cache         |  file name  |     cache          +---+   +---+   +---+
+               +-------------+      |             |   |-->|   |
+                      |             |             +---+   +--------+
+                      |             |             |   |-->| digest |
+                      |             |             +---+   +--------+
+                      |             |
+                      |             |   +-------------+  +-------------+
+                      |             |   | Verification|  | Verification|
+                      |             +-->|     data    |->|     data    |
+                      |                 |(Provider #1)|  |(Provider #2)|
+                      |                 +-------------+  +-------------+
+                      v
+               +-------------+
+               | Dir entry #2|-->  File digest
+               |  file name  |     cache
+               +-------------+
+                      |
+                      v
+               +-------------+
+               | Dir entry #N|-->  File digest
+               |  file name  |     cache
+               +-------------+
+
+It also contains one hash table building the association between the
+digests in the file digest caches of the directory entries (keys) and the
+file digests caches (values). It is used in the directory fast lookup, to
+quickly find a file digest cache and read its verification data, without
+iterating on all directory entries.
+
+The hash table entry is described as follows.
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_entry_dir
+
+A directory digest cache has also a linked list of directory entries,
+represented by the digest_cache_dir_entry structure. The
+digest_cache_dir_entry structure contains the following information.
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_dir_entry
+
+
+Digest cache states
+~~~~~~~~~~~~~~~~~~~
+
+Except for the IS_DIR flag, the others flags are used to describe the
+digest cache current states. They are depicted in the figure below.
+
+::
+
+                       +--->( Not allocated )<-------+
+                       |            |                |
+                 Error |            | Request        |
+                       |            v                |
+                       +-------( Created )           |
+                                    |                |
+       +-------------+--------------+                |
+       | Error       | Read and     | Digest list    |
+       |             | parse        | modified       |
+       v             v              |                |
+  ( Invalid ) ( Initialized )       |                |
+    |     |       |     |           |                |
+    |     |       |     | Digest    |                |
+    |     |       |     | list      |                |
+    |     |       |     | modified  v                |
+    |     +-------|-----+------>( Reset )            |
+    |             |                 |                |
+    | Release all |                 | Release all    |
+    | references  |                 | references     |
+    |             |                 |                |
+    |             |                 v                |
+    +-------------+--------->( Not in use )          |
+                                    |          Free  |
+                                    +----------------+
+
+
+*Not allocated*:
+initially, the digest cache is not allocated but is created on demand only
+when there is a request by an integrity component.
+
+*Created*:
+upon request, a new digest cache is created and associated to the digest
+list or directory, with the dig_owner relation. If the digest cache is
+created from a directory, the IS_DIR flag is set. At this stage, the digest
+cache is empty, and has the INIT_IN_PROGRESS flag set.
+
+*Initialized*:
+the digest cache is populated from a digest list (file digest cache) or
+from the directory entries (directory digest cache). Then, the
+INIT_IN_PROGRESS flag is cleared and waiters are notified.
+
+*Invalid*:
+if an error occurs during digest cache initialization, the digest cache
+enters the invalid state, which prevents the digest cache from being used
+for digest lookup. The INVALID_KEEP flag is set if the error is not
+transient, which prevents the digest cache from being recreated in the next
+query, or the INVALID_CLEAR flag is set if the error is transient, and
+creating the digest cache should be attempted again.
+
+*Reset*:
+if there is a modification of the underlying digest list or directory, or
+the default path changed at any time after creation, or the digest cache is
+found detached from its path upon request, or a function to reset all
+digest caches was called, the digest cache enters the reset state (the
+RESET flag is set). Like for the invalid state, the digest cache is not
+suitable for digest lookup.
+
+*Not in use*:
+finally, the digest cache becomes not in use when all their references have
+been released by the requestors, and then it is freed.
+
+
+digest_list_parser
+------------------
+
+The parser structure contains the information for parsing a particular
+digest list format.
+
+.. kernel-doc:: include/linux/digest_cache.h
+		:identifiers: digest_list_parser
+
+
+digest_cache_readdir_cb
+-----------------------
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_readdir_cb
+
+
+digest_cache_read_work
+----------------------
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_read_work
+
+
+digest_cache_ev_info
+--------------------
+
+.. kernel-doc:: fs/digest_cache/internal.h
+		:identifiers: digest_cache_ev_info
+
+
+File
+----
+
+Section :ref:`digest_cache_init` introduced also the challenge (other than
+the ABBA deadlock), of avoiding the Integrity Digest Cache to recurse into
+itself.
+
+In order to achieve this goal, the Integrity Digest Cache creates its own
+kernel credentials ``digest_cache_cred`` (with all capabilities dropped),
+and attaches them to the file descriptors it opens. When it is invoked, it
+checks if the credentials of the passed file descriptors match
+``digest_cache_cred`` and in that case it refuses to query a digest.
+
+
+.. _digest_cache_locking:
+
+Locking
+=======
+
+The Integrity Digest Cache introduces six locks:
+
+- *dig_mutex* (struct digest_cache_mark): protects the digest_cache_mark
+  fields, such as the check and assignment of dig_owner;
+
+- *lock* (struct digest_cache): protects digest_cache structure
+  modifications: concurrent operations on verification data; concurrent
+  addition of digests in the directory digest cache (regular file digest
+  caches are fully populated before they can be obtained by requestors);
+
+- *digest_cache_change_sem* (global): mutually excludes global structure
+  changes (for which a global sequence number is incremented) and reading
+  those global structures;
+
+- *parsers_rwlock* (global): protect registration/deregistration of new
+  parsers, and usage of the parsers for parsing digest lists;
+
+- *request_mutex* (Debugging module, global): serializes the debug
+  commands and the read of the verifier output (except for the
+  DIGEST_CACHE_GET_PUT command, to test concurrent get/put);
+
+- *prefetch_lock* (Debugging module, global): protects the buffer where
+  the prefetch Testing Integrity Provider stores the names of the digest
+  lists read.
+
+
+Workflow
+========
+
+Digest Cache Management module units
+------------------------------------
+
+Acquire digest cache reference
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The Digest Cache Management module is responsible to fulfill the requests
+by the other modules to obtain a digest cache. The Digest Cache Lookup
+module passes a file to verify file descriptor, the Digest Cache
+Modification module passes the digest list or directory inode, and the
+Digest Cache Verification and Result modules pass the digest cache serial.
+
+
+Digest cache by file to verify file descriptor
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+A digest cache can be acquired from the file to verify file descriptor by
+calling digest_cache_get(). digest_cache_get() calls digest_cache_new(),
+which, together with digest_cache_create(), searches the digest list to
+retrieve a suitable digest cache from, using one of the three digest list
+lookup methods discussed in :ref:`digest_cache_lookup_models`.
+
+::
+
+ File name lookup
+
+ Other directory/          Digest list directory/
+ `-- File to verify        |-- Digest list #1
+     (list xattr:          |
+     digest list #2) .....>|-- Digest list #2 - -> File digest cache
+                           `-- Digest list #N
+
+
+ File name lookup with prefetching
+
+ Other directory/      +.> Digest list directory/ - -> Dir digest cache
+ `-- File to verify ...+   (prefetch xattr: 1)
+     (list xattr:          |
+     digest list #2)       |-- Digest list #1 - -> File digest cache
+                           |   (1. file name mismatch)
+                           |-- Digest list #2 - -> File digest cache
+                           |   (2. file name match)
+                           `-- Digest list #N
+
+
+ Directory lookup
+
+ Other directory/      +.> Digest list directory/ - -> Dir digest cache
+ `-- File to verify ...+   |-- Digest list #1
+                           |-- Digest list #2
+                           `-- Digest list #N
+
+
+  - ->  Digest cache reference (dig_owner)
+  ...>  VFS lookup
+
+  list xattr: trusted.digest_cache.list
+  prefetch xattr: trusted.digest_cache.prefetch
+
+The steps executed for each digest list lookup method are:
+
+- *File name lookup*: digest_cache_new() does a VFS lookup of the default
+  path, and digest_cache_create() of the digest list in it if the default
+  path is a directory, by using the digest list file name in the file to
+  verify trusted.digest_cache.list xattr as base name; it is a relatively
+  fast lookup method since which digest list to use in the directory is
+  known;
+
+- *File name lookup with prefetching*: if prefetching is enabled in the
+  digest list directory (trusted.digest_cache.prefetch is equal to 1),
+  digest_cache_new() calls digest_cache_dir_lookup_filename() to find a
+  directory entry matching the digest list file name in the
+  trusted.digest_cache.list xattr of file to verify; this lookup operation
+  can add some latency, especially if the desired digest list is not found
+  immediately;
+
+- *Directory lookup*; if file to verify has no trusted.digest_cache.list
+  xattr with the digest list file name, digest_cache_new() takes the digest
+  cache associated to the directory; in this case the digest lookup will be
+  slow because the code has to iterate in every directory entry to search
+  the digest.
+
+The figure below shows the digest_cache_new() steps for the file and
+directory lookup without prefetching.
+
+::
+
+ File to verify inode                                +--------------+
+ (trusted.digest_cache.list xattr:                   |    System    |
+  digest list file name, or none)                    |Administrator |
+       |                 ^                           +--------------+
+       |                 | Digest cache                     |
+       |                 |                                  v
+ +-----|-----------------|--------+    +--------------------v---------+
+ | new v                 |        |    | sysfs                        |
+ |  +--------------------------+  |    |                              |
+ |  | digest_cache_new         |<------|  Default digest list path    |
+ |  | 1. VFS lookup of         |  |    |                              |
+ |  |    default path          |  |    +------------------------------+
+ |  +--------------------------+  |
+ |       |                 ^      |
+ +-------|-----------------|------+
+         |                 |
+         | Digest list or  |           6. return dig_owner
+         | directory path  +---------------------------------------+
+         |                                                         |
+         v                                                         |
+ +-----------------------------------------------------------------|--+
+ | main                                                            |  |
+ |  +---------------------+                                        |  |
+ |  | digest_cache_create |  2. VFS lookup of digest list          |  |
+ |  +---------------------+                                        |  |
+ |       |                                                         |  |
+ |       v                                                         |  |
+ |  Digest list or directory inode                                 |  |
+ |       |                                                         |  |
+ |       v                                                         |  |
+ |  digest_cache_mark  3. check roles, drop stale dig_owner        |  |
+ |  |-- dig_owner <--------------------------------------+         |  |
+ |  |-- dig_mutex      4B. alloc dig_owner if not set    |         |  |
+ |  `-- ...                                              |         |  |
+ |     |    |                      +-------------------------+     |  |
+ |     |    +--------------------->| digest_cache_alloc_init |     |  |
+ |     |                           +-------------------------+     |  |
+ |     | 4A. get dig_owner if set                                  |  |
+ |     v                                                           |  |
+ |  +------------------------------+                               |  |
+ |  | digest_cache_init_wait_check |-------------------------------+  |
+ |  +------------------------------+                                  |
+ |    5. init/wait for init of dig_owner                              |
+ +--------------------------------------------------------------------+
+
+Initially, digest_cache_new() performs a VFS lookup of the current default
+path. The default path can be changed by the System Administrator. If
+prefetching is not enabled, digest_cache_new() calls digest_cache_create()
+directly.
+
+digest_cache_create() finds the digest list or directory to use by calling
+digest_cache_get_path(). Then, it performs a role check (file to verify or
+digest list) as described in :ref:`digest_cache_init`, with the
+num_requests and dig_owner digest cache mark fields. Afterwards, it
+searches a digest cache reference in the dig_owner field of the digest list
+or directory digest_cache_mark structure.
+
+If digest_cache_create() finds it, it calls digest_cache_init_wait_check()
+to wait for the digest cache initialization (clearing of the
+INIT_IN_PROGRESS flag). Otherwise, it calls digest_cache_alloc_init() to
+allocate a new digest cache and to set it in dig_owner of the digest list
+or directory inode. In this case, it is the job of
+digest_cache_init_wait_check() to clear the INIT_IN_PROGRESS flag at the
+end of the digest cache initialization. Finally the digest cache is
+returned to digest_cache_new() with the reference count incremented.
+
+In the case of prefetching, the digest list lookup is slightly different,
+as depicted in the figure below.
+
+::
+
+                                                   +--------------+
+                                                   |    System    |
+                                                   |Administrator |
+                                                   +--------------+
+                                                          |
+                                                          v
+ +-----------------------------------------+   +-----------------------+
+ | new                                     |   | sysfs                 |
+ |  +----------------------------+         |<--|  Default digest       |
+ |  | digest_cache_new           |---+     |   |  list path            |
+ |  | 1. check prefetch enabled  |<-----+  |   |                       |
+ |  +----------------------------+   |  |  |   +-----------------------+
+ |       |                           |  |  |
+ |       v                           |  |  |
+ |  default path inode               |  |  |
+ |  |-- prefetch xattr:              |  |  |
+ |  |   0 disabled, 1 enabled,       |  |  |
+ |  |   or none                      |  |  |
+ |  `-- digest_cache_mark            |  |  |
+ |      |-- dig_owner                |  |  |
+ |      |-- dig_mutex                |  |  |
+ |      |-- flags                    |  |  |
+ |      `-- ...                      |  |  |
+ |                                   |  |  |
+ +-----------------------------------|--|--+
+                                     |  |
+    default path inode,              |  | 5. return dir entry
+    list xattr (or none)             |  |    digest cache
+                                     |  |    (file name match)
+ +-----------------------------------|--|--+  +------------------------+
+ | dir                               v  |  |  | main                   |
+ |  +------------------------------------+ |  |                        |
+ |  | digest_cache_dir_lookup_filename   | |  | 3. Create digest cache |
+ |  | 2. lookup of digest list file name | |  |    (file name mismatch)|
+ |  |    in directory digest cache       | |  | 4. Create digest cache |
+ |  +------------------------------------+ |  |    (file name match)   |
+ |       |                                 |  |                        |
+ |       v            Directory inode,     |  |                        |
+ |  Dir digest cache  dir entry file name  |  | +--------------------+ |
+ |  |-- Dir entry #1 -------------------------->|digest_cache_create | |
+ |  |                <--------------------------|                    | |
+ |  |-- Dir entry #2   File digest cache   |  | +--------------------+ |
+ |  `-- Dir entry #N                       |  |      |                 |
+ +-----------------------------------------+  |      v                 |
+                                              | digest_cache_mark      |
+                                              | |-- dig_owner          |
+                                              | |-- dig_mutex          |
+                                              | `-- ...                |
+                                              +------------------------+
+
+First, digest_cache_new() calls digest_cache_dir_lookup_filename() to find
+a directory entry matching the digest list file name in the
+trusted.digest_cache.list xattr of file to verify.
+
+digest_cache_dir_lookup_filename() calls digest_cache_create() to obtain a
+directory digest cache for the default path, iterates over each directory
+entry and creates a digest cache for each until there is a match with the
+xattr. Finally, it returns the digest cache of the matching directory entry
+to digest_cache_new().
+
+
+Digest cache by digest list or directory inode
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+The digest cache retrieval method by digest list or directory inode is
+depicted in the figure below.
+
+::
+
+                      +----------------------------+
+                      | main                       |
+  Digest list or      |                            |
+  directory inode     |                            |
+ ------------------------> digest_cache_mark       |
+                      |    |-- dig_owner ---+      |
+                      |    |-- dig_mutex    |      |
+                      |    `-- ...          |      |
+                      |                     |      |
+ <------------------------------------------+      |
+  Digest cache        |                            |
+                      +----------------------------+
+
+The digest cache, if found, is taken from the dig_owner field of the
+digest_cache_mark structure.
+
+
+Digest cache by serial
+^^^^^^^^^^^^^^^^^^^^^^
+
+As already mentioned in :ref:`digest_cache_types_refs`, the Integrity
+Digest cache maintains the association between digest cache serial and the
+digest cache itself with a serial mapping table.
+
+digest_cache_get_from_serial() returns a temporary reference if the digest
+cache exists in the serial mapping table and its reference count didn't go
+to zero.
+
+
+Release digest cache reference
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+In order to release a digest cache reference, it is sufficient to call
+digest_cache_put(), whose workflow is depicted in the figure below.
+
+::
+
+ Digest list inode
+ `-- digest_cache_mark
+   | |-- dig_owner ---> Digest cache
+   | |-- dig_mutex      (storage reference)
+   | `-- ...                         +---------------------------------+
+   |                                 | main                            |
+   | Inode eviction                  |  +--------------------+         |
+   v                             +----->|  digest_cache_put  |         |
+ +-----+                         |   |  +--------------------+         |
+ | VFS |-------------------------+   |    |                            |
+ +-----+                         |   |    | 1. Decrease ref. count     |
+                    Digest cache |   |    v                            |
+                                 |   |  Digest cache                   |
+                                 |   |  |-- ref_count                  |
+                                 |   |  `-- ...                        |
+  +---------------------------+  |   |    | 2. Free digest cache       |
+  |        verif/result       |--+   |    |    (if ref. count == 0)    |
+  +---------------------------+      |    v                            |
+                 Digest cache        |  +--------------------+         |
+               (temporary reference) |  | digest_cache_free  |         |
+                                     |  +--------------------+         |
+                                     |                                 |
+                                     +---------------------------------+
+
+digest_cache_put() can be called internally by the VFS to release a storage
+reference at the time the inode is evicted from memory (which causes the
+digest_cache_mark structure attached to it to be freed too). Or can also be
+called by the verif or result units to release a temporary reference.
+
+digest_cache_put() decreases the digest cache reference count and if it
+became zero, it calls digest_cache_free() to free the digest cache.
+
+
+Changing the default path
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The previously described digest list lookup methods take the current
+default digest list location as a base path (if it is a directory) or as
+the final path (if it is a file) for determining the digest list location.
+
+The current digest list location is set at build-time and can be changed by
+the System Administrator at run-time. The System Administrator provides the
+new digest list location through the Path API, implemented by the sysfs
+unit.
+
+Digest caches created from a different digest list location can be
+recognized with a sequence number added to the digest cache at creation
+time.
+
+Its value is taken from the current value of a global sequence number
+maintained by the main unit and increased every time the System
+Administrator changes the default digest list location.
+
+Then, recognizing if a digest cache was created from the current default
+digest list location can be done as depicted in the figure below.
+
+::
+
+ global seq_num: 0                          |  Default directory change
+                                            |  =======================>
+                                            |  global seq_num: 1
+ Digest list directory #1/                  |
+ |-- Digest list #1                         |  Digest list directory #2/
+ |-- Digest list #2 - -> File digest cache  |  `-- Digest list #1
+ |                      (seq_num: 0)        |
+ `-- Digest list #N         ^    ^          |
+                            :    :          |
+                            :    :          |
+     + - - - - - - - - - - -+    + - - - - -|- - - - - - - - +
+     :                                      |                :
+ Valid digest cache reference               |  Invalid digest cache
+ seq_num: 0 == global seq_num: 0            |  reference
+                                            |  seq_num: 0 != global
+                                            |  seq_num: 1
+
+Since initially the global sequence counter is zero, a created digest cache
+for digest list #2 also gets zero as sequence counter. When the default
+directory changes, the global sequence counter is increased to one.
+
+Thus, when the digest cache sequence number is compared with the global
+sequence number, it becomes clear that the digest cache was not created
+from the current path since the sequence numbers don’t match.
+
+This mechanism will be used to mark a digest cache as reset, and force the
+Integrity User to get a new digest cache based on the new digest list
+location. The same mechanism will be used to mark all the created digest
+caches as reset, to rebuild them after a LSM policy update.
+
+
+Digest Cache Initialization module units
+----------------------------------------
+
+The workflow depends on whether the digest cache to initialize is a file
+digest cache or a directory digest cache. In both cases, the presented
+workflows are executed when the digest cache has the INIT_IN_PROGRESS flag
+set.
+
+The flag is cleared when the workflows are completed, and this allows the
+waiters that called digest_cache_init_wait_check() to obtain a reference of
+the finalized digest cache.
+
+
+File digest cache initialization
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The workflow for initializing a file digest cache is depicted in the figure
+below.
+
+::
+
+ +---------------------------------------+
+ | main                                  |
+ | +-----------------------------------+ |
+ | |    digest_cache_init_wait_check   | |
+ | +----------------------------------^+ |
+ +-----------|------------------------|--+
+             | File digest cache,     |
+             | digest list path       | 8. Return digest cache
+             |                        |    (file digest cache)
+             |                        |
+             |                        |
+ +-----------|------------------------|--+      +-----------+
+ | populate  v                        |  |      | Integrity |
+ | +----------------------------+     |  |      | Providers |
+ | | digest_cache_populate      |     |  |      +-----------+
+ | | 1. Request digest list     |     |  |         ^
+ | |    populate                |     |  |         | 4. Notify read
+ | +----------------------------+     |  |         | (kernel_read_file)
+ |           | 2. Index digest cache  |  |         |
+ |           v    by file descriptor  |  |      +-----------+
+ |  Digest list file descriptor ------|-------->|    VFS    |
+ |           |                        |  |      +-----------+
+ |           | 3. Read digest         |  |
+ |           |    list (work)         |  |
+ |           | 5. Unindex digest      |  |      +-----------+
+ |           |    cache               |  |      | modsig    |
+ |           |------------------------|-------->|           |
+ |           |<-----------------------|---------|           |
+ +-----------|------------------------|--+      |           |
+             |                        |         +-----------+
+             | File digest cache,     |           6. Strip modsig
+             | digest list data       |
+             |                        |
+ +-----------|------------------------|--+
+ | parsers   v 7. Parse digest list   |  |
+ | +--------------------------------+ |  |
+ | | digest_cache_parse_digest_list |-+  |
+ | +--------------------------------+    |
+ +---------------------------------------+
+
+digest_cache_populate() first calls kernel_file_open() to open the looked
+up digest list and obtain a file descriptor. Then, a digest cache is mapped
+to the obtained file descriptor, so that Integrity Providers can pass the
+latter to set their verification data.
+
+digest_cache_populate() then reads the digest list, unmaps the digest
+cache, strips the module appended signature if found, and calls
+digest_cache_parse_digest_list() to add the digests to the new file digest
+cache.
+
+The behavior of digest_cache_parse_digest_list() is illustrated in the
+figure below.
+
+::
+
+ Digest list
+ (file digest cache, digest list data)
+         |
+         | 1. Parse digest list
+         v
+ +---------------------------------------------------------+
+ | parsers                                                 |
+ |  +--------------------------------+   +-------------+   | +--------+
+ |  | digest_cache_parse_digest_list |-->| load_parser |--->>| Parser |
+ |  +--------------------------------+   +-------------+   | | module |
+ |               |          3. Load parser module          | +--------+
+ |               |             (if not found and           |     |
+ |               |             CAP_SYS_MODULE)             |     |
+ |               | 2. Lookup parser                        |     |
+ |               | 5. Retry lookup                         |     |
+ |               v                                         |     |
+ |  +--+   +-----------+   +-----------+   +-----------+   |     |
+ |  |  |-->|Digest list|-->|Digest list|-->|Digest list|<<-------+
+ |  |  |   | parser #1 |   | parser #2 |   | parser #N |   | 4. Register
+ |  +--+   +-----------+   +-----------+   +-----------+   |    parser
+ |                               |                         |
+ |                               | Parser match            |
+ +-------------------------------|-------------------------+
+                                 | File digest cache,
+                                 | digest/algo/type
+                                 v
+ +---------------------------------------------------------+
+ | htable                                                  |
+ |               6. Init hash table and add digest         |
+ |               +------------------------------+          |
+ |               | digest_cache_htable_init/add |          |
+ |               +------------------------------+          |
+ +---------------------------------------------------------+
+
+As anticipated in section :ref:`digest_list_convention`, the digest list
+format is embedded in the digest list file name.
+digest_cache_parse_digest_list() looks up the appropriate parser from the
+digest list format.
+
+If no registered parser matches the digest list format, and the current
+process has the CAP_SYS_MODULE capability, digest_cache_parse_digest_list()
+calls load_parser() to load the kernel module with the same name as the
+format from /lib/modules/<kernel release>/kernel/fs/digest_cache/parsers.
+
+The kernel module registers the parser at initialization time, and
+digest_cache_parse_digest_list() retries the lookup once. If the process
+does not have CAP_SYS_MODULE, the digest cache creation fails with the
+transient error -EAGAIN, so that it can be attempted again by a process
+with enough privileges.
+
+If a suitable parser is found, it extracts the digests from the digest
+list, calls digest_cache_htable_init() to initialize a hash table for each
+digest algorithm and type, and adds the digests by calling
+digest_cache_htable_add().
+
+
+Directory digest cache initialization
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The workflow for initializing a directory digest cache is depicted in the
+figure below.
+
+::
+
+ +-------------------------------------------------+
+ | main                                            |
+ | +---------------------------------------------+ |
+ | |         digest_cache_init_wait_check        | |
+ | +-------------------------------------------^-+ |
+ +-----------|---------------------------------|---+
+             | Dir digest cache,               |
+             | directory path                  | 4. Return dir
+             |                                 |    digest cache
+             | 1. Request                      |
+             | digest_cache_dir_add_entries    |
+ +-----------|---------------------------------|---+  Directory file
+ | dir       v                                 |   |  descriptor
+ | +---------------------------------------------+ |   +--------------+
+ | |         digest_cache_dir_add_entries        |---->| VFS readdir  |
+ | +---------------------------------------------+ |   +--------------+
+ |                                                 |  2. Read dir   |
+ |                                                 |     entries    |
+ |                                                 |                |
+ |  Dir digest cache  <---------------------------------------------+
+ |  |-- Dir entry #1     3. Add dir entries to     |
+ |  |-- Dir entry #2        dir digest cache       |
+ |  `-- Dir entry #N                               |
+ |                                                 |
+ +-------------------------------------------------+
+
+digest_cache_init_wait_check() calls digest_cache_dir_add_entries() to
+populate a new directory digest cache. The latter calls the VFS readdir()
+function to obtain the directory entries and add their name as a linked
+list in the directory digest cache.
+
+
+Registering and deregistering external parsers
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Section :ref:`digest_list_format` mentioned that the Integrity Digest Cache
+may provide built-in support for the tlv format. The Integrity Digest Cache
+also allows external parsers to be registered/deregistered, to maximize its
+compatibility in many scenarios.
+
+A kernel module containing a parser, loaded by load_parser() or manually
+(e.g. with modprobe), registers the parser at initialization time and
+deregisters it when the kernel module is removed, as depicted in the
+figure below.
+
+::
+
+ 1A. Register new parser
+                        +---------------------------------------------+
+                        |                   parsers                   |
+  Digest list           |                                             |
+  parser #N             |  +---------------------------------------+  |
+ ------------------------>>|     digest_cache_register_parser      |  |
+                        |  +---------------------------------------+  |
+                        |                           |                 |
+                        |                           |                 |
+                        |                           v                 |
+                        |  +-+    +-----+    +-------------+          |
+                        |  | |--->| tlv |--->| Digest list |          |
+                        |  | |    |     |    |  parser #N  |<-----+   |
+                        |  +-+    +-----+    +-------------+      |   |
+                        |                                         |   |
+                        |                                         |   |
+  Digest list           |                                         |   |
+  parser #N             |  +-----------------------------------+  |   |
+ ------------------------>>|  digest_cache_unregister_parser   |--+   |
+                        |  +-----------------------------------+      |
+ 1B. Unregister parser  +---------------------------------------------+
+
+
+As mentioned in section :ref:`digest_cache_locking`, registration,
+deregistration and usage of the parsers is protected by the parsers_rwlock.
+The built-in parsers cannot be deregistered.
+
+
+Digest Cache Lookup module unit
+-------------------------------
+
+Querying a digest and obtaining a file digest cache
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+After being populated, the digest caches can be used for digest lookup. The
+workflow is illustrated in the figure below.
+
+::
+
+ +-----------------------------+
+ |       Integrity User        |
+ +-----------------------------+
+    ^                       |  File to verify file descriptor,
+    ^                       |  trusted.digest_cache.list (xattr):
+    | Digest cache serial   |  digest list file name (or none),
+    |                       |  Digest/algo/type
+    | 6. Return digest      |
+    |    cache serial       |  1. Request lookup digest
+    |                       |
+ +--|-----------------------|---+           +--------------------------+
+ |  |         htable        |   |           |          result          |
+ |  |                       |   |           |                          |
+ |  |                       v   |           | 2. Get digest cache from |
+ |  |                       v   | Digest    |    previous result       |
+ | +--------------------------+ | algo/type |  +--------------------+  |
+ | |digest_cache_lookup_digest|--------------->|digest_cache_result_|  |
+ | |                          |<---------------|        get         |  |
+ | +--------------------------+ | Digest    |  +--------------------+  |
+ |              |               | cache     |        |        ^        |
+ |              | Digest cache  |           +--------|--------|--------+
+ |              |               |                    |        |
+ | 4. Lookup digest             |           +--------|--------|--------+
+ |              |               |           |        |  main  |        |
+ |              v               |           |        |        |        |
+ | +--------------------------+ |           | Digest |        | Digest |
+ | |digest_cache_htable_lookup| |           | cache  |        | cache  |
+ | |          (file)          | |           | serial |        |        |
+ | +--------------------------+ |           |        |        |        |
+ |              |               |           |        |        |        |
+ |              |               |           |        v        |        |
+ |              |               |           |  +--------------------+  |
+ | 5. Release   |               |           |  | digest_cache_get_  |  |
+ |    digest    |               |           |  |    from_serial     |  |
+ |    cache     |               |           |  +--------------------+  |
+ |              |               |           | 3. Resolve digest cache  |
+ |              |               |           |    from serial           |
+ |              |               | Digest    |                          |
+ |              |               | cache     |  +--------------------+  |
+ |              +----------------------------->|  digest_cache_put  |  |
+ |                              |           |  +--------------------+  |
+ +------------------------------+           +--------------------------+
+
+When an Integrity User calls digest_cache_lookup_digest() to do a digest
+lookup, the function first calls digest_cache_result_get() to get the
+digest cache to lookup from a previous lookup with a matching digest
+algorithm and type.
+
+If digest_cache_result_get() finds a matching result, it calls
+digest_cache_get_from_serial() to get a temporary digest cache reference
+from the digest cache serial, and uses that to lookup the digest in the
+digest cache hash tables with digest_cache_htable_lookup().
+
+If the digest cache contains the digest, digest_cache_lookup_digest()
+releases the temporary digest cache reference, and returns the digest cache
+serial to the caller.
+
+If digest_cache_result_get() does not find a matching result, the workflow
+is as follows.
+
+::
+
+ +-------------------------------+
+ |            htable             |
+ |                               |
+ | +---------------------------+ |
+ | |digest_cache_lookup_digest | |
+ | +---------------------------+ |
+ |   |                           | trusted.       +--------------------+
+ |   | 1. Sample trusted.        | digest_cache.  |        main        |
+ |   |    digest_cache.list      | list (xattr):  |                    |
+ |   |    xattr generation       | digest list    | 2. Obtain digest   |
+ |   v                           | file name      |    cache           |
+ | +---------------------------+ | (or none)      | +----------------+ |
+ | |_digest_cache_lookup_digest|------------------->|digest_cache_get| |
+ | |                           |<-------------------|                | |
+ | +---------------------------+ | Digest         | +----------------+ |
+ |      |                        | cache          |                    |
+ |      | Digest cache,          |                |                    |
+ |      | Digest/algo/type       |                |                    |
+ |      v                        |                |                    |
+ | +---------------------------+ |                |                    |
+ | | digest_cache_dir_lookup_  | |                |                    |
+ | |       digest (dir)        | |                |                    |
+ | |digest_cache_htable_lookup | |                |                    |
+ | |          (file)           | |                |                    |
+ | +---------------------------+ |                |                    |
+ | 3. Lookup    |                |                | 4. Release         |
+ |    digest    |                | Digest         |    digest cache    |
+ |              |                | cache          | +----------------+ |
+ |              +---------------------------------->|digest_cache_put| |
+ |              |                |                | +----------------+ |
+ |              | 5. Repeat      | Found digest   +--------------------+
+ |              |    lookup if   | cache serial,
+ |              |    digest      | trusted.
+ |              |    cache       | digest_cache.
+ |              |    reset/path  | list xattr     +--------------------+
+ |              |    changed     | generation,    |       result       |
+ |              |                | Digest         |                    |
+ |              |                | algo/type      | +----------------+ |
+ |              +---------------------------------->| digest_cache_  | |
+ |                               |                | |   result_set   | |
+ |                               |                | +----------------+ |
+ |                               |                | 6. Store result    |
+ |                               |                |    if xattr gen    |
+ |                               |                |    not changed     |
+ +-------------------------------+                +--------------------+
+
+digest_cache_lookup_digest() first samples the trusted.digest_cache.list
+generation to detect changes while the query is performed (if there is a
+change, the result is not cached).
+
+Then, digest_cache_lookup_digest() calls _digest_cache_lookup_digest(),
+which acquires a reference of the digest cache to lookup by calling
+digest_cache_get(), performs the lookup either with
+digest_cache_dir_lookup_digest() for directory digest caches, or with
+digest_cache_htable_lookup() for file digest caches. After the lookup,
+it releases the acquired digest cache reference by calling
+digest_cache_put().
+
+_digest_cache_lookup_digest() repeats the lookup if a digest cache was
+reset or the directory digest cache changed since it was retrieved.
+
+Finally, if _digest_cache_lookup_digest() returns a positive digest cache
+serial, digest_cache_lookup_digest() calls digest_cache_result_set() to
+store the result, so that the lookup is faster the next time.
+
+The workflow of digest_cache_dir_lookup_digest(), to search a digest in a
+directory digest cache is the following.
+
+::
+
+    ^                 |
+    ^ Found file      |  Dir digest cache,
+    | digest cache    |  Digest/algo/type
+    |                 |
+    |                 |
+ +--|-----------------|--+                   +-------------------------+
+ |  |       dir       |  |                   |         htable          |
+ |  |                 |  |                   |                         |
+ |  |  1. Lookup      v  | Dir digest cache, |                         |
+ |  |     digest      v  | Digest/algo/type  |                         |
+ | +-------------------+ |                   |  +-------------------+  |
+ | | digest_cache_dir_ |----------------------->| digest_cache_dir_ |  |
+ | |   lookup_digest   |<-----------------------|   htable_lookup   |  |
+ | +-------------------+ | Found file        |  +-------------------+  |
+ |                       | digest cache      |     ^             |     |
+ | 3A. Return found      |                   |     |  File       |     |
+ |     digest cache      |                   |     |  digest     |     |
+ |                       |                   |     |  cache,     |     |
+ | 3B. Slow digest       |                   |     |  Digest/    |     |
+ |     lookup if not     |                   |     |  algo/type  |     |
+ |     all dir entries   |                   |     |             v     |
+ |     indexed           |                   |  +-------------------+  |
+ |                       |                   |  |   digest_cache_   |  |
+ +-----------------------+                   |  |   htable_lookup   |  |
+                                             |  +-------------------+  |
+                                             |  2. Lookup digest in    |
+                                             |     all candidate       |
+                                             |     digest caches       |
+                                             +-------------------------+
+
+First, digest_cache_dir_lookup_digest() attempts to search the digest in
+the directory digest cache itself, by calling
+digest_cache_dir_htable_lookup(). The directory digest cache contains a
+hash table indexing the file digest caches by the first 2 bytes of the
+digests they contain.
+
+Since multiple file digest caches might be found for a given key,
+digest_cache_dir_htable_lookup() calls digest_cache_htable_lookup(), to
+search the digest in them. If the digest is found in the digest cache, the
+workflow terminates, otherwise digest_cache_dir_lookup_digest() proceeds
+with the slow path, if not all the directory entries were indexed.
+
+Digests from the directory entries hash tables are added to the directory
+digest cache hash table concurrently with the lookup. So, if the digest is
+not found in the directory digest cache hash table, it is necessary to
+determine which remaining directory entries digest caches need to be
+searched.
+
+This is accomplished by storing the number of indexed directory entries in
+the directory digest cache, by incrementing it whenever a directory entry
+is indexed, and by copying the resulting number in the directory entry
+itself.
+
+By sampling the number of indexed directory entries in the digest cache
+before the fast lookup, the directory entries to search are the ones not
+indexed yet, and the ones whose number is greater than the sampled one
+(they were indexed during or after the fast lookup).
+
+The slow lookup is depicted in the figure below.
+
+::
+
+    ^                 |
+    ^                 |
+    | File digest     |  Dir digest cache,
+    | cache           |  Digest/algo/type
+    |                 |
+    |                 |
+    |                 |
+ +--|-----------------|--+                    +------------------------+
+ |  |       dir       |  |                    |         htable         |
+ |  |                 |  |  File digest       |                        |
+ |  | 1. Start lookup v  |  cache,            | 8. Lookup digest in    |
+ |  |    digest       v  |  Digest/algo/type  |    each dir entry      |
+ | +-------------------+ |                    | +--------------------+ |
+ | | digest_cache_dir_ |----------------------->|digest_cache_htable_| |
+ | |   lookup_digest   |<-----------------------|       lookup       | |
+ | +-------------------+ |                    | +--------------------+ |
+ |      |                |  File digest       |                        |
+ |      |                |  cache             | 9. Return digest       |
+ |      | 2. Lookup      |                    |    cache if digest     |
+ |      |    digest in   |                    |    found               |
+ |      |    dir entries |                    |                        |
+ |      |                |                    |                        |
+ |      |                |       File digest  |                        |
+ |      v                |       cache        | +--------------------+ |
+ | Dir digest cache      |                    | | digest_cache_dir_  | |
+ | |-- Dir entry #1 ----------+---------------->|     htable_add     | |
+ | |                <------+  |               | +--------------------+ |
+ | |-- Dir entry #2      | |  |               |                        |
+ | `-- Dir entry #N      | |  |               | 6. Index file digest   |
+ |                       | |  |               |    cache digests in    |
+ |                       | |  |               |    the dir htable      |
+ | 5. Pin digest cache   | |  |               |    (if step 5)         |
+ |    (if not pinned)    | |  |               |                        |
+ |                       | |  |               +------------------------+
+ | 7. Increase num       | |  |
+ |    indexed dir        | |  |               +------------------------+
+ |    entries and        | |  |               |          main          |
+ |    store in dir       | |  |               |                        |
+ |    entry (if step 5)  | |  |               | 3. Create digest       |
+ |                       | |  |  Directory    |    cache for dir       |
+ +-----------------------+ |  |  path, dir    |    entry (if not       |
+                           |  |  entry file   |    pinned)             |
+                           |  |  name         |                        |
+                           |  |               | +--------------------+ |
+                           |  +---------------->|digest_cache_create | |
+                           +--------------------|                    | |
+                                              | +--------------------+ |
+                                 File digest  |                        |
+                                 cache        | 4. Return digest       |
+                                              |    cache (if not       |
+                                              |    pinned)             |
+                                              |                        |
+                                              +------------------------+
+
+As mentioned, digest_cache_dir_lookup_digest() iterates on the directory
+entries not indexed yet, or indexed after the number read at the beginning
+of the lookup.
+
+If the file digest cache is not pinned with a directory reference in the
+directory entry, digest_cache_dir_lookup_digest() calls
+digest_cache_dir_entry_create() (not shown for simplicity in the picture),
+which calls digest_cache_create() to obtain a digest cache for that
+directory entry.
+
+Then, digest_cache_dir_entry_create() adds the digests in the new file
+digest cache to the directory digest cache hash table, increases the
+number of processed directory entries in the directory digest cache, and
+set that number in the directory entry with the newly pinned digest cache.
+
+Finally, digest_cache_dir_lookup_digest() performs the lookup in the
+directory entry digest cache (newly pinned or not), and returns the digest
+cache to the caller if the queried digest is found in it.
+
+
+Digest Cache Verification module unit
+-------------------------------------
+
+Setting verification data
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The figure below shows more in detail the process of setting verification
+data introduced in section :ref:`verif_data_set`.
+
+::
+
+                                   +-----------------------------------+
+                                   |             populate              |
+                                   |                                   |
+                                   | 3. Get digest cache               |
+                                   |    indexed by file                |
+                                   |    descriptor                     |
+                                   +-----------------------------------+
+                                           |
+                                           |
+                                   +-------|---------------------------+
+                                   |       |       verif               |
+                                   |       |                           |
+                      Digest list  |       | File digest cache         |
+                      file         |       |                           |
+ +------------------+ descriptor,  |       | 4. Set verification       |
+ |    Integrity     | Verification |       |    data                   |
+ |     Provider     | data (ID #N) |       v                           |
+ |                  |              | +------------------------+        |
+ |  2. Measure/     |-------------->>| digest_cache_verif_set |------+ |
+ |     appraise     |              | +------------------------+      | |
+ |                  |              |                                 | |
+ |                  |              |                                 | |
+ +------------------+              | File digest cache               | |
+          ^                        | |-- Verification data (ID #1)   | |
+          ^ Digest list file       | `-- Verification data (ID #N) <-+ |
+          | descriptor,            |                                   |
+          | Digest list content    |                                   |
+          |                        +-----------------------------------+
+          | 1. Evaluate kernel
+          |    post read
+          |
+          |
+          |
+ +--------------------+
+ | LSM infrastructure |
+ +--------------------+
+
+The LSM infrastructure sends the digest list content read from the kernel
+to the Integrity Provider. The latter evaluates the digest list
+(measurement and/or appraisal) and then calls digest_cache_verif_set() with
+the digest list file descriptor.
+
+digest_cache_verif_set() retrieves the file digest cache indexed by file
+descriptor by the populate unit, and adds the requested verification data
+to that digest cache.
+
+Getting verification data
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The figure below shows the workflow for getting the verification data.
+
+::
+
+ +--------------------------+
+ |      Integrity User      |
+ +--------------------------+
+      ^                 |
+      ^ Verification    | Verif ID #N,
+      | data (ID #N)    | Digest cache serial
+      |                 |
+      |                 |
+      | 4. Return       |
+      |    verification |
+      |    data         |
+      |                 |
+ +---------------------------------------------------------------------+
+ |    |                 v         verif                                |
+ |    |                 v      2. Read verification data               |
+ | +------------------------+                                          |
+ | |digest_cache_verif_read |---------------------------------------+  |
+ | +------------------------+                                       |  |
+ |    |           ^           |                                     |  |
+ |    |           |           |     File digest cache               |  |
+ |    |           |           |     |-- Verification data (ID #1)   |  |
+ |    |           |           |     `-- Verification data (ID #N) <-+  |
+ |    |           |           |                                        |
+ +----|-----------|-----------|----------------------------------------+
+      |           |           |
+      | Digest    | File      | File digest
+      | cache     | digest    | cache
+      | serial    | cache     |
+      |           |           |
+ +---------------------------------------------------------------------+
+ |    |           |           |   main                                |
+ |    |           |           |                                        |
+ |    v           |           | 3. Release digest                      |
+ | +-------------------+      |    cache                               |
+ | | digest_cache_get_ |      |                                        |
+ | |    from_serial    |      |                                        |
+ | +-------------------+      v                                        |
+ |                          +------------------+                       |
+ | 1. Get digest cache      | digest_cache_put |                       |
+ |    from serial           +------------------+                       |
+ |                                                                     |
+ +---------------------------------------------------------------------+
+
+The Integrity User calls digest_cache_verif_read() to read verification
+data from the passed digest cache serial.
+
+digest_cache_verif_read() first obtains a temporary digest cache reference
+from the serial, searches the verification data with the passed verifier
+ID, releases the temporary reference, and returns the verification data to
+the caller.
+
+
+Digest Cache Modification module unit
+-------------------------------------
+
+Marking a digest cache as reset
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The reset unit is responsible to mark a digest cache as reset depending on
+the events reported by the VFS with fsnotify to the marked inodes, as
+depicted in the figure below.
+
+::
+
+ +--------------------+
+ |  Other Components  |
+ +--------------------+
+          |
+          | Digest list or directory inode
+          v 1A. Write/truncate/unlink/rename/dir entry change
+          v
+ +--------------------+
+ |        VFS         |
+ +--------------------+
+          |       |  1B. Free inode
+          |       +-------------------------------------+
+          |                                             |
+ +--------|---------------------------------------------|--------------+
+ |        v                       reset                 |              |
+ |        v                                             |              |
+ | +----------------------+   3. Set RESET bit          v              |
+ | | digest_cache_handle_ |                             v              |
+ | |     inode_event      |-------------------> Digest cache [RESET]   |
+ | +----------------------+                                            |
+ |     |              ^                                                |
+ |     |              |                                                |
+ +-----|--------------|------------------------------------------------+
+       | Digest list  | Digest cache
+       | or directory |
+       | inode        |
+       |              |
+ +-----|--------------|------------------------------------------------+
+ |     |              |           main                                 |
+ |     v              |   2. Retrieve storage reference                |
+ |                                                                     |
+ +---------------------------------------------------------------------+
+
+Resetting a digest cache can occur due to the following causes:
+
+- Write/truncate/unlink/rename/dir entry change: these operations affect
+  the digests in the file and directory digest caches;
+
+- Free inode: this operation causes the digest cache to be detached from
+  the evicted inode and to stop receiving notifications about underlying
+  file/directory content changes.
+
+When one of those events occur, the digest cache is marked as reset and it
+is not suitable anymore for digest lookup.
+
+
+Updating prefetching preferences
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The reset unit also processes changes in the prefetching preferences in the
+default digest list directory, as depicted in the figure below.
+
+::
+
+ +--------------------+
+ |  Other Components  |
+ +--------------------+
+          |
+          | Directory inode
+          v 1. Set/remove xattr (trusted.digest_cache.prefetch)
+          v
+ +--------------------+
+ |        VFS         |
+ +--------------------+
+          |
+ +--------|------------------------------------------------------------+
+ |        v                       reset                                |
+ |        v                                                            |
+ | +----------------------+                                            |
+ | | digest_cache_handle_ |   2. Update inode mark flags               |
+ | |     inode_event      |                                            |
+ | +----------------------+                                            |
+ +---------------------------------------------------------------------+
+
+If the trusted.digest_cache.prefetch is set/removed,
+digest_cache_handle_inode_event() clears the DIG_PREFETCH_CHECKED and
+DIG_PREFETCH_ENABLED flags in the digest cache mark of the default
+directory inode.
+
+Currently, due to the coarse granularity of fsnotify events, changing
+the xattr is considered as a attribute change, which also causes the
+directory digest cache to be reset.
+
+
+Updating file to verify digest list link
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Finally, the reset unit processes trusted.digest_cache.list xattr changes
+that could affect the link between file to verify and the digest list. It
+is done as depicted in the figure below.
+
+::
+
+ +--------------------+
+ |  Other Components  |
+ +--------------------+
+          |
+          | File to verify inode
+          v 1. Set/remove xattr (trusted.digest_cache.list)
+          v
+ +--------------------+
+ |        VFS         |
+ +--------------------+
+          |
+ +--------|------------------------------------------------------------+
+ |        v                       reset                                |
+ |        v                                                            |
+ | +----------------------+                                            |
+ | | digest_cache_handle_ |                                            |
+ | |     inode_event      |                                            |
+ | +----------------------+                                            |
+ |        |                                                            |
+ +--------|------------------------------------------------------------+
+          | File to verify inode    2. Clear all cached results
+          |                            and bump xattr generation
+          |
+ +--------|------------------------------------------------------------+
+ |        |                      result                                |
+ |        v                                                            |
+ | +----------------------+                                            |
+ | | digest_cache_result_ |                                            |
+ | |       changed        |                                            |
+ | +----------------------+                                            |
+ +---------------------------------------------------------------------+
+
+When trusted.digest_cache.list changes (now still together with other file
+attribute changes), digest_cache_handle_inode_event() clears the cached
+results, obtained with the previous digest list link.
+
+
+Bumping the global sequence number
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Another way to mark a digest cache as reset is to bump the global sequence
+number after the current value has been assigned to the digest cache at
+creation time. This can happen in two cases, as depicted in the figure
+below.
+
+::
+
+ +---------------+      +-----------------+         +------------------+
+ |    System     |      | sysfs           |         | main             |
+ | Administrator |---->>| Default digest  |-------->| global seq_num   |
+ +---------------+      | list path       |         |        ^         |
+                        +-----------------+         +--------|---------+
+                                                             |
+                        1A. Bump on default path change      |
+                                                             |
+                      +--------------------------------------|---------+
+                      | reset                                |         |
+                      |   1B. Bump on global reset           |         |
+ +----------------+   |                                      |         |
+ |                |   |   +------------------------+         |         |
+ | Integrity User |----->>| digest_cache_reset_all |---------+         |
+ |                |   |   +------------------------+                   |
+ +----------------+   |                                                |
+                      +------------------------------------------------+
+
+The global sequence number is bumped on default digest list path change by
+the System Administrator, or by explicit request of an Integrity User, to
+be able to revalidate all the digest caches by calling
+digest_cache_reset_all().
+
+
+Handling a digest cache reset
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Whenever a digest cache is found reset by the main unit,
+digest_cache_create() releases the old dig_owner in the digest cache mark
+of the digest list or directory inode.
+
+The htable unit never returns as a positive lookup result a reset digest
+cache. _digest_cache_lookup_digest() retries the lookup if the returned
+digest cache is reset (since the old dig_owner is replaced). Also,
+digest_cache_dir_lookup_digest() resets the directory digest cache if a
+directory entry digest cache is found reset (to cover the inode eviction
+case, where it is not done).
+
+The Integrity Users notice a reset with the result unit.
+
+
+Querying for digest cache reset
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The figure below shows how the result unit queries for a digest cache reset
+by calling digest_cache_check_reset().
+
+::
+
+                                                    +------------------+
+                                                    | main             |
+                                                    | global seq_num   |
+                                                    +------------------+
+                                                              |
+                                                              |
+                      +---------------------------------------|--------+
+                      | reset                                 |        |
+                      |             +-------------------------+        |
+ +--------+           |             |              2. Check digest     |
+ | result | Digest    |             |                 cache seq_num    |
+ |        | cache,    |             v                 equal to global  |
+ |        | check_path| +------------------------+    seq_num, mark as |
+ |        |------------>|digest_cache_check_reset|    reset if not     |
+ |        |<------------|                        |                     |
+ |        |           | +------------------------+                     |
+ |        | True/false|         ^                                      |
+ +--------+           |         | 1. Check digest cache                |
+                      |         |    marked as reset                   |
+                      | Digest cache [RESET] <- - - - - - - - - - -+   |
+                      | |-- path_str --------+                     :   |
+                      | `-- seq_num          |                     :   |
+                      |                      v                     :   |
+                      |             Digest list or directory inode :   |
+                      |             digest_cache_mark              :   |
+                      |             |-- dig_owner - - - - - - - - -+   |
+                      |             `-- ...                            |
+                      |                                                |
+                      | 3. Look up digest list inode by path_str,      |
+                      |    check digest cache equal to dig_owner,      |
+                      |    mark as reset if not (optional)             |
+                      |                                                |
+                      +------------------------------------------------+
+
+digest_cache_check_reset() performs three checks to report to the result
+unit if a digest cache has been reset:
+
+1. Check if the digest cache has been marked as reset due to modification
+   of the digest list or digest list directory;
+
+2. Check if the digest cache sequence number, taken from the global
+   sequence number when the digest cache was created, is equal to the
+   current value of the global sequence number; if not the default path
+   changed, or all digest caches were reset since the digest cache creation
+   and thus the digest cache is marked as reset;
+
+3. Optionally resolve the digest cache path string with the VFS to the
+   digest list or directory inode, and compare the dig_owner field in the
+   digest_cache_mark structure with the digest cache; the check is optional
+   because the VFS lookup is a computationally expensive operation; if the
+   resolved inode and the digest list or directory inode mismatch, the
+   digest cache is marked as reset.
+
+
+Digest Cache Result unit
+------------------------
+
+Getting and setting result
+~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The goal of the result unit is to cache the results of the queries made for
+a given file to verify, and spare the computation needed to find the same
+digest cache during the next queries. Each result includes the digest
+algorithm and type of the query, and the serial of the found digest cache
+on positive lookup.
+
+The workflow to get and set a result is depicted in the figure below.
+
+::
+
+ +-----------------+            +--------------------------------------+
+ |     htable      | 1A. Get    |                result                |
+ |                 |     result |                    2. Check digest   |
+ | +-------------+ | Digest     |                       cache reset    |
+ | |             | | algo/type  |                                      |
+ | |             | |            | +-------------+    +-------------+   |
+ | |             |--------------->|digest_cache_|--->|digest_cache_|-+ |
+ | |             |<---------------| result_get  |<-+ |result_check | | |
+ | |             | |            | +-------------+  | +-------------+ | |
+ | |             | | Digest     |                  |        |        | |
+ | |             | | cache      |                  |        |        | |
+ | |             | | (from      |                  |        |        | |
+ | |             | | serial,    |                  |        v        | |
+ | |             | | released   |                  | +-------------+ | |
+ | |digest_cache_| | by htable) |                  | |digest_cache_| | |
+ | |lookup_digest| |            |                  | | result_del  | | |
+ | |             | | Digest     |                  | +-------------+ | |
+ | |             | | algo/type, |                  |        |        | |
+ | |             | |            | +-------------+  |        |        | |
+ | |             |--------------->|digest_cache_|  |        |        | |
+ | |             | | digest     | | result_set  |  |        |        | |
+ | |             | | cache      | +-------------+  |        |        | |
+ | |             | | serial,    |       |          |        |        | |
+ | |             | | xattr gen  |       |          |        |        | |
+ | |             | |            |       v          |        |        | |
+ | |             | | 1B. Set    | Lookup results --+        |        | |
+ | |             | |     result | |-- algo, type, serial <--+        | |
+ | +-------------+ |            | `-- ...                            | |
+ |                 |            |                                    | |
+ +-----------------+            | 3. Delete result (if digest        | |
+                                |    cache reset)                    | |
+                                +------------------------------------|-+
+                                                                     |
+                                +------------------------------------|-+
+                                |                reset               | |
+                                |                    +-------------+ | |
+                                |                    |digest_cache_| | |
+                                |                    | check_reset |<+ |
+                                |                    +-------------+   |
+                                +--------------------------------------+
+
+digest_cache_lookup_digest() attempts to find an already stored result with
+matching digest algorithm and type. If such result exists,
+digest_cache_result_get() invokes digest_cache_result_check(), to check if
+the result can be used.
+
+digest_cache_result_check() acquires a temporary digest cache reference
+from the digest cache serial in the result with
+digest_cache_get_from_serial(), and calls digest_cache_check_reset() to
+check if the digest cache is reset. If it is, digest_cache_result_check()
+releases the temporary reference and deletes the result, otherwise it
+returns the temporary reference to digest_cache_lookup_digest().
+
+After performing a successful query, digest_cache_lookup_digest() calls
+digest_cache_result_set() to store a new result. It also passes the xattr
+generation taken before executing the query, so that the result is not
+stored if it does not match with the current generation taken from the
+digest cache mark of the file to verify inode.
+
+
+Handling file to verify attribute changes
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+When a file to verify attribute changes (possibly the
+trusted.digest_cache.list xattr, affecting the link with the digest list),
+digest_cache_handle_inode_event() from the reset unit calls
+digest_cache_result_changed() to delete all the current results, as
+depicted in the figure below.
+
+::
+
+ +---------------------------------------------------------------------+
+ | result                                                              |
+ |                                         +----------------------+    |
+ |                                         | digest_cache_result_ |<-+ |
+ |                                         |       changed        |  | |
+ |                                         +----------------------+  | |
+ |                                                    |              | |
+ | Lookup results <-----------------------------------+              | |
+ | |-- algo, type, serial                                            | |
+ | `-- ...                    2. Delete all results and              | |
+ |                               increment xattr generation          | |
+ +-------------------------------------------------------------------|-+
+                                                                     |
+ +-------------------------------------------------------------------|-+
+ | reset                                                             | |
+ |                                         +----------------------+  | |
+ | 1. Handle file to verify                | digest_cache_handle_ |--+ |
+ |    attrib change                        |     inode_event      |    |
+ |                                         +----------------------+    |
+ +---------------------------------------------------------------------+
+
+
+Lookup result revalidation
+~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The Result unit allows the Integrity User to revalidate a previously
+obtained result, by calling digest_cache_lookup_revalidate(), whose
+workflow is depicted as follows.
+
+::
+
+ +------------------+
+ |  Integrity User  |
+ +------------------+
+     ^           |  Digest algo, digest type, digest cache serial,
+     ^ Revalidate|  check_path
+     | yes/no    |
+     |           |  1. Revalidate result
+     |           |
+ +---|-----------v-----------------------------------------------------+
+ |   |           v   result                    2. Get digest cache     |
+ | +--------------------+   Digest algo/type   +----------------+      |
+ | |digest_cache_lookup_|--------------------->| digest_cache_  |      |
+ | |     revalidate     |<---------------------|   result_get   |      |
+ | +--------------------+   Digest cache       +----------------+      |
+ |                          (from serial,         ^     |      ^       |
+ | 4. Compare returned      released by result)   |     |      |       |
+ |    with passed serial                          |     |      |       |
+ |    (revalidate on                              |     |      |       |
+ |    mismatch)             Lookup results -------+     |      |       |
+ |                          |-- algo, type, serial      |      |       |
+ |                          `-- ...                     |      |       |
+ |                                        Digest cache, |      | Reset |
+ |                                        check_path    |      | yes/no|
+ +------------------------------------------------------|------|-------+
+                                                        |      |
+                                        +---------------|------|-------+
+                                        | reset         |      |       |
+                                        | 3. Check      |      |       |
+                                        |    digest     |      |       |
+                                        |    cache      |      |       |
+                                        |    reset      |      |       |
+                                        |               v      |       |
+                                        |      +----------------+      |
+                                        |      | digest_cache_  |      |
+                                        |      |  check_reset   |      |
+                                        |      +----------------+      |
+                                        +------------------------------+
+
+digest_cache_lookup_revalidate() takes as argument the query parameters
+(digest type and algorithm), and the digest cache serial returned by
+digest_cache_lookup_digest(). It first calls digest_cache_result_get(), to
+obtain an existing result with the matching criteria.
+digest_cache_result_get() checks if the digest cache is reset.
+
+Finally, if a result is found, digest_cache_lookup_revalidate() compares
+the serial of the returned digest cache with the one passed as argument.
+Revalidation is required if either no digest cache was returned or the
+serials don't match.
+
+digest_cache_lookup_revalidate() also accepts the check_path argument,
+which adds in addition to the steps above the check of whether the digest
+cache is still attached to its path.
+
+
+Digest Cache Debugging module unit
+----------------------------------
+
+The debug unit, which implements the Digest Cache Debugging module, acts as
+an interface between the Tester and the Integrity Digest Cache, and let the
+Tester communicate with the other units via the implemented commands. The
+debug unit workflow is depicted in the figure below.
+
+::
+
+ +----------+
+ |  Tester  |
+ +----------+
+    ^                   |
+    ^ Command result    | Test commands
+    |                   |
+    | 7. Return and     | 2. Send test command
+    |    check result   |
+ +--|-------------------|--+    +--------------------------------------+
+ |  |  debug            |  |    | Other units                          |
+ |  |                   |  |    |                                      |
+ |  |                   v  |    | 4. Invoke units                      |
+ |  |                   v  |    |                                      |
+ | +---------------------+ |    | +----------------------------------+ |
+ | | digest_cache_debug_ |------->|digest_cache_get                  | |
+ | |        store        |<-------|digest_cache_lookup_digest_noretry| |
+ | +---------------------+ |    | |digest_cache_put                  | |
+ |                  |      |    | |digest_cache_lookup_digest        | |
+ | 3. Parse test    |      |    | |digest_cache_lookup_revalidate    | |
+ |    command       |      |    | +----------------------------------+ |
+ |                  |      |    |                                      |
+ | 6. Store state   |      |    |                                      |
+ |                  |      |    |                                      |
+ |                  v      |    |                                      |
+ | State                   |    |                                      |
+ | |-- Digest cache        |    |                                      |
+ | |-- Last query params   |    |                                      |
+ | |   and result          |    |                                      |
+ | |-- Enabled Integrity   |    |                                      |
+ | |   Providers           |    |                                      |
+ | |-- Verifier data to    |    |                                      |
+ | |   print               |    |                                      |
+ | `-- Prefetch data       |    |                                      |
+ |        ^                |    |                                      |
+ | +--------------+        |    |                                      |
+ | |  Integrity   |        |    |                                      |
+ | |  Providers   |        |    | +----------------------------------+ |
+ | |  (filename,  |-------------->|      digest_cache_verif_set      | |
+ | |   number,    |        |    | +----------------------------------+ |
+ | |  prefetch)   |        |    | 5. Supply verification data          |
+ | +--------------+        |    |                                      |
+ |                         |    +--------------------------------------+
+ | 1. Attach to            |
+ |    security_kernel_     |
+ |    post_read_file       |
+ +-------------------------+
+
+First, the debug unit attaches a hook to security_kernel_post_read_file
+with a kprobe (the LSM infrastructure does not allow plugging in external
+modules), to be able to act as Integrity Provider and supply verification
+data for the newly created digest caches. The kprobe depends on
+CONFIG_HAVE_REGS_AND_STACK_ACCESS_API. The debug unit itself implements
+three Integrity Providers called filename, number and prefetch, which are
+enabled at discretion of the Tester.
+
+The filename and number providers write respectively the digest list file
+name and the numerical file name suffix as verification data to the new
+digest caches. The prefetch provider writes the digest list file name of
+all digest caches created during the test in an internal buffer (prefetch
+data), so that the debug unit can report later in which order the digest
+lists were read. As mentioned in section :ref:`digest_cache_locking`,
+writing/reading the prefetch data is protected with the prefetch_lock spin
+lock.
+
+Then, a Tester sends a test command among the ones listed in section
+:ref:`debug_api` to the debug unit via a write to the exposed debug
+interface. The write method is implemented by digest_cache_debug_store().
+The latter parses the test command and determines the operation to do and
+possibly invokes one of the functions implemented by the other units.
+
+Finally, digest_cache_debug_store() stores the obtained data as the state,
+and returns the test command result to the Tester, which evaluates it.
+
+In order to read the debug verification data from the digest cache stored
+in the state (when a looked up digest is found) or the prefetch data, the
+Tester executes the workflow depicted in the figure below.
+
+::
+
+ +----------+
+ |  Tester  |
+ +----------+
+    ^                   |
+    ^ Verification/     | 1. Request verifier output
+    | prefetch data     |
+    | 4. Return         |
+    |    verifier       |
+    |    output         |
+ +--|-------------------|--+    +--------------------------------------+
+ |  |  debug            |  |    | Other units                          |
+ |  |  2. Handle        |  |    |                                      |
+ |  |     request       v  |    | +-------------------------+          |
+ |  |                   v  | +--->| digest_cache_verif_read |          |
+ | +---------------------+ | |  | +-------------------------+          |
+ | | digest_cache_debug_ |---+  | 3A. Obtain verification              |
+ | |        show         | |    |     data                             |
+ | +---------------------+ |    +--------------------------------------+
+ |                  ^      |
+ |                  |      |
+ | 3B. Read         |      |
+ |     prefetch     |      |
+ |     data         |      |
+ |                  |      |
+ | State                   |
+ | |-- Digest cache        |
+ | |-- Last query params   |
+ | |   and result          |
+ | |-- Enabled Integrity   |
+ | |   Providers           |
+ | |-- Prefetch data       |
+ | `-- Verifier data to    |
+ |     print               |
+ |                         |
+ +-------------------------+
+
+The Tester performs a read in the debug interface, implemented by
+digest_cache_debug_show(). The verification data or prefetch data to read
+is selected with the DIGEST_CACHE_SET_VERIF command before the read.
+
+digest_cache_debug_show() reads the verification data by calling
+digest_cache_verif_read() or prefetch data and returns them to the Tester,
+which evaluates them depending on the previous test command executed.
diff --git a/Documentation/filesystems/digest_cache/performance.rst b/Documentation/filesystems/digest_cache/performance.rst
new file mode 100644
index 000000000000..e8eeecb14e20
--- /dev/null
+++ b/Documentation/filesystems/digest_cache/performance.rst
@@ -0,0 +1,341 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+===========
+Performance
+===========
+
+System specification
+====================
+
+The tests have been performed on a Fedora 45 virtual machine with 4 cores
+(AMD EPYC-Rome, no hyperthreading), 16 GB of RAM, no TPM/TPM passthrough/
+emulated. The QEMU process has been pinned to 4 real CPU cores isolated
+from the host and its priority was set to -20. The emulated TPM also runs
+in an isolated CPU core, together with the QEMU threads.
+
+
+Benchmark methodology
+=====================
+
+The Integrity Digest Cache has been tested with an ad-hoc benchmark tool
+that creates 20000 files with a random size up to 100 bytes and randomly
+adds their digest to one of 303 digest lists. The number of digest lists
+has been derived from the ratio (66) digests/packages (124174/1883) found
+in a testing virtual machine (hence, 20000/66 = 303). IMA signatures have
+been done both with RSA-4096 and ECDSA NIST P-384.
+
+The benchmark tool then creates a list of 20000 files to be accessed,
+randomly chosen (there can be duplicates). This is necessary to make the
+results reproducible across reboots (by always replaying the same
+operations). The benchmark reads (sequentially and in parallel) the files
+from the list 2 times, flushing the kernel caches before each read.
+
+Each test has been performed 3 times, and the average value is taken.
+
+
+IMA policies
+============
+
+The following IMA policies were used for the benchmark.
+
+
+IMA measurement policy: no cache
+
+::
+
+ measure func=FILE_CHECK fowner=2001 pcr=12
+
+
+IMA measurement policy: cache
+
+::
+
+ measure func=DIGEST_LIST_CHECK
+ measure func=FILE_CHECK fowner=2001 digest_cache=data pcr=12
+
+
+IMA appraisal policy: no cache
+
+::
+
+ appraise func=FILE_CHECK fowner=2001
+
+
+IMA appraisal policy: cache
+
+::
+
+ appraise func=DIGEST_LIST_CHECK
+ appraise func=FILE_CHECK fowner=2001 digest_cache=data
+
+
+IMA measurement results
+=======================
+
+Sequential
+----------
+
+This test was performed reading files sequentially, and waiting for the
+current read to terminate before beginning a new one.
+
+::
+
+                      +-------+------------------------+------------------+
+                      | meas. | time no/p/vTPM (sec.)  | IMA + cache (KiB)|
+ +--------------------+-------+------------------------+------------------+
+ | no cache           | 12233 | 20.98 / 97.49 / 35.37  | 7080.8 + 0       |
+ +--------------------+-------+------------------------+------------------+
+ | cache, no prefetch |   304 | 21.31 / 23.63 / 21.71  | 2296.7 + 3286.2  |
+ +--------------------+-------+------------------------+------------------+
+ | cache, prefetch    |   304 | 21.35 / 23.46 / 21.71  | 2296.7 + 4058.7  |
+ +--------------------+-------+------------------------+------------------+
+
+The table shows that 12233 measurements (boot_aggregate + files) have been
+made without the digest cache, and 304 with the digest cache
+(boot_aggregate + digest lists).
+
+The Integrity Digest Cache has 1.6% and 1.8% measurement overhead in terms
+of pure performance (without and with prefetching), compared to IMA alone.
+
+With a physical TPM, the advantage of doing fewer PCR extends translates
+into a 75.8% and 75.9% performance gain in favor of the Integrity Digest
+Cache.
+
+With an emulated TPM, the performance gain is reduced to 38.6% without and
+with prefetching, due to the less time needed for the PCR extend. The
+prefetching mechanism does not add a noticeable overhead.
+
+In terms of memory allocation, IMA with the Integrity Digest Cache saves
+respectively 21.2% and 10.2% compared to IMA alone. The saving decreases
+to 19% and 7.8% if using a kernel without the Integrity Digest Cache
+enabled (because even if not used, it stores the found digest cache serial
+and the mask of PCRs for the new-style measurement list).
+
+The memory usage by IMA alone can be seen in the following table.
+
+::
+
+ +--------------------------------------+-------+--------+----------+
+ | Object (allocation)                  |  Size |  Count |      KiB |
+ +--------------------------------------+-------+--------+----------+
+ | PCR bank digests (kmalloc-192)       |   192 |  12233 |   2293.7 |
+ | ima_iint_cache (kmem cache)          |   112 |  12232 |   1337.9 |
+ | template field data (kmalloc)        |   ~48 |  24466 |   1146.8 |
+ | ima_queue_entry (kmalloc-64)         |    64 |  12233 |    764.6 |
+ | ima_template_entry (kmalloc-64)      |    64 |  12233 |    764.6 |
+ | file digest (kmalloc-64)             |    64 |  12232 |    764.5 |
+ | hash table, policy, other            |       |        |      8.8 |
+ +--------------------------------------+-------+--------+----------+
+ | Total                                |       |        |   7080.8 |
+ +--------------------------------------+-------+--------+----------+
+
+The count refers to 12233 measurements and 12232 files (1 measurement is
+for the boot aggregate).
+
+The memory usage by IMA with the Integrity Digest cache can be seen in the
+following table.
+
+::
+
+ +--------------------------------------+-------+--------+----------+
+ | Object (allocation)                  |  Size |  Count |      KiB |
+ +--------------------------------------+-------+--------+----------+
+ | ima_iint_cache (kmem cache)          |   112 |  12535 |   1371.0 |
+ | file digest (kmalloc-64)             |    64 |  12535 |    783.4 |
+ | PCR bank digests (kmalloc-192)       |   192 |    304 |     57.0 |
+ | template field data (kmalloc)        |   ~64 |    608 |     38.0 |
+ | ima_queue_entry (kmalloc-64)         |    64 |    304 |     19.0 |
+ | ima_template_entry (kmalloc-64)      |    64 |    304 |     19.0 |
+ | hash table, policy, other            |       |        |      9.3 |
+ +--------------------------------------+-------+--------+----------+
+ | Total                                |       |        |   2296.7 |
+ +--------------------------------------+-------+--------+----------+
+
+In this case the memory occupation is less due to having less measurements
+(304 instead of 12233), while the memory usage for the inode integrity
+metadata remains almost the same (plus the digest lists). The mismatch of
+the template field data size can be justified with the longer path of the
+digest lists compared to the path of the files to verify.
+
+The memory usage of the Integrity Digest Cache without prefetching can be
+seen in the following table.
+
+::
+
+ +--------------------------------------+-------+--------+----------+
+ | Object (allocation)                  |  Size |  Count |      KiB |
+ +--------------------------------------+-------+--------+----------+
+ | digest_cache_mark (kmem cache)       |   128 |  12536 |   1567.0 |
+ | digest_cache_entry (kmalloc-64)      |    64 |  20000 |   1250.0 |
+ | digest_cache_result (kmalloc-32)     |    32 |  12232 |    382.3 |
+ | digest_cache (kmalloc-128)           |   128 |    306 |     38.2 |
+ | digest_cache_verif (kmalloc-64)      |    64 |    303 |     18.9 |
+ | digest_cache_htable (kmalloc-64)     |    64 |    303 |     18.9 |
+ | hash table slots (kmalloc)           |   ~29 |    303 |      8.5 |
+ | verification data (kmalloc-8)        |     8 |    303 |      2.4 |
+ +--------------------------------------+-------+--------+----------+
+ | Total                                |       |        |   3286.2 |
+ +--------------------------------------+-------+--------+----------+
+
+Most of the memory is allocated for the inode marks (both digest lists and
+files to verify), and for the digests stored in the digest caches. The
+numbers don't exactly match for digest_cache due to the deferred free via
+RCU.
+
+The memory usage of the Integrity Digest cache with prefetching can be seen
+in the following table:
+
+::
+
+ +--------------------------------------+-------+--------+----------+
+ | Object (allocation)                  |  Size |  Count |      KiB |
+ +--------------------------------------+-------+--------+----------+
+ | digest_cache_mark (kmem cache)       |   128 |  12536 |   1567.0 |
+ | digest_cache_entry (kmalloc-64)      |    64 |  20000 |   1250.0 |
+ | digest_cache_entry_dir (kmalloc-32)  |    32 |  20000 |    625.0 |
+ | digest_cache_result (kmalloc-32)     |    32 |  12232 |    382.3 |
+ | directory hash table slots           |  128K |      1 |    128.0 |
+ | digest_cache (kmalloc-128)           |   128 |    310 |     38.8 |
+ | digest_cache_verif (kmalloc-64)      |    64 |    303 |     18.9 |
+ | digest_cache_htable (kmalloc-64)     |    64 |    303 |     18.9 |
+ | digest_cache_dir_entry (kmalloc-64)  |    64 |    303 |     18.9 |
+ | hash table slots (kmalloc)           |   ~29 |    303 |      8.5 |
+ | verification data (kmalloc-8)        |     8 |    303 |      2.4 |
+ +--------------------------------------+-------+--------+----------+
+ | Total                                |       |        |   4058.7 |
+ +--------------------------------------+-------+--------+----------+
+
+The difference is digest_cache_entry_dir, for indexing the directory
+entries digest caches in the directory digest cache, the directory digest
+cache hash table itself, and the directory entries stored in
+digest_cache_dir_entry.
+
+
+Parallel
+--------
+
+This test was performed reading files in parallel, not waiting for the
+current read to terminate.
+
+::
+
+                      +-------+-----------------------+------------------+
+                      | meas. | time no/p/vTPM (sec.) | IMA + cache (KiB)|
+ +--------------------+-------+-----------------------+------------------+
+ | no cache           | 12233 | 11.52 / 79.52 / 21.01 | 7080.8 + 0       |
+ +--------------------+-------+-----------------------+------------------+
+ | cache, no prefetch |   304 | 11.62 / 12.32 / 11.63 | 2296.7 + 3286.2  |
+ +--------------------+-------+-----------------------+------------------+
+ | cache, prefetch    |   304 | 11.70 / 13.68 / 12.01 | 2296.7 + 4058.7  |
+ +--------------------+-------+-----------------------+------------------+
+
+With parallel access, the Integrity Digest Cache overhead in terms of pure
+performance compared to IMA alone is 0.9% and 1.6% respectively without and
+with prefetching.
+
+The performance gain with the physical TPM is respectively 84.5% and 82.8%
+without and with prefetching. It decreases with the emulated TPM
+respectively to 44.6% and 42.8%.
+
+The memory numbers remain the same as for sequential access.
+
+
+IMA appraisal results
+=====================
+
+Sequential
+----------
+
+This test was performed reading files sequentially, and waiting for the
+current read to terminate before beginning a new one.
+
+::
+
+                      +--------+-----------------------+------------------+
+                      | sigs.  | time RSA/ECDSA (sec.) | IMA + cache (KiB)|
+ +--------------------+--------+-----------------------+------------------+
+ | no cache           | 12232  | 31.59 / 86.53         | 2111.5           |
+ +--------------------+--------+-----------------------+------------------+
+ | cache, no prefetch | 303    | 23.00 / 24.57         | 2164.1 + 3286.2  |
+ +--------------------+--------+-----------------------+------------------+
+ | cache, prefetch    | 303    | 22.97 / 24.57         | 2164.1 + 4058.7  |
+ +--------------------+--------+-----------------------+------------------+
+
+This test shows the performance difference for appraising 12232 files, with
+an RSA signature or an ECDSA signature (used in Fedora distros).
+
+The performance gain of using the Integrity Digest Cache is respectively
+27.2% and 27.3% without and with prefetching with RSA signatures and 71.6%
+in both cases with ECDSA signatures. Prefetching does not introduce further
+overhead.
+
+Due to not storing measurements, the memory usage increases with the
+Integrity Digest Cache.
+
+First, the memory usage by IMA alone by object is the following.
+
+::
+
+ +--------------------------------------+-------+--------+----------+
+ | Object (allocation)                  |  Size |  Count |      KiB |
+ +--------------------------------------+-------+--------+----------+
+ | ima_iint_cache (kmem cache)          |   112 |  12232 |   1337.9 |
+ | file digest (kmalloc-64)             |    64 |  12232 |    764.5 |
+ | boot_aggregate measurement           |       |      1 |      0.4 |
+ | hash table, policy, other            |       |        |      8.8 |
+ +--------------------------------------+-------+--------+----------+
+ | Total                                |       |        |   2111.5 |
+ +--------------------------------------+-------+--------+----------+
+
+All the measurement-related allocations disappeared (except for the boot
+aggregate). The bulk of the allocation consists of the integrity inode
+metadata and the file digest (separately allocated). If the kernel wasn't
+built with Integrity Digest Cache support, the memory occupation would
+have been 1920.5 KiB instead of 2111.5 KiB.
+
+The memory usage of IMA with the Integrity Digest Cache is the following.
+
+::
+
+ +--------------------------------------+-------+--------+----------+
+ | Object (allocation)                  |  Size |  Count |      KiB |
+ +--------------------------------------+-------+--------+----------+
+ | ima_iint_cache (kmem cache)          |   112 |  12535 |   1371.0 |
+ | file digest (kmalloc-64)             |    64 |  12535 |    783.4 |
+ | boot_aggregate measurement           |       |      1 |      0.4 |
+ | hash table, policy, other            |       |        |      9.3 |
+ +--------------------------------------+-------+--------+----------+
+ | Total                                |       |        |   2164.1 |
+ +--------------------------------------+-------+--------+----------+
+
+Here, the increased number is due to appraising both the files to verify
+and the digest lists (12232 + 303). The Integrity Digest Cache numbers are
+omitted since they are the same as for measurement.
+
+The memory occupation overhead of IMA with the Integrity Digest Cache
+compared to IMA alone is respectively 158% and 195% without and with
+prefetch. Prefetching would not be needed for appraisal alone (only if
+combined with measurement).
+
+
+Parallel
+--------
+
+This test was performed reading files in parallel, not waiting for the
+current read to terminate.
+
+::
+
+                      +--------+-----------------------+------------------+
+                      | sigs.  | time RSA/ECDSA (sec.) | IMA + cache (KiB)|
+ +--------------------+--------+-----------------------+------------------+
+ | no cache           | 12232  | 13.35 / 25.26         | 2111.5           |
+ +--------------------+--------+-----------------------+------------------+
+ | cache, no prefetch | 303    | 12.66 / 13.06         | 2164.1 + 3286.2  |
+ +--------------------+--------+-----------------------+------------------+
+ | cache, prefetch    | 303    | 12.93 / 14.03         | 2164.1 + 4058.7  |
+ +--------------------+--------+-----------------------+------------------+
+
+The difference is less marked when performing the read in parallel. It is
+respectively 5.2% and 3.1% for RSA without and with prefetching, and
+48.3% and 44.5% for ECDSA.
diff --git a/Documentation/filesystems/digest_cache/practical_examples.rst b/Documentation/filesystems/digest_cache/practical_examples.rst
new file mode 100644
index 000000000000..9eb214de47bf
--- /dev/null
+++ b/Documentation/filesystems/digest_cache/practical_examples.rst
@@ -0,0 +1,318 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+==================
+Practical examples
+==================
+
+This section illustrates practical real-world examples of deploying the
+Integrity Digest Cache, with its three current users IMA, IPE and BPF LSM.
+
+It is best to experiment in a VM with an emulated TPM to see the
+effectiveness of the prefetching mechanism. The examples require building
+and installing the kernel with the `IMA, IPE, BPF LSM integration patches
+<digest_cache_use_cases_>`_, building and installing `digest-cache-tools
+<digest_cache_tools_>`_ from sources, and installing the ima-evm-utils
+package. The IPE example requires systemd with IPE support enabled.
+
+All examples assume that the autogenerated kernel private key is used, so
+that no further steps need to be performed to add the key to the keyring
+(CONFIG_IMA_APPRAISE_MODSIG=y must be set).
+
+IMA measurement
+===============
+
+Execution measurement policy with RPMs
+--------------------------------------
+
+Steps:
+
+1. Write the following policy to /etc/ima/ima-policy
+
+::
+
+ measure func=DIGEST_LIST_CHECK
+ measure func=BPRM_CHECK mask=MAY_EXEC pcr=12 digest_cache=data
+ measure func=MMAP_CHECK mask=MAY_EXEC pcr=12 digest_cache=data
+
+2. Generate the digest lists from the installed RPMs
+
+.. code-block:: console
+
+ # manage_digest_lists -o gen -i rpmdb -f rpm -d /etc/digest_lists
+
+This should cause the rpm digest lists to be stored in /etc/digest_lists.
+
+3. Setup system with collaborative model (trusted.digest_cache.list xattr)
+
+.. code-block:: console
+
+ # manage_digest_lists -o add-xattr -i /etc/digest_lists/
+
+
+4. Reboot the system and check IMA measurement list/PCR
+
+Check the IMA measurement list
+
+.. code-block:: console
+
+ # cat /sys/kernel/security/ima/ascii_runtime_measurements
+ [...]
+
+ # cat /sys/devices/platform/MSFT0101:00/tpm/tpm0/pcr-sha256/10
+ [...]
+
+Most likely, at every reboot a different PCR 10 value will be shown, due to
+the parallel execution of systemd services (the path of the TPM PCR might
+be different).
+
+5. Optimize access to the digest lists (performance tuning)
+
+If the prefetching mechanism is activated now, it would not be very
+effective, since the digest lists will be searched according to the
+directory order, rather than when they are actually needed. It could mean
+that all the digest lists in the directory need to be prefetched before
+finding the needed digest.
+
+To avoid this situation, it is possible to prepend a sequence number to
+prefetch the digest lists in a directory in the same order in which they
+appear in the IMA measurement list.
+
+.. code-block:: console
+
+ # manage_digest_lists -o add-seqnum -i /sys/kernel/security/ima/ascii_runtime_measurements -d /etc/digest_lists
+
+It can be confirmed by looking at the content of the /etc/digest_lists
+directory. This command also adjusts the digest list file name in the
+files to verify.
+
+6. Enable prefetching
+
+The final step is to enable prefetching, to measure the digest lists in a
+deterministic order.
+
+.. code-block:: console
+
+ # setfattr -n trusted.digest_cache.prefetch -v 1 /etc/digest_lists
+
+7. Check next reboots
+
+After optimizing and enabling prefetching, PCR 10 should always have the
+same value (unless more binaries are executed, causing more digest lists to
+be measured). PCR determinism of course is possible when the workload is
+deterministic and all the needed digest lists are measured and then the
+system can serve requests without further measurements.
+
+It would be also possible to measure all the digest lists, but this incurs
+a noticeable boot delay.
+
+
+IMA appraisal with file content digest
+======================================
+
+Although IMA could verify the appended PGP signature of the digest lists,
+the `PGP keys and signatures <digest_cache_pgp_>`_ patch set and `IMA PGP
+modsig <digest_cache_ima_modsig_>`_ patch need to be added to the kernel to
+support that, but they are currently not upstreamed.
+
+Instead, this workflow will generate a tlv digest list from the executable
+code found in the system, and that will be used for enforcing.
+
+1. Remove the file labels and the previously generated digest lists
+
+.. code-block:: console
+
+ # manage_digest_lists -o rm-xattr -i /etc/digest_lists/
+ # rm -Rf /etc/digest_lists
+
+2. Generate a list of executable code from the local system
+
+.. code-block:: console
+
+ # find / -xdev -type f -perm /111 > digest_list_exec_files
+
+
+3. Generate a new tlv digest list and sign it
+
+.. code-block:: console
+
+ # manage_digest_lists -o gen -f tlv -i digest_list_exec_files -L -d /etc/digest_lists/
+ # evmctl ima_sign --key <path of private key> /etc/digest_lists/tlv-digest_list_exec_files
+
+4. Write a new IMA policy
+
+Replace the previously generated IMA policy in /etc/ima/ima-policy with:
+
+::
+
+ appraise func=DIGEST_LIST_CHECK appraise_type=imasig
+ appraise func=BPRM_CHECK mask=MAY_EXEC digest_cache=data appraise_type=imasig
+ appraise func=MMAP_CHECK mask=MAY_EXEC digest_cache=data appraise_type=imasig
+
+If for any reason, the system does not boot, append the kernel option
+``ima_appraise=log`` to boot the system in permissive mode.
+
+5. Reboot and try to execute an unknown file:
+
+.. code-block:: console
+
+ # cp -a /bin/cat /root
+ # echo test >> /root/cat
+ # /root/cat
+
+The last command should return permission denied (in enforcing mode).
+
+
+IMA appraisal with fsverity digests
+===================================
+
+An alternative way of doing appraisal is to use fsverity digests instead of
+file content. This approach has better performance since the file is not
+read twice, and only the integrity of the pages read is checked.
+
+1. Cleanup the previous configuration
+
+.. code-block:: console
+
+ # rm -f /etc/ima/ima-policy
+ # reboot
+ # rm -f /etc/digest_lists/tlv-digest_list_exec_files
+
+2. Enable fsverity on the list of executable files (on a suitable
+   filesystem)
+
+.. code-block:: console
+
+ # while read line; do fsverity enable "$line"; done < digest_list_exec_files
+
+3. Write the IMA policy
+
+The IMA policy to use fsverity digest instead of file content digest is:
+
+::
+
+ appraise func=DIGEST_LIST_CHECK appraise_type=imasig|modsig
+ appraise func=BPRM_CHECK mask=MAY_EXEC digest_cache=data digest_type=verity appraise_type=sigv3
+ appraise func=MMAP_CHECK mask=MAY_EXEC digest_cache=data digest_type=verity appraise_type=sigv3
+
+4. Regenerate the digest list with fsverity digests
+
+.. code-block:: console
+
+ # manage_digest_lists -o gen -f tlv -i digest_list_exec_files -L \
+   -d /etc/digest_lists/ -y fsverity
+ # evmctl ima_sign --key <path of private key> \
+   /etc/digest_lists/tlv-digest_list_exec_files
+
+5. Reboot and check proper enforcement
+
+Verify that files not protected by fsverity or protected with an unknown
+digest cannot be executed.
+
+The appraisal with fsverity workflow can be done for measurement as well,
+provided that ``digest_type=verity`` is added to the measurement rules
+(not the one with DIGEST_LIST_CHECK).
+
+
+IPE appraisal with fsverity digests
+===================================
+
+The same configuration used for IMA can be used to enforce a similar
+execution policy with IPE.
+
+1. Cleanup the previous configuration
+
+.. code-block:: console
+
+ # rm -f /etc/ima/ima-policy
+ # reboot
+
+2. Enable fsverity for the digest list and get the digest
+
+.. code-block:: console
+
+ # fsverity enable /etc/digest_lists/tlv-digest_list_exec_files
+ # fsverity measure /etc/digest_lists/tlv-digest_list_exec_files
+
+3. Write the IPE policy to policy.txt, sign it and put in /etc/ipe
+
+::
+
+ policy_name=Allow_Trusted_Digest_Lists policy_version=0.0.1
+ DEFAULT action=ALLOW
+
+ DEFAULT op=DIGEST_LIST action=DENY
+ op=DIGEST_LIST fsverity_digest=<fsverity digest of the digest list> action=ALLOW
+
+ DEFAULT op=EXECUTE action=DENY
+ op=EXECUTE dig_cache_fsverity_digest=ANY action=ALLOW
+
+This is a simplified procedure with the digest. It would have worked also
+with the fsverity built-in signature, but it requires more steps. If that
+is desired, use ``fsverity_signature=TRUE``, but also the key must be
+loaded at boot before systemd loads the IPE policy.
+
+.. code-block:: console
+
+ # mkdir /etc/ipe
+ # openssl smime -sign -nocerts -noattr -binary -nodetach -nosmimecap \
+   -in policy.txt -signer <path of cert> -inkey <path of private key> \
+   -outform der -out /etc/ipe/Allow_Trusted_Digest_Lists.p7b
+
+4. Reboot, set IPE as the main LSM, and check enforcement
+
+After reboot, set ``lsm=ipe`` in the kernel command line (only for this
+particular example), otherwise SELinux might prevent the IPE policy from
+being loaded. Finally, check that only the fsverity-protected files in the
+digest lists can be executed and the rest is rejected.
+
+
+BPF LSM appraisal with fsverity digests
+=======================================
+
+The same workflow executed with IPE can be executed also with a small
+testing `security module <digest_cache_bpf_lsm_example_>`_ realized with
+BPF LSM.
+
+It contains a simple Integrity User querying the fsverity digests of any
+file executed since the security module is loaded, and a simple Integrity
+Provider marking every digest list as verified (for testing purpose only).
+
+1. Cleanup the previous configuration
+
+Before reboot, it is necessary to remove ``lsm=ipe`` from the kernel command
+line.
+
+.. code-block:: console
+
+ # rm -f /etc/ipe/Allow_Trusted_Digest_Lists.p7b
+ # reboot
+
+2. Build the security module and execute it
+
+.. code-block:: console
+
+ $ make
+ # modprobe tlv
+ # ./digest_cache_exec -d /etc/digest_lists
+
+Normally, loading the tlv parser manually is not needed. It is needed if
+the first file is executed by an unprivileged process (for example, by a
+user logged in remotely via ssh), since a kernel module can only be loaded
+on behalf of a process with the CAP_SYS_MODULE capability.
+
+3. Check enforcement
+
+In a separate terminal, it is possible to verify that only the files with
+fsverity digest in the digest list can be executed, the others are
+rejected.
+
+
+.. _digest_cache_use_cases: https://github.com/robertosassu/linux/commits/digest_cache-v7-use_cases/
+
+.. _digest_cache_tools: https://github.com/linux-integrity/digest-cache-tools/tree/dev
+
+.. _digest_cache_pgp: https://lore.kernel.org/linux-integrity/20240911122911.1381864-1-roberto.sassu@huaweicloud.com/
+
+.. _digest_cache_ima_modsig: https://github.com/robertosassu/linux/commit/16656c3c43ca2cf82368a7d8fc33572b2320e0bf
+
+.. _digest_cache_bpf_lsm_example: https://github.com/robertosassu/bpf-lsm-digest-cache
diff --git a/Documentation/filesystems/digest_cache/use_cases.rst b/Documentation/filesystems/digest_cache/use_cases.rst
new file mode 100644
index 000000000000..3bde6cd53a3c
--- /dev/null
+++ b/Documentation/filesystems/digest_cache/use_cases.rst
@@ -0,0 +1,350 @@
+.. SPDX-License-Identifier: GPL-2.0 OR MIT
+
+=========
+Use Cases
+=========
+
+IMA
+===
+
+Shorter and predictable measurement list
+----------------------------------------
+
+The goal is to transform the following measurement list:
+
+::
+
+ 10 91f3..a2c4 ima-ng sha256:0d5e..91aa boot_aggregate
+ 10 e2a9..47f1 ima-ng sha256:5b7c..d903 /usr/bin/file_17
+ 10 7c1e..0b3d ima-ng sha256:a4f1..6e20 /usr/bin/file_3
+ 10 5a17..e09c ima-ng sha256:8e42..b1f6 /usr/bin/file_82
+ 10 3f08..c5e2 ima-ng sha256:91de..2a47 /usr/bin/file_41
+ ...
+ 10 d9c2..3b70 ima-ng sha256:47a0..c8d1 /usr/bin/file_100
+ ...
+ 10 b6d4..19a8 ima-ng sha256:c03f..7e15 /usr/bin/file_66
+ 10 0e6b..9d24 ima-ng sha256:f2c9..5a83 /usr/bin/file_8
+
+
+into:
+
+::
+
+ 10 91f3..a2c4 ima-ng sha256:0d5e..91aa boot_aggregate
+ 10 2c7b..f514 ima-ng sha256:6f93..0ad2 /etc/digest_lists/0-tlv-files_0_49
+ 10 a80e..71c9 ima-ng sha256:13bd..e4f8 /etc/digest_lists/1-tlv-files_50_99
+ 12 d9c2..3b70 ima-ng sha256:47a0..c8d1 /usr/bin/file_100
+
+In the first list, the file measurement order is unpredictable if services
+or applications are executed in parallel. In the second list, the
+measurements will always appear in the same order regardless of the
+execution order (if the prefetching feature is enabled). Since file_100 is
+unknown, it appears in both measurement lists (it should not normally
+happen).
+
+The PCRs remain deterministic all the time (unless there are unknown
+files), and the TPM overhead is much lower. However, the limitations are
+that whether or not the individual files are accessed and in which sequence
+is unknown. And, if another digest list is measured, the PCR will change.
+
+IMA-Measure can use the Integrity Digest Cache at the following conditions:
+
+- the digest_cache=data modifier must be added to the rules matching the
+  files to be queried;
+- Rules with digest_cache=data must have non-overlapping PCRs with those
+  that don't, all the time;
+- the digest list queried must always be measured before being queried.
+
+Digest lists can be measured with the new hook DIGEST_LIST_CHECK.
+
+A policy example is the following:
+
+::
+
+ measure func=DIGEST_LIST_CHECK
+ measure func=BPRM_CHECK mask=MAY_EXEC digest_cache=data pcr=12
+ measure func=MMAP_CHECK mask=MAY_EXEC digest_cache=data pcr=12
+
+Remote verifiers must expand the received measurements with as many
+measurements as the file digests from measured digest lists, repeated for
+each PCR assigned to the Integrity Digest Cache.
+
+
+Appraisal with digest lists
+---------------------------
+
+Digest lists can be used as an alternative appraisal method, in addition to
+digest+HMAC and file and module-style appended signatures.
+
+The benefit of doing that is the ability to reuse the already signed file
+checksums embedded in the package headers or other sources, instead of
+applying a file signature to every file.
+
+That means for example that any Linux distribution with signed RPMs (DEBs
+are currently not supported) can enable IMA appraisal (for now preferably
+with an execution policy, to exclude mutable files) without requiring
+anything from the Linux distribution vendor.
+
+File signatures are currently shipped with Fedora/RHEL distributions, but
+that requires a separate CA for signing, causes slower package build,
+increased package size at the software vendor side, increased storage
+occupation and computational overhead at user side.
+
+Appraising a file with the Integrity Digest Cache means appraising the
+digest list with one of the existing methods, and querying the calculated
+digest of a file in it. The properties verified on the digest list are
+transferred to the files whose digest is found in that digest list. If a
+digest list is signed, also the files with a matching digest are considered
+as signed and can fulfill the IMA signature requirement.
+
+Only if the IMA policy requires a signature, these files are also marked as
+immutable (opening them for write is denied in appraisal enforcing mode),
+so that mutable files from a signed package can still be modified with less
+restrictive policies.
+
+IMA-Appraise can use the Integrity Digest Cache at the following
+conditions:
+
+- The digest list must be appraised in order to be queried;
+- No other appraisal methods should be available (e.g., no file signature,
+  no module-style appended signature).
+
+New files are not queried and files without a valid security.evm cannot be
+appraised yet if EVM is enabled.
+
+An appraisal policy example is:
+
+::
+
+ appraise func=DIGEST_LIST_CHECK appraise_type=imasig|modsig
+ appraise func=BPRM_CHECK mask=MAY_EXEC appraise_type=imasig digest_cache=data
+ appraise func=MMAP_CHECK mask=MAY_EXEC appraise_type=imasig digest_cache=data
+
+The policy appraises all the binaries and shared libraries, requiring a
+file signature. That requirement must be fulfilled by the digest lists.
+
+In RPM-based Linux distributions, the digest list is the content of the
+RPMTAG_IMMUTABLE section, and the signature comes from the RPMTAG_RSAHEADER
+section. The signature can be provided in form of a module-style appended
+signature, so that appraisal can be enabled also from the initial ram disk.
+
+To make this work, the kernel must provide support for PGP keys and
+signatures for which there was skepticism in the past. But the main idea
+of the parser is just to be able to locate and extract the crypto material
+rather than implementing all the nuances of the spec.
+
+In addition, given the requirement that the RPM parser should not be in
+the kernel despite being minimal (200 LOC) and being verified, the
+Integrity Digest Cache supports external parsers, so that it can be loaded
+through a kernel module.
+
+The Integrity Digest Cache concept of appraising with coarser granularity
+should remain valid even without the RPM dependencies being upstreamed.
+
+
+IPE
+===
+
+IPE is more focused on verifying immutable properties of the system, and
+as such unlike IMA it does not calculate file digests, but instead verifies
+for example the fsverity digest of a file and relies on fsverity for
+ensuring that the property remains valid all the time.
+
+The main problem of using fsverity with IPE is that it requires the
+fsverity digests to be expressed one by one.
+
+::
+
+ policy_name=Allow_known_files policy_version=0.0.1
+ DEFAULT action=ALLOW
+ DEFAULT op=EXECUTE action=DENY
+
+ op=EXECUTE fsverity_digest=sha256:9c41..e07a action=ALLOW
+ op=EXECUTE fsverity_digest=sha256:3b8f..1d52 action=ALLOW
+ op=EXECUTE fsverity_digest=sha256:e6d0..84c9 action=ALLOW
+ ...
+ op=EXECUTE fsverity_digest=sha256:57a2..c3fe action=ALLOW
+ op=EXECUTE fsverity_digest=sha256:d14b..6a08 action=ALLOW
+
+IPE has been modified to work with the Integrity Digest Cache, and two
+approaches are offered.
+
+The first approach is to use IPE to control what digest lists can be
+allowed and not further restrict which digest lists should be used for the
+query, once allowed.
+
+::
+
+ policy_name=Allow_Trusted_Digest_Lists policy_version=0.0.1
+ DEFAULT action=ALLOW
+
+ DEFAULT op=DIGEST_LIST action=DENY
+ op=DIGEST_LIST fsverity_signature=TRUE action=ALLOW
+
+ DEFAULT op=EXECUTE action=DENY
+ op=EXECUTE dig_cache_fsverity_digest=ANY action=ALLOW
+
+IPE now has the op=DIGEST_LIST operation to evaluate the digest lists, and
+introduced the dig_cache_fsverity_digest= property for the other operations
+with ANY as value to explicitly allow the usage of the Integrity Digest
+Cache.
+
+The second approach, more restrictive, is to specify an individual fsverity
+digest for the digest list for the existing operations, without using
+op=DIGEST_LIST.
+
+::
+
+ policy_name=Allow_Selected_Digest_Lists policy_version=0.0.1
+ DEFAULT action=ALLOW
+
+ DEFAULT op=EXECUTE action=DENY
+ op=EXECUTE dig_cache_fsverity_digest=sha256:b7e2..41c9 action=ALLOW
+ op=EXECUTE dig_cache_fsverity_digest=sha256:5d0a..e836 action=ALLOW
+
+
+The second approach can also be used to require fsverity built-in signed
+digest lists at operation level:
+
+::
+
+ policy_name=Allow_Signed_Digest_Lists policy_version=0.0.1
+ DEFAULT action=ALLOW
+
+ DEFAULT op=EXECUTE action=DENY
+ op=EXECUTE dig_cache_fsverity_signature=TRUE action=ALLOW
+
+
+BPF LSM
+=======
+
+With BPF LSM, it is possible to write simple modules to restrict access to
+files based on their integrity. BPF LSM for example offers the following
+helpers/kfuncs:
+
+- bpf_ima_file_hash: calculates the file content digest;
+- bpf_get_fsverity_digest: get the fsverity digest of a file.
+
+A BPF LSM module could restrict access based on a set of reference digests,
+provided that it has a set of reference digests. The Integrity Digest Cache
+can be the source of those digests.
+
+Here is an example of a minimal BPF LSM module using the Integrity Digest
+Cache:
+
+.. code-block:: c
+
+	/* Declarations omitted. */
+
+	/* Integrity Provider: evaluate the digest list being read. */
+	SEC("lsm.s/kernel_post_read_file")
+	int BPF_PROG(digest_cache_provider, struct file *file, char *buf, loff_t size,
+		enum kernel_read_file_id id, int ret)
+	{
+		u8 mask = 1 << BPF_DIGEST_CACHE_APPRAISED;
+
+		if (ret || id != READING_DIGEST_LIST)
+			return 0;
+
+		/*
+		 * Evaluate buf here, e.g. with
+		 * bpf_verify_pkcs7_signature().
+		 */
+
+		bpf_digest_cache_verif_set(file, BPF_VERIF_ID, &mask,
+					   sizeof(mask));
+		return 0;
+	}
+
+	/* Integrity User: execute only files in a trusted digest list. */
+	SEC("lsm.s/bprm_check_security")
+	int BPF_PROG(digest_cache_exec, struct linux_binprm *bprm)
+	{
+		u8 buf[VERITY_BUF_SIZE];
+		struct fsverity_digest *vd = (void *)buf;
+		enum hash_algo algo = HASH_ALGO_SHA256;
+		u32 digest_size = SHA256_DIGEST_SIZE;
+		struct file *file = bprm->file;
+		struct bpf_dynptr dptr;
+		struct map_buffer *v;
+		u8 mask = 0;
+		u64 serial;
+
+		v = bpf_inode_storage_get(&verity_bufs, file->f_inode, NULL,
+					BPF_LOCAL_STORAGE_GET_F_CREATE);
+		if (!v)
+			return -EPERM;
+
+		bpf_dynptr_from_mem(v->verity_buf, sizeof(v->verity_buf), 0,
+				    &dptr);
+		if (bpf_get_fsverity_digest(file, &dptr) < 0)
+			return -EPERM;
+
+		__builtin_memcpy(buf, v->verity_buf, sizeof(buf));
+
+		if (vd->digest_algorithm == FS_VERITY_HASH_ALG_SHA512) {
+			algo = HASH_ALGO_SHA512;
+			digest_size = SHA512_DIGEST_SIZE;
+		} else if (vd->digest_algorithm != FS_VERITY_HASH_ALG_SHA256) {
+			return -EPERM;
+		}
+
+		serial = bpf_digest_cache_lookup_digest(file, vd->digest,
+						digest_size, algo,
+						DIGEST_CACHE_TYPE_FSVERITY);
+		if (!serial)
+			return -EPERM;
+
+		if (bpf_digest_cache_verif_read(serial, VERIF_ID, &mask,
+						sizeof(mask), 0) != sizeof(mask)
+		    || !(mask & (1 << VERIF_APPRAISED_BIT)))
+			return -EPERM;
+
+		return 0;
+	}
+
+
+The first program (requires kernel_post_read_file to be added to the list
+of sleepable hooks), evaluates the digest lists to be queried by the
+second program, as soon as they are read by the kernel.
+
+The second program simply fetches the fsverity digest of the file being
+executed, and searches it among the verified digest lists. If the digest is
+not found or the digest list is not trusted, access to the file is denied.
+
+
+Kernel modules (not implemented)
+================================
+
+Another possible usage of the Integrity Digest Cache is for verifying
+kernel modules. A similar concept has already been proposed by Thomas
+Weißschuh with his "module: Introduce hash-based integrity checking" patch
+set.
+
+A digest list can be generated during kernel build for the chosen kernel
+modules, and embedded in the kernel image. The Integrity Digest Cache
+would create a digest cache from the embedded digest list, which would
+be queried by the kernel module infrastructure to allow/deny loading of the
+kernel modules.
+
+
+AppArmor (not implemented)
+==========================
+
+Another possible usage of the Integrity Digest Cache is for selecting the
+right AppArmor profile to enforce. This also is related to Matthew
+Garrett's presentation "Tying EVM into LSM policy" at LSS EU 2018.
+
+Currently, the profile selection is based on the path of the file being
+accessed, which would not work well if the file has been moved somewhere
+else.
+
+A possible idea would be to use the digest cache to do a reverse lookup
+from the file digest to the full path, so that the profile selection is
+based on information generated by the software vendor rather than on the
+current file location.
+
+If the query result is positive, i.e., the path for a given digest is
+found, the corresponding AppArmor profile is applied to the file.
+Otherwise, if the query is negative, AppArmor might apply a more
+restrictive profile than it would have given to the legitimate application.
diff --git a/Documentation/filesystems/index.rst b/Documentation/filesystems/index.rst
index 734a45e51667..2b3190725f54 100644
--- a/Documentation/filesystems/index.rst
+++ b/Documentation/filesystems/index.rst
@@ -59,6 +59,7 @@ filesystem implementations.
    fscrypt
    fsverity
    netfs_library
+   digest_cache/index
 
 Filesystems
 ===========
diff --git a/MAINTAINERS b/MAINTAINERS
index 8851be538947..6b3992737286 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10657,6 +10657,8 @@ M:	Roberto Sassu <roberto.sassu@huawei.com>
 L:	linux-fsdevel@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-kernel-digest_cache
+F:	Documentation/admin-guide/digest_cache.rst
+F:	Documentation/filesystems/digest_cache/
 F:	fs/digest_cache/
 F:	include/linux/digest_cache.h
 F:	tools/testing/selftests/digest_cache/
-- 
2.43.0

