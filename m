Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825862;
	b=petJZ7cVzqI4Oc8CYY6ZCu7p6uVHMaf1ypiWpA3YPPkoqxqHX3y49k/tLFtWjKRgyCI3
	 v4/Qmy+v+EqyJ8tYc3tOILBFGwuizBAlsmSnYOnk/a8yfhoyYUtRAbu4/LZXxg2d1g1hV
	 gTjyHzbATib3KwuqbpDelk5l/qOzmbdPyXvuNWBUMkTjO/qQ4qfRRF0+BpGzBqdgFHe04
	 CFcypizKM2TWiWtgEL0fFJHFzwTny7qDn6DumPsuADEioH1NcOEy/b1tzF9rHfSSTCbFb
	 JhN+iWlWsqPq0ZBDltYJ3c6Gj/jyjZUH7feoqNaG0dgTvuZ9HexARfsOHV+ZlINFK2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825862;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EzF2zJRytLC3IecIqU/wzlJiOzfyDlArtzkbfiNTepc=;
	b=RUghUnPY+KEu02CWFhyHXdsmZQsLjz1OrL4JRpm/rW6A8xP1XosAt3SzBt9eU2f+n120
	 i2UoRixX2fHuLBPVoYSbVtKV8Za2x0gIRueISp7j/FE34QmCCk0wCPxJ0ok+urBMkXyBd
	 aJlAIrluwd/1+ONakPoAGaso6P+SjleOGSG4ze5/dZSnlGaRHkZIVDLs8qVhOTc2tT6YP
	 zbDH3BzsHCWrK3QWtqv0Be9m7+f2l9GiS8MtK6C0tB6RVc7LIwkdv6llGIAEtsvePBBQF
	 ps/r4WjswZC9C4XuIl8+LlYQVZlZfuA3AnYKhNXc5Amda4j8NDyfQ07z3ccycv5qjUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvYMUaLQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5FBDB606A31D;
	Wed,  9 Dec 2026 14:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvYMUaLQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4BCF91F0092B;
	Wed,  9 Dec 2026 14:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825862;
	bh=EzF2zJRytLC3IecIqU/wzlJiOzfyDlArtzkbfiNTepc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hvYMUaLQkmbb7hE0nCmAtNmuysaxIOq2eNofCXPyqAKS68ISi+zAHy7SQhK+Xbfok
	 Yb03TGiE7aKO7lJkFf3828pZfU8e35r8DSXXINmyapjOiaxh9Aqi+e/2QJsq/yLKse
	 8rRWS79Xrp+qwU4sqa5+ijYo6mXWfM84xSbbFwogzzPj3Ia0cOJswxgxFwL97NyrBp
	 JTqRtReawR1rmUz3/yrWt+Ahb55OYJF4hwoH12cAbe1fCSlIDIXvwMErFH4W/g/ROe
	 V2BpI/C2W9VEOygOoExvqC8QWYZtSuSPAE7PmCatq6ox/mo8ITlATcbSUUx9tVOz+A
	 3qIXAMFXgJHlA==
Date: Wed, 9 Dec 2026 16:17:38 +0200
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
Message-ID: <axljAjeGA6Fywarm@kernel.org>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axat0UH0kEm5JNpL@FV6GYCPJ69>
 <axkDeGQRmONSOvmj@kernel.org>
 <axkgGDTgQJ40Y-BH@FV6GYCPJ69>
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
In-Reply-To: <axkgGDTgQJ40Y-BH@FV6GYCPJ69>

On Wed, Dec 09, 2026 at 10:33:38AM +0100, Jiri Pirko wrote:
> Wed, Dec 09, 2026 at 08:30:00AM +0100, jarkko@kernel.org wrote:
> >On Mon, Dec 07, 2026 at 02:16:09PM +0100, Jiri Pirko wrote:
> >> >Measurement registers
> >> >=====================
> >> >
> >> >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
> >> >when the current locality is not allowed to extend a register.
> >> 
> >> Did you think about NV indexes measurements (TPM2_NV_Extend and
> >> TPM2_NV_Read)?
> >
> >I thought about this. Yes, but they are an expensive resource.
> >
> >Side-effects are numerous such as the loss atomicity for doing quotes,
> >evidence bloat and slow as hell roundtrip time ;-)
> 
> mr-selection field is used during query by userspace to explicitly
> obtain atomic result for selected mr. TPM2 provider could check-refuse
> that for NV-index-based mrs.

I have a hunch that code sharing will be happening between this, mjg59's
lockdown-hibernate and possibly TPMKey policy blob unsealing, which will
come by some time next year. Matthew is also doing NV-filtering.

> 
> 
> >
> >If they are used, I'd have a some kind safety explanation "why this
> >ought to work" somehwere, and write all down.
> >
> >Br, Jarkko

Br, Jarkko
