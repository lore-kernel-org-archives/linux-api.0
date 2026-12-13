Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190298;
	b=PZj/HtLP8ip05/oW0InKZs3SvE+2FcNaKQ2ZAmGpgjnx9FOYvE2ZWBFbN+AdigRKhtYs
	 2bbf+umL9dGfe+2jMj2brtrnpDrkzPltgQcbFeP5k4nXqWRuCKC7Rh0F+EU167XL3G9Kt
	 9fpzUE5uGneT7A54YA3IoRWN+B3LIv503QHrV528H2j5ApTzErQerdzT7fJ7qMPJVD44D
	 jb5MSq/eQ/eY7hizOiQT3A7fyyLZxU8Zf291gcxrpKVVChP0emV3Ci45Z4m4iQsUvg6BX
	 NY5RfiHHBtti+aYEf9zrG4G1zlUjZVQhYH403Bnhi4NyOxckVxLKsjpVD/dlmszeBqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
	b=AbTwpyMx6ZjvUSiZzvd3pd0P9+tIPiHQq07wJrA9P+PExCFu/tUOktr0cE3l8E0N87mi
	 UoqHtN9HkTEHKQPpmWBnQjgOW/9BxAJYqTo2Ud8DelNFn7oqegKklXAIlXnYE7sIjFZl6
	 v9kT76Fsf+N3ImLd1o3yVzqxgvmVvrFnfFX5AkiWOFwvZof5RZulwl0+XwOLXgBfJHOtb
	 9Ij6UrZOzcigcEZO4+nOcuHJNsc8INh8Ih0v4KKqkqVAipiWO9mT/HkY2sT/8jaP56qKI
	 nVXuoN6WiV9vjGXUNiFAhNDIe1QmC8qfHjtrRRKyidK2MA39ehwi/8n+cAoJDh8AkoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ1+Dwlf;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CFB606A32C
	for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CFB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ1+Dwlf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so31218745e9.1
        for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 11:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190296; x=1797795096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=tJ1+Dwlf2J3BnVTfru/jOszTiApwRCWTVeDAXM6/6+Oh/kLv0nwM4XrPuBQIB3YU+M
         NOej+G+HDmwif3EEMdzdveXbODMrSeU3Hw+l71L2Yk6Rs2B4aLmljm7DzDrZhQDmd2Pq
         WoG2yDj7nGUDM3S6TlGfmbE+QBS1Zzk4vAhuh+xh1QCzGMq9yXepoABOFS1bWAS5Q90R
         /GluXcAiP4zRvua94L/LP0b006K6R++WY5lWv5RGxm0kkpnrX62cBP0qdY8wpvfuDrSf
         Ih0Jb0mXEb7ASraXNgdFLUK7h8gVgFFCGVDPMpd0QIDnPAX5fTQQkf/7VSE45CCEtoKw
         Cvyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190296; x=1797795096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=TSCBPGOSjLJP5QyR6Em1AxMGFszvi5CQT3+jcn4xE3Snk7FGu8PkbGknZ4HTYCL/Pu
         I6laSpFwwzo0VKKCJvWG3qzFJyU4ENkXGJfBnI3M1xjD3KNzcqzt9XkERJVzb6HxGT8r
         1qHXTDhJxCtbOyAyMnhEkLMsJRUPvC0c873R51XWyvuXmI8AbDG6TDxChliWWYORqzhw
         gkgnEX6S46U8c1GBlb1OsN509zHQp3pcPFztWWj14+vOsTALSltkAMQAISblO2TIkify
         QG+ZjYDGD+V4d+GrKT3aICv419CUaIDHqtNyOdPUb3tloFSBrGQ3mHOV37TipDk8TKrK
         pumg==
X-Forwarded-Encrypted: i=1; AL+hErG5GZI7lmGeOGBUMTLIWwoOy6sobZfkcp0TXonEIfSJUA+SElcMranCaMn9Vgl77Ux2MR8GA7RqcwM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EKRgF3QYRIwHtwslGuqh1wi3KPHqeC4L8hT3XwTux/g0i3NPa
	aQp8pfR3xZHfZcM5La6Rp8KXS4hg+6CPIF+zYubvorGAkUZ4DTJxFYyM
X-Gm-Gg: AZFdTZc6mbplXrUu2ZXcm+Cr5FUn7KqnFOEo/KQdCipMj1F4vsLvH+CrMR0aVhmOb/r
	N1mP+hzXG4vGdsLSJpJpnju1NaHvsVWsMNCBbQWCNsY5rs3GN8OlsNnIJY72qGeVQcYKgA/Se2C
	RGffO1HmhAoUcA+lg+ZxHAKy4npV3p9j0lYGty5R466f1qautV7Tlmx2RwzEw8kc1sTWrKNZ8dc
	7FE9Q3DSlEz3P9mrETK/LyNsh5e0J1mxAzDVIuXgjg58cgIFFyPBtkrl7tmEnZW8beB4vw4Ngfv
	RVEo1pAynBci4/YDcM59II5x+px+BOgycb2kNyDI0w7zIN/XE/EpP2vuv1EkeeDiGzSEevb7BSl
	MEyJ7WkzDbMW2zJCvIEcbkRDYxikuHt6Ecw8HQ7N43dKS2XBJHPOYBbbL/85KwKV3XEqzR4itI/
	/o5edF18cRE8XQAkMjKf8D4ENKGOFKqSyL/u4OZ7JpFpx0+btJXFO5bv4w9zUJ5xS4lSF/u6AqF
	5ZrlulU8kCUHU5i5unDqLv3oDnkfFzRqjCbX9eOthGLHwMBVLk0Hn7bM3i90lCgtHEhJO2OpS0y
	3cLDmqUydpaIA5ZVAK+FYqY7tIVQilfUrl3dKNWjuHP2mA/UtigiseIh2YJ8uHejpnVYCmv7T6M
	3e8Cc
X-Received: by 2002:a05:600c:e554:b0:4bd:8348:62c0 with SMTP id 5b1f17b1804b1-4bd83486547mr5490425e9.25.1797190296119;
        Sun, 13 Dec 2026 11:31:36 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:35 -0800 (PST)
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
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH v2 3/4] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Sun, 13 Dec 2026 21:31:26 +0200
Message-ID: <20261213193127.2934478-4-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213193127.2934478-1-eli.gavril@gmail.com>
References: <20261213193127.2934478-1-eli.gavril@gmail.com>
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

The GTE timestamps edges in system counter time only, not in
CLOCK_REALTIME.

For lines that request HTE_TS_REALTIME, take a CLOCK_REALTIME snapshot
in the GTE interrupt and subtract the time since the edge to fill in
realtime_ns.

This needs the arch_sys_counter clocksource, which reads the same
counter as the GTE. Without it the request fails with -EOPNOTSUPP, and
an open request gets realtime_ns 0 while another clocksource is in use.
Only the GPIO GTE supports the flag.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 Documentation/driver-api/hte/tegra-hte.rst |  7 ++++++
 drivers/hte/hte-tegra194.c                 | 28 ++++++++++++++++++++--
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/hte/tegra-hte.rst b/Documentation/driver-api/hte/tegra-hte.rst
index 85e654772782..9b9afb1fd9f2 100644
--- a/Documentation/driver-api/hte/tegra-hte.rst
+++ b/Documentation/driver-api/hte/tegra-hte.rst
@@ -31,6 +31,13 @@ For userspace consumers, GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE flag must be
 specified during IOCTL calls. Refer to ``tools/gpio/gpio-event-mon.c``, which
 returns the timestamp in nanoseconds.
 
+A consumer can also request HTE_TS_REALTIME to get each timestamp converted
+to CLOCK_REALTIME in hte_ts_data.realtime_ns. The conversion requires the
+current kernel clocksource to be arch_sys_counter, because it counts the same
+TSC that the GTE uses for its timestamps. If another clocksource is in use,
+the request fails with -EOPNOTSUPP. If the clocksource changes after the
+request, realtime_ns is 0.
+
 LIC (Legacy Interrupt Controller) IRQ GTE
 -----------------------------------------
 
diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index a2d17590400f..8a6b917fb7e1 100644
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
@@ -653,6 +654,13 @@ static int tegra_hte_disable(struct hte_chip *chip, u32 line_id)
 	return tegra_hte_en_dis_common(chip, line_id, false);
 }
 
+/* Usable only while the clocksource is the counter the GTE timestamps with. */
+static bool tegra_hte_snapshot(struct system_time_snapshot *snap)
+{
+	ktime_get_snapshot_id(CLOCK_REALTIME, snap);
+	return snap->valid && snap->cs_id == CSID_ARM_ARCH_COUNTER;
+}
+
 static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 			     u32 line_id)
 {
@@ -667,11 +675,17 @@ static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 	attr = &desc->attr;
 
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
+		struct system_time_snapshot snap;
+
 		if (!attr->line_data)
 			return -EINVAL;
 
+		if ((attr->flags & HTE_TS_REALTIME) && !tegra_hte_snapshot(&snap))
+			return -EOPNOTSUPP;
+
+		/* the GPIO driver takes only edge flags */
 		ret = gpiod_enable_hw_timestamp_ns(attr->line_data,
-						   attr->flags);
+						   attr->flags & HTE_EDGE_FLAGS);
 		if (ret)
 			return ret;
 
@@ -705,7 +719,8 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
 		/* capture has stopped: forget the line even if this fails */
 		gpiod_disable_hw_timestamp_ns(attr->line_data,
-					      gs->line_data[line_id].flags);
+					      gs->line_data[line_id].flags &
+					      HTE_EDGE_FLAGS);
 		gs->line_data[line_id].data = NULL;
 		gs->line_data[line_id].flags = 0;
 	}
@@ -745,6 +760,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -771,6 +787,12 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 				continue;
 			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
+			el.realtime_ns = 0;
+			if (gs->line_data &&
+			    (gs->line_data[line_id].flags & HTE_TS_REALTIME) &&
+			    tegra_hte_snapshot(&snap))
+				el.realtime_ns = ktime_to_ns(snap.systime) -
+					((snap.cycles << tsc_ns_shift) - el.tsc);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 		}
 		tegra_hte_writel(gs, HTE_TECMD, HTE_TECMD_CMD_POP);
@@ -899,6 +921,8 @@ static int tegra_hte_probe(struct platform_device *pdev)
 		if (!hte_dev->line_data)
 			return -ENOMEM;
 
+		gc->supported_flags = HTE_TS_REALTIME;
+
 		gc->match_from_linedata = tegra_hte_match_from_linedata;
 
 		if (of_device_is_compatible(dev->of_node,
-- 
2.43.0

