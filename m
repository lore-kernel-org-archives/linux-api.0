Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936662;
	b=kDpmRgQEBz4grjqkuWpHtkNdwHf/mIgXZrhF8NJaJAgYf47hTSUJ0spU7J2YYXXtXQ+t
	 1r0JCAwafMLsJ/mOqdiUQqnPkWOZaP0INzi/vE+ItDVY3pUITmI3QgW2MV4QUnZeKPxH2
	 8ZbjVIuy7vc/zqUHlRPq+B/xU7w8thaCCDuiUEKgvwZmBGObtuMiZv/G+HI3UNVu1ptu1
	 onb/wNNz4NCuiDK+jYfgv76rPiwpiRkotsaMbs3YA5Y+ui/q56/kOITghPdBwVaHYFcbU
	 7tbxGKkliTmN+T6gz2tIiFowRT5sJmiUiBhbSth48uTf8XaS4kcWOIUMH52jPEZ9LEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936662;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YiQf+Y/yBsP8+wEfJTGIuXFPRyiVsxwRFBhAhcPe0X0=;
	b=ZwbLSbx6WFOh3xNFMAG95r88kzryOjMQgsecXfcV8FkmpgbtjIGH+B0xkIxAXzptzO4t
	 ODZXnWxlG15Vf2rsbNXvGAOiXRmputMdK1PyWdBOOgf2e/sqEEPLQHfM+j9xKYOthV8dA
	 3hAN9Bam46w3ea9Zl70tMOVAiwzGCk1l3ripYPsoeyp3slAlj4rMenIMacA4CA+rqI56q
	 55bfXYjMMCFGKOUOmVM6sXrgnbKOr4GNgSUzspz6x+Evy3M74qaySiXhAWXB8FEs9szUO
	 iL9vI371dmO3s/ic6B2W378Z0feqAUcR/2A+HVLSWNa8nSDbm5miWI8fF8bxkKmJ1Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB7F606A325;
	Thu, 10 Dec 2026 21:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB7F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jllXx5hp1zpTm3;
	Fri, 11 Dec 2026 05:03:13 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id D86104055F;
	Fri, 11 Dec 2026 05:04:17 +0800 (CST)
Received: from [10.81.204.128] (unknown [10.81.204.128])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0Dm7Wa4ExtrczQMAA--.16261S2;
	Thu, 10 Dec 2026 22:04:17 +0100 (CET)
Message-ID: <2b733f25-f6f2-4b21-8925-6a26c98c4285@huaweicloud.com>
Date: Thu, 10 Dec 2026 22:03:50 +0100
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 03/20] fs: Introduce the Integrity Digest Cache
To: Jan Kara <jack@suse.cz>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 viro@zeniv.linux.org.uk, brauner@kernel.org, mcgrof@kernel.org,
 petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com,
 atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org,
 paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com,
 stephen.smalley.work@gmail.com, omosnacek@gmail.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-api@vger.kernel.org,
 linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org,
 selinux@vger.kernel.org, linux-kselftest@vger.kernel.org,
 bpf@vger.kernel.org, zohar@linux.ibm.com, dmitry.kasatkin@gmail.com,
 eric.snowberg@oracle.com, linux-integrity@vger.kernel.org,
 pbrobinson@gmail.com, zbyszek@in.waw.pl, hch@lst.de, mjg59@srcf.ucam.org,
 pmatilai@redhat.com, jannh@google.com, dhowells@redhat.com,
 jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com,
 lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net,
 Roberto Sassu <roberto.sassu@huawei.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <lf2zt2bdibk7dno5vapw55vxk6scvftwcwgcftdrorajgom6cx@hh4xjowhs2ak>
Content-Language: en-US
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
In-Reply-To: <lf2zt2bdibk7dno5vapw55vxk6scvftwcwgcftdrorajgom6cx@hh4xjowhs2ak>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:2hC2B0Dm7Wa4ExtrczQMAA--.16261S2
X-Coremail-Antispam: 1UD129KBjvAXoW3uFyfXryruFW8ur48GF4UJwb_yoW8Cw4xXo
	ZYyF47Jw48KFyUZFs8CF97Ca4Uu3ZY9w1xAF4kJryUZ3W0va4UGa4DGF1DXFW3Jr18KrZ7
	Aa48X3y5JFWUXr93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUY47kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4
	AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4
	IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kK
	e7AKxVWrXVW3AwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Wrv_
	Gr1UMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6x
	kF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AK
	xVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU0EksDUUUUU==
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAJDWsaHmt2tgAAsC

On 12/10/2026 6:01 PM, Jan Kara wrote:
> On Mon 07-12-26 15:53:05, Roberto Sassu wrote:
>> From: Roberto Sassu <roberto.sassu@huawei.com>
>>
>> Introduce the Integrity Digest Cache, a component that extracts a set of
>> reference digests from a file called digest list, and allows its users
>> (e.g. security modules) to query a digest among those reference digests for
>> a given inode. The Integrity Digest Cache then determines which digest list
>> to use depending on the default path plus the last component stored in the
>> trusted.digest_cache.list xattr of that inode (optional).
>>
>> Introduce the digest_cache structure, to store in a subsequent patch a set
>> of hash tables (one per algorithm and digest type) containing the reference
>> digests. For now, store the full path of the digest list the digests were
>> extracted from, a reference count, a serial number, a sequence number for
>> invalidation on global changes, and an RCU head to free the digest cache
>> after a grace period, for the lookups by serial under RCU.
>>
>> Introduce the digest_cache_mark structure, to reference the digest_cache
>> structures from the inodes, by leveraging the inode marks of fsnotify. The
>> dig_owner pointer is set if the inode is the one reference digests are
>> extracted from. The dig_mutex mutex protects its check and assignment.
>>
>> Introduce a new fsnotify group for the Integrity Digest Cache-specific
>> inode marks, and allocate it at module init. Register the fsnotify group
>> operations, and set digest_cache_free_mark() as implementation of the
>> free_mark method, to release the digest_cache reference when an inode is
>> evicted, unlinked or the filesystem is unmounted. Define the mark mask in a
>> subsequent patch.
>>
>> Introduce digest_cache_get_mark() to get a digest_cache_mark structure for
>> a given inode, and allocate it if the alloc parameter is true (the mark
>> does not pin the inode). Since there is a window between checking the mark
>> and adding it, handle the -EEXIST error when adding own mark by giving up
>> on it and by fetching the existing mark. Introduce also
>> digest_cache_put_mark() to release the returned reference.
>>
>> Allocate the digest_cache_mark structures from a dedicated kmem cache,
>> created at module init, so that their size is not rounded up to the next
>> kmalloc size, since there can be many of them (up to one per inode).
>>
>> Finally, introduce the digest_cache_ref/unref() helpers for increasing
>> and decreasing the digest_cache reference count, and
>> digest_cache_put/free() to release a reference and free the digest cache if
>> the released reference is the last. Export digest_cache_put() to the public
>> Debug API.
>>
>> digest_cache_ref/unref() and digest_cache_put() are wrappers of the same
>> functions with underscore prepended, passing the additional information
>> about the caller and line, to diagnose reference count imbalances.
>> Introduce also the digest_cache_ref_not_zero() variant, to grab a digest
>> cache reference if it is not going to be freed.
>>
>> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> 
> AFAICS this just uses fsnotify subsystem as way to attach some arbitrary
> information you need to the inode. That looks like a hack. Why don't you
> just have some hash table indexed say by the inode pointer where you store
> these digest_cache structures? And you'd just need to get some notification
> about inode being freed so that you can release your entry in the digest
> cache but that's something that should be quite easy to arrange for...

Inode eviction is not the only event the Integrity Digest Cache needs to 
be notified about. Any change to a digest list, to a digest list 
directory, or to the label (trusted.digest_cache.list xattr) of the file 
being verified needs to be taken into account, to invalidate the query 
results cached for the users of the Integrity Digest Cache (e.g. IMA). 
fsnotify seems to fit well for this purpose.

Also, from a quick search, it seems that embedding private data in the 
mark is what audit does, as an in-kernel user of fsnotify.

Thanks

Roberto

>> ---
>>   MAINTAINERS                  |   7 ++
>>   fs/Kconfig                   |   2 +
>>   fs/Makefile                  |   1 +
>>   fs/digest_cache/Kconfig      |  13 +++
>>   fs/digest_cache/Makefile     |   7 ++
>>   fs/digest_cache/internal.h   | 140 +++++++++++++++++++++++++++++
>>   fs/digest_cache/main.c       | 169 +++++++++++++++++++++++++++++++++++
>>   include/linux/digest_cache.h |  29 ++++++
>>   8 files changed, 368 insertions(+)
>>   create mode 100644 fs/digest_cache/Kconfig
>>   create mode 100644 fs/digest_cache/Makefile
>>   create mode 100644 fs/digest_cache/internal.h
>>   create mode 100644 fs/digest_cache/main.c
>>   create mode 100644 include/linux/digest_cache.h
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index f5ef90c79030..164a6bb12565 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -10652,6 +10652,13 @@ F:	Documentation/power/freezing-of-tasks.rst
>>   F:	include/linux/freezer.h
>>   F:	kernel/freezer.c
>>   
>> +FS: INTEGRITY DIGEST CACHE
>> +M:	Roberto Sassu <roberto.sassu@huawei.com>
>> +L:	linux-fsdevel@vger.kernel.org
>> +S:	Maintained
>> +F:	fs/digest_cache/
>> +F:	include/linux/digest_cache.h
>> +
>>   FSCRYPT: FILE SYSTEM LEVEL ENCRYPTION SUPPORT
>>   M:	Eric Biggers <ebiggers@kernel.org>
>>   M:	Theodore Y. Ts'o <tytso@mit.edu>
>> diff --git a/fs/Kconfig b/fs/Kconfig
>> index e05917adcd60..1754a3adf37a 100644
>> --- a/fs/Kconfig
>> +++ b/fs/Kconfig
>> @@ -125,6 +125,8 @@ source "fs/verity/Kconfig"
>>   
>>   source "fs/notify/Kconfig"
>>   
>> +source "fs/digest_cache/Kconfig"
>> +
>>   source "fs/quota/Kconfig"
>>   
>>   source "fs/autofs/Kconfig"
>> diff --git a/fs/Makefile b/fs/Makefile
>> index 055dfc23d82b..4d712fee2ff4 100644
>> --- a/fs/Makefile
>> +++ b/fs/Makefile
>> @@ -31,6 +31,7 @@ obj-$(CONFIG_AIO)               += aio.o
>>   obj-$(CONFIG_FS_DAX)		+= dax.o
>>   obj-$(CONFIG_FS_ENCRYPTION)	+= crypto/
>>   obj-$(CONFIG_FS_VERITY)		+= verity/
>> +obj-$(CONFIG_INTEGRITY_DIGEST_CACHE)	+= digest_cache/
>>   obj-$(CONFIG_FILE_LOCKING)      += locks.o
>>   obj-$(CONFIG_BINFMT_MISC)	+= binfmt_misc.o
>>   obj-$(CONFIG_BINFMT_MISC_BPF)	+= binfmt_misc_bpf.o
>> diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
>> new file mode 100644
>> index 000000000000..6748cab485d6
>> --- /dev/null
>> +++ b/fs/digest_cache/Kconfig
>> @@ -0,0 +1,13 @@
>> +# SPDX-License-Identifier: GPL-2.0 OR MIT
>> +config INTEGRITY_DIGEST_CACHE
>> +	bool "Integrity Digest Cache"
>> +	select FSNOTIFY
>> +	help
>> +	  This option enables a new component able to maintain a per inode cache
>> +	  of reference digests extracted from digest list files. It allows its
>> +	  users to query a digest for a given inode and to make a decision upon
>> +	  the query result.
>> +
>> +	  Digests can be extracted from supported data formats (e.g. a
>> +	  TLV-based format). Support for more formats can be added through
>> +	  third-party kernel modules.
>> diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
>> new file mode 100644
>> index 000000000000..e79adb6b2b89
>> --- /dev/null
>> +++ b/fs/digest_cache/Makefile
>> @@ -0,0 +1,7 @@
>> +# SPDX-License-Identifier: GPL-2.0 OR MIT
>> +#
>> +# Makefile for building the Integrity Digest Cache.
>> +
>> +obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
>> +
>> +digest_cache-y := main.o
>> diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
>> new file mode 100644
>> index 000000000000..af61548d7a35
>> --- /dev/null
>> +++ b/fs/digest_cache/internal.h
>> @@ -0,0 +1,140 @@
>> +/* SPDX-License-Identifier: GPL-2.0 OR MIT */
>> +/*
>> + * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
>> + *
>> + * Author: Roberto Sassu <roberto.sassu@huawei.com>
>> + *
>> + * Internal header of the Integrity Digest Cache.
>> + */
>> +
>> +#ifndef _DIGEST_CACHE_INTERNAL_H
>> +#define _DIGEST_CACHE_INTERNAL_H
>> +
>> +#include <linux/fsnotify_backend.h>
>> +#include <linux/digest_cache.h>
>> +
>> +/**
>> + * struct digest_cache - Digest cache
>> + * @rcu: RCU head for freeing the digest cache after the grace period
>> + * @ref_count: Number of references to the digest cache
>> + * @path_str: Path of the digest list the digest cache was created from
>> + * @serial: Serial number
>> + * @seq_num: Sequence number for global changes
>> + *
>> + * This structure represents a cache of digests extracted from a digest list.
>> + */
>> +struct digest_cache {
>> +	struct rcu_head rcu;
>> +	refcount_t ref_count;
>> +	char *path_str;
>> +	u64 serial;
>> +	u64 seq_num;
>> +};
>> +
>> +/**
>> + * struct digest_cache_mark - Digest cache pointer in the inode mark
>> + * @mark: Filesystem mark
>> + * @dig_owner: Digest cache created from this inode
>> + * @dig_mutex: Protects the other fields except for @mark
>> + *
>> + * This structure contains a reference to the created digest cache, protected
>> + * by a mutex.
>> + */
>> +struct digest_cache_mark {
>> +	struct fsnotify_mark mark;
>> +	struct digest_cache *dig_owner;
>> +	struct mutex dig_mutex;
>> +};
>> +
>> +extern struct fsnotify_group *digest_cache_group;
>> +
>> +/**
>> + * digest_cache_mark_inode - Get digest cache mark from inode
>> + * @inode_mark: Inode fsnotify mark
>> + *
>> + * This function gets the digest cache mark from the inode fsnotify mark.
>> + *
>> + * Return: The digest cache mark.
>> + */
>> +static inline struct digest_cache_mark *
>> +digest_cache_mark_inode(struct fsnotify_mark *inode_mark)
>> +{
>> +	return container_of(inode_mark, struct digest_cache_mark, mark);
>> +}
>> +
>> +/**
>> + * digest_cache_put_mark - Put digest cache mark
>> + * @dig_mark: Digest cache fsnotify mark
>> + *
>> + * Release a digest cache mark.
>> + */
>> +static inline void digest_cache_put_mark(struct digest_cache_mark *dig_mark)
>> +{
>> +	fsnotify_put_mark(&dig_mark->mark);
>> +}
>> +
>> +/**
>> + * _digest_cache_ref - Increase the digest cache reference count
>> + * @digest_cache: Digest cache
>> + * @caller: Calling function
>> + * @line: Line in the source file of the function call
>> + * @not_zero: Increment only if the counter didn't reach zero.
>> + *
>> + * This function increases the reference count of the passed digest cache.
>> + *
>> + * Return: The passed digest cache, or NULL if @not_zero is true and the
>> + *	   reference count is zero.
>> + */
>> +static inline struct digest_cache *
>> +_digest_cache_ref(struct digest_cache *digest_cache, const char *caller,
>> +		  int line, bool not_zero)
>> +{
>> +	if (not_zero) {
>> +		if (!refcount_inc_not_zero(&digest_cache->ref_count))
>> +			return NULL;
>> +	} else {
>> +		refcount_inc(&digest_cache->ref_count);
>> +	}
>> +
>> +	pr_debug("Ref (+) digest cache %s:%llu (ref count: %d, [%s:%d])\n",
>> +		 digest_cache->path_str, digest_cache->serial,
>> +		 refcount_read(&digest_cache->ref_count), caller, line);
>> +	return digest_cache;
>> +}
>> +
>> +/**
>> + * _digest_cache_unref - Decrease the digest cache reference count
>> + * @digest_cache: Digest cache
>> + * @caller: Calling function
>> + * @line: Line in the source file of the function call
>> + *
>> + * This function decreases the reference count of the passed digest cache.
>> + *
>> + * Return: The passed digest cache if ref. count becomes zero, NULL otherwise.
>> + */
>> +static inline struct digest_cache *
>> +_digest_cache_unref(struct digest_cache *digest_cache, const char *caller,
>> +		    int line)
>> +{
>> +	bool ref_is_zero;
>> +
>> +	/* Unreliable ref. count, but cannot decrement before print (UAF). */
>> +	pr_debug("Ref (-) digest cache %s:%llu (ref count: %d [%s:%d])\n",
>> +		 digest_cache->path_str, digest_cache->serial,
>> +		 refcount_read(&digest_cache->ref_count) - 1, caller, line);
>> +
>> +	ref_is_zero = refcount_dec_and_test(&digest_cache->ref_count);
>> +	return (ref_is_zero) ? digest_cache : NULL;
>> +}
>> +
>> +#define digest_cache_ref(cache) \
>> +	_digest_cache_ref(cache, __func__, __LINE__, false)
>> +#define digest_cache_ref_not_zero(cache) \
>> +	_digest_cache_ref(cache, __func__, __LINE__, true)
>> +#define digest_cache_unref(cache) _digest_cache_unref(cache, __func__, __LINE__)
>> +
>> +/* main.c */
>> +struct digest_cache_mark *digest_cache_get_mark(struct inode *inode,
>> +						bool alloc);
>> +
>> +#endif /* _DIGEST_CACHE_INTERNAL_H */
>> diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
>> new file mode 100644
>> index 000000000000..78d062b0e324
>> --- /dev/null
>> +++ b/fs/digest_cache/main.c
>> @@ -0,0 +1,169 @@
>> +// SPDX-License-Identifier: GPL-2.0 OR MIT
>> +/*
>> + * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
>> + *
>> + * Author: Roberto Sassu <roberto.sassu@huawei.com>
>> + *
>> + * Implement the main code of the Integrity Digest Cache.
>> + */
>> +
>> +#define pr_fmt(fmt) "digest_cache: "fmt
>> +
>> +#include <linux/module.h>
>> +#include "internal.h"
>> +
>> +struct fsnotify_group *digest_cache_group __ro_after_init;
>> +static struct kmem_cache *digest_cache_mark_cachep __ro_after_init;
>> +
>> +/**
>> + * digest_cache_get_mark - Get/set digest cache mark
>> + * @inode: Inode the digest cache mark is obtained from/set to
>> + * @alloc: Whether or not the digest cache mark should be allocated
>> + *
>> + * This function attempts to get the Integrity Digest Cache-specific inode
>> + * fsnotify mark. If not present and @alloc is true, allocate, initialize and
>> + * add one. The reference must be released by calling fsnotify_put_mark().
>> + *
>> + * Since there is a window between getting and adding a mark, it can happen that
>> + * a mark already exists when trying to add one. In that case, put the
>> + * constructed one and use the added one. Otherwise, return the added mark.
>> + *
>> + * Return: A digest_cache_mark structure if found/allocated, NULL otherwise.
>> + */
>> +struct digest_cache_mark *digest_cache_get_mark(struct inode *inode, bool alloc)
>> +{
>> +	struct fsnotify_mark *inode_mark;
>> +	struct digest_cache_mark *dig_mark;
>> +	int ret;
>> +
>> +	if (!digest_cache_group)
>> +		return NULL;
>> +
>> +	inode_mark = fsnotify_find_inode_mark(inode, digest_cache_group);
>> +	if (inode_mark)
>> +		return digest_cache_mark_inode(inode_mark);
>> +
>> +	if (!alloc)
>> +		return NULL;
>> +
>> +	dig_mark = kmem_cache_zalloc(digest_cache_mark_cachep, GFP_KERNEL);
>> +	if (!dig_mark)
>> +		return NULL;
>> +
>> +	mutex_init(&dig_mark->dig_mutex);
>> +
>> +	fsnotify_init_mark(&dig_mark->mark, digest_cache_group);
>> +	dig_mark->mark.flags |= FSNOTIFY_MARK_FLAG_NO_IREF;
>> +
>> +	ret = fsnotify_add_inode_mark(&dig_mark->mark, inode, 0);
>> +	if (!ret)
>> +		return dig_mark;
>> +
>> +	fsnotify_put_mark(&dig_mark->mark);
>> +
>> +	if (ret != -EEXIST)
>> +		return NULL;
>> +
>> +	inode_mark = fsnotify_find_inode_mark(inode, digest_cache_group);
>> +	if (!inode_mark)
>> +		return NULL;
>> +
>> +	return digest_cache_mark_inode(inode_mark);
>> +}
>> +
>> +/**
>> + * digest_cache_free - Free all memory occupied by the digest cache
>> + * @digest_cache: Digest cache
>> + *
>> + * This function frees the memory occupied by the digest cache.
>> + */
>> +static void digest_cache_free(struct digest_cache *digest_cache)
>> +{
>> +	pr_debug("Freed digest cache %s:%llu\n", digest_cache->path_str,
>> +		 digest_cache->serial);
>> +	kfree(digest_cache->path_str);
>> +	kfree_rcu(digest_cache, rcu);
>> +}
>> +
>> +/**
>> + * _digest_cache_put - Release a digest cache reference
>> + * @digest_cache: Digest cache
>> + * @caller: Calling function
>> + * @line: Line in the source file of the function call
>> + *
>> + * This function decrements the reference count of the digest cache passed as
>> + * argument. If the reference count reaches zero, it calls digest_cache_free()
>> + * to free the digest cache.
>> + */
>> +static void _digest_cache_put(struct digest_cache *digest_cache,
>> +			      const char *caller, int line)
>> +{
>> +	struct digest_cache *to_free;
>> +
>> +	to_free = _digest_cache_unref(digest_cache, caller, line);
>> +	if (!to_free)
>> +		return;
>> +
>> +	digest_cache_free(to_free);
>> +}
>> +
>> +/**
>> + * digest_cache_put - Release a digest cache reference
>> + * @digest_cache: Digest cache
>> + *
>> + * Call _digest_cache_put() with the caller information.
>> + */
>> +void digest_cache_put(struct digest_cache *digest_cache)
>> +{
>> +	_digest_cache_put(digest_cache, __func__, __LINE__);
>> +}
>> +EXPORT_SYMBOL_GPL(digest_cache_put);
>> +
>> +/**
>> + * digest_cache_free_mark - free mark and release the digest cache reference
>> + * @inode_mark: Inode fsnotify mark
>> + *
>> + * On inode eviction/unlink/fs unmount, this function releases the reference
>> + * to the digest cache stored in the digest_cache_mark structure, and puts the
>> + * digest_cache_mark itself.
>> + */
>> +static void digest_cache_free_mark(struct fsnotify_mark *inode_mark)
>> +{
>> +	struct digest_cache_mark *dig_mark;
>> +
>> +	dig_mark = digest_cache_mark_inode(inode_mark);
>> +	mutex_destroy(&dig_mark->dig_mutex);
>> +	if (dig_mark->dig_owner)
>> +		digest_cache_put(dig_mark->dig_owner);
>> +
>> +	kmem_cache_free(digest_cache_mark_cachep, dig_mark);
>> +}
>> +
>> +static const struct fsnotify_ops digest_cache_fsnotify_ops = {
>> +	.free_mark = digest_cache_free_mark,
>> +};
>> +
>> +/**
>> + * digest_cache_do_init - Initialize the Integrity Digest Cache
>> + *
>> + * This function initializes the Integrity Digest Cache.
>> + */
>> +static int __init digest_cache_do_init(void)
>> +{
>> +	struct fsnotify_group *new_group;
>> +
>> +	digest_cache_mark_cachep = KMEM_CACHE(digest_cache_mark, SLAB_PANIC);
>> +
>> +	new_group = fsnotify_alloc_group(&digest_cache_fsnotify_ops, 0);
>> +	if (IS_ERR(new_group))
>> +		return PTR_ERR(new_group);
>> +
>> +	digest_cache_group = new_group;
>> +	return 0;
>> +}
>> +
>> +module_init(digest_cache_do_init);
>> +
>> +MODULE_AUTHOR("Roberto Sassu <roberto.sassu@huawei.com>");
>> +MODULE_DESCRIPTION("Integrity Digest Cache module for digest lookup");
>> +MODULE_LICENSE("Dual MIT/GPL");
>> diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
>> new file mode 100644
>> index 000000000000..5bf562d10c6a
>> --- /dev/null
>> +++ b/include/linux/digest_cache.h
>> @@ -0,0 +1,29 @@
>> +/* SPDX-License-Identifier: GPL-2.0 OR MIT */
>> +/*
>> + * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
>> + *
>> + * Author: Roberto Sassu <roberto.sassu@huawei.com>
>> + *
>> + * Public API of the Integrity Digest Cache.
>> + */
>> +
>> +#ifndef _LINUX_DIGEST_CACHE_H
>> +#define _LINUX_DIGEST_CACHE_H
>> +
>> +#include <linux/fs.h>
>> +#include <crypto/hash_info.h>
>> +
>> +struct digest_cache;
>> +
>> +#ifdef CONFIG_INTEGRITY_DIGEST_CACHE
>> +/* Debug API */
>> +void digest_cache_put(struct digest_cache *digest_cache);
>> +
>> +#else
>> +
>> +static inline void digest_cache_put(struct digest_cache *digest_cache)
>> +{
>> +}
>> +
>> +#endif /* CONFIG_INTEGRITY_DIGEST_CACHE */
>> +#endif /* _LINUX_DIGEST_CACHE_H */
>> -- 
>> 2.43.0
>>

