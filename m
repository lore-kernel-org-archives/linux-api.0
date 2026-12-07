Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662268;
	b=1o5tJ3XE/zcnhKNI+PJXoPRGYxh836ftTAuGEDpsl7SnveCsRafcnqGVI7V+zHkJF2LN
	 rEEpFqCMERCSMBfndTAMd7HTcnKhzmRjW34rPxRT83yYcrfg0hosDN/+x8yun4D3Ze8+a
	 r1fnvvoSmBC+660Ihuu2Q+L017IarKlRkdTaRPxuSBNla66muTHs1rFH19QtJmjh5Pu5o
	 AVxL6gLfcUuddqlxO7fB6Ou9Z+YrVZ/TdPPulquN9+22GHixHCm2nlZrph+aMq5uJOMfR
	 UnZDQR5DXr19gIS579QgEqjXkgAuAimibqAQgLrXhwmHAI7COa1cP2t3fx3ydDr+rWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662268;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZW5loNzZd949IcvCSmS1k7ssd1/7lFOx+cBOy46zbFw=;
	b=yq/2hFftrOPqYZ0rmpTnAekFVTv7krCnZCUFA5bodSvSt1E9p76wlItPqiHHX44wd1Mb
	 uHQync3aN/XMaaTg4XVPm0yrRLoJJRbIz6RfnnMzMHojpSNU0Fk8wi6k1Eii6pIgSMIrt
	 xYhO3/bvh8IY+UiENfJtn8U8OtrQwiKkfyNE4iBli3wt7f/5cLTYkE0xbfONdgKeWUcCM
	 ufqsjBscOjCKyjvPqeFIS8JlhIJUoJ2ovLVdcGWuOB4Fltb9TGFrIuXhKD/crHU+OlQKi
	 /ibKDAkh+JurePxagfdonmiVkMwHvY0ElZRDkfkeiy9M2OXKUKKrAvOPCwaAeCT1b4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5xNYGZh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 325B7606A31D;
	Mon,  7 Dec 2026 16:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5xNYGZh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 23C111F0093B;
	Mon,  7 Dec 2026 16:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662267;
	bh=ZW5loNzZd949IcvCSmS1k7ssd1/7lFOx+cBOy46zbFw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P5xNYGZhfCo2xx+sRVdC6ZbkqiOhg6qy0xdcrygvkcRF9qkOdANwhtB4/rkOGJJ0T
	 V/Sy7vUupxTmLpSAZnMi07L+Zr9z+wZOUO2Udhlrn/laZ7N6nCqm7GlDEqm4nthLJN
	 oz/7DXDX7q9a9rOg/sOha2hpaACzv6l42ViUumauv41+Y0kLvVU7piqVqST6JRJAij
	 vNMDsDGx9oQWWM25rOxzaJ809kZzqmBTGZbno4DJnoJnFK9jdV74C+kSGGIJz7iwp0
	 cyTTb1hC/2eTZ3sEzGvoL3WwNp9DnrA6+/hCgRRZbJnuGrwABaVDn1i+5+DzrVvcJT
	 4VktXo+BdrVXQ==
Date: Mon, 7 Dec 2026 18:51:03 +0200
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
Message-ID: <axbj97_FZcbX-e-l@kernel.org>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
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
In-Reply-To: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>

On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> From: Jiri Pirko <jiri@nvidia.com>
> 
> [..]
> 
> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >  name rather than 'ccel').
> 
> I renamed "ccel" format to "tcg-event-log"
> 
> [..]
> 

Makes sense to me!

Br, Jarkko
