Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181539;
	b=BGPqJxKlh9lrZSPMFJSMOK0YaG4a55JGe9k/HzD9gpq4VPxa3kAFrVXjbUHKDPXKyWyr
	 NSgvoMLBCmONQYqRkl1E80Q6GZuF4HvNOyZheeENAvb/obKJjh1gqbNlynSQ3tbUyurF+
	 8yhSwHRTcRXy3JDxN383E7qVnECbXG1ovtaK06wHIHqpaKoxfvK9OWw1ASS0MFeC9Qi4Y
	 vDhclRnCFtY6nESxsLLeFtovcsb55E6WpIthMPSd6LFaVf9pr5TSi6CdRPn1qvy3RQsgj
	 xt0tnG5Nv8PTjWxAwczZvg/VxRvrC3fj6qjo4T5erij0kJ2R4YcZENuATA5EnjGLKQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181539;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EuzVkEfJEigRgKoGT7AA3JjMSZ/1FIHAX3VrtH/623g=;
	b=jgrCcmDSOBSLEU5Wb36OkjzhVkM3V3hiwtQIHxAT8hVvtL2Hp/3Ll6NFFtp3oF/RYDv7
	 iXLT3vJSUdc8Re5u0JjnDtelHJbFS/C8iwCuuIYW03ssuEUfsLwyvXcfTwjkSCpDPGCsp
	 7SwDlZtu9UiX8cSz5sDfjPKrKVin8qNKiDUj0DmZeFIgk7hd248B7VD0YRIeeEEObLTwn
	 Ae2tEkMogDt9GIDCF6pSy71POzaC13aZYbb5EIYqRv2kaC0EOHc8WXHaDEyiRCMCd+wc8
	 CBgZaSb/sXeT63NMF4lBFKZBwzsEQKjnrbJrCLqHkv5fOzen4+pBCbQ43KdyGc8Bk5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geRNUnla;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E4A606A31A;
	Wed,  2 Dec 2026 03:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geRNUnla
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181539;
	b=abiJJUcFluVw8Uzi7SDNLlmR9A2qMsqwKHacDOz5IJdLiiF4Q1NqGaKm69X5e91uEfxT
	 es51Kv6RKEK687W6Q02wzE0J0cwwRiS0imTukQCk2o9bnJHeiRjvWTiTNgTwbQsUoG7fN
	 hnFa2xNzbhPXG/jezqdnlOMTbzVtr2zN5Mpu7fWcCUSWEPdqcunYjYBfg++DZZ9x0xogS
	 fPGm2uctx5iigPtRj4hJLf2w17XKolC0hkEd5GNUig39ljitDeU8A+DacN+JlmXprRGEj
	 r0W1ZRjP2oUmvKZIl32zngeXPovQlNCno4lrGjvAYyZiSKVFg38To2CnW+iJv6wv3yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EuzVkEfJEigRgKoGT7AA3JjMSZ/1FIHAX3VrtH/623g=;
	b=SEp0Bd/xv1dcHwPZO71mX1Qol0ecepvMFrYH0JmRs2IoB5SZvKu7J92nESu2xXbGd55W
	 iDRNfLHoim3j1/DnZFALcEtIYopGsTHqbop3mTqinHOs5hxYe3YKmfiLWlyJtss5qBNIl
	 2Jx0O0DgPNgax6FPbBYK8ZvRf8io62geB+5nA+V2AmKd1M+nutDSbz3nvWBC3FWY5Nj7h
	 2nHkUJSCjSC0MqNoqRJoaUubOmhl4wIfcQ8Vy9UZfbGT5ixmj1aQ5mBECtwYaIX9ugeyW
	 rnlJ6pxga0gsduyZ8A8qpxHcT60K5BId7ND701dqEA33dCrpJHGj1pevpyeiuIMctUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 272DE1F00899;
	Wed,  2 Dec 2026 03:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181539;
	bh=EuzVkEfJEigRgKoGT7AA3JjMSZ/1FIHAX3VrtH/623g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=geRNUnlagioRevjibGmzY3EgmeLWf19XfkQXbvnWfA7HBoBNO3D6sXNqpQq9CGmOR
	 DT5CniuXkXW+Fu66uwo5mvPr5TO5GL1tROmCkvM801S/e/Nxx0jg8K/qAlF6I19SK/
	 XpgVuwVBTPT7d/5zf8hvAJMJalo9/ROwDY6N9gHE5tD+DWwljJZ/BPowBdG93mlrz8
	 AadkKPH2lHnKUiMBBEQLxppUoGlAxKoVm46cugYHiQOYPgAKvhJ9nLYhtdheN1uuZ4
	 G9cozytT3DnFG8bX2BmB5/OhAl7e/KNF8WqzD5hO+Gk0lrSV6h9dRXsWQNt9tnig6Y
	 HvyuhT5LKEi5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A79454F203;
	Wed,  2 Dec 2026 03:18:57 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 02 Dec 2026 11:18:55 +0800
Subject: [PATCH v3 1/9] media: v4l2-ctrls: add DV RX audio sampling rate
 and present controls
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
Message-Id: <20261202-upstream-it6625-alsa-i2s-v3-1-4747dd34b30c@ite.com.tw>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181536; l=4458;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=sQY2tdWCkWENLeTLZrI7jLbda7oBIwPN5hNJGtyAVjM=;
 b=CjvI4cQkoHvPNVUHKkfkLSw87vpxUkbncEbF9j8r7QBlcUDcLsSFs+fj/r7dhmN+IJ+aSFrtJ
 FGMkkd6gt/lDrSgiiDO0Grt7dNVVo9nZQtGXxs93jymtgovn/KO45i5
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

HDMI and DisplayPort receivers can report whether the source sends audio
and at which sampling rate. Drivers expose this today through
driver-specific controls (tc358743 and IT6625 each define their own pair),
so userspace has to know every driver to find it.

Add two standard read-only controls to the DV control class:
V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE, the sampling rate in Hz, and
V4L2_CID_DV_RX_AUDIO_PRESENT, whether audio is present. The sampling
rate is only meaningful while audio is present; it is 0 when the
receiver cannot determine it. Drivers set the range of the sampling
rate control.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 Documentation/userspace-api/media/v4l/ext-ctrls-dv.rst | 11 +++++++++++
 drivers/media/v4l2-core/v4l2-ctrls-defs.c              |  5 +++++
 include/uapi/linux/v4l2-controls.h                     |  2 ++
 3 files changed, 18 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/ext-ctrls-dv.rst b/Documentation/userspace-api/media/v4l/ext-ctrls-dv.rst
index 5918dde83efb324cd27cc4c771245cd2c38d0b0e..17e18bf6536c4b60caedea57df20a56d33a036fa 100644
--- a/Documentation/userspace-api/media/v4l/ext-ctrls-dv.rst
+++ b/Documentation/userspace-api/media/v4l/ext-ctrls-dv.rst
@@ -158,3 +158,14 @@ enum v4l2_dv_it_content_type -
     from a computer as opposed to content from a TV broadcast or an
     analog source. See ``V4L2_CID_DV_TX_IT_CONTENT_TYPE`` for the
     available content types.
+
+``V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE (integer)``
+    Reads the sampling rate, in Hz, of the audio that is present on the
+    receiver's input. It is 0 if audio is present but the receiver cannot
+    determine the sampling rate. The value is only meaningful while
+    ``V4L2_CID_DV_RX_AUDIO_PRESENT`` is set. This read-only control is
+    applicable to HDMI and DisplayPort connectors.
+
+``V4L2_CID_DV_RX_AUDIO_PRESENT (boolean)``
+    Detects whether the receiver receives audio from the source. This
+    read-only control is applicable to HDMI and DisplayPort connectors.
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-defs.c b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
index e062f2088490470c42d6c579ff7675be454a29b0..579b2d297cc8246dddb4e8d4ab74aed1e6084744 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-defs.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
@@ -1180,6 +1180,8 @@ const char *v4l2_ctrl_get_name(u32 id)
 	case V4L2_CID_DV_RX_POWER_PRESENT:	return "Power Present";
 	case V4L2_CID_DV_RX_RGB_RANGE:		return "Rx RGB Quantization Range";
 	case V4L2_CID_DV_RX_IT_CONTENT_TYPE:	return "Rx IT Content Type";
+	case V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE: return "Rx Audio Sampling Rate";
+	case V4L2_CID_DV_RX_AUDIO_PRESENT:	return "Rx Audio Present";
 
 	case V4L2_CID_FM_RX_CLASS:		return "FM Radio Receiver Controls";
 	case V4L2_CID_TUNE_DEEMPHASIS:		return "De-Emphasis";
@@ -1317,6 +1319,7 @@ void v4l2_ctrl_fill(u32 id, const char **name, enum v4l2_ctrl_type *type,
 	case V4L2_CID_RDS_RX_TRAFFIC_ANNOUNCEMENT:
 	case V4L2_CID_RDS_RX_TRAFFIC_PROGRAM:
 	case V4L2_CID_RDS_RX_MUSIC_SPEECH:
+	case V4L2_CID_DV_RX_AUDIO_PRESENT:
 		*type = V4L2_CTRL_TYPE_BOOLEAN;
 		*min = 0;
 		*max = *step = 1;
@@ -1682,6 +1685,8 @@ void v4l2_ctrl_fill(u32 id, const char **name, enum v4l2_ctrl_type *type,
 	case V4L2_CID_DV_TX_EDID_PRESENT:
 	case V4L2_CID_DV_RX_POWER_PRESENT:
 	case V4L2_CID_DV_RX_IT_CONTENT_TYPE:
+	case V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE:
+	case V4L2_CID_DV_RX_AUDIO_PRESENT:
 	case V4L2_CID_RDS_RX_PTY:
 	case V4L2_CID_RDS_RX_PS_NAME:
 	case V4L2_CID_RDS_RX_RADIO_TEXT:
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index d17e41d51d2ec1ccb9e8ceb3ccc89ebc4381a4cd..52124b7acdeab787978029aa49ea75d0ad4cc534 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -1301,6 +1301,8 @@ enum v4l2_dv_it_content_type {
 #define V4L2_CID_DV_RX_POWER_PRESENT		(V4L2_CID_DV_CLASS_BASE + 100)
 #define V4L2_CID_DV_RX_RGB_RANGE		(V4L2_CID_DV_CLASS_BASE + 101)
 #define V4L2_CID_DV_RX_IT_CONTENT_TYPE		(V4L2_CID_DV_CLASS_BASE + 102)
+#define V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE	(V4L2_CID_DV_CLASS_BASE + 103)
+#define V4L2_CID_DV_RX_AUDIO_PRESENT		(V4L2_CID_DV_CLASS_BASE + 104)
 
 #define V4L2_CID_FM_RX_CLASS_BASE		(V4L2_CTRL_CLASS_FM_RX | 0x900)
 #define V4L2_CID_FM_RX_CLASS			(V4L2_CTRL_CLASS_FM_RX | 1)

-- 
2.34.1


