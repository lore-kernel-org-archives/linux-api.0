Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388466;
	b=XAI801HK2cwi7LWw15n7yHXRQpOQyYLV3riaU+MOip3D3GmNy4VFrGjffDn6u91ms3xo
	 OTieKm55enuNWC5O8KZSfV1JDSKKNz19O0f5m8qPrP2ZLgj4gGuUBliBQl6v0kfyyifyq
	 EmOGzMqJLALwYabaBlDYnh4442FhFKB1GL/vIXluqin/7GLeaeyaMYZmKU46cRtY6kUnW
	 CWt8cjeVOxZpIudcBsqE1Eqqm22tHKVMpbjQOjzkboiO2unJbO3Ctcu23ONoEoWpmM+7P
	 hASAPSUZcjmmgUBVWTloOWhvP4KPHOmWxjYWa8OfMO4RbPSmfOkumhtCKIIshhsmf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dgbq7Ur94l1vCqRhZvbECz0HL/ToVl6iWaowfNnnRvM=;
	b=Yt1lSRlkveNcxqgtQhGCRhoGz0wYKEZ9t10zmQG8Z9odV586/H6ERz/fuYkBsWoGj3za
	 sHsRHFObYBW60ZYqBJIQbGp6RiBNFUHBBYB8J3YnSrYwHd3CsiCO8n2v6GO47btgrWBWR
	 dWyPYG61rN2+VnKW3j8nMkWIf7fw3VYEYt0Dd3PYGGCUqLM7EoxgRLy5MgHZ6yKA1OKnP
	 W2iOSqxu9BsoHcKzC4rHVh9YJyJvXxBMHnw38vNVNlvBXqeInDvu0kfAm0bUXx3LwKWo0
	 Bppyplp2oLw5t2I6je5wrqLvpoXevICjT9mr1/7te4g7bldSRMaR1myek/fDOSLkqSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNG4VQ63;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C632E606A6A0
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 02:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C632E606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNG4VQ63
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5cd9b3131so611716c88.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 18:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388465; x=1797993265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgbq7Ur94l1vCqRhZvbECz0HL/ToVl6iWaowfNnnRvM=;
        b=yNG4VQ63s4bQ3Uv/6XUB/z8ycMsLIO0IGejV1YjGLCH83NYZPm7W1MJr3BxgqMGheI
         7aneTtSHr0EMsb846YC5u7HLSwwSI9FcUDXYRmljIHvXVziihyanPga4LxdneJ6sH7H7
         EfWHPrsMJ8Bh6LUsA21+Z2SPEHafrGJlP6tDssatc7Way7hnOXwrkCZ5AHmgzuVjBWfm
         UNzo6mx1G0axMSxc1WlIP+2cJB2ro+xPrzljxTXeTDw+WI7hXuvOYQePZRO5xV2Ct79R
         F6uP6yp/+OzIu+GSUFzG+E07s7ibR6mTO1IbHKmwSrTS18c614KbKBX0EsLTiTQjl07g
         RFHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388465; x=1797993265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dgbq7Ur94l1vCqRhZvbECz0HL/ToVl6iWaowfNnnRvM=;
        b=UlEvKwNg+J+Jq3EonrXeEcP6lTtgabQZw31Dco+g/2yHuHrMYpKjfr1FrwD5kDhQw8
         JiSE8dMg4fR18Ys49fioG9LMd/CDiUxT07Y2Q1fS1yje2xz51MlMoEBEx7ONJUD0cFRy
         5pvmDyqwt/ef09yWPSneSb2+RrJ8hbl9o2FtSoOgz24lmFiNyLeTnl55r8UZKR4xEYC1
         B3CJu3pLSpi/W1T5/JTwJlSCKxPK4dd2muXVZzqtRTX/N9Rm4FNMZOLE5/2ClSgacazS
         I4H4QpA0ztwK2YLcJTMV1621F2R3edpujTV1jTN1EixPAT5ow6t1UKhlezQHUBOdpgnJ
         fapg==
X-Forwarded-Encrypted: i=1; AL+hErEZ182l9kU5P0uTyPiylaUySup2d0g6LxC75u8g9Ic8h3O79iYDLIFj7h0GXgId0bE3LccurAjIYKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE28qfFFPSg1F6WdY24Il3hONaw9eSSyWo/ZwFg6IHfsKBMcavx
	QJISdQxD1BLIW0pNuoWh4ffMV5COfiypVUWup/Yk/l3sxcKuHlWRpW07
X-Gm-Gg: AZFdTZcbD2dkaQKpCNfJFYkwCcj+vXeEQaT566qwii1QP4BVdZDj5DaKDQbCV+5EeSj
	+Vxp094eG9+sfZ8ZJwzn54yoDzhWxmTJpjcgJrN1Wo6Y6t/i2GkQbMZ0DoWbhh/eRLXz8w+ywFx
	+2oVAtxOlZf4eQ4B7qarg2Pu76ikkqdLlWd3yF8gPZCPqY6BRYq7T6vdvRcbbjgWCk+mPAb3TMM
	sJDfLjPXWzBbi7IrTpaTI8sLGasGsY3UXZQKB8NXv1RGP9vgOoWwn0UrxBAKXcE/Z8S6Q1E512r
	rkAjXgctWmKL5O4vz/YBeqbIgek2xi94chk4Q5Vh8Eo9nSEtc/+3MVKwOs4QJjLHwSMvUkz2c6F
	yEnFCo2HMIwMQoZTjVTRxLF3ppO2N7BZJchZUXRoEn5X/g+QIUKuO74FAF4Z9WeR98m/yLZGRsH
	YnCyBi+O88ybRJ2AIB6kOtqKfgoESg977P3Sl+NdRUmwX/wzMzX0j65vgSl91zAYegHUjzZxFEE
	Vmh5cxMMHo1LLZQ9UNSrx3wFjJ5ZiKCQ2th2Zz+KY++B2sPT5Sn+urTazqvO3yPAor0MIlhY4EE
	N+3+vfjylMpC71FzGrKHezCkFC6IS09nEobEC+xG7qXv4iXh/EO+9ZU9fBcxIc95nxV6qNH284H
	HzAI+bue8+IyamoTqn6J8fXNMN/urGd+slg/R+5SD8yKh5ws1Bdnw9BiSeZimsCfjolePI8A1uO
	kx88Npg/q0ggbMPfj9LMDzNjej7Ig5WQfJRPh7fbRkB/iLcr6WZEu2jWxEaHrlCKR1r1GdOKzW2
	7Zz9ZS71GKTF2MiEPptW80hZayOgesBhrUD1MD5s/sN26rTHHjK9QYfbbGCNS18wDSXm7zQMmSK
	rUzDZnplh9LjMOc12dLX5IFX0xl0D5Pbvad0e+bOjq0tZ4jXNc3fLeyBBFbOBT8kAuKMGIXu
X-Received: by 2002:a05:701a:cc06:10b0:1b7:721e:ec17 with SMTP id a92af1059eb24-1b8ed826e1dmr734246c88.7.1797388464636;
        Tue, 15 Dec 2026 18:34:24 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm7875761c88.5.2026.12.15.18.34.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:34:24 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	linux-api@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: Re: [RFC PATCH v2 0/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 18:34:22 -0800
Message-ID: <20261216023422.50193-1-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <0b3884f0-075d-4733-880c-6048cda88c84@kernel.dk>
References: <20261216000112.77497-4-miolini@gmail.com> <0b3884f0-075d-4733-880c-6048cda88c84@kernel.dk>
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

> Has issues: v2 fixes relative waits, but min_wait on an absolute TAI
> wait and relative TAI OP_TIMEOUTs still move with clock steps.
>
> Since this is a new feature, v3 should be rebased on for-7.5/io_uring.
> The conflict itself is trivial.
>
> Side note: Artem's "[RFC PATCH v2] io_uring/loop: add timeout support
> for BPF event loops" calls io_get_time(ctx), and 1/2 here changes that
> to io_get_time(clockid). Whichever series goes in second has to be
> updated, or the build breaks.

Rebased v3 onto for-7.5/io_uring (updating io_uring/loop.c in 1/2 as
well), and updated 2/2 so both min_wait on absolute CLOCK_TAI waits and
relative IORING_OP_TIMEOUT / IORING_OP_LINK_TIMEOUT with
IORING_TIMEOUT_TAI fall back to CLOCK_MONOTONIC.

Sent v3.

Thanks,
Artem
