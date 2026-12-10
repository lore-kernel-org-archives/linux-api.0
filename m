Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944276;
	b=xT0Q8zA2y96VCL64gcy8vmrpvXYjvZ0NoohfUy0UwF3We60OcUP6xjpXDKLOxzZiu1Ks
	 cWT6V6CN+s5JTO0P0MjHuIriv1fyVaGOFryNjX9st80SvHPhhTTMqxEwSVrjZs4zevvrB
	 Bx/YOkT9jiCJ1rC3s948G9DjnH4PpkCjo3IjmSd/X4Teub0+cI2P2TGZJA5qq0+n2bLBF
	 H1viJ3CXIb3fBYfim9cUBYN8/afBSgrtRiMSnBf1OMU0OoQnyB3UMYRSH+joXExkD+zPl
	 wnh10iOGbr1AofhOMSnqYBGb01JhcV20LB+05bxe/DOeN0LNB7tp5NCCBeNeoVnoROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944276;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=d7ocDpx1TIoqDh9HQ5oO+FsUR6NlvkMsrs68B3/+7bk=;
	b=c55WsslGO/wwpXsSnK/0Wp0Tyz3p0wx/HO8yL+DMiFb3fgeU7UqoHHO0JwCw67bvXrJV
	 bn9YcytmkW6r+Y2tfmruZQXP3RLSgjz8+GERhNmbVw2BG9n/xf5CziG0xlUBz3y6V8y4A
	 6koXLWNrojAE4rzeRMHLV0d25CPpy49U0XHczXoq5FFNq13rLQWJc7s0BWaL6FE06Ik+Y
	 M6oEK8UuAhiK+Mij3DadBRc9bTyVxNCXxvJ0MxmBsOxjuRWtouFUdng4aHK4Pq7du4+QB
	 i0ucXLwXQBfVWnYJFgbONZMIyUeQXxv92l4P8wS0cG7hkwu/PvuCmMiyW2RVhGs99pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=none smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FAA606A31A;
	Thu, 10 Dec 2026 23:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jlpML4sf6zpVDf;
	Fri, 11 Dec 2026 07:10:06 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id D900A4055F;
	Fri, 11 Dec 2026 07:11:10 +0800 (CST)
Received: from [10.81.204.128] (unknown [10.81.204.128])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0A2e911MRtrXtMLAA--.5817S2;
	Fri, 11 Dec 2026 00:11:10 +0100 (CET)
Message-ID: <716e2678-377b-4dd9-a196-04877b8fddfa@huaweicloud.com>
Date: Fri, 11 Dec 2026 00:10:42 +0100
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
Subject: Re: [PATCH v7 00/20] fs: Introduce the Integrity Digest Cache
To: Eric Biggers <ebiggers@kernel.org>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
 mcgrof@kernel.org, petr.pavlu@suse.com, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, akpm@linux-foundation.org,
 wufan@kernel.org, paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com,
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
 <20261209030904.GC2380@sol>
 <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com>
 <20261210214330.GA1983@quark>
Content-Language: en-US
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
In-Reply-To: <20261210214330.GA1983@quark>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:nRC2B0A2e911MRtrXtMLAA--.5817S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtF43urWxKF4UGrWUWF1fCrg_yoWfGr47pa
	yagF1Ykr4ktr1xCwn7Z3W8ur40k3yftay5WFn5JryfZw45uFn2vr1IkF4Y9a4UKr4rGa17
	trWYqryrKFWDAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_Wrv_ZF1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26rWY6r4U
	JwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0
	EksDUUUUU==
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAJDWsaHmt9kAABsu

On 12/10/2026 10:43 PM, Eric Biggers wrote:
> On Thu, Dec 10, 2026 at 10:33:38AM +0100, Roberto Sassu wrote:
>> On 12/9/2026 4:09 AM, Eric Biggers wrote:
>>> On Mon, Dec 07, 2026 at 03:45:40PM +0100, Roberto Sassu wrote:
>>>> Digest lists are retrieved from the default path, a file or a
>>>> directory set at build time and changeable at run time through sysfs.
>>>
>>>   From what I understand from looking at the actual users of this API in
>>> your git repo (which were not sent out for some reason)
>>
>> I haven't sent out the use cases patch set, due to the already high number
>> of patches in this patch set, and so that people focus on the actual
>> mechanism before looking at the rest. I can post them together with the next
>> version, if you prefer.
> 
> New kernel infrastructure needs to be submitted alongside its users,
> since otherwise it cannot be evaluated properly.

Ok.

>>> this feature opens the file /etc/digest_lists at runtime through LSM
>>> hooks for file operations (e.g., bprm_check, file_mmap).
>>
>> Yes, the Integrity Digest Cache internally reads a file or enumerates the
>> entries of a directory when its users query it from their LSM hooks (e.g.
>> bprm_check_security, mmap_file and file_post_open for IMA).
>>
>>> This seems like a very bad design choice that will cause a huge number
>>> of problems.
>>
>> Could you please be more specific?
> 
> There are a lot of re-entrancy and locking hazards, which your patches
> go through a lot of trouble to try to work around (not very effectively)
> using hacks like the fake digest_cache_cred, mutex_lock_nested(),
> offloading to a workqueue, and disabling the cache in hooks called with
> mmap_lock held.

Fair, while I think I solved the re-entrancy problem for the digest 
lists, I didn't pay enough attention to the parsers. The workqueue is 
not used to prevent re-entrancy, but only to read the digest lists 
without being interrupted.

> The fixed path also doesn't work well with namespaces.

Yes, I was not planning to support containers yet.

> Opening files from the kernel is almost never a good idea.

Yet, we do a kernel read in the following cases:

	id(FIRMWARE, firmware)		\
	id(MODULE, kernel-module)		\
	id(KEXEC_IMAGE, kexec-image)		\
	id(KEXEC_INITRAMFS, kexec-initramfs)	\
	id(POLICY, security-policy)		\
	id(X509_CERTIFICATE, x509-certificate)	\
	id(MODULE_COMPRESSED, kernel-module-compressed) \

FIRMWARE, POLICY and X509_CERTIFICATE are opened by the kernel itself.

>>> If this feature is really needed it should work via a "push" model
>>> instead, where userspace explicitly loads this data ahead of time via a
>>> UAPI for that purpose.  That's how everything else works.
>>
>> That is how the old IMA Digest Lists/DIGLIM worked. Unfortunately, it is not
>> the most efficient design, because it forces you to load all the digest
>> lists in memory, since you don't know which ones will be used.
>>
>> The Integrity Digest Cache solves this problem by loading the digest lists
>> on demand, and by making them evictable at any time together with the
>> inodes.
> 
> Mutable files on a live filesystem should not be treated as an in-kernel
> security database.

Sure, digest lists can be protected by fsverity, and this is actually 
how IPE verifies them. For IMA, fsnotify takes care of invalidating the 
integrity evaluations done with the modified digest lists.

> Your Documentation/filesystems/digest_cache/performance.rst cites
> ~124000 files across 1883 packages on a Fedora VM.  A flat array of
> SHA-256 digests would be under 4 MiB, which is not prohibitive.

It is not the memory that worries me, even if we should always care, it 
is more the overhead at boot, while all digest lists are sequentially 
parsed. I already tried that route [1], and from my experience the 
system gets stuck for a few seconds at boot before it moves forward.
> If it seemed like it would take more, that is because the current
> proposal wastes a lot of memory by not just using a flat array.

Yes, the fsnotify mark adds some memory overhead, but only for the files 
that are queried.
  > If it needs to scale to many millions of files on low-RAM systems, then
> technically it could be optimized using Merkle tree proofs.  But really
> it seems there is no need to even go there vs. simply using a flat
> array.
> 
>>> The concept of dynamically loading "parsers" via a custom in-kernel
>>> re-implementation of modprobe also seems broken.  If they are so
>>> critical that they are needed for the real modprobe to work, then they
>>> should just be built into the kernel.
>>
>> It is not a re-implementation of modprobe. It is an alternative way to
>> call the finit_module system call, with arguments allocated by the
>> kernel rather than user space.
> 
> load_parser() hardcodes
> /lib/modules/<UTS_RELEASE>/kernel/fs/digest_cache/parsers/, manually
> guesses compression suffixes based on Kconfig options, opens the .ko
> file directly from the kernel, and invokes ksys_finit_module().
> 
> That is a partial in-kernel re-implementation of modprobe (and one that
> also depends on whether whichever task happened to trigger the LSM hook
> has CAP_SYS_MODULE).

request_module() does not suffer from this problem. I will think of a 
solution that addresses it.

>> At the very beginning of the boot, modprobe cannot be used, because
>> there are no digest lists yet to appraise it and its shared libraries.
>> Loading the parser module directly from the kernel solves this, since
>> the parser module is verified with its own module signature and does
>> not need a digest list.
>>
>> It would have been great to build all the required parsers into the
>> kernel, but Linus objected to parsing RPM files in the kernel [1]. This is
>> why I left the rpm parser [2] out, and allowed it to be loaded from a
>> separate kernel module, so that Linux distributions can keep their existing
>> RPM headers.
>>
>> In case there was a misunderstanding in the discussion, the RPM parser does
>> not unpack packages or verify signatures: it only reads the file digests and
>> their algorithm from the RPM header that user space stores as a digest list.
>> The parser is minimal (about 200 lines) and was formally verified with
>> Frama-C.
>>
>> Beyond appraising a full Linux distribution with the rpm parser, the
>> Integrity Digest Cache enables a variety of use cases, as I explained in
>> Documentation/filesystems/digest_cache/use_cases.rst (patch 20). I hope to
>> settle on a good way to support external parsers, so that we can focus more
>> on the Integrity Digest Cache benefits.
>>
>> [1] https://lore.kernel.org/all/CAHk-=wiU24MGO7LZ1ZZYpQJr1+CSFG9VnB0Nyy4xZSSc_Zu0rg@mail.gmail.com/
>> [2] https://github.com/linux-integrity/digest-cache-tools/blob/dev/kernel-parsers/rpm/rpm.c
> 
> As Christoph noted, adding in-tree hooks (let alone a custom in-kernel
> module loader) to support an out-of-tree module is a non-starter.
> 
> More fundamentally, package-manager formats like RPM headers do not
> belong in the kernel at all, whether in-tree or out-of-tree.  If this
> feature is added, the kernel should accept a single, simple, flat binary
> digest-list format whose parser is tiny and always built in.
> 
> Converting distribution metadata into that format belongs in userspace /
> build tooling, not in the kernel.

That means that a system administrator is always involved in doing the 
conversion in user space, signing the converted digest list with their 
own key and loading that key in the MOK keyring. Would you trust this 
process in the same way you trust software vendors signing their 
packages with their HSM? Would RPM maintainers/Linux distribution 
vendors be willing to generate a custom digest list for every package 
and inject it into the RPM?

> In any case, the huge positive diffstat for these patches + their users
> (including many thousands of lines of documentation, which apparently it
> needs because it's so complex) strongly indicates that it's
> substantially overengineered.

Complexity was definitely not the reason why the document is long. Sure, 
there are a few sections about how to address the re-entrancy, but most 
of it is devoted to fully explaining the design without taking anything 
for granted. And yes, probably in a kernel mailing list, people would be 
able to infer the low level design by themselves, it is just that I 
already wrote the document as part of a delivery, so I thought sharing 
it would help the review.

Thanks

Roberto

[1] 
https://lore.kernel.org/linux-security-module/20190614175513.27097-11-roberto.sassu@huawei.com/

