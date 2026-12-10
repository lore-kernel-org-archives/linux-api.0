Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939512;
	b=HfEyl7nyql68/ZiKxRicmbAqgXrUfDPd+DxifVZVkMCIKo19+6cni3XTKVeA41bWIcvq
	 DVP0Pm1LykByRjUqWxi4LLJX+oDtZo51XmsQ/Oi8Ro+AnInlthX+gKmXNEhhFq1D2vV0v
	 y1LiIiHa2PyqWT5M+qeB0SgpzyRbHM/HNE8C0QFSz2FSw1jiKooepxNcj1e03oiP3GWhI
	 Yw/gLgfdp0M0RdYNCEShnEASFeJXsWmVlHxsCR2ZICEfoWat4zhsvtacAlIZLrQN2ZVy6
	 1w2Xvfj1Uh8+oVFBNswp3+mTnMUp64JAQY48byS2mYBTxz/0UUUt2lnVZw3W7fXmMcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939512;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7BLq+iO+7sGMj6X9rAmAk5S2TmMVY4T6+24dUBHePVw=;
	b=P8uaoiuQD4075/6d2fTl1TZA0/mhztt/7SQ39gkjS+ommKNgG07J6olaZg+AnTC2rJbo
	 6IwaEaYZg1Clt7V0lfWCqC5oflt26FLqaMMvZ+ihf9g0awEOk3lV1etdp607cPVyL2A6S
	 byFfhyTxvbLOUiA4TnHCC7kLfEzDLifrjY+0ubd6eNUO/YfKB+ysYvjUMqkN+J5L8jDhb
	 c0dvYQG2PGUFBBrgh7pkHX5EpgU8CfAdgMcL9LZxF50llzKj9aUkbmkzs/SQ6UWq0DbMy
	 BDgE5NnkT6HDBPsKndAQX38eHDlN0fMA/jD0CPqGtXANEe/kVxpHjoYWfhIcWYJ502Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5D0606A31A;
	Thu, 10 Dec 2026 21:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jlmbr1cdhztTn2;
	Fri, 11 Dec 2026 05:50:48 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id 9A7D14055C;
	Fri, 11 Dec 2026 05:51:47 +0800 (CST)
Received: from [10.81.204.128] (unknown [10.81.204.128])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0C2U2PaHhtr6EUMAA--.5193S2;
	Thu, 10 Dec 2026 22:51:46 +0100 (CET)
Message-ID: <0c2eedd4-3c06-4679-a732-a483514694e6@huaweicloud.com>
Date: Thu, 10 Dec 2026 22:51:19 +0100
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
Subject: Re: [PATCH v7 01/20] lib: Add TLV parser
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
 <20261207144609.401439-2-roberto.sassu@huaweicloud.com>
 <20261209025829.GB2380@sol>
Content-Language: en-US
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
In-Reply-To: <20261209025829.GB2380@sol>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:2hC2B0C2U2PaHhtr6EUMAA--.5193S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ary8Jr1fKFyDKrWDXr1kXwb_yoW8Kr18pa
	yq9Fs8Kr4vkF1Ivr4xua1xXF4rKrZ8Kr47Xr1rXr90kr98Cr10v3WIkr45uFWj9r4UKFyI
	qr4aqryakw4DJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAgAJDWsaHmt5ZgABsc

On 12/9/2026 3:58 AM, Eric Biggers wrote:
> On Mon, Dec 07, 2026 at 03:45:41PM +0100, Roberto Sassu wrote:
>> From: Roberto Sassu <roberto.sassu@huawei.com>
>>
>> Add a parser of a generic Type-Length-Value (TLV) format:
> 
> Will this be another case like lib/digsig.c where something pretends to
> be generic library code when it's actually specific to IMA / EVM?

The TLV parser in lib/ is generic enough to be used by other kernel 
components, since it is the user of the parser that decides, via a 
callback, how the parsed fields and data should be handled.

If the concern is maintenance, I already added myself to the MAINTAINERS 
file for it, and I will handle any bug report.

Yes, you are right, for now its only user is the Integrity Digest Cache 
(patch 10). If the recommendation is to move it to fs/digest_cache/, I'm 
fine doing that.

> The format also doesn't seem like a good choice for a security critical
> digest list.  A simple flat format would likely be much better.

Could you please explain why the TLV format is not a good choice for a 
security critical digest list?

A flat format is what I implemented first, in the IMA Digest Lists patch 
set, as the compact digest list [1]. It has a header containing the 
attributes of the digests (digest type, flags like immutability), and 
all the digests are concatenated together in the data block. Multiple 
header+data blocks are possible.

It turned out that while this format is very efficient to store digests, 
it is much less efficient in carrying other information, such as the 
file path (used to apply the trusted.digest_cache.list xattr to the 
files to verify), or file metadata (which will be needed for using the 
Integrity Digest Cache with EVM).

Actually, I got the opposite recommendation from Jani Nikula in v5 [2]. 
The strength of TLV is that everything can be arranged in the same fixed 
structure type/length/value. The parser in lib/ only checks that each 
entry header and value fit in the remaining buffer, and leaves the 
interpretation of each field to the caller (the tlv digest list parser 
in patch 10).

Thanks

Roberto

[1] 
https://lore.kernel.org/linux-security-module/20190614175513.27097-7-roberto.sassu@huawei.com/
[2] https://lore.kernel.org/linux-security-module/87ikvaovnf.fsf@intel.com/

