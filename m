Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939019;
	b=5ONGyAab+5wToCvecCsYig+QBAl0eBxqbGIp/jf+3ZctwGKCUsDkk5h25H9K5tqRIDpq
	 dNOggfrhM2fKTNxpsti2lLnOoIWXqnaJ7D6lBFsAjzfh6Fhl72UQNUQyN02d6/GXcexpY
	 4yXtH5yarAm7XTkcd9tivipH0l1mO93AG4+zXsBKkg3vghQLCeSd0M47X4h9QBnYsRf0U
	 AqQh0l5TtzDAFoHRiN36CV9CPl00i0Wzgow7PEq0mYdX4HgBSuFgAT9hx3XQCEU7wcBrV
	 TLmL24Hp7CMqUyER8Ga/Y5hp8SLJMTSLDYqYCjocLnFxN26CoH48blsCjLu4tVomH+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939019;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mKj1gAF34DpgwXrgvl+GtxSaGP/+nzhIBE8AMtzHzE4=;
	b=XYPfUCyHUvNqvO5flCFnqFktLhpwei6jqE2AiF/Xo0MrkUb+uZNHcNWqYTuNk5fCImsc
	 fYhc9lek9CXKkBn3tCvlZ2D0S3y6+yg/RgOO/5jLNkFsLzSFnCyvMGvXN0m4dCeqdbplI
	 9mADsA+BSC6GJSCWnGpV/o9cUThKfMt8SBkbAEToRwJz2j6Iqpwh4KMmmeh4/2fYEQXgC
	 WjQR2N5XOPaFk8h2oPVK4dlLmfQbLvzBkwtrmduvwTL/Zy4Mmz6pxdmRm0QK6R0U0elLq
	 m0yOzBwxntzjgn/TeToddYkZX6Qu+Gp3R9jkD1QU8PxRQbFlT6htmKq30xf5SJN/ECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S54hHE6m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98FA606A31D;
	Thu, 10 Dec 2026 21:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S54hHE6m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2141F00A04;
	Thu, 10 Dec 2026 21:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939019;
	bh=mKj1gAF34DpgwXrgvl+GtxSaGP/+nzhIBE8AMtzHzE4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S54hHE6mR0iXXsJAmoDQFxj2KdVY8H/MMifSvWEQNjZmtpyq3foNh4jspMEYPy2c7
	 Kk9Jc6GmohSQOGI+UcSmQpHTcCjRNhIm9sKZjj9W8Cifo9tx5+X+hhBU250ewVOqNC
	 WZKrMyce219a8A5UsaHd5kflpOyJxf4O7tP+vS/SnEo/JIG5BYoHIknbuFPUmQZzCt
	 4aecQwXiZnnXGFEGJGeiLidT1UD0fqOkl0KKWtY1+Xt2kCfr0f8uAexSH9W6anKrWo
	 wxcVkunmbJi8tYOXVrdBALD0ZoYWsawV3dJ1NzTaiyZdY0lcbvGtXnfp7YUA5DvfQr
	 u5IXByqa2oQ+g==
Date: Thu, 10 Dec 2026 13:43:30 -0800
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
Message-ID: <20261210214330.GA1983@quark>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261209030904.GC2380@sol>
 <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com>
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
In-Reply-To: <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com>

On Thu, Dec 10, 2026 at 10:33:38AM +0100, Roberto Sassu wrote:
> On 12/9/2026 4:09 AM, Eric Biggers wrote:
> > On Mon, Dec 07, 2026 at 03:45:40PM +0100, Roberto Sassu wrote:
> > > Digest lists are retrieved from the default path, a file or a
> > > directory set at build time and changeable at run time through sysfs.
> > 
> >  From what I understand from looking at the actual users of this API in
> > your git repo (which were not sent out for some reason)
> 
> I haven't sent out the use cases patch set, due to the already high number
> of patches in this patch set, and so that people focus on the actual
> mechanism before looking at the rest. I can post them together with the next
> version, if you prefer.

New kernel infrastructure needs to be submitted alongside its users,
since otherwise it cannot be evaluated properly.

> > this feature opens the file /etc/digest_lists at runtime through LSM
> > hooks for file operations (e.g., bprm_check, file_mmap).
>
> Yes, the Integrity Digest Cache internally reads a file or enumerates the
> entries of a directory when its users query it from their LSM hooks (e.g.
> bprm_check_security, mmap_file and file_post_open for IMA).
> 
> > This seems like a very bad design choice that will cause a huge number
> > of problems.
> 
> Could you please be more specific?

There are a lot of re-entrancy and locking hazards, which your patches
go through a lot of trouble to try to work around (not very effectively)
using hacks like the fake digest_cache_cred, mutex_lock_nested(),
offloading to a workqueue, and disabling the cache in hooks called with
mmap_lock held.

The fixed path also doesn't work well with namespaces.

Opening files from the kernel is almost never a good idea.

> > If this feature is really needed it should work via a "push" model
> > instead, where userspace explicitly loads this data ahead of time via a
> > UAPI for that purpose.  That's how everything else works.
> 
> That is how the old IMA Digest Lists/DIGLIM worked. Unfortunately, it is not
> the most efficient design, because it forces you to load all the digest
> lists in memory, since you don't know which ones will be used.
> 
> The Integrity Digest Cache solves this problem by loading the digest lists
> on demand, and by making them evictable at any time together with the
> inodes.

Mutable files on a live filesystem should not be treated as an in-kernel
security database.

Your Documentation/filesystems/digest_cache/performance.rst cites
~124000 files across 1883 packages on a Fedora VM.  A flat array of
SHA-256 digests would be under 4 MiB, which is not prohibitive.

If it seemed like it would take more, that is because the current
proposal wastes a lot of memory by not just using a flat array.

If it needs to scale to many millions of files on low-RAM systems, then
technically it could be optimized using Merkle tree proofs.  But really
it seems there is no need to even go there vs. simply using a flat
array.

> > The concept of dynamically loading "parsers" via a custom in-kernel
> > re-implementation of modprobe also seems broken.  If they are so
> > critical that they are needed for the real modprobe to work, then they
> > should just be built into the kernel.
> 
> It is not a re-implementation of modprobe. It is an alternative way to
> call the finit_module system call, with arguments allocated by the
> kernel rather than user space.

load_parser() hardcodes
/lib/modules/<UTS_RELEASE>/kernel/fs/digest_cache/parsers/, manually
guesses compression suffixes based on Kconfig options, opens the .ko
file directly from the kernel, and invokes ksys_finit_module().

That is a partial in-kernel re-implementation of modprobe (and one that
also depends on whether whichever task happened to trigger the LSM hook
has CAP_SYS_MODULE).

> At the very beginning of the boot, modprobe cannot be used, because
> there are no digest lists yet to appraise it and its shared libraries.
> Loading the parser module directly from the kernel solves this, since
> the parser module is verified with its own module signature and does
> not need a digest list.
> 
> It would have been great to build all the required parsers into the
> kernel, but Linus objected to parsing RPM files in the kernel [1]. This is
> why I left the rpm parser [2] out, and allowed it to be loaded from a
> separate kernel module, so that Linux distributions can keep their existing
> RPM headers.
> 
> In case there was a misunderstanding in the discussion, the RPM parser does
> not unpack packages or verify signatures: it only reads the file digests and
> their algorithm from the RPM header that user space stores as a digest list.
> The parser is minimal (about 200 lines) and was formally verified with
> Frama-C.
> 
> Beyond appraising a full Linux distribution with the rpm parser, the
> Integrity Digest Cache enables a variety of use cases, as I explained in
> Documentation/filesystems/digest_cache/use_cases.rst (patch 20). I hope to
> settle on a good way to support external parsers, so that we can focus more
> on the Integrity Digest Cache benefits.
> 
> [1] https://lore.kernel.org/all/CAHk-=wiU24MGO7LZ1ZZYpQJr1+CSFG9VnB0Nyy4xZSSc_Zu0rg@mail.gmail.com/
> [2] https://github.com/linux-integrity/digest-cache-tools/blob/dev/kernel-parsers/rpm/rpm.c

As Christoph noted, adding in-tree hooks (let alone a custom in-kernel
module loader) to support an out-of-tree module is a non-starter.

More fundamentally, package-manager formats like RPM headers do not
belong in the kernel at all, whether in-tree or out-of-tree.  If this
feature is added, the kernel should accept a single, simple, flat binary
digest-list format whose parser is tiny and always built in.

Converting distribution metadata into that format belongs in userspace /
build tooling, not in the kernel.

In any case, the huge positive diffstat for these patches + their users
(including many thousands of lines of documentation, which apparently it
needs because it's so complex) strongly indicates that it's
substantially overengineered.

- Eric
