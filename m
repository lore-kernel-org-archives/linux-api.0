Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916479;
	b=B3KPRjew/Xiszw0TofBJAgADZh5JfS+O6m4MGxWjjviwtJ6Oakk23z4g+jtRAFd+MmG6
	 z7P1WMDeQ2wXtjcXju4Bm/MEixDsLNYg4NaTr12Jx0IN5t6G7A9QbrOjGD/GYNhluY4sa
	 hFUz/uoAlVTiO6JCQGNCvg2mom9+iRF0DvGVQtFrY3OMPDmiaviESsdOsve00mIl6Z0YJ
	 EElWNdP7ucVZIDDAsJbHUO2W5FP/I1wAcPofydt78BMcZ9r/369S7T0/rN5cUHyaZsdNy
	 bYFHh0PiS8ETFqH9lYIFPbl9mulmD4g0Ursk6UMU4Cy50AJT6f4ezpaSV/vxF5HAqbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zgyrwz1jkWbJNsuJb4NakQ3StXZTSdzB8kd97Mi3zUQ=;
	b=HcU5PqAn63kI07WDQl083JSduMTl73nAbYTC560rjUOxYv5s+soQLU9+BJbJx6XFuCbB
	 TzdEGZHo4qR81ub46OgiCIeMCP2GRrT0lrqAYmTkQ8XUaIHamW0SWok/WkigjYSzu2PT/
	 B0+BnSvtSN4vIdmAzRAUPz8cEfa6EC+v1vEKechoUQfVUl6hoye9q/AAc3CT/JlSHdQOX
	 I2C1rtB2xHbnGv4C7muvhbTUP93v1UOrvXdkX6J3tM+d9H8RO0YTyehxJMsSD3GD/wj3a
	 wjaklosNPcKNtHe2g+ICyohpzYQqyKOoR+sQOMR0AtmGMxKUMjdWBIIRAz/OGUqqb0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1r+8gIF;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2148F606A6A1
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 01:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2148F606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1r+8gIF
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949680e6d83so853057385a.3
        for <linux-api@vger.kernel.org>; Sat, 28 Nov 2026 17:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916478; x=1796521278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zgyrwz1jkWbJNsuJb4NakQ3StXZTSdzB8kd97Mi3zUQ=;
        b=L1r+8gIFcTncY/TB0Le7eIEuq5/wbQCnK2pD4zWQWTw6Jrnq1klZuXCB2d4XhhPsil
         wiBgjR7yaluF69fg4i/bS23GpMT7P95K6axqOBkQf9hNDK7C2E3+/UC1nkDaI8A3kE0L
         sJBhr8n5F0LfqYNb/pLCS2Asb8akuC/aSL6eM5CfKQKlgp7gGpQJNXToKDOi6MOundyt
         994rs+q1mO3PIDp/sGPpHwrxhJp0vgywnDilJMhXdeHX53GVIsb5E9ee6KPTAfsxE/ww
         lIGgyeldxE4YLTyZyIKnlNlPeBEcXmAQaWSQ0lcQyapZTndcdjh1TfxF/MzjxShdJLyb
         +cQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916478; x=1796521278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zgyrwz1jkWbJNsuJb4NakQ3StXZTSdzB8kd97Mi3zUQ=;
        b=Y5smwPoKJdym6W1wg/zm5an9tkodugTA5ZZ5cK4D2W4r00gx6en/qgwQmTJ9WiQGIW
         GNF05mbS3tx6F8u4ApC6ZhzfR1fJ4OCrb4aNfxXUUt3GRtiQ75N0Db1PEYtWfvLAKDUH
         oCc49BzHo+ya7BnNnsMfwz3YM+ZmNoB92N3cuA7B3XW9ntZ3JLKHC5+8oBMaSE3zj8Hf
         1tUdEL4gEsI/E+eZmZdDb2wgS/mqwZdAZYLo9s8g/+a2p9xqdQSmo0VBpZWIWsfJv+8m
         SyF2EDQhhFa7toD3og62SphFYJjHxZuBsGDaRh11brehtw0J8Gx3P0Vk88rhxohSxJcw
         6elQ==
X-Forwarded-Encrypted: i=1; AL+hErECLvv0lub0YW4P0WRparMhuY3+9ZilqqLKv7j8n2ANTszl+UjEdpbjKAjXv6yxAyo9DxsM2v46qJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lBEIsPdeOja/JWt5QM8D3hy0HSMPe53FAW/7LHSzmQb2fhrTW
	6sbJOsspUGQBTJ0h1nF3NMQ+3BULQuFkuZkuE1B4tDkujvSYqob8rsgh
X-Gm-Gg: AZFdTZfqac67uObxryupVX52XL0UFaxWZURy8zg1By1Dy4DUioUxuJ+uy3/S6XzCtHj
	bQ135SfPafH80PlT2TCz3tvGX7/A5UfrOBc5QDPwQM5u+bjFNhRiyB0sJ6fqoXgW9toWeoLoFMn
	LBeQYKl1+vg2vMHQeWv/fpKUvx/5yUOTp5srZOHWgMMpQDmgnOG7Q0MXLUdk+gg8LqYDcWbaFQH
	dOHBP5r7/hfa+COBSpSola0XRB6RnX/f7ezrOHis5PpSQVipyFKG9ijzpY5oJX6akJcB5l3YBWS
	KjcJBEcghFptsovW+bB1C94SgdgYA7ZWbOmFi3V2s1zYn6q0LHjQzAPBZDHQ9bYpcNyuWE/2xme
	Ld0+YtD92FqxeKhVYlK6yZcHR/wsTAghaVFJ4thzm5qyU4IeUreSu/0t5faceacF8bZrRdIJdkl
	W5z1BOzLbF1WuZjsaABCMZE43x35duFUjPGoo9FRFwQq+wsf349qCdpj+A40G46IpQ5OWTowb//
	M/0aGPuau5EMkNYFdyE1ytkAWHJ/WzkTcyQ5rDrTIdRhsh6GZP1e/b18EVykHrPCHns0aY+Ntnl
	2EDyWvQhSJXZmsCOHEnd62DLsqOHR+2lH4DEkWTCMgopWa5aKJdd6pvNuL8Q4GgwRd9Bg+673jr
	74tO3
X-Received: by 2002:a05:620a:6c18:b0:949:6841:2ba2 with SMTP id af79cd13be357-949ba96e544mr5360269185a.22.1795916478081;
        Sat, 28 Nov 2026 17:41:18 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4481c2sm2166721185a.43.2026.11.28.17.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:17 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] uapi/pidfd: correct the coredump signal and code comments
Date: Sun, 29 Nov 2026 04:41:15 +0300
Message-ID: <20261129014115.57332-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

PIDFD_INFO_COREDUMP_SIGNAL and PIDFD_INFO_COREDUMP_CODE are documented
as "always returned if PIDFD_INFO_COREDUMP is requested", but pidfs
only raises them when a coredump has actually been recorded for the
task.  Requesting PIDFD_INFO_COREDUMP for a live task returns
PIDFD_INFO_COREDUMP and coredump_mask without the signal and code bits,
because nothing was dumped:

    mask=0x17 COREDUMP=1 SIGNAL=0 CODE=0 coredump_mask=0x4

Describe what the kernel does.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/pidfd.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/pidfd.h b/include/uapi/linux/pidfd.h
index 0919246a1611..17df4711656e 100644
--- a/include/uapi/linux/pidfd.h
+++ b/include/uapi/linux/pidfd.h
@@ -28,8 +28,8 @@
 #define PIDFD_INFO_EXIT			(1UL << 3) /* Only returned if requested. */
 #define PIDFD_INFO_COREDUMP		(1UL << 4) /* Only returned if requested. */
 #define PIDFD_INFO_SUPPORTED_MASK	(1UL << 5) /* Want/got supported mask flags */
-#define PIDFD_INFO_COREDUMP_SIGNAL	(1UL << 6) /* Always returned if PIDFD_INFO_COREDUMP is requested. */
-#define PIDFD_INFO_COREDUMP_CODE	(1UL << 7) /* Always returned if PIDFD_INFO_COREDUMP is requested. */
+#define PIDFD_INFO_COREDUMP_SIGNAL	(1UL << 6) /* If requested and a coredump was recorded. */
+#define PIDFD_INFO_COREDUMP_CODE	(1UL << 7) /* If requested and a coredump was recorded. */
 
 #define PIDFD_INFO_SIZE_VER0		64 /* sizeof first published struct */
 #define PIDFD_INFO_SIZE_VER1		72 /* sizeof second published struct */
-- 
2.43.0

