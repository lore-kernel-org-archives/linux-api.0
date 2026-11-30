Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017801;
	b=h9MEtAh7Ct2/i9fC4LXvVfLeelT+X4SlxbcKulGgGg4o0/udE/13CJkxGHUTMaS8qBwi
	 Uak99rXewwubnEXX+KXXYcfWNXo39+ndzwPVGFUP0kX6PRvBF0uTk0p8bvENJCFQPreAU
	 4y5fHIkF3tWd6UtBDMLDN/72NPgLA4SXyAUHuZn205ApwwLZl7g5yBve2A36c+VRf5u7Y
	 /h5BtP61tv9lrL9U7zVmHnCOEy9GhfvQTeYkctKzY5l2k5HVMsXIrqIbyUVZIftHfBcmt
	 +dbOSqPyVPulbvz/468BN2Trctlga7aekVQtvmZbNkwkAZeQvUhMLRjdSuEKuzSichQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZAsYU3hrnJB0Ql1o1nVgnbBJsWfnBL/QeJ8pagTK78A=;
	b=WV08j0gt+lPqGomF/eKx0IqRYlokT3Gks7R47/6hNMg5oVj6iTXfyBcL5nRs3xSKjRz/
	 zrGoYFj8wkfaibjb28PZ2aJia5KvPCeaX9JT0zmJLU/DjyVj6Fm3WTCWIFBdRzSAuPrhF
	 sK+WMmZuAxWoiuwcQE01SBryH71iEyePwcYX/4pMi4Bi2r2pbYDK+3YbXBYVzsZp4fKt+
	 FWbo+RFchIWPyatdAa7tZh1JgCRfk+nBZSXBUdviDAJXnm5iPREycgsZKxNX2gnAm8v/6
	 LKVlooJcId6j1wUceUuhLR+2YXHIEmguWYymTvrmH8KgoKqQe377KAKxowkE0N+/CEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDAeCYgJ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC5C606A327
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 05:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC5C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDAeCYgJ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f052ae3c86so54014675ad.1
        for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 21:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017801; x=1796622601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAsYU3hrnJB0Ql1o1nVgnbBJsWfnBL/QeJ8pagTK78A=;
        b=vDAeCYgJxusGh5JPhIp06p1kEC6Vdh54dbrYD3g7hYZfETmrnxs9jv6/VFRQOl53RU
         NZuIfPJ/Dr1hXNyW62/YwDD55SWke66J7hoE3nns+lamIU/8Nr7pBBVqiiuQ6J24lHKt
         k5io6i8Mx9sM0bhJvGHhFNSkv8jZXxfePfnjaSSAmfYq5rqugSENGQwoaukt+FjofQXL
         wLWb2wFg2i0/3M05OY1W9lJ8Bhhl8tDGWrs975Wv2Pjjp8eJVCKawWdSbjl3G1gyogAN
         e7yf/bJMOd44ACG8EWSFkT61jeEB9ciCitqG0h++oF5tQFHjw+J258Nrq3OgcyUU1+ZH
         5dJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017801; x=1796622601;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAsYU3hrnJB0Ql1o1nVgnbBJsWfnBL/QeJ8pagTK78A=;
        b=zosTuJgESz/w+o99WqGbnHmIWxbYxm3WtKm9hd4eqa1rcJZEIIRf8RWNrGa+a7qW1R
         sBEByorSYw1lBsyI6Op5qDMhOkeBNymTsR5gNomIqM+b2MXVBTVUpzKomZXLbMsiVOMI
         7dmWwo2Psp5olgwV8tJ3SQ8HPv8GLO8QbZDWd6DR1IBuJSNjhq2H/7eYzq6GhdwnoVze
         ct/ZWv7lYu9fwRlYt7L7yk+b6sRizz5ri5KtXn/VijyZKCt4REL81fHVV1/WJRbD9l8d
         nQdgUM028CK9XP3rYR7fs3NVBE3TJG0Ga3vcsmyclyV1FaxYOUqUM7Xr6AH3ErAvmYSa
         Nehw==
X-Forwarded-Encrypted: i=1; AL+hErHl/6ankcVrMEeS1AMAOMsaluLF1h0jxM9ejvVxrMKg0ecv7fXhCxmP38B9iVyk9+9C8cEboD6Nxso=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zxfJo/6vxUxnX3k/Chum9J8Yz2pJvBf7qI1hDVylB3TqTindb
	/uVY3DzdjCWObMEkb75+k9cxpQOL69wXM7ZneyRWu/cQr+3+gEc05oIj
X-Gm-Gg: AZFdTZc66kGakeSyqSW36KqSAX2ns7zf6H4hZkUD0XUoVxUHQave0ILANrwU7gGZUj4
	CM+obKNfCxaSGDC1jap/+ZwDBvsDWXIjrdW3058TJUQ/XKQ0vVxo0d7mTGZAFo7K+zj28HzbKw6
	/YLO3wregQ7rmjgVnUi3Buke+0GZgHSn5+xwlzK46dnIPOqYKilj5z93X5YRCxtbjH/rZxeyx9y
	mKegNTLJs02pbXQbrnthstXXQh//CE+VhvQtHf2qFb8ujYaZuLCbIlNo/XbaYM9/gyoqr7AytrN
	qqCQRSEj7MgOyIZKlL5SjUB/XYIDLJmKubLJeeSBKPo67U+Y2WNs+Tw0fR+z90+AXFeXRAtCdQy
	QjUw/mESaJqjo7sJeo9Zr6Yg9zRJnoi+taosnXe4yVwslBLyXOg2f4FmhnjBTlscf0FVnaDY/yr
	3eZGVziiWiWte+clXjWHp3qEZNCa6RwgYlUpadkp3uShmYlV0PxdTOwiAue2vW+hypfpUrGxMNg
	SFEp50YAciV5z3txdmg9cZYyEiXBLVg8e5DsDyEchwkl+yZ0ZwN5mY7S0p6Qsyg67l6rBysskB7
	hPm98jYatKjmvKRTCRzvdcmPyp2FBXv8wpTnJKLmDvyVI8yhBfU=
X-Received: by 2002:a17:903:2f87:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f03f1b6f35mr335295765ad.35.1796017800938;
        Sun, 29 Nov 2026 21:50:00 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfcadffsm17082544a12.9.2026.11.29.21.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:50:00 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id 547DC4163B74;
	Mon, 30 Nov 2026 13:49:58 +0800 (CST)
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-api@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	alvinzhou@mxic.com.tw
Subject: [PATCH 0/2] spi: spidev: Allow userspace to request DTR transfers
Date: Mon, 30 Nov 2026 13:49:29 +0800
Message-Id: <20261130054931.2441438-1-chengminglin@mxic.com.tw>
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

The first patch turns the last padding byte of struct spi_ioc_transfer
into a flags field and adds SPI_IOC_XFER_DTR to set dtr_mode on the
corresponding transfer. The struct size and layout are unchanged.

The second patch adds a matching -x/--dtr option to spidev_test.

Cheng Ming Lin (2):
  spi: spidev: Allow userspace to request DTR transfers
  spi: spidev_test: Add an option to request DTR transfers

 drivers/spi/spidev.c            | 12 +++++++++++-
 include/uapi/linux/spi/spidev.h |  9 ++++++++-
 tools/spi/spidev_test.c         | 13 +++++++++++--
 3 files changed, 30 insertions(+), 4 deletions(-)


base-commit: 543bc7b4337302ae75119059bdeff6df8eb34b56
-- 
2.25.1

