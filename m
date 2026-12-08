Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758905;
	b=ZO4D+hYcETQ2sMXbkRosALRNTRm3PxfhSPmqofAmvaKIpzGvvYoQJ3CSzr4vLrw+lI2P
	 M4sLP8tXOKdujr+fLSOKdTrZgiCWe7MWhDryQYsqom2x5TvQZnRrXX0jJ2khOul/vYMFa
	 4EmhBfeYsCcZ9fgYqqi8qqh+UobqjvpJob5TWfJfebmu2bykLiMCJ5g0ee/OTDdX/iqZ6
	 7CPrvXXGsff8u8+ceIi17u9d0L92+j9/6tF8HSv/BTj7qWHi/M8ETAYLbfeOqDlqB4Qgx
	 OjP82KJphjfK2vlTLu6SJRr7r7/keVl6WeypD6SiPNGY0bTpTFCKnn5mP6OZWzQun5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
	b=uj/mkhphad5osz1m1YqaMnOdI7C2v0Kte1eXXiIjUz7IPLoTJ/F2wMBPtBpHlAn9fc2m
	 qtf6djCGhuIy26Nbulkw5Pt6RFRy9CzTaXKbRKDVK5XFbb+bZteENhZZsMBiDfcPkhcPL
	 BroBvqcMDThSpzfb0fG6CBtcIWF1eIxQbZOjuwu6Je/471SrvNQsbAjmCDR9bm8AB6JWj
	 XLYxyg2G5dnugVPvbjmWSCFrHUNV+3a6JFagsFw4NOpHiPnT/ZgXnBllk+5P8NdaTakuW
	 9BnreaKznnAgxeP+E80k437u0ApX0OO1SRJH7ADi35Qhrnx6t0iLclzOHORR1L4UIHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=RFlZBtJ4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392E6606A330
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 19:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392E6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=RFlZBtJ4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so913025e9.3
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 11:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796758902; x=1797363702; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
        b=RFlZBtJ4rHSRkdiPzqv5FkJE9aXqfBkKAFyKKkXSwAqiisr2tfeUHsY5mWOuL0IMSz
         +q/+w3zs3dr+ueI4tc/fO/0F0YuMHN2fqAEX2wp8jUAcU8n8ktug5AG7vDTS0pEJ2VNt
         XJEbDsZSbhz5HcidGpVP3y8UYFewrJPBbQpTPeffRHp3Ms4Zkto1kDMFU/6ibqr1DcZH
         gWE4ladHjj8IyxbgLmLpvQrlUMSyyR3lgzrVKzp/96hlih8nuuBkzY8VkzdTLuusHpis
         vc8fA+IQGb41bHazd2kCGKrsy72yyMaVGrxKOHph1feqEd2TVWw3Z1kNUtAkGYe345zS
         gelQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758902; x=1797363702;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
        b=FfaAzdbLhJixonyyLw33/58gZ0Q8k7A1tFf10veHxFHqXfHluxpdlm+y2zCZedZLn3
         LUJaOSMZuB6x76UtFo70hCBdiNlMsudSoF7vnl5l5146y/QfsJ9Tmpcs13HG8QLSOUKi
         NgWQqqytJQ14hLdhBgxeXhynDKbFc/mn1lrtnN3xDbTHJtAUi+tFsFZEeSrMLwQu0KEy
         hLc4x2G0V9dCON5EsOXpUjzW8NnJgwei7sf/32ATBOzTNep2tU/xTvgf8selI4Ua07bu
         rpFwdSY0e+GMYwqYIWtqkMdC7aFBez/hzSgROW4f19TYK1nJIlM4bvT2n/vqdYAS+w+P
         6jtg==
X-Forwarded-Encrypted: i=1; AL+hErFBqJbX/oIGBunlQX1PQeMsNFWRLzpKe1/1AVlJpq5hL+zTGK3jI/4PLs71rSAYyHgPON4dnuv7Xic=@vger.kernel.org
X-Gm-Message-State: APuU4Z9E4VKqEhhCYL+wWaWaWUYLwEwhNra9NlccWbJHOqEfhmNUSQZt
	q4FhgtF0+EnuzKV9dXt2FmyTrKEg58ktPwjRsHDlTjZxO6oGSjTZ3gWbyx08rR+OhWA=
X-Gm-Gg: AZFdTZcalJoW0lyIKQzyT2GGCvYg11GE0YXQuBdN09VYxg8ss7jNm+wu/Xljera+01w
	aNxsABxKbM8MfoKNuK76Wd87lp5C4kyKgbbrMdIPVrkp8xtY3uN5L0AOLyrSaLeLtnNSqRjFy0x
	Hq69QcQhD7mXNQ+KZhpa8vUj9gV3XRpIU1ydREpLjtPtpIiuglpfuRkGykU6DS/QhVJYBbKK1Xj
	KjDTdw2DZu/D4XDeuziBuPtvzEZSWU32C0s9yG/4Qbbec9X2+b9VitAgoSLFhTdS5BY88ZMthPN
	+7ZFFH2yhzqh1IJEb8cMS9YN87HmpFKyCKgFpOvAmkKDXsmqoyWrJk8+1LQNWhZf2pPtpP9pIIa
	cQSXmzdyUmhDIBKQ4Me9R6t6c9kRU7ux0ZTonkM9GmpeP5bSJrLaq+NpaKQdhBUdfYjtIOdAtZ2
	Db56lSPoF1KD69CFM3e4aIdIgkVU5IoRh/2WBckZFYYgE7AsJ/faZKRwdeKNNJaF4qQj/aEaKSt
	pYe6GGABjrRYDEBTCs5YsdtRHmDvP+HUU1PRoZa2BPNtgOeXDiJarykce+P4g3NCKnfLx6Z8tdA
	+acgl9dYLDdhulJrX3ZmB4S9SuSVuGmiemdg
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id 5b1f17b1804b1-4bc0ed192bemr8073195e9.18.1796758901704;
        Tue, 08 Dec 2026 11:41:41 -0800 (PST)
Received: from localhost ([128.77.52.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ec5dda6sm8849375e9.2.2026.12.08.11.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:41:41 -0800 (PST)
Date: Tue, 8 Dec 2026 20:41:37 +0100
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
Message-ID: <axhdAjPGvwVCrCd5@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axa9Zw07B2rlh06m@FV6GYCPJ69>
 <20261208172119.GD139675@nvidia.com>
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
In-Reply-To: <20261208172119.GD139675@nvidia.com>

Tue, Dec 08, 2026 at 06:21:19PM +0100, jgg@nvidia.com wrote:
>On Mon, Dec 07, 2026 at 03:17:33PM +0100, Jiri Pirko wrote:
>> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>> >>> >> +  # A layout of an evidence object that one vendor defines, given by the
>> >>> >> +  # device's family.
>> >>> >> +  evidence-vendor-format: extension
>> >>> >
>> >>> >I find this 'standard' 'vendor' distinction confusing. Is this an
>> >>> >artifact of the compilation process?
>> >>> >
>> >>> >This would be more usable if there was one enum but both this yaml and
>> >>> >the driver yaml can contribute values to it. If we made an 'extendable
>> >>> >enum' then the values could be full 64 bit ID numbers with the tree
>> >>> >coding so that the extension works the same way as a op and record?
>> >>> >
>> >>> >Though I'm a bit nervous about what happens if something in a driver
>> >>> >turns into a standard. It would be nice to be able to make the
>> >>> >driver's ID promoted to a global ID without changing the ID. That
>> >>> >sounds like something the generator could learn to do later I guess.
>> >>> 
>> >>> I see your point. Bit if we have 64bit enum value what included the
>> >>> family id, we still have per-family namespace of enum values. Hard to
>> >>> "promote to global id". We would have to have one range of enum values,
>> >>> some of which would be driver, some global. How exactly you see this
>> >>> happening?
>> >>
>> >>I would just do the dumb simple thing, if we put something in a driver
>> >>and realise later it was really global, then have some syntax like
>> >>
>> >>  xx:
>> >>    - new_global = 0x1212342345
>> >
>> >Ugh, hate this... Will try to figure something else up.
>> 
>> I was thinking about this:
>> 
>> Say we have extendable enum values, where child adds values prefixed by
>> it's family prefix. It is a bit confusing to see such in userspace, as
>> the parent values do not have any prefix. So should we add the family id
>> prefixes to *all* enum values according to where it is defined?
>
>I think if we have an "Extendable enum" I would follow the same ID
>generation scheme as ops and attributes. No need to differ, IMHO.
>
>Userspace should never look at the values of these generated IDs. The
>generation algorithm should be entirely opaque.

Okay. Makes sense. Will try.


>
>> Also, regarding promotion. How likely is that some vendor-specific thing
>> (format, etc) is going to get promoted to something "generic"? I would
>> rather think that instead something new will replace it.
>
>I don't know it is hard to predict. Hopefully not likely.
>
>> I think that 2 fields, evidence-format and evidence-vendor-format give
>> to the user very clear distinction about what it reads:
>> 1) evidence-format X -> generic format
>> 2) evidence-vendor-format A -> vendor/provider specific format
>
>I really dislike the vendor-format, an extendable enum is much better
>and easier for everything to use. It fits in more logically with the
>rest of the extension system.
>
>I want to make enum extensions for things like SPDM too, those should
>not go in a vendor bucket.
>
>My main ask here was to remove it.
>
>It seems trivial because it is just fully re-using the existing ops
>numerology..
>
>If it helps down the road for a promotion then that's a nice benifit.
>
>Jason
