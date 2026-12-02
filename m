Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247121;
	b=MtNLLpxW6J8w9BW45+8pg5isyhLUdjkAnBcgXM1UKLWyVJ+FrQSydSfGvHsHBe7lpfam
	 3YmTzduGLpFVyyxzaLP+RK20BUcszBzkgSxleUyO+fDxjB5an66WGyXAKAmu47XGOLXFl
	 ucHHdwtXBzVB/quAgFYb4iy60C+Fesu/k66dAWyFxCT2TGKbWRRoV5WMQDaM6Hb0yGwfn
	 NlFuN4UKOZe2UFeTYKBKYnj6mlLMlqLPsiRLJhLdp5UCg1z5hJUElCHeFPFciqugavU8z
	 0iFTKY8NJOfL1xvYnD8Om0Ce6AZzFJ9KAXYrCRzDNKov6b+dT4c7CDx12lP65/5Dwxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247121;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JOlD2bO39aw95jJdYzwH438eUNZgkAWY3feRBpuJF8M=;
	b=eOM9LMUr+QPJ/8mLyZzhMXWJKp3AFTSDaCoFwpaVplDd/5WsBGLGbgzuBPDcduNeAyas
	 khpfrrOkHym6q1dmHtvqXRbXJxu4ztam1zu96MaEabyxqAQ4ZrqVXs34IUXlJwJ9kLWjy
	 iQrGxgYqMa97Guo9oR6SfbFvUZt/+SRh6+hZtXGMACZI+P1faAj1ggLU4YvrKIDqmRn1d
	 3WhAPOIilsi/wKiJgfHxk71fowAAhGjN57g9n84aHBxzzZbNdzSTI68Ss8BiTfzoGSS/9
	 drwt24mW264LJjEODcQ+AWjmb/SwjDjTiBANYJF2ME0kxKPuoluiStPpAJgoTO/Zi7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOuz+TMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C50D7606A322;
	Wed,  2 Dec 2026 21:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOuz+TMy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 79C291F00931;
	Wed,  2 Dec 2026 21:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247121;
	bh=JOlD2bO39aw95jJdYzwH438eUNZgkAWY3feRBpuJF8M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lOuz+TMyvEZ7ZW+bIQHf7aGLHZvvAoq3d5IuiHim4GfO6IVB1w52X0r2VO2aSiXCx
	 xqjmYQuHXXmeg825Z3PP4meGoOL1L8Q3P9C+9TPJ1C5OBXuAa7jEVdVfIxFty/gbyt
	 s/XFdJpmSSfj9f0NuP5UruftrA205F9Tu1IuhVwISWqwjC/CmrGUjOneJ4h6dsoGBc
	 eeTK1DMSi1YOhntpXHv4K/lU7tZ6QkQ36ITf03nI49bOKtDkbUHHDVNbzunToX46zX
	 VHZ7NU3F0WFsyjMEV2ooB3dJodAo6APAFp7RfEgO1srkRMKEbVoPrxyK+v96vq6T30
	 8bdxgWaA8u5Hw==
Date: Wed, 2 Dec 2026 23:31:56 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jason Gunthorpe <jgg@nvidia.com>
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
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axCOTHnGiBPYWppc@kernel.org>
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

On Wed, Dec 02, 2026 at 04:11:30PM -0400, Jason Gunthorpe wrote:
> On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
> 
> > +records:
> > +  # Fills ctlv-attestation's device-info.
> > +  device-info:
> 
> I feel like this should have some more syntax around it, this is not
> introducing a new record, but it is hooking an extension point set
> somewhere else. Without knowing about that there is no way to
> understand what is happening just from this text.
> 
> Maybe it should be in an 'extensions' section for more clarity?
> 
> I'm also wondering about the symbol namespaces, how does that work?
> 
> Like this is in the tdx yaml, so how does it know to look in the
> attestation yaml for this? Are the names system wide global or just
> global to all inheriting yamls?
> 
> It seems like this could be regreful down the road, maybe names should
> be fully qualified for extensions:
> 
> extensions:
>    attestation.device-info:
>         mrconfigid: binary(48)
> 
> ?
> 
> Jason

One more why that came to mind from this: why yaml? Not for or against;
I just have not found out so far where the roots are for that pick.

Br, Jarkko
