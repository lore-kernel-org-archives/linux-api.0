Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190292;
	b=tOtP9joK+i1WAdVALJW37vpSij7upx3TJMNyWFGEsVz6Xd/FiN2hxA5/3H5JGlSZE2Q9
	 mh6Byo1+14EXXf8jRpF2QJA3RVWJGjsQSv7Mo6EwGiXWJEymuCW1bspNx23gCC65+RPXd
	 3JypMz/qKM+WpR7SxC6RAicVtIsTtmMladb9ERm/4bRFye1666D+IYRZyqpLGqsj7UEYf
	 ni37mqV8DsBhYsfYXoooO0DGJ08X41XYGzxFYKzSc45f3zKjJ7qbnkBI+NjWqYJ7SsjRX
	 cPPdBVJw2wrfFm1CwK/rGEMNrhBfATRLik+8ecb1JPkNuUOCpkpKh/C5jLAeZzBBlfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mzP2+HO2plhkTZWgsXkpma61FpF+04Zn878DwCauBg0=;
	b=VLtAuIDZKcjer6cI7fdDhLLuYS3X893y4cR0p9EnjS2KRkTjN0g80nVVMbt3X1tOlBZ3
	 v3T/btpuCsG4RanrA4bZcicVPIVNbOpf5j7dynoCEoWQrbzsVpJKHzegusue4wrfFi++v
	 avDqYFaWSwrufegM8HNa3NUpl/GEWZtiCZFmHL0tMZgH5q9As3GAs5d+K+yAVd1z3yRif
	 5wRehaVNlWHh90SSVzPwOA3wiESe0vTbYWeRlE3nOnJRVmyPtp0mX2ckmCImv6iACO6ee
	 xTQFFqb6wQ6q+fmezkTZuCxJLiJskHFF6OnkCzKpLqvVt+tJ7FFJ3k0wQNGu5pHnuFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUbUZGQ0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445B9606A32C
	for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 19:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUbUZGQ0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc28257948so23599925e9.3
        for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 11:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190291; x=1797795091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzP2+HO2plhkTZWgsXkpma61FpF+04Zn878DwCauBg0=;
        b=IUbUZGQ0bxTD3zwEblIEOqa8kKxPQNe34DeKsmb8E4L7LbRT9sADGh+rY7vbqK5LCD
         iP7XYYmxS04foKKOaEePp4YzdrFF23Gkn/tWSRENvLZoGSXtx6+Smi6amc6n5UOEg2CJ
         kpajuXeg2zchQCkbHhXaTQR/Rp620eqWYgKhM52JNN1bcDys26hyeZfI7FaP3879EiGp
         5GJa3F28lqJP0b5QRyUtfYtNW3uwXoZrcfo5xC23DaslQ0y9pe0cncL0g+rMhZnbRQtT
         zYd28Mn6OulzzXzMGV2Bv1sRSDtlvhIGAGaPBXeO84pH0WrfnKI3r4ezwduF5sh9BnjQ
         dEdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190291; x=1797795091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzP2+HO2plhkTZWgsXkpma61FpF+04Zn878DwCauBg0=;
        b=ss6LNSSS1hDzwRAa0XCkuu/SwEIaL+PruzJLsQHnMiHVO0riSOKJJA3fZ1NnYhmRUR
         L6r0MPONycNysLXFDGwFW4ihnBCloqLLr5cIw2QKsVfiy28cP9N3dCUeiV65PjYioRBZ
         JVSBuJG9eh3XiJRvBOcyGEjG0UMvQHE+1ysNlaMZEXTr5CNbcaOAZw/63GzDysvJQ54W
         7LNwLXPZ/uIHNoYDaaZ8j3pY+ZrDUImLbOQgVJk9aapL8vIyKYHTKo0FAFuLENhELk5W
         LV/aWLzadps9giY19EGt1LTujE8faG79TSB8wkd8+HTiaO23mVqrNoFMXnp34DQLntE5
         kL2g==
X-Forwarded-Encrypted: i=1; AL+hErFt7prTeRcanDChyXXu3IVu/7+oZKPwQkpbRuLG4nmyBLLYQRfmJEqzgU69QWdaUSVFcCE1Tz56KP4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9acX+qQMw8Ly6YGGsTQ9Q3ZegKhJHtYrBzBg8LgP7q0vDl4pO/
	YJknWiPCc5TOsv8qvPkF3fWy6/L6T7wOW6T8uj6SHgI+CIux7VLtmf5E
X-Gm-Gg: AZFdTZdqSg/51s7uPgEa+aZBYbNUjibUwglVVEzKBcnskUjb1Ecgv0s8xcKvMD484nm
	n8aknPSccq6PVgF1Xj9oJvm1sE7Dj9YrTmyI9AZORs1Mgi0//7a/RVBoYcoNdEiPfKfco5QqUrk
	AKdtmZ2M9vDDg2F14gVbaCIqxdLyZBXi4POHci3X7LO5n2FibUuSrnRYZ1MUdPh1RH+nVdTdrAy
	2xHrueZHToq9svBkk0q3z6mAjKrkv9stmB5xC99UQ1/dR4+5ta/OtILtdkeAC69KJSRAijL6FLN
	BnpoSpi6aV0otyrV8Dxd1nH/kJoEo2OwO0IOVIDZHXir165omhklmCoq/YObK7BBkRzNZ/gLsiR
	EfhEWyulNDHNrsvdAZj9aPU0cmPCGLY/AbtdX0iX/+wTV37+vspkk0+JydPN53ZxDoJHUsBwOkR
	JijJ7c01Iis1KHz8ntsGO9U/bhkpAjzDiSHta2B9rDZyGsfbXuWNIfN/yVMN0WRcmuF5ewgmt5o
	B9w0JuiCtDyUhX237EIaMOaqShn8hial+Z2vY8xR+sJ8SO3LdMjylfxW/4kEStcoGzuhvePVd+q
	wnID84dLwpTjCt+fqzMqxuJZ967PHXyj/vmS3Lhiumrlg40AVzZ2KbZOqgvB30542jQfkj8EPdl
	SU6VD
X-Received: by 2002:a05:600c:4ece:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bc34d4ee9dmr95059915e9.12.1797190290441;
        Sun, 13 Dec 2026 11:31:30 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:30 -0800 (PST)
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
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH v2 0/4] hte, gpio: HTE timestamps in CLOCK_REALTIME on NVIDIA Tegra
Date: Sun, 13 Dec 2026 21:31:23 +0200
Message-ID: <20261213193127.2934478-1-eli.gavril@gmail.com>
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

Patch 1 renames the HTE line flags, patch 2 adds a CLOCK_REALTIME
timestamp that a consumer requests with a new HTE_TS_REALTIME flag,
patch 3 provides it in the Tegra194 GTE driver, and patch 4 returns it
when user space requests HTE and REALTIME together, which is rejected
today. The series applies on top of the fixes in [2].

Tested on a Jetson Orin NX with a 1 Hz PPS, with this series, [2] and
eba302268a01 ("timekeeping: Provide ktime_get_snapshot_id()")
backported to 6.18:
- The timestamps matched CLOCK_REALTIME at the edge within one 32 ns
  GTE tick, and within 80 ns in a run where CLOCK_REALTIME was slewed
  by 100 ppm.
- HTE alone, REALTIME alone and no clock flag still work.
- A request for HTE and REALTIME fails with EOPNOTSUPP while the
  clocksource is not the arch counter, and an open request gets zero
  timestamps until it is again.

The code and messages were drafted with an LLM coding assistant (Claude
Code, model Claude Opus 5.5) and reviewed with two further models
(Claude Fable 5.2, and GPT-6.3 Astra in GitHub Copilot CLI); I reviewed
and tested all of it.

Changes in v2:
- HTE_TS_REALTIME and supported_flags: the consumer asks for the
  realtime timestamp, the request fails with EOPNOTSUPP if the provider
  cannot give it, and the provider computes it only for lines that ask
  (Kent). An open request still gets zero timestamps while the
  provider cannot correlate, as when the clocksource changes.
- New patch 1, renaming edge_flags to flags.
- Tegra: fail with EOPNOTSUPP when the arch timer is not the
  clocksource; pass the GPIO driver only edge flags.
- gpiolib-cdev: toggling REALTIME on a line using HTE restarts its edge
  detector.
- Based on [2].
- Dropped Linus's Reviewed-by, as the patches changed.
- v1: https://lore.kernel.org/r/20261130142435.1292201-1-eli.gavril@gmail.com

[1] https://gitlab.com/nvidia/nv-tegra/linux-nv-oot/-/tree/jetson_39.2.2_GA/drivers/nvpps
[2] https://lore.kernel.org/r/20261213192910.2934104-1-eli.gavril@gmail.com

Eli Gavril (4):
  hte: rename edge_flags to flags
  hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
  hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
  gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain

 Documentation/driver-api/hte/tegra-hte.rst    |  7 +++
 .../gpio/gpio-v2-get-line-ioctl.rst           |  6 ++-
 drivers/gpio/gpiolib-cdev.c                   | 47 +++++++++++++------
 drivers/hte/hte-tegra194.c                    | 30 ++++++++++--
 drivers/hte/hte.c                             | 11 +++--
 include/linux/hte.h                           | 24 +++++++---
 include/uapi/linux/gpio.h                     |  4 +-
 7 files changed, 100 insertions(+), 29 deletions(-)


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: b7e0cefa0178cb82e92cde8e4e25a39ada2ab5c7
prerequisite-patch-id: 5e6254bde2935fdf181aea315d6a4ad3d001a53f
prerequisite-patch-id: 7afc0a150dc624594fed8d499bf2a2544222283b
prerequisite-patch-id: 5d74bddbc002ea4bc98603a459c928b2f2d00dc3
prerequisite-patch-id: f9d918a8534885720f694a8ef65a561d404160c7
prerequisite-patch-id: 247b6aca75fc0337bf49601f9a74d029753c6d9d
-- 
2.43.0

