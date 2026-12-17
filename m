Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528024;
	b=GKgII7gNOwwER1/s/7LOwMF2zKmfYi2b75w6+3bGdKgpfL2kDkOYkcEwidAZVQdv7U8y
	 ftDj6yoK59JQiGFJ3yuCuMlurjsIF9YmaxhQdBltnac7y5Xc7rMisgWewPm2yGpI2Gm/m
	 KdSsH4UG1qgDhxNiCF+BqlHlL9lr+pkYRkmizXFmd903XjFoDpUKgBl7hAY8WrjhHzMaC
	 8K8k+aocLNE/s/Hd1B6HA6dbp+n5HVM94i67qss5JXbOwPgUu97M4k4rXwblDyPKvbGwD
	 nroAlvQ4OGZenUGbT2FJxjW9w7JXV8mkbCIQDYq9qP1Y7r93ciB1oTxU7f5SY6mwhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528024;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Subject:From:To:
	 Cc:Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=MKA/+fD4XrScixBQbaHruOPF+C781AunSFu1k9Fh0bM=;
	b=g8NFxKYktP6BmvVRggfDdZh1opXUU5y4EBERgg+zsJVbssnYgzAWFw569Dui7VRJXJdC
	 a0jpf7lvoyltJpm9PBMiG1evC/1fFTn+B+TCoOT+fiHZSOw+D+ZmxtTM9aJNy1TPS2FCw
	 UDGFBdgJzqKVqPDB1DSNfrHlxbMxynqlijGXPQ7PitjQFjRwTVtcPNLqMMIVi3y7giN2C
	 H9MdLCMBISH4Bk8jGWnMUhXgYRhpo+1lNDB6WALnjI137eAl9kAPgNflKQJ/5hiclCB8O
	 dOOm0++nB12DN5QU7SZixW9bNV/n4kjYuPByaAiSVLdAn+XWpE0enkC+HBLqgNGXn1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17669606A33E;
	Thu, 17 Dec 2026 17:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17669606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jqyF24VY3zsSHL;
	Fri, 18 Dec 2026 01:19:02 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 4937340577;
	Fri, 18 Dec 2026 01:20:10 +0800 (CST)
Received: from [10.204.63.22] (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0Cmn96wGSRriWQZAA--.17898S2;
	Thu, 17 Dec 2026 18:20:09 +0100 (CET)
Message-ID: <05ce46dba9a85dff90fc56769cb0f5376a94db70.camel@huaweicloud.com>
Subject: Re: [PATCH v7 00/20] fs: Introduce the Integrity Digest Cache
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
 mcgrof@kernel.org,  petr.pavlu@suse.com, da.gomez@kernel.org,
 samitolvanen@google.com,  atomlin@atomlin.com, akpm@linux-foundation.org,
 wufan@kernel.org,  paul@paul-moore.com, jmorris@namei.org,
 serge@hallyn.com,  stephen.smalley.work@gmail.com, omosnacek@gmail.com,
 mcoquelin.stm32@gmail.com,  alexandre.torgue@foss.st.com,
 linux-fsdevel@vger.kernel.org,  linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org,  linux-api@vger.kernel.org,
 linux-modules@vger.kernel.org,  linux-security-module@vger.kernel.org,
 selinux@vger.kernel.org,  linux-kselftest@vger.kernel.org,
 bpf@vger.kernel.org, zohar@linux.ibm.com,  dmitry.kasatkin@gmail.com,
 eric.snowberg@oracle.com,  linux-integrity@vger.kernel.org,
 pbrobinson@gmail.com, zbyszek@in.waw.pl,  hch@lst.de, mjg59@srcf.ucam.org,
 pmatilai@redhat.com, jannh@google.com,  dhowells@redhat.com,
 jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
 lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, Roberto
 Sassu <roberto.sassu@huawei.com>
Date: Thu, 17 Dec 2026 18:19:42 +0100
In-Reply-To: <20261212202451.GA8422@quark>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
	 <20261209030904.GC2380@sol>
	 <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com>
	 <20261210214330.GA1983@quark>
	 <716e2678-377b-4dd9-a196-04877b8fddfa@huaweicloud.com>
	 <20261212202451.GA8422@quark>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1 
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:nRC2B0Cmn96wGSRriWQZAA--.17898S2
X-Coremail-Antispam: 1UD129KBjvAXoW3tF43JF4ftF1UXr1Dur18AFb_yoW8Gw43to
	Z3u3y7Xw1fKw17CF4jkas7GrWkZa9Ygrn7XrWjgr15WF1vqFW7Ca4DCa1kXFZxJF40grs7
	A34rJ398Ja93tF93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUY27kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4
	AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26r4j6r4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS
	14v26rWY6Fy7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWrXVW8
	Jr1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
	j6a0PUUUUU=
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAQDWsjWOxnyQAAsN

On Sat, 2026-12-12 at 12:24 -0800, Eric Biggers wrote:
> On Fri, Dec 11, 2026 at 12:10:42AM +0100, Roberto Sassu wrote:
> > > Opening files from the kernel is almost never a good idea.
> >=20
> > Yet, we do a kernel read in the following cases:
> >=20
> > 	id(FIRMWARE, firmware)		\
> > 	id(MODULE, kernel-module)		\
> > 	id(KEXEC_IMAGE, kexec-image)		\
> > 	id(KEXEC_INITRAMFS, kexec-initramfs)	\
> > 	id(POLICY, security-policy)		\
> > 	id(X509_CERTIFICATE, x509-certificate)	\
> > 	id(MODULE_COMPRESSED, kernel-module-compressed) \
> >=20
> > FIRMWARE, POLICY and X509_CERTIFICATE are opened by the kernel itself.
>=20
> Those are loaded at well-defined points (driver init, boot, or an
> explicit administrative request), and some are legacy use cases that
> should have done something else.

Kernel modules can be loaded at any time with request_module(),
triggered by operations of arbitrary tasks (e.g. socket families,
filesystem types, crypto algorithms).

> This series opens files, iterates directories, loads kernel modules,
> etc. inside arbitrary VFS/LSM hooks (file_post_open, bprm_check,
> mmap_file) triggered by file operations by arbitrary tasks.

I'm not opposed to limiting the use of the Client API to a specific set
of hooks for BPF LSM. For in-kernel callers, we will review case by
case. But as you probably saw in the three use cases in my repository,
you need to call the Integrity Digest Cache at very specific points.

Opening files, or even more elaborate operations, are not unusual in
the kernel. Think for example that overlayfs copies up data and
metadata on modifications by using the mounter's credentials.

> That naturally causes a lot of reentrancy and locking problems, along
> with hacks to try to work around those problems.

The problem is well-defined, and the solution of assigning to the inode
an exclusive role (outside/inside the Integrity Digest Cache) for the
time of the reentrancy should be robust enough:

digest_cache_funcX(inode A)
  set_outside(inode A)
    inode B =3D any internal inode lookup()
    set_inside(inode B)
       ... reentrant code ...
    unset_inside(inode B)
  unset_outside(inode A)

where set_X fails if the inode already has a role.

Sashiko warnings should disappear by applying this to parser loading.

I asked Claude to develop a model of the Integrity Digest Cache,
including the fix to use the roles also for parser loading. The model
includes the blocking points relevant for re-entrancy: the module core
idempotent wait (keyed on the inode), the IMA iint mutex held during
the digest cache query, and the wait on INIT_IN_PROGRESS. It enumerates
every configuration within the following bounds, and explores all
interleavings of each one:

  inodes:   tlv.ko, rpm.ko (parser modules), A, B (files/digest lists)
  listof:   for each inode, not covered by a digest cache, or
            verified by the digest list A or B (self-reference
            included)
  formats:  A and B each in tlv or rpm format
  builtin:  any subset of {tlv, rpm} already registered when the tasks
            start (built in, or module already loaded); the others are
            loaded from tlv.ko/rpm.ko on demand
  tasks:    every multiset of up to 4 actions among open(X) for every
            inode X, modprobe(tlv.ko) and modprobe(rpm.ko)

With the roles, no deadlock was found in any of the 68,307
configurations (about 139 million states, with symmetric configurations
removed). Without the roles, the same search finds deadlocks in 5,737
configurations already with up to 3 tasks, including the cases reported
by Sashiko.

I can share the code if you are interested. I still need to review both
the model and the numbers.

> > > > > If this feature is really needed it should work via a "push" mode=
l
> > > > > instead, where userspace explicitly loads this data ahead of time=
 via a
> > > > > UAPI for that purpose.  That's how everything else works.
> > > >=20
> > > > That is how the old IMA Digest Lists/DIGLIM worked. Unfortunately, =
it is not
> > > > the most efficient design, because it forces you to load all the di=
gest
> > > > lists in memory, since you don't know which ones will be used.
> > > >=20
> > > > The Integrity Digest Cache solves this problem by loading the diges=
t lists
> > > > on demand, and by making them evictable at any time together with t=
he
> > > > inodes.
> > >=20
> > > Mutable files on a live filesystem should not be treated as an in-ker=
nel
> > > security database.
> >=20
> > Sure, digest lists can be protected by fsverity, and this is actually h=
ow
> > IPE verifies them. For IMA, fsnotify takes care of invalidating the
> > integrity evaluations done with the modified digest lists.
>=20
> I was not suggesting using fsverity for this.  It protects only the
> file's contents, not what file exists at the path -- resulting in this
> series using fsnotify marks, xattr generation counters, etc.
>=20
> And even if immutable, it's still a file on a live filesystem that the
> kernel should not be pulling security policy from.

I think it is not exceptional for LSMs to react to changes on a live
system, for example when file metadata changes.

kernel_read_file() already takes into account the fact that it can be
called from a live filesystem, since it denies write access to the file
for the duration of the read, or fails.

fsnotify notifies the Integrity Digest Cache of file writes, so any
change occurring afterwards causes the digest cache to be reset, which
requires it to be created again. The same happens if the digest list or
digest list directory are moved.

> > > Your Documentation/filesystems/digest_cache/performance.rst cites
> > > ~124000 files across 1883 packages on a Fedora VM.  A flat array of
> > > SHA-256 digests would be under 4 MiB, which is not prohibitive.
> >=20
> > It is not the memory that worries me, even if we should always care, it=
 is
> > more the overhead at boot, while all digest lists are sequentially pars=
ed. I
> > already tried that route [1], and from my experience the system gets st=
uck
> > for a few seconds at boot before it moves forward.
>=20
> That isn't inherent to a push model.  That 2019 prototype processed
> ~1900 separate lists, and it did a kmalloc(), lookup, and insert in a
> hash table for each of ~124000 digests.  That hash table was
> substantially undersized, and the chosen hash function considered only
> the first byte of each digest, so there were at most 256 hash buckets,
> degenerating into linked lists of length ~500.  When measuring, it also
> did a TPM extend per list.  (practical_examples.rst likewise notes that
> measuring all the digest lists causes a noticeable boot delay.)

Ok, I agree that the 2019 prototype could have been optimized better,
but I think the PCR extend delay still dominates the overhead of the
non-optimal implementation (an IMA measurement with a PCR extend is 10
times slower than one without, excluding the HMAC protection) and the
number of extends depends on the number of signed packages, which is
what makes vendor signatures usable (see below).

Yes, practical_examples.rst said that, but I spent a fair amount of
time trying to explain in the performance tuning guide (in admin-guide)
how the pull model combined with the prefetching mechanism basically
makes the problem disappear.

Without prefetching, the worst case is that you have to iterate on all
the directory entries before finding the digest you need. Prefetching
allows you to reorder the iteration on the directory entries based on
how they are effectively accessed during boot (where there is the bulk
of digest lists creation).

That means that even in the case parallel boot changes the access
sequence a bit, practically the penalty will be instantiating 1-2 more
digest caches before you find the digests. That is not possible with
the push model, you have to add everything.

> As a flat array, loading and sorting 124000 SHA-256 digests would take
> milliseconds, and lookups are just a binary search.

Sorry, I don't find the concept of loading everything at the beginning
sound anymore for a modular Linux distribution. You still need to
handle the software that is installed after boot.

My proposal includes an rpm plugin that automatically extracts the
header and the signature and stores them in a digest list. The digest
cache is created on demand when the new software is used. At the same
time, the rpm plugin deletes the old digest list causing the old digest
cache to be reset, and the evaluations done with that are invalidated.

If you want to delete the old digests from the kernel with the push
model, you have to send the digest list again to the kernel, look up
the passed digests and delete them. DIGLIM v3 [1] did a bit better than
IMA Digest Lists v4, by storing which digest list a digest belongs to,
so that it can implement a proper rollback if adding digests fails in
the middle. In the current design, the digest cache is simply thrown
away if there are intermittent errors.

In addition to that, BPF LSM programs can be more specialized than the
system-wide LSMs, and might use the Integrity Digest Cache only for a
specific task. With the current design, a digest cache is created when
needed and can be evicted afterwards, while the verification results
remain cached for the verified files. With the push model, the digests
would have to be loaded and removed explicitly every time.

> The per-list costs (signature verification, TPM extend) come from
> splitting the digests across ~1900 separate lists rather than from using
> a push model.

Yes, and we should go a bit back to the problem of why it is the case.
From my previous email, I would have liked a comment on whether it is
more secure relying on the Linux distributions signing the packages and
just verifying the authenticity of the information with their public
key, or requiring users to maintain their own PKI, generating and
signing a single digest list, and repeating the process when they
install new software. Given your suggestion below, I assume you still
prefer the first alternative (I commented on that).

> On-demand loading doesn't save much memory either.  Per performance.rst,
> each cached digest costs 64 bytes (vs. 32 in a flat array) plus a
> 128-byte mark per accessed inode.

I did a test in my personal workstation, which is closer to a real user
experience, rather than relying on a clean minimal installation in a
VM.

Well, in order to have my KDE running, I measured 1715 files (just with
the execution policy) out of 386526. So, effectively you need to load a
much smaller portion (I don't have the number of the digest lists right
now, I can send later).

> > > As Christoph noted, adding in-tree hooks (let alone a custom in-kerne=
l
> > > module loader) to support an out-of-tree module is a non-starter.
> > >=20
> > > More fundamentally, package-manager formats like RPM headers do not
> > > belong in the kernel at all, whether in-tree or out-of-tree.  If this
> > > feature is added, the kernel should accept a single, simple, flat bin=
ary
> > > digest-list format whose parser is tiny and always built in.
> > >=20
> > > Converting distribution metadata into that format belongs in userspac=
e /
> > > build tooling, not in the kernel.
> >=20
> > That means that a system administrator is always involved in doing the
> > conversion in user space, signing the converted digest list with their =
own
> > key and loading that key in the MOK keyring. Would you trust this proce=
ss in
> > the same way you trust software vendors signing their packages with the=
ir
> > HSM? Would RPM maintainers/Linux distribution vendors be willing to gen=
erate
> > a custom digest list for every package and inject it into the RPM?
>=20
> As your use_cases.rst notes, verifying the vendor's signature on an RPM
> header requires in-kernel PGP key and signature support, which isn't
> upstream.  So practical_examples.rst already does exactly what you
> describe: it generates a TLV digest list locally and relies on a local
> key.

Yes, for the sake of a demo, those steps are enough. Definitely not for
daily use.

> Reusing vendor RPM signatures would require in-kernel PGP, plus either
> an in-kernel RPM parser or in-tree hooks for an out-of-tree one.  The
> latter two have already been rejected.

Yes, I know. Again, I'm not sure why requiring changes to an entire
Linux ecosystem is better than accepting 200 LOC for the parser and
having an appraisal execution policy enforceable right away on any RPM-
based distribution, once the PGP kernel support goes in, considering
that the kernel already parses signatures, certificates, LSM policies,
eBPF bytecode and so on.

> Vendors who want to vouch for files can sign a simple digest list, or
> ship per-file signatures, which Fedora/RHEL already do.

I actually implemented injecting a digest list in the rpm, in the
format that the kernel supports. It works in the following way: since
the digest list is not in the rpm spec, I modified the rpm internals to
generate a list of files for which a digest list must be generated,
pass the list to an external rpm hook invoked when creating the rpm,
generate the digest list and include it in the generated rpm, then
modify the rpm header to inject the digest of the generated digest list
as if it belongs to the package.

For signing the digest list, you need to use the same method used for
appending a signature to kernel modules (I only know how SUSE does it).
In order to sign kernel modules, the build service takes the original
rpm with unsigned files, generates a new rpm spec for repackaging
including the instructions for the signing service to sign the kernel
modules, and finally repackages the rpm with the signed files.

All of that needs to be repeated for every package. If we consider
Fedora/RHEL separately, which supports file signatures, re-signing the
files in the package won't be necessary (the first part still applies).

Regarding file signatures, you probably saw the performance evaluation,
which shows up to ~70% improvement of the Integrity Digest Cache
compared to the per file signatures. This is due to the fact that
verifying a signature per package and doing hash table lookups is much
more efficient than verifying the signature of individual files. The
problem will become even worse when migrating to post-quantum
algorithms, which have a much bigger signature size (e.g. 3,309 bytes
for ML-DSA-65), as also mentioned by David Howells [2].

Thanks

Roberto

[1]
https://lore.kernel.org/linux-security-module/20210914163401.864635-1-rober=
to.sassu@huawei.com/
[2]
https://lore.kernel.org/linux-security-module/501216.1749826470@warthog.pro=
cyon.org.uk/

