Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913942;
	b=Z+2YSXhoJBObuTdFeKZ3Kkgu6qfW2emIfEsGpytbNcOwF0/jp087RhpzG8llkpIfXKMy
	 8Iryg0vFAG4SHJVUIABcdt4qybDVeWzkO69P0L5Jf3g4M2rEbNvvUDFDZ+SzzNSxjXTA+
	 YC/yDh9dv0XoKNItxBuO56nIByMnRj5wY/KV6dTWuSMzkxATESyEZMaKFB1UajVPAWHXB
	 12/B0vdDGMfnVtGAJiYmLNR09csfCwvRq+sIgCSPd8KuH9eVjtMflHtHFfAOZeNHcQA7I
	 0AYLL5JwEnzY6WfzLpkEHQ76/94ZgeKxp46N9/3odAwXtSDtTyeiDXGHegdJ+8bZkxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913942;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=WAmaXBYwk1dWD8VYxJnsTNPocb+9gSX7aEnBamzuti0=;
	b=FqlF6yKAzXZLWXp+DTa3HtutaUS8LPm8WUzsErWPB5GIyHtrCKYZ0ab7r4DEkW3haliW
	 DKhchFvDjEJykSPwLbf8RMhu9nJWdao2bFuVUd7DbwiO6I8tMXmCZ29slm7lsNqWXYmKz
	 QGZ4uCb21RyoVK8rUD7w8JwZlnB0buGWXmMPmgxylcw8y5wq9jszz7941BdnuYyAlsrMP
	 1hfPSpD6pMTdkgj5c9eseU8cuRmSLCpEd9oyL+HDoda3iCB6W3bkPloUqWNXbijLIwU6/
	 Aqz+5L5wDpKVR5e7U0WCZgbOWauLnoQYuUTSHhb5GMciKR1geB5cg+mkwz9+YN+W3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79897606A31A;
	Thu, 10 Dec 2026 14:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79897606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id AC8CA68D0D; Thu, 10 Dec 2026 15:45:35 +0100 (CET)
Date: Thu, 10 Dec 2026 15:45:35 +0100
From: Christoph Hellwig <hch@lst.de>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: Eric Biggers <ebiggers@kernel.org>, corbet@lwn.net,
	skhan@linuxfoundation.org, rdunlap@infradead.org,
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
Message-ID: <20261210144535.GA6070@lst.de>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com> <20261209030904.GC2380@sol> <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com>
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
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 10, 2026 at 10:33:38AM +0100, Roberto Sassu wrote:
> It would have been great to build all the required parsers into the
> kernel, but Linus objected to parsing RPM files in the kernel [1]. This is 
> why I left the rpm parser [2] out, and allowed it to be loaded from a 
> separate kernel module, so that Linux distributions can keep their existing 
> RPM headers.

Adding in-tree hooks for out of tree modules is an instant NAK.
Don't do that.

