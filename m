Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190296;
	b=fC1gtJTbwOd9cRe+e1DifjVBai9A/07n7FFFB2tXTyAAuAiIDVcVhG58gMPXku28l2u4
	 yKxMoVMKjH1P299tWzcw801bnnxL/Ad1z04E7WY2q9+t1UlPRBmYWMJM4g8geK9OSTu5W
	 0HUUnV7ye8sOZaNfCpBtV01/8YIbaWh6sVa0jV3uPbJtUr2evCmYARWbH8mpP89jJT2lJ
	 W1w6bNE4zqraV26s1Rx18HCCYo2KNfhl9RvBSvlWcWs29tnmjx8r3/d7B/tfROAcDNpQr
	 Sx3I5xLmrx0JYsaODKELN05p8OC1a/aVB9bWO3lZoJhaIAGXBRhGdpnISh4HP6bgfeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
	b=SAWpd4Eg3XqvycIW7W1xroAesOsGXLWcaEO/pCHuBFLv3F7JZqo1EWqKOG3cTSu761hu
	 ocfLxXDyxNRZCZ5VwDxJkFoEMFEQBx4RO8mivIsUY3U8ifUasSYw5pRwuM8d857kZDe4z
	 HrM81V1bA+OH5KevKgy1ShVo7e0YurrIDmMDi+8r/u6dhPFgO42XpWtdOTfPfWCua6ulW
	 V9vOgJbj55/g+bow9qVeV6nGfR7hPy+XVpOJzGZnuQ59TvoYaNS2NTU3Eukpkd+g32p/J
	 vbT04a8fYTTk8hURLXBny1xOBBW9xHakBq7ihixgDY2hJUnyRJN4iTdjkrzCQS0SalA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXyoEHLA;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF817606A32F
	for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 19:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF817606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXyoEHLA
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc28257948so23600215e9.3
        for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 11:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190294; x=1797795094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
        b=BXyoEHLAJJbgTtRqmODX0FTrHmdttq2S4AkGGWxI5l3MUcYPVMYc6RHyMUvduDpm8l
         LeAgShzyigUQLuMcqJc2hcGIFm+huUg3spUWc4muQX5IigJSDJIq6Buj5sdEF5CQiki7
         oKx12WTJQzNGK0gYAjQQPYwlQ08o3qN2AkGAMhQ4lweuaT/kvmxiaJgs1dL/WqSPrFrX
         kwmFSSNSsbajd/OGXorVxL+nQCLofrUuNpFg40117rJ3pBthWDIN1N5CJO8FL2U/Lqw+
         7XuLxDBg+0LS4iiJW0g9hBc/u9ViuoGvqkgm5Gy5/XQ6swe3oEf02HCln8bWelz+LDQP
         mcwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190294; x=1797795094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
        b=zahXC6mzRPkhgxBlYeqNyVKTQvTzkvKatQzDJe0dOEc0sqjBgZ0JyK0+Q5ahqMssAI
         VKXSjB8o75jPolA+s9eCN1dMsKvD7vFP2TEgjzpQCJFTaqt8KG+2WuPGMITP47Ws4qSJ
         nLt75TT8U6z0bMn355fBghxAxICnQ6X+2N0jjjWocbgcNflUCAqCZH0HzMEUCcrJGKOe
         Dm6vGZBLEUQ3ckt/tW25rptZrVvRtfGoE88XMoVSdbUQ1Lu/vTCDUrenjL0WP1rQqZbT
         sIH1Xo9mR4vA12mYh1T3ET4SfahD460gnqBHBVugbIS2EfGsOuCyzT+tvL5l/ZQKi9AI
         RY/w==
X-Forwarded-Encrypted: i=1; AL+hErGLSxJN7y3RzDi/nkXd5rar48dAb7YFaH+52RPjtlfbWADWgwU6314+vgdncESJLo4MP+oREhwJ+5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RVZfQdOk7JUDmOhaBf+1XbGF+8anEfzyIrSyQvX+NCrp0Vyn4
	cGDwrabp28V8EmP05uZ2/pimD8F/IaO9LkrmFP82LexAb7RfUgTZ22aZ
X-Gm-Gg: AZFdTZd5IJA0+PzB1yK37Bg7nNfdumONwY67DA9A9aePeypjuZPJo4PLCwT2q/ahP59
	sDY+2tYpxhBnvhnRdmb8XaLtAXFM1dDBIJXpN+wl0eoyONKxiQLu1KCm84mSdwa+CffCHryvrt2
	nwVO7jeTL83Wap+fWHylycSpvKj/kXyPrE6sbLozLwSQhHFzeHh/lk1j+/A8CjQaaMXa9ZltH3y
	aeV5vFZaHaCOGVzpX6mmZP1Zygv6rNsaYwkyaxjsTC4gRafQDXWOYxX8HBxyroGa4Hyhep49Olm
	MhgcLdsoIBXwncz7H7YVBnvOsLvXlsKj+aHfZp9oCA7yCSeou1pQMxFqOSqkvUsUJHVtVjdzkSZ
	FwZaJrYuP5FHWRYNnr7QhjYsuyScH8EpNdH2f5yY3SdrsgV4EtekP7vwlJW/bDkJ3rbfl/BrGhI
	dll1a3OQqvLJGinTTx8EF9URzUd6nwxzNZWFNqp+aixQp4wGNe28lo55PT9PxuCW9RCDd/uI6Ul
	COZgxEoU/L3AYz5Sqjo83tt1BgUO0mb85HRU29ce8iv+XZKz7+Tar8aQxy3rAO9L/pNuCiR2sDO
	JSQpJAE3sHKXANInri7x5iBa6K93SMTxdns+pNAzdozfY+BSh17DqAdYjc5pkYm/cFFvjsQhbF+
	ocRwv
X-Received: by 2002:a05:600c:4e15:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bc34d7c2a7mr72637075e9.22.1797190294149;
        Sun, 13 Dec 2026 11:31:34 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:33 -0800 (PST)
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
Subject: [PATCH v2 2/4] hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
Date: Sun, 13 Dec 2026 21:31:25 +0200
Message-ID: <20261213193127.2934478-3-eli.gavril@gmail.com>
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

HTE providers report timestamps only in their own counter's time, not in
CLOCK_REALTIME.

Add a realtime_ns member to struct hte_ts_data for the timestamp
correlated to CLOCK_REALTIME. A consumer requests it with the new
HTE_TS_REALTIME line flag, and the request fails with -EOPNOTSUPP unless
the provider lists the flag in the new supported_flags member of struct
hte_chip.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte.c   |  5 +++++
 include/linux/hte.h | 12 ++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index 0a11feaa7b8d..90918f9cdd71 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -377,6 +377,11 @@ static int __hte_req_ts(struct hte_ts_desc *desc, hte_ts_cb_t cb,
 		goto unlock;
 	}
 
+	if (desc->attr.flags & ~(HTE_EDGE_FLAGS | gdev->chip->supported_flags)) {
+		ret = -EOPNOTSUPP;
+		goto unlock;
+	}
+
 	ei->cb = cb;
 	ei->tcb = tcb;
 	if (tcb)
diff --git a/include/linux/hte.h b/include/linux/hte.h
index 1fcc293fb054..b2c396b9cb4c 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -16,14 +16,20 @@ struct of_phandle_args;
  * for example during request irq call.
  * @HTE_RISING_EDGE_TS: Rising edge.
  * @HTE_FALLING_EDGE_TS: Falling edge.
+ * @HTE_TS_REALTIME: Fill in &hte_ts_data.realtime_ns. The request fails with
+ * -EOPNOTSUPP if the provider does not set it in &hte_chip.supported_flags.
  *
  */
 enum hte_flag {
 	HTE_EDGE_NO_SETUP = 1U << 0,
 	HTE_RISING_EDGE_TS = 1U << 1,
 	HTE_FALLING_EDGE_TS = 1U << 2,
+	HTE_TS_REALTIME = 1U << 3,
 };
 
+#define HTE_EDGE_FLAGS \
+	(HTE_EDGE_NO_SETUP | HTE_RISING_EDGE_TS | HTE_FALLING_EDGE_TS)
+
 /**
  * enum hte_return - HTE subsystem return values used during callback.
  *
@@ -42,12 +48,16 @@ enum hte_return {
  *
  * @tsc: Timestamp value.
  * @seq: Sequence counter of the timestamps.
+ * @realtime_ns: Valid only if the consumer requested HTE_TS_REALTIME: the
+ * event time in CLOCK_REALTIME nanoseconds, or 0 if the provider could not
+ * correlate this event.
  * @raw_level: Level of the line at the timestamp if provider supports it,
  * -1 otherwise.
  */
 struct hte_ts_data {
 	u64 tsc;
 	u64 seq;
+	u64 realtime_ns;
 	int raw_level;
 };
 
@@ -157,6 +167,7 @@ struct hte_ops {
  * @xlate_plat: Same as above but for the consumers with no DT node.
  * @match_from_linedata: Match HTE device using the line_data.
  * @of_hte_n_cells: Number of cells used to form the HTE specifier.
+ * @supported_flags: The non-edge flags that the provider supports.
  * @gdev: HTE subsystem abstract device, internal to the HTE subsystem.
  * @data: chip specific private data.
  */
@@ -173,6 +184,7 @@ struct hte_chip {
 	bool (*match_from_linedata)(const struct hte_chip *chip,
 				    const struct hte_ts_desc *hdesc);
 	u8 of_hte_n_cells;
+	unsigned long supported_flags;
 
 	struct hte_device *gdev;
 	void *data;
-- 
2.43.0

