Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379277;
	b=h/21RMFbmz8uwNGhmP0fjdzTKKnnJJQjsNZvnC7D9F7e/CQPmZNqF2391Q6NkcYYs+oh
	 +KYJF8h9sAFn+ZnNjxKr6DmWKkaNsInAmy4J88K2xswoNX4s4lXusxtAvcoFncxsity4q
	 mG37z+EBjVcW2Z5R/ykms63j4QI9b86PjIIQnl38BabkgtCR32GGnIeySfpSTfAq0LAJ7
	 uC8ogsvBHXCt/2kpIkmJ9YBra6Ft48DBAIMknMS9eu4R9f0aHltISgZeyutGtNMEOMp0R
	 8hJOSUMBIG9jAkShI9stEbt8TrDpaf9DA2oQrvdrU25TRf0psvosqaMjEYxl5KobQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=lIJAbTvsIYH+D12fyBjYen9qmH1zgnYG6zhVk8PFnb8=;
	b=taVLU0457E8GkYBMV3iElLjXByXAiEFScK7TuFGBv4K0tPuwoIikZp5xAlPbijwkfun7
	 vLYeOW0MdaWyS+6wa0nJ58LAgacenWv1PHSY1UFQJcztv1b0sVIgxc4dMksgclq1GJ36e
	 ry2DtI3SUoKYSBSwitw5ExjG36abCnFcJtGT3ehBmxjCwG9ux6R3eaQUZvynH4UPYbWxl
	 1cTfzxFYgfQGBW/0e9BxpuXal3JdaZSyq2P1ifucg+aztl2W2NubKrsMYc8Vi4FJ4Q5bl
	 IgbqRcjIVTGPp3m2e7sfUYdjxDnZaguntcoFqucjyTn2+l3W6g9tdXYg24EJPV6yP4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmmjLHoj;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9920C606A32C
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 00:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9920C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmmjLHoj
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1506914c88.0
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 16:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379276; x=1797984076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lIJAbTvsIYH+D12fyBjYen9qmH1zgnYG6zhVk8PFnb8=;
        b=GmmjLHojGZeawq70sThNAnBJuMNBDOCnkKFjQzrmfQfp8UfeNUKjuCb9uvY7RzJJZi
         uOQMTTQ1vhgBU0GyciH55TpZq2OES7blmKFFMlaCSdrUc92ARXnKkzJgxA+2Vg5Xj9AZ
         Wicqq57jvBdsDKu70WJ+9gtcTe87JRTsrYAvLZZ1lOUctujElVd1w04bcoiH3Ml4VZ5V
         Vm8h1zyp48+bOG0kdzI2rQ7nviGD5eXOSzHTWH4vVInnAt1yAAF66GLpu7w0jka6Pwiv
         DWuHPAYOKoYxLg2NuOjwlB7DAiY5j6xZhkfYxwmjuWQxSiqSQTAPydLEYFMikVo+CNIX
         bpIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379276; x=1797984076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIJAbTvsIYH+D12fyBjYen9qmH1zgnYG6zhVk8PFnb8=;
        b=tNoNWxERzMbDDBjf0Qm6vkrev1okbChVcZhkmzxCJfpO6gcdGrnOej3DC4F5bsjHzb
         vDMMJrk0BwDT0s0RTvq4y1tpnw/Zh8UU3Y8jSXXKRT8lhayZSXniqKn7gjrkelIRbtZE
         sQHjECbsIc6Kzf1YphIlaCM8VoxpNk35Hx+gUeEzLSm3+tdPYAMMgK4f92ATroKS9fS1
         oKvF8NIZ5fDe6Q9Z6cvY4yD+/d6XuSzhIszW1HPcNExtcebNW0aUnqnZ6xphm+9oVDIy
         xQB05RzsAqh2v+sbyGXg+odhoclCfQVPdht23LAYG2F5BXocZARVkYJOE6C15XyxhLKt
         F+Kg==
X-Forwarded-Encrypted: i=1; AL+hErF0LjnvVT8DFfnZH4NP7UEmn4N7Ah/lPVGCr+1Kcs3+CN8fYqroa9w+PmP+zUvtcRvna7YnNOKlH5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNS2Iki+j2TrIYXtPjlkh3XJvqvQ462kp4Rsu7NjYIHpuT0spU
	qdOB1imFIq21zA7WrJV27dWKfc2excIV5LPQj0BqhyFUcKDAk5gICbfX7deENk5F
X-Gm-Gg: AZFdTZcbM90Utrp0lCHnKxOJwqIJIG0guPP2itmtcWga2Qzz1FHcnx04PbZjHqtMWrP
	ks+zhJugEtu1RXzHp2UVKsXTdKTrDJSvwnfEkMrEpRsDpZ8mpsxM4Ryt958ICu7DHaWk9MJblRE
	yGvrEzyD9v/24kxYvRLxZ/de3q2MlPwUtuWFAm8pKhqKg0giiTTldiV2RHcv1bpDBfdYM5x77NV
	9wusLNbOE3f7ziYvzwm+z69HHiCkzb/tghkh+NNlduQNZAMdZTxQ7i6/ge7F1lolznVnE6UbI8j
	NA7Znkde9YNRO2FZoC2FTc6fZFGenAxjRF2q3xl2Brs6G/6L/W7+4ZJ80KHsaG14ODlHZsGPuih
	Ryl6x7Sp+niVBdLzorhiChGo4VyUkvoez1PBXGRCot7DuKK750QpkBeww3iUOGPBR8SQV+kJ91H
	aojEQnmZw+VeO1p3+g4wnraaiJvzK5UBmTGTbZZZzZxrJrwRlctbJCyV564pW5cOhajD6GGIDgV
	VRyi/+gHzR5zNQ3Xbg8nOXBm87z3i+MnAoz+HiAmx/6DZRgdwiWBUtqlz70bJFpRX6UGgr36qjc
	V208Q3b9IJ+KUkYkuCjtNF7CufIaOA3peqRtSSE+NgxgLq81rNMxKCUGW2ssaU+8zjHlJepvuYj
	6BPzqbCT53nyezJ7jEKB2xOydyOJrUF1gb7knZXwvcMmso7NE2qkISxFi5Z12k6IrmN+CQLSaVQ
	WU0LgKvChqmgHCfxFD+f8PzpKphiDLlO66+NhUSAXM96RxwPQUQSSPMei76bmDS2OKTp8CsASBg
	8ebiSzfDM0yu/a5LX66HeeXcGUnpmjblwf4HvlhDxBtmGPsg2+Gh875tCv+KSX2wqTFdhvAdEqW
	kwwYO19MuBPtGCK9OAD8tMLncUeTEQ==
X-Received: by 2002:a05:7023:d208:10b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b8e706b402mr418693c88.4.1797379275414;
        Tue, 15 Dec 2026 16:01:15 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm7103692c88.4.2026.12.15.16.01.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:01:14 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>,
	linux-api@vger.kernel.org
Subject: [RFC PATCH v2 0/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 16:01:13 -0800
Message-ID: <20261216000112.77497-4-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1781; i=miolini@gmail.com; h=from:subject; bh=ypD5XpEqwHddQPvfoX3IdwN11aBN4Plsl5b9eBOUFRw=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2YpXTii8PGf25ld5gP3tR3Us85butdojJ+RQ+ETqx 0eHeNmf58o7JrIwiHExWIopsjS2zl+rf/+zd0yJmy3MHFYmkCHSIg0MQMDCwJebmFdqpGOkZ6pt qGdopGOgY8zAxSkAU92rzsgw8ddXfQOxBpuiR63CFyb9E19+4/atw73L1xSse1585bXcZIb/yW5 h3O4XOi08VRbIpfqLmv0Suf+r0iDKa0e312wPJW1WAHuiUHg=
X-Developer-Key: i=miolini@gmail.com; a=openpgp; fpr=81859FAD2FDFF34B5C74463D4CE032E62E37D969
Content-Transfer-Encoding: 8bit

This series adds CLOCK_TAI support to io_uring for both
IORING_REGISTER_CLOCK (ring wait timers) and IORING_OP_TIMEOUT /
IORING_OP_LINK_TIMEOUT (via IORING_TIMEOUT_TAI).

5G NR gNodeB DU/CU radio-slot loops, O-RAN 7.2x fronthaul, and TSN
workloads anchor periodic activations and TX deadlines to PTP-steered
CLOCK_TAI (matching SO_TXTIME, sch_etf, and bpf_ktime_get_tai_ns()).

v2:
- Patch 1/2: Add Fixes: 2b8e976b9842 ("io_uring: user registered clockid
  for wait timeouts").
- Patch 2/2: Fall back to CLOCK_MONOTONIC for relative io_cqring_wait()
  timeouts when the ring clock is CLOCK_TAI and IORING_ENTER_ABS_TIMER
  is unset, so wall-clock steps do not stretch or prematurely expire
  relative waits (reported by Jens Axboe).

Tool-assisted content note (per Documentation/process/generated-content.rst):
An AI coding assistant (Google Antigravity / Gemini) assisted with source
analysis, drafting the patches/changelogs, and writing the standalone
arm64 QEMU test harness. Both patches were built with W=1 and runtime-tested
on arm64 QEMU with PROVE_LOCKING, DEBUG_ATOMIC_SLEEP, and a 37-second
ADJ_TAI offset.

Artem Andreenko (2):
  io_uring: snapshot clockid per wait and drop clock_offset
  io_uring: add CLOCK_TAI support for waits and timeouts

 include/linux/io_uring_types.h |  1 -
 include/uapi/linux/io_uring.h  |  5 ++++-
 io_uring/io_uring.c            |  1 -
 io_uring/io_uring.h            | 13 +++++++++----
 io_uring/napi.c                |  3 ++-
 io_uring/register.c            |  6 ++----
 io_uring/timeout.c             |  2 ++
 io_uring/wait.c                | 11 +++++++----
 8 files changed, 26 insertions(+), 16 deletions(-)


base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
-- 
2.54.0 (Apple Git-157)

