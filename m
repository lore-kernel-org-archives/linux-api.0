Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048681;
	b=WopQccXXl6qhKfmpET0SzOe1b0jJ04bZH+M1zWPw69ANTUPyyAAnsQ4pqfClMikMMXzJ
	 RfpaouZNuu60BzZ3VeHmAevuDrVIrZAt9In5iN53eh56T6JwQ2ewrk+7nSVvyrZjducXH
	 JTjq3oem+quFuX+OGmPy4KqMRd8KeIwEmMuFHieSHsojYvHwBCQKXPdDoYIga96/o6Vt0
	 +yPW1aILYbLKmPdpZvMlLLPVexHSeqVfIa/tAnMyoTXq6LN+sFmp/QW3uO4pvkESwewq7
	 CImj3ba6sFoimkwDsIzBwoYDRCx99UvPS9t6yjIWUVPO4uth9RXMgfn5Puvxa97r0Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eeYIlvPgUoWVhVgxd6L8TvmDphMOy7gJl1h0U1j4Bfs=;
	b=MeO9t7nvXYg4lMlsIMg4dMEn9ogthYgo6VWO9rX8ajSUWnpbvA8SpaMH1dVwzfz2vXvq
	 0op085vqFntNCIoZPZd/443mL47byvHROfGM8LPFJUi9ZvYnzteiQ8DVcYYPr3wFy4TMS
	 /ZSpj+Na70eVPGNWelV3edsuFmHnZVASSVVfpESnmNnd2D01DnmyV+cl+pI2RdZwfQWlX
	 BOtt/ZOubJnFaU24+CH1+0kpMwkm8VDTHrUWtYNt015wCGMAogv0Y1hx2glS2c/AA12ZH
	 ArGK/r/h76mkv2j0Cm+Pu2ku17nvMC4cbneqVFNAL1zwh35OewkQxl/g0z8/lwGnmWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C396Rhr2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D96606A327
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 14:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D96606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C396Rhr2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491846221ffso9298338f8f.3
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 06:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048679; x=1796653479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eeYIlvPgUoWVhVgxd6L8TvmDphMOy7gJl1h0U1j4Bfs=;
        b=C396Rhr2BkQe6RVrTkQSVPz0dT9o1YKJMDZctOJizvNwS/WoL/HYImnGzWiUfAzIxM
         SK6mn4hXJHtmgKJISzEHAy3zZrUi1kxRSM7TdCLLD52OVFs/syA+nMJtH1a3CkSAsbgw
         srkj9qut0JZ+XuMX+c1mWJciHnw+OdjUYp3jW94He1eDvXvHKPkubeneUqsGch+t8ZS/
         1Oj4lD4+fSyCgdw8AAW0dapAHhJXLgbszbG7alQKXR8D0ibpW2OASCb/j5d3i0AY2hF8
         dwNKzOx7BTE/bAnpjoQwHaiVbF1f5yDCi8G9r1UDEx4qPHJ6NcLbft6b3ijWocB2NEhn
         w6Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048679; x=1796653479;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eeYIlvPgUoWVhVgxd6L8TvmDphMOy7gJl1h0U1j4Bfs=;
        b=Gr90Ze5eGI/aDibqUTT7CVmyGwxHCmmK9fCNz2qBgvjRwP4IrkraDe2wxVgx/iknNd
         8czljmUGvN/hhKEdv8eXSFt2XbJaHriKzApij9iaGpeKvNkFaM/s3abYXNAxZXBfvy72
         Icv5QGTDORM6DHJg3t1Z4PP1SRR8k/uJJ2d0l9DcEvHMXFXKpM98ArVuDXREhhRrVn3X
         LUK3m0IbhK4Py0Ty5fchCYPgNWJaKmOeeztPcHghMkT6OXM2PvkAqYlGNld+HJyQEPgJ
         u2YyGiKUntfYEcCajQBMVoqaFomNpPcMRN59cs95GzVCc53cYdOnYXerl7myaVOP040j
         PZEw==
X-Forwarded-Encrypted: i=1; AL+hErGUGWfxO8eJ+sKVIaO3Fp8zxiuavp/lF1Qgfah2V2HK50sEn54lb0hs0dA7nVfb+bvKYJ83oTk68zc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bzQae4JCeItJjoq4vERIeJem7Yv4LDUIFX5MgRh2MfUeNqicP
	gevHaFBz898BN+p5BYx5oUcBwhKcZMScYAyg9dfZoJ3CzatZyGGSWKng
X-Gm-Gg: AZFdTZeMIk8YMiWezwo68lglvLdjf9YafC0cFQh3qPXSuhyo4v18EGxm/S2p3Tp1h9D
	GnHAfO3WsreMI1QdSkYY6YkGtyi9D7/reCwglXFfzMzHQ0l5RD9l2Sum+3jWDqIOyqwoFemOeJj
	WRx8FADcWzZBb6zhJKzif1ybQgEh83CvwK6T71W+sZB9bRhNth1LNs8aoS82FzJhW9iEbB437dJ
	W3IC+LmHoHaTL11CEvk6Ck04+bKfTuupLMZCBh/QwqKtlrMX/q30YGg/xKTKMaFCaihZIYESK/r
	hmSXO/h4hk9eSP2VyLPsqq0tHX44RSx6Hqd//WXhRd/Z8dsDabNZJuNSEOr/FiDWHo+CST9UdGt
	d+VFQ/mZGWlNAxREfvRpwYw5+ngBG3SF4odEStQkzZPXsMPlzUWjJJXxIz0T9JytbiZ5OegZjOh
	WPp5Qvp80xG2GowfOg4oO/1Tg2IkV5XKGYSEitxqV7vsi99Npfo1huBe+mEGRL6tXTczl1s0RHx
	OQa/Rj04mxiTtW2qmpWD/4vaUrRJLr1SJauwBuj6qm6wm4FOD9/Isqo9KDgGMDhZYSNwqnbDro5
	SgxuQMMHOCqMf84fNd7kdgtrjUYDOwTWGsfxxIcuDg==
X-Received: by 2002:a05:6000:4704:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4abb5eabd6bmr66754209f8f.56.1796048679259;
        Mon, 30 Nov 2026 06:24:39 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:38 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: [PATCH 0/3] hte, gpio: HTE timestamps in CLOCK_REALTIME on NVIDIA Tegra
Date: Mon, 30 Nov 2026 16:24:32 +0200
Message-ID: <20261130142435.1292201-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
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

HTE supports the NVIDIA Tegra Generic Timestamping Engine (GTE), but
only in the GTE's own counter time, not in CLOCK_REALTIME, so it cannot
be used as is to timestamp a GNSS PPS. NVIDIA instead uses its
out-of-tree nvpps driver [1], which reads the GTE through HTE but
reports through its own character device rather than the GPIO API. This
series adds CLOCK_REALTIME timestamps to HTE and the GPIO API.

Patch 1 adds a CLOCK_REALTIME-correlated time to struct hte_ts_data,
patch 2 fills it in the Tegra194 GTE driver, and patch 3 returns it when
user space requests HTE and REALTIME together, which is rejected today.
If a separate flag is preferred over combining the two, I can change it.

Tested on a Jetson Orin NX with a 1 Hz PPS for one hour, on 6.18 with
this series and eba302268a01 ("timekeeping: Provide
ktime_get_snapshot_id()"): no pulse was missed, and consecutive
intervals differed by at most one 32 ns GTE tick in 91% of cases and by
at most 96 ns overall. HTE alone, REALTIME alone and no clock flag
behave as before, both there and with gpio-sim in QEMU.

The series was developed with an LLM coding assistant (Claude Code,
model Claude Opus 5.5), which drafted the code and messages; I reviewed
and tested all of it.

[1] https://gitlab.com/nvidia/nv-tegra/linux-nv-oot/-/tree/jetson_39.2.2_GA/drivers/nvpps

Eli Gavril (3):
  hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
  hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
  gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain

 .../gpio/gpio-v2-get-line-ioctl.rst           |  3 ++-
 drivers/gpio/gpiolib-cdev.c                   | 21 ++++++++-----------
 drivers/hte/hte-tegra194.c                    | 12 ++++++++++-
 include/linux/hte.h                           |  3 +++
 include/uapi/linux/gpio.h                     |  4 +++-
 5 files changed, 28 insertions(+), 15 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

