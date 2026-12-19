Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705097;
	b=gnE6AukRmk7UnYjWljTdDSzEYegG6L+anrytiRgX17He+7b59fTHZBO1h/8DzRiEp0JF
	 nGV/IipjNzB1x59PBxhI0NKMFJexFX/AJXl85qhhwoC1GNdPWShBhz0RTXMeYLhReJpkd
	 zwbylUzQbhF5CUY5a81hmZeCWNfgwXOYKNrhhSKHeUrqvc61KX0DV92rIKEiCPEEOEB2d
	 S153UUWC9BWvSaCxPanCtaOtLRYJAmU1vyvGpOdx8qQpmOtcx7f0kYYutEUx3hFzseoCm
	 W6y0q35qFt03aj5rnHX10y2XfQ+AWabjAOK90dRn6rx6IsJt7Ux/Z6LEXIOZSeXjMyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D+rnkU1+t5PGaDhrYCBNdJAcYHIe1z/xPaAzYbwKUb4=;
	b=n4fwtdlm4jHwNXbjtML68em0qyS+dkcciDDLiRMZuCO/ZOJNWqhEkYh29EoSTROgS3VR
	 GYvQUxFo6egxkcDScn8ll6Rx37QQ1Etz9V43tn+Vm7fMqCuZJdCE6HwiuZBYty5ZAtEg5
	 I+JXTLtlvysfjQg3GMECjlBwvaNi46lnq/Dm5ilYGByqQLcjTozmTFSOaoArdyHB52dIG
	 7g7BZJ7NWnWSxU5XJ9mJA2jd01kK5MKc+SwpqCFE0JGwcSxBbnToiJlsl5202ZIh0/FPt
	 g2JoVlQauGIVG3i77XovjotHQBpcwPjXOReMK4oeYrpXoWJSwGMd8q/M/9FUtnq81Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtaR0dwp;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36304606A32F
	for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 18:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36304606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtaR0dwp
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso2400914a12.2
        for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 10:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797705096; x=1798309896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+rnkU1+t5PGaDhrYCBNdJAcYHIe1z/xPaAzYbwKUb4=;
        b=gtaR0dwp0rtatuDUWa34Gzcp8o8+dilhQG0AWHL4PyNcjIIIMBArxfptf1ezXxP7vO
         Lcsipjwmg7U6TOQH+EmkFS7LYv5qKhSVVe5VxxJpg3BVWx/JRRhrje253FVbUOU6kOWA
         bjVjNacg6vRRHxOL0I1zb9UKe7UYTDFmk9gCkp7Wyyo9qSPhIqgRqy457tg+4HRkHYSd
         vWXueW7ElsJ7gnI7qVEFNwqCoywAWt7jRuSrdziEzsuVTWvw+RkkBak7uXqWB2ZOE1HW
         es80xrQLCqUHI3a0eUTJbMBuD5T+AEcJabQbM2ggi+B/j8+OsqhOpfF/wO5BTI4R9a7/
         i4Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705096; x=1798309896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+rnkU1+t5PGaDhrYCBNdJAcYHIe1z/xPaAzYbwKUb4=;
        b=pRan5TW87EAOf9xi2/gzMlvUTaNWlpSnFmb4R5xar8xULFamA/XiXZoW+u1DBz/BpX
         PB2ZuacpSNActbyjI5AQo669onuXHPj7ychmqXT3wx6V9T8ld05To3kgJ1P2KdG1xjHo
         L4bWmnpgeqVI6nj2nhwdoWCYCmly3E7t2slH61SBXvY/QsB7tSFZrLDpmEDrIBOaZfDD
         FWINLO6v66SWLTSLvMF/qybS8aq3TkjkMHnHUcMimPKr3bLmJDEaXKNtbjHk4kiQ3yP6
         NQQEFoQjn2bWDVa1g3B2sVEWCOAyPi5+v2SvBljgNMaofKcwKSRsmAH4k9fEONSxl3Vz
         J0Eg==
X-Forwarded-Encrypted: i=1; AL+hErEYxRJmSL/ZiQwF2qTFOXwYYu/0Oi3XynlNyMt4nXwHqww3U/5xxVCx6xTQXKjG0RFNMEO+8hYmlTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF38Yr3EenCXCxBZrTfC99H+GdudTBBTnm4dm9DweJHngcurnW1
	BZ1VfK5iidGb83JfLgVhhpkeCS4nHGG7e6DmVckStip+s8BZOFrPHQOZ
X-Gm-Gg: AZFdTZf4DJ/8+08buHIOSWwIPyoyK0rm11WEf/x019Z34RZ/58M6yAglyszUspeToA4
	9W/apQ5+qO4kj9bfaHPUcmApzvvRsu3mTOJ4kmE8DBbtMpLhAQZTaGMkyM5YUHhMIA7slTEbWjX
	AjseMv/xmlQsMwlniGoh5xKxdhGTOw3O9ryzcRfDBBp4MvMUglYjTOFDqQwxyUEpOxYIyEDy1fj
	mEQfjbD9c9C7YkfgEOuYokFStYARnzfNhFCT8FASbtIlHuQVebU4vglibOfH+cll2Yi9nRb7SXY
	MNPv99+VaUTo96E6ASw21iUa8Nu4eRr2Fwy1GVujhpXE0c5Vsuqvhc3AVP/xNP90A1Y6WOkPw5V
	y5VtTik2qDwiz+rcnE9Q7HZTJO6l+gKDywvNyezVOqSjw4UOVJ8ywaIIpkTuNio+CcYhOF87opp
	woAEPJigNvr3C8K/NWhKiRKwAYWGl/uZz5Q+W9AOXph/HK2JKVu1AOmld3yvV92D9X5Bekuz2bT
	/QGp4YKf342tmn8EwVSd8aMmx72qO5dEnJ3q/p0DNTJ+BC+6P6OXn0ZsfkQmzJTSNa2+c3x01Ed
	XAUUxkMdZHUEiUBhefqu2PZtWqsCTjYjrwCxsKOPgUx0WbwXmE5hD8QRfbU6VLTUOAz5YBHiBw=
	=
X-Received: by 2002:a17:90a:e7c5:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3b9b3af31b7mr2082115a91.27.1797705096483;
        Sat, 19 Dec 2026 10:31:36 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9bd24664csm1524579a91.2.2026.12.19.10.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:31:36 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org
Cc: lizhi.hou@amd.com,
	dri-devel@lists.freedesktop.org,
	linux-api@vger.kernel.org,
	Daksh Sahni <swizzguy76@gmail.com>
Subject: [PATCH v2 0/3] accel/ivpu: Fix mmap of userptr and non-mappable BOs
Date: Sun, 20 Dec 2026 00:00:12 +0530
Message-ID: <20261219183015.155097-1-swizzguy76@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Patch 1 fixes a WARN that any user with access to the device can
trigger: userptr BOs are imported without obj->dma_buf, and mmap at
the offset DRM_IOCTL_IVPU_BO_INFO reports for them ends up in
dma_buf_mmap(NULL, ...). It is tagged for stable.

Patch 2 restores the documented DRM_IVPU_BO_MAPPABLE semantics, lost
with the switch to the GEM shmem helpers in v6.8: BOs created without
the flag can be mmapped again and BO_INFO never reports mmap_offset 0.
The user-managed preemption buffer check relies on the flag. This is
not a privilege boundary issue: the preemption buffer is mapped
read-write in the submitter's own NPU context, so the submitter's jobs
can write to it with VPU_CMD_MEMORY_FILL or VPU_CMD_COPY anyway.

Patch 3 rejects imported BOs, which include userptr BOs, as preemption
buffers, since they stay CPU accessible regardless of BO flags.

Tested on a Meteor Lake NPU (8086:7d1d, firmware vpu_37xx_v1.bin
20261028) with the series applied to the v7.0 driver:
- Before: mmap of a userptr BO hits the WARN above. After: BO_INFO
  reports mmap_offset 0 for it, and mmap at the offset it occupies
  fails with -EINVAL without a WARN.
- Before: a BO created without DRM_IVPU_BO_MAPPABLE gets a non-zero
  mmap_offset and can be mmapped and written. After: BO_INFO reports
  mmap_offset 0, and mmap at the offset the BO would have had fails
  with -EINVAL. BOs created with the flag still map.
- Patch 3 is not runtime tested.

Changes in v2:
- New patch 1 for the userptr mmap WARN.
- Split the rest into patches 2 and 3 with separate Fixes tags. The
  mmap regression comes from commit 8d88e4cdce4f ("accel/ivpu: Use GEM
  shmem helper for all buffers"), not from the preemption buffer
  commit.
- Report mmap_offset 0 from BO_INFO for BOs that cannot be mmapped, as
  documented (raised in review of v1).
- Reword the changelogs: v1 implied a security impact that does not
  exist.

v1: https://lore.kernel.org/r/20261219174047.135371-1-swizzguy76@gmail.com

Daksh Sahni (3):
  accel/ivpu: Fix WARN on mmap of userptr BOs
  accel/ivpu: Restore DRM_IVPU_BO_MAPPABLE enforcement for mmap
  accel/ivpu: Reject imported BOs as preemption buffers

 drivers/accel/ivpu/ivpu_gem.c | 27 +++++++++++++++++++++++++--
 drivers/accel/ivpu/ivpu_job.c |  5 +++++
 2 files changed, 30 insertions(+), 2 deletions(-)


base-commit: b8aedefa151e1ed1e9bfae116f751307173fa179
-- 
2.53.0

