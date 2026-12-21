Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883119;
	b=NlKrJO1ORDqcqBFBANnBD1KyeuAvzIrQP+12Ql4+GZrvOyVvY2XfFDC8QU6pFdK54fNr
	 5JLpmYJ+ClcIJdZBPeOG6rXPEuMkvlEprXkTJwFexMgZhB1xk9brAXV2kNMKavWqEHwuN
	 EAyAc8OGekCltb4wW0BT4mAU8GWUIsIjfTv1Y2FxWlQ1igOCYI1g7l4V9mywpG/eMCcxk
	 lbvS5P7MwiR1WyAudin2QR2TE8LQbnB3FwXFheh2eQcq0gOc2O95neg2L38ZyVk335Kbw
	 RCBcm1SMlvjY2lJUyYvq7tdVDxF0fHQcG/ANR/hjtwpyjPWpec806kAYBv/o1XpbvbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T4nEK/x1/jxSFObF6QvMENWhYvTrnDbZR58cTJdmFnw=;
	b=VtA9AGbv5grVYdK7AeO75cqAZgNroyJXSbRv3H+PyBdcjyXgm09yn+wFA0Pc/tFDOKqB
	 O0jmyGWhrTLKwHat+N/RSFLcwdbpUVYnKC2f2O1MfXFHG0YDXSYmJqvM5piridvywd5kZ
	 u26spPG53SCrLdbIKm8+CJo/gJacr2haIT+UNuMsGn9AZvhVDaY8eoE4aoCJntFH7nqRD
	 Mg9R6uG7oTuTdYUSJnaCjFcaKIssPMuNP/yT5OfoPBe2Ns1mOQpgqQqFsskBvHPJHC3zk
	 XIRfszSmBp6jcHEtNwGkQBi1zlEOVBJc0c56222ur8xDrnQj/CapHxkX3yxAyPayS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ltzHxrLI;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7270F606A333
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 19:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7270F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ltzHxrLI
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9247e3ea98cso108546d6.1
        for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 11:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883118; x=1798487918; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T4nEK/x1/jxSFObF6QvMENWhYvTrnDbZR58cTJdmFnw=;
        b=ltzHxrLIHPY3O0/6NjZVYob6swThUguzOpRJyMixKv0DYEuvShOdnmfcALIBFuVlSC
         ZB2jUZhO6zzGklmD23qNYq/LJwnnuj6+MQ9HvbAAhExUsGn1gYvDSGGT9ie9miFyzyU9
         beGOBBk3kGdWsFjn8JHW4yfLnIRiHp2vRYcv7uaUJmGRDwOamNhSqWMvst/1cvEOA5lV
         1gars4U8NZ2vrGB+q1VbuweOMCAgEpWk3/K54eTnv+Q4Y8ed1ZmOiqRggzJjziAfP3pb
         yZ36eU1cgSAyEtNQXwmxHidC8R0PF0yIx0bR0a9HARZee4rCxU3siO08fBKuNo3eNgnI
         x9wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883118; x=1798487918;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T4nEK/x1/jxSFObF6QvMENWhYvTrnDbZR58cTJdmFnw=;
        b=L4i9R5BSKRyOoiNoSg3mliQvJj1b5vMVofRRGzENUSV9pzpCM6AmxWg2pbhygRBUfd
         GruH4vblp+DF3orsRnWZ3hQ8BNBbgSb2AWTTYCVKSjbSn0g3tFEZPkR27MDr/7hwUJbX
         pOV1OPmCXEQo6Gt4oaAWTjmU8g+s8BxV5gOhE5OWVdkyXlhzPb5k98rBbuH/cC5iFKtl
         buaOCFZ0O3yYyN8BHmrCdxowbxzI2gwX/wrUTFyjL6sH46RO9su5R7lYhcGD4mN3dhLO
         FVKmCTCNuoUUwvDT2h04GLKdtMp+zfHlWMCqd3Pp9dOkxX/EBDUejQLgwg2qLNBtt8/5
         8trw==
X-Forwarded-Encrypted: i=1; AL+hErH2wvUsSxAUiM2Do+06dCvC7i2+0E3hF5oMNfKvcrD+7KGi7bx+S/LuTW2X2JDLZlFI5JOKjVL5oMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOYz6hYAWlvI5k2Z5n33wbpUwqB1gsbPEhBFgMGsLxDK5y8DTK
	9NPxUz6H2W16WhjkTIbGJxHH/d4qSgxCIMIqwdq7hbYpuO6JphiH2f30OSHb+2+vts8=
X-Gm-Gg: AZFdTZefY8LgTJhjDLiR3fppYhg2t+zuw9YiYWw5ayaaWy353UuyyOf0nzuQzx0ubDJ
	kPsd1nI0R3wBwfzBBrbJeGgurVMEN5KErYJ8fov/57foEZU+IBQ271pzLM4Ph8GbhC7R4cb50HW
	99R0g4MgOWrrAC/gvdkvy4Az9b/v6BJfSn3QPUZMG9VnmcOZ0zVH+AKCBsFUkDCJQKhXKx6MJOW
	xAvZxbhSPgcan/IGYHNDvwYyViiP80B99TLnDAqkZY6lju1UISz1AI5a/Tlf46Vsf7Z9M6gxbcM
	0g9C3uayK48ffkafJmEVMSHRQsAt4sgMkN5AAM8ykwWRXN+P88fI9NDwZ8bSZ/wDe6gm91+G846
	g883piyAjL6VEghqAFunaTtltzT8B5un4j5kwfBonjyYm7pxTY/sd8oGiyAn37D0FGV5tzvxa4b
	DuDKWl5nelbC3oafwIxjv1cS82GuD0x0sSCtM4efxBerCWE0kEeWR7xhPEPGh3tdJevfwkXwxDM
	1gUQc5Lu2W7Ym4AiPpt8zBcHH6YFH5cxmrzm0Hqy825Ut5HWS8Fic6dfjpka520n8HsYBBAJBAD
	yCufESiUXnEBVZJJ6ciM0gd8Vkua4C26QznOQrLTYJuVpXioKLTPK/MH9S1phaV5uI8l+rxfIc5
	Hha4lS4jLYVkoCwPMvVJNi7UeqyfPolXQYO32ECkc48mJejIu4kbG
X-Received: by 2002:a05:6214:2507:b0:924:97ff:b26c with SMTP id 6a1803df08f44-92497ffb2e0mr46599386d6.50.1797883118414;
        Mon, 21 Dec 2026 11:58:38 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm19621256d6.26.2026.12.21.11.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:58:37 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjWn-00000001Ogz-1Pgd;
	Mon, 21 Dec 2026 15:58:37 -0400
Date: Mon, 21 Dec 2026 15:58:37 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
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
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com, linux-integrity@vger.kernel.org,
	GONG Ruiqi <gongruiqi1@huawei.com>
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261221195837.GG134039@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <4a90aeaab09ff623384a55d81d9f156d9f9b25e2.camel@huaweicloud.com>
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
In-Reply-To: <4a90aeaab09ff623384a55d81d9f156d9f9b25e2.camel@huaweicloud.com>

On Fri, Dec 18, 2026 at 03:05:09PM +0100, Roberto Sassu wrote:

> First, a RoT needs to be registered very early, before IMA starts or
> in general before the first measurement arrives. Requiring the core
> to be built-in is not enough: the providers must be guaranteed to be
> registered before IMA initializes too (tdx-guest can still be a
> module). Currently, if the selected RoT is not registered yet, IMA
> initialization fails.

Sure, I think if anyone wants to use this configuration they are going
to need to built-in alot of the attestation drivers. DRTM needs them
too, and it will need them even earlier than IMA.

I don't know if there is a need to further try to split them into
smaller non-modular portions, but that is an optimization we can
examine with data when we get an idea how much size we are talking
about here.

Maybe there is some merit in trying to split the uapi into its own
modules so less has to be built in but I don't know how complicated
that would make things. We did some of that in rdma, but I don't think
it was that useful in the end as we never split the drivers..

> Unmapped TPM algorithms (those without an enum hash_algo) must be
> handled as well: currently, the core accepts only enum hash_algo
> values, so such banks cannot be described.

How do you propose to handle them?

> The next step is the unified log. I understand the need to coordinate
> PCR extends on shared PCRs, so that the log can be verified. But
> coordination requires everyone to use the same interface, agree on the
> log format, etc. That removes a lot of the current flexibility, and
> every attestation solution probably already has its own mechanism to
> achieve the same goal.

I think we can push a shared log even further out, if at all. I think
it will be hard to fit everything into 4 MRs like TDX has, but perhaps
things will work out.

> I think only maintaining the ordered list of RoT/PCR #/digests extended
> should be in the kernel (along with an option to stage it to user
> space, like IMA does now), and the rest should be moved to user space.

This seems like it would work to me if need it.

But this series has dropped all the IMA bits and we are working on the
ROT framework, particularly the uapi side with an eye to having things
in a shape that can get to the above.

Jason
