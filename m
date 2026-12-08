Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691301;
	b=z9aXOK/2jyzcg5Js5EifhNvNQJVOYmXgqZf4wHB7V8hKMvoEYofJB9yVuDSxF2WBlKtT
	 m9Zmy3ReFSo5sCa6rJhLRegdzM/yazd0fz5QMQDYsEPB3Js5aLNFKo36dSSNiV4pMPK37
	 oYyl7xDIqzw9Gx6/U4DUkLvy2ZSRdPBbRl9a6tl/4JEu9yi+9uXIFaNz4ooYBSNmmFcdx
	 pBjnte7smUxwUZgzgtaCV3dCboyR80KvXqmrzPI8lxVtwRNYK7uDMhP9/YdLV6y10q8Dy
	 sBje1B6O8ZQOtVxy8vOtNKLVfC88/fTV3AWrNeiUp2UPgCTgvy/QBc/4qL5gZLrJsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
	b=E490RherD4pWf+0XLVk5q+Zb9nvLuw5gjnXemhdNCSOr0NNZQ5L4UOjjLHdizq8PJdpq
	 +MNK5vaA6H1Y7hgd5Qxaii4Ekv4dsOgffC7MR6JYtGoD6MUUrw9/cDHp4KRf6PpIlZo18
	 QGnBEohqwJJd3tciTp+o8sTNyfJ6tW24qkeC/MWgKjO2xUpgPArR7tWn2VTA2l/hxSBT6
	 O4fmcUbz9ST7HH3fEGPhNiA0541JRPi+4w4QojQ/sFAdQZZUsE1CHYLZunuQyaLKqma47
	 3SLaEPIYztYqOtgwH7u0lmtkQ5ZR1RyWfujOJr97JM0r9c/i27YB1uVUQRoyOksZQyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="Y7f/X/KW";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1D5606A32F
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 00:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Y7f/X/KW
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94961bfe1a0so266749885a.3
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 16:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796691299; x=1797296099; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=Y7f/X/KWrcZsI6ioAH0wk187j44Xpb7UQ0T/hMGw9anHbZC291d/ucb9nsO3qfotVg
         /uf6gDsUB7ISQkt3RmeFY6MyjONsS8YyR1NSvEmX8SejiHhaPMQERg8E0LGFJVTR4SwE
         5yyf5PFPwu7XIrAjraO2oCzOeG7JL8WHSzuz7C0RT+TlmFnFZUfkXoMrzxYlqnpXUG31
         qniRts4QAT6gRtvPYSxZ/ll0Nzi9TPy3y+j030PMmbDhVU8eppWBa70zX/y1miMupRRc
         ZF6dV5xRNnlZdxqpLpEs68pio3WZQ0YZxjdFHJy9gZbiSYnvs/Qn6Ar/vVe0wLTi6b6R
         c+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691299; x=1797296099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=hfLQ6f8wV+QVkw3Me8F6YYUpANx3IKTy1787RFFkB5ixHrcclu5Ffl+MbblBEkFFER
         AqPAPQUyn+okl5gUVnfOOEjoWO7U3jUzaHlg5dT70CS0TPFR68H6mqqVJkg3NdRlITWO
         j0EPW792J35OEupqmAKvVhWNxMv7//3tdYoa28/1ARrTfzzBwMppPFCCJjGTzc1axUlz
         ioLnjoDPM8QjKlh8VhFFb82DsDrO07d2Kja/yZTUmN7jakMLXI9nohpNHpcfQ1vvUgj9
         25Z+bOOg5It3lm6XNKQc+Oi/cZGxa2RxyvG9dpsWFUmmsXMxz1Uyn+ZwcqLVwDN7bVPq
         0+rg==
X-Forwarded-Encrypted: i=1; AL+hErFOubXHTSeKHpiiEBm/MUKMV9XMdSSYfopuAhI4HLQzBbA3YB+7IB6UZruRZnZ0zJsNRk46ShCrSFc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4eTupE8T5xJ9TG9WvZo36hobAe+bqD3zznwpoQEoeAaYdYt83
	+cNZFcc7C2PIw2kedJemvrDLADicaFu3ut7EoJCmzcyOg47F9g/Ye2lD0PD9Kv5qzvGeTJYXjIW
	wPKFS
X-Gm-Gg: AZFdTZc+jR2yAeG2qRHrszsUnUaaylQebij7u40LxkhCXOIoBOmXr9nI+TYFCFj4Vfw
	PXVepE41zSznEwlZxLnRvTlNnxKu7t+ABlznK1UB8Q5A4NveBexx0auG0ekTr5gOEZTC5dR2bMj
	nLqbLAGXKiozD/KUk35sA+0SNBwNsGSnVqAF/cXAxtfWUWpEm4/ruGu0oQbxTmTgGV/vBCafZdf
	mLtI44BfN0HAIYUJoZVQf4VMqwobixV2gK+cZremyVfiRZgpqE/Z33UVsJrIT1p2abk7bwvU2Kw
	C4fhtPinTpb6njwdkGTOgOSdDoh9pTvg3dnXdSIvU0DBKThbAWpvtz7R2OB5zDr7M4ZayxTS4kc
	ZT39+H1L2crocvyVYlFxEDqWOVBFuvfFrQn9v7EyL+nJPktqenkuytDUCX6aGS7sEhIjwETzGuO
	irGOWRcugToBGi8wPcT1TnnAs2tabS62ZrdV1vkT36vL1LKEJZjpW7ZYgLrIVdwvzk3kGR2qi3h
	Ez4rABwHfXrQiegcYAM2nSYpORUNtuY+GeYFirFjyAnD76SnAELSwmObE3pwmsNqpuPFnlCeMge
	vnBBm0x40juK3gSV7zfKb6rJiytu41kyx3rKzlylIMmnf8bb3iXVC2LBQo1EfTwcesy8cEArX4/
	t6ZhkmE8BAnMHOSpfJN4bcsoGIjiLSw==
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1883846685a.20.1796691299324;
        Mon, 07 Dec 2026 16:54:59 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm1048143485a.31.2026.12.07.16.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:54:58 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajTu-00000001k64-0Baw;
	Mon, 07 Dec 2026 20:54:58 -0400
Date: Mon, 7 Dec 2026 20:54:58 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <20261208005458.GR1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
 <20261204172102.GJ1074888@ziepe.ca>
 <yq5aqzfuzjn6.fsf@kernel.org>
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
In-Reply-To: <yq5aqzfuzjn6.fsf@kernel.org>

On Sun, Dec 06, 2026 at 05:49:25PM +0530, Aneesh Kumar K.V wrote:
> Jason Gunthorpe <jgg@ziepe.ca> writes:
> 
> > On Fri, Dec 04, 2026 at 01:27:41PM +0530, Aneesh Kumar K.V wrote:
> >> Could we also avoid taking ctlv->registration_lock in ctlv_device_add()
> >> and ctlv_publish()? TSM drivers may call attestation_register() while
> >> holding their own locks. For CCA, registration holds pci_tsm_rwsem, so
> >> taking registration_lock here introduces this dependency:
> >> 
> >>     pci_tsm_rwsem -> ctlv->registration_lock
> >> 
> >> CTLV operations hold registration_lock while invoking callbacks, and
> >> those callbacks may need to acquire pci_tsm_rwsem, creating the reverse
> >> dependency.
> >> 
> >> I think we should preserve this lock ordering:
> >> 
> >>     ctlv->registration_lock -> pci_tsm_rwsem
> >> 
> >> and avoid taking registration_lock during ctlv_publish() and
> >> ctlv_device_add().
> >
> > That doesn't seem like tsm is using its locks right. Lets not create
> > another rtnl_lock :\
> >
> 
> 
> I have been reworking the TSM locking. The simplified scheme removes
> pci_tsm_rwsem and separates association lookup from operation state:
> 
>   - pci_dev::tsm_lock protects lookup/replacement of pci_dev::tsm and
>     taking an association reference.
> 
>   - pci_tsm::lock is a per-association mutex protecting connection and
>     session state, including disconnecting and the usage counts.
> 
>   - arm_rmm_pdev::lock protects the firmware PDEV state and shared
>     communication buffers.
> 
> Connect still holds pci_tsm::lock while running the backend connect
> callback and registering attestation. This serializes connect against
> disconnect and operations on the newly installed association.
> Attestation registration calls attestation_register(), which in turn
> calls ctlv_device_add() and ctlv_publish().
> 
> Later, SPDM start, evidence acceptance, and end run with
> ctlv::registration_lock held for read. For the CCA host, these take:
> 
>     ctlv::registration_lock (read)
>       -> attestation_dev::lock
>         -> pci_tsm::lock
>           -> arm_rmm_pdev::lock
> 
> pci_tsm::lock is needed here to serialize session transitions against
> disconnect. In particular, start must check the connection state and
> take a connection_users reference under that mutex.

This seems like it is duplicating the attestation_dev lock? Why do you
need another lock?

The SPDM session is owned by attestation, not by tsm.

If you disconnect, eg remove the tsm then you remove attestation and
its locks will ensure it is done right.

If you want to defer creating, or destroy the RMM's pdev then that
should be alock inside armm_rmm_pdev's memory which is only allocated
once when creating the attestation driver.

Jason
