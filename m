Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388471;
	b=R3sF8x9N0uzEx9UOAgY6QNuGjXQ4GdKNB3CF4X6wkJEgC1N/pSk0tE2yaDoaoxuddfxG
	 KAPPmJXyK3B15575i7NTuLOf8obSzQ4iLiR5mv2gvMRXGsmnNaELr1NhrWTI/qMeN9rNA
	 t7RbF1gWEff9QC9V2q/ZjMMwm9gO4u0QD2XUgLTZBJv5h2xExSAcVjcCKTsnJSgef+Ix3
	 GwmCoeNU00hEMHffXreA2tOPzuGz0Bt6qrpZ5yKvirojYt72KTkRtDqQ0bWhVgzfiy6II
	 2e1ChpBe/R9i68lgNbyB4Boo+fe2YSg+gFUGexvlvm8B7vbdvod/QSOOEEHbjb/0/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=XvIT33lTIDnPy/n5S0Wky13JJ97eJMbSU7gg3A3lNCc=;
	b=MICKE1wZTvxh87s1mageuNlZMPhhIECQmzZ7AVqq3JZlu8x2MltydK1Z8wR0dMS99LLB
	 LrLrzEm0sOZVZPXM7L40aIzMVc3yxTSF5r9FhzEWftxj0o6WbZw5pZbz7hAWqxgMe4t52
	 5MS5p3cYGBBsOzxuZPHufUkQ47oB1ZTGstA8pHtidcNobq2wAAIADGHpOE4UZk3EAP7vH
	 geYQ5CGVRivLOseR4SeDpb5lEUh5D4XEvx+32uZiMhuGMDA7YTGne1O9nDcsEG9LBHHXD
	 28re7Kw3aJFDxWp1VHmILWRmGl24IfLLuC1pwyQqGcOurBIt5Pos0BbMIRwBwOF0XDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enew23gs;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EBF606A6A5
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 02:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EBF606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enew23gs
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d60183f9so1548805c88.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 18:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388469; x=1797993269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XvIT33lTIDnPy/n5S0Wky13JJ97eJMbSU7gg3A3lNCc=;
        b=enew23gsmVVelypE0FATFZCb28DUNeEMAFybj2GVTEuG4F4kT5pos07f4VbePF1YgI
         IpdzVUNL9yunq5Q0NJSEjx4X2Hxo1l3MhdhHBFm8+4BJDy98pwaKxW1i4tm3Wov5JD+Y
         RXikIa73fjUJyymTggKFQj8mpwWJDvTOfZIKoOjBun6hRKwgwkinZLFJDxcz1R8sALFx
         IjEO6/tlR8ANMQMESIfGPyQeR0Poe9kKaZRUTTjA5uc3QeGu4DtLFQ9sNRxBlFkCM4jh
         VFch7cTSXnHhl02M7mYMHf6AW3Sdz8awfc7gzwFzVXO41CcsyOOpFeGmyd0S83Ae/jIS
         p+DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388469; x=1797993269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XvIT33lTIDnPy/n5S0Wky13JJ97eJMbSU7gg3A3lNCc=;
        b=VJDAeybyurodIzfSv+Ha9YQu6oeY0bWWFj0m1Tl2qrFe/mPl4ZcmlwyJ2PwF4Ctaiy
         K/Isqfeki6W4ow9XZl2+GTHhoHZq6gIXO0Zm14jfgrqtPBSAMqdEOhxuOtVGG1ePbwEc
         MKjupdhFGog5ucRwSaXsAclP1ZyBvc9dtzWX154ruWQ7oYxUxQ3iq9xIiCYgqspK2uRL
         pCR8pxR7k43hI6CpWCGbKC4qvEj4+HN3fy+KRwwBqbUam5B7gFr3bNXIFAb4qt8+p3Rc
         sY4wh0EroTjO4Sq1KaFbzW1dsvByVVhBQfv+o0PLF0dkIAw7AxuIYtu2txm8IbBQct6N
         1Xhg==
X-Forwarded-Encrypted: i=1; AL+hErEO/7xiBqWl4hOS77PjpwmIoecQhScoLyC6AuZebga42olzUW8IJ2pBaZxss7tKjjmLptghos6Zswc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl4X6j0/c0myWgImzvw67jH8Qh1MJwKI/jQm1/c9BV/QNCOcNx
	O57ogdL5j/KxjlnayumYKwUyZbcfhUJOgnh0JZRvzCxXQ8G2gEfKDH5wEEoq0Oln
X-Gm-Gg: AZFdTZcVmsNBBoxh4caUDUjJKfVcio3Yqg4dWekc5mCNoDFjib8vQlY3F90uCD7lbqF
	TbYPcvXzpQSTB4uGKaxR5LoqEGcsoDxUqQ4ty2vPvO46g0N+jGy+Pt+oy962NL8cCoEtb0VTWh/
	8+h5FaaGph74fXAfglSrIO82f1fXrsJKUTlkvdKpdDhf9sh0fkLW3EwAPRpDI+3FPgAtBkRqEK1
	T0Ez5Xg6oWyN/s2aLrVg6nRqyujdsbxej97SykOQcRZ8TZoAkbjUGPPjmTglYMzxOsgrFXiqKg0
	w4hBh5dviP2qL/+sQ7gR7mK/Eg5z55p664+GlVSL6+9EM10JyRmKEFmeEKpzi58YeAUqkAE6rSD
	5QitJzRReaecBMosHoelOFrqlv2yZnbhzZz6w3f4QLUykMYdNDC2DBPU6vSzN7Qs2DDcpulChF7
	XaRKixD9FXb8yCJZz/hGkaQ/Ex+Hhn2w51Dm148ddLpMKZ+TUda/Xj9voj6AYDUS+7F/cqp1w6F
	KOR9prwCwUyVLpl86Y0Ken3ji/AKRjNq877aze5dcDN92Phgy/TaFp3F9Cc51xvrfzAGd6jFTwz
	LYZcNb+/Vv7RT+Yzi+pruhAJkG+L2x7g92pUtzOKqVnPad4uR3L5+Xf5f3S4YUdDR3VBFF4DtYW
	M4DY6eEVrqwSaJxE452TlmHCyG8zOFmCjW7oAiqr3smXBoaFimvalLv1CQWz+1T83rs0DX4mW4a
	Q22fWA2lXqEYQEhi6kebDekvaU9NtHxBM5azicl6at3tmbT8ED5/1qpV/HQK5xBCfTpYSs/2iJD
	4ZBYAt+DWsdx2YiTLwpSnhXq5nRghgyPoiE8s8Em+uNN/lb4F3t0P+kvA6nf6t+xsezKrgiWIQg
	aQ3r+kWhRJWip9qNwBXlm1j21IKGGnep7uWkDjLmTFCq5Prnt3Q=
X-Received: by 2002:a05:7022:b19b:20b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b859adbab3mr1348655c88.20.1797388468196;
        Tue, 15 Dec 2026 18:34:28 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm8044614c88.1.2026.12.15.18.34.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:34:27 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>,
	linux-api@vger.kernel.org
Subject: [RFC PATCH v3 0/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 18:34:25 -0800
Message-ID: <20261216023424.50214-4-miolini@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2112; i=miolini@gmail.com; h=from:subject; bh=zQva9ZrRl/04x1vkrj3ndJ9lLV9bd5WrPoBY6sycEwo=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2Yo/Nj59HsH0y11QOmZFZnjFWlt9oW2rQ0XvO9/ou L93us95y1kdE1kYxLgYLMUUWRpb56/Vv//ZO6bEzRZmDisTyBBpkQYGIGBh4MtNzCs10jHSM9U2 1DM00jHQMWbg4hSAqZ6nz/CbbSNz+tJrkZKeH7nakvpTf2XfuaDL2Mq+ZS7nwp95AhaTGBk2XL0 f1R68cv28S4p3uYrLTj1co/9m0sUr2jf4k4XaVr5jAAA43VAd
X-Developer-Key: i=miolini@gmail.com; a=openpgp; fpr=81859FAD2FDFF34B5C74463D4CE032E62E37D969
Content-Transfer-Encoding: 8bit

This series adds CLOCK_TAI support to io_uring for both
IORING_REGISTER_CLOCK (ring wait timers) and IORING_OP_TIMEOUT /
IORING_OP_LINK_TIMEOUT (via IORING_TIMEOUT_TAI).

5G NR gNodeB DU/CU radio-slot loops, O-RAN 7.2x fronthaul, and TSN
workloads anchor periodic activations and TX deadlines to PTP-steered
CLOCK_TAI (matching SO_TXTIME, sch_etf, and bpf_ktime_get_tai_ns()).

v3:
- Rebased onto axboe/for-7.5/io_uring (e2497e33c).
- Patch 1/2: Also update io_uring/loop.c (from c4d70ebc3d91) to pass
  its snapshotted clockid to io_get_time().
- Patch 2/2: Fall back to CLOCK_MONOTONIC for min_wait (min_timeout) on
  absolute CLOCK_TAI waits and for relative IORING_OP_TIMEOUT /
  IORING_OP_LINK_TIMEOUT requests with IORING_TIMEOUT_TAI, so wall-clock
  steps never stretch or prematurely expire relative durations (reported
  by Jens Axboe).

v2:
- Patch 1/2: Add Fixes: 2b8e976b9842 ("io_uring: user registered clockid
  for wait timeouts").
- Patch 2/2: Fall back to CLOCK_MONOTONIC for relative io_cqring_wait()
  timeouts when the ring clock is CLOCK_TAI and IORING_ENTER_ABS_TIMER
  is unset.

Tool-assisted content note (per Documentation/process/generated-content.rst):
An AI coding assistant (Google Antigravity / Gemini) assisted with source
analysis, drafting the patches/changelogs, and rebasing onto
for-7.5/io_uring. Both patches were built with W=1 on arm64.

Artem Andreenko (2):
  io_uring: snapshot clockid per wait and drop clock_offset
  io_uring: add CLOCK_TAI support for waits and timeouts

 include/linux/io_uring_types.h |  1 -
 include/uapi/linux/io_uring.h  |  5 ++++-
 io_uring/io_uring.c            |  1 -
 io_uring/io_uring.h            | 13 +++++++++----
 io_uring/loop.c                |  2 +-
 io_uring/napi.c                |  3 ++-
 io_uring/register.c            |  6 ++----
 io_uring/timeout.c             |  8 +++++++-
 io_uring/wait.c                | 30 +++++++++++++++++++++++++-----
 9 files changed, 50 insertions(+), 19 deletions(-)


base-commit: e2497e33c45ad8ab8368a92b8160f68f8b18b730
-- 
2.54.0 (Apple Git-157)

