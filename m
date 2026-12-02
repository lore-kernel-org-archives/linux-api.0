Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181549;
	b=F6Mgg+3IWJSi+F+cenFaCCO+V8N3PETfmIiHCICcwu8dqAGfoghoQfQ5kWQOqk0Lgaar
	 nJbuzev4XN5h6YjT+UZEciv0AgDWMxrn9mhZTfIPfX+BYPyhSqlknhn2F2IfOMNlatY9x
	 3Y0NhpnzSHy47Kpr+K/wjLikSJXm7XRVafq+L7p76S214tRogbMKnOEQlont5yr/1Q6+V
	 W9RvhGMfGDFRND3omuPbGxdxvHAziyRRisrtqYmZMZQ3pYmcFyteaQf/5QUvrna0I6F6E
	 nWEO6Ye0egqA9ZJzRphR1HTfKQ7gCvsSQA9bfoaYgNdDUChBD7fjJMTtkhoJIcjtp6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181549;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SbDenylm6hWFBj8pg5tj1Zv6noG0Vpidu5ukQwTmm8Y=;
	b=qsBEBZeNVmkaHr3k7rOJMOlH/2B7q+1Sduo8356TinhEWfmx0EcLc9IxJUPiVI2A80l7
	 Mv4Dyrro4j/GFSeURESS9/r5CkF7Xpce6Wetp7lli+LkwAqPhpIR60U3uWD6WrxC/+5yB
	 vByNKpWPgz+Wlapmb6jiI3Tkh4yx/nvm/zFZd9+tENhXvHPxU+YFnmitxl00tZHElxAfY
	 Pz/sU3AfTbxtZSpHiLhl2Y2KinwR8BtyeSUQqROQ86MfKURciVOfKhxW65sNHMB3K/doG
	 NoAqh3In+X7BRMclOXRUy+e0wHIt6GUMdmmcK86mOn1M9MHHmfJRn38cS6ma0QrU/eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4o2Z1US;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B920606A332;
	Wed,  2 Dec 2026 03:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4o2Z1US
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181549;
	b=OSof7Rh/5Vm6fZdS8AcALGECQiDAeQgDHT7XUL7dwdRn3FnTf6kQkLB/3WSr8psmZ5Tp
	 Mc07QoAOU1gcbd4F3mbF/mSU1/4PqOPf1fD3YRxQI74Ok3UmW8YmpNvez0X/tVOV2RjuE
	 eeD4bMjbZiZXHq6fisopb8tsg6b+t/U4NoCCUS1krb2BsM/phRPHNuMgth+Te9X/j0Kuw
	 23IZ1E20DaY5+QImF70nK7dLe9+rjCK7fjtlJy9VYkzkfl0AMcLc6McaT26iFmr0ERhTy
	 g0FPdKExtNM3yQyPKILLPYguPgqgXnyKxhs2SMLJYDSdrYjFmIU77dqXvRGpoItSghg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181549;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SbDenylm6hWFBj8pg5tj1Zv6noG0Vpidu5ukQwTmm8Y=;
	b=EkXVJKK5idVFeiy0f3aCLUFV6gcoJsMegy5QNXXxZpveO9483oh39gFaxiKMLRDkXKEt
	 P7kZjrM/oiXQSVXAGFuqM7qbVMsYXSMvSvEGMyTnSvG/GomHQ0YJeRGYBT6Y5j0JvYnxm
	 B3bfAAHcP4QBzAdpIeTaswvVGx6gutzrEeUYOouEjR993HKiZN9/KVjUYgG7Nj1SSGBi7
	 AgnNKn3Gz7RnOrfzOPrf7380AvcHgRryIZzQ+3PWJMamxmSqgqz9ahkumS3s8WalhInm8
	 J7QACD+BDypuJCQU8oh8LG/HckeLfpfyuvVRz0LDgneFnQ5CanJwY2vAwSpeTP8Umgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F2F31F000C1;
	Wed,  2 Dec 2026 03:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181549;
	bh=SbDenylm6hWFBj8pg5tj1Zv6noG0Vpidu5ukQwTmm8Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k4o2Z1USriHD4sso0ILMqI5splmd3jw46CQWjoaC+OSNxk2ILRFFhtdfEffCmK4AE
	 40w5/HOHkFkRJCWD2vB9Ih31irK0ozYPb7rlqg1MfPYitR32MxfUepIfI6/djAss0U
	 wAVvc25qxo2ww6RAHzLQAJ10uIItrlepSD+qUKOaY/rJiHsEQTGG8OngEIr7oOgqei
	 k5tCCfHLF/LLloDfMCheJThRGFc26Qk85TpY6QHxWK/lQMZ+NNog8LU9SXyiW4kwaG
	 IwubH1VUEdmvGsl8tr9+/kd0chr7tDkY9WYQ6M1QiexjT6OHkpqJ3qtEUllkB1dyx/
	 Fn2db+rZD17+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDC674F20B;
	Wed,  2 Dec 2026 03:18:57 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 02 Dec 2026 11:18:56 +0800
Subject: [PATCH v3 2/9] media: v4l2-ctrls: add the DV RX audio type control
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
Message-Id: <20261202-upstream-it6625-alsa-i2s-v3-2-4747dd34b30c@ite.com.tw>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181536; l=5492;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=BvVHfTVyfQs3FF4xyPQlxiWQD/fyeHwm+PdvWj8oY2g=;
 b=pcMPED7iM0FD73Guw3SXI7hXmLcCEnwqjj2SBgBuw4Jqwo6T3dihXb4yFKzwcfxTsr7uNsUcN
 5kAadXqAVnKDO/srXkgsO8PqiASus5bLhb/XNi7+gw84iVZOlwwHqE+
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

An HDMI or DisplayPort receiver can pass on linear PCM, compressed audio
in IEC 61937 format, high bit rate (HBR) compressed audio, or one bit
(DSD) audio. Userspace capturing that audio needs to know which kind it
is, for example to decide whether the samples can be played as PCM or
must be passed through to a decoder.

Add a standard read-only menu control, V4L2_CID_DV_RX_AUDIO_TYPE, to the
DV control class with these four values. It describes how the audio is
carried, not the codec: the codec of compressed audio is identified by
the IEC 61937 data.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 .../userspace-api/media/v4l/ext-ctrls-dv.rst       | 25 ++++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-ctrls-defs.c          | 12 +++++++++++
 include/uapi/linux/v4l2-controls.h                 |  7 ++++++
 3 files changed, 44 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/ext-ctrls-dv.rst b/Documentation/userspace-api/media/v4l/ext-ctrls-dv.rst
index 17e18bf6536c4b60caedea57df20a56d33a036fa..2f3bb5d20bb7055905f37999c8ecce39d2e8db82 100644
--- a/Documentation/userspace-api/media/v4l/ext-ctrls-dv.rst
+++ b/Documentation/userspace-api/media/v4l/ext-ctrls-dv.rst
@@ -169,3 +169,28 @@ enum v4l2_dv_it_content_type -
 ``V4L2_CID_DV_RX_AUDIO_PRESENT (boolean)``
     Detects whether the receiver receives audio from the source. This
     read-only control is applicable to HDMI and DisplayPort connectors.
+
+``V4L2_CID_DV_RX_AUDIO_TYPE``
+    (enum)
+
+enum v4l2_dv_rx_audio_type -
+    Reads how the source sends the audio that the receiver receives. It
+    describes the kind of audio stream, not the codec of compressed
+    audio. The value is only meaningful while
+    ``V4L2_CID_DV_RX_AUDIO_PRESENT`` is set. This read-only control is
+    applicable to HDMI and DisplayPort connectors. Possible values are:
+
+.. flat-table::
+    :header-rows:  0
+    :stub-columns: 0
+
+    * - ``V4L2_DV_RX_AUDIO_TYPE_LPCM``
+      - Linear PCM audio.
+    * - ``V4L2_DV_RX_AUDIO_TYPE_IEC61937``
+      - Compressed audio carried as IEC 61937 data, for example AC-3 or
+	DTS. The codec is identified by the IEC 61937 data itself.
+    * - ``V4L2_DV_RX_AUDIO_TYPE_HBR``
+      - High bit rate compressed audio, carried as IEC 61937 data in HDMI
+	High Bit Rate audio packets.
+    * - ``V4L2_DV_RX_AUDIO_TYPE_ONE_BIT``
+      - One bit audio (DSD).
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-defs.c b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
index 579b2d297cc8246dddb4e8d4ab74aed1e6084744..05e8e781d964c488f3f8ce941c10b8474609e86f 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-defs.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
@@ -491,6 +491,13 @@ const char * const *v4l2_ctrl_get_menu(u32 id)
 		"No IT Content",
 		NULL,
 	};
+	static const char * const dv_rx_audio_type[] = {
+		"LPCM",
+		"IEC 61937",
+		"High Bit Rate",
+		"One Bit",
+		NULL,
+	};
 	static const char * const detect_md_mode[] = {
 		"Disabled",
 		"Global",
@@ -722,6 +729,8 @@ const char * const *v4l2_ctrl_get_menu(u32 id)
 	case V4L2_CID_DV_TX_IT_CONTENT_TYPE:
 	case V4L2_CID_DV_RX_IT_CONTENT_TYPE:
 		return dv_it_content_type;
+	case V4L2_CID_DV_RX_AUDIO_TYPE:
+		return dv_rx_audio_type;
 	case V4L2_CID_DETECT_MD_MODE:
 		return detect_md_mode;
 	case V4L2_CID_MPEG_VIDEO_HEVC_PROFILE:
@@ -1182,6 +1191,7 @@ const char *v4l2_ctrl_get_name(u32 id)
 	case V4L2_CID_DV_RX_IT_CONTENT_TYPE:	return "Rx IT Content Type";
 	case V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE: return "Rx Audio Sampling Rate";
 	case V4L2_CID_DV_RX_AUDIO_PRESENT:	return "Rx Audio Present";
+	case V4L2_CID_DV_RX_AUDIO_TYPE:	return "Rx Audio Type";
 
 	case V4L2_CID_FM_RX_CLASS:		return "FM Radio Receiver Controls";
 	case V4L2_CID_TUNE_DEEMPHASIS:		return "De-Emphasis";
@@ -1407,6 +1417,7 @@ void v4l2_ctrl_fill(u32 id, const char **name, enum v4l2_ctrl_type *type,
 	case V4L2_CID_DV_TX_IT_CONTENT_TYPE:
 	case V4L2_CID_DV_RX_RGB_RANGE:
 	case V4L2_CID_DV_RX_IT_CONTENT_TYPE:
+	case V4L2_CID_DV_RX_AUDIO_TYPE:
 	case V4L2_CID_TEST_PATTERN:
 	case V4L2_CID_DEINTERLACING_MODE:
 	case V4L2_CID_TUNE_DEEMPHASIS:
@@ -1687,6 +1698,7 @@ void v4l2_ctrl_fill(u32 id, const char **name, enum v4l2_ctrl_type *type,
 	case V4L2_CID_DV_RX_IT_CONTENT_TYPE:
 	case V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE:
 	case V4L2_CID_DV_RX_AUDIO_PRESENT:
+	case V4L2_CID_DV_RX_AUDIO_TYPE:
 	case V4L2_CID_RDS_RX_PTY:
 	case V4L2_CID_RDS_RX_PS_NAME:
 	case V4L2_CID_RDS_RX_RADIO_TEXT:
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index 52124b7acdeab787978029aa49ea75d0ad4cc534..942a1df3057e3e49c9111f6a27ec1883d964bf64 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -1303,6 +1303,13 @@ enum v4l2_dv_it_content_type {
 #define V4L2_CID_DV_RX_IT_CONTENT_TYPE		(V4L2_CID_DV_CLASS_BASE + 102)
 #define V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE	(V4L2_CID_DV_CLASS_BASE + 103)
 #define V4L2_CID_DV_RX_AUDIO_PRESENT		(V4L2_CID_DV_CLASS_BASE + 104)
+#define V4L2_CID_DV_RX_AUDIO_TYPE		(V4L2_CID_DV_CLASS_BASE + 105)
+enum v4l2_dv_rx_audio_type {
+	V4L2_DV_RX_AUDIO_TYPE_LPCM	= 0,
+	V4L2_DV_RX_AUDIO_TYPE_IEC61937	= 1,
+	V4L2_DV_RX_AUDIO_TYPE_HBR	= 2,
+	V4L2_DV_RX_AUDIO_TYPE_ONE_BIT	= 3,
+};
 
 #define V4L2_CID_FM_RX_CLASS_BASE		(V4L2_CTRL_CLASS_FM_RX | 0x900)
 #define V4L2_CID_FM_RX_CLASS			(V4L2_CTRL_CLASS_FM_RX | 1)

-- 
2.34.1


