Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935534;
	b=wRE7sKHT902BRNjEH0HjDZ0wmXBLWOyKAxcX8IDfMGdy3JT9qtx6nxvZ3A5H+P3CrMAc
	 00BeVvOuheNFy/29dExUKFqW/5ftgUcDjTKl2+F4DEILcIt4zqyB3OEKa1SSmOEtqIyT7
	 OaPw0XjQcwglKjLOTpNgbfJYVtJIhOm049h1ZS7kBP9OR1al2xufZDTgxrdnz7BOBBExY
	 LLxtT+wGck3ADUEBn2+itMr8/AOxRtvrIPHXw77Tu17uFDvJn2hZ7mLhofkdxHsCsj2B9
	 QuEXSjgHwxJDjr00Xi4jW1rCFmVNI7r0dn/rInw4u/3cxSkSTjtPj+Aa8gc2p7kvBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935534;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Z7OQsP2nTGtPB0YeQuzOvrlu6UvkW+y70JOQyuKBT70=;
	b=zDnLBoOGuYO/U1mbezWcVDZL3kBoMrqNmrYncvsUaBN2kBktR28BBDXfqCBiOBUUgTKe
	 qaPurbfc58lOLgtO2Stsy6YT99Ym7gwno/swS16QdoFlzubruZV8W8SP1wEELMaS+8yd6
	 FHfeWrcFf401dpOey6+dGPyOfZZ02NymjvKTG9KGSAVozmf4YWJnn9QIUNi/qZHuuFwEE
	 2LHRyDYbTj9vQ4quFgyGMeLzIxCbvcTJPabArwgSF4HhauLgIAvMdNlHo8FkVoGQxL/lj
	 jiJJM76SwfCeeCUQ8HxG5b3Aq8wvt7nkq5TObj0JDZN7V1C258t+NVTreY1Qoy7GbZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.46
Received: from frasgout13.his.huawei.com (frasgout13.his.huawei.com [14.137.139.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7698606A32E;
	Thu, 10 Dec 2026 20:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7698606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.196])
	by frasgout13.his.huawei.com (SkyGuard) with ESMTPS id 4jll780C5HzpTr0;
	Fri, 11 Dec 2026 04:44:20 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id 1ABFB40009;
	Fri, 11 Dec 2026 04:45:24 +0800 (CST)
Received: from [10.81.204.128] (unknown [10.81.204.128])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0D2lGRLDxtrXi4MAA--.5795S2;
	Thu, 10 Dec 2026 21:45:23 +0100 (CET)
Message-ID: <7ef62a73-f365-4e8a-a626-54d59dd3f530@huaweicloud.com>
Date: Thu, 10 Dec 2026 21:44:56 +0100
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
To: Christoph Hellwig <hch@lst.de>
Cc: Eric Biggers <ebiggers@kernel.org>, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, viro@zeniv.linux.org.uk,
 brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, petr.pavlu@suse.com,
 da.gomez@kernel.org, samitolvanen@google.com, atomlin@atomlin.com,
 akpm@linux-foundation.org, wufan@kernel.org, paul@paul-moore.com,
 jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com,
 omosnacek@gmail.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-api@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, zohar@linux.ibm.com,
 dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com,
 linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl,
 mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com,
 dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com,
 petr.vorel@gmail.com, lennart@poettering.net, kgold@linux.ibm.com,
 linux@weissschuh.net, Roberto Sassu <roberto.sassu@huawei.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261209030904.GC2380@sol>
 <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com>
 <20261210144535.GA6070@lst.de>
Content-Language: en-US
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
In-Reply-To: <20261210144535.GA6070@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:2hC2B0D2lGRLDxtrXi4MAA--.5795S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tw43Kw4DXw1UAw1xCrykZrb_yoW8XrWDpF
	WfKr1rJw4Dtr40yan7Aa18ta1YgwsayrWaqF95JrySywn8urn2yr1xZrW29asrCr4kGa1j
	g3WrXr1UKayqyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS
	14v26rWY6Fy7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWrXVW8
	Jr1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvj
	xUVZ2-UUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQAJDWsaHnx1iQABsr

On 12/10/2026 3:45 PM, Christoph Hellwig wrote:
> On Thu, Dec 10, 2026 at 10:33:38AM +0100, Roberto Sassu wrote:
>> It would have been great to build all the required parsers into the
>> kernel, but Linus objected to parsing RPM files in the kernel [1]. This is
>> why I left the rpm parser [2] out, and allowed it to be loaded from a
>> separate kernel module, so that Linux distributions can keep their existing
>> RPM headers.
> 
> Adding in-tree hooks for out of tree modules is an instant NAK.
> Don't do that.

When I introduced the parser framework, I did have the rpm parser in 
mind, because giving appraisal access to the signed file checksums that 
Linux distributions already ship, at no cost for the vendors, seems to 
me a very compelling argument (I know what it takes to inject a digest 
list with the native kernel format in each RPM, because I did it, and 
believe me, it is not nice).

I didn't think of the parser framework as an exception, since 
filesystems work the same way: parsers call 
digest_cache_register_parser() from their module init function, as 
filesystems call register_filesystem().

The first user of the framework is the in-tree TLV parser (patch 10). An 
additional benefit of the framework is that in-tree parsers can be 
selected individually and built as kernel modules. So, I could submit 
the rpm parser for inclusion, and whoever does not want it can simply 
not select it. Or, if the problem really cannot be solved, I'm fine with 
leaving it aside for now.

Thanks

Roberto

