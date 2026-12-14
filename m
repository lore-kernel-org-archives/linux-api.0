Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237700;
	b=OELmHyIqtm8cDFhLdL2arPvWc5XLoyYJ0H4dPGZ0qrGrV/cHC/Y6mjRKOO5oLnhWYEhr
	 b/ghmTtNzW2Q/58BMBdw4blbIiAr3UaXqrDOT1mgGz30I+gE9NLDsYwWNIBl3pJbuEimw
	 2tCYnXQIeZk/Zyuodk2LvKX4xKjT4H3HjqXGaO4NgvmY9x+I/ORFeiya6NSnoW0ylBYm3
	 HxgSegHFVK37hWI6uPz+bnxW761rvIJnggdsArbLMtBJZAJpZrZYFReOJ+uA/3qEmykay
	 XWSx4D+euP9G7uZg9P+vLHmk8IpmNKlSC3rB4rqMBqK4DI7cfEGLpJNlJwQs70lEZxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wNrQc0m0Niu+HDvShAIoaOOVgId5cHxQ8nd9OiX03Zg=;
	b=sAn/zvNmDloMHVvgU5kZae+u4D8Ao/9Ur9+n2l+Eku/gzyO9XTPCQcYVfAAs4FmLp7Zb
	 LtCpv5j2slAeMBcqL2qF2HzM/GBGQKNYs0oNS1oTwfEiVplWC5YtrBF0IRZWbVPSghcBP
	 pxo1VFCgEBSn7LjDg8eGtSZy+DcXBxzX4UvB7vZOLOCPWmD/gWrvELoA2SkggRVDFieYO
	 81w5zVLczNk3guOuaVpuw/T79gGEh1E85RY+uOuGj8lzdCdiybJ7epz9sJcXh3F0DDGI7
	 T4q0LV9yJVrgHYXwKbPevizeKtBc049j4qTR/Xl5Pc5AeSkdnObGRr+GtdfQfNE9QOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Haa7pBAd;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA87606A31D
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 08:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Haa7pBAd
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so5561325e9.1
        for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 00:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797237697; x=1797842497; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wNrQc0m0Niu+HDvShAIoaOOVgId5cHxQ8nd9OiX03Zg=;
        b=Haa7pBAdGGIokYTHNQtAKv8ngTMETGcYt2rIaYK1Cwl8SoY+CosVq6tefKF93nKUds
         X4PfkRNgh6pXPQDshOp0vqMw6juO6FhqAonLfnUPaYw/vIYTQa+lGh5WEnP+1ryLgVBa
         iE5TkFbnT3JNfS9vOaPCIuX0dPTtjMveqlYlRycKzE3Fur5SYKU6h4oE4jntGNzdYvsz
         pUhZFy5FNQljAhi3mqbUzUflJPbNcC9PYeFDId9TxV6AFnMib+Bo6f+SPavksPXa43tv
         W5jPTBROIVYh9grEGto6if/EuHdQrf9kkvsqIAq8oHlewmB3zoqk2yNZ3lPzPZ05gBrg
         QlPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237697; x=1797842497;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNrQc0m0Niu+HDvShAIoaOOVgId5cHxQ8nd9OiX03Zg=;
        b=Y6NLbrOj4s7FwqJr/C89aoUOMDKM3ceUD6flrlV3smTAWlSwA10m9P8GviC6+3QTS+
         U5c9cF/ocdtFZoAYTLcRxRJYnySdxNosACUShn1V2DHXPQZgmxIF2LdhDYIDT2+PvfNj
         PGWg26R7OL4OMy50IBRZrf/UjTFB4k2f6cuczhr5A0FQtyRJY7RXkL7PgzF0dHTrP6tN
         UNqhoP8bqlK0NIZ9o2CDnpHEQantihsdpMck5mNjqBs5pYRJcSb79ne0MPZOAOO8bIdB
         sjQ1N6kGkpErZ5BEYIVHp4HBLGD7K0SSQ2rSzYmJrUye0F7X695UJYfVXm7xMfUgGxS+
         /Ccg==
X-Forwarded-Encrypted: i=1; AL+hErEX/UmAE+ZHJtc2rxi+soTy9eWoH6y/sFx9wGbRDat1XAc8npeuNnpyzRtXnC4Yf/LsqiRN/LenqoE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rMMjfi2vPpGouGmRKazguTkpSwCLJoVIq2fUEO3JkIBRh3Q39
	uf3yE+LDi5rtcEi15yeCt0iWfzOW/O/q0ZQT8FU2+os4feU3WI0Qu2UnRa7licDyfw4=
X-Gm-Gg: AZFdTZca53wvJH26J323QRQcHXyEp617/OXjujDpTv+eSB4SxLr2LabvG1stqECrk85
	MtGIQE0QDUE4/cn4MGCuLz9v/lsgjc90riCyW89afutadFS/Uk5UlBUZeKCtkNbfGLKjpiQEegF
	1spzckShEy3aJUZmnZqZ8IfhQo5bH+1wd4YWqlmUttlbtinqN9MIxjpMXrhWfBdcgF+D22XDViG
	GrwWD+PoPNQYpd9IKj63ZqTzQr4FIebIOUuyENgXZMwcp/BGpL/fNGFf5g4VlYsuf/fJziN/fDm
	2M+BL4Ne+S9stXUYG/a07rdW8xCCmDs6JqlD5k9+290bbr+kMS4fLdROo9lRQcLvp+Su9enQz5i
	FRTQ21dtG9JZE7pVZiQqxzp60FU7HwUd+LM60nPrzO6Rqf0WFCSrHE1kBmMF+yR6kaK1je3TyUf
	VUFR4e0InV1BNkP38IYiwxMlBora4yymyP6dIm3ODbD2MCioPV+oriVERW9bxfa6LKSuWEuY8QD
	WgS5JfaSqq3pPchn4gOo+f7DVIagUJ5Lekvy+/E+ZKCx4UNt0S7lVSZRAKpnuQXeL41+9Zw8Crg
	klxSVFyVkUEQW02F7cZPhj3sbtwDcBNmIkOXyA==
X-Received: by 2002:a05:600c:3e1b:b0:4bd:46dd:e65a with SMTP id 5b1f17b1804b1-4bd46dde71fmr59290565e9.26.1797237697366;
        Mon, 14 Dec 2026 00:41:37 -0800 (PST)
Received: from localhost ([128.77.52.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73adc9sm8527936f8f.58.2026.12.14.00.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:41:36 -0800 (PST)
Date: Mon, 14 Dec 2026 09:41:32 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <ax-rrtzCzMyQw0e7@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
 <axlq9OdfXKPDN9LI@FV6GYCPJ69>
 <20261209151122.GS139675@nvidia.com>
 <axpjlc3AUmhgc-Ld@FV6GYCPJ69>
 <axxsURu5RY-REPQq@intel.com>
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
In-Reply-To: <axxsURu5RY-REPQq@intel.com>

Fri, Dec 11, 2026 at 10:34:09PM +0100, peter.fang@intel.com wrote:
>On Thu, Dec 10, 2026 at 09:38:05AM +0100, Jiri Pirko wrote:
>
>[ ... ]
>
>> >> 
>> >> Fair. I looked researched who reads these values today::
>> >> 
>> >> - Confidential Containers and Kata put the digest of their "initdata"
>> >>   (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
>> >>   the agent in the guest compares what it was handed against it.
>> >> - Azure does the same with the container policy hash in HOST_DATA.
>> >> 
>> >> So on every platform it is one opaque value, 48, 32 or 64 bytes, in
>> >> practice a digest of a document the host passes in.
>> >> 
>> >> The other two TDX values are different. All three are set by the VMM
>> >> at launch, 48 bytes each, but I found no reader in the guest for
>> >> MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
>> >> quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
>> >> ID block fields.
>> >
>> >Yeah, not sure about SNPs other stuff myself..
>> >
>> >> So I would do this:
>> >> 
>> >> - device-get of the base family gets
>> >> 
>> >>     # What the host set at launch, immutable since.
>> >>     personalization?: binary(1..64)
>> >> 
>> >>   filled from MRCONFIGID here, HOST_DATA and the RPV in the other
>> >>   providers.
>> >
>> >That seems a reasonable place to start.
>> >> - ignore mrowner and mrownerconfig in TDX provider. A verifier has
>> >>   them in the quote.
>> >
>> >It looks to me like the two owner IDs are also intended as
>> >personalization information as well (and nobody used them). Why they
>> >split them formally is mysterious.
>> >
>> >I think Intel should decide here if we concatinate all their values
>> >into a giant field or we expose owner as say personalization_owner
>> >with the two concatenated?
>> >
>> >Though given there doesn't seem to be use of it already maybe it was
>> >just an idea that didn't work out and we can ignore it.
>> >
>> >We need to document the mappings for some of this stuff so admins can
>> >figure out how to use it..
>> 
>> Peter, could you please provide feedback?
>
>Hi Jiri & Jason,
>
>It took me a minute to poke around and do a bit of archaeology on this.
>These 3 fields came from some learning in the SGX era. Some SGX users
>wanted separate identifiers for their environments. For example, in a
>secure container type of use case, MRCONFIGID could identify the runtime
>layer. MROWNERCONFIG would be for the workload running above the runtime
>layer, and MROWNER for the owner of the environment. This was previously
>discussed in a QEMU thread [1].
>
>So in today's context, I think MRCONFIGID is a good starting point for
>the common layer. I think not mixing all 3 of them would be better,
>since they are intended to be used separately. Leaving MROWNERCONFIG and
>MROWNER out for now sounds okay to me.

Cool. Thanks!


>
>Thanks,
>Peter
>
>[1] https://lore.kernel.org/all/31d6dbc1-f453-4cef-ab08-4813f4e0ff92@intel.com/
