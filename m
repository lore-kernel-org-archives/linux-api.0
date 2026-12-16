Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379273;
	b=AbpyYhIvQhD5MuqGAz6TkN4s4BL7EBOlcm+WMSeaxk8y0ac3GRkEmAOj82Q9s1vhGfM7
	 t1QwLudMOWKdg1s+0iAAna1QPlewIVva2rJ53nEUdPBpXZPs0xyQ85QE1oHlKD0s0lu/W
	 spwRhwmN7c+MBZklgcGD1okYT1eSaE80BrAKQdgBuEK1VTTsXSBXna8ObhKJHBCvljVgi
	 1SZ3F6Ym76seWImza0qazoJx4SEKJ1UnkXfR0r67gR6k+ml+OgbxuebIFnEUcVI4CAdH3
	 iJNwSPnd9MnYoQ8KCCwiVa3f8kVCT5eIfSzeQ380mpZF8wq6EPJDUkWM5W3sF74Znxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VJ0uJG7u+sCae3y9pahZDcvwtVxgYT1N9s1sEX1Cz1o=;
	b=rBSRdQFnbdZCvZ4ZR2SbltW2WhiAo2Kn8+1ex7qoGzNpHDVIQxRtebthMae4dy0JAPm5
	 /1AqTcmMiUAKfuqnnQFmDqkCWZOf5ZQAgmjAveEp5ApSczaVvJLDlUvB4q3NntFkWTrSs
	 GXgrsm7RDgg3+W6qsvA8Db2sCDJbmeJct0B3+yQfl+8mbqiLjK76TUzqsmtEHf3Ykxjdi
	 aorgQwFbrVPfyfYYxjJON2hcW5dmWDnwBd5Fwv2CcreicZd10/uQxjhe2z27RXqWrr6ry
	 7W5msMsAXk0FGIcHUcsEFreKm10MsqF4qHNR7x+20OoVKCceXR0WFxMzmwafBQ01tYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2y4xO4L;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9FB606A31D
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 00:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2y4xO4L
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387609bc451so1636614eec.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 16:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379272; x=1797984072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJ0uJG7u+sCae3y9pahZDcvwtVxgYT1N9s1sEX1Cz1o=;
        b=v2y4xO4LNcKD1w/0bmx6elYejg0WYMiao2ifC+FkeYRTFsSVOgTfctoQJ31djWEEsl
         b72ohxysuv3Sa1B7bLTFx42SmGT4xkGsWurgrRd7H3cSThu/LCJdsSSFg/iaxV5PT05J
         bVUbDojFjQml9EjzRHmQRYQl0FX2Svjhqus+Tobb5+KPfDsSmNuRclKz5DoEUeADDNzX
         AFrqOaT4z+jhazliqd7JeUPBZcnnObRfQkQTr/Ne4JdHLhE0JS7xAp3D3bwbuIbE4E7/
         nheemacDea5iIMG0NLPSp98gIXN9S/IribF0PPzSdBYd4AkJnBJIMAFaWFKtSS+bmUQD
         QkYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379272; x=1797984072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJ0uJG7u+sCae3y9pahZDcvwtVxgYT1N9s1sEX1Cz1o=;
        b=KSOCfSOmefoAoiydr+bxxEdCIZhR4LF/6h4PVeDLdg9Ic/A07SGMN4h8ZKa0yqqn8g
         U2WlsPK69Kt8iaVe1rs+CsQO58CUeRNrcie1anepCXFPFJpqPIWrBptpTqpf+8Lw+p5Q
         U2xcWWtGR2rE2XQ6XYDikNXfCcMuG33b4xbhLMJJBQj20JxdF9HNkcM7fGrn8jz7YaUn
         bA0Y2DHHMJExg6bzA8qvHGYCaCoOxk25xqhW73SNdLxEJGJcGvTfF3wepFYwcEjMXANW
         ikrKM3ADvf8QkZcmWv91qTCJtx4yMS0Qiuj2DupUgXF64PzO15iqFY+N1IFBkkC/NCRE
         db3g==
X-Forwarded-Encrypted: i=1; AL+hErFjCdgWmTAQvBX8y4TMuVjTeUjqfEIve38b5jVJSX+oLFEwXOlpUgCGIa5W8ZZktXrwyyz98wM7liM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE74q/ye9JSuG4dc9PX/fVuhS61KtFrEf6uP+sC1mq/1KPvJAB8
	24dmK82AZzPIWT2RdBtWWsRyblCFdWAGmvoyP/15I0hLoVZFrYmuFwDI
X-Gm-Gg: AZFdTZcLUDOsgaBzpo0ZWuO0T6ByOCkkLV2+eqf7YrsReeCxXZIiGNJOC341mh38Qnx
	uPcEWTc/m/5yGG2zjQXJweCW7JOS0R2o2U/+qxIrWPqZkdKYR/0ZaKmDCd7NtbnNRiLgSfS2I15
	5L8S3EFYMUy977lGY0Fm+TrWz8/urIfRJ36E+TmghpKWvxxgIFb2n0QGP+pCrcdidTWNR9VPldl
	ndNbuhoZ7ec/OsCwdBd+WSjkhq7NyrfF9BldZ29UWtHd4tyFGJimdIEO2DFTwRYI50AHIQh1g0+
	SMxeo1m9B+K+V/enCGmaWo5FdzJNfPnAO+BBnQvJTlFBORVpmpgPEn2BNs3T5uHj8W8qrooqUkk
	sG6qMNcWw/mn4CSNXCy5/FXXCW4MCNrf+dSGE/ADfPhbx01RZfI1S6dFlqyvYV9kY0OueA9F0g6
	MA14t7y2nrN7OmAA7kpBqlHA+e7FVubc9870tYuGo6f6nNv6Fdt6qJFHTkS+y5SDERO9o5NKWcN
	LacRCKqxCaK6yS3XihsV1ydZ/kWgvxGM+aDOp8tLBKgrVbz7IEBI1jpCIekHkZPqqDMZfTqxKF/
	vcCFF1BllIszxJ3aWsFgoxBKRzijpXMbdzhdE0PV0GtvsNUAFd5gusiJWfjDyR9VNqy62TiiEga
	AU+JyM/miq7ULQ0Qw2/q8zWK7rX/uKeQUkS5H/+tUUhueos3eCX/5l6T3KV2f/ntxsJGyJKGcxh
	pmfdG2FW1KX25+7H5EogcVh1Oj1o2i3wf4GZDLWk2S7QCdZkIE/WmyUagG4lsBQgkdbGG0K6650
	TRdFNCn1JUfaL5RZn+714UcS4ovvDV9meHUmSTrHwpcksjx2W3xVL6M9hC+v4Ii49VvYOfwX6OO
	xzF/J1kZGO9zUuf2WlwCYOCUeEPSuA==
X-Received: by 2002:a05:693c:2291:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a5792fa11mr255387eec.16.1797379271661;
        Tue, 15 Dec 2026 16:01:11 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm7540397eec.20.2026.12.15.16.01.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:01:10 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	linux-api@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: Re: [RFC PATCH 0/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 16:01:08 -0800
Message-ID: <20261216000108.77473-1-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <abc43736-7d14-4f9f-8463-e388ff4a5aba@kernel.dk>
References: <20261127212001.18516-4-miolini@gmail.com> <abc43736-7d14-4f9f-8463-e388ff4a5aba@kernel.dk>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Since 1/2 now has a clockid per wait, could a relative wait simply
> use CLOCK_MONOTONIC when the ring clock is CLOCK_TAI, the way
> hrtimers move relative CLOCK_REALTIME timers to CLOCK_MONOTONIC? An
> absolute TAI wait combined with min_wait would still have its
> min_wait part on the TAI base.

Yes, falling back to CLOCK_MONOTONIC for relative waits when the ring
clock is CLOCK_TAI avoids wall-clock step sensitivity while keeping
IORING_ENTER_ABS_TIMER waits (and their min_wait) on CLOCK_TAI.

Sent v2 with that change in 2/2 and the Fixes: tag in 1/2.

Thanks,
Artem
