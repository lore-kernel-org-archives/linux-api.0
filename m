Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922113;
	b=VwRrPWoij1XquJRaYUYSx7fcvsaDODDvnlNQZ7c/31nWdv0fd+J8FbsWa9/QunaTYtMx
	 zAG4orGTidGB2nIsY1fynfsY1+zNX+gJV8fBWjsU3OiPcA2bX7GIltqvF9FPlWXzA/V6w
	 aBqHoGEkIIQspIr342A9S647TR2e+mgo1e6MV692X8lbpSy9/UJk+AgF3t8t1bqdV+9sU
	 147fYhWj07OfuI2t7d+xJDfAVwfd6n/l2kNcYqLrp3NS8tfEVrkVCXxXo1P5td61USD1t
	 sb+WlvSarKSMj39DNhFwRnJMG+UXe+oDKGiDNhY706YqN/IQui8k9wQdSvFWDhfgDyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922113;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=BL1KrhB2UeH44FAfHboGTfpNpQQf34EtBl/73/b4IoE=;
	b=gDcUNzJofB8LrHn4+K5EgcdvI3z/xTDsFLhPQcdyLz6PQAcYGfKNgX4VVMlvwnmG97iv
	 8di2AdgBaA+zlQIjoxlPi4egwBEr656y1McnzG/aGBsA1Nag3A78ZBKPPRzUtxUM2Kplp
	 VCc57+M3bftRkZIcH3Os6WQjDkLqjDuGUdlrmQet6Sqq0yHRJPFWmTCjACBaC6cXOqcaT
	 62BrBuWranhcHpBSyAIXiyyn+c9wiBnk+jDQvJcbG7YZwNtf5wpl2iP6xGT7y17SDXu6V
	 yxZll2Ae2GEAyxLUH5HZ/Thpzt4AK2AL3VaVuuLN3FSXai782s1TnxZz4YBlAe3kQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="m/hh+skz";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ml9hhmhF;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=RKm6uXtp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zIavIv8g;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97145606A33C;
	Thu, 10 Dec 2026 17:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97145606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=m/hh+skz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ml9hhmhF;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=RKm6uXtp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zIavIv8g
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id CA93233681;
	Thu, 10 Dec 2026 17:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796922100; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BL1KrhB2UeH44FAfHboGTfpNpQQf34EtBl/73/b4IoE=;
	b=m/hh+skzad931XVNPGG4EzGbcY9ycBNYKyR3euY5hgbWscJJDMd5ED9D8BQgkSxl/BlMS2
	vvbgJLNRijMXD/vrscMil6r2C3MQeq4k8i7vAa6jxlkVS0ttOv7ENRQfwTmgVUOxUP5C3G
	Ac+WbQmREOijFNevZVqxK+yUGBHoOGQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796922100;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BL1KrhB2UeH44FAfHboGTfpNpQQf34EtBl/73/b4IoE=;
	b=ml9hhmhF6taUXmnmsyUhe9/ctNAeV8PC7v/SfgInKPhiPsIQoIKdfx3b64nNSbxtP6JW1/
	i/1uNcTn+OBt7xCw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=RKm6uXtp;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=zIavIv8g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796922098; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BL1KrhB2UeH44FAfHboGTfpNpQQf34EtBl/73/b4IoE=;
	b=RKm6uXtpmnXkphzh06yTOG+/X8lKmm0c17iL5KhSwDYp7gvb2ZAvlR7fbh9t+EBYcN6GiI
	L+NEQvT9ZjLs1dAH06tbHe/O9zMYOuohysYaxDK5T94AdQzLZGGT+ORwBhjPYszWcZ9aK3
	/IBmK1QlO6iNbDmu3w/bzM5rWUXcTHc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796922098;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BL1KrhB2UeH44FAfHboGTfpNpQQf34EtBl/73/b4IoE=;
	b=zIavIv8gvaolauPszxT4Xy+UQdydDJ6Y1d32umKyo4QupbMCUJy4F65g0THVR+qJeZIIYd
	mVVINL0BJPgcvEAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7E0DB13527;
	Thu, 10 Dec 2026 17:01:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id bme/FvLaGmuGCwAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 10 Dec 2026 17:01:38 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 0F3CDCA114; Thu, 10 Dec 2026 18:01:38 +0100 (CET)
Date: Thu, 10 Dec 2026 18:01:38 +0100
From: Jan Kara <jack@suse.cz>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, paul@paul-moore.com, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, 
	eric.snowberg@oracle.com, linux-integrity@vger.kernel.org, pbrobinson@gmail.com, 
	zbyszek@in.waw.pl, hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, 
	jannh@google.com, dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, 
	petr.vorel@gmail.com, lennart@poettering.net, kgold@linux.ibm.com, 
	linux@weissschuh.net, Roberto Sassu <roberto.sassu@huawei.com>
Subject: Re: [PATCH v7 03/20] fs: Introduce the Integrity Digest Cache
Message-ID: <lf2zt2bdibk7dno5vapw55vxk6scvftwcwgcftdrorajgom6cx@hh4xjowhs2ak>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWELVE(0.00)[48];
	RCVD_TLS_LAST(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[lwn.net,linuxfoundation.org,infradead.org,zeniv.linux.org.uk,kernel.org,suse.cz,suse.com,google.com,atomlin.com,linux-foundation.org,paul-moore.com,namei.org,hallyn.com,gmail.com,foss.st.com,vger.kernel.org,linux.ibm.com,oracle.com,in.waw.pl,lst.de,srcf.ucam.org,redhat.com,poettering.net,weissschuh.net,huawei.com];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	R_RATELIMIT(0.00)[to_ip_from(RLc75uie1r4xzm7c5owmwaz8q3)];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.cz:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: CA93233681
X-Spam-Flag: NO

On Mon 07-12-26 15:53:05, Roberto Sassu wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
> 
> Introduce the Integrity Digest Cache, a component that extracts a set of
> reference digests from a file called digest list, and allows its users
> (e.g. security modules) to query a digest among those reference digests for
> a given inode. The Integrity Digest Cache then determines which digest list
> to use depending on the default path plus the last component stored in the
> trusted.digest_cache.list xattr of that inode (optional).
> 
> Introduce the digest_cache structure, to store in a subsequent patch a set
> of hash tables (one per algorithm and digest type) containing the reference
> digests. For now, store the full path of the digest list the digests were
> extracted from, a reference count, a serial number, a sequence number for
> invalidation on global changes, and an RCU head to free the digest cache
> after a grace period, for the lookups by serial under RCU.
> 
> Introduce the digest_cache_mark structure, to reference the digest_cache
> structures from the inodes, by leveraging the inode marks of fsnotify. The
> dig_owner pointer is set if the inode is the one reference digests are
> extracted from. The dig_mutex mutex protects its check and assignment.
> 
> Introduce a new fsnotify group for the Integrity Digest Cache-specific
> inode marks, and allocate it at module init. Register the fsnotify group
> operations, and set digest_cache_free_mark() as implementation of the
> free_mark method, to release the digest_cache reference when an inode is
> evicted, unlinked or the filesystem is unmounted. Define the mark mask in a
> subsequent patch.
> 
> Introduce digest_cache_get_mark() to get a digest_cache_mark structure for
> a given inode, and allocate it if the alloc parameter is true (the mark
> does not pin the inode). Since there is a window between checking the mark
> and adding it, handle the -EEXIST error when adding own mark by giving up
> on it and by fetching the existing mark. Introduce also
> digest_cache_put_mark() to release the returned reference.
> 
> Allocate the digest_cache_mark structures from a dedicated kmem cache,
> created at module init, so that their size is not rounded up to the next
> kmalloc size, since there can be many of them (up to one per inode).
> 
> Finally, introduce the digest_cache_ref/unref() helpers for increasing
> and decreasing the digest_cache reference count, and
> digest_cache_put/free() to release a reference and free the digest cache if
> the released reference is the last. Export digest_cache_put() to the public
> Debug API.
> 
> digest_cache_ref/unref() and digest_cache_put() are wrappers of the same
> functions with underscore prepended, passing the additional information
> about the caller and line, to diagnose reference count imbalances.
> Introduce also the digest_cache_ref_not_zero() variant, to grab a digest
> cache reference if it is not going to be freed.
> 
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>

AFAICS this just uses fsnotify subsystem as way to attach some arbitrary
information you need to the inode. That looks like a hack. Why don't you
just have some hash table indexed say by the inode pointer where you store
these digest_cache structures? And you'd just need to get some notification
about inode being freed so that you can release your entry in the digest
cache but that's something that should be quite easy to arrange for...

								Honza


> ---
>  MAINTAINERS                  |   7 ++
>  fs/Kconfig                   |   2 +
>  fs/Makefile                  |   1 +
>  fs/digest_cache/Kconfig      |  13 +++
>  fs/digest_cache/Makefile     |   7 ++
>  fs/digest_cache/internal.h   | 140 +++++++++++++++++++++++++++++
>  fs/digest_cache/main.c       | 169 +++++++++++++++++++++++++++++++++++
>  include/linux/digest_cache.h |  29 ++++++
>  8 files changed, 368 insertions(+)
>  create mode 100644 fs/digest_cache/Kconfig
>  create mode 100644 fs/digest_cache/Makefile
>  create mode 100644 fs/digest_cache/internal.h
>  create mode 100644 fs/digest_cache/main.c
>  create mode 100644 include/linux/digest_cache.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f5ef90c79030..164a6bb12565 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -10652,6 +10652,13 @@ F:	Documentation/power/freezing-of-tasks.rst
>  F:	include/linux/freezer.h
>  F:	kernel/freezer.c
>  
> +FS: INTEGRITY DIGEST CACHE
> +M:	Roberto Sassu <roberto.sassu@huawei.com>
> +L:	linux-fsdevel@vger.kernel.org
> +S:	Maintained
> +F:	fs/digest_cache/
> +F:	include/linux/digest_cache.h
> +
>  FSCRYPT: FILE SYSTEM LEVEL ENCRYPTION SUPPORT
>  M:	Eric Biggers <ebiggers@kernel.org>
>  M:	Theodore Y. Ts'o <tytso@mit.edu>
> diff --git a/fs/Kconfig b/fs/Kconfig
> index e05917adcd60..1754a3adf37a 100644
> --- a/fs/Kconfig
> +++ b/fs/Kconfig
> @@ -125,6 +125,8 @@ source "fs/verity/Kconfig"
>  
>  source "fs/notify/Kconfig"
>  
> +source "fs/digest_cache/Kconfig"
> +
>  source "fs/quota/Kconfig"
>  
>  source "fs/autofs/Kconfig"
> diff --git a/fs/Makefile b/fs/Makefile
> index 055dfc23d82b..4d712fee2ff4 100644
> --- a/fs/Makefile
> +++ b/fs/Makefile
> @@ -31,6 +31,7 @@ obj-$(CONFIG_AIO)               += aio.o
>  obj-$(CONFIG_FS_DAX)		+= dax.o
>  obj-$(CONFIG_FS_ENCRYPTION)	+= crypto/
>  obj-$(CONFIG_FS_VERITY)		+= verity/
> +obj-$(CONFIG_INTEGRITY_DIGEST_CACHE)	+= digest_cache/
>  obj-$(CONFIG_FILE_LOCKING)      += locks.o
>  obj-$(CONFIG_BINFMT_MISC)	+= binfmt_misc.o
>  obj-$(CONFIG_BINFMT_MISC_BPF)	+= binfmt_misc_bpf.o
> diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
> new file mode 100644
> index 000000000000..6748cab485d6
> --- /dev/null
> +++ b/fs/digest_cache/Kconfig
> @@ -0,0 +1,13 @@
> +# SPDX-License-Identifier: GPL-2.0 OR MIT
> +config INTEGRITY_DIGEST_CACHE
> +	bool "Integrity Digest Cache"
> +	select FSNOTIFY
> +	help
> +	  This option enables a new component able to maintain a per inode cache
> +	  of reference digests extracted from digest list files. It allows its
> +	  users to query a digest for a given inode and to make a decision upon
> +	  the query result.
> +
> +	  Digests can be extracted from supported data formats (e.g. a
> +	  TLV-based format). Support for more formats can be added through
> +	  third-party kernel modules.
> diff --git a/fs/digest_cache/Makefile b/fs/digest_cache/Makefile
> new file mode 100644
> index 000000000000..e79adb6b2b89
> --- /dev/null
> +++ b/fs/digest_cache/Makefile
> @@ -0,0 +1,7 @@
> +# SPDX-License-Identifier: GPL-2.0 OR MIT
> +#
> +# Makefile for building the Integrity Digest Cache.
> +
> +obj-$(CONFIG_INTEGRITY_DIGEST_CACHE) += digest_cache.o
> +
> +digest_cache-y := main.o
> diff --git a/fs/digest_cache/internal.h b/fs/digest_cache/internal.h
> new file mode 100644
> index 000000000000..af61548d7a35
> --- /dev/null
> +++ b/fs/digest_cache/internal.h
> @@ -0,0 +1,140 @@
> +/* SPDX-License-Identifier: GPL-2.0 OR MIT */
> +/*
> + * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
> + *
> + * Author: Roberto Sassu <roberto.sassu@huawei.com>
> + *
> + * Internal header of the Integrity Digest Cache.
> + */
> +
> +#ifndef _DIGEST_CACHE_INTERNAL_H
> +#define _DIGEST_CACHE_INTERNAL_H
> +
> +#include <linux/fsnotify_backend.h>
> +#include <linux/digest_cache.h>
> +
> +/**
> + * struct digest_cache - Digest cache
> + * @rcu: RCU head for freeing the digest cache after the grace period
> + * @ref_count: Number of references to the digest cache
> + * @path_str: Path of the digest list the digest cache was created from
> + * @serial: Serial number
> + * @seq_num: Sequence number for global changes
> + *
> + * This structure represents a cache of digests extracted from a digest list.
> + */
> +struct digest_cache {
> +	struct rcu_head rcu;
> +	refcount_t ref_count;
> +	char *path_str;
> +	u64 serial;
> +	u64 seq_num;
> +};
> +
> +/**
> + * struct digest_cache_mark - Digest cache pointer in the inode mark
> + * @mark: Filesystem mark
> + * @dig_owner: Digest cache created from this inode
> + * @dig_mutex: Protects the other fields except for @mark
> + *
> + * This structure contains a reference to the created digest cache, protected
> + * by a mutex.
> + */
> +struct digest_cache_mark {
> +	struct fsnotify_mark mark;
> +	struct digest_cache *dig_owner;
> +	struct mutex dig_mutex;
> +};
> +
> +extern struct fsnotify_group *digest_cache_group;
> +
> +/**
> + * digest_cache_mark_inode - Get digest cache mark from inode
> + * @inode_mark: Inode fsnotify mark
> + *
> + * This function gets the digest cache mark from the inode fsnotify mark.
> + *
> + * Return: The digest cache mark.
> + */
> +static inline struct digest_cache_mark *
> +digest_cache_mark_inode(struct fsnotify_mark *inode_mark)
> +{
> +	return container_of(inode_mark, struct digest_cache_mark, mark);
> +}
> +
> +/**
> + * digest_cache_put_mark - Put digest cache mark
> + * @dig_mark: Digest cache fsnotify mark
> + *
> + * Release a digest cache mark.
> + */
> +static inline void digest_cache_put_mark(struct digest_cache_mark *dig_mark)
> +{
> +	fsnotify_put_mark(&dig_mark->mark);
> +}
> +
> +/**
> + * _digest_cache_ref - Increase the digest cache reference count
> + * @digest_cache: Digest cache
> + * @caller: Calling function
> + * @line: Line in the source file of the function call
> + * @not_zero: Increment only if the counter didn't reach zero.
> + *
> + * This function increases the reference count of the passed digest cache.
> + *
> + * Return: The passed digest cache, or NULL if @not_zero is true and the
> + *	   reference count is zero.
> + */
> +static inline struct digest_cache *
> +_digest_cache_ref(struct digest_cache *digest_cache, const char *caller,
> +		  int line, bool not_zero)
> +{
> +	if (not_zero) {
> +		if (!refcount_inc_not_zero(&digest_cache->ref_count))
> +			return NULL;
> +	} else {
> +		refcount_inc(&digest_cache->ref_count);
> +	}
> +
> +	pr_debug("Ref (+) digest cache %s:%llu (ref count: %d, [%s:%d])\n",
> +		 digest_cache->path_str, digest_cache->serial,
> +		 refcount_read(&digest_cache->ref_count), caller, line);
> +	return digest_cache;
> +}
> +
> +/**
> + * _digest_cache_unref - Decrease the digest cache reference count
> + * @digest_cache: Digest cache
> + * @caller: Calling function
> + * @line: Line in the source file of the function call
> + *
> + * This function decreases the reference count of the passed digest cache.
> + *
> + * Return: The passed digest cache if ref. count becomes zero, NULL otherwise.
> + */
> +static inline struct digest_cache *
> +_digest_cache_unref(struct digest_cache *digest_cache, const char *caller,
> +		    int line)
> +{
> +	bool ref_is_zero;
> +
> +	/* Unreliable ref. count, but cannot decrement before print (UAF). */
> +	pr_debug("Ref (-) digest cache %s:%llu (ref count: %d [%s:%d])\n",
> +		 digest_cache->path_str, digest_cache->serial,
> +		 refcount_read(&digest_cache->ref_count) - 1, caller, line);
> +
> +	ref_is_zero = refcount_dec_and_test(&digest_cache->ref_count);
> +	return (ref_is_zero) ? digest_cache : NULL;
> +}
> +
> +#define digest_cache_ref(cache) \
> +	_digest_cache_ref(cache, __func__, __LINE__, false)
> +#define digest_cache_ref_not_zero(cache) \
> +	_digest_cache_ref(cache, __func__, __LINE__, true)
> +#define digest_cache_unref(cache) _digest_cache_unref(cache, __func__, __LINE__)
> +
> +/* main.c */
> +struct digest_cache_mark *digest_cache_get_mark(struct inode *inode,
> +						bool alloc);
> +
> +#endif /* _DIGEST_CACHE_INTERNAL_H */
> diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
> new file mode 100644
> index 000000000000..78d062b0e324
> --- /dev/null
> +++ b/fs/digest_cache/main.c
> @@ -0,0 +1,169 @@
> +// SPDX-License-Identifier: GPL-2.0 OR MIT
> +/*
> + * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
> + *
> + * Author: Roberto Sassu <roberto.sassu@huawei.com>
> + *
> + * Implement the main code of the Integrity Digest Cache.
> + */
> +
> +#define pr_fmt(fmt) "digest_cache: "fmt
> +
> +#include <linux/module.h>
> +#include "internal.h"
> +
> +struct fsnotify_group *digest_cache_group __ro_after_init;
> +static struct kmem_cache *digest_cache_mark_cachep __ro_after_init;
> +
> +/**
> + * digest_cache_get_mark - Get/set digest cache mark
> + * @inode: Inode the digest cache mark is obtained from/set to
> + * @alloc: Whether or not the digest cache mark should be allocated
> + *
> + * This function attempts to get the Integrity Digest Cache-specific inode
> + * fsnotify mark. If not present and @alloc is true, allocate, initialize and
> + * add one. The reference must be released by calling fsnotify_put_mark().
> + *
> + * Since there is a window between getting and adding a mark, it can happen that
> + * a mark already exists when trying to add one. In that case, put the
> + * constructed one and use the added one. Otherwise, return the added mark.
> + *
> + * Return: A digest_cache_mark structure if found/allocated, NULL otherwise.
> + */
> +struct digest_cache_mark *digest_cache_get_mark(struct inode *inode, bool alloc)
> +{
> +	struct fsnotify_mark *inode_mark;
> +	struct digest_cache_mark *dig_mark;
> +	int ret;
> +
> +	if (!digest_cache_group)
> +		return NULL;
> +
> +	inode_mark = fsnotify_find_inode_mark(inode, digest_cache_group);
> +	if (inode_mark)
> +		return digest_cache_mark_inode(inode_mark);
> +
> +	if (!alloc)
> +		return NULL;
> +
> +	dig_mark = kmem_cache_zalloc(digest_cache_mark_cachep, GFP_KERNEL);
> +	if (!dig_mark)
> +		return NULL;
> +
> +	mutex_init(&dig_mark->dig_mutex);
> +
> +	fsnotify_init_mark(&dig_mark->mark, digest_cache_group);
> +	dig_mark->mark.flags |= FSNOTIFY_MARK_FLAG_NO_IREF;
> +
> +	ret = fsnotify_add_inode_mark(&dig_mark->mark, inode, 0);
> +	if (!ret)
> +		return dig_mark;
> +
> +	fsnotify_put_mark(&dig_mark->mark);
> +
> +	if (ret != -EEXIST)
> +		return NULL;
> +
> +	inode_mark = fsnotify_find_inode_mark(inode, digest_cache_group);
> +	if (!inode_mark)
> +		return NULL;
> +
> +	return digest_cache_mark_inode(inode_mark);
> +}
> +
> +/**
> + * digest_cache_free - Free all memory occupied by the digest cache
> + * @digest_cache: Digest cache
> + *
> + * This function frees the memory occupied by the digest cache.
> + */
> +static void digest_cache_free(struct digest_cache *digest_cache)
> +{
> +	pr_debug("Freed digest cache %s:%llu\n", digest_cache->path_str,
> +		 digest_cache->serial);
> +	kfree(digest_cache->path_str);
> +	kfree_rcu(digest_cache, rcu);
> +}
> +
> +/**
> + * _digest_cache_put - Release a digest cache reference
> + * @digest_cache: Digest cache
> + * @caller: Calling function
> + * @line: Line in the source file of the function call
> + *
> + * This function decrements the reference count of the digest cache passed as
> + * argument. If the reference count reaches zero, it calls digest_cache_free()
> + * to free the digest cache.
> + */
> +static void _digest_cache_put(struct digest_cache *digest_cache,
> +			      const char *caller, int line)
> +{
> +	struct digest_cache *to_free;
> +
> +	to_free = _digest_cache_unref(digest_cache, caller, line);
> +	if (!to_free)
> +		return;
> +
> +	digest_cache_free(to_free);
> +}
> +
> +/**
> + * digest_cache_put - Release a digest cache reference
> + * @digest_cache: Digest cache
> + *
> + * Call _digest_cache_put() with the caller information.
> + */
> +void digest_cache_put(struct digest_cache *digest_cache)
> +{
> +	_digest_cache_put(digest_cache, __func__, __LINE__);
> +}
> +EXPORT_SYMBOL_GPL(digest_cache_put);
> +
> +/**
> + * digest_cache_free_mark - free mark and release the digest cache reference
> + * @inode_mark: Inode fsnotify mark
> + *
> + * On inode eviction/unlink/fs unmount, this function releases the reference
> + * to the digest cache stored in the digest_cache_mark structure, and puts the
> + * digest_cache_mark itself.
> + */
> +static void digest_cache_free_mark(struct fsnotify_mark *inode_mark)
> +{
> +	struct digest_cache_mark *dig_mark;
> +
> +	dig_mark = digest_cache_mark_inode(inode_mark);
> +	mutex_destroy(&dig_mark->dig_mutex);
> +	if (dig_mark->dig_owner)
> +		digest_cache_put(dig_mark->dig_owner);
> +
> +	kmem_cache_free(digest_cache_mark_cachep, dig_mark);
> +}
> +
> +static const struct fsnotify_ops digest_cache_fsnotify_ops = {
> +	.free_mark = digest_cache_free_mark,
> +};
> +
> +/**
> + * digest_cache_do_init - Initialize the Integrity Digest Cache
> + *
> + * This function initializes the Integrity Digest Cache.
> + */
> +static int __init digest_cache_do_init(void)
> +{
> +	struct fsnotify_group *new_group;
> +
> +	digest_cache_mark_cachep = KMEM_CACHE(digest_cache_mark, SLAB_PANIC);
> +
> +	new_group = fsnotify_alloc_group(&digest_cache_fsnotify_ops, 0);
> +	if (IS_ERR(new_group))
> +		return PTR_ERR(new_group);
> +
> +	digest_cache_group = new_group;
> +	return 0;
> +}
> +
> +module_init(digest_cache_do_init);
> +
> +MODULE_AUTHOR("Roberto Sassu <roberto.sassu@huawei.com>");
> +MODULE_DESCRIPTION("Integrity Digest Cache module for digest lookup");
> +MODULE_LICENSE("Dual MIT/GPL");
> diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
> new file mode 100644
> index 000000000000..5bf562d10c6a
> --- /dev/null
> +++ b/include/linux/digest_cache.h
> @@ -0,0 +1,29 @@
> +/* SPDX-License-Identifier: GPL-2.0 OR MIT */
> +/*
> + * Copyright (C) 2023-2026 Huawei Technologies Duesseldorf GmbH
> + *
> + * Author: Roberto Sassu <roberto.sassu@huawei.com>
> + *
> + * Public API of the Integrity Digest Cache.
> + */
> +
> +#ifndef _LINUX_DIGEST_CACHE_H
> +#define _LINUX_DIGEST_CACHE_H
> +
> +#include <linux/fs.h>
> +#include <crypto/hash_info.h>
> +
> +struct digest_cache;
> +
> +#ifdef CONFIG_INTEGRITY_DIGEST_CACHE
> +/* Debug API */
> +void digest_cache_put(struct digest_cache *digest_cache);
> +
> +#else
> +
> +static inline void digest_cache_put(struct digest_cache *digest_cache)
> +{
> +}
> +
> +#endif /* CONFIG_INTEGRITY_DIGEST_CACHE */
> +#endif /* _LINUX_DIGEST_CACHE_H */
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
