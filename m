Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081553;
	b=CkmVOGcB3Xc5wc3YvrEb5scdXxzR6eUftkqUU6S0iQqGUh4RwxXqJoJ1RVbLTTdBEOBr
	 UJxzSoENx50Y+0zDsVTgb7VFxsmA/T9gvli5Q8nvZclPMpJ81hn02o9fw4mf2fa8tv1sF
	 SQkKaTYZz6WCLVGyXQVAdzgu8MNEfLVD+vL/36KUrs3flXHRydn7tAtkzR2UBQiz67wNo
	 H/5B5UEFu7s8In3na9w/SRMZN6RRZRop+oc3+XvHXjxdWY4AFDMuHJ0H5snmKn982APkA
	 GQWpV1c8z/iXAWRqEesPM0tPhXgoA0OPdoUuXPcWC1oEYl8pYI7Sm2a7Xnfcu6RPRvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
	b=Qy7WKUTE0zWSOwJP1hI79IMk8lOdfvl0JvMq69pqM8EJ19JUL6plrW//0NBBRHR/iqUw
	 rGvgujGYUraNHl4ozUJp3pciAtX+faj2NdZfI1xumH+9sjXZEQKVf+TR6QKr7whRu5Xip
	 gImZtVr+ScO6cz4iXx5HLPrMJzB+AOOI+Xqx5/xqnKdSZP4KZlIg8N4AC/g+Dk/rJbzpx
	 BcKNFtu5MG3yq9kOSoFDKrWIa99DUvAxM5ySQW8x4X/7Dk4/rSNaBabrNePkHQUYEDYnj
	 5AY/54w7bQMaIhfhqWwM8vn2Nm+AyFqzqmwu2Ka6RfxObAlWq66S1VyhFkc2VVjSpoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="s/XVvDvl";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AC8606A336
	for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 13:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72AC8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=s/XVvDvl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14038725e9.0
        for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 05:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081552; x=1797686352; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=s/XVvDvle4Euam2Y6Lfb1k0JC5csYnomNzW6Kl758e0cnduKrDoTGza3yx4MqIemO+
         DIXcaUD+JB9kRtNgboFeajSCfHDvnLpxOs3x4KK4AeIcxcQ3J8c/m/vJvioBmqR8gEVL
         i8K7DXyFECbH+hhWgOCSU8hPn1YT7Ml/AxaKGACBKbEIqjxSVPhxIQragyu5L4PYkDBF
         aTBgaMPP0rWxE8dEbfLjY0X3nDD1ohpaoVdF9aQUWUs33kmLVSL/j8o88ZxvxVSPxbIZ
         SYZikSOFC//gfqXLgqyRfmb7FN0MfvSvzwRd8BD2OA+/VcXQVcvks0B3TA9pE2LLmkP/
         JSqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081552; x=1797686352;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=yf81hJmqRNqecMIYOJrLC2zs0myNLSz/v3DwGfmG3qzpaIjs3q0wuws6kfIm+Fud3M
         EpXNXFqpQAQtSgATYk0qCQjw0ltqPPsVGEW+mkr07zjKAQFF1qx+AROixGJTTEXu7a4c
         +EcwRtq+bxM6QK4BOJwm5ri7p/CUIz+kOeVoxi4fvtkTL+jSEZZH4fR0CJzUreCnLJhK
         mCvTStgjPffSUrvlV9XkUWyzdGNUapZbTbK6djf4oG8Iy9r9NyjTKrzhEnMOzWEvddTG
         hByvUp1qXP3PDhxCu4VITSYHwILP2dFds7XC6UBmsQpEDaKpFo1ueD8v+5+jE3ph3bAa
         vSYA==
X-Forwarded-Encrypted: i=1; AL+hErGZ0Ww7H8fRzOJ4974rCI2OSPYzj2XwAOZUSb8rIab4XtPCJUQMxBhM2o5+vfHxZHPlIec5FqRrqnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PrFvzEFuTtAL5ZGteyUw48hwPlPq50uZSqLHOhXIITc9A3zux
	mfcCXgzBB0asSzOy6XMcZ61Qgv6D+NaSv79ZSDvA9feg8VU1N9SuGrEMWa8a3m7vksc=
X-Gm-Gg: AZFdTZdpQySiVPhXY5lNV9TurPVWoeu/32aXb3ZgddteR//nSBZKGCTgtJCZTHO5qDJ
	7uNL3Djp0FONrT/Uedu9nsoRDSrfapED93N4ts7C8DAQgRbzlL0VfIPgWKVRZkDu0gGI//I0woB
	0g/gZ9QUiLFnjXcV26mrEpoQQ0sm/OkgFanxd/wpWTXr9qzrqNROSt48v35i1eQoZf3Fleycx4r
	3sQFf71Od/gtG1/vd+qfneJ3eqaWkJF2P5yoKrCCVH10I3I/OVrKWiFomamOjSao6dypGaOA18R
	PcdBD+6T56/yEbFCF8Jip5s91h50fJNXcQRTV1qKzhOcJ+cWDqUYFb6dGsvYVTD+Ve0jXr01HMY
	YN2ywqiTDxhefJiQo/3V9cS6F8h7hBO6ASXgYv23aae0plGLZ2DZEDiFmHNxlwxT+ljWQCBbYH1
	NU11SG3LLsRWSRipk4VSJsTHPPNGq2kcj5e7+/pqmfkB9GS8Yz55d1v5UoB5/SKpZcSkdysrC83
	MOI8ujRv7pLwTKI6bEF5yDbbeNg6RaGuGD0zFlkOtGOqddt1UBI6wW2MbE7mRmYD+d+vlZUOkFm
	EdOGVN1OBHijhEXVxQYy5ld0Fj5N/a8RyySpMdveCNk99R4PnEzo/oYcIWGS
X-Received: by 2002:a05:600c:8012:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bc36817ef5mr23144085e9.2.1797081551507;
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm131046445e9.9.2026.12.12.05.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Date: Sat, 12 Dec 2026 14:19:07 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, 
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, jgg@ziepe.ca, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	dave.jiang@intel.com, nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <ax1JfsaaZlsX4hZv@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
 <axlgcvMTqd0ozw0H@FV6GYCPJ69>
 <axlkg64Cb-F3f8Ow@kernel.org>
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
In-Reply-To: <axlkg64Cb-F3f8Ow@kernel.org>

Wed, Dec 09, 2026 at 03:24:03PM +0100, jarkko@kernel.org wrote:
>On Wed, Dec 09, 2026 at 03:07:00PM +0100, Jiri Pirko wrote:
>> Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>> >Jiri Pirko <jiri@resnulli.us> writes:
>> >
>> >> From: Jiri Pirko <jiri@nvidia.com>
>> >
>> > [ ... 1027 lines skipped ... ] 
>> >
>> >> +/**
>> >> + * ctlv_ext_fill - Delegate an extension-point output record.
>> >> + * @ctx: operation context
>> >> + * @request: validated request root
>> >> + * @record: output record selected by the generated helper
>> >> + *
>> >> + * Return: filling callback result, or 0 for an unfilled point.
>> >> + */
>> >> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> >> +		  struct ctlv_cursor *record)
>> >> +{
>> >> +	const struct ctlv_schema_tree *tree;
>> >> +	u32 index;
>
>nit: just bothered why this is not just "unsigned int", or "int"?

True, will change this.


>
>
>> >> +
>> >> +	if (WARN_ON_ONCE(!record->tree))
>> >> +		return -EINVAL;
>> >> +	tree = record->tree;
>> >> +
>> >> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>
>Also, giving a proper name for index looks weird but cannot complain
>about it ;-)

Okay, will change.

[..]
