Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513380;
	b=DOhnz79UB3RXxjc0mjhuI8VrdTGsjGXeTI9uGaceoZcUl3xiwwUn5nZVFgdD2ksIPlCA
	 lu9DCekjTjTFOUvL7flrf/VwIb/2dNL+A/AgqsoqovFBE3DwRj8RUo+p4VmePPFxu0uHn
	 se8hJn+hNNMNmOxKQB7MRSdlOJvWlnzO9bTX7fvcMF+y3h6YHNwW1jmWgDDZayxzAw+TB
	 zhmYbYKY04x6SrSIV2mBE3tg85L43VHDdUKh6UDAdf+AYuSXItloeVduVefbN9ExUIwUp
	 9VBkWluPCPo3ss8CmpyYp2gxFrg8+NCmgaFWmy4vudDJDYXTyaaMnR/m9VaTJQg2OGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
	b=hnw4jLloGq6X2Tufs1T/Y/vWyL5MI8/cu/AibGBVJDXyZGRr9KQiQ1c4vLs0w4cUp8XG
	 ghxH5tPVuBQGAkQztvaYg6YugFUVBkwFIArEmcKw/iI+gfxyKC8zupzmUWbKS/bo3CSzH
	 p6PNVG8xoK8PtGWF5wbumiT6I5OKOSOVV1s5rEV9rZnRmoGVWHdfuO3awKWI6DWJ5ufF9
	 LE3Afvn9VXyfXdjk9NftzY9sRXlIUvyzo2p4t4X152Zcj6G7MqMfW2TxesJ/585C5g0E+
	 ow/oRRSmpjdxRsSpp6b+m96IFg/q5/gXKCPfc+K5Oeps6uCpy0JHLPHOfdv7xf7yumA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6DIvZIH;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43894606A329
	for <linux-api@vger.kernel.org>; Thu, 17 Dec 2026 13:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43894606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6DIvZIH
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so5268265e9.1
        for <linux-api@vger.kernel.org>; Thu, 17 Dec 2026 05:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513378; x=1798118178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
        b=T6DIvZIH11/GJnT8n9r4uYcLYiuGebsGilUAIoH6OBUB4uA4+egklQpbTj0fo0qFwv
         oZQDPeacrfFvEVF+x7E5Iq2Q5VxETI9kGcrzotYvI0V1R69XhkfDm8klhao6V4opeSix
         Yy5ad6aGDzVtaY7dNHs7K8duoxEX3X4Xy5UBIooRyGsYlWdQvRPqddSrZ137nwSyyfPW
         E7dUv7r7Lf1bBJS3mJ6lSXOVt6BRswuUQ+T1Qs0+UfQxoLbtQGg5FKpDQRaPkOQYb093
         h7OE+DC2bq5+wSkL+g3KkiyCFZLZEHpocRIH7wk+oXXWMINFvbrshAp7zky0T8xAaUFI
         eHZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513378; x=1798118178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
        b=VDCwucrtjT0nPKj+Rfg/bnJ2bWZqf2sZbqsSE5UDSaqZItwBHsghjKeLPeEgTCruLW
         UqoozGy71vwpQQRoYDM9NBOd5Y0dIf7xTHZnwYrJT8MpcbLxpKftHPNyGL8L9vtOYu3F
         SkMDdldqI3mP00tkG/elnEmImbgkCbMUfXYH8oLZP/DKtwpo05aWay0IOXGCpBMh/2qi
         sLU/Dv2WVLGukRyPZwaBz0Lk0qIxaEa8WPJCOM8r2j3MtlS5yMhdBLbTl34MF48RqIUR
         P9S+sCq5Ro2US+hndz1GdJEgOH74qnlDGWZClEqkGviHIJHdt1sKoJ1LUq42vuntACDK
         fnGg==
X-Forwarded-Encrypted: i=1; AL+hErH8NH5wBVk/nwydFCwbicPEFHmSNYBbUy4rNcywVVDuGejIyKdDw00jsJfEJNIwBJhkrSS9zbW5+eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPlas7/y18pp6kYYTokGdegeIBDRn/o4kdgXDh97oydhDaSYMx
	9s30jXmLG/r91w+5EsAWsN0ZPgiDZjTs+aXR4FAok33855V424tNsIdF
X-Gm-Gg: AZFdTZcH6PmV6jeI3me46/pONRv7Eb4nRA5P1DQF+gtk9M5pDfw8pS5g88k/qxFhB9b
	MLBI7RgbnyhFQTbYAQSsDmGPCODhBMqXfnGSqo0JwYVM9Gi9Ghau+xT2t0b7wAZ2xfiZx+KSzwS
	ZRS1jMe08SdXKdhHP7szXZc9XUOy5ImssgKO0w0r7Osw4JgeHc2H+k5p2KMPVuq8MaBytHQPdc4
	KWCd7XShmlE77NKmzLoeuEPMzzCySRCiMZFs/4hXIpjseGaUU8iV11RY0KXRo4vVttSxwBX3rdB
	hNXy02BDUITJWNGcSCqbEsjHq4hHGpxvzdjbhrbNG/t18aI1q/svb0zutEfpXQy3paWP/LqUziL
	p7dNtcUGr5jtSPleJL6xswl5XCEAdUL++GE0ucWfeHA+rItgXrvChexZM1faQKOucMlby+QNpxL
	/G5VzVF91rzXEXLdx6nGXBz6t+wPK90//XU0AFsRyu8SiBqPj8RStCvw+9ZcVW1BbOV0yD+Egjb
	VpPxsA3fCk8I5khfYHG7dotgAtFfVkOJj5taFnJn/trLv2ZO/XG88QS6A3uxkzOOSX7FvBcycS0
	fHlbs8ipOOESdHNa9oMNEVdpZaoJqnu5bYfMn/aJmp6ZAduucHZS7/N20m+bSomOl5ktlIOjVIN
	EL/Jpuxcv3mZeR9EAcF+y/hFoeUeKsBA=
X-Received: by 2002:a05:600c:5246:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bd9dee8b68mr35861005e9.0.1797513378347;
        Thu, 17 Dec 2026 05:16:18 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm199797395e9.5.2026.12.17.05.16.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:16:17 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Bartu Alev <bartualev@gmail.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: Re: [PATCH 0/7] platform/x86: asus-wmi: expose the firmware fan floor tables
Date: Thu, 17 Dec 2026 13:16:16 +0000
Message-ID: <20261217131616.694807-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com>
References: <20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com>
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

On 11/1/26 10:46, Bartu Alev wrote:
>  3. Registration API: floor attributes are added to the existing
>     asus_custom_fan_curve device via devm_hwmon_device_register_with_groups(),
>     matching existing auto_point attributes. The with_info API has no
>     auto_point channel, while hwmon.h marks with_groups deprecated.
>     Is extending the current group acceptable, or would you prefer
>     converting the device to with_info with auto_point attributes carried
>     in extra_groups?

On the with_info question: the other hwmon device in asus-wmi ("asus")
would convert without any trouble. It's just fan1-3_input/label, pwm1,
pwm1-3_enable and temp1_input, all standard attributes, so it wouldn't
need extra_groups. The fan curve device could stay as it is.

I've just done the same conversion for nct6683, and I'm happy to send a
patch for the "asus" device once this series is in, to stay out of your
way. I've got a Vivobook X712DA here to test it on, though it only has
the one fan.

Hans, Ilpo, would you want that, or would you rather leave it alone?

Thanks,
Darren
