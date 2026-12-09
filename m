Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828104;
	b=j1oAWgT+tQANgvd9rrChwG4Nd1wt3kgxaDFfMSNod6TKT9eV9hcBC8IX/nAYePtJWJ09
	 hzzTQI5ZJzubiCcgyxMj2qotAxsGjgHOPnfutEjBMkVDy0O3gVqptu9u8xAspJ2a10XdG
	 nB1UEyoungXZIq1Nds/5V1DtVbnvBDXTd0L8TiAcLrr8QwGkTpkMDIzr2HFasF+G+h3kJ
	 F12a7JAIdc2YUknkBnSqHH0srXgaBeyrMVzqzW/eomjxK4LQsCUxMwPqyvEQFarQetXaO
	 Dxe14jea69XjDBZIqetmZhkMzecDtWoaRxy7H+/edD3fU5K+KFETxOkwWS40JjfWv5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
	b=u9YlFqTykW2/ilhpJ2AlKqvVJb1E2kc9DaLZux3R+2fSKWD6OxNBhCiecLyHuBNd3DQM
	 ORfUb6BnIXjLGqjy8WgXId8UGijHoj35Ttf2/P7Iyy7+KqvzZZQrFI5/5GwOLf83dgpMQ
	 3lHpgLyRHEI2BYdWqI3ElDolxOjo6Ai+8xsR1xL4T1Eg27NVA9YeqV90bUbyLYANH82lr
	 zSxALk0gedMdY4XrSqbv0csAQJELFC6r+qyCjwR2KZWdHK0Jzv9Gf0tGcntBu4UgxLcK5
	 75qWm4uOuvGmDk/th7x8HL7oDP/NfYmgl0BFEx8RvJf+moGwn+ZKPTR07YVj0sPuIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KvaApi7d;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6B7606A680
	for <linux-api@vger.kernel.org>; Wed,  9 Dec 2026 14:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6B7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KvaApi7d
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso9614031fa.3
        for <linux-api@vger.kernel.org>; Wed, 09 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796828102; x=1797432902; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=KvaApi7dcKQFU2XKI9pg6UcboTSayUFtWJ6WC8gfndq7W85mvlauBs6d7Vzk1y4Nun
         jOXfaKmPWTDBWnGyNu/mT/n0pgEdM8APipctQvohi3JEL29q+I1ZvSyBObvhammRkCzi
         81oE6Vu6SQPVCqlk0MvPichxQH7m7NAKGdMtQebND6fmHcZLAGHiCNX8sSPTVTiwJtDl
         d36zy4JRBuk5ClSKgUp92VvQB8xA1X6CjGGi1EtOrlC0PYrXqyQNlHRWsKfNXX7NY+AN
         COJ0lhHYcACrWWE6JvO6+BaZOw8RL4wKGnt7z5pEVK8hWSXg0WfD8fGPf0STw0YD5Scz
         lMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828102; x=1797432902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=t/HETIFXV85ltkOujpWoWg0QQ8s5kgoOa0IlRhHmqpNucj09HFijyitOvEijnYxV30
         t4yDqfXgyV4J5kiQhujO7rPmLc4yuiFgis9FC97lpbTA7lm58DcoFe06C5Gn/rcWkzNS
         XrkvczsLH9OjdNqqWNVgxMafPmQzMIoP3fSVvfgClvikmBvrfueOWd8x26P9onSoWKKI
         ZDPvvLAZ3f5Dzxy7Oux0qaxjfFidJVC3ATLBQVWVHDxJ1fqqmxQoKJ/y0+/oWLZhRxR7
         gWV5xKiHyjw85/P3AfXuFFBXLq4l4lR4dgjVynqDVp2SfejAxsCM8hjBkx5HQPfTcSgr
         X3ZA==
X-Forwarded-Encrypted: i=1; AL+hErFepFO2MXZbrEvzCSGTd9uz9/WeiGCXDTj6mf1fctabkvKj72rcUgXvA2R0+OJwjhW8cMz4Jd2bSZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjq0r4e4iUorBS9f7SMZ0VXJ9O5v/7r4a8w8xhMA/Z68F/5n89
	lKA6OctauAkQCFhuXJeFusd+cXdUDrvmJ1gV5G8vAD9ximJkVXsMLX8N4slmnWy+PJY=
X-Gm-Gg: AZFdTZfmpKgej/35I0CnfULW+eNGH61ZVHYeQDNqSwaACcpHGye26KenTxqbaQW3mgr
	gShOpz2yD1bmZtsbnwVUD6lWK0sgeFYRMGeGW68aK7AFmI9NpLxDG8kM+p9SygX3ILYbFKZwEgr
	CfWBhyoQo7RwNIyllnprVdoaOQ042L5oz04l7uc/UmV3bSbOsiZ+TgfQ0x4eWgbpbw1mHMESIXD
	cstFsRenxDst5etvQ2JLlBd9zcLc01L9zB+SRzuc+cttkzxAXUN56B358aDlvxuceTDrvX41OlN
	bO0fA9c1FwgzwQOSmG2XOkyJCmFqPEJjbTY3LUfKeOcVg1pl1CCN6/B89dMu2AwGZxUiSqptLfc
	kZjHpYPGWtr0OpdqjxR8x0f43ElXq2jOF90U5BJhK4MGVYBC4HUWQxfxzfRvbq7lumk067+heyb
	jbvpqETvj0RAbcZwuQmwbQHCoBwD/yHa8k3YaId8Bzm74kaspWxfdUQJmAZiaOYHsKYXeHuzoJj
	TfPMIKZ7RoLg+2wXVI2oQAc/rwoI4BXURXEBz4ctITEkiqwcOxPbfN4zyZRXOgKsxJFsxeInjRH
	LtQ3IGtbC2CdjsrYDO515gbU6l+Hu18vs54=
X-Received: by 2002:ac2:4bc9:0:b0:5c3:98d3:242f with SMTP id 2adb3069b0e04-5c3b4bc58eamr798229e87.40.1796828101580;
        Wed, 09 Dec 2026 06:55:01 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm613740e87.29.2026.12.09.06.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:55:00 -0800 (PST)
Date: Wed, 9 Dec 2026 15:54:54 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axlq9OdfXKPDN9LI@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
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
In-Reply-To: <20261209133339.GL139675@nvidia.com>

Wed, Dec 09, 2026 at 02:33:39PM +0100, jgg@nvidia.com wrote:
>On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
>> >In all three cases the values are reported in the signed evidence, not
>> >sure the use case of exposing them separately to userspace..
>> 
>> Exactly. What's the reason for exposing them in parallel? If userspace
>> is interestested in them, it can collect the evidence and parse it out,
>> no? Why kernel does need to do this job?
>> 
>> I'm inclining into just don't expose this "personalization" evidence
>> part.
>
>Well, AFAICT the use case of the personalization is to allow the VMM
>to inject configuration into the boot process of the VM.
>
>So, logically we'd want things along the systemd path to inspect the
>value and take different actions. Parsing 3 different incompatible
>token types to extract it is not reasonable. It is why all three
>arches gave a way to retrieve with a direct call.
>
>It should be made easy and uniform so personalization can be useful.
>
>I just don't know if we need a sysfs file or if a ctlv is good enough
>because I can't guess how people even intend to use this in Linux...
>
>But at a minimum there should be a uniform ctlv, I think.

Fair. I looked researched who reads these values today::

- Confidential Containers and Kata put the digest of their "initdata"
  (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
  the agent in the guest compares what it was handed against it.
- Azure does the same with the container policy hash in HOST_DATA.

So on every platform it is one opaque value, 48, 32 or 64 bytes, in
practice a digest of a document the host passes in.

The other two TDX values are different. All three are set by the VMM
at launch, 48 bytes each, but I found no reader in the guest for
MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
ID block fields.

So I would do this:

- device-get of the base family gets

    # What the host set at launch, immutable since.
    personalization?: binary(1..64)

  filled from MRCONFIGID here, HOST_DATA and the RPV in the other
  providers.
- ignore mrowner and mrownerconfig in TDX provider. A verifier has
  them in the quote.

