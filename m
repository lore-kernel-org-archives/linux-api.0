Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660110;
	b=Y391ZDezxTXADoYkDFc17FgCluvK6XgBvn+l+GtoL686KiiGlk3Wd9RJ3HyG98muf9X/
	 Nzf63mN+r3aRfRt97WDNHK7RUqgbWv4HVw3vaznACmhLjsI18BeEwKCP3EyzPsibQn1NB
	 cDYCRQDp41y4/TE12CFH/o/yLibkXJQCPv3YjALNt9YUbRQCQqUvsAVIpZGNVxtAtKilb
	 1zZ8BGQYLXFqInETUF19Z7YZv0VzpQSXrnsILJvMefN6ZvVoD2npbP+rvH6bNYp3vLE0N
	 3F+fpPdadtkgpT/ouznTepXBff5QN2EPV4TvCCsSSCv/KemCazjB5h7EvXFWjlh/7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
	b=hbqNuFm59N6cquB4juO2BTmC0R9zC+9rP9pPqJvz40aOgHpMafGKXf6e5EOtFp1W8gL0
	 cBJMQlle+eeoEqgCX8wSx7kt0JwCGJDjeUOW5clWFI9QL9tI/Yq2Fxfrp/yLxkafLv0Wv
	 lB1YmptBW58pmOpn78yUhmIeNgre05Xqeoc5+gYH30QJGCBh26BpulPkvEDtyBMVc13XM
	 gQr2QXAwRIhbOBxZckorM/HmMeDLy/9AJpr22eTgw4tQYAJRvCPRRLF0Z/3EtyvJ1GD5Z
	 24xHdeFakUJUfNQKqrEddahK4Bi6NDXoMDHrTq1IWryruIL83wVVK+7HSxzPx1OcRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BgP3+oP0;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DF1606A680
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 16:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0DF1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BgP3+oP0
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92110499585so32966726d6.0
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 08:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660109; x=1797264909; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=BgP3+oP0GENjUqjqaTKc+skJI0UCg09bF5KXkKD6f+W2vjLklNYX8uNyVnWGz4gbgm
         aL8b3qMMD36eGqe+ycz8y2YORra/B9nu+cMplJtQdTvaZSFjKpc/3PCrqxRaWOcPlF6v
         5airbn5GjGnaKb/jAd7yyz/vTl2UXWATGWY1iRukwimTXeT0EODyGyi5Ze03vk9KQ2p+
         abbkYhw9zOiqdc6JSSuOI7YBWBJJ6iamhd2DrOaSd0xlFTOLp7KKqeeZEV+zYv5kEJ5N
         Px0clS+TBKOhPuWB0XYsM6TaNGlZ62ZOG8CnKAtuhYINKa5FGp0J+LkYIC5RZez71voy
         mTUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660109; x=1797264909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=q4C1IyqrDtMu410EyhzwlDerfZH2nBVnpeJ81y2n4RIgRFiJC+FcTx4EUNFoHU2bm4
         IcjA2Y8A0lnMH3/aawwEsyeYA0kznwgGEJMJqZTWDVRkhkRIw7g9uSZpFtpNhUBmeu1O
         HR+zutrBJ60hKnCmYpW7r9/t9JT6sSqEqkSZ/YGdWaGBRrElgOl9qbsO9ZL/dOhnif7T
         M8QFxeaHg1BfxgeYHs6/0GxtVaJXRW4lqnMHkeBjqkCGCXRIMOl5morbbWYfsVxAUYjg
         eqCiq5w389QOY9hkmpqqwiH4UJR37iSNScbaG/W0UWsYFcqwhz058wkfFFY9P+jLla9i
         bzAw==
X-Forwarded-Encrypted: i=1; AL+hErEMn0GRP587NmsgL6LKcn8bqwmRYTH0D5+oqrVs7JztGsJJYh1QmM3sWqUm6WSoXRlXXB0MvVcoQEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7zIqvOaPRODSobo0NW2df2Yxk2eL6s15thbBWUOj7KDG50jpI
	U2SirZDn5aacXhNSxGlv6NNWVYDS8Gbq+nLlkWMywGLlNCXn2WwEOEe3IbsvUqejQN4=
X-Gm-Gg: AZFdTZf3sfkPYlSedEe0q2wrQC2B8747fGi1LLd4wGwF8cX4/0KmqVduhJQvA5OdnO6
	ok3Uk88sBqgID9VejSkZQ6Eh2cc7zSRe0iTZiR+m/2N8iqtnswsFdBRXSNLySmpCi2TlwrdKOIx
	2E+iglgbDp27CeHdvargqu14kFYu51WgNVJ33/A75oGsmn/lfqyUp1mvaGl0dvcPgJkHi4RPqI6
	iU6i72YSGyx2Q+8JDxG/mZB/s6PxY6DeugDtMl0yiIdXqP0px9TqanhL4xnIaWpCMZfjtXnDL2y
	GYAyS9CDCeHKXF0nNYi4LT4gHHqqCfbibVimlDWXaxrq/6W//D2W8YEAo1I4mAs9fwNXUX1gtW2
	2gvbJc8Ll0RXxgDY0lcLDoPUjxNS3b5gnC6/iEKC3x7U14nfyUwp+7ObUYtDi0ckU9gPqgyd93p
	/4L/PYFLdPyFUvdlhatoWOFwovsgithbB109z1RdC4D9Eezi7iaOsUml+ICa+2Z4nYggl7Yoobu
	BZTtyOBQgsLm3NNMDnqW20vc3dHy3M4h/cqUiIxrRCQX9BmpjgJBI9aC4HMQgyFzzUQ1KMHB8Xp
	WDMrRrRc/JpGHSMHoY60Uxg=
X-Received: by 2002:ad4:5c4d:0:b0:921:de4a:f696 with SMTP id 6a1803df08f44-921e244f227mr169254056d6.10.1796660108438;
        Mon, 07 Dec 2026 08:15:08 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm91707636d6.38.2026.12.07.08.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:15:07 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabMp-00000000M7u-1ILk;
	Mon, 07 Dec 2026 12:15:07 -0400
Date: Mon, 7 Dec 2026 12:15:07 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev,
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
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261207161507.GP1074888@ziepe.ca>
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

I'm not sure this is fully best, tcg-event-log is a data format

but ccel/acpi/dtrm are who created the log, and userspace does need to
know that, I think.

Maybe tcg-event-logs is a new class and the format is the ccel ?

Jason
