Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653061;
	b=m1u551UTxYgGas61SotqwX+KXcdQcg5LQ2gLLZ4Qs2RvmB5w50saCa4iXYT4abU6fehk
	 kDWGPdkpnU17mvwsoKzaYlFBeqJFpM5Y2YA0x0+CaHrRNm1ti4SVZ5UqLoou2DIKC5/TW
	 gzglmyzgEjhCMlFbu4SaaumeD4Hmx52qyiYugzwedsU3aPyU0fQSKnsyLLYOeXsd48gfV
	 8YFBaghyZEv0fOHqcBWG9U/VYuepM15u9bQOzOcGKDDfBRuw6pf8Um0fHOQtj+OBeBIZC
	 7AF3rgHJ0C/nEVZC8XnsLQyiNVhMFottJn47BVv4szGaE0zjQ7/dIjPtzh13IysOZuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
	b=O9x1lt+OOQdgJQCIadne6gl1H2KfFPckqEUHZG9gYqKWERVYhgbqvrs1gCq2+qnw3FV4
	 eLPyOW3Ws375FXS7k1bh1nzbow4U3ZKWrsfVv0zwNlLgvlvZ/PCalogu3aB8kOIUrrGZH
	 ENEFkruOofp0KjOEeBNZYr5LeA8280WFhSracO0/iOLjmLwkC2cKx18IojUihFZRjWTVm
	 1ChHn5K/L5XhKIDd7hVgrdvrJcQjteOCg6PbK3wm1TRgYvXkaPbIYfJ6uyYq+xzYJ3ucT
	 3WIVRuH/YUwSS8MKeekFP5gNsBKitvmZ+ple/9fejbrqcgkqlJX52KfFggUfCnYc0tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="qNH/r7Ba";
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505B2606A332
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 14:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 505B2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=qNH/r7Ba
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so721056e87.3
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796653059; x=1797257859; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
        b=qNH/r7Ba+nYifHCcz3wVzxpRV7Dvvuwvw0ALm8XJ2k5j/H1h3tlfTVRDbgu0kOx693
         D3GxACvoeTO/w1N8m+mQlra4jo7T/I/0w5XPh7ReA8k8M7D/UlSLf29qDu9m6J5EfbQx
         wGoUnT0saRKONBbjAvCcGB8EhkfvcyoRutF9WjQTeOA7hMy7el+Zro/GWtB1qKs+kfu7
         cM2y80d4sdg/WBmZh1/NsMGZZteOwIYbkpn/2w379dttjJQ2DVwXdXS6cyCEXnwecIGz
         TOldyxM25L9+dDxz30hiATdxZ6lwLFj+p5PWAmM92ZFU9FelK/obv32eHtNkFfiz+dGC
         gZ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653059; x=1797257859;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
        b=FgU7aCn/jH/AJqG2gi8dEGrq6AwuoAldRfusmfq6PwExl34L68QVyCj/hRa3uCv3CC
         a+OvlJNEJzFtDYhQS8mLbaE+1sVDkTx1CkLd9JqOzUkJwxEJwg24cH0FMiQ0lmmPTAN2
         wVBo+wZNuDisKVxSVBWxNZAwoAGt76hMsxqN2uwjqsEBSei3a7DQrx+0EBsxDV3KoGtO
         Xs7F2yRR0mC0BhIzUoAVTIXqt7WyZv9viHQFFI/OhG1wysmQzYkEERNGDECP31KPaRQX
         Ww4pvxyEEUuOLgSYKRla4/LogcG433717msdSRcTtlHt7hYX/ydBBiD9Ca2k32unTqer
         /2fQ==
X-Forwarded-Encrypted: i=1; AL+hErF3KuEY65z0DItXVmxBX1/CKR1FI6LKACZh6NAwB9bsDOZmD30Nch4g0VVpFmvV6srOAHBTZVNGBgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH34G+/R5RwqMzwHQCfJqMzXm4rrDw6cjeQwUQDINa5cy1mktCI
	KljPx+3h+NMM7nlXDxLCR+JzSpqqToBKintXfnq8t5izTS9o4hFbWrLwFIICKCBWEsY=
X-Gm-Gg: AZFdTZe61EpcUZ1yuej+g3Ie9W3z23YUpAfuNysFTNN1xJ95MDHbXH7VYz3EzDR6JaZ
	8idyal3GLiYlkVTCWHED+CMXNft/Uvg9mQaaKHCKI776iG7WRRbIKa5I34KLj7W3jaHTxQs+krk
	+0PcGa55elevVpHMKt8cA1fDbgwKeerGzUA5hWiyL8eoJK9GVjweP6MzZdXWIRjVl6WyvjiA1oV
	RrIIqK+URf9vHCaxq9cLWxI9JDRe1yKMM2MzDJHmwCFyWjEExW8rAsTQ8/FTQ/HhSylGU18XuB3
	XERun/Miscw8OZTzGJCt7+XBbwM/QJhHzgFElL2nLV1s3ABKiml83StVBEE8piJiWMnoXpSfoC3
	VkIs1SeF5QsqjYIjBlQpEaqtrFLBDM1x+SVls7imQGU7iVpX74R/MyjbHLBYIqIJq21GYvZyv2P
	qATGAncs6J5OlvpNOYdFPSeMvsHRRWPqjsAQPjZImlnUNr1fGjWI3M2gKx6/9DUPG6LN0y+6nNK
	O7ose+TWyRuG1woGBihWxuRohG91suZgLJMo7OXXDkEIQxxb6WDpGMuz4WAfrhuJt8gbsZ8gSf2
	wBHq/WawQeDlxcLBVLp3ujM+TbQrIFwG6YCk
X-Received: by 2002:ac2:4bc4:0:b0:5bf:f39f:cfc1 with SMTP id 2adb3069b0e04-5c386188d30mr2750844e87.31.1796653059255;
        Mon, 07 Dec 2026 06:17:39 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb97sm37233281fa.35.2026.12.07.06.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:17:38 -0800 (PST)
Date: Mon, 7 Dec 2026 15:17:33 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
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
Message-ID: <axa9Zw07B2rlh06m@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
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
In-Reply-To: <axAf-XzKgcyP1Fmb@FV6GYCPJ69>

Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>>> >> +  # A layout of an evidence object that one vendor defines, given by the
>>> >> +  # device's family.
>>> >> +  evidence-vendor-format: extension
>>> >
>>> >I find this 'standard' 'vendor' distinction confusing. Is this an
>>> >artifact of the compilation process?
>>> >
>>> >This would be more usable if there was one enum but both this yaml and
>>> >the driver yaml can contribute values to it. If we made an 'extendable
>>> >enum' then the values could be full 64 bit ID numbers with the tree
>>> >coding so that the extension works the same way as a op and record?
>>> >
>>> >Though I'm a bit nervous about what happens if something in a driver
>>> >turns into a standard. It would be nice to be able to make the
>>> >driver's ID promoted to a global ID without changing the ID. That
>>> >sounds like something the generator could learn to do later I guess.
>>> 
>>> I see your point. Bit if we have 64bit enum value what included the
>>> family id, we still have per-family namespace of enum values. Hard to
>>> "promote to global id". We would have to have one range of enum values,
>>> some of which would be driver, some global. How exactly you see this
>>> happening?
>>
>>I would just do the dumb simple thing, if we put something in a driver
>>and realise later it was really global, then have some syntax like
>>
>>  xx:
>>    - new_global = 0x1212342345
>
>Ugh, hate this... Will try to figure something else up.

I was thinking about this:

Say we have extendable enum values, where child adds values prefixed by
it's family prefix. It is a bit confusing to see such in userspace, as
the parent values do not have any prefix. So should we add the family id
prefixes to *all* enum values according to where it is defined?

Also, regarding promotion. How likely is that some vendor-specific thing
(format, etc) is going to get promoted to something "generic"? I would
rather think that instead something new will replace it.

I think that 2 fields, evidence-format and evidence-vendor-format give
to the user very clear distinction about what it reads:
1) evidence-format X -> generic format
2) evidence-vendor-format A -> vendor/provider specific format
In unlikely scenario that vendor format A is going to be promoted to
something generic, X is going to be introduced and both evidence-format
and evidence-vendor-format can be passed alongside each other? That
would maintain backwards compatibility.

I would rather like to avoid oddities like mixed enums and promotion.

Makes sense?

[..]
