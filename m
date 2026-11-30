Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048683;
	b=dk1xv7B2DUudimbUq6ns0OJjxZ1siFa83i2pU2iBiIiFVUbHFr/DDQWAPtE3z+Gsv2YI
	 8iz8kT5/YHzMzoZmlDVVHpt5YIwz19PCLrdnToxGmY61msGkX3jDgDIKu2ZvfMi4Ib1iL
	 iJva67vU6b/smMAEBF9Rc4wCkeV+8cBjqtY1z9eqrrl6HWz+RTKsQwxvDU7IRlHWeAIG9
	 w3/e09Shdoyp5D8RKkVVr5ozGU5LYpAi3k5xatciRczLNgx/LbLI82Ke39ZXLwUeEvC5p
	 IJnTYgHfaHktPqfjQLRR5drmnE/v0B5B6KXOD6lHYF2Q8B97DZdS9qLY5PWQL9MHj4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
	b=2JBdK2eCbM2l+PA7ZR/RbxDwPRe/OfEHuiKZI7SfLSH9bbQ9eFXTnLqwtaAv8n0L0saa
	 4WCfnjQe/a8e+QY/CnnZa3ez+mS7wQLwwyQFg09usFEOqG3Ov2r0MkIiKGgegXiybeLAi
	 a4oiUXl+/adRp65irXtDWjWVqywKYe9+JDWK32ys/csRuMIs4l2WU0P07IvhneW5tbKnQ
	 gxDMNnWRYr5qIzJKKUYpTftEaY53ctRX3apa70c5aCGkXKQfUXzqyrE8DssHTjRdi65cE
	 h/HAusY4779LQDKQTmmjj7iqisZSZDnh+JfuhgAYh2jtqNiC++PunvXdfzN1NAIIqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdvBQOy6;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0E8606A333
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 14:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0E8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdvBQOy6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so90020965e9.0
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 06:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048681; x=1796653481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=VdvBQOy63H28IfT5exAQ+2E2fCQRPEWX0ZAtmldRFM6AadQwNqTKgA4YbkrhB8eVMa
         tLLCuBxDgI63LjPMalO34VPcN+gFV955Ij4nbjDp/GrvT5ISUe3EZK6iHt7obzufhof4
         90x2YE9J/vZiyvL8Tlmoetw4cl9RPah4/XqzuuNLliILGxeRJBLiTnp4FCBYroiqKzMF
         AezFBsaNXVJlxgY/AWCbK+ojO/YhFDSYxLy1canAooUqdJpRKuJ9P2PghcPQSWtpO/8C
         RJqZUgzwOmzDLXyFJBlSbMx+u8i/N0D29kFCp/EGzSz915mAQIOXm1VdmZkBxfwzk37o
         UPxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048681; x=1796653481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=CQKiJK9aWwnnek6KoquhiNTXTT2VL6m3/iSoU5dMsdPzw9QWx1mgI6ipEeXFEZrJON
         HGEdi5DufQKF7/PAQ9MLJsEIK3SUh8HsrkjUlrKJzPjP4PjTz5Lhi7zm/pgXo+Q+5lUv
         9CyPMQdDsIPceQsmXUp1QYG23pOXDZyKQ/EJoXWKLvRWWFQZE1YDLaQzPpukBZWGR/wW
         XIKfXd4wt2h9uwVzUfRMeIH9InHB8rEK5qPJxkg+uCX8Myr56QRGMjV5iQ1uNxq6F59/
         mceTvtPqGlJG3aXxtwP2/QxuF6r+tbndNBR2BxkuCHiFsYNGuZpiHcTD5RwBmcCpi871
         8WWA==
X-Forwarded-Encrypted: i=1; AL+hErEXLDtM5u61YD/w3gzDtwQ9IYueofwCYFipZY1WfP73xw/SU17p7JCR8qhR0BskEpLL1WKKzKg4XAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ofoEbcCMSrw3i1Nj78b6ue5XbhvoaV0kL4sVPK3hUGpoeI60X
	kFVjD9IBIcfTclRK9q4m9yTAc7JLgLjLt+nS5EPOs3DUQXHjSAdRgwbY
X-Gm-Gg: AZFdTZdB15MZ41B0nOOxIgNxx+MjcADLuV10lxJrq8w5B8u+7Mry8LkkbUqMBkd1nAH
	rqLChcun9dr2obsPuJpMh/2tZ+yQ1f3T64YdOXopfN7t8uEAFVOkVZjMxZ5Si7W70HOFdEuG7D4
	ni5zrB+oY+WOWtn2KPVCpvV8D38sK4qNERLJx9q3LamC0AYzJyt4gi+XWEg09y7a9e2GnFLVFO0
	pelgavJq+vCMhoKCg/i5a+aATHWtBYDhwA28kHVXv4+sIGFb8ucYSQTn/XZOlYoHfAj49NZFJ/1
	4gRWCMd9qvWnQNnmC31p24WRS8ueVfr6jrNnc4ii+35s8jFp/P3rj55TpTODrKE/r3F+ZoTZrsc
	M9T6AKEDXtBvWNyAkUV7/Gwh8QKgbNcb4vY8+Nft5tGeI4oj9P/CCw94NQeyZ/AfF17b1P8qTka
	qQmDOZjroLtP9vc27tWYUlzXg7bIph0kRRLpIhvTs4WcbFUmII/VHphNcrrfcoGQd4O4/rKmioZ
	ZBGE/IHw/ykzGPILJpDZN0ztd37XpBvmTUXND2JYzb+8OcWvPH3CF0gYno3N3fsCNcOxALjUXFY
	pwWUtcZ6Dj1xtBjx9B7ECAbGstnJqZCNSDLVqPJ5yIACASF+BlW7w19yt6vy44c=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr619024695e9.9.1796048681328;
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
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
Subject: [PATCH 1/3] hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
Date: Mon, 30 Nov 2026 16:24:33 +0200
Message-ID: <20261130142435.1292201-2-eli.gavril@gmail.com>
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

HTE providers report timestamps in their own counter's epoch, which
consumers cannot convert to wall-clock time. Add an optional
realtime_ns field for the timestamp correlated to CLOCK_REALTIME;
providers that cannot provide it leave it 0.

struct hte_ts_data is allocated and used only inside the kernel, so
the user-space ABI does not change.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 include/linux/hte.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/hte.h b/include/linux/hte.h
index 8289055061ab..076ad0a4ba84 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -44,11 +44,14 @@ enum hte_return {
  * @seq: Sequence counter of the timestamps.
  * @raw_level: Level of the line at the timestamp if provider supports it,
  * -1 otherwise.
+ * @realtime_ns: Event time correlated to CLOCK_REALTIME in nanoseconds if the
+ * provider supports it, 0 otherwise.
  */
 struct hte_ts_data {
 	u64 tsc;
 	u64 seq;
 	int raw_level;
+	u64 realtime_ns;
 };
 
 /**
-- 
2.43.0

