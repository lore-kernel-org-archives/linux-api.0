Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655313;
	b=OT170wk0z7Li2olDvPbdf+Yqj8yo78bESdYMu/XjksjDt+IyL3OmC02ZwJPnRlC1SM4S
	 4+Vs7Xuczm5J6pr/h1WmnOu1xYgKjo44sDTtTIAdP8AdkWCAJBBMaRtK9NX+Oig1JfSho
	 iIApX11BLa6lGvTLHQ6iTDQQM/VqRzhuYyomF86s/KDByD0PjITetSU9lRjp7K5aqA/b0
	 RZ6AeJfpL0p9pFeH/0diXZNnDB/c7iMYnZ6DScMdfYzf+wC0f6V2ZV6ri18AdBTrXp6sG
	 kx5AH8V+gMjMBhui5HElg6K5xbaEyVDLc6ytNzvsgT8ibHSUb4Y60wFp/0928pxu9EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bfd5+RCNmlhT2OplULpug3q6rl+zo8zajFCIxH4Pgw8=;
	b=axyM/tFcuKVZVw96R6RGNP7x4hyd65Dl3OwR8D1vWM32CfYDIfnC+fwGrZyQZ4GrgN+y
	 EGxkfQP2pB3MOw9JbC6qM5j/wy7psrn7J6jgPASmURmTtkTJWw/T24jnh9v4N5o0NJchh
	 972Pt5qd5MWI3E8RkzmgPWaoT6ahGh5a3UGYxM4uTWYc8l8ipXWT6623pU0jERx3ymfcg
	 rxwbiAE9QtRdz/FrfQdlnyCs4nsvpt5Cjy2Y5qjfce/RMNsfCtPYamZe3nbfjvaezJjTG
	 lVj5FKQni2e3/+drw5c4hRexS7ATfB0cWbgGSoczYwBaROzEEN0Hsax+42UliK05+bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fr0Ga+X4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 06D34606A6AC;
	Mon,  7 Dec 2026 14:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fr0Ga+X4
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 02E3E1F00A1B;
	Mon,  7 Dec 2026 14:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655312;
	bh=bfd5+RCNmlhT2OplULpug3q6rl+zo8zajFCIxH4Pgw8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fr0Ga+X45c4yJEsraMMzkOSVSl2oqBd4ZCzHY+bBZQupfjT5v2aezseUeP7ubPXg6
	 FLaUxWicYKn+r+PRzP1/MjekiMudnQLT0xNElmiDmsyedRtIYR8uqliNiaF5thGfit
	 syhhAfQr0X+rYUxMTwGhAXazUIOzZhzzbVAh7yM9oFKL+EXEcHW9ZAXN6LMGrxp3Dr
	 hzJ8TAGI4sYQIHn+ATFD35qgBznBdVqoTuVmzkD1op4xrPMClCPU6cbrL71sexRxGc
	 Z3wHjJKCpbPuHRckTl+xHaUpgWHKlpmrKtVy18pFdwW5lNUVhB9zvLaIoXw87yWN8T
	 zbdOltAKyJKKA==
Date: Mon, 7 Dec 2026 16:55:08 +0200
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
Message-ID: <axbIzMeH0MtO4SEt@kernel.org>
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
> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> From: Jiri Pirko <jiri@nvidia.com>
> >> 
> >> Linux has several attestation interfaces, each tied to one technology.
> >> Extending a measurement takes device-specific flows for TPM, CCA, TDX
> >> and SEV, none of them discoverable, and requesting a signed quote takes
> >> another set, SPDM included. A new root of trust has no logical home
> >> short of squeezing it into tsm_report and tsm_mr: tsm_report covers
> >> reports alone, the MRs went to tsm_mr, and SPDM fits neither.
> >
> >Here's my initial thoughts on TPM2. I considered this additionally from
> >SGX perspective too but that hits the wall: the trust boundary i.e.,
> >kernel TCB is untrusted in the enclave threat model.
> >
> >This one possible breakdown for ctlv-attestation-tpm2.
> >
> >Protocol
> >========
> >
> >/dev/attestation/* should be auth and policy session free and statelss
> >meaning operations such as TPM2_Quote, TPM2_ReadPublic, TPM2_PCR_Extend
> >but not operations such as TPM2_Create, TPM2_EvictControl an
> >TPM2_ActivateCrendetial.
> 
> Agreed, that is what I had in mind for TPM2 as well.
> 
> >
> >Signing
> >=======
> >
> >TPM2 has no implicit quote key and EKs cannot sign (they can only bless
> >AKs).
> >
> >Using pre-provisioned empty-auth persistent siging keys (i.e., AK/IAK's
> >blessed by an EK) is what I see as the only possible option.
> >
> >Evidence 
> >========
> >
> >Initial right of the bat specs:
> >
> >- signed: TPM2_Quote over active PCRs/banks, and bound to its signing
> >  key object.
> >- auxiliary: signing key TPM2B_PUBLIC.
> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >  name rather than 'ccel').
> >- cert-chain: EK X.509 certs from TCG NV indices.
> >
> >E.g., in this laptop:
> >
> >	$ tpm2sh memory
> >	HANDLE     CLASS      DETAILS
> >	01c00002   nv-index   rsa-2048:sha256
> >	01c0000a   nv-index   ecc-nist-p256:sha256
> >
> >	$ tpm2sh memory 01c0000a | openssl x509 -text -noout | head
> >	Certificate:
> >	    Data:
> >		Version: 3 (0x2)
> >		Serial Number: 1298017026 (0x4d5e2b02)
> >		Signature Algorithm: ecdsa-with-SHA256
> >		Issuer: C=DE, O=Infineon Technologies AG, OU=OPTIGA(TM), CN=Infineon OPTIGA(TM) TPM 2.0 ECC CA 042
> >		Validity
> >		    Not Before: Sep 16 22:18:38 2020 GMT
> >		    Not After : Sep 16 22:18:38 2035 GMT
> >		Subject:
> >
> >The drawback: while I think certs at NV indexes are common, they are not
> >unconditionally there. However where I've seen them being loss, is
> >mostly gaming desktop PCs, and I see this like a data center feature for
> >the most part. So would not think this as a show stopper either.
> >
> >Measurement registers
> >=====================
> >
> >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
> >when the current locality is not allowed to extend a register.
> 
> Did you think about NV indexes measurements (TPM2_NV_Extend and
> TPM2_NV_Read)?

Right of the bat I have to honestly say I did not properly consider
this (dumped down my initial thoughts).

Let me think about it properly, I will get back on this.

Br, Jarkko
