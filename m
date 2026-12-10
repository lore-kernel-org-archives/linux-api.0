Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895259;
	b=1G6Pa5h3GlCpBjCqn5BT24I6wJLuIa52jvmKyh1DSzEa5uPGSPTpaQav+irw1CeQL/7L
	 hDZcbMb1FsiCn97nPTpUff4nMmtE5i0z89tMPKN2oW6715MJTqC2GRp7s17DSODcoUTjk
	 tyWXi9xtn35T2p1hbL2CPcCgiOOZok5z6PTP0XEHhrg5VLwkSPxVIGZRHMJw6Pgcu/x3a
	 3ejf273NkmFuYMpmXNzlLqaAZIsJlkexhukw+5UJ35rGbibS1hFTdxGCjLyfFOdKysGJR
	 Vx/Nh671OXmAn5k4YZpxKRfXtXwcNHzmcPL8MM5S3rCT256xzgMPLXSZpYS0s3XeE8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895259;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dpxsv0eCzNHI+XxRpm+bfAypkzNReVzEVsUjO4sA1qg=;
	b=KUoaXI+sShNxOnak+VEqZh1bcIiAqClz3zSWKP5zU/cKj4aSWlfyOh8tMLDBe8kkrwMw
	 IFB7V7VV6xmIRs5fGXD9KDnn6Ii+IGutFi1J/0Aarx3tE7uhxdM6iw09p+1l81NdmxK0X
	 idPiC2ATB0xh9ZbWqDAoMSPt/Yyt+2Bkb5WBv4MbTexXPgpI7mwv7k8cSPWw43v11ugW4
	 ecbHKU2xeC9PqBMaV8vFkkxXwQ/uZLzUd45NK5np/ibGw7W3M9OZRb8yv6/Sj/iRei6P0
	 1Sch02S6pGfaDG6WEfzDu7HtgnnIvz9UBAKgqpAEKp0thRziAOfYWb7A0gVT0ERk/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.23
Received: from frasgout11.his.huawei.com (frasgout11.his.huawei.com [14.137.139.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BF0606A31D;
	Thu, 10 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21BF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jlSDb36Snz1HCdW;
	Thu, 10 Dec 2026 17:33:03 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 6B95C404A2;
	Thu, 10 Dec 2026 17:34:08 +0800 (CST)
Received: from [10.224.107.86] (unknown [10.224.107.86])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0D2Ot31cRpru6oKAA--.5174S2;
	Thu, 10 Dec 2026 10:34:07 +0100 (CET)
Message-ID: <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com>
Date: Thu, 10 Dec 2026 10:33:38 +0100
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
Content-Language: en-US
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
In-Reply-To: <20261209030904.GC2380@sol>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:nRC2B0D2Ot31cRpru6oKAA--.5174S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGFyfAw15GF13ZF43GrWrGrg_yoW5KrW8pa
	yagry0kwn5try8C3Z7A3W7uF4rZ3yrJ3y3GF18XryrZws8Grn2vr1xKa1j9a4UGr4rXFy7
	Ars0gFy5KFWqyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAJDWsaHmtFUQACsU

On 12/9/2026 4:09 AM, Eric Biggers wrote:
> On Mon, Dec 07, 2026 at 03:45:40PM +0100, Roberto Sassu wrote:
>> Digest lists are retrieved from the default path, a file or a
>> directory set at build time and changeable at run time through sysfs.
> 
>  From what I understand from looking at the actual users of this API in
> your git repo (which were not sent out for some reason), this feature
> opens the file /etc/digest_lists at runtime through LSM hooks for file
> operations (e.g., bprm_check, file_mmap).

I haven't sent out the use cases patch set, due to the already high 
number of patches in this patch set, and so that people focus on the 
actual mechanism before looking at the rest. I can post them together 
with the next version, if you prefer.

Yes, the Integrity Digest Cache internally reads a file or enumerates 
the entries of a directory when its users query it from their LSM hooks 
(e.g. bprm_check_security, mmap_file and file_post_open for IMA).

> This seems like a very bad design choice that will cause a huge number
> of problems.

Could you please be more specific?

> If this feature is really needed it should work via a "push" model
> instead, where userspace explicitly loads this data ahead of time via a
> UAPI for that purpose.  That's how everything else works.

That is how the old IMA Digest Lists/DIGLIM worked. Unfortunately, it is 
not the most efficient design, because it forces you to load all the 
digest lists in memory, since you don't know which ones will be used.

The Integrity Digest Cache solves this problem by loading the digest 
lists on demand, and by making them evictable at any time together with 
the inodes.

> The concept of dynamically loading "parsers" via a custom in-kernel
> re-implementation of modprobe also seems broken.  If they are so
> critical that they are needed for the real modprobe to work, then they
> should just be built into the kernel.

It is not a re-implementation of modprobe. It is an alternative way to
call the finit_module system call, with arguments allocated by the
kernel rather than user space.

At the very beginning of the boot, modprobe cannot be used, because
there are no digest lists yet to appraise it and its shared libraries.
Loading the parser module directly from the kernel solves this, since
the parser module is verified with its own module signature and does
not need a digest list.

It would have been great to build all the required parsers into the
kernel, but Linus objected to parsing RPM files in the kernel [1]. This 
is why I left the rpm parser [2] out, and allowed it to be loaded from a 
separate kernel module, so that Linux distributions can keep their 
existing RPM headers.

In case there was a misunderstanding in the discussion, the RPM parser 
does not unpack packages or verify signatures: it only reads the file 
digests and their algorithm from the RPM header that user space stores 
as a digest list. The parser is minimal (about 200 lines) and was 
formally verified with Frama-C.

Beyond appraising a full Linux distribution with the rpm parser, the 
Integrity Digest Cache enables a variety of use cases, as I explained in 
Documentation/filesystems/digest_cache/use_cases.rst (patch 20). I hope 
to settle on a good way to support external parsers, so that we can 
focus more on the Integrity Digest Cache benefits.

[1] 
https://lore.kernel.org/all/CAHk-=wiU24MGO7LZ1ZZYpQJr1+CSFG9VnB0Nyy4xZSSc_Zu0rg@mail.gmail.com/
[2] 
https://github.com/linux-integrity/digest-cache-tools/blob/dev/kernel-parsers/rpm/rpm.c

Roberto

