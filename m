Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107957;
	b=F2y0rdpRPkNv7Bzob/FOW5EhXc1bfCC0caLvv8xRbtg6Wqk2rcCm7kydK+lLpseb/1Nj
	 93PUP0/RzVqC6zOxLRPtbPER+nbSyJ6LthqakQ+vPiUIMQA3aXp6hlq3PZzRQUaf1siiv
	 sK527tOee6BnzIGdlOcrOKQtrCaOfNtM9DNFluC4oO9r/QqQmORXOerwCCsoOYrtzqGrw
	 zNEQFCqwGy0kwVRpEKq0XArPkCk41syxCuOCizoy6NWzCagAeh6SrblWtS1TfoK5jJ/Cl
	 n8Zg9lKJbnKa7ksXCoeDKBLO+pWldPFRanPhXoX074F6I/EyUJVI24JwlzNuGKg65nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OeZCs3FEcbfTBbkBmvmIXBphq0Ky+8dAEhfXik1nZZY=;
	b=wseMyMZw+TSkSsUqvY0jPb/dvkTXPxoehlhRzzZZuPvRbynLy+ii8xK+3YP613BOfhWL
	 TpFPUEalsrUVFQsEhGehufwVZdVcra8w6wq0u4ZOkob5W7gfuoQzOeacLoy7C+DOD45T9
	 ITqdCUH81mUSH+xJ2/RuSJw9iPRFEnBHr9bbfEVdFLVZmCbBPjY5PTLjnZjpD0AK841AV
	 6VsDg+U/9WwxVnwznbGLCh2VH3BTgaQi/TTnTGzvPM6km+Esjqb2wD8DT80cJVgVvBBOj
	 uWue4cEl9fn3UwrEt0LQFwl95KFt0yTb91rg29D83s5+jnCVHBAVRrDdej0wrHR/jOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NW96LAkL;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0A9606A329
	for <linux-api@vger.kernel.org>; Tue,  1 Dec 2026 06:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NW96LAkL
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so3312146a91.3
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 22:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107954; x=1796712754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OeZCs3FEcbfTBbkBmvmIXBphq0Ky+8dAEhfXik1nZZY=;
        b=NW96LAkLMdvgw1tsF+PC+x/2Yy/RaKz/GsNWcUK4KKa/e0Y3TivdMFBN8vH9TyB/UC
         HDfr7qJeceu7GfXgisXZIKRnR/Szka4+Tk1uc4MC8NaU+gvdP3Lm/rUrjbwIg6b+fWKO
         dqjnHx3frXDLCtT4JaNxxkGFZcs5S1sO0n1NFbOkZlTd5o8uOdOJN0LeTS3jsI1pWyTU
         17NOyHhMEyh0FGPWCRr5EY1I10q7Vti54dNTxS8UuxCKn1nsnj0AHsMAYuM0Yx2x6qXv
         mNtQe6XgYsV20cpfzJ+i5jJ/Vqr/ynMPo8Mj2myOp4AK2WENlmt/gotW/qhhH6zrsL2E
         sQTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107954; x=1796712754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OeZCs3FEcbfTBbkBmvmIXBphq0Ky+8dAEhfXik1nZZY=;
        b=KZn75njLQUhadXtjqT3Vi1YeeAkygsg/p0uW8fcTvmf28ilznUYgDRzlW9ZGrf5lBR
         X4cD9eEAcr7wq0Bk62XAsDr3jjFs5wBTBWRM2EnjxjbZZ+vNq22jMnU9MIqUK+qKSmUn
         lKgNlTRj4d1PUkMiWA4+Iiz1iRyhU0S2JS44zNwrNrIq7m7Yx5ull6Bs+3OZmgQfXFHU
         m1Yleu0bPy3m9EWTbBTff/PD5P0mpzZcDI/nPaBM1lMWAqNSeyc1IwNDuowLPia7zc8r
         atYp4IMlkNUad9UROn7H7xVOPIYayo6e4QutreFYUfiVRioI/Eg7i6sydzw4X2GzO9z8
         K5jg==
X-Forwarded-Encrypted: i=1; AL+hErHNN5fnXte/qCA2AYSYs9wcJplTf6+NKzAONyVvR/6MLW/7MSBiKzFdhXtbUI0tk84W9xc3eznu2Lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PER/M/K7bPdC+cfGDl9gv4varQq0UjPG5lriA8auk+tftB/bt
	NHxt1FKGzXjZ6rnPqK7WJTKE1/632yVcBi/RoFQW6wSnUOhNkNfyAds3
X-Gm-Gg: AZFdTZf1o/IkagvM6V+rAqgRc7vT1QN1AHOyKZ4Ii0y9uyk2P8Xs0lWSgFMgUxqebSY
	bjxnhKF+q9EoyyCUtQ7dFfuxRcs3TJrPhTZGnbbVXEdVAldSFuCwL6gz9T8IduyEnB11P5Zw1FN
	3vWyQMGyXEFOTMyqtD3oOlUk7yCkUpR6gIfmmjOn1IOX7x6hTGJAojTPC1YaGrx+H/dlja5kSnI
	6EkLUirQtiPhuw0rSYVOnUvc05owiFsS2AQUbtcXzOmBxqsBFoIoK7ESjRHJwaWL7WSmtjUSk+G
	HwDOssp2uqbVvAi8deuCXAHSWEmt/+LHtMidiJbqutR0ZL9LoJfGVBZtX6iE3iFfBcRrn904WHC
	RcSB4YYofdTrur5jDCazKHdsR/BDAlF1PBbAhDAa7YAg6M9VI7fUbPvMgc38kF6NLlnzkCRv1t5
	go8XkedcbpuNdhxw6rbK3cVirgtDDN3I9kcPuOIeucNchQguBgUFW9OqAte0wqY8Y8LDuYW0Gz1
	1ZX9vQGzLcTUUtiVE57SlzfL5q0e+HHE8oA2BjwvsV0PuqZPgTafdvl1lbZXOkn/CT4dL2MF+Wx
	V4rUPOM622y4cEx/FNYUlICVx8nt2YWMSxF3JfSoPogX0Ks04eGVnbcIhYKyruSByzJ4Jrs=
X-Received: by 2002:a17:90b:2c86:b0:3b0:a9de:9886 with SMTP id 98e67ed59e1d1-3b41c8d9179mr36501400a91.12.1796107953425;
        Mon, 30 Nov 2026 22:52:33 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7d36bcsm25271611a91.3.2026.11.30.22.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:52:33 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id BF85C4163B5E;
	Tue,  1 Dec 2026 14:52:30 +0800 (CST)
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-api@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	alvinzhou@mxic.com.tw
Subject: [PATCH v2 0/3] spi: spidev: Allow userspace to request DTR transfers
Date: Tue,  1 Dec 2026 14:51:59 +0800
Message-Id: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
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

The SPI core can perform Double Transfer Rate transfers through
spi_transfer.dtr_mode on controllers advertising dtr_caps, but there
is currently no way for userspace to request them through spidev.

The first patch reuses the last padding byte of struct spi_ioc_transfer
as a flags field, in an anonymous union with pad, and adds
SPI_IOC_XFER_DTR. As SPI_IOC_MESSAGE never checked that byte, flags are
only honoured by a new SPI_IOC_MESSAGE_FLAGS ioctl (number 6), which
older kernels reject with -ENOTTY instead of silently performing a
regular transfer. SPI_IOC_MESSAGE is unchanged. The struct size and
layout are unchanged as well.

The second patch adds a matching -x/--dtr option to spidev_test, which
uses the new ioctl, and the third one documents the new request in
spidev.rst.

I am happy to change the name or number of the new ioctl if something
else is preferred.

Tested in QEMU with a dummy controller, with and without dtr_caps, from
64-bit and 32-bit userspace, and on a kernel without this series.

Changes in v2:
- Add SPI_IOC_MESSAGE_FLAGS instead of interpreting the padding byte in
  SPI_IOC_MESSAGE, which older kernels silently ignore and existing
  users may not initialise (Mark)
- Make flags an anonymous union with pad so that existing users setting
  pad still build (Mark)
- spidev_test: send -x requests with SPI_IOC_MESSAGE_FLAGS and report
  missing kernel support
- Document SPI_IOC_MESSAGE_FLAGS in spidev.rst
- Drop Miquel's Reviewed-by because of the redesign
- Link to v1: https://lore.kernel.org/r/20261130054931.2441438-1-chengminglin@mxic.com.tw

Cheng Ming Lin (3):
  spi: spidev: Allow userspace to request DTR transfers
  spi: spidev_test: Add an option to request DTR transfers
  spi: spidev: Document SPI_IOC_MESSAGE_FLAGS

 Documentation/spi/spidev.rst    | 10 +++++++-
 drivers/spi/spidev.c            | 43 +++++++++++++++++++++++++--------
 include/uapi/linux/spi/spidev.h | 21 ++++++++++++++--
 tools/spi/spidev_test.c         | 20 ++++++++++++---
 4 files changed, 78 insertions(+), 16 deletions(-)


base-commit: 543bc7b4337302ae75119059bdeff6df8eb34b56
-- 
2.25.1

