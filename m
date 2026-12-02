Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181559;
	b=a+1HObnbLBh3ZicJTsjMDWJdkAlX0Cr4aFCvHobjmvU791yqnGVqFcmChAKJM3YtxyYW
	 eYb+6h4IpY/Ztg87ihad9c77eGatypAVrRTkXbOEzlyevNYJC5CpybquX6dhc2rUDepEo
	 9jP4jdsLVSrnXaL7+R7JhqjftKbNNaxUlAk4g6E/aYYh/AIRp9FhrRLdVTfHTlnLlBv2R
	 Ky55ngvGXKn3EuIoAxCnfhhifSV4U+afYSy7paXJv3d0dZ7KutEAG+7sPOQyAsNtw3fpI
	 dCoDpJRR5rkLvmpIWxWCX6vZXHBYYuWaRdJkm21QyRh8yClwK+3n31NU3EI8jcCXXkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181559;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cIBOizD0tIUhDg1OV41COUU2qlJWRwoh/SXaLDZ2eIA=;
	b=LK2wF804bjFBXC8ChZKKsJKN9QcI9XXfiV/97Go0gLjw/vDxYO+kWqHSRIdtZEGunbhM
	 0bHeKXsirchLBpgpCtSBXGAR+tRweRO6dDqQ1P+XcM941Iqb0QYrHUjzHmDhUUoPaEYoI
	 00jZy5ywBYCyBhjIhi0j6XwdwkRGvIl6SWZZLSiukhSNTI/BYn0j2HW937FYTnkAypBUU
	 V3R9jIdP7zJ9cjBjtJQaKTSnxOOFhEjo6W4W5cIBpSIKO5bs+AV02YwrXEywBUXnVPrve
	 +Lxi3TIePLtTmRMs/lu8Gj89GaDky6ijKTOA6FIHnKo8iRno8CdpXtUi5B4AZCpHaYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ih9niahq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CBA606A69D;
	Wed,  2 Dec 2026 03:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ih9niahq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181559;
	b=nhsd+oXebJIVlg++7DYllL4w54nYP67qg/cEQ6hpvPF8mI507/SQe9nKZPL504QwmtKp
	 6YBtiv00p7RfFnM1jQXni1aeNRw7RulQTa9Ux496TAucS8idsHn7uldi8+SStiSSqU6VW
	 cLVa4I48REAdD6IqyFP9W3jzgfcq2iV8umQ8aTL19ChXno52NzEOHAPuA4uK/CfC7OJNC
	 q/2ihHNH2xIh6WLRXKfRe7qgA2yJsQrpmV0NBF9rX7OhEW0zQ2DTs40Aa5plYuOG0P96z
	 gHYBEYQevMPqMO9NP1Lfuxt+agFciebznUjbk6OUVuEQ1focISBOpEZSeAgvQkgGuFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181559;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cIBOizD0tIUhDg1OV41COUU2qlJWRwoh/SXaLDZ2eIA=;
	b=F1MJbrOTjXkx5dvtqCF2WPRmzxHdOCD2wO3enUMTdNbwGL07e6Ihx+BpNgSGqo+Kfdr9
	 HsGJUR4NbsjfcYH8d225ZaloEL3gT+0DxUQJtyCiRegD0oBxoKSWG/DEkjBDuMbtdZbja
	 j0zRRekvk1sdvUwGrBuhlrZCas/ndzeyt+LCZCMxAhHF9AMOSwzur61mi0JVdusSmMAmt
	 bndMlSzRvjo11p+ACZk76D0gUpaFPdww0HGG92WGxwrnMhtrAbeiJmZoX9bgiL9u56fU+
	 lJ4G1orvof6hPpqhrqHxdyTmyLW1Xy7YoDONMlkQClP6IsgxTj1LVorVkKaVUZnjypQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAC111F00935;
	Wed,  2 Dec 2026 03:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181559;
	bh=cIBOizD0tIUhDg1OV41COUU2qlJWRwoh/SXaLDZ2eIA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ih9niahqSkDmlQkwRfgd/tEVwOg+56dVSobc5GsJd8JP2zvPlJLZOVvaubf7C6pTy
	 AqBr72k6ZAEizDugDq6uofKJ5jtnaC7tzKvzMj6zfG0nogrwqwA32ame+AZFVBcM7K
	 xWaSrN7SZcK+IwMcrRpMnB/HY3cgbogui7J9eyKfzDaYMFE8pG0gXkJPfLW1l2xFuf
	 3aZ1XvaxqHrJ60kFnTjEcyQZNRPQamXye+K4e5J2SaXwPqFGQ16ofNU6dbLh8lS1GR
	 XSzbh0MqaZCb2NG1TWCFzwhEOdd7PrTyduZzhE2ZiDrrVGvrl3YiKSPPcLaxOI82z/
	 ftVrpPsV7aMMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3D3A4F21F;
	Wed,  2 Dec 2026 03:18:58 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 02 Dec 2026 11:19:01 +0800
Subject: [PATCH v3 7/9] media: i2c: it6625: capture compressed and HBR
 audio, not just LPCM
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
Message-Id: <20261202-upstream-it6625-alsa-i2s-v3-7-4747dd34b30c@ite.com.tw>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181536; l=9547;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=q92GlFdNpPr5Fl1ZLw++5zE/5o2zZSgIa4fcR53bAO0=;
 b=jqkfH6n8XYEeOpKfhXbQGt8wGE+IJWIyZD0VZpTrM/ghB5rqf2fIZEoYSrXbqfdUZxbqRP8sS
 HoKwXW9O048Dz0GnmbCEFiNP28Riozo1J8qAbs7D7FwvMb9u8lrXUBU
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

The capture DAI accepts only LPCM. The bridge also outputs compressed
IEC 61937 streams (AC-3, DTS, ...) and high bit rate (HBR) streams
(Dolby TrueHD/MAT, DTS-HD Master Audio) on the same I2S interface, but
these are rejected.

Add it6625_audio_xport(), which derives the I2S frame rate and slot
count from the stream's coding type and sampling rate. LPCM is
unchanged. A compressed stream is carried in 2 slots at its own
sampling rate, except at the HBR rates of 768 kHz and 705.6 kHz, where
one IEC 61937 stream is spread over 8 slots on 4 data lines at a quarter
of that rate. The sampling rate, not the coding type the bridge
reports, selects the layout. A compressed stream at 768 kHz or 705.6 kHz
is rejected when fewer than 4 data lines are connected.

Use the derived rate and channel count in the eligibility check, the
startup constraints and the hw_params comparison. DSD is still
rejected. The driver does not parse the compressed data: userspace
receives the IEC 61937 words as they are.

Report the stream's type through the standard V4L2_CID_DV_RX_AUDIO_TYPE
control, so that userspace can tell LPCM, compressed, HBR and one-bit
streams apart without parsing the audio InfoFrame. As HDMI carries audio
above 192 kHz only in high bit rate audio packets, a compressed stream
is reported as HBR above 192 kHz and as IEC 61937 otherwise.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 drivers/media/i2c/it6625.c | 120 +++++++++++++++++++++++++++++++++++++++------
 1 file changed, 104 insertions(+), 16 deletions(-)

diff --git a/drivers/media/i2c/it6625.c b/drivers/media/i2c/it6625.c
index 5cb8b15ea8f7024ae4c463b045bca3edd902326a..0b8fff8fd993b2090e97390e090043d4af32561c 100644
--- a/drivers/media/i2c/it6625.c
+++ b/drivers/media/i2c/it6625.c
@@ -101,6 +101,9 @@ MODULE_PARM_DESC(debug, "debug level (0-3)");
 #define REG_HDMI_AUDIO_INFO3 0x6D
 #define M_AUD_TYPE  GENMASK(1, 0)
 #define AUD_TYPE_LPCM 0
+#define AUD_TYPE_NLPCM 1
+#define AUD_TYPE_HBR 2
+#define AUD_TYPE_DSD 3
 #define B_AUD_MS  BIT(2)
 #define B_AUD_3D  BIT(3)
 
@@ -119,6 +122,11 @@ MODULE_PARM_DESC(debug, "debug level (0-3)");
 #define IT6625_AUDIO_MAX_LANES 8
 #define IT6625_AUDIO_MAX_CHANNELS 8
 #define IT6625_AUDIO_MAX_RATE 192000
+/* highest rate HDMI carries in audio sample packets; above: HBR packets */
+#define IT6625_HDMI_ASP_MAX_RATE 192000
+/* HBR: one IEC 61937 stream spread over 4 lanes (8 slots) per frame */
+#define IT6625_AUDIO_HBR_LANES 4
+#define IT6625_AUDIO_HBR_CHANNELS 8
 /* status re-check period while a capture stream is open */
 #define IT6625_AUDIO_REFRESH_MS 200
 /* re-checks after an event that left present audio without a valid rate */
@@ -327,6 +335,7 @@ struct it6625 {
 	struct v4l2_ctrl *ctrl_5v_detect;
 	struct v4l2_ctrl *ctrl_audio_sampling_rate;
 	struct v4l2_ctrl *ctrl_audio_present;
+	struct v4l2_ctrl *ctrl_audio_type;
 	struct v4l2_ctrl *ctrl_link_freq;
 
 	struct delayed_work hpd_delayed_work;
@@ -1065,6 +1074,24 @@ static void it6625_audio_refresh(struct it6625 *it6625)
 	spin_unlock_irqrestore(&it6625->audio_lock, flags);
 }
 
+/*
+ * V4L2_CID_DV_RX_AUDIO_TYPE of a stream. A compressed stream is HBR when
+ * its rate is above what audio sample packets carry, whichever of NLPCM
+ * and HBR the bridge reports.
+ */
+static u32 it6625_audio_type_to_v4l2(const struct it6625_audio_stream *s)
+{
+	switch (s->type) {
+	case AUD_TYPE_LPCM:
+		return V4L2_DV_RX_AUDIO_TYPE_LPCM;
+	case AUD_TYPE_DSD:
+		return V4L2_DV_RX_AUDIO_TYPE_ONE_BIT;
+	default:
+		return it6625_audio_fs_to_rate(s->fs_code) > IT6625_HDMI_ASP_MAX_RATE ?
+		       V4L2_DV_RX_AUDIO_TYPE_HBR : V4L2_DV_RX_AUDIO_TYPE_IEC61937;
+	}
+}
+
 /*
  * Selecting the published sample and writing both controls happen under
  * the control handler lock, so a stale sample never overwrites a newer one.
@@ -1086,6 +1113,9 @@ static int it6625_audio_update_ctrls(struct it6625 *it6625)
 	if (!ret)
 		ret = __v4l2_ctrl_s_ctrl(it6625->ctrl_audio_present,
 					 info.present);
+	if (!ret)
+		ret = __v4l2_ctrl_s_ctrl(it6625->ctrl_audio_type,
+					 it6625_audio_type_to_v4l2(&info.stream));
 
 	v4l2_ctrl_unlock(it6625->ctrl_audio_present);
 
@@ -2138,7 +2168,7 @@ static int it6625_v4l2_init_controls(struct v4l2_subdev *sd)
 	bool cphy_3trio = it6625->bus_type == V4L2_MBUS_CSI2_CPHY &&
 			   it6625->csi_lanes == 3;
 
-	v4l2_ctrl_handler_init(hdl, 4);
+	v4l2_ctrl_handler_init(hdl, 5);
 
 	it6625->ctrl_5v_detect =
 		v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_DV_RX_POWER_PRESENT,
@@ -2150,6 +2180,10 @@ static int it6625_v4l2_init_controls(struct v4l2_subdev *sd)
 				     NULL);
 	it6625->ctrl_audio_present =
 		v4l2_ctrl_new_custom(hdl, &it6625_ctrl_audio_present, NULL);
+	it6625->ctrl_audio_type =
+		v4l2_ctrl_new_std_menu(hdl, NULL, V4L2_CID_DV_RX_AUDIO_TYPE,
+				       V4L2_DV_RX_AUDIO_TYPE_ONE_BIT, 0,
+				       V4L2_DV_RX_AUDIO_TYPE_LPCM);
 	it6625->ctrl_link_freq =
 		v4l2_ctrl_new_int_menu(hdl, NULL, V4L2_CID_LINK_FREQ, 0, 0,
 				       cphy_3trio ? it6626_cphy_3trio_link_freq :
@@ -2193,26 +2227,73 @@ static unsigned int it6625_audio_max_channels(const struct it6625 *it6625)
 	return min(2U * it6625->audio_lanes, IT6625_AUDIO_MAX_CHANNELS);
 }
 
+/*
+ * I2S frame rate and slot count that carry this stream. Pure, callable in
+ * atomic context; returns -ENODEV for a stream the I2S output can't carry.
+ *
+ * LPCM goes out as is. A compressed IEC 61937 stream at up to 192 kHz
+ * takes 2 slots at its own sampling rate, whatever channel count the
+ * source signals. An HBR stream (AUD_FS 768 or 705.6 kHz) is one IEC 61937
+ * stream at 4x the frame rate spread over 4 lanes: 8 slots at a quarter of
+ * that rate.
+ *
+ * The rate, not the NLPCM/HBR coding type the bridge reports, selects
+ * the layout of a compressed stream.
+ */
+static int it6625_audio_xport(const struct it6625 *it6625,
+			      const struct it6625_audio_stream *s,
+			      u32 *rate, unsigned int *channels)
+{
+	u32 fs = it6625_audio_fs_to_rate(s->fs_code);
+
+	if (!fs)
+		return -ENODEV;
+
+	switch (s->type) {
+	case AUD_TYPE_LPCM:
+		*rate = fs;
+		*channels = s->channels;
+		break;
+	case AUD_TYPE_NLPCM:
+	case AUD_TYPE_HBR:
+		if (fs == 768000 || fs == 705600) {
+			*rate = fs / IT6625_AUDIO_HBR_LANES;
+			*channels = IT6625_AUDIO_HBR_CHANNELS;
+		} else {
+			*rate = fs;
+			*channels = 2;
+		}
+		break;
+	default:
+		return -ENODEV;
+	}
+
+	if (*rate > IT6625_AUDIO_MAX_RATE)
+		return -ENODEV;
+
+	if (*channels < 2 || *channels % 2 ||
+	    *channels > it6625_audio_max_channels(it6625))
+		return -ENODEV;
+
+	return 0;
+}
+
 /* can this audio status be captured? Pure check, callable in atomic context. */
 static int it6625_audio_check(const struct it6625 *it6625,
 			      const struct it6625_audio_info *info)
 {
 	const struct it6625_audio_stream *s = &info->stream;
-	u32 rate = it6625_audio_fs_to_rate(s->fs_code);
+	unsigned int channels;
+	u32 rate;
 
 	if (!info->read_ok || !info->vid_stable || !info->present ||
 	    info->avmute)
 		return -ENODEV;
 
-	if (s->out_if != AUD_OUT_IF_I2S || s->type != AUD_TYPE_LPCM ||
-	    s->multi_stream || s->is_3d)
-		return -ENODEV;
-
-	if (!rate || rate > IT6625_AUDIO_MAX_RATE)
+	if (s->out_if != AUD_OUT_IF_I2S || s->multi_stream || s->is_3d)
 		return -ENODEV;
 
-	if (s->channels < 2 || s->channels % 2 ||
-	    s->channels > it6625_audio_max_channels(it6625))
+	if (it6625_audio_xport(it6625, s, &rate, &channels))
 		return -ENODEV;
 
 	if (!it6625_audio_wl_bits(s->i2s_wl))
@@ -2288,8 +2369,9 @@ static int it6625_dai_startup(struct snd_pcm_substream *substream,
 	struct it6625 *it6625 = dai_to_6625(dai);
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct it6625_audio_info info;
+	unsigned int channels;
 	unsigned long flags;
-	u32 gen;
+	u32 gen, rate;
 	int ret;
 
 	it6625_s_ctrl_audio(&it6625->sd);
@@ -2305,13 +2387,16 @@ static int it6625_dai_startup(struct snd_pcm_substream *substream,
 	if (ret)
 		return ret;
 
+	/* the check above passed, so this can't fail */
+	it6625_audio_xport(it6625, &info.stream, &rate, &channels);
+
 	ret = snd_pcm_hw_constraint_single(runtime, SNDRV_PCM_HW_PARAM_RATE,
-					   it6625_audio_fs_to_rate(info.stream.fs_code));
+					   rate);
 	if (ret < 0)
 		return ret;
 
 	ret = snd_pcm_hw_constraint_single(runtime, SNDRV_PCM_HW_PARAM_CHANNELS,
-					   info.stream.channels);
+					   channels);
 	if (ret < 0)
 		return ret;
 
@@ -2389,18 +2474,21 @@ static int it6625_dai_hw_params(struct snd_pcm_substream *substream,
 				struct snd_soc_dai *dai)
 {
 	struct it6625 *it6625 = dai_to_6625(dai);
-	const struct it6625_audio_stream *s;
+	unsigned int channels;
 	unsigned long flags;
+	u32 rate;
 	int ret;
 
 	it6625_s_ctrl_audio(&it6625->sd);
 
 	spin_lock_irqsave(&it6625->audio_lock, flags);
 	ret = it6625_audio_validate_locked(it6625);
-	s = &it6625->audio_accepted;
+	if (!ret)
+		ret = it6625_audio_xport(it6625, &it6625->audio_accepted,
+					 &rate, &channels);
 	if (!ret &&
-	    (params_rate(params) != it6625_audio_fs_to_rate(s->fs_code) ||
-	     params_channels(params) != s->channels ||
+	    (params_rate(params) != rate ||
+	     params_channels(params) != channels ||
 	     params_format(params) != SNDRV_PCM_FORMAT_S32_LE))
 		ret = -EINVAL;
 	spin_unlock_irqrestore(&it6625->audio_lock, flags);

-- 
2.34.1


