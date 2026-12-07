Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659798;
	b=WzziDJaxcoFCOXelnvFnGHsmWGoC+WlCRnXbiDTboyVndYkTTfLICzVDzh8jNHjNIURo
	 0a6cQnhZW//R59C3YSucILZTzYWEEmnmSgR3BhW94WmSDwE+9pTEAxiCpGsUTKhwfelrj
	 jRu2qsTL1U2+XwEE4KAa6ihPkJ0LFwhOI7GczekVmau28vFzuuaJljUhMPrH8Ne+sNRoz
	 mYZR85blFR6vxoUZFg7YuKmHWDxpAeNjbxIH0V1QClgbk/R/jtxIjLslVrJ6DsnBMqehC
	 iDOvGKmQhvPMnym+PIlDzzswlJScz0jqdvVT8gdX2lmIxLf6+DCNltEW0mdEI0eYSeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
	b=aA85vTBZk0snGO2ZTOseNsyZx2NRyUyQuBGwVUCkynLv8GFQKHEFYA8gjHeA5HqxSQF5
	 +dE0+MCai6QlFMoB4uxSy/MagsMH14PU8DuIpQoHBzr/GSD7zRi6JklNHtkhCvj++tyT7
	 vsBP7ypXhuEIn3NhSC1zEkvnO2ssTxbTiktfoZvbmojfg9i3LB30/eF+hhnt0lhXCzRD8
	 4hiI/vK4SVF/ZXIBCj/6Go+bg9JyUntWygMJIFPvEblW0Ggtr8hcp58mZOQ5uCyJuQIQU
	 /NlBROmS/XoxZjhiar+nlPF5j5Nog+ZzK68BQVDZgZpy6HjpCn4mPNK9bHvMX4FpKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ZsBbUWLM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D77C606A31D
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 16:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D77C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ZsBbUWLM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so39608505e9.1
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 08:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659796; x=1797264596; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=ZsBbUWLMMb0STJrq9J5NAPFaZr8482r26M+xhlJEV3StbRDpuPGCdRKVLyKRNVGAdN
         jJGStpO+hr904FPFMHgKf04NsETS9raCx3alZZ6WaJCCxQGUDe5/WIpQ3HoAgqKk8EJL
         7YHtxQRjf7CBpAM2CoFiVG8R1X6y04IOb8MyN8fWzPkAn1l0xXUzfd3CY4EcLBMc7Fyz
         J6VkHHisCNI7CijZ+cRda2+qtRzoMeVmy0rjODzzBmuBFhLWz0SVHerkl5NclGo3ith7
         R8Sj7vLKj3kUU8ujOzX9bP1SX45j2Sl3R5GlfVO+PRUqy9P0KlEDDD4QE/0ltD7u7CUY
         aQSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659796; x=1797264596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=nFFT9CsGbUboQPKwBKiOUE63jkH8OQ5Y2+IJfJ6c3lJvaS+mZ8CFNpucAyl/THMw0z
         sa2lwLIhdBc9cXnIp+gjNxbuJHcUJTQgLFayXv44lIdh7CoKI4pjmvj7fnd2cX1HPBPe
         ANKqfsYHdlwf4nmhufeUE7Mk0Tg1rwIFq5qyJgL6IYkvkWJS2zANkRsU3+6O7Ynde0Nd
         edsYr+xeGre91OZtkl38SxfZG339/AhGCcrRImXHGu3aDHkEcliw8gNWEqMbqks3sJzl
         xc6KkuoqoXRVXzbA5uN0ZVZNr8+AJiCh3YwaFaPt8CCiO6TFwKOVjSm0hJOQW0QycF3G
         xo0g==
X-Forwarded-Encrypted: i=1; AL+hErGygd7sAANS2V9O5rlhtvEGFNN2vdaDd/zWdXIH8S06dlDyU859Cdvmn62ogFg7JcJfOqPPmgpnGmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iSl4aklwShx4MVgfZaKQDktez+evOFDuOv8l/Ciud15Fm4hG8
	blUn4mmT+Mj355n02uWqzFDDyrw3uVFEluT4jSUJqZJSMeyF/1qcxKihqzQHfYJUpeQ=
X-Gm-Gg: AZFdTZefOXldyGHCbuByQt9U2f75QaQM+OGawMl0BfOMD5HYTetPco19R4n+nEahelY
	ZI0HI6FJye5ZGuPMRdqfkI8R5QIxOvJA5xi195GWzw65Wm5z8v/+aETDznjs8qqvR6iCV0bv+Hr
	bt2qvBfm9aKCGoEIPwgMRcUOmz4HfwDP2rJCHVVPPDDQyo9K68pm51ZsRcqbJbQhx726YS1xnfF
	jtLnRU8JHdn+KiTWUDbl+e1opcDNRFtc34B/bh13ZSBGx7Seo2vdFedGTUikD19oMk2zTs+/LDJ
	QtY9LO6o4KAfGZNROJBPjJ7sxJRTvpubNG1+bjqzOXDW3bvO/UpGF1fPFdJ2qX1g4IhJ5MehqIb
	9Z4bSx5D8LkMRvBMQAQuE95qo3vlZPjwpxs0fSUgtARzXvBmJHhMTy2sk61Q4O8wavIm+IziA47
	7XppHsXdpbj7/WpvoQZ/TYLi0p8Ok9+9A6+PMyijhR2ppLKyYfJMLXQu/pUhXpio8VurFqB1aVJ
	Kyfp8MHc8Tw1lqpZOrTf1rlZ7pINd154fpJfVtfg2dDhLoYjm0M2f+KtaK5Vn3ai3y11ohjWJBA
	WT06laeK2DQ7Op80xQ4Q9qWDVt9qli2wnpiK
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr235518905e9.3.1796659796460;
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm24099179f8f.55.2026.12.07.08.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Date: Mon, 7 Dec 2026 17:09:51 +0100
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
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axbZjG5SxkydgL97@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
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
In-Reply-To: <20261202201130.GA1083313@nvidia.com>

Wed, Dec 02, 2026 at 09:11:30PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>
>I feel like this should have some more syntax around it, this is not
>introducing a new record, but it is hooking an extension point set
>somewhere else. Without knowing about that there is no way to
>understand what is happening just from this text.
>
>Maybe it should be in an 'extensions' section for more clarity?

I did this for v3. A family now fills what its ancestors left open in
sections of their own, one per kind, as a record and an enum are
filled differently:

  family: ctlv-attestation-tdx
  inherits: ctlv-attestation

  enum-extensions:
    evidence-vendor-format:
      - quote
      - quote-dice

  record-extensions:
    device-info:
      mrconfigid: binary(48)
      mrowner: binary(48)
      mrownerconfig: binary(48)

The name of an inherited extension point anywhere else is refused, so
whatever is in enums: and records: is new. A name in the two sections
that is not an extension point of an ancestor is refused as well, so a
typo no longer silently declares a new record.


>
>I'm also wondering about the symbol namespaces, how does that work?
>
>Like this is in the tdx yaml, so how does it know to look in the
>attestation yaml for this? Are the names system wide global or just
>global to all inheriting yamls?

Global to the chain. A family has exactly one parent, named by
"inherits", and a name is looked up in the families up that chain and
nowhere else. Within the chain a family cannot declare a name an
ancestor has, the generator refuses that.


>
>It seems like this could be regreful down the road, maybe names should
>be fully qualified for extensions:
>
>extensions:
>   attestation.device-info:
>        mrconfigid: binary(48)
>
>?

I left the family out of the key. With one parent and names unique
along the chain, the name alone says which extension point it is, so
the prefix would only repeat what "inherits" already says a few lines
above.
