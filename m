Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107095;
	b=yJ6kHQNTpr98AVMoHK/oZk7ewg1hKWAEny4G8olbJFeGz72lMtuYvZEeXvk940fSnmz0
	 NMuk6ZTgSxCED5MP45/sYHtIlmNCoVF58miX6weJNCVuMoiPxzKOBE6aod2euslwICe1q
	 vUl7lmUVVdmnh+zgmvgsVhhInyvFckO1hkdYnOFfXfMNP/A542dxj8PuCtcXEDWR2Ii5e
	 sJJKhPFuC+SGfhi24qhXk72XJuJ/jCzlMmr9nnJW/wOAWT2VoW1xIk1FSz1Mq98yETXZv
	 2coqM6B0yELNAesfzdjRc0MQyqYvOND1RLg75ttvKJ0lwOaNJ7H7FIrM8u0oVDVxgHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107095;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P+d8pdZfRTvT2gijb0c6s8XS6mVX+q2ojC0OzPfDOS4=;
	b=UTctBZtNhTVe+gr5FnwTTARy9zXxrEJvnPLlkV2MNBDh+aJxgm3luI3oZp0zvyvk/Cxr
	 8FZ6tjvm0LcukChuW4YdshpeJzl7vFX7EojO/8MyOKMCCqCqdudczoUqt5hAn0QHz69b1
	 M+KbRho7uYmSbQmldF4ukabG8Le9W6Rvvd7+ageCZsbsl6s9esiyBgbmWJFJ2M+1GO+wv
	 bjeByuzj8aPZSWZW72+HfHYoCP6HfjFUuTP0Xue1MhPyZ/FGJ1+Lsce4E8jsmQ60Dkgdg
	 A7ToR8TzrjuxZRpxu1crxeLhvmRcdaqVK+C4J9Qo6UWzKCtLW1rWvAmu55WfIf87WiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Re88Ynm4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52477606A31A;
	Sat, 12 Dec 2026 20:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Re88Ynm4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 163101F00936;
	Sat, 12 Dec 2026 20:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797107094;
	bh=P+d8pdZfRTvT2gijb0c6s8XS6mVX+q2ojC0OzPfDOS4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Re88Ynm41e9bPbceiOxhKT/nixDs5nzMhkSKyPThiVvwnlUZZ/D7AsI3pnsyMdJZB
	 +xHjnmkI0b0KEcJlHHrrys8RQiT9arcYLDkCgetZVW+eC/DvLS0q9k7YYCE+4Z/gD6
	 57vecSOyIjuMoTdsW9GRKePK/PAVhHnwFhN/b8lgNF1jZxA5gaRgT4ko9htoHvhPOM
	 MMjxFU7LJs5sCE0fk+DgwDK4KMK8tdpdc2YV1iGlnIu6Dnd3V+0udZTaNRWPAwzYma
	 sX35sXXjXVSfH1B/ePX1jBJ+5oykHJ7baKDujs5g1RpZIDHzFIe1CzwxeapTs1IuVP
	 36b15GSyoTofQ==
Date: Sat, 12 Dec 2026 12:24:51 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
	mcgrof@kernel.org, petr.pavlu@suse.com, da.gomez@kernel.org,
	samitolvanen@google.com, atomlin@atomlin.com,
	akpm@linux-foundation.org, wufan@kernel.org, paul@paul-moore.com,
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com,
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org, linux-modules@vger.kernel.org,
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org, bpf@vger.kernel.org,
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com, linux-integrity@vger.kernel.org,
	pbrobinson@gmail.com, zbyszek@in.waw.pl, hch@lst.de,
	mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com,
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com,
	petr.vorel@gmail.com, lennart@poettering.net, kgold@linux.ibm.com,
	linux@weissschuh.net, Roberto Sassu <roberto.sassu@huawei.com>
Subject: Re: [PATCH v7 00/20] fs: Introduce the Integrity Digest Cache
Message-ID: <20261212202451.GA8422@quark>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261209030904.GC2380@sol>
 <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com>
 <20261210214330.GA1983@quark>
 <716e2678-377b-4dd9-a196-04877b8fddfa@huaweicloud.com>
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
In-Reply-To: <716e2678-377b-4dd9-a196-04877b8fddfa@huaweicloud.com>

On Fri, Dec 11, 2026 at 12:10:42AM +0100, Roberto Sassu wrote:
> > Opening files from the kernel is almost never a good idea.
> 
> Yet, we do a kernel read in the following cases:
> 
> 	id(FIRMWARE, firmware)		\
> 	id(MODULE, kernel-module)		\
> 	id(KEXEC_IMAGE, kexec-image)		\
> 	id(KEXEC_INITRAMFS, kexec-initramfs)	\
> 	id(POLICY, security-policy)		\
> 	id(X509_CERTIFICATE, x509-certificate)	\
> 	id(MODULE_COMPRESSED, kernel-module-compressed) \
> 
> FIRMWARE, POLICY and X509_CERTIFICATE are opened by the kernel itself.

Those are loaded at well-defined points (driver init, boot, or an
explicit administrative request), and some are legacy use cases that
should have done something else.

This series opens files, iterates directories, loads kernel modules,
etc. inside arbitrary VFS/LSM hooks (file_post_open, bprm_check,
mmap_file) triggered by file operations by arbitrary tasks.

That naturally causes a lot of reentrancy and locking problems, along
with hacks to try to work around those problems.

> > > > If this feature is really needed it should work via a "push" model
> > > > instead, where userspace explicitly loads this data ahead of time via a
> > > > UAPI for that purpose.  That's how everything else works.
> > > 
> > > That is how the old IMA Digest Lists/DIGLIM worked. Unfortunately, it is not
> > > the most efficient design, because it forces you to load all the digest
> > > lists in memory, since you don't know which ones will be used.
> > > 
> > > The Integrity Digest Cache solves this problem by loading the digest lists
> > > on demand, and by making them evictable at any time together with the
> > > inodes.
> > 
> > Mutable files on a live filesystem should not be treated as an in-kernel
> > security database.
> 
> Sure, digest lists can be protected by fsverity, and this is actually how
> IPE verifies them. For IMA, fsnotify takes care of invalidating the
> integrity evaluations done with the modified digest lists.

I was not suggesting using fsverity for this.  It protects only the
file's contents, not what file exists at the path -- resulting in this
series using fsnotify marks, xattr generation counters, etc.

And even if immutable, it's still a file on a live filesystem that the
kernel should not be pulling security policy from.

> > Your Documentation/filesystems/digest_cache/performance.rst cites
> > ~124000 files across 1883 packages on a Fedora VM.  A flat array of
> > SHA-256 digests would be under 4 MiB, which is not prohibitive.
> 
> It is not the memory that worries me, even if we should always care, it is
> more the overhead at boot, while all digest lists are sequentially parsed. I
> already tried that route [1], and from my experience the system gets stuck
> for a few seconds at boot before it moves forward.

That isn't inherent to a push model.  That 2019 prototype processed
~1900 separate lists, and it did a kmalloc(), lookup, and insert in a
hash table for each of ~124000 digests.  That hash table was
substantially undersized, and the chosen hash function considered only
the first byte of each digest, so there were at most 256 hash buckets,
degenerating into linked lists of length ~500.  When measuring, it also
did a TPM extend per list.  (practical_examples.rst likewise notes that
measuring all the digest lists causes a noticeable boot delay.)

As a flat array, loading and sorting 124000 SHA-256 digests would take
milliseconds, and lookups are just a binary search.

The per-list costs (signature verification, TPM extend) come from
splitting the digests across ~1900 separate lists rather than from using
a push model.

On-demand loading doesn't save much memory either.  Per performance.rst,
each cached digest costs 64 bytes (vs. 32 in a flat array) plus a
128-byte mark per accessed inode.

> > As Christoph noted, adding in-tree hooks (let alone a custom in-kernel
> > module loader) to support an out-of-tree module is a non-starter.
> > 
> > More fundamentally, package-manager formats like RPM headers do not
> > belong in the kernel at all, whether in-tree or out-of-tree.  If this
> > feature is added, the kernel should accept a single, simple, flat binary
> > digest-list format whose parser is tiny and always built in.
> > 
> > Converting distribution metadata into that format belongs in userspace /
> > build tooling, not in the kernel.
> 
> That means that a system administrator is always involved in doing the
> conversion in user space, signing the converted digest list with their own
> key and loading that key in the MOK keyring. Would you trust this process in
> the same way you trust software vendors signing their packages with their
> HSM? Would RPM maintainers/Linux distribution vendors be willing to generate
> a custom digest list for every package and inject it into the RPM?

As your use_cases.rst notes, verifying the vendor's signature on an RPM
header requires in-kernel PGP key and signature support, which isn't
upstream.  So practical_examples.rst already does exactly what you
describe: it generates a TLV digest list locally and relies on a local
key.

Reusing vendor RPM signatures would require in-kernel PGP, plus either
an in-kernel RPM parser or in-tree hooks for an out-of-tree one.  The
latter two have already been rejected.

Vendors who want to vouch for files can sign a simple digest list, or
ship per-file signatures, which Fedora/RHEL already do.

- Eric
