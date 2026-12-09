Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801404;
	b=ZvLph05WaIUibAlwssMvMeG8cKPnkhe5LLhdyxiePy+ph2R4jm0NpsLBGkbvIgkhjJ4e
	 QJ1MJ97bLvY0X1bx98hoWo+e8gsLI5b7IM/NIRUDGq7yFDV3eVvyOpex/XTUDp7R46255
	 4XeUzzK1tDzQKza5ej9laidubtVeWzFb5m85eU8hwOyDo3xEUHHtPyw+BqwiLK9KYegxG
	 E+R6yOZgRnFueMuezG6Ykid6TsYXpwyFNL+IBG0N7Qp9/sztLCpbndEPbCuBsm+taaI8f
	 SBrq7LxMX5JxgT8d2WXcq7bmvClYJzwfq+7DDm707BnjXorUGRE6nr/Q47KmvBtCR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801404;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+qeJIF6gGnQ5rTv6MdoelVeFIx6ox0aCXocLUaoYeqw=;
	b=AoekdLRyISNd9QQryV4AA+yGJ36bNIeuA9EsTmHGsUw1ckdVv38tAWlijTmDiJR7sTpT
	 aIQV08vz2YnD8CvRaDYSercIeTMQNdQFz980MgoGk1XnbML9vWCdjCJjECR6GTUIlJTBS
	 2hNx/6kuYEdogU5vWGzchUWP2jCXvkCEXurE7Z5W5BibDiqsUT/iMS8O3SPoZOTyYxPcC
	 hJJRxPQUCkJL3/kWNnA8vsGUGGR9V9oVvvhUp6x972m61XfX6sZT3iXlR3oPs+qL0pjFI
	 IWci2nhU+R/9EMKdHC2fzov6I2asTka1CqbC4NS0uAuwyAKzA0S172GJZyrkeRKjDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru4xfTVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 56B44606A336;
	Wed,  9 Dec 2026 07:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru4xfTVS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 731671F0092B;
	Wed,  9 Dec 2026 07:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801404;
	bh=+qeJIF6gGnQ5rTv6MdoelVeFIx6ox0aCXocLUaoYeqw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ru4xfTVSnPiljiFzjG220esJZsdMYB2ceSmuubY1oAH1CMzF5aPA64XZB3ncrsUFm
	 S62c28jFvd2rHguXZqB6eKA7dalu0HgqzGuvrNf/7pbhgm1yZ/peblN98O7NUYtD1u
	 LtxaaWSF98R93ffFPX7OdmU09XA7AZgMm/hOWbXH33bYyYD3SJDsOIXnHUQP+RXkSq
	 HdRpj8ieAFaNOCmSf2sv46ERAVE9BKvS8VCFhJinJ5pTdHm7vREPOaObcp17qi86OY
	 UeC5mNFbg4XZgmMpQt558gL208QKjmxHrAZRniiu9Xaz+yXlz8qx5ezotEBYUxnyF+
	 ayWehb2tfRvoA==
Date: Wed, 9 Dec 2026 09:30:00 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiri Pirko <jiri@resnulli.us>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org,
	linux-doc@vger.kernel.org, jgg@ziepe.ca, david.quigley@intel.com,
	lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com,
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com,
	James.Bottomley@hansenpartnership.com, aik@amd.com,
	jpiotrowski@nvidia.com, qinkun@google.com, pgonda@google.com,
	jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com,
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com,
	elena.reshetova@intel.com, dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axkDeGQRmONSOvmj@kernel.org>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axat0UH0kEm5JNpL@FV6GYCPJ69>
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
In-Reply-To: <axat0UH0kEm5JNpL@FV6GYCPJ69>

On Mon, Dec 07, 2026 at 02:16:09PM +0100, Jiri Pirko wrote:
> >Measurement registers
> >=====================
> >
> >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
> >when the current locality is not allowed to extend a register.
> 
> Did you think about NV indexes measurements (TPM2_NV_Extend and
> TPM2_NV_Read)?

I thought about this. Yes, but they are an expensive resource.

Side-effects are numerous such as the loss atomicity for doing quotes,
evidence bloat and slow as hell roundtrip time ;-)

If they are used, I'd have a some kind safety explanation "why this
ought to work" somehwere, and write all down.

Br, Jarkko
