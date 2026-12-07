Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654811;
	b=Am4cMPdJIvQWhpuPseQxGbg5MrLMMSxbHfpXOXkBMQfI6bGhENp+LvZH5Arqpe6MaqvF
	 9u3BAdjwhETXlGBDy9ffN5hrHlmoCiU1MQ+JZBz/K/cPASOHvTwuJ+Bs9jeBDV8TXfgJ5
	 Tg6fLk2bVv1l1A+tFIptFouQxAuRktSCoPWOAgG3mPutYFU2OntsAVFTsq5K1BwzZkEbL
	 NpoGwBBBHuND6IMMXf8DW4ATtTODbVQoW7wzftYzRYpqJqgAChtDxFwnG3PjRIeczUgPs
	 bde/RnBVf0tjt3JUMvPwW6Uwzv95MlY1oIffMClrzPjElYkqYYwGa5sU3QX5uqkjkcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654811;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uGbe5tSrDv+7V6NKBLGUq2WKgJ4bybB3AGhQtUbqnMg=;
	b=AnDmvHUfqpoV81jK/EbmB5JKv6WIhg133J2mt3qhMHf8iJhUXzWWbZnBm/5x4ZEukrBv
	 r7O8L8vTlYGohINYq1NGihViBkG/Fkkv11HEn2QVtazO+T7eZFablbLPu7EWc1hlf17l7
	 x03L8AZoOjbdPRK6Ohv5WYg5zPZOLLokYBKUAWuJl049d9bhRhhQFgmZAhkV/jkjbfzWE
	 Kqa9V+vZjePXCU00IyxRHMXqS/6l0VlWJaEiu+rrX7qmpE+g2Z7pmXMsnfXctnPXSpV2j
	 w961ara4LY0uULtcS+at+8m8eGb1F0ScrsRxfdVddgaokrO272rhp/ljmzGezaxYCHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=none smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0DF606A31F;
	Mon,  7 Dec 2026 14:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D0DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjlJg52xTz1HCZm;
	Mon,  7 Dec 2026 22:45:39 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 0D7854055C;
	Mon,  7 Dec 2026 22:46:41 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0BG9N+4xhZr3dcCAA--.5764S2;
	Mon, 07 Dec 2026 15:46:40 +0100 (CET)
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
Subject: [PATCH v7 00/20] fs: Introduce the Integrity Digest Cache
Date: Mon,  7 Dec 2026 15:45:40 +0100
Message-ID: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:nRC2B0BG9N+4xhZr3dcCAA--.5764S2
X-Coremail-Antispam: 1UD129KBjvAXoWfCFWrtw4UAFy5Aw4fWw4fuFg_yoW8Zw4DKo
	ZYyF4DZw4vgFyUAF4kCFnrAa4UG3sIgw1xAr4kKry5ZF1kXayUW3ZrCa1DJFy3JrW8Gr97
	ua48Jw4UXFWUtrZ3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYI7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4
	AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x
	0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4
	IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x02
	62kKe7AKxVWrXVW3AwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	Wrv_Gr1UMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv
	67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26F4UJVW0obIYCTnIWIevJa73UjIFyT
	uYvjxUa7PEDUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAGDWsWKetbiwABsn

From: Roberto Sassu <roberto.sassu@huawei.com>

The Integrity Digest Cache is a VFS-level mechanism that extracts
digests from sources called digest lists, stores them in kernel memory
in a structure called digest cache, and makes them available through a
simple query API to its users (currently IMA, IPE and BPF LSM). It
supports a TLV-based digest list format, and allows additional parsers
to be registered by kernel modules. A digest cache is attached to the
inode of its digest list, and is freed when that inode is evicted and the
digest cache of the parent directory (if any) no longer references it.

Digest lists are retrieved from the default path, a file or a
directory set at build time and changeable at run time through sysfs.
If the default path is a directory, the digest list is found in one of
three ways: collaborative, where the file to verify has a label
(trusted.digest_cache.list) with the name of the digest list in the
directory; collaborative with prefetching, where the directory entries
are read in ascending order until the one matching the label, so that
digest lists are always read in the same order; non-collaborative,
where no label is needed and all directory entries are searched.

It uses fsnotify to attach digest caches and query results to inodes,
and to be notified of changes (e.g. a digest list being modified or
deleted). Users can then check with digest_cache_lookup_revalidate()
whether their previous query results are still valid.

It is meant to be called from sleepable process context (not under RCU
read lock or spinlocks, except for setting verification data), also with
a caller's own per-inode lock held (as with the IMA iint mutex, not the
inode lock), and provides a mechanism to annotate lock nesting for
lockdep. By contract with its users, the Integrity Digest Cache does not
recurse into itself, and avoids AA and ABBA deadlocks.

It is placed in fs/ because it is a policy-neutral VFS service: it
associates the parsed content of digest lists with files and
directories, keeps it consistent through fsnotify events, and lets its
users make their own decisions. Like the nfsd file cache, it uses
fsnotify marks to attach kernel-private state to inodes. It does not
register LSM hooks or enforce any policy; verification of digest lists
is left to its users, through the verification data they attach to
digest caches.

The main benefits are: for IMA, fewer TPM operations and, with
prefetching, predictable PCR values for measurements; for IMA
appraisal, the ability to use reference values in formats the kernel
does not natively understand (through parsers), without per-file
signatures; for IPE and BPF LSM, policies that do not need to list
every individual digest.

Patches 1-2 are dependencies for the digest list parser and for loading
additional parsers. Patches 3-12 build file-based digest caches and let
users attach verification data to them. Patches 13-14 build
directory-based digest caches. Patch 15 adds digest list prefetching.
Patches 16 and 17 track changes of digest lists and of query results
respectively, and allow query revalidation. Patches 18-19 add the
selftests, and patch 20 adds the documentation.

The patch set applies on top of kernel 7.3-rc5.

The use cases patches are available at:

https://github.com/robertosassu/linux/commits/digest_cache-v7-use_cases/

The companion user space tool for configuration is available at:

https://github.com/linux-integrity/digest-cache-tools/tree/dev

Changelog:

v6:
- Explain the motivation of ksys_finit_module() and rework it with
  finit_module_check() (suggested by Christoph Hellwig and Luis
  Chamberlain)
- Move to fs/digest_cache and make it a standalone component (no longer
  initialized by IMA)
- Relicense under GPL-2.0 OR MIT
- Replace securityfs with sysfs (/sys/kernel/digest_cache/default_path)
- Rename xattrs to trusted.digest_cache.list and
  trusted.digest_cache.prefetch
- Move from security/IMA blob to fsnotify marks, and detect digest list
  changes with fsnotify events instead of LSM hooks
- Add digest types (content, fsverity) and the TLV digest type field
- Don't expose digest cache references outside and return digest cache
  serials (new digest_cache_lookup_digest()/_revalidate() and
  digest_cache_verif_read() API)
- Drop dig_user digest cache pointer and replace with result caching
- Reset all digest caches on default path change and on request
  (digest_cache_reset_all())
- Use dedicated credentials (no capabilities) to avoid recursing into
  itself
- Add inode role check to avoid ABBA deadlock
- Introduce fast directory digest lookup (directory hash table indexing
  the directory entry digests)
- Remove the per directory entry mutex, create the digest cache outside
  the lock and install it under the directory digest cache spinlock
- Fully create a digest cache on prefetching
- Load parser modules only with CAP_SYS_MODULE, from
  kernel/fs/digest_cache/parsers (also uncompressed)
- Rename struct parser to digest_list_parser and callback to
  tlv_callback (suggested by Randy Dunlap)
- Use big endian types in TLV parser definitions (suggested by Thomas
  Weißschuh)
- Remove unnecessary parameters in tlv_parse() (suggested by Thomas
  Weißschuh)
- Don't discard empty fields in TLV parser (suggested by Thomas
  Weißschuh)
- Handle invalid alignment in TLV and digest list parsers (suggested by
  Thomas Weißschuh)
- Address other TLV parser comments: remove lib/tlv_parser.h, use kernel
  types, document callback errors, explain byte order and UAPI
  exposure (suggested by Thomas Weißschuh)
- Make the TLV digest list parser stricter (duplicate/missing fields,
  entry count)
- Move digest_cache_new() and prefetch functions to new.c
- Add selftests for digest type, revalidation, write reset and
  directory move
- Rewrite documentation (HLD/LLD, use cases, performance, practical
  examples, admin guide, ABI)

v5:
- Remove the RPM parser and selftests (suggested by Linus)
- Return digest cache pointer from digest_cache_lookup()
- Export new Parser API, and allow registration of third-party digest list
  parsers (suggested by Mimi)
- Reduce sizes in TLV format and remove TLV header (suggested by Jani
  Nikula)
- Introduce new DIGEST_LIST_NUM_ENTRIES TLV field
- Pass file descriptor instead of dentry in digest_cache_get() to properly
  detect potential deadlocks
- Introduce digest_cache_opened_fd() to tell lockdep when it is safe to
  nest a mutex if digest_cache_get() is called with that mutex held
- Add new patch to introduce ksys_finit_module()
- Make the TLV parser as configurable (Y/N/m) with Kconfig (suggested by
  Mimi)
- Don't store the path structure in the digest cache and pass it between
  creation and initialization of the digest cache
- Remove digest_cache_dir_update_dig_user() and keep the digest cache
  retrieved during digest_cache_get()
- Fail with an error pointer in digest_cache_dir_lookup_digest() if the
  current and passed directory digest cache don't match, or the digest
  cache was reset
- Handle num_digest = 0 in digest_cache_htable_init()
- Accept -EOPNOTSUPP error in digest_cache_new()
- Implement inode_free_security_rcu LSM hook instead of inode_free_security
- Move reservation of file descriptor security blob inside the #ifdef in
  init_ima_lsm()
- Add test file_reset_again to check the error pointer returned by
  digest_cache_lookup()
- Remove TLV_FAILURE_HDR_LEN TLV error test
- Add missing MODULE_DESCRIPTION in kselftest kernel module (suggested by
  Jeff Johnson)
- Replace dentry_open() with kernel_file_open() in populate.c and dir.c
- Skip affected tests when CONFIG_DYNAMIC_FTRACE_WITH_ARGS=n

v4:
- Rename digest_cache LSM to Integrity Digest Cache (suggested by Paul
  Moore)
- Update documentation
- Remove forward declaration of struct digest_cache in
  include/linux/digest_cache.h (suggested by Jarkko)
- Add DIGEST_CACHE_FREE digest cache event for notification
- Remove digest_cache_found_t typedef and use uintptr_t instead
- Add header callback in TLV parser and unexport tlv_parse_hdr() and
  tlv_parse_data()
- Plug the Integrity Digest Cache into the 'ima' LSM
- Switch from constructor to zeroing the object cache
- Remove notifier and detect digest cache changes by comparing pointers
- Rename digest_cache_dir_create() to digest_cache_dir_add_entries()
- Introduce digest_cache_dir_create() to create and initialize a directory
  digest cache
- Introduce digest_cache_dir_update_dig_user() to update dig_user with a
  file digest cache on positive digest lookup
- Use up to date directory digest cache, to take into account possible
  inode eviction for the old ones
- Introduce digest_cache_dir_prefetch() to prefetch digest lists
- Adjust component name in debug messages (suggested by Jarkko)
- Add FILE_PREFETCH and FILE_READ digest cache flags, remove RESET_USER
- Reintroduce spin lock for digest cache verification data (needed for the
  selftests)
- Get inode and file descriptor security blob offsets from outside (IMA)
- Avoid user-after-free in digest_cache_unref() by decrementing the ref.
  count after printing the debug message
- Check for digest list lookup loops also for the parent directory
- Put and clear dig_owner directly in digest_cache_reset_clear_owner()
- Move digest cache initialization code from digest_cache_create() to
  digest_cache_init()
- Hold the digest list path until the digest cache is initialized (to avoid
  premature inode eviction)
- Avoid race condition on setting DIR_PREFETCH in the directory digest
  cache
- Introduce digest_cache_dir_prefetch() and do it between digest cache
  creation and initialization (to avoid lock inversion)
- Avoid unnecessary length check in digest_list_parse_rpm()
- Declare arrays of strings in tlv parser as static
- Emit reset for parent directory on directory entry modification
- Rename digest_cache_reset_owner() to digest_cache_reset_clear_owner()
  and digest_cache_reset_user() to digest_cache_clear_user()
- Execute digest_cache_file_release() either if FMODE_WRITE or
  FMODE_CREATED are set in the file descriptor f_mode
- Determine in digest_cache_verif_set() which gfp flag to use depending on
  verifier ID
- Update selftests

v3:
- Rewrite documentation, and remove the installation instructions since
  they are now included in the README of digest-cache-tools
- Add digest cache event notifier
- Drop digest_cache_was_reset(), and send instead to asynchronous
  notifications
- Fix digest_cache LSM Kconfig style issues (suggested by Randy Dunlap)
- Propagate digest cache reset to directory entries
- Destroy per directory entry mutex
- Introduce RESET_USER bit, to clear the dig_user pointer on
  set/removexattr
- Replace 'file content' with 'file data' (suggested by Mimi)
- Introduce per digest cache mutex and replace verif_data_lock spinlock
- Track changes of security.digest_list xattr
- Stop tracking file_open and use file_release instead also for file writes
- Add error messages in digest_cache_create()
- Load/unload testing kernel module automatically during execution of test
- Add tests for digest cache event notifier
- Add test for ftruncate()
- Remove DIGEST_CACHE_RESET_PREFETCH_BUF command in test and clear the
  buffer on read instead

v2:
- Include the TLV parser in this patch set (from user asymmetric keys and
  signatures)
- Move from IMA and make an independent LSM
- Remove IMA-specific stuff from this patch set
- Add per algorithm hash table
- Expect all digest lists to be in the same directory and allow changing
  the default directory
- Support digest lookup on directories, when there is no
  security.digest_list xattr
- Add seq num to digest list file name, to impose ordering on directory
  iteration
- Add a new data type DIGEST_LIST_ENTRY_DATA for the nested data in the
  tlv digest list format
- Add the concept of verification data attached to digest caches
- Add the reset mechanism to track changes on digest lists and directory
  containing the digest lists
- Add kernel selftests

v1:
- Add documentation in Documentation/security/integrity-digest-cache.rst
- Pass the mask of IMA actions to digest_cache_alloc()
- Add a reference count to the digest cache
- Remove the path parameter from digest_cache_get(), and rely on the
  reference count to avoid the digest cache disappearing while being used
- Rename the dentry_to_check parameter of digest_cache_get() to dentry
- Rename digest_cache_get() to digest_cache_new() and add
  digest_cache_get() to set the digest cache in the iint of the inode for
  which the digest cache was requested
- Add dig_owner and dig_user to the iint, to distinguish from which inode
  the digest cache was created from, and which is using it; consequently it
  makes the digest cache usable to measure/appraise other digest caches
  (support not yet enabled)
- Add dig_owner_mutex and dig_user_mutex to serialize accesses to dig_owner
  and dig_user until they are initialized
- Enforce strong synchronization and make the contenders wait until
  dig_owner and dig_user are assigned to the iint the first time
- Move checking IMA actions on the digest list earlier, and fail if no
  action were performed (digest cache not usable)
- Remove digest_cache_put(), not needed anymore with the introduction of
  the reference count
- Fail immediately in digest_cache_lookup() if the digest algorithm is
  not set in the digest cache
- Use 64 bit mask for IMA actions on the digest list instead of 8 bit
- Return NULL in the inline version of digest_cache_get()
- Use list_add_tail() instead of list_add() in the iterator
- Copy the digest list path to a separate buffer in digest_cache_iter_dir()
- Use digest list parsers verified with Frama-C
- Explicitly disable (for now) the possibility in the IMA policy to use the
  digest cache to measure/appraise other digest lists
- Replace exit(<value>) with return <value> in manage_digest_lists.c

Roberto Sassu (20):
  lib: Add TLV parser
  module: Introduce ksys_finit_module()
  fs: Introduce the Integrity Digest Cache
  digest_cache: Add nesting mechanism
  digest_cache: Create digest caches
  digest_cache: Initialize digest caches
  digest_cache: Add sysfs interface
  digest_cache: Add hash tables and operations
  digest_cache: Allow registration of digest list parsers
  digest_cache: Parse tlv digest lists
  digest_cache: Populate the digest cache from a digest list
  digest_cache: Add management of verification data
  digest_cache: Add support for directories
  digest_cache: Optimize digest lookup for directory digest caches
  digest_cache: Prefetch digest lists if requested
  digest_cache: Reset digest cache on file/directory change
  digest_cache: Track digest lookup results
  selftests/digest_cache: Add kernel module for selftests
  selftests/digest_cache: Add selftests for the Integrity Digest Cache
  docs: Add documentation and admin guide of the Integrity Digest Cache

 .../ABI/testing/sysfs-kernel-digest_cache     |   21 +
 Documentation/admin-guide/digest_cache.rst    |  103 +
 Documentation/admin-guide/index.rst           |    1 +
 .../filesystems/digest_cache/api.rst          |  173 ++
 .../filesystems/digest_cache/digest_list.rst  |   80 +
 .../digest_cache/high_level_design.rst        | 1263 +++++++++
 .../filesystems/digest_cache/index.rst        |   18 +
 .../filesystems/digest_cache/intro.rst        |   58 +
 .../digest_cache/low_level_design.rst         | 1983 ++++++++++++++
 .../filesystems/digest_cache/performance.rst  |  341 +++
 .../digest_cache/practical_examples.rst       |  318 +++
 .../filesystems/digest_cache/use_cases.rst    |  350 +++
 Documentation/filesystems/index.rst           |    1 +
 MAINTAINERS                                   |   19 +
 fs/Kconfig                                    |    2 +
 fs/Makefile                                   |    1 +
 fs/digest_cache/Kconfig                       |   69 +
 fs/digest_cache/Makefile                      |    9 +
 fs/digest_cache/dir.c                         |  442 ++++
 fs/digest_cache/htable.c                      |  589 +++++
 fs/digest_cache/internal.h                    |  415 +++
 fs/digest_cache/main.c                        |  694 +++++
 fs/digest_cache/modsig.c                      |   67 +
 fs/digest_cache/new.c                         |  215 ++
 fs/digest_cache/parsers.c                     |  308 +++
 fs/digest_cache/parsers/tlv.c                 |  445 ++++
 fs/digest_cache/populate.c                    |  131 +
 fs/digest_cache/reset.c                       |  220 ++
 fs/digest_cache/result.c                      |  345 +++
 fs/digest_cache/sysfs.c                       |  128 +
 fs/digest_cache/verif.c                       |  210 ++
 include/linux/digest_cache.h                  |  195 ++
 include/linux/kernel_read_file.h              |    1 +
 include/linux/syscalls.h                      |   10 +
 include/linux/tlv_parser.h                    |   33 +
 include/uapi/linux/tlv_digest_list.h          |   62 +
 include/uapi/linux/tlv_parser.h               |   42 +
 include/uapi/linux/xattr.h                    |    9 +
 kernel/module/main.c                          |   51 +-
 lib/Kconfig                                   |    3 +
 lib/Makefile                                  |    1 +
 lib/tlv_parser.c                              |   74 +
 security/ipe/hooks.c                          |    4 +
 security/selinux/hooks.c                      |    4 +-
 tools/testing/selftests/Makefile              |    1 +
 .../testing/selftests/digest_cache/.gitignore |    1 +
 tools/testing/selftests/digest_cache/Makefile |   22 +
 .../testing/selftests/digest_cache/all_test.c | 2327 +++++++++++++++++
 tools/testing/selftests/digest_cache/common.c |   18 +
 tools/testing/selftests/digest_cache/common.h |  147 ++
 .../selftests/digest_cache/common_user.c      |   83 +
 .../selftests/digest_cache/common_user.h      |   39 +
 tools/testing/selftests/digest_cache/config   |    5 +
 .../selftests/digest_cache/generators.c       |  261 ++
 .../selftests/digest_cache/generators.h       |   45 +
 .../selftests/digest_cache/testmod/Makefile   |   16 +
 .../selftests/digest_cache/testmod/kern.c     |  737 ++++++
 57 files changed, 13198 insertions(+), 12 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-digest_cache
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
 create mode 100644 fs/digest_cache/Kconfig
 create mode 100644 fs/digest_cache/Makefile
 create mode 100644 fs/digest_cache/dir.c
 create mode 100644 fs/digest_cache/htable.c
 create mode 100644 fs/digest_cache/internal.h
 create mode 100644 fs/digest_cache/main.c
 create mode 100644 fs/digest_cache/modsig.c
 create mode 100644 fs/digest_cache/new.c
 create mode 100644 fs/digest_cache/parsers.c
 create mode 100644 fs/digest_cache/parsers/tlv.c
 create mode 100644 fs/digest_cache/populate.c
 create mode 100644 fs/digest_cache/reset.c
 create mode 100644 fs/digest_cache/result.c
 create mode 100644 fs/digest_cache/sysfs.c
 create mode 100644 fs/digest_cache/verif.c
 create mode 100644 include/linux/digest_cache.h
 create mode 100644 include/linux/tlv_parser.h
 create mode 100644 include/uapi/linux/tlv_digest_list.h
 create mode 100644 include/uapi/linux/tlv_parser.h
 create mode 100644 lib/tlv_parser.c
 create mode 100644 tools/testing/selftests/digest_cache/.gitignore
 create mode 100644 tools/testing/selftests/digest_cache/Makefile
 create mode 100644 tools/testing/selftests/digest_cache/all_test.c
 create mode 100644 tools/testing/selftests/digest_cache/common.c
 create mode 100644 tools/testing/selftests/digest_cache/common.h
 create mode 100644 tools/testing/selftests/digest_cache/common_user.c
 create mode 100644 tools/testing/selftests/digest_cache/common_user.h
 create mode 100644 tools/testing/selftests/digest_cache/config
 create mode 100644 tools/testing/selftests/digest_cache/generators.c
 create mode 100644 tools/testing/selftests/digest_cache/generators.h
 create mode 100644 tools/testing/selftests/digest_cache/testmod/Makefile
 create mode 100644 tools/testing/selftests/digest_cache/testmod/kern.c

-- 
2.43.0

