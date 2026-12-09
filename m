Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801532;
	b=R3vBN9F50GUm5MJ4SZ1Epw5l2aiH4SCINbzCFPHJiabgHdVY8Ruc+3QiGfMhnNR40JyT
	 EH8kMdWOESH388Mry6FFkCpkj/zXz9N/W4+qzco54ZKWdadFW8+s5QpXBRNcNINTjzqYl
	 1/mdxhRskK+HKID/YzEVFy9BFdoTmwwPYAhhMVDB2GByMjkRTrZkkJWSIk2Gc0PBS6LhC
	 DCKdimNXSiptkE+X0U5f2eIXmcei6Ubguc7MqA323Wf5oZIUlHULIxjew63arFb5EmuAs
	 /dD9PV11QkmM7mjlBIgapCDxx0ezryZbbAHgf0l5vbazhIl2DWO5nhxhVklZyloAYkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801532;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ddm+KplMtgYwtlwoqXxpbv4LPLcHTh+rSWSO2+clG+8=;
	b=HWEa1U9Ip09KNv3uzUl/mhGMNZN2zZucC8JyNg0Xusnrs5nvfzpUstI+rQo0k5KyLWop
	 Jlwv26EMfF1dr3d3qY00IljUG/M21lQIei3giLxOUlPMReB5TPHoEClq2ZpYX8CAs+V3B
	 DKhfHuRKb43fkRDAKnQNxedkDhoQ11+zvtHnibodJ5p69WW31hgd6y2rukpmkpqMfDixw
	 uMLtlTUqqp2aU8Zl+P9NUubtfPHGiHxm3tbNlk4f+2YIiFog0QeqWlFkw2u1OEa1e4mrt
	 ZtyMcq5EjmQIAiQv61/+qmGC1XGSNWTszFnu8o5fPjcsHrIr3+zs5gwtqJ7ocKxApJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJqO0A+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B1A84606A31D;
	Wed,  9 Dec 2026 07:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJqO0A+v
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7C5CE1F0092B;
	Wed,  9 Dec 2026 07:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801532;
	bh=Ddm+KplMtgYwtlwoqXxpbv4LPLcHTh+rSWSO2+clG+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bJqO0A+vaatBoNVjZ4FzlLmI2bQvpHGyUS+YHXfHtqDVt2yxy3DY0xwzTCmWhHE7d
	 SgUbhNd02X7bB6uAiAqR99y+jH6u0lykyNzzrsBiNb0GDURcK/IttLT+lZve1h8CX+
	 3gOqkq1asyeDjeaxAsfsJfY+UJ3SJaMiB3ybgGelBPtZMA4yDJAuyMpytLiStRLiYf
	 olPDFuVVwYLNgBJrFKGj5rZelzwsnYzbqJ8aAw9RNqhcsSR1TJTRI14iIe7RTdRvpk
	 1UMxFI8fLEL4JBndUkJmKtrLeOZv1nAPjZxAAZEq0t4rcbOk6rXd28HmX0fhpSQ/fC
	 sBp+CcbNG66GQ==
Date: Wed, 9 Dec 2026 09:32:08 +0200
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
Message-ID: <axkD-AZkVchr28dT@kernel.org>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axat0UH0kEm5JNpL@FV6GYCPJ69>
 <axkDeGQRmONSOvmj@kernel.org>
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
In-Reply-To: <axkDeGQRmONSOvmj@kernel.org>

On Wed, Dec 09, 2026 at 09:30:04AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 02:16:09PM +0100, Jiri Pirko wrote:
> > >Measurement registers
> > >=====================
> > >
> > >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
> > >when the current locality is not allowed to extend a register.
> > 
> > Did you think about NV indexes measurements (TPM2_NV_Extend and
> > TPM2_NV_Read)?
> 
> I thought about this. Yes, but they are an expensive resource.
> 
> Side-effects are numerous such as the loss atomicity for doing quotes,
> evidence bloat and slow as hell roundtrip time ;-)
> 
> If they are used, I'd have a some kind safety explanation "why this
> ought to work" somehwere, and write all down.

Quote is TPM2_Quote + n * TPM2_NV_Certify, and this why atomicity
breaks.

Br, Jarkko
