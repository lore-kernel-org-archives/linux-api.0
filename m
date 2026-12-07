Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651370;
	b=L4TneYubAF+cMc/TSdDwNKZV3Vs7YtWq6XQCUFuTghh/wEtrGGVWLpvJMkCPIot0SaQk
	 24JpKrfR0sQR2tfK4HJ5hAfH/wmudrNk1B5TJLY/EUbgxgCKhxMh0qNEgUPy+qI5fvjHq
	 Mlxqbo8kGIXHUQaz4sXazoW85YApf4Lz5beHx21ykCERuEuCLpcPRLZmRZfGDdMPmSiHF
	 DkMXW0kVNRAFGo7yrVOS45vAtVS3If30bjZiNebZHyUQWx/vlAinCQImPQqqujbYGJMub
	 uBg4w5Vv3oIvAHQG3Cyd4QbN93eXaulPDZHpNSaQoP0gmXrCXLFo1J5wde1SpScYKkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HiRsSpZf30u9ddFG2BR/efSKkuCceIzNHALSklpJAyk=;
	b=oP0gGDKu4THAUlYfp6h+LjiaHIv7phIG3WjC9V1x3BqHKGAhO/ewA3jzF9sRX874KIFd
	 KH1YZWDkvJnVHCeCggDN6zVB1O99eC0kdMXK22tfy4NE4LbuuXQyZLj0rhyv0AG3FGg6H
	 hLdqdwbhz7ivMtIR7tYQi9CX3QWaB81dd8BQfQ/zWsbDUQBuEJdBrYXzMYJRs4okfMRbz
	 xByu3+gBsiOPhjMq9mvW/oLEtlyJS9424VGzE9JF7BOezzPkVZPFLHVINViYWgBuqjKSt
	 CoWHGgbcPgalo6aMUYJVHrM495C0IW2gWSEe5hcA0/jkg8bXf8Yuj63Dfhsh4PZHG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=fG2gB8Ni;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB52606A324
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 13:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB52606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=fG2gB8Ni
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so25993795e9.0
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 05:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796651368; x=1797256168; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HiRsSpZf30u9ddFG2BR/efSKkuCceIzNHALSklpJAyk=;
        b=fG2gB8NiLDUqQt6r4j8qPENc6WdExWchuOiAb1XWARGB1/Ayarj0NV+g+Jpp15FYeZ
         9cIPX4Btf/aejQ/HSxXYxofB42ArzN1jenUs6PGSecEX3rksfgwPu/dTMc4Pdqh3KiuQ
         CreMLTOa89qhQQ1OCDnU2YdU6Cq/+9GqqeVISYdfGotKYqa2v6uPzMmaosFGQJY50inV
         xl5c4lJwZC1YKhKOZFS9HiS2gl0OS4wmtkNQ2/h/f/9BEaBb6dXzxKfTV5c0sXpS1P2Q
         Qvl1V5Fo4sv3U/HL8Wz7w9hTEzhambDwbxFLXpnXu+0GPjV8DeN/cMpH2pObARlnzsFG
         4tAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651368; x=1797256168;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiRsSpZf30u9ddFG2BR/efSKkuCceIzNHALSklpJAyk=;
        b=rfldivhVFNImJvxQUQpHjxhznV80eqkaV7ymuZqQwxxDn+ENnfzERPTk/FciHUHntN
         XQXTyYdOl2tnlfciUvjbxbp+SmJSq7xhyK44gKzkyP1KcfuRwOhYS6gDyjKDWm6YKxwy
         C2bXGc+7rNiZ5XabvxYyoRAwzKVRD0ZjLOMTT8uvscEm2z/fCsi7OwCeiAW+zddQ+n3D
         IUqLKgvjHad3NatARnHmprk7XGWX3Sq/1/BmVh68uqc9wrnLnqRT3b5TN45K14O7CWoK
         5RPtAjXrREg4SqJDo8PhTtF6X2zJ2e5uGKujapf5yWO6UwYMSXk9p/9630MRQeA62ZYL
         94pQ==
X-Forwarded-Encrypted: i=1; AL+hErGhqVKBZ5HDSezNXEIT2RgaPNuc5XuJX/FjxkPioKmDi1vI3273zQoCQ2AhWDrVVbJRk910qixjr3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yMDEOU2bb07IvPi330W51XNP69q5oV1SE2u8zYD9oK/CS3eSM
	hqoU+Esav8Qz3weGx+B07MnVbVAdKZFgHjZcA9FAU7POzfvsi43K4mCBSaunCX2EgX4=
X-Gm-Gg: AZFdTZdQt2E2SbfGgmwHboaxn5bzdWAJLHT5ZEEEqaUNeKXRBLucfQX+Yj1uI3Mt73X
	scanh0b3+e4sQ4WLl0g1rO6v0tDYzUeCKkDROCtqso1N3z4SPcpbDZcZQahQ5iMePsm/a/XOZvh
	c42YKAbZw3g3hD8PVVXlj0ogzu1F+rpka8JUEisAiQ3ee8WOqWNch7sH+KmRe0/0mE7SNKSad1c
	ebhDWyrufkIc+JW4SNTwzoZay0DgYFHL/EAHf6LQd2748bCn1HNeLr8pD2SBokCTBXv2LAh3NN6
	3db0GJGAtbpiw+BPAtxGqsvvK7ZmkE+jON01Slrq1TYFVPwl76A+DwMb3Sh6Edy87b70dbx+9xz
	4FJ/2M+ewADdAJADS8P8WLwsdWsjfxwSzvcrl6Eb4+Mhlw/Y1azb4e8x3sbtXAeP+lTjyd8/H2i
	P4Hz4cYi6MliUP0z4n639xTMnH8s1S7iIVjvPO/c13LBN3jAzOukq02vY6kYxccx3g3227VX50/
	MS6HcKAjZL2ZokHElK+CDctP/ZQceRE3fqcxp1Gwmk/gXL9M7DCA/pYPi2UL6RaVIwhQJkmxDit
	PL+tsAVLbnbg7tqgF5ZAuiumFy0+ZCInVyYi
X-Received: by 2002:a05:600c:3b1d:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bbeb8df168mr196804825e9.33.1796651367573;
        Mon, 07 Dec 2026 05:49:27 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm267145555e9.13.2026.12.07.05.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:49:26 -0800 (PST)
Date: Mon, 7 Dec 2026 14:49:22 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axa5KNdTgiGop9RV@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axKOsolwxcVp0oxE@FV6GYCPJ69>
 <axL5AoaIN8KYeaT8@intel.com>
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
In-Reply-To: <axL5AoaIN8KYeaT8@intel.com>

Fri, Dec 04, 2026 at 06:31:46PM +0100, peter.fang@intel.com wrote:
>On Fri, Dec 04, 2026 at 11:00:51AM +0100, Jiri Pirko wrote:
>> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>> 
>> [..]
>> 
>> >>> >The comment should be improved to define what consitutes a 'format'. I
>> >>> >was advocating that the format should define enough to check the
>> >>> >signature and the challenge universally.
>> >>> >
>> >>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
>> >>> >
>> >>> >Poking at the IETF RFCs with AI a bit I think it should be described
>> >>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
>> >>> >challenge and uses the CWT packaging which defines how the signature
>> >>> >is placed.
>> >>> >
>> >>> >I think ARM uses this format too, IDK what AMD uses.
>> >>> >
>> >>> >The EAT itself should have information inside that describes the
>> >>> >"tdx-quote-1.0" idea, so we don't need it externally.
>> >>> 
>> >>> Perhaps we need 2 attributes, "evidence-packaging" and
>> >>> "evidence-format"? This is a bit unclear to me to be honest.
>> >>
>> >>I think for now we can just have the packaging, the "CWT EAT". It is
>> >>supposed to be self describing so userspace should be able to
>> >>understand what it is after looking inside it.
>> >
>> >Okay.
>> 
>> Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
>> find this anywhere. Could someone from Intel jump in and point me to
>> where this is claimed? Peter?
>
>Hi Jiri,
>
>The public documentation is not out yet. Intel should publish something
>in the near future. The DICE-based quotes will be in the CWT EAT format,
>but I think the exact details are still in the works.

Okay, thanks for confirmation. I will make this a generic cwt-eat format
then.


>
>Thanks,
>Peter
>
>> 
