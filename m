Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146184;
	b=miUA4vXvlL7nFf/+MXMwaqaSIes7/zggLgNwWm11GYcJwu1UGqmbtHe0CqucZw8sZeAN
	 6Nd+1Mi/5PwBFys4CzA7BUX7g8dSnMve+3uz9a8Djf2bwhzJ09+ceUWgGUn6yRAbYuQc3
	 Z/6wzKlPnzLCudKJQ7AokhzkaCvbjAm9NmNm0GBfv9FAt/MhH9sAQYixLfJXjVmm/BC/b
	 LfSi4IrFyegJT62KwI6NqwaDRcST2UmS1DLQO0N28qxKTPsn2Ojzevnkm9zT0F8SZ2mhk
	 gxGva9qe23fPPAtPRKB9PJdqwBqJn0dmX/OTX7bc4rk7Koe39D6gt1qEyHSn0u0klDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=U6SZpBmKfvxjsfGjETTeApTo970Naw7POuoBA+g4lrY=;
	b=p8jeaDiuxoSRORMEsfA/Z+ZbTb8qF3cgoyVUWaGBzHl1vy7d3BtRkpM3RZQhdkik5apq
	 HhZxcoP1MCzFWTS0T970FrFactRucvZtX16JtG3wKJtCvGCphs07YFNK3qCLbPAjPvWBB
	 Ew00sbbztFmJHnGfdtiwb776XIqre5y5gXJNay4QFgY7AKOTIel15cdWWP+6uVoYD8zB2
	 JpGDWh9NL0cGGcxRIzNYY7dAT1Mp8r0TinHJuVDBBywdtFOyeDqhs+YqdLXSmPcYvsF42
	 0uJUPRWv1R0S3FxXary2bVtSv4zdHTQrPmkofHMqKV/oS5Z2/hAXEVoLPOWAK5awUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=OE9H1Lg7;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2892606A31D
	for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 07:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2892606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=OE9H1Lg7
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so19367655e9.1
        for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 23:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797146181; x=1797750981; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U6SZpBmKfvxjsfGjETTeApTo970Naw7POuoBA+g4lrY=;
        b=OE9H1Lg7y+KrwfHEdI3IJYmTHmP1j0mG+OcNtPgBM7BIXLulDYO1qRDOTvqYn0UrZz
         vUNDt2Zxmh61hKvm33p5C7p4CIE74cnRL0lGcTx6IhN/pNiVq9ieRvYfHmRgG3ox9k0c
         UczP4m5p0ubtzr42IVOfslS3x6/Ks4F1lgN4U6AoMrS2l8i76TFiZWYhIUM8oeFBe/zS
         303bsdWadMi48Fn+dmBc3KJameG2ZwZz8BegtIQPA0VgGXsyWLq10MwhKg84xBkG1QWf
         +OzdNQvNS3OXpjdNOuVkbaZQIBbXl7lZ3uX9k/jX5Nhw12WEs8EGhP/rtkGROduAMI4j
         xe3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797146181; x=1797750981;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U6SZpBmKfvxjsfGjETTeApTo970Naw7POuoBA+g4lrY=;
        b=SnlGsQjdxAhmNEt5Pqyo2IN3CR33XZ7McsI29uLYPUbmoTMq4AT/ThIZFZftPrH7C5
         bjI43keTzUF7aO8T6MO4kbN24OwieOz3636dcCJggcYdOhORPqHoCobvHJH5tITmz4S5
         ho++jQ1HlYRwct8gmFbb3C9sR6YSqwae24sOj6Vr/qQiXFkign23dnz/uDIq1rzPi3x/
         dMS7zEQ32N3UT5Z+2zn/Z5xDpUk4NbL233qecoB571VL23cds3QI62wVN2q+QoqC5oA2
         RtYwAj10v0vV7AZnhV2SbN5iHKXDdi5QMkG1CZd0UtT5F2JoIjOqkMa7RC/naLt8UhEN
         R+gg==
X-Forwarded-Encrypted: i=1; AL+hErE6R6yxaWlaiSDRR+97vmGTGrLfqzi9kDnvn0wK5iKdwJk9eh+yCS5mySjT9j609nZDmSNPRIAhuGA=@vger.kernel.org
X-Gm-Message-State: APuU4Z95+QGy6kGJbxjAhhVR34XGLHv9szTP/e9LO5KE1Uup5sOGobcr
	rKphxXJYhuojlaNPqkUI9fSeVvOHbCKHEZ/esJxWuHDq9Zyr4/lVXTK2Gug1zCCJHpE=
X-Gm-Gg: AZFdTZdqXUo/KneHyQMlazsVOBIOQ/AaSXuoVj1oVrc8Kh0MfuPOGILLgFCcdH5remL
	mHJEFc4CPSWpVXHaXk44QGsQYbK2pNoqapdAPAc1OzrKmlimTr/knhVa4hL7vfCSD8Fyv/p29ln
	dk+ZCjSU839jT7YbbbmQKrmdMm7zUI/EInEnGHlQ6FHCR8honLRBsioigHQwt0N0pdqRroTUqNy
	yLVyIlPLCREAZiGw6LsS7tSVPAs8ton0dVqHOHC482j7AdG5G685Kn3dny1t2FWpRcH0MNimHBU
	uH4ACgtMW60VzofRSy66so1gwnguA7U3ImUf0kl6MvAaoc1htWT9f+IEN9fGb0sG3Bp5yS45KgV
	s2MO8X1Dtm5ndj6OmhXl2D8+i3DeIKlg8ab+K1cUjusmjnRrjbwkZJwGC2dGUP23UQdkXCMOYjs
	BSzvg9IieuLgAsDijfFSQZisbcK/0EnuMX8aypr/Nm/6Z17sQA7es8c/T8Wx/eurgJGFWejkQz7
	lPGC4pyqwYJNc+BuWT5XD+OxEQt6/i6Z8jtD9Rv4SBwXDBSV4ctm7Nor/GK7o7mMnB3FPCvgwE/
	SSDxNEjcp1GnTj25pEDo6LzoOsIfwa5hBfWbrmhL
X-Received: by 2002:a05:600c:3d08:b0:4bc:2614:89bb with SMTP id 5b1f17b1804b1-4bc31c48bdcmr78541705e9.17.1797146180508;
        Sat, 12 Dec 2026 23:16:20 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm82243295e9.9.2026.12.12.23.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:16:20 -0800 (PST)
Date: Sun, 13 Dec 2026 08:16:15 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, 
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, "drdeeglaze@gmail.com" <drdeeglaze@gmail.com>, 
	"James.Bottomley@hansenpartnership.com" <James.Bottomley@hansenpartnership.com>, "aik@amd.com" <aik@amd.com>, 
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "Xing, Cedric" <cedric.xing@intel.com>, 
	"alistair.francis@wdc.com" <alistair.francis@wdc.com>, "linux-api@vger.kernel.org" <linux-api@vger.kernel.org>, 
	"Reshetova, Elena" <elena.reshetova@intel.com>, "kas@kernel.org" <kas@kernel.org>, 
	"ankita@nvidia.com" <ankita@nvidia.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"Jiang, Dave" <dave.jiang@intel.com>, "Quigley, David" <david.quigley@intel.com>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>, 
	"jpiotrowski@nvidia.com" <jpiotrowski@nvidia.com>, "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, 
	"lukas@wunner.de" <lukas@wunner.de>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, 
	"jic23@kernel.org" <jic23@kernel.org>, "ksinyuk@kernel.org" <ksinyuk@kernel.org>, 
	"sameo@meta.com" <sameo@meta.com>, 
	"sathyanarayanan.kuppuswamy@linux.intel.com" <sathyanarayanan.kuppuswamy@linux.intel.com>, "qinkun@google.com" <qinkun@google.com>, 
	"pgonda@google.com" <pgonda@google.com>
Subject: Re: [PATCH RFC 20/20] attestation: Add the TDX family implementation
Message-ID: <ax5DREt0LSqhMPp6@FV6GYCPJ69>
References: <20261023220030.GM3977851@ziepe.ca>
 <7843a833723e3aad40f8fc4de3a83f5a5059280f.camel@intel.com>
 <20261103005851.GH3889730@ziepe.ca>
 <au5LCE1jau0yDo5S@intel.com>
 <20261109171236.GP663069@ziepe.ca>
 <cbef9bda9241ffe98652172edb67fab3eb1c35ee.camel@intel.com>
 <20261109234252.GR663069@ziepe.ca>
 <4c75b369b68c98c5c35e296895b6935342dc7dc1.camel@intel.com>
 <20261110131114.GV663069@ziepe.ca>
 <avNfZ0lLl-OrkCHs@intel.com>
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
In-Reply-To: <avNfZ0lLl-OrkCHs@intel.com>

Tue, Nov 10, 2026 at 07:16:07PM +0100, peter.fang@intel.com wrote:
>On Tue, Nov 10, 2026 at 09:11:14AM -0400, Jason Gunthorpe wrote:
>> On Tue, Nov 10, 2026 at 01:30:16AM +0000, Edgecombe, Rick P wrote:
>> > On Mon, 2026-11-09 at 19:42 -0400, Jason Gunthorpe wrote:
>> > > > So we have this SGX based quote format that is fixed because it already
>> > > > exists
>> > > > in the wild. Going forward we are moving to DICE, but that is a standard
>> > > > format.
>> > > > So also somewhat fixed. I guess the question is: is there some combo of bits
>> > > > in
>> > > > each blob we could check that could deterministically distinguish between
>> > > > the
>> > > > two? To do this we would need to analyze the quote formats.
>
>Yes the first few bytes of the quote are a tell. The SGX quotes start
>with a fixed header (04 00 02 00 or 05 00 02 00). The DICE quotes are
>CBOR Web Token based and start with the CBOR magic bytes (d9 d9 f7).

Getting back to this one. The TDX provider tells a DICE quote by these
three bytes, and I can't match them with the only public sample I
found [1]. That one is a single CBOR item and starts with:

    d8 3d    CBOR tag 61, CWT
    d2       CBOR tag 18, COSE_Sign1
    84       array of 4: two headers, claims, signature

d9 d9 f7 is CBOR tag 55799, the optional "self-described CBOR" magic
(RFC 8949, section 3.4.6). The sample does not have it, at the start
or anywhere else. The parser that comes with the sample [2] detects a
DICE quote by "d8 3d" or "d2 84" and refuses any other outer tag, so
it would not even take a quote with tag 55799 in front. The quoting
extension document [3] only says "EAT encoded as a CWT" in Table 3.8.

So what does a DICE quote returned by GetQuote start with?

1) tag 55799 and then the CWT, as you wrote
2) tag 61, as in the sample
3) tag 18 directly, without the optional CWT tag

Is the sample perhaps older than what you describe? And is the answer
going to stay the same, or does it depend on who produces the quote?

[1] https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/testing/testdata/quote_sample_dice.dat
[2] https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/abi/dice.go#L175
[3] https://cdrdv2-public.intel.com/874303/Intel-TDX-Module-Extension-for-Quoting-Service-874303-0001-26022026.pdf

[..]
