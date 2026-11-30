Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048688;
	b=IDUHuLd5qJVq0tcVEcxwe+clYaeXZtKzzP5nFxmqyCGBy4Hbv1YTvLdCXOVQKW+PLHjM
	 wDoLkDGbNhJo5uzDFuj/9lzOVsxDve6fXxXyM9kFuL3aXMLxfQ6YJP7udDR4cY+BpgVM0
	 WoGZU8Ln6mPSS+Z+fgDR6isna3mq9pZcy2ANoRjSvO0QLtEOBtf0hvv2s/+HvzdxCmr6W
	 RsCu55EpWYDXrAWrsn1M3Im3iIdxPe0CeksQz7tshyhltQFBwtB2VfCPyyT9emVnIFkyf
	 EA1GkG0yptFU9Vdi9Ojqfc5z7w6fVdqfOIZxGgNkpjqSNz58p3129W+EyrHbhX/faRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3d0ZE6KvSgnJuJeRTGCDP+W6X5fff3xjYtSMSGGiXU0=;
	b=IewIFg0A+SXAOVDMNapumwNeuGDBA54YLFCXXL7CeyOVOgaAiVqX0oMCZDNLY9M3MCuy
	 8h7vgPK2eapYaIeG5FQX+CUXuQzNBsrB/nC6+IM2L1wK2aEYy64cOSvrfLMfQfCgzVOlL
	 vL4qULBAJZwMk0U2L01R3A7OevWubZQlQ48fhFTnibrbPUWlIEr2JDW8vhjQJTR7mxIZg
	 NkHqpBlYFkiqgORiZ0p6ombQcFj/LRe0CcFlelcDQ/9J9DLYj4t21Z4sxa3wFfFBHAhb7
	 1ioMQ/zQwLVJKf6zCAt3WEcNF4DqVzOml9AW9ALsZz5GV/UKE1Bi2ftqqRbDoWMulQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gE39XgTH;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13087606A320
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 14:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13087606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gE39XgTH
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491846221ffso9298463f8f.3
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 06:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048685; x=1796653485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d0ZE6KvSgnJuJeRTGCDP+W6X5fff3xjYtSMSGGiXU0=;
        b=gE39XgTHSlslM1YYh4IKKkuUWq9ubdBxbtrSfbiq6ABRtJRcVaWXZbCd2jLPI2zhqK
         LXzgqaDiuZ9B/Un+JkohBo243OwuybKXtY6bieu4L/2Ae6QM9nJenOBjANYakx5sLrUE
         8PX65tg0pVcPP8VkUTYwZ5Gs1GahWuOflhVWYeYSMUOak4Qa8FMdj/lxy03v62MCm8FP
         gACRHFw5btiDcaUeD9eA+jNuYWgL7exMrgVdyuyvVroQ2GsztIVoqnctaWk1XfLSLSha
         dOGcMjnrrJbofR7lJLfepuvNd7We32s3KdK5fHGxRlb+TKrce41c3aR9EDn5AsnSOTOs
         3pyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048685; x=1796653485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3d0ZE6KvSgnJuJeRTGCDP+W6X5fff3xjYtSMSGGiXU0=;
        b=l9ncye3dYnkBfF12CSuGDFcpVGTX5c6rh6edfGGeZOfWgrFP0RTp0pIluYD7bUFqbs
         iGOfxfFwG6Ynm7kLTfY1G5et6Dlsz7I6vr8HTzUcIFaXGA3YPJa9reNbbsU1m+5r0gHG
         JrOgfKhkWYPxscrfrFmOk+dOPaPc831CPeSXWMSxkQznOsKMQoqXJRPea8bLEugkqvHF
         0g7+TSV0+wOqVgzy9Q6YAagdYuj8aisucmwTURVU/JVJKbt9mbDfv98iSpFz07T3nzY2
         oyPxJaEsXRucrbIVQS99YR9OrRVda4oeO75Ebsetwdm6ccySelnOr0YsHDjmrDG/81eE
         9oSA==
X-Forwarded-Encrypted: i=1; AL+hErEyu2h7tneQwVK1m9G4q+Dn/vAvbgZho2t1KSiuzAKD7cV92PglS8EDJ4FTCLtK0uZt3toRPYZpXgA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EeooE8EI3witQbwEBGeLbllbAEiU4lriGW9SbVWw7+JadQ1bi
	Q4Sc9NOk3lHIuAZJC7gKivdTiDQ9JQefBkAZV7JFqOFhzgGgm6P6IxoOZvJgle2dodc=
X-Gm-Gg: AZFdTZdfRZyTXR2qq555+HdNCsgJB9bde6w0IjhDvrerxh+XI04ppCJgbZJCQOBVlyr
	FF9TJyqMLutLtGEq0KEZUJpL/aC3iFjzio4PFkxPnbZEyliKWEI4dXC2Jvq9badmQNRxKA56JI7
	dwisFnTp6iU/TchBHcM7s/0Uhv6Z/qGEwMBYPZwXWhhVz5/BpZmu5fzRq17GnJYtg3VsRhj7r9c
	iQpPMl+U8RxvfSFn+EAy/o9JOxn7Q9G7CubLooY/j9Bc252M2GhBbT9exQoed8yoqCMC3a97V3H
	/hpz5o14db+DxYgPcq7RahgX32Y1Gb6jMHdpaEJf2k4Q7IT3gmWebD9c7GKk20JUMF0A1v7FBcC
	2WFW4kdrnaD+cz2fmcMdW7DdsaXv1EER+dIhF9N808gu0/ORKiNQwHsCahI/r/FVMTTfZZnRSMh
	0PvEO1h1+226UAHOp8UDNcDysvzgAyIaeZ14ek1l9LkhYemFaNDpA5TLSPuavTYzUzeLv+d7upK
	gyNYfvgpJ9cXCZP4I9WhD9J2bcN7yphZJzJkc42E6UD9BlGTt+OjuRyok4Nm/DtnG147i5tpaNu
	iBCRPt5/VcTHz2NQetkEOe+870iPoK4W/+SLSMMziXn1isd8x2f0mvjqf9V+5Pw=
X-Received: by 2002:a05:6000:29d5:b0:4aa:5833:c0fd with SMTP id ffacd0b85a97d-4abb58ec23cmr38758326f8f.52.1796048685406;
        Mon, 30 Nov 2026 06:24:45 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:45 -0800 (PST)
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
Subject: [PATCH 3/3] gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain
Date: Mon, 30 Nov 2026 16:24:35 +0200
Message-ID: <20261130142435.1292201-4-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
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

HTE timestamps are in the provider's counter epoch, which user space
cannot convert to wall-clock time.

Requesting GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE together with
GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME is rejected with -EINVAL today.
Accept it and report the HTE timestamp correlated to CLOCK_REALTIME; a
provider that cannot correlate reports 0.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 .../gpio/gpio-v2-get-line-ioctl.rst           |  3 ++-
 drivers/gpio/gpiolib-cdev.c                   | 21 ++++++++-----------
 include/uapi/linux/gpio.h                     |  4 +++-
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst b/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
index 6615d6ced755..b05c5b8f374e 100644
--- a/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
+++ b/Documentation/userspace-api/gpio/gpio-v2-get-line-ioctl.rst
@@ -77,7 +77,8 @@ The edge flags, ``GPIO_V2_LINE_FLAG_EDGE_xxx``, require
 and falling edges.  Requesting edge detection from a line that does not support
 it is an error (**ENXIO**).
 
-Only one event clock flag, ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_xxx``, may be set.
+Only one event clock flag, ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_xxx``, may be set,
+except HTE with REALTIME, which gives HTE timestamps in ``CLOCK_REALTIME``.
 If none are set then the event clock defaults to ``CLOCK_MONOTONIC``.
 The ``GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE`` flag requires supporting hardware
 and a kernel with ``CONFIG_HTE`` set.  Requesting HTE from a device that
diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index ceecce572a52..efec7fdb20ab 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -567,11 +567,11 @@ static void linereq_put_event(struct linereq *lr,
 
 static u64 line_event_timestamp(struct line *line)
 {
-	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
-		return ktime_get_real_ns();
-	else if (IS_ENABLED(CONFIG_HTE) &&
-		 test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &line->desc->flags))
+	if (IS_ENABLED(CONFIG_HTE) &&
+	    test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &line->desc->flags))
 		return line->timestamp_ns;
+	else if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
+		return ktime_get_real_ns();
 
 	return ktime_get_ns();
 }
@@ -680,7 +680,10 @@ static enum hte_return process_hw_ts(struct hte_ts_data *ts, void *p)
 		return HTE_CB_HANDLED;
 
 	line = p;
-	line->timestamp_ns = ts->tsc;
+	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &line->desc->flags))
+		line->timestamp_ns = ts->realtime_ns;
+	else
+		line->timestamp_ns = ts->tsc;
 	line->raw_level = ts->raw_level;
 	lr = line->req;
 
@@ -1176,12 +1179,6 @@ static int gpio_v2_line_flags_validate(u64 flags)
 	    (flags & GPIO_V2_LINE_FLAG_OUTPUT))
 		return -EINVAL;
 
-	/* Only allow one event clock source */
-	if (IS_ENABLED(CONFIG_HTE) &&
-	    (flags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME) &&
-	    (flags & GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE))
-		return -EINVAL;
-
 	/* Edge detection requires explicit input. */
 	if ((flags & GPIO_V2_LINE_EDGE_FLAGS) &&
 	    !(flags & GPIO_V2_LINE_FLAG_INPUT))
@@ -2319,7 +2316,7 @@ static int gpio_desc_to_lineinfo(struct gpio_desc *desc,
 
 	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_REALTIME, &dflags))
 		info->flags |= GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME;
-	else if (test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &dflags))
+	if (test_bit(GPIOD_FLAG_EVENT_CLOCK_HTE, &dflags))
 		info->flags |= GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE;
 
 	debounce_period_us = READ_ONCE(desc->debounce_period_us);
diff --git a/include/uapi/linux/gpio.h b/include/uapi/linux/gpio.h
index 5515b718886e..eef4e388b2ea 100644
--- a/include/uapi/linux/gpio.h
+++ b/include/uapi/linux/gpio.h
@@ -67,7 +67,9 @@ struct gpiochip_info {
  * @GPIO_V2_LINE_FLAG_BIAS_DISABLED: line has bias disabled
  * @GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME: line events contain REALTIME timestamps
  * @GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE: line events contain timestamps from
- * the hardware timestamping engine (HTE) subsystem
+ * the hardware timestamping engine (HTE) subsystem. If combined with
+ * GPIO_V2_LINE_FLAG_EVENT_CLOCK_REALTIME, the HTE timestamp is correlated
+ * to CLOCK_REALTIME when the provider supports it.
  */
 enum gpio_v2_line_flag {
 	GPIO_V2_LINE_FLAG_USED			= _BITULL(0),
-- 
2.43.0

