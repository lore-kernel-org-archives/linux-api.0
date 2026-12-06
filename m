Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591489;
	b=UViAyXydmGSISkMkcwHtkDrSV5IMHB2isRtW2z7cEBDVN1KFagDiioN7UMjZi1SKmFHi
	 qJJEFKT/WtCZ98cRxHjydf1ytVVQFnZOH4rC52ZHJB2ZHWKwA2pMZkfD6N+mYBKoB2nbV
	 tDBQ9ZOVO7k4E6CzS02fWRaMywfayMU/2v6Vb22JYW56FlWraTqSpXKgtLE4Z6mv58S1z
	 0DNu7V2bV0CS++2EBnrXTVnF+5CGAhOWJaqCtTX0GW2p6tysTnQzNsoFccDVMp74/WUPW
	 pTK1cji9rdWMksu7/192u+569e8GcPLvkrT3Sf2g3SHGXt86WKaiTb4lhmttdC7lmwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591489;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WxWoA4qV4xMyV9or0ZFOy9bPmTcHljfmOhG7G9UNphY=;
	b=LyfWEk+2J2mEU6fydzXTE6QQXHJyUCUmvJXMXm4Em8CDjNsFq058BGxAq43VlzF09GG+
	 XdG71O4q+NHqUCXTvKoijU6F6oCSMCMzrrie1a/69/qumxz0HksfNiZ8N4QdgH9DZogTq
	 CSXr9xxKGdCG6ECj6hFtndBdCEhFY5JW8B0mtsuiJhaXySDcmi4tuW1Q8cNqGiYulGSJK
	 pQYjDHkBRRkwG9eUkYQTdBO+BZ3M845CKnpxeiquBjOAbwUxTWegtrrjHApOROnFKgrIB
	 ACdb7r+8po7ED/zEJDtGTcoWh7Vw5fHwjzOq0vyYkt4FqQiotbNq9ERoidOOFNikD6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cidEQ8b1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 61231606A321;
	Sun,  6 Dec 2026 21:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cidEQ8b1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7F2A11F0093B;
	Sun,  6 Dec 2026 21:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591489;
	bh=WxWoA4qV4xMyV9or0ZFOy9bPmTcHljfmOhG7G9UNphY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cidEQ8b1Hb7/WKV1o7qhU2WR1ssRuyATLHA/RP1d/M2zvpc6ikN0QZk6wcyhdruOr
	 507IBX5+XxvmWGNtg8OGV6cOsLKN6H6WTinMRStANVyoW3JgOH3Ev/XeTW+Sk7Kv+E
	 4DR5G3oSgzJUeOmwQymagfwR8HXe4WW8WzTjp4pXjESQeMeCOrLB33ksLoTC5C+q3n
	 8lGLBZNTDUtjPkU64Mg2RLHtH7eo7vNOruHQCtBWIHF1hDhI4qULcPnSa8Bd9wnqdI
	 GYz2Mh8jqlLuD9v7cHFQ+c+M5ktxkfvLxSMmUDk2Y5uV+6xR/wObIATPtTnVXhNCEJ
	 myTXtxN2X9ZlA==
Date: Sun, 6 Dec 2026 23:11:25 +0200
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
Message-ID: <axXPfQwlEwKsXy0-@kernel.org>
References: <20261113160838.2512652-1-jiri@resnulli.us>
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
In-Reply-To: <20261113160838.2512652-1-jiri@resnulli.us>

On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> From: Jiri Pirko <jiri@nvidia.com>
> 
> Linux has several attestation interfaces, each tied to one technology.
> Extending a measurement takes device-specific flows for TPM, CCA, TDX
> and SEV, none of them discoverable, and requesting a signed quote takes
> another set, SPDM included. A new root of trust has no logical home
> short of squeezing it into tsm_report and tsm_mr: tsm_report covers
> reports alone, the MRs went to tsm_mr, and SPDM fits neither.

Here's my initial thoughts on TPM2. I considered this additionally from
SGX perspective too but that hits the wall: the trust boundary i.e.,
kernel TCB is untrusted in the enclave threat model.

This one possible breakdown for ctlv-attestation-tpm2.

Protocol
========

/dev/attestation/* should be auth and policy session free and statelss
meaning operations such as TPM2_Quote, TPM2_ReadPublic, TPM2_PCR_Extend
but not operations such as TPM2_Create, TPM2_EvictControl an
TPM2_ActivateCrendetial.

Signing
=======

TPM2 has no implicit quote key and EKs cannot sign (they can only bless
AKs).

Using pre-provisioned empty-auth persistent siging keys (i.e., AK/IAK's
blessed by an EK) is what I see as the only possible option.

Evidence 
========

Initial right of the bat specs:

- signed: TPM2_Quote over active PCRs/banks, and bound to its signing
  key object.
- auxiliary: signing key TPM2B_PUBLIC.
- event-log: firmware TCG2 log (base spec should use a generic TCG2
  name rather than 'ccel').
- cert-chain: EK X.509 certs from TCG NV indices.

E.g., in this laptop:

	$ tpm2sh memory
	HANDLE     CLASS      DETAILS
	01c00002   nv-index   rsa-2048:sha256
	01c0000a   nv-index   ecc-nist-p256:sha256

	$ tpm2sh memory 01c0000a | openssl x509 -text -noout | head
	Certificate:
	    Data:
		Version: 3 (0x2)
		Serial Number: 1298017026 (0x4d5e2b02)
		Signature Algorithm: ecdsa-with-SHA256
		Issuer: C=DE, O=Infineon Technologies AG, OU=OPTIGA(TM), CN=Infineon OPTIGA(TM) TPM 2.0 ECC CA 042
		Validity
		    Not Before: Sep 16 22:18:38 2020 GMT
		    Not After : Sep 16 22:18:38 2035 GMT
		Subject:

The drawback: while I think certs at NV indexes are common, they are not
unconditionally there. However where I've seen them being loss, is
mostly gaming desktop PCs, and I see this like a data center feature for
the most part. So would not think this as a show stopper either.

Measurement registers
=====================

Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
when the current locality is not allowed to extend a register.

Open questions
==============

device-get assumes the list of evidence objects is fixed for the
lifetime of the device, whereas user space may make an attestation key
persistent with TPM2_EvictControl after boot.

Should a provider be able to update its evidence objects dynamically?

Br, Jarkko
