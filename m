Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251483;
	b=hf4UG2PTiRSA9J1kp6m7ojmb4l4I56fOWCH/hvZOgyzoNnbcDyJ+PFjJJbOpY7aw2Kyd
	 o2n5Soyg/wARmU3ytU1j95N2JCpt6i/aZAE1RMQO4Ygwn3irJCejrrt6Q732Nfezg+P0O
	 NGytbqaJN6s0t1SVmdKfnwlJ2X7d+KSYxAyW4oklEcdXv5l4ScmiQ0touMzZIgLywN2mS
	 kL8HUAMrHM25uCSK3RYBdZAIUUjEOZ1GANXsww9rgAt3GDOsC81y6tG7JDc4zFG19nJsh
	 IHp/YItrM99xygh6YumjP17VyjpphsyduOchlx1hW9DzkKBxvqeFHyXAWFOKSc0OtXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=aXUc3QrEgrFbO6wWchbSEqP+lx3zrfrfjwxOG7P5aFQ=;
	b=kdePf5RVoRmPAQM/Xv19ynMpO/iPrPDAutOCuDjdhpLNhluvnnJfqCITaKfT+ubPVdCT
	 MJBRDDIZWzduM4Qn1pGzLhTbrgCl8FMP+AbQ9WPAajdFf/5p09EuNbYuXOw8EvgtwavlY
	 F7nFFVeoDsfhTwyC07j/kvrYZUgIeGrvJKzz6E5F0bJSvERhuxzQuDX/x7DGZo/xcgGjL
	 ptipJbROdN/UyHEkAoKE40YDt1xW7ScSMIzLPslMM4kLmEzm5W8vDvfhxGp94vsbmP8Hr
	 L09oiJgO/aUI9AQIL+oWU+Jf1gpvPnEKJ+kpWUcE45ec10Nc6M5z4JRMvQ7vlZX4Btw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c8hOWJRk;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880B7606A32D
	for <linux-api@vger.kernel.org>; Wed,  2 Dec 2026 22:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 880B7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c8hOWJRk
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a3f0c460cso4441004d50.1
        for <linux-api@vger.kernel.org>; Wed, 02 Dec 2026 14:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251481; x=1796856281; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aXUc3QrEgrFbO6wWchbSEqP+lx3zrfrfjwxOG7P5aFQ=;
        b=c8hOWJRkRIyE/o03aj+QsmmDwFGPbKMcNJpKIVMseE6Z9HJ3icIXYUpigZwlBvxfg1
         9axXKRSz7WUfBNYZfIJZyzS9JcBkYkwvoaonqGzN070FCe+2rLHurpw9xrwfHAqbQSB5
         hJGx5qHqk1B/hao1GyOZ0TADNAp2pZZ6IjMFI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251481; x=1796856281;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aXUc3QrEgrFbO6wWchbSEqP+lx3zrfrfjwxOG7P5aFQ=;
        b=HxFZPQhfONPueRwzrakg9yin+ri6KCSDBIqjTrFd3r9bBCPKONgk4TJzM/Co7XQmFX
         ih1nbWu2y61sE93BbYqVXVYh1AJ3lQ7vA9OS28tEJ5YQcyUxMuaBc0oFskIU0J57gKwz
         wC+UYuQlyF8KnfZ5bcfwJfeShwdxj+F80XbyZQLos8gfJS0WB8eZNKEtUhuD4pIFcCq9
         Y9opwNT7qBngJgA6+RQApTEYqW8jmcxXyisDz1wqV50VlKD04HNNvxeI/zuitdALsCVf
         slPA2gfV0tjU8s0TCE2vEfMo6P0d87DjBvWnDyqb67UOdE7EqCTXYKPT51rVbbRpl1Rn
         ANaw==
X-Forwarded-Encrypted: i=1; AL+hErErQgKMVg7Yzvxa4qjsQFGfe41EvS7RDoLDgx5WePSrC7qxiujfG6po9OspeBn62icmtbkBOfqsHmU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DxnG8GLPf51ylm+qhMdPkeykqH1oTK1PKFH0I3H+DHY/saeGL
	N97dDUcTR7Q49ZIJoRZcDRgTXq9t7XofP4B8FfUzHUfkZ8DKRFGOjwIAhbcVAu1a7RE=
X-Gm-Gg: AZFdTZeRU0RHx/po6Hg5uHh/ka8uuObsTdOzOk0JRtFxgsOKd/r+YBPcwGYkk4YrO2F
	G89/zTu9G9jXPrqU+32WomPlqs0SoJetJa6vDjr3YtBulr367GaPbd1teu86IqbCLxbk6P3mjtW
	GtaQ4cqXnEmcez/4J1Gij1EtWmoK0H27YnJUePmHznWsJ++E2s3DIwYiyBmLs5mu6Z9N9OHHfjB
	8gDlb+okdGcQdAcQwUnSFXpCxwCTNTsRL3qXCCWrIgR3h6u8z294OKhM8TPg4RyskMv/58y3wzj
	P/kyLh8yk0F+EeOAy6a+FsLcfC2jqWTnnoGfL6ZavxUpXzOghART/rgunPIUUIQvndy8p9PwpKB
	xAYiHpljb1NuaxzAzs+mGra0t6y6hw74qII6OC0J7ywruwSGmUmB74ympKXrWtyufZX8LYUbwxZ
	cQTRCc5QODDTP/3exkXLztKGo8x5o3/p4QPq5HC5ABM7rdcoG2LY1LGTacHTHec84ZrxI0GIzAJ
	fnA3r6sOYLXTYGcV6DT0xnymalyaq7m8xGIh7PK3F+TD/YAjBr1yZwx4DtypBobUQPxM8j68HdW
	fo/yyi4akFI3XqdIjt1lF8szM/QimApZLg3xLeHlUo52crK5yVPh9v98g5XXrR04dKXAw7uYsv9
	9AOv8rmR/v4IIFes/GoEhfZXf3QW0tSISfCkyo+7zAk6Bp8cT5mJSTcELedQhB8MbxbyM8lS9/a
	ddRyKpcrtEZ5aVmC3dlWNm770AQf2bgAVfWyqjIlogaA76hTM67nivrCuzeJnLlyV4TAXDuq/0A
	SeVVxopJsyGevz2dq32Y/A=
X-Received: by 2002:a53:ead2:0:b0:67b:fe2a:42e with SMTP id 956f58d0204a3-67df44c6987mr12589551d50.154.1796251481473;
        Wed, 02 Dec 2026 14:44:41 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df337bfd7sm19375258d50.15.2026.12.02.14.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:40 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:38 -0800
Message-ID: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

luo_ioctl() and luo_session_ioctl() return -EINVAL for a command number
outside their ops table, but ENOTTY for an in-table number whose full
command does not match. That contradicts the errno contract in
include/uapi/linux/liveupdate.h, and it means a program cannot tell an
ioctl the kernel does not have from a known ioctl with a bad argument.
It also makes isatty() on a LUO fd fail with EINVAL instead of ENOTTY.

Patch 1 returns -ENOIOCTLCMD for out-of-range numbers too. Patch 2 adds
a selftest for it.

v2:

- Name the command numbers the selftest uses, and drop 0x3f on
  /dev/liveupdate, since it tests the same thing as 0xff there (Pratyush)

v1: https://lore.kernel.org/r/cover.1796194107.git.chris@chrisdown.name

Chris Down (2):
  liveupdate: Return -ENOTTY for unknown ioctl numbers
  selftests/liveupdate: Test ENOTTY for unknown ioctl numbers

 kernel/liveupdate/luo_core.c                  |  2 +-
 kernel/liveupdate/luo_session.c               |  2 +-
 .../testing/selftests/liveupdate/liveupdate.c | 39 +++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)


base-commit: 073b7942a9a5998875c2e65a4c243212206713c2
-- 
2.56.1

