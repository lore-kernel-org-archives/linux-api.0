Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339571;
	b=OJ8iYjYyWc8R/AjPq1V6QC5tqL32XNyzR+zTTtM6+j6dcfh3AmAYibFkAFbbrjyQ1fKP
	 Jy4MVhZGO08rMiQWpG0P4rmzDQvBGSqYKTeolZNNwjGarg0DWUL1NGt/gCOmqNVwhfNBX
	 u6AN86bHO4TOJy5Jm1+FINsn3TXtQhO5ZOa1U/Di8EZoWH4CZb/cm1Pb6o0kKjXpzFP/u
	 DRRHhIBB8T/Tdwa675n4N3BqSveuLJh6RGrYHvMx/FNGbQAcT7K5oWw8MVNDVYyFPQ8Ml
	 naygNPDk0RMe1hj43xJk1WO0+O5KTNIdwERtVJo5rTF7lNjmK8ddAw9X6FhxeFE6S6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339571;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=EA10dqMZj7UjDseebR/NmDQu8K0lYZYpC+cEU9MV2cw=;
	b=jWH6JbOUGV1FXVXNyhmO3x7zuu2W7DLb+2ZNwyRgD4gbLE+l1o+OMD/BKGrHgu753BKJ
	 FUBelua+7l9w9aGKAdme1j2fRv241H9SdQR6RI81oFmgUkauQV1V8Q2X5Nzs718fRJPSC
	 uqY+d0yw7o9Ab1ik+0MNu1QGQSHtJ7seZOHfcj+D94F+inwnEiwdI9vfpip/yVzheM8jS
	 AEfS6gqV2glTCO8c1/ZEkevtLWU7B6NiHoKtwn2ARgSpQ1aEWEKvuQgDUUVJyVNURIsSt
	 Qgspq9B/d8q0sjnNtnKnOxJ0yGGhtHkVvUodJQvrcqFdStCeZPw8lxNcUd6o25/dHcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=P7tiPOpR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9gAJwT7l;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WgGv9tht;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C6c4AaDK;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C949606A321;
	Tue, 15 Dec 2026 12:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C949606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=P7tiPOpR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9gAJwT7l;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WgGv9tht;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C6c4AaDK
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DF045226C3;
	Tue, 15 Dec 2026 12:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797339568; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EA10dqMZj7UjDseebR/NmDQu8K0lYZYpC+cEU9MV2cw=;
	b=P7tiPOpRmoTP/SifmmLMDvBp6zTHOy5O04NLw7NL1UwG2ZuaH4ynxp8KYlY7NReGZyF7h5
	gufuOcNlHMCbzgCPazSk84NlT4D/MDE1J9W/6OOda7gZm5tKY0SyWCLli4aKVt8xXex7cQ
	96SkSET0qXDgSgF+9dx/5LBuClFpbr8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797339568;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EA10dqMZj7UjDseebR/NmDQu8K0lYZYpC+cEU9MV2cw=;
	b=9gAJwT7lD9tqG9Cw2zQnJI8iTgsgQpfl4yH2QN3XPKCyndihYgBhoGSJqupwpUEkkFnHlJ
	zIzrZRKQ3M/RH+AA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797339566; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EA10dqMZj7UjDseebR/NmDQu8K0lYZYpC+cEU9MV2cw=;
	b=WgGv9thtNkIF5kq4U0OBkvWv4n5bgd+31SJMOgOJRNobyQ5ZQ/fCKzMsGWuHgYndZOUPDU
	EU9AKtHyDeV29ZrEQi1ujim2Gr6TyMFEmWitZ2JP5i6noPBSYJRV9rj4PToZ9jBK3c+mGh
	3KfNez2a6D9mLny/J5TU8ds995eFF0U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797339566;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EA10dqMZj7UjDseebR/NmDQu8K0lYZYpC+cEU9MV2cw=;
	b=C6c4AaDKUX/eEsBJoAKyRt52obWxqEvJnb4S97xQ/uKlJ5fKBqfyVBLFKIycnTAQL8iOL5
	86MYD3f5FmtsjtBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7D6701344F;
	Tue, 15 Dec 2026 12:59:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 9UEkHK45IWu9fwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 12:59:26 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 2788211E9BA; Tue, 15 Dec 2026 13:59:26 +0100 (CET)
Date: Tue, 15 Dec 2026 13:59:26 +0100
From: Jan Kara <jack@suse.cz>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: Jan Kara <jack@suse.cz>, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, viro@zeniv.linux.org.uk, brauner@kernel.org, mcgrof@kernel.org, 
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
Message-ID: <h7cter6pymlmpszhs7rebw3diq4jgzok7bzsatlisf6ilx7cyf@ci5gb4kwsreb>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <lf2zt2bdibk7dno5vapw55vxk6scvftwcwgcftdrorajgom6cx@hh4xjowhs2ak>
 <2b733f25-f6f2-4b21-8925-6a26c98c4285@huaweicloud.com>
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
In-Reply-To: <2b733f25-f6f2-4b21-8925-6a26c98c4285@huaweicloud.com>
X-Spam-Flag: NO
X-Spam-Score: -11.30
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCPT_COUNT_TWELVE(0.00)[48];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,lwn.net,linuxfoundation.org,infradead.org,zeniv.linux.org.uk,kernel.org,suse.com,google.com,atomlin.com,linux-foundation.org,paul-moore.com,namei.org,hallyn.com,gmail.com,foss.st.com,vger.kernel.org,linux.ibm.com,oracle.com,in.waw.pl,lst.de,srcf.ucam.org,redhat.com,poettering.net,weissschuh.net,huawei.com];
	R_RATELIMIT(0.00)[to_ip_from(RLx8k8c1p6asz84zyd41ruo7k9)];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[huawei.com:email,suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Thu 10-12-26 22:03:50, Roberto Sassu wrote:
> On 12/10/2026 6:01 PM, Jan Kara wrote:
> > On Mon 07-12-26 15:53:05, Roberto Sassu wrote:
> > > From: Roberto Sassu <roberto.sassu@huawei.com>
> > > 
> > > Introduce the Integrity Digest Cache, a component that extracts a set of
> > > reference digests from a file called digest list, and allows its users
> > > (e.g. security modules) to query a digest among those reference digests for
> > > a given inode. The Integrity Digest Cache then determines which digest list
> > > to use depending on the default path plus the last component stored in the
> > > trusted.digest_cache.list xattr of that inode (optional).
> > > 
> > > Introduce the digest_cache structure, to store in a subsequent patch a set
> > > of hash tables (one per algorithm and digest type) containing the reference
> > > digests. For now, store the full path of the digest list the digests were
> > > extracted from, a reference count, a serial number, a sequence number for
> > > invalidation on global changes, and an RCU head to free the digest cache
> > > after a grace period, for the lookups by serial under RCU.
> > > 
> > > Introduce the digest_cache_mark structure, to reference the digest_cache
> > > structures from the inodes, by leveraging the inode marks of fsnotify. The
> > > dig_owner pointer is set if the inode is the one reference digests are
> > > extracted from. The dig_mutex mutex protects its check and assignment.
> > > 
> > > Introduce a new fsnotify group for the Integrity Digest Cache-specific
> > > inode marks, and allocate it at module init. Register the fsnotify group
> > > operations, and set digest_cache_free_mark() as implementation of the
> > > free_mark method, to release the digest_cache reference when an inode is
> > > evicted, unlinked or the filesystem is unmounted. Define the mark mask in a
> > > subsequent patch.
> > > 
> > > Introduce digest_cache_get_mark() to get a digest_cache_mark structure for
> > > a given inode, and allocate it if the alloc parameter is true (the mark
> > > does not pin the inode). Since there is a window between checking the mark
> > > and adding it, handle the -EEXIST error when adding own mark by giving up
> > > on it and by fetching the existing mark. Introduce also
> > > digest_cache_put_mark() to release the returned reference.
> > > 
> > > Allocate the digest_cache_mark structures from a dedicated kmem cache,
> > > created at module init, so that their size is not rounded up to the next
> > > kmalloc size, since there can be many of them (up to one per inode).
> > > 
> > > Finally, introduce the digest_cache_ref/unref() helpers for increasing
> > > and decreasing the digest_cache reference count, and
> > > digest_cache_put/free() to release a reference and free the digest cache if
> > > the released reference is the last. Export digest_cache_put() to the public
> > > Debug API.
> > > 
> > > digest_cache_ref/unref() and digest_cache_put() are wrappers of the same
> > > functions with underscore prepended, passing the additional information
> > > about the caller and line, to diagnose reference count imbalances.
> > > Introduce also the digest_cache_ref_not_zero() variant, to grab a digest
> > > cache reference if it is not going to be freed.
> > > 
> > > Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> > 
> > AFAICS this just uses fsnotify subsystem as way to attach some arbitrary
> > information you need to the inode. That looks like a hack. Why don't you
> > just have some hash table indexed say by the inode pointer where you store
> > these digest_cache structures? And you'd just need to get some notification
> > about inode being freed so that you can release your entry in the digest
> > cache but that's something that should be quite easy to arrange for...
> 
> Inode eviction is not the only event the Integrity Digest Cache needs to be
> notified about. Any change to a digest list, to a digest list directory, or
> to the label (trusted.digest_cache.list xattr) of the file being verified
> needs to be taken into account, to invalidate the query results cached for
> the users of the Integrity Digest Cache (e.g. IMA). fsnotify seems to fit
> well for this purpose.

Yes, sorry. On my first read I've missed the events you watch for and react
to. Indeed the usecase in principle seems quite similar to e.g. NFSD
filecache so using fsnotify for that is a sensible choice. Now I don't
judge whether parsing and caching the content in the kernel Eric is
objecting to is a sensible choice, that's a separate question, but if the
cache design is deemed sane, then I agree implementation through fsnotify
is OK.

> Also, from a quick search, it seems that embedding private data in the mark
> is what audit does, as an in-kernel user of fsnotify.

Yep, private data in fsnotify mark is not a problem as such. I was only
reacting to the lack of fsnotify event processing but that happens later in
the series.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
