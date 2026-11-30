Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048685;
	b=NVeTsIiDq3MTAtKIVA5pO7nk4P4UDBPFQyDWognLUaIHR7y7GsI1jBst1N/wMVZBaRX3
	 pELqiTxB/9YzHuI6lQQZXI6N0xgG0tawy/cbtFQvFCMmEghv/6b2Ig3muu+rEQDcAXI9b
	 Cm1Wnc5htZ8kI45bWGh5hxAQElZtiaOzjhPUxbLRBJZH2jYh56+PYxcJCb9uBs+IzE6SD
	 HXBYeGTkc8M9BaHpv1DXdBpc6rObhbziKhJDTfPQz8gdGknd1Mp1f8pMs35nYjJVKyoxg
	 hwszzDz5Baen3JQ+uO8SP7Vyjn5DsJVCMaMAzH8BkcOOsYZL+HuTkETvsuWIKbTrC4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
	b=SqNkR7DXBEtgGUCli+koDmCHVN0lexy8/dUSg2ngQcZTCRterl98sBzQWxqn5OnhDdcg
	 OYSRYqMMDRX289m+/XzannesuL8mSR2FYbCjqz8FsbdILoWnMeZcDnSHeDu/c2ED+XlwR
	 gSF1IFO2D5jZSRA4A9ueSM/zCCu+gtTx+srSfXY6OGd6+aQS/qmWh+0bbwvEjfagiLqwi
	 kZ80+wvRyfmiT1suPUdi7Bnkmh/UxQYMgJRLzStRYSaT/F+eiUGE20qwCp9/fn9JF1wWG
	 aSQ2n7W6OAnh/pnCojreFp3B5qky9GmHHy5Tv/ZbpkyNeV+11pcVEnG6mIEj/54w0yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=My91wg4k;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E861E606A325
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 14:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E861E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=My91wg4k
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so9055509f8f.1
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 06:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048683; x=1796653483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=My91wg4kbMdBjn2sVl3gPHijmuXZP1aQKJgbmS6pyPJp6UlDmOLsOHGnes5IjTzTUl
         GXpgvvgzNVjlddz8RGBWUGiHrWLA/h7izLjHNURP5ygyRflrCIHS+moJ6J0o1vmpnzoD
         5JuoZmFlwgWb4ndNQwY9VJ7Q+o0sabWsqJFNj6ypc0g/1AKoC0b2h+nGuLJT8qBQXvT4
         boo6fZGwLPVy7l3gRKVE00U99t0pbw3OUpJUcHwbfAw7dYVkQQq9bKqDm4BCXTLRTLZF
         f6Z1LJ6h0tFomQAZ8DBkBI8rKC7nORrEAjTJDbVBn+qjnTmuHbUb87tb82JOa2sBgRRI
         M9FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048683; x=1796653483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=eXMlpIGD8PXJUJrxG5Xo1u3ZHYvvei1Ys4y3wmZWYnEzKLXZOAyudyAwLJRgm8ktiw
         gTqlOJlC6AGVizhZT/Ulcnk12mKuXh7fxkZbqIQSlv2BBKnUY89trYgBIjeyjUslji0d
         42RzJXYzwSfStN2wOJVTeECtEtm7BF2dxe0l5OM5SARXyDZpJ98ud9p9+9751qZH5g/6
         7n9AnJGMaTaZUTjy6KSFkLrQ3usqKT6MBn63I43q/j0fuz4B7t222evQGmgVg1KXabW6
         X3dDME5illrfKsN/PAdbklld0tL/1zjm1z2p95y2N28yrYikYJwnt6TR3JLyCUk4w2C3
         GtXg==
X-Forwarded-Encrypted: i=1; AL+hErG5vPLL4/uY7IoXcJIhxd8aOr+bZFOwXyUMB2/uvxdv1DspRM98MljsaJkf0h5I2j/wNt8LdiTmdSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z++oDLntLaA5upD9hn/0YsKIKwT8rvNeKL+OmKM47fF98IX32ua
	lxyQoQIEiURhTZ+d8/e2wANbjEhq+n8XAmG9v+O7aWfIr3qqcsHrAU8m
X-Gm-Gg: AZFdTZebOM6wuGpmvV5rYgEah2UaVrcyO62DXFBwQ2DPPf0nQCp3jPf5z44jfKgMpmP
	fhbMCzmJO2qnbcZV+GShiDTzKGdkH8/yDy5RYIR5rfy484RBuZzrroqctyeW2uIs5yy18EJxXdd
	v+rDQI5y9UZiejuQdkmnhJPSMo9DvmeXhroSLhZ6NQH5j9/PreJvuhIh1oiiOd/NjcOb21Yr8cC
	tQ9EwfQjxeEHarLpBzKcMKqqHqSHkWl/sbnnz8cOoxdSSOC0EaBO4P3wEKgTEmsCujHeNBtEMst
	w5UNho8VJs+ww4G+jAim8skAIB6ziX5mOdwQiI9dspnyPZYBHBsFjDoDF1xx6vdvI0JcZrQYRGR
	l8GaqrzqZkOX5awAq0ycKT+VuTL0A2ubSfgTDfOJlpUhP3HBeuQEP5LH/V9nIAnKQoAC+yvpaoq
	f0bUVheGg/xWB9tJGjPgAYlJz1+c4hyB2a8XVpnLjJ98MTPOemUKLGYl34Rk1v0i0AgDrFVxRym
	MbGQs56n5SwXNQnsm5Cb1cjziWidpAVsmV7MfDvHwQRujq2rowaGI3Bc6pOobPjI4hC07CUNSxP
	KMSaCEUTdnSpkI7PnoVr7AVrNOZJUswH9hXDuFW0Hw==
X-Received: by 2002:a05:6000:4617:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4abb18cbe2cmr65427289f8f.27.1796048683381;
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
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
Subject: [PATCH 2/3] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Mon, 30 Nov 2026 16:24:34 +0200
Message-ID: <20261130142435.1292201-3-eli.gavril@gmail.com>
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

The GTE timestamps with the arch counter, which also backs the
arm_arch_timer clocksource. Take one ktime_get_snapshot_id() per FIFO
entry and subtract the time since the captured edge to fill in
realtime_ns. A single snapshot gives the counter value and
CLOCK_REALTIME from the same read, so no gap between two reads biases
the result.

Leave realtime_ns 0 when the snapshot is invalid or the arch timer is
not the clocksource, as its cycles are then in other units.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index dea5f9e79005..72ae7bbbb295 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/hte.h>
+#include <linux/timekeeping.h>
 #include <linux/uaccess.h>
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
@@ -722,6 +723,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -739,10 +741,18 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 		pv = tegra_hte_readl(gs, HTE_TEPCV);
 		cv = tegra_hte_readl(gs, HTE_TECCV);
 		acv = pv ^ cv;
+
+		el.tsc = tsc << tsc_ns_shift;
+		ktime_get_snapshot_id(CLOCK_REALTIME, &snap);
+		if (snap.valid && snap.cs_id == CSID_ARM_ARCH_COUNTER)
+			el.realtime_ns = ktime_to_ns(snap.systime) -
+				(((u64)snap.cycles << tsc_ns_shift) - el.tsc);
+		else
+			el.realtime_ns = 0;
+
 		while (acv) {
 			bit_index = __builtin_ctz(acv);
 			line_id = bit_index + (slice << 5);
-			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 			acv &= ~BIT(bit_index);
-- 
2.43.0

