Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924036;
	b=c2SPpP3jVvWnmKTzPWKqtHxhrq+8T4j9A0TpFX1Qc6VgQ/XrCT/sqnNfNJMHUPk+YBwQ
	 HAxg7Y4GeW3S5ZEfyK1cUHDNd8P4lmRjJBuFShDnAZCurFuT8+lKbqS/chC5gB/ByxpS5
	 DR4kj91eUCePpeSuPUCAhznAU7ZVPiVnx4KO85RrDgFOzpYO8G9PS/pJdZ4OfQAFvyjhS
	 njO6IbaMH8OdJxjeRIbs+L5pY562eaOsFL+VwCY7YS50wBkVRYVqFF1DlUFyB7w37l5LD
	 GIaMKiVGFygG9cZ0vU1r7tyGVh5V5tYJPVE12XO+B8wCgIZRpjSanYxRHnqXNAfLHSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
	b=b9xL3ZsqtJ3ktzZF6UTNdaUCMKuqo37CHd7yUBbyUVy5LoInl1KKNz6va7DiTeeoCHO/
	 aRtZc9DoqegH0uKLLvHzEEiJq3bsMMH74X0VBmykm1EXyREh2hYu1uuJ+pCnUObAsXfjv
	 Pyo2US8F5L2Cy/1wmNsaMPFbh6OUA1Bart17+AP+aBXmr115C1z6cOWhPUMhFJDNqsl8c
	 /zmQc71+G14lU9JXixA0ZYpEI7T5nm7eY3rMFAoS0yIq+WidSrC3nBDAFQsU/oBgroztt
	 Nw28MY86SLEavBuJ8hBz+11PMVLZiytfT8bBHH9iJytraaRBRrfG/u8RQKcEws3LNKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y985qc9Q;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9873606A33C
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 03:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9873606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y985qc9Q
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c336eab8so6027732eec.0
        for <linux-api@vger.kernel.org>; Sat, 28 Nov 2026 19:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1795924035; x=1796528835; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=Y985qc9QTsi8XQicxRoAvwDdcVKtLkvwPYn4bwnvAMrsQmGdzWP9mJPn8gaVedqOSs
         PquTBFP5XiZcx86C27/EeOvy7yW8PQ52IKi63EHQoXbeuzok26hmkuNrk5sUsNzIVgff
         65y0jkYqvBh6TO5KY7Tv2ANCvYUmMs2+rELYGBH/klsN6yv5nY4318CTs+1k0SZCfWVX
         VXd61LhxgVB8GgzLdfdkIj8JqcovwHW2YFrEhdjy4Bx+IYyp8I3mvSLULsxlyHbHxfqU
         4Nq3egg4glmJZMkQ3KZpTsUYOQVuKgGF5f/jXLTHJh97C4S285npHVPeRqyET/1wpHZu
         z4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924035; x=1796528835;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=Ety/MeRXsoINtM2B20U/yI6CVDifp27mzksV39uUnWibn1/NL1042P7nK/CzJ1HJz9
         kw/qNA67abxGjw9edD6fmrQeQDyRLhwXvLD+9wKvaLk4Gi/azfmsfWwIzkXNsWkfZB78
         Jr0h/giTByg2/alvqya2+Dbnt7lA2GNoUMjUg2Cjvp9n5BFOg/2g7fxIyRBM0/OYHkXo
         xIxTsMzNJrW4GHy7+OxU/sQvafFOhF9lJeBvKBBTMPXodOkubJ4tks+YnEccgAcNAvkU
         1s47N1Kt5ydg+MmpsdNcms5GETX103EMvy2TXUK+AJ4As3h/qmLw/lrgAc5aTmM/FsBM
         KE7A==
X-Forwarded-Encrypted: i=1; AL+hErEZN938Eca9vqlsQhh7vvy4RZ84x4O1Vxr3iNFKkNbBbgYG0d9UC20lZmQd1i6boR1gjkBDPY8ncRA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8UHa+EkAv2Igte8JLCofSkbCqeLex7oZ0FeHTL5bHat7BDfQM
	fqnxZfkUlhlP9R8qsCxtukeEj3eIGFn823YKjomzErXE3/NsDmIhDYCMk2Vd7u/UIg==
X-Gm-Gg: AZFdTZdKzARv9d4ggYWnXRCeF5jhdaP2N1BZt5M2gqTuvPdYFizRLoa/Qa+TB6qemhm
	jPhlaxqhz5V0UDDt2mudB4jg3aHaXKGfj2X6vmhQ5Ss8rpz/OWLQtx8sjFCmTwhf5tHZU05N2zA
	cYa/r+RQx6WFwIG6tlUZtprX6l5SdF37WMexVo7/KrixYvlQ5iuwiAVH3znObhAb/awvJYFu9kF
	bCKmf3VAcE5fY+fcXEon5jnsaaATDdHra+rt+1XLPqzWdzHII4z0Bf5IWcrHW+jOSRRIyHwJnYy
	dtW8l5Q+OdPDy0T0rFJxVdDQPkdIkVUewOUveHiYufFDAim6L19aWR307P32v/P0wQSnZ9oiI4m
	XC1ZOuN7WJh5hwe78Bx3f1hwUDHBwRIW7rnADJUrzEOH1QzvPbc48NZ4S/1BXsjihkImSstmUvD
	3mVLxY6Ps5EPCVS4vdJ+CeKMu9U/rfGqgjTXL4ZuLNpVIYUQcrzgiEuFkp6i/Exm2JO1fRJqCwS
	V9fS8mYzrWhJDffvQobMl36ab+L3/KFYPlz96lLjEAsCBTT5UU7LZZA/dHz6n5N286KVYWDZsvv
	KYKohSHYLM4+jWNOS/lnMPY6UYUmmFVlsU3cmeDH2ntRyHU=
X-Received: by 2002:a05:7300:1911:b0:386:ea18:7868 with SMTP id 5a478bee46e88-386ea187930mr10680511eec.2.1795924034991;
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm91276018eec.6.2026.11.28.19.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v12] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
Date: Sat, 28 Nov 2026 19:47:02 -0800
Message-Id: <6D1D35CB-7F92-4C56-A691-3D2F67B2597F@amacapital.net>
References: <20261127183351.952174-1-shaopei_1012@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>,
 exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Matthew Wilcox <willy@infradead.org>
In-Reply-To: <20261127183351.952174-1-shaopei_1012@163.com>
To: Shaopei Zhu <shaopei_1012@163.com>
X-Mailer: iPhone Mail (24A446)



> On Nov 27, 2026, at 10:35=E2=80=AFAM, Shaopei Zhu <shaopei_1012@163.com> w=
rote:
>=20

>=20
> exFAT has a single size and valid_size per file, so clusters can only
> be appended at a cluster boundary of a fully initialized file.  The
> destination is therefore first zero-filled up to the end of its last
> cluster with exfat_extend_valid_size(), leaving a zero-filled gap
> between the original and the appended data when its size is not
> cluster aligned.  This keeps stale on-disk data out of the file and is
> documented in the uapi header. =20

This is weird behavior from an otherwise fairly reasonable API. How about re=
jecting a request that would require inserting zeros into the middle of the r=
esulting file instead of automatically inserting zeros?

=E2=80=94Andy=
