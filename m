Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331670;
	b=OKBxCfhBT+bnyeWpjIE35hywMb/LXd3nivkTPUMuxzuxlmiac2waXLS72fNuK1SBeAC0
	 ch61zrBIF3jpZmyULHwWCfLnwJ2daPlT5zfwQ2jHTm+T17WZs02+ay+9V0ybpWD5Eajni
	 l36cbkp9mxMlepIdiS9v/vw7rdlillDYWwNkpjkWWA7PWBrMvOtZKmX+rvuE1UET+d4Hp
	 f5/9owgblg0YduIOavG7QFQNWD+bFxzVMKuGj6T9V7OORF/W+oUm8mYQnLf4CjjRSi87Z
	 irtuN7i1DXHmo6foaegjMfKbeyRRzHKDxtZU2euU4GvG7zyAxUWosvVsM+LWjz4oGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
	b=SGXszFJL5XCdJX70pyt8fKS95o2be4oImyhacayPgBGwdj3VqQYu1tkHAJ7Ns2zJN0f8
	 /zuT7ee9ITp+XiBqeMJtkgQbHREYNFIbPj4/h32Z/f8BZXZjvhyDqCi6KzGTR43T7Ie6A
	 YbwAOrrXZGy/KUsRIulnUIz9xJkl0eo7gH0Gtd//hSYGOlezStvuQ+CrN5VkxY6FpEJZm
	 ZDWCtg2l33RHiX5Hu/O5EGA1nWbZRbOr6PHZc9e1704am0vy4hKspqAikzZPPrunFraLz
	 C26Hwg67aju8obhlVV2xCXmZohEqC+seeAkQ+1++XNWYE2x9kukcuabR0d5Lc1au3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Oy7RQuhB;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424F2606A324
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 10:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424F2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Oy7RQuhB
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ace304021eso5538751fa.2
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 02:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797331667; x=1797936467; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
        b=Oy7RQuhBlc9bAzGcw4PJ8LRTzkmbC5yeIP+m5JXjubxw+ySpVxiyf/nscKevnOxBLv
         E2eMWov6BGE2aO9FTgpgkSUEYbOLXtxhKkNRdPp0JFE6luFw2jJmK4pdL4R42AhAAQ38
         ReWy8nCR40yIGyYNo5zInhVDhPfjPob0cyVUDO8rJoQDBQCJd2P3s5/BrJxyYt8n1y7w
         Un8+TCixFtnap/aB/S4zK4pXUNwcgDN0RuKLVrOqM1rqgGY2eVyoIYs/OpLCQagEm/LN
         fZ2HN/xqi8L2Vq00D196dq8bf0dLOzLfEcO/BEdR6oJgBcM1vASQix0u2F3Qi7HHTZ3u
         DsWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331667; x=1797936467;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
        b=wVeVOtumGGOLNDi5QkRxLptAgZ7sTYCk1ELrRgc/KtzWIu60EaNn2DBDOfZOYomOMM
         UWGu4HNwCNYCzhtc3U7D5sF7h7tLU/ZSOwpd3x9CGELGOLjYtbmZnEcgCZ3XHCazu8mf
         U5dQrOGTx55HUja0wunc3qVd35+AuBD2gTQlnx27Np+UejQ2tOqA7UFrOMYNK5qGHeCD
         5FkMWeEX6uP+OjDLw7YKhiggUUkkyq5/HdN9zuu06gHFsvP38UBHXHLCkcQwvlBE34RD
         dzkqoLUKLs8JJORBq6lE5kG1llVf2AzLs+Am3F16XOE2DT4JCsfvUODoZNRlbTzUpCmC
         NdTQ==
X-Forwarded-Encrypted: i=1; AL+hErE17/x0SihgVsAfNg70bwVWamzpnn7A8O0y3J6JcM/1ITjMn9bsExA49IWWblm37+JEIjqrOuA5QkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7pPMuaCfB4tHCO5DPihMIuIs5S/s0ApUoSs7DeWF3sl0I3BXD
	WwDcF1p01ac92qS+Xj/bJ6ByhIecA7vBt5a/eDVGxbcTKR7Z0mD8O6L3JuF2NN8ke2wzB/dNWQc
	drgB6
X-Gm-Gg: AZFdTZdNP7up7Jg5aVxFRnGl5kEjzE0+XftMK0U7TXMCYYO9zyThInUZ+CrVJbsKjhe
	gjF8Pqubey/bzxmTh9KyAD3hNf+4/t6pDlb2H4QsgujR7L7c+XRjr99LTCWIM1oMdV0mmbzH1yJ
	mnFrPYu2wyaNGAs+AQbavRrlD2kNng5uyikKP8xGG3Ei5r9XL9xGTmh8gnAoAlzv+ujNiCgtP9h
	nIIybE09K9UopFJFgsjLtBGxKJCH4n2xq1lpP/2ILICfsANLsWGibQGNvhr24dzHXEw16NQzL6F
	IROO6yRIXxUYyFBq2w2jo6a5rC1qj53K3vkwuTzp3orQ1B8zCFdLPIX0OvGQOMCo6QTIVnWo3ak
	Q1WQ1ZQOLF9pr1w2c7fYOGaAUMk8EDqgfKoxGRTzu4wrArV3V+akojmsGMa+WdFKP+U6FoLzkaJ
	9o7MH83mQwCOAJlOuBZ/R+gGPDsM2KmbngtKCBhn0iIraqdbt51wL6KopbE5gaOxBX/EGW4OFyb
	suf4IgSCmB8OlgSyMaADKOC8bs+kxBUncRySwu/5ZZmqv/MmCej04sM8swEFdxroC5S2Z3MmGzJ
	LoLWxEHB9t3DQMlFz5R6mnpkPMU9K7gZkh8OFb4=
X-Received: by 2002:a05:651c:a147:b0:3b0:1749:a49b with SMTP id 38308e7fff4ca-3b87523e587mr6483211fa.8.1797331667196;
        Tue, 15 Dec 2026 02:47:47 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da356b9dsm3069641fa.14.2026.12.15.02.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:47:46 -0800 (PST)
Date: Tue, 15 Dec 2026 11:47:42 +0100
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
Message-ID: <ayEawgCqrhJFX_Sr@FV6GYCPJ69>
References: <20261103005851.GH3889730@ziepe.ca>
 <au5LCE1jau0yDo5S@intel.com>
 <20261109171236.GP663069@ziepe.ca>
 <cbef9bda9241ffe98652172edb67fab3eb1c35ee.camel@intel.com>
 <20261109234252.GR663069@ziepe.ca>
 <4c75b369b68c98c5c35e296895b6935342dc7dc1.camel@intel.com>
 <20261110131114.GV663069@ziepe.ca>
 <avNfZ0lLl-OrkCHs@intel.com>
 <ax5DREt0LSqhMPp6@FV6GYCPJ69>
 <ayCDIjHKfWztvA9x@intel.com>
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
In-Reply-To: <ayCDIjHKfWztvA9x@intel.com>

Tue, Dec 15, 2026 at 01:00:34AM +0100, peter.fang@intel.com wrote:
>On Sun, Dec 13, 2026 at 08:16:15AM +0100, Jiri Pirko wrote:
>> Tue, Nov 10, 2026 at 07:16:07PM +0100, peter.fang@intel.com wrote:
>> >On Tue, Nov 10, 2026 at 09:11:14AM -0400, Jason Gunthorpe wrote:
>> >> On Tue, Nov 10, 2026 at 01:30:16AM +0000, Edgecombe, Rick P wrote:
>> >> > On Mon, 2026-11-09 at 19:42 -0400, Jason Gunthorpe wrote:
>> >> > > > So we have this SGX based quote format that is fixed because it already
>> >> > > > exists
>> >> > > > in the wild. Going forward we are moving to DICE, but that is a standard
>> >> > > > format.
>> >> > > > So also somewhat fixed. I guess the question is: is there some combo of bits
>> >> > > > in
>> >> > > > each blob we could check that could deterministically distinguish between
>> >> > > > the
>> >> > > > two? To do this we would need to analyze the quote formats.
>> >
>> >Yes the first few bytes of the quote are a tell. The SGX quotes start
>> >with a fixed header (04 00 02 00 or 05 00 02 00). The DICE quotes are
>> >CBOR Web Token based and start with the CBOR magic bytes (d9 d9 f7).
>> 
>> Getting back to this one. The TDX provider tells a DICE quote by these
>> three bytes, and I can't match them with the only public sample I
>> found [1]. That one is a single CBOR item and starts with:
>> 
>>     d8 3d    CBOR tag 61, CWT
>>     d2       CBOR tag 18, COSE_Sign1
>>     84       array of 4: two headers, claims, signature
>> 
>> d9 d9 f7 is CBOR tag 55799, the optional "self-described CBOR" magic
>> (RFC 8949, section 3.4.6). The sample does not have it, at the start
>> or anywhere else. The parser that comes with the sample [2] detects a
>> DICE quote by "d8 3d" or "d2 84" and refuses any other outer tag, so
>> it would not even take a quote with tag 55799 in front. The quoting
>> extension document [3] only says "EAT encoded as a CWT" in Table 3.8.
>> 
>> So what does a DICE quote returned by GetQuote start with?
>> 
>> 1) tag 55799 and then the CWT, as you wrote
>> 2) tag 61, as in the sample
>> 3) tag 18 directly, without the optional CWT tag
>> 
>> Is the sample perhaps older than what you describe? And is the answer
>> going to stay the same, or does it depend on who produces the quote?
>
>Thanks for letting me know. I wasn't aware of that repo actually.
>Please treat it as a POC thing and not a documentation of the quote
>format. The "d9 d9 f7" (CBOR tag 55799) byte sequence is the current
>plan for Intel's DICE-based quotes. The plan is to publish the official
>format soon. The attestation folks just did a redesign to better align
>with industry standards.

Cool. Thanks!
