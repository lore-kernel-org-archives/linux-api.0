Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909926;
	b=m/uNrU4EeooK0JLCq8y3+6CeMrfkw1yJR6DrnruM4AQB5VUHA2JNsPWV1f1oq9t4bEE8
	 /tjnLTPmHVG/ZdNUOC6rpH1llw1t8jWIUD37J+46QIGNHzd4itDzIbC5YqWqViuR/rJz1
	 9SrwWjcZUtBNPCAmdSj6NGTWqPtDUtVwnh8SIm3rXKRvDq4pcX2TF3QSFehecw3EwMsJu
	 Lic5GOClvKIma/SbPytGz1161DdrSkf9SoanSqYO4D5nI+8+j8aKeDweQhVlDNpKz6PDS
	 Uo0lPL52ctocN7Wxa6NHEqupDNQK48WJWYalp4d5saV9oZKanfjVUuPjHO2+vrHn/wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
	b=Y5zJejHZd6GJBaE9oXdUs34VipKBf4w6EjsXSou/YuKUHWShBI3H5tzpBrYhZdwRfpCG
	 eB7fy3Khu+U+6OMpNXxdGcWAnRxw/622Pn0JeJXENjsSiAJeQMMBeb/oHaSbmJRsYRgqA
	 rqe4OBVTZ2kD7dH7lOAVtklDUUFA7QiOGG/yxjnvowTjnoVJlD5cO36hURi3ZpjMDo/AJ
	 3k6A3WfVJ9PFuRktdS0dbC2czpFcwQnwo6GQmnMnZtQ2fETIMic4Qo241gTDWu41Pl8tU
	 f0Hls0T64JyVqC1eN58C+nPe8cCcvXWCO4aoMpFcfGZB1vDuCmj29gdUoGRZJ6om2Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=I7Uh+08h;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95D7606A680
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95D7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=I7Uh+08h
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so10250755e9.3
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 05:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796909924; x=1797514724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=I7Uh+08hbm2uYYxgCjp8ISuB2J+SLYoREAOKocCuhfAwzrCRLw7B/jBISV4jBTO04G
         d0vDGT6UTyYkBIu2D6A8HvrOpmbekLOfD1DVu++8m5mJn0QUygjnWjpVMa0saD5IoplP
         3mgtuQBb8caMzl7PuN4nffFnlepCR1PhU1/DwnhnigzUUcdAMpGTDL5iHiHWI7jbE6oT
         jgdw950I5slqxPilH8j9z9JQIz7J3abSnBI5NvnOyWHgVM4386jUjEH7flrZc2cLcBSk
         absZFQougmbWw9YneQeDhwjxniYq4JDw/sK19SVph5+yFNXqSLyqomMjT0Yxxm2rp5zm
         ABRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909924; x=1797514724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=zfbEcqYzeh1SgmUOmQCsV1tcLHl2xYgppNIhhJ35Ivq3W6qrczFjsdUb/mnbExZcfW
         q1q/FH1W/2n0Hu10hKVo2NISXY0Q2sx2FM0iI1IFhZJT2H0PrPsOo6pT42ZMYl7pFna3
         AxXvZgg5d//HetfZk98NMJt14GDwDN67h7UQvda3ATYh/LdQlACk5tH5erWjneHIxSIy
         ++Pk8k3jpfD2/gC+9uurS54QzkyTkfDpLIpXvz+v4quOgrlAP653zoHzrslZqnEzxtv2
         wlBJ797FpH5dRaTcBUyln2Bv2fzKx5cnlXrNBt3oa3H0rKwC5A9BQXqQjvN+YqiwK+oG
         PGiA==
X-Forwarded-Encrypted: i=1; AL+hErGAzJM8jA7jO2lg6uQHnUCIgrURSHRA3zHEaVQ5uj5VA2TMgY5zbJ1ta+rZ8kSPI8D9kCObPxg9YZA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YsOdOx6OlHH0UEBTNYss43exG7KyL8O+5OvpKvvD7OS4/Jc1s
	sM9bYwed40yHOJAnC/G//6Pkhkv3mAVa5/JPVgSP876cSP4ruaGX4y9kTKwOTF8z5EA=
X-Gm-Gg: AZFdTZdu6sEQqkVpii0S2U6iXJh3FiDbylwsiTbQLGGxyrFltEi5LVrNOcIPmuCacEo
	1XvVz7q8VaN2kmNFxU9gkrol4LZUqULy/4aUCFGUHShJXi/gXjao7FCO4sW8NXHTvrIEtYAJA1g
	UchNYu5QlB3CbGP2LV6XJIDDk3QDQ+rg0fm1MDXinbDeDOX/9sE1un34W6s4ZY4y4t93KRjvJPl
	pTHRRWN9jPewRS+98rvlAH8n+exQNUbxs1CXnJ5m2VJHslFMnhqJ/Zp9OhDqlGMmPdm/TGLEejz
	iJsdqBIlGWAcf4pnJSgXf6SyPKQVTd0XrkNHIbeEJG2ghrXGk31fPTSufl3I0M7aSrQU823C9Q8
	GA5MkQ3NCHSMu1p8A7lO/M4B4ChJ5z3p+90u3sWX57RpwtJXL9b59b+Rk/p7MhIviBKveuMbgW3
	rTuIN3Vn5yDMcIjSnxcKHGW4xZJHwjY+JLz+fXJzXdiXuSWaVcfLpPMdltAhuIq6BBVAFL3/xr1
	9nRSN9JJBqlkmbdogBrnOTOUGfYhMUPEJyKAfON8+pY2bisaKVLBYzWYcXBj0JXb+FeEuqDlYv1
	XHr4IW2iNNNdw4puXrayybRTRiOiJo+YMvBjJw==
X-Received: by 2002:a05:600c:699a:b0:4bc:1c3e:c345 with SMTP id 5b1f17b1804b1-4bc1c5d7632mr37631945e9.22.1796909923946;
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm43809945e9.0.2026.12.10.05.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Date: Thu, 10 Dec 2026 14:38:39 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>, aik@amd.com
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axqq-zZT0WAZGpCa@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <aw16t1hwXcT89wRd@FV6GYCPJ69>
 <20261130203538.GB114472@nvidia.com>
 <axAlm15gTqRk45XI@FV6GYCPJ69>
 <20261202150802.GC868208@nvidia.com>
 <axErfyEaDkjcK5ri@FV6GYCPJ69>
 <20261208171629.GC139675@nvidia.com>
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
In-Reply-To: <20261208171629.GC139675@nvidia.com>

Tue, Dec 08, 2026 at 06:16:29PM +0100, jgg@nvidia.com wrote:
>On Thu, Dec 03, 2026 at 10:14:32AM +0100, Jiri Pirko wrote:
>> >If the tpm-ek isn't signed I wonder why it should come out here?
>> 
>> It is what the report signs, one step removed. REPORT_DATA of the
>> SVSM's report is SHA-512(challenge || manifest), and for the vTPM
>> service the manifest is the EK's public area. The verifier cannot
>> recompute REPORT_DATA without those bytes, so the report does not
>> verify without them. They are also the point of that report: it
>> tells the verifier which EK the attested SVSM stands behind.
>> configfs-tsm hands them out as manifestblob for the same reason.
>
>manifestblob is terribly misnamed, manifest should be a *list* of
>things.
>
>Just cramming a raw ek public in TPM format in there is weird.
>
>We will have to make a yaml schema for AMD to see how all of this
>looks..

Any volunteer from AMD perhaps, Alexey?


>
>It is tricky because the ROT is issuing several kinds of signed
>evidence and then the additional data helps to understand different
>kinds..
>
>There will be a signed pTPM EK as well..
>
>Jason
