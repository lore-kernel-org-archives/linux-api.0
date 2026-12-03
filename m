Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291753;
	b=1VNOeGS4caCV7obn/ec3//oLdz91lilDuNz42YZfAhhQwmwNtbiOZcogxhRqYqHwbqGJ
	 +rVunWproNUpBzkfZLEbRzRjnlpRh3Sq41VFAMtEwP6JCoOmAqvb2NBGltFn6y5ov/PdX
	 m30a9Z+MXXM+5dCFJ6Kh7eufokR6X7+W9DTYxM2ymOIT+HT5dejE/qlY+19+mVxz5dMfb
	 uuoFyX7GxOKMgzGjHJ3JeBkiefM0ejVHxjDAtBemSw94I7G9Bk1e9ifAs3UpSdv4B90Qg
	 aRBKlL1WM6JsKImyQw00FxO846DFj2kotT09TpuqVdwawh9P7jSZwz26nMKGOekYh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
	b=QXS1EzpvYo/WFwWKY3kHDe0Vw5RRj+TVWwRGxAy1MxpJyb3+/ef4OQzNP+ejPqtSIBAt
	 BZIBvs/mPpzDJbOmJ9j26kQoxXR1JJLiH/4kV1xIx3ykbVVw84xezcuPYBrOFTCRajMMf
	 JpHJLwOqnHQJAlZLXahQgH1hixr8fQIQge0YgmccqeC6Ykvb6XZVaOfRwRjxSl8r5JUAQ
	 k2SCRQQs6r43Y/Ena8NfTfdWelDX8z9Mzb2jvdQIFdOz/36YG4bupXKO8wJFycZiz2txm
	 YYcwjGXj++uhfh6T6cgzkHFR7jp4srCYH4sD0e8u9tce+HZ9YKZKfShWrA+zNOj46sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ouHog2lb;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955FE606A32C
	for <linux-api@vger.kernel.org>; Thu,  3 Dec 2026 09:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955FE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ouHog2lb
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so7760241f8f.0
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 01:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796291751; x=1796896551; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
        b=ouHog2lbXJYRXIcUv2prirNWkJMLYN7T/Ydb67cq/6YQndAr1pQMZ0zCrwC9zZm1x+
         YW7w6t6TikOvkkUtR8SSVVLvK35tadKSVnx5ck6p+EKRFcto25Q70YmYcIOW/xaQpcI0
         hLHI+pcObpn+U9IsCZSp8NoG6k+wLvWIw+0UhRcRfKOs6rujb4uH8CHWGGgMBO4P/b93
         x1hzc0K5ZAm7CJlH8VtQTK9FOeN/LPBz2jez7FUt2vvRpQ4xjajg171SlH1QO0dPpe/S
         5F0pD+raa1frlTT28qQXseSZ7yc+zmlW+4Ief8gPTGmhKE6+fnSoqS9M4DwWuvouR3PB
         5HOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291751; x=1796896551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
        b=jPrnQ2xPCXSGGDhByp421t4QmaBVSEa5vpe7kOTTVlqtdLNTeS0m74t7l5KgwKcQKS
         XsbKcvvllGU54qvp5JQfvTecIBq5IJZ2Uxw7htIw3W8bv0X7Z/HFDaxL9BQdmXeNjbuy
         l2fNRw0ehGFp3TFTSXoVvExNiQ31CTU/Lp3hCVtYWaurG00q9jkjJnxfOo5VxxDYAgDD
         /4R743fMcogT3amvdNqYsWe+vYpdRAmXdzOXOmcDOIvnV3FTeoHoeZAkDgdeRMcEqagK
         7too7egWBXTu0mZB7FWgWH000Q3F++LOVcJsISwDZ4UiYhCuaDP/a9/XUt/44YIlOy4m
         BN9A==
X-Forwarded-Encrypted: i=1; AL+hErERsFW3BwIu+0DcxYje65f4vmh+qOhwZM5yQOJbyXDmrVkwEVNuLdj0zWLqb597YI5Yt0knivpDhsI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ipJ1fFCRUCed7Fv/srNYHxQnKwzbHzVs4DXtOO6GSdSpdYg9x
	uSZgvEXPjl1hkjFo/Xh2nlEOtidHR0FaFzPXmPMzT38sGSUAt7l8V4mcR2DLGe87ROM=
X-Gm-Gg: AZFdTZfENpC8aTxIH8RyZbPG20yqE7dlQT1O2EBAlD4mK+IAeMUsich7g5aNpCpspbA
	uR+CQkYBRS/czStUQ19m5rqSKzEKbrAJMdTivpvIfojPEQzeGmQ7EEliQATYtt7R+B2iFfCBAvT
	avn5WlyyDVFkvQg25cGCuVIyam/6ed9PTQ/GWJm3iRjKxbScVt2jyjEjWQmUUz5DwnBGaz8J9d3
	91vAcDSPq3/hfj6baLmxVKFIeixCoqELDRrGvISQwiqkQGePdUfOcPkN7EV6g8x9PAVOgQPiIDX
	Eiy8cBfndbXi3uOKv7RhdaznX0H+MmjQXZ2xk6G7pRNFxjtO9DEkZhLqL7OZ+tPvCCCl78SZZrd
	jSqpmqrPqxKV2ntfLj3LjMjDEL9Cehd4ja30KcGqYTYeDmWZEpHwziKrghHo+qycAR2yQyA+7dH
	Xq+Tp5oCcsbg6owEIprdOnRhLn9Y4RW9Ir94bUuP+PO6NTkVjR00dF9hUS73x9laug6LSiQg/0m
	7AVkq9GmFCJ6We+CkdFCSigPru4tMYXRpgnllNqt7p977nyjvCLPIVDWRG+7vbnJLeR96f6twYi
	wHQLQMz/VVlUcFY/6V5mi/BIsHHjim8y4x412CU=
X-Received: by 2002:a05:6000:220a:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4abb4b84c8amr81099475f8f.41.1796291750816;
        Thu, 03 Dec 2026 01:55:50 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm84856908f8f.58.2026.12.03.01.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:55:50 -0800 (PST)
Date: Thu, 3 Dec 2026 10:55:46 +0100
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
Message-ID: <axE8PdRhtkdYjn4B@FV6GYCPJ69>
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

Wed, Dec 02, 2026 at 09:11:30PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>
>I feel like this should have some more syntax around it, this is not
>introducing a new record, but it is hooking an extension point set
>somewhere else. Without knowing about that there is no way to
>understand what is happening just from this text.
>
>Maybe it should be in an 'extensions' section for more clarity?
>
>I'm also wondering about the symbol namespaces, how does that work?
>
>Like this is in the tdx yaml, so how does it know to look in the
>attestation yaml for this? Are the names system wide global or just
>global to all inheriting yamls?
>
>It seems like this could be regreful down the road, maybe names should
>be fully qualified for extensions:
>
>extensions:
>   attestation.device-info:
>        mrconfigid: binary(48)
>
>?

Yeah, I was thinking about marking the "extension" somehow as well. I
just didn't find any need other than making it obvious to the reader,
which may be enough reason at the end :)
Will think about that.
