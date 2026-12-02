Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181557;
	b=gAOtM/mxG4dVpy9QJidYro8vGYL1yu38aw6IzwdCswzoG3uTBHvUT4mQYyuwzmQRTdBg
	 zTc3zSIe+V9YFG0AN4cLSo+CrRbRDxnJrDspLVlYvWoDsO9Sx2P2hYbRyskyMnhgq8Wzt
	 BIa3PImMD1GWnU5jIGq3zpp4GSVfnH8o6yoJiNJ0gq3FLgE1MQNseeR3Hj3hk2bhJvF3Q
	 3L5aSwpsG1RdCdtdt4SFvixoI1NISo7iZrgi87EErphMCI29oEJ9ELgMTzXlZ+F0Srmu9
	 EteLQCFp6zpodN13Kz7UXM1hjlFQlJNoiO/Y3etk0/U/3hT5O0CRep6WhkHr8S/yFlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DEF5i1MyAfTzCJLhtIYvZmKHfcA6WgAsGXWJzyBbaY4=;
	b=B09YccK78tBqnQP+MuQcxecJ03qYLRi18IQvmhStKcTjnSlvAPkOfAgJ7fRmMA4MmDsm
	 D360oZrsOmjTPBulbIEpOXrwN9+xqKBpjlZFSOtexbg+c9qIbgJekpZWdc6HMUVF8YTJX
	 3RS+IloPK1IfdOyWKK4KzG7O/wMatjrqvymOxezFohtQ+8RCAVAC8lWzrdGIAJZX3eyEv
	 6ebIf9hHDQH4ZZu/oQyHclTyyPAXy2DqgxdXsfWxm4eUtectdOy5jT+pZFzWzvBjHSR1o
	 4CScKTrlCXKLx32cjb9rVqlBY9nq03FYrgT3wXKAwd1zdm69xc93tqPaL2rW4woUdbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GyyOUL/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93727606A322;
	Wed,  2 Dec 2026 03:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyyOUL/2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181557;
	b=spKc21f3y7ntuqewfxi2Lmv2BZP3bYlBpcxmbUVYWfNpKfMnIiN7+/rCJQ/HKRZ05Gat
	 GL5VIcKPJxmeSjRzUotFyieRuIgEZic7zkrJJAfM8zQlAljggmL3ACPost/4/zYjsMvGM
	 4/t5qRAkKHzz++27CovU9ZRON++DZQb/QfCoZZHisGdue5JNdGW8r6hVbIJ+rW0zM6wY/
	 nI5UmflJgkksvaUbkh/Ca7IP6aUjrVfOQxD2Mq1vVr8gSSmMiT8M+pXJnyhDlEfr0kFC6
	 xNxyWYwYv/z9Dn0+9moU9FnwCgAspxunZkrjphg0+6cEufF76OwWyr1Ar5uIV/ioiSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DEF5i1MyAfTzCJLhtIYvZmKHfcA6WgAsGXWJzyBbaY4=;
	b=Hqxu1qrOym8ZtEBlBF7kGkfr3DY1b8afFJcjjzjaXR/CM/PRM+w1I5tgr6p3R7kb213O
	 /WpkjJ9vuXaFsoROVYjt1pjQT0uB0oZJ3kwfoXHrdeo5Ll4sxB6EwmuiNWSBCkdP6eVzb
	 qu6eWTuun+0zl2NRHKBSSfu+A8D/SLasF0AVbrFGOmCX1mCstSPMqCpojtrdTWSXLyrWp
	 YhlRFzBiHV7m8FwPfFpRbiYTEQWl4UrwBGuwNDfAGu7HrsQKGi9mjLp1TqtVfsBZHoD+n
	 KQT0+fj42FuwA+sENkCFmOtgdGqnWo/WGu/dNPFxB6OiDuCBIrg42iRMzGm+CyJn8yQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18C361F00A2C;
	Wed,  2 Dec 2026 03:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181557;
	bh=DEF5i1MyAfTzCJLhtIYvZmKHfcA6WgAsGXWJzyBbaY4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GyyOUL/2fpueRyHzML9MYWdlCeW68rph/3jPrNvpSJ6jnuhxxEpodCBm0p47f8xqf
	 byECdJOfXHwy7NqvULCjgqVstnC5tBKeFySAeetfiV8rD/Ga53p3NtPjGNI0VTQrQ8
	 YbnheHcnt/P8uONhc5scPObpxdDAlrse3w391p4i7gTprVfhf1i1g0k0grHUseZMa0
	 +LRevBR/2+kF9p6k+6oaAbLxesRB3iLBpehwsOhHXKtHPbr7KzPUyPH7kJeA6gmzCN
	 S7EegccItU+sZC0EFpUXmhk1mhtk8X/gnjlj2x4UAvdPTHQyBlygRY+jklaXO8E5xJ
	 a/bfk28B2GE1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F17104F227;
	Wed,  2 Dec 2026 03:18:58 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 02 Dec 2026 11:19:03 +0800
Subject: [PATCH v3 9/9] media: uapi: it6625: remove the driver-specific
 audio controls
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-upstream-it6625-alsa-i2s-v3-9-4747dd34b30c@ite.com.tw>
References: <20261202-upstream-it6625-alsa-i2s-v3-0-4747dd34b30c@ite.com.tw>
In-Reply-To: <20261202-upstream-it6625-alsa-i2s-v3-0-4747dd34b30c@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, 
 linux-api@vger.kernel.org, Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181536; l=3409;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=AlYmz9bHuVnymAQFE9TomMuLJhAsJ7PZTFO7/VyI6NI=;
 b=nJDqnHc/nqahUBIU+nniEiGtGlmBII6FIcwchsqPCqxtiYu/8Qv5XriHCfaH8LlVSnabC3Qw6
 aSEXx3wqA9PC4NZncgCyIj47VAWNq//wNu71dFBOxnJNgM3VkggNTic
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

V4L2_CID_IT6625_AUDIO_SAMPLING_RATE and V4L2_CID_IT6625_AUDIO_PRESENT
have been replaced by the standard V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE
and V4L2_CID_DV_RX_AUDIO_PRESENT controls, and the driver no longer uses
them. They came with the driver in v7.4, so removing them breaks the
uAPI. This is accepted here: the impact is expected to be very small.

Remove the uAPI header and the V4L2_CID_USER_IT6625_BASE reservation.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 MAINTAINERS                        |  1 -
 drivers/media/i2c/it6625.c         |  1 -
 include/uapi/linux/it6625.h        | 25 -------------------------
 include/uapi/linux/v4l2-controls.h |  6 ------
 4 files changed, 33 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70b6a8d49c01f5b1b3a3ea41b6c0ef8769e6c46d..e65cf50536ae4046debf5145dab21df4891ed63e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14272,7 +14272,6 @@ S:	Maintained
 T:	git git://linuxtv.org/media.git
 F:	Documentation/devicetree/bindings/media/i2c/ite,it6625.yaml
 F:	drivers/media/i2c/it6625.c
-F:	include/uapi/linux/it6625.h
 
 IVTV VIDEO4LINUX DRIVER
 M:	Andy Walls <awalls@md.metrocast.net>
diff --git a/drivers/media/i2c/it6625.c b/drivers/media/i2c/it6625.c
index 3e63eb2054c5f6c5f133a4656acf3481390c03d1..76d80bc72d9a6aea40615ee8391481a4109393b5 100644
--- a/drivers/media/i2c/it6625.c
+++ b/drivers/media/i2c/it6625.c
@@ -33,7 +33,6 @@
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/soc.h>
-#include <uapi/linux/it6625.h>
 
 static int debug;
 module_param(debug, int, 0644);
diff --git a/include/uapi/linux/it6625.h b/include/uapi/linux/it6625.h
deleted file mode 100644
index a895658aaf6a80d3fb624cdece33c5135161c72d..0000000000000000000000000000000000000000
--- a/include/uapi/linux/it6625.h
+++ /dev/null
@@ -1,25 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0+ WITH Linux-syscall-note */
-/*
- * Controls header for IT6625/IT6626 driver
- */
-
-#ifndef _UAPI_LINUX_IT6625_H
-#define _UAPI_LINUX_IT6625_H
-
-#include <linux/v4l2-controls.h>
-
-/*
- * Currently detected HDMI audio sampling rate, in Hz. Read-only.
- * 0 means the rate is unavailable/unknown: no audio is currently
- * present on the input, the hardware reported a sample-rate id this
- * driver doesn't recognize, or the status read itself failed. Never a
- * literal 0 Hz sample rate.
- */
-#define V4L2_CID_IT6625_AUDIO_SAMPLING_RATE	(V4L2_CID_USER_IT6625_BASE + 0)
-
-/*
- * Whether HDMI audio is currently present on the input. Read-only.
- */
-#define V4L2_CID_IT6625_AUDIO_PRESENT		(V4L2_CID_USER_IT6625_BASE + 1)
-
-#endif /* _UAPI_LINUX_IT6625_H */
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index 942a1df3057e3e49c9111f6a27ec1883d964bf64..a2d4ea909e01f9b705d30b680ef382f5fcd39714 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -249,12 +249,6 @@ enum v4l2_colorfx {
  */
 #define V4L2_CID_USER_DCMIPP_BASE		(V4L2_CID_USER_BASE + 0x1240)
 
-/*
- * The base for IT6625/IT6626 driver controls.
- * We reserve 16 controls for this driver.
- */
-#define V4L2_CID_USER_IT6625_BASE		(V4L2_CID_USER_BASE + 0x1250)
-
 /* MPEG-class control IDs */
 /* The MPEG controls are applicable to all codec controls
  * and the 'MPEG' part of the define is historical */

-- 
2.34.1


