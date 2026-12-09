Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802611;
	b=MeETFdNAfxy/X8t8+aQp8lYilVgGeyevEttymyFcSIrr9oGcFmv/Cst8kQX6U2ZUwW9m
	 po+JGm565XqrFWqdUa8j3PgWJrkf3FJMdzit2yHE141LHrXMDRwUmSx4eTWiDWr8DvcHy
	 2eLjZyGSE7Ytdn7Syuk8GNZs0Hcb5gNTNTlMsaWIxngLtRuJWjctAgEM1Cilzdr3DxLXW
	 Kb8s2AALAzYDA5gVhJvxVLf4cSE3rbTHG+NGo6JcQAXkO6BkPCZos94DgcK8trStlFage
	 +CB209Vsp9iT3QzjvyHKIL/INhYsH8+VS7ndEQ3XqLkeFcaSHf/3IuumFEHf7N4dLXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802611;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O3qwt24E3JpeqdTc1MI8MFQ9jKKGCJyDRiUN8vGX/NE=;
	b=u4WoosDw0DnJlb/T9jvjIk/NMw8uRmga/BbZuJOmWvRsQYXyFlRUT5afG7hcdvWawInh
	 BR0NX320LNRgGAaJwAiax25CEQWrmrJbQtv+H4AxUNgF/NmxTpTrXgl0/5X1s4V1LS4gR
	 hkvnPWUXj3NEeNWefFwZYR/rlC5dFEsMTag5oOCwIFCif9Uw4e73zAdExFjFv2tSHt+Yq
	 3/DAgDro1sVrIGlZ5R3HQSMeryklYCNYCwgepdjbU7p+hHF3KM5AMKdNsraUyDiGcMYXr
	 ZkBQ6J1Vw++/cVg9IM8fNFgLguf0sG/hkmOVS1nE2PiYLC2nMpKk82WLmPMGJ2jg6NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh8wSsp6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 108A2606A31D;
	Wed,  9 Dec 2026 07:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh8wSsp6
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E56411F0092B;
	Wed,  9 Dec 2026 07:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802610;
	bh=O3qwt24E3JpeqdTc1MI8MFQ9jKKGCJyDRiUN8vGX/NE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dh8wSsp6B5cG1iOtVVu0GMSzrLRC1CAIhQGCdpyEvLFnKiMre+bJahYcgA0otbVC/
	 EyjzZIG1i33nW2nyz57XRwhNl+OEs5VmnZpsHL0pvCGyhNDJ92s/U5RrSePVrtey9r
	 WDZQjlMCcpN+ew5PeRe/SWp1ikdKrObjSeDUgq9SJb7mNweqOet/KFS+cRLUfIVvVe
	 SM+OR4Mz8Ed80tLQi0CeneQqlmTwuTwZbWDevnTD525ZNWqCPtz4w1/rHlUa11qW0A
	 d3bH0CQ6pItjm7Ls/BUY/xIJZGCFOKK8mOEY9GRu6Qfe5uQdHpgslXnNhuGWACK91/
	 OZDBSxcZrRe+g==
Date: Wed, 9 Dec 2026 09:50:07 +0200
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
Message-ID: <axkIL8TvSz1eIzTa@kernel.org>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axat0UH0kEm5JNpL@FV6GYCPJ69>
 <axkDeGQRmONSOvmj@kernel.org>
 <axkD-AZkVchr28dT@kernel.org>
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
In-Reply-To: <axkD-AZkVchr28dT@kernel.org>

On Wed, Dec 09, 2026 at 09:32:12AM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 09, 2026 at 09:30:04AM +0200, Jarkko Sakkinen wrote:
> > On Mon, Dec 07, 2026 at 02:16:09PM +0100, Jiri Pirko wrote:
> > > >Measurement registers
> > > >=====================
> > > >
> > > >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
> > > >when the current locality is not allowed to extend a register.
> > > 
> > > Did you think about NV indexes measurements (TPM2_NV_Extend and
> > > TPM2_NV_Read)?
> > 
> > I thought about this. Yes, but they are an expensive resource.
> > 
> > Side-effects are numerous such as the loss atomicity for doing quotes,
> > evidence bloat and slow as hell roundtrip time ;-)
> > 
> > If they are used, I'd have a some kind safety explanation "why this
> > ought to work" somehwere, and write all down.
> 
> Quote is TPM2_Quote + n * TPM2_NV_Certify, and this why atomicity
> breaks.

Just came to mind...

Some of the TPM2 protocol data could also be cached to an LRU alike
cache, having possibly some additional invalidation rules. This would be
done as part of tpm_transmit().

Just mentioning as one potential workaround option to some performance
scenarios (not particularly referring the one above, just in general).

Br, Jarkko
