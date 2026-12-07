Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649379;
	b=kfsuMUhg8RjQJR5EScpTq4CgFQEtIb8mrwGMUXmaEQrg7+yepYTRYC5sYM57G/ztlD2t
	 KBAasuQapPDgKPzd1fjO+jHJ0CqaD4VojUWgcCNiOOQYpCMepHGWuF2gMxtsvcQQW56p/
	 t1/epTjWeq0VMe9rB2JQj/ppQGJoZWia/RhfGZQjIiykrutqkizYEraNSIhJrs/mBvWmn
	 wXERenYkgBsy8E40nkNMLFNMkwQlV3jHj9YrDsU1YE9qo/O589y+slqpW/FyyqhE8tdfy
	 4GwGigl8hCFBLN7iRV8fha+RLBSPBXTlJGgjxidhWVk4DM1HvWE6zD6Aa3e9cERAObQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
	b=3KdyAh2H+zQVrB36Ma4h/SbVcGr+oY8MSAes1KlHjR+k/zomyu8IaPRDkPbnsFV0MMZT
	 a8hVfoLuyYpAYwSbYFxgbgHSSOf1+zK4wsUGHplC/dIdF0RXFpNsxIlWHNU/8yG9VsssT
	 AjIrPjcCJkbihavJk8PVhHcQaL6QT/X9XbuEIj3EFpcQa8sgVpdLpNQecehhmnuTuKKty
	 BYIJWR8v716LCZSCx8SWR6emdE2IH/NrwzlLQZ72OlZHTf6vT9CYIi6HtatFlpGfeKwrS
	 TnV45W1dAokEgEltUVEbgYhNkiCAiyLErEoyVj5bzUZcxlLWT4FJuCKIOKkjv4wv3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=hh3gQk4j;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0308606A31F
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 13:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0308606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=hh3gQk4j
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso440111e87.1
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 05:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796649376; x=1797254176; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
        b=hh3gQk4j4uhlCWdjsEyn+ws5HQSz29roGMgvrQ26JGZHJivInpT/lulAUuFXvxF9n8
         VHXRrWp4q/Z+S6UiCaM3d0w2QS2bsK4dpAyL7U6O3KAiyVpVUTuG/HfTiP0w08nzPfv1
         Js39E6hyEgcGL3ZastPBw02QzQddxe+0pwOggHRHza5ocQUtu6q8uwc24WfvAe+pm8m+
         5Zt0yXahM4U878hR8aONA4tBqpPknk16OZelAz8I2Rna+6mQ/YIASAomGMPp/pJXg+t7
         /R/LU7/A3QWdaCu2SuMrCIRaxWyvCXb5d8umnZkZnfRu09g4zyP7N9df7GDr761X7Jy7
         EzHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649376; x=1797254176;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
        b=znaBWHCHPdCAU1kv5z1tRPiHzK1quWNMFmyfQyWoKic/dbINMUPwB0+sGJF9nW+5XO
         SBAv84lUVWQ3ZOXx9NO4NN2gpaojH2UuYMI1+uLm39H+9zpd1eJxiuiLUkyxiVgMUbPI
         CeS/cAWDQvdeh8JfkH4GW+qhdWMuHUo186tW3zKzr9tJFQrA/t9QchTpkXeowgHr+i0d
         u/kSFznncSdOr80Iz/8pC8m40Ip2OXRMqpWkQ+31tYFs9D/vdZDV+WRhyb/R7V61e0ru
         WvG+NKpPKzpbWfsAoi2DDKdmVeItmtXVFCm7Zxrcx1ziiNdUX85Uoa8tHQqbVCF2adWH
         8Z9A==
X-Forwarded-Encrypted: i=1; AL+hErEO0hnO1qJRYj1gQgf1Ek8smca+kSTFDiehTc0D3WPMr9UJveLVMiWdohHyIrJZ8ysIL6DvmgVQCRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1rt2n7ZuWWl2pIQcNs2o6RLz4HIudTca9F8A4Izz+6njTJpZB
	fanhvyUBCLd2qvsdfa/JlhmzXthSPpGOJ0jUPm7GeCumrDnBWCNncOsq+4ZZ54iWPgc=
X-Gm-Gg: AZFdTZeBi9HnlkjE/EKt1t1p6VDdjHdys8637T7j64RHHhASwWfPosDR7NH2TygTAJt
	NHxzrHmk6MQyYXLplg/IMELQq/vPcIMChydl9BPIbkW9fP1IL1/qNZkmxUYXFVrnU/Ni6lt4kVn
	WKr/N6Vh1BJ6gC/RgUbVF0dg15FuAQHS/UbBVk7a5FOujZAbPIva2UeuMuO8p10/Pf+IRpfcSNG
	TsnoA6myEnooSOA/l7WLMOr3rFdZ5VWVrwT5wft9kZuEgloVnchKMDL/s2LVygcPbOByeJlt0s0
	1YY0o9whk9ivJ5f9RiuM8M1csUyEEVywOvlq1Bq11CLOkz3Z2MBBSiL6dSnkGX2p4CExYs/guos
	D5Vqat+RhBU0uhIYgEhgIC5VA1O04XcEU2DmHCszi/f+LbvSo3t+QOXO/u0O9JHaoQ0UdyRnOJb
	+BHua+WpsmT5hYj/dD4Bkh8cazYc2XRtc72wkMrokqObKXufQuAJZdoRp9IBkoNa6r0lMaPedI2
	1QOnaczflhvEbLIRB8moszUQbtb2GVce41EcxU2hy7/h4SIvHpAn+aHDxqsyqu3ZR8EeZLgSQ7m
	KK4ix4NuJJY9MHCLTpRKybKNNqqaIgE+PmWR
X-Received: by 2002:a05:6512:1243:b0:5c3:2502:b4e0 with SMTP id 2adb3069b0e04-5c3861d729amr2566458e87.59.1796649375851;
        Mon, 07 Dec 2026 05:16:15 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm1655905e87.77.2026.12.07.05.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:16:15 -0800 (PST)
Date: Mon, 7 Dec 2026 14:16:09 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axat0UH0kEm5JNpL@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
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
In-Reply-To: <axXPfQwlEwKsXy0-@kernel.org>

Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>
>> 
>> Linux has several attestation interfaces, each tied to one technology.
>> Extending a measurement takes device-specific flows for TPM, CCA, TDX
>> and SEV, none of them discoverable, and requesting a signed quote takes
>> another set, SPDM included. A new root of trust has no logical home
>> short of squeezing it into tsm_report and tsm_mr: tsm_report covers
>> reports alone, the MRs went to tsm_mr, and SPDM fits neither.
>
>Here's my initial thoughts on TPM2. I considered this additionally from
>SGX perspective too but that hits the wall: the trust boundary i.e.,
>kernel TCB is untrusted in the enclave threat model.
>
>This one possible breakdown for ctlv-attestation-tpm2.
>
>Protocol
>========
>
>/dev/attestation/* should be auth and policy session free and statelss
>meaning operations such as TPM2_Quote, TPM2_ReadPublic, TPM2_PCR_Extend
>but not operations such as TPM2_Create, TPM2_EvictControl an
>TPM2_ActivateCrendetial.

Agreed, that is what I had in mind for TPM2 as well.

>
>Signing
>=======
>
>TPM2 has no implicit quote key and EKs cannot sign (they can only bless
>AKs).
>
>Using pre-provisioned empty-auth persistent siging keys (i.e., AK/IAK's
>blessed by an EK) is what I see as the only possible option.
>
>Evidence 
>========
>
>Initial right of the bat specs:
>
>- signed: TPM2_Quote over active PCRs/banks, and bound to its signing
>  key object.
>- auxiliary: signing key TPM2B_PUBLIC.
>- event-log: firmware TCG2 log (base spec should use a generic TCG2
>  name rather than 'ccel').
>- cert-chain: EK X.509 certs from TCG NV indices.
>
>E.g., in this laptop:
>
>	$ tpm2sh memory
>	HANDLE     CLASS      DETAILS
>	01c00002   nv-index   rsa-2048:sha256
>	01c0000a   nv-index   ecc-nist-p256:sha256
>
>	$ tpm2sh memory 01c0000a | openssl x509 -text -noout | head
>	Certificate:
>	    Data:
>		Version: 3 (0x2)
>		Serial Number: 1298017026 (0x4d5e2b02)
>		Signature Algorithm: ecdsa-with-SHA256
>		Issuer: C=DE, O=Infineon Technologies AG, OU=OPTIGA(TM), CN=Infineon OPTIGA(TM) TPM 2.0 ECC CA 042
>		Validity
>		    Not Before: Sep 16 22:18:38 2020 GMT
>		    Not After : Sep 16 22:18:38 2035 GMT
>		Subject:
>
>The drawback: while I think certs at NV indexes are common, they are not
>unconditionally there. However where I've seen them being loss, is
>mostly gaming desktop PCs, and I see this like a data center feature for
>the most part. So would not think this as a show stopper either.
>
>Measurement registers
>=====================
>
>Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
>when the current locality is not allowed to extend a register.

Did you think about NV indexes measurements (TPM2_NV_Extend and
TPM2_NV_Read)?


>
>Open questions
>==============
>
>device-get assumes the list of evidence objects is fixed for the
>lifetime of the device, whereas user space may make an attestation key
>persistent with TPM2_EvictControl after boot.
>
>Should a provider be able to update its evidence objects dynamically?

Yeah, this is changed in my working tree now. RFCv3 will have this
dynamic.
