Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711010;
	b=ksUZShbND30+SR9SYJOP09L1bVSIeGz3AN2QETuWHJ5PeDiuVusOceYkbL4RicEfAAtj
	 iPXhu2Bx+m28zXGyJsGmgm0h+0HjGJbj6S+empGTPUsas9NSfKxevXkn5e9mXXoyiLjGR
	 8AkrQ9X/ABvgi/LvXmoRYkQ1g0H+okiDbv7i6uGXfRjjBe5OfSeAoI6XJexYRqk1KO99T
	 FghG1fYdwS5yLodZV5X8yLEyQME0AKBVD1dgcRG6bNeU30jBBOoj/T0oHO+lI31EEEEtp
	 /v8JlAT1xlJrmfuvVsXixLv7u4fPUTM21f2MjEjjmYHUKH5SXArfwfgcP8NBLfaKh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
	b=WXY4vdGg3ZOxZGzN5VnjS+AXcF7buDCqt7G4cweidwQA3S0zuwcWXuwoaOMPeenu0Qeg
	 QZLyfRLwS6cdvRF2hvbU47osJWVq9hWMGXg8InEv2Yt9927J28EvEdeZDr3QDBftwtchB
	 3Ihpe4quBRBRhuzuqcJYMYoXLosAXUvPtKsKKbcpIesD9dwv5k68SqGD14WYUo1QFb9jA
	 FiIss4w6MUkTkaGm6/9PIcuIdd/u//lj3ZWhh9cKlxYyk81s6PoEW7fms1e//rq8MaQM4
	 pwYxx6kZiE/QxQR/+bS+N92/ZR6us4C4hG4hHdcEStfhGDQgav7E0Y/1Suw9h0MNlIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dDre5UXo;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8097F606A334
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 06:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8097F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dDre5UXo
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b5981c4834so37260737b3.2
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 22:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711009; x=1797315809; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
        b=dDre5UXoc7kdjzWFO+DHHFLXQ/RHiXTN9geZOxlJFqiM4+IkaoWNNjgUokygZvB0wR
         +GMIp4KosFLm1i4qp8J4QdBSIIrzM35h64a7IYPrya/9jOpsS/UdTZCp0WQmKlVprReu
         XT05/CumtTRRSZwE4Nbb1tpvD2DOH6hiQCONw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711009; x=1797315809;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
        b=o3lo5nlgNeR5AjFJEWgxhpaA3MHV8iE9S8bIdzd1GAB7DnTMkqwVfdX+mbWbA3m8Lf
         bnrYR9K2rbv/na+t2ZPPEnz8VTBf59ixFGmP+6v59cqJOFo7GeICuLyNXJtx8drebxyx
         bgl4bbLoE746rpYXJU5DFrWZx6E++cM9k31DjH/6cu3vMu5dAm8nOYLcSNMshNdUiXeI
         dvaxM+YlVwI2nHPgqhnofF1g+SX2NBnXAsG5AzfjshxSinkIRKYN9hT4dNTqs2asnEE+
         28ayIR4l9iXc0aEJTvhGQDFrOzDPjwXCKjAQKe8wMZzItL6JStG+JMPVDZ+6yClLDXi7
         7ULg==
X-Forwarded-Encrypted: i=1; AL+hErG5JgN18P/OXQ69Luu/4z7z69jCh+Eh+6+KaCnBgBZ4NOZ89jt6n/hqjpJAOe47AgRaXyGxXzCjaNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDy4k4utUXea7TT6smN7Z/sFXSOIDxT6/2yROJpNLyjWIB5fuR
	/AY5FG7IYdrhR3ooVs1U6yCc2z0yTriRNxx6wrFSZ+H006I8ju6+eAmN7UVTgzCaKrE=
X-Gm-Gg: AZFdTZeuM3OK6NpFs3flL8NU5qzsqHHHfDI6jGiSJvhutgRa+H7LVq2O6iSW8uj9rzu
	h9Ej4M/qwgvVw4rSZYcvX8Fl9HDa9ILxYoYy+V6qG/Bw0nmKmZ8p7HBCtFJy8q+usY8EtPkGJKz
	Ho8p2a1dB8wCUUScRhoz5u4v2YG3dhMc0eiPQTF7nkNtL7+peZColUS9dlsuER2Lm+2/yYIkHXu
	pb4udx0rNH+4ah/gXRjt1N55IUcdIaRQcbhLhL7k5+BDG9dd7hBPGYjff7xkitHYPF+mq0UjUNC
	M2l0nYJoOa+C/TcJII4Aobs2BDEyeAonbMZxNVc/hlEtDth0avxvcMdml5yP8kcbhKqtyiJQS4b
	x/oorGX7jzF4ystIeRf5yd7V8kbt67HNHb2BCi8qadrNDQB7zSPBf5CadIL6KopeophAkRWUe6B
	8cPNpcZaYOSVa1qN1W52cv9UOCfYuV3nR7MuPjZO3ZDpkG60zjMRiYq6g9Vz80xFHpOR0wxYDF4
	YmEXmYNTN0Vz5XZciwaFGNiImCjv5v+GOem6LLDYQRRQxBF2fyyte+7dtHVLBfv6owYboKfe0lT
	TpN1gWBfXY/J/FuNOX9EJTOFoIkXVhaYd9pLilLj5RlXyZSt6h11OdrDXb1rT4Loa1DZzlDCEQV
	UgovXPV0GtThezg0fPcuN7xUbQGE/Yk2phrENjEsaG8/Jq72f0GsuS4cjUfvlZLG9WmuWu95hCn
	TqSCC4KfnyA4Ww5gjQsf/O2WwBOkWpMQgKQ7PGwg9loPcFnC5OM7TMlrL2Z1NL/7BMQZ2yLorc7
	xUwBfdPcn3cDzPDxlZZJNE=
X-Received: by 2002:a05:690c:6182:b0:8b4:dba5:f101 with SMTP id 00721157ae682-8b660d9a90amr60488027b3.52.1796711009508;
        Mon, 07 Dec 2026 22:23:29 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm56369057b3.8.2026.12.07.22.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:28 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:26 -0800
Message-ID: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] liveupdate: Check the ioctl number before reading the
	user size
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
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

luo_ioctl() and luo_session_ioctl() read the size field from the
argument before they check that the command is one of theirs. So
another driver's command whose number falls inside their ioctl table
fails with EFAULT instead of ENOTTY when its argument is NULL, eg.
TCGETS on /dev/liveupdate.

Patch 1 checks the command before calling get_user(), as fwctl already
does. Patch 2 extends the unknown_ioctl_number selftest with these
cases.

Chris Down (2):
  liveupdate: Check the ioctl number before reading the user size
  selftests/liveupdate: Test ENOTTY for foreign ioctls with a NULL
    argument

 kernel/liveupdate/luo_core.c                    |  7 ++++---
 kernel/liveupdate/luo_session.c                 |  7 ++++---
 tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
 3 files changed, 24 insertions(+), 7 deletions(-)


base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
-- 
2.56.1

