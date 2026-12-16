Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455749;
	b=dHgcbTlJA7i8GrfGwzx3suTyF0RSy91pMYQfzBUfdWDWzrnyF+BxHcnuegZNTbclOtEW
	 wqMSXEF0Zz8cC7YQAQLUH5++HDZ2hqBu9ALFT+EoY7PhYCHwNIkqmHBBmbHJs4wU777ec
	 zGbG5gxA6j+LmjVr23Kd1GalUfGUQNcJm7HSpk73jfhF/g2a22h5lj7Ez7FuXde6aCH+2
	 WoEGng8J7nvVf6EI3R1ryyxl6+gUPh98VtdAnQ/sV1G49nXLt5BarKMViNdi8oeXMyQvK
	 lCPTCQeQBRBkIo5y7RnFaC549dEv5EvAKEnDiAaiNnp9i3WGnwoWAVeCbc2tWgSxAKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455749;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mUtluX9v5hIvsPcUQCISdmmJDDcT7CeECoTr3qV6fts=;
	b=B7/EjVYqo8ET0AWqE0DZ+klIDcUOHuKkAE5pbWiDfPXmBKRpYa4QpE80Y/02smyFmJOI
	 L7Dae36n6Vtnehh+XgMqfTihf1YnJ/vo2iSmyVDMFUZu4drESFkZN6PSlxeerYJ6a1UtO
	 ej5/pYK/k+Z9AgfawCmtQuWtB2FlooNae2Np1N+X8Pmj/suYbseeFeWi+fpVeLRH9f1Tw
	 XgTsvfmu5hz3ej8IOKoQKR+/sc2fEZ6uMFRF0KkzfgHCpPGRNGbt8MxOWfDNO0J7NUbuf
	 v+LnagP/Upyf3vxYBiUx7Qq5nHONQgJklGFZAXZT/tXbMgYrb9BsgeYSX0XFPaqY7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUnVLMC5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4015C606A326;
	Wed, 16 Dec 2026 21:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUnVLMC5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5791F00936;
	Wed, 16 Dec 2026 21:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455748;
	bh=mUtluX9v5hIvsPcUQCISdmmJDDcT7CeECoTr3qV6fts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DUnVLMC51NGACu50ltleKQAHL/qpGR/8ArUSXIqpmKflLbSG9a5RRrc777xp3Wcl9
	 B5FG5irYDdTpPfLrVu+yA5yB/00F4NPuzhVlhECxhgJzFCuzecAUy1k59TL+9nGB7A
	 JLIcEQImn+fbdJFC0UZ4dp08e0mpNuvwXOEiG3pCj//F7OUN+HW23TCfHFUfVzDmdz
	 Bx2EGlDJgSmd9A7L9vG/bHEPxA1CL6cgUq5sKZJdy6nAUcam0JKIWinLPV/dLfFn1C
	 VxeGmqhDGMJtpzmBeOkyuGlbTe+Izf84R7OYvWKEj2if51c2IySPiIn7wXB88fUxHX
	 MkGnRC4pAZqHg==
Date: Wed, 16 Dec 2026 13:15:46 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: hang.suan.wang@altera.com
Cc: Dinh Nguyen <dinguyen@kernel.org>, linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sean Rhodes <sean@starlabs.systems>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Steven Price <steven.price@arm.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	linux-doc@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>,
	Olivia Mackall <olivia@selenic.com>, linux-crypto@vger.kernel.org,
	linux-api@vger.kernel.org,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	tze.yee.ng@altera.com, chee.nouk.phoon@altera.com,
	genevieve.chan@altera.com, adrian.ho.yin.ng@altera.com
Subject: Re: [PATCH v4 0/2] firmware: socfpga-fcs: add FCS random number
 ioctl.
Message-ID: <20261216211546.GB11875@quark>
References: <20261216083254.417890-1-hang.suan.wang@altera.com>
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
In-Reply-To: <20261216083254.417890-1-hang.suan.wang@altera.com>

On Wed, Dec 16, 2026 at 12:32:52AM -0800, hang.suan.wang@altera.com wrote:
> From: Hang Suan Wang <hang.suan.wang@altera.com>
> 
> In v3 of this series, the RNG was a hw_random driver ("Add FCS Random
> Number Generator (RNG) driver"). Following the v3 review, v4 drops that
> driver and exposes the random number service as an ioctl on
> /dev/socfpga-fcs instead. The SDM RNG works only while a crypto session
> is open, and that session belongs to the file that opened it, which
> does not fit the hw_random subsystem.
> 
> The SDM is the hardware security controller in Altera SoCFPGA devices. Host
> software reaches it through the existing stratix10-svc mailbox, which uses
> Arm Trusted Firmware SIP SMC calls.
> 
> The Agilex FPGA series generator is an SP 800-90A compliant DRNG hardware
> block in the SDM, in particular, Agilex 7 is SP 800-90A compliant DRBG
> generation flow and is seeded with the TRNG hardware block.
> 
> FCS_IOC_RANDOM runs on that session, next to FCS_IOC_SDOS. The same file
> must have opened it with FCS_IOC_OPEN_SESSION: the call fails with
> ENOTCONN if no session is open and EPERM if another file owns it. The
> open and close session ioctls were added in the previous series:
> https://lore.kernel.org/all/179492434088.3111216.6016447945055810112.b4-ty@kernel.org/
> 
> The ATF accepts only a non-zero, 4-byte-aligned length, from 4 bytes up
> to 4080 bytes per request. The SDM writes a 12-byte header in front of
> the random data, inside that length. The kernel checks it and returns
> only the bytes after it.

This is missing any mention of a use case.

Linux userspace uses getrandom(), /dev/urandom, /dev/random, etc.

Userspace is unlikely to be updated to use a vendor ioctl
FCS_IOC_RANDOM.  It doesn't make sense for userspace to pull bytes from
a closed-source firmware RNG using a vendor-specific ioctl instead of
just pulling bytes from Linux's RNG using the standard APIs.

If you cannot find a way to correctly implement hwrng which would make
this act as an entropy source to Linux's RNG (without circularly
depending on Linux's RNG as your current code does!), then it seems
quite unlikely that there is a use case for this.

- Eric
