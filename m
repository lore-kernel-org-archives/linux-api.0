Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181549;
	b=REMKhaHN1WPeGbnhc3AITciM1cKHSYTLFFLdg4qSuZ7sf0TGAaMvC1nHYKkfmKfnAnhH
	 uHQA5Ko9yhu1tphxCBP8C6N/aRiNioTVnaUhH7FyADM2RpeKTKguTuFdOErpwp7SilH7F
	 ZTYwEVUpgcIoBBc5QzMmSRsnRMJgDd4NtkHitUdWc0kF7lV/S7ydYYYpAcuCRVL2BsLA5
	 AdZGoyovANHDigLJIM94Zyml/1nJ9PI0sftTk3l09EnQr7Ysxwsi4FMuQgNcHu6HYAEuh
	 JR80b5b0aydTFZMv0fyBdj1OApSctFOSys+miHZQwJ8KocekfLd4QddvXI+pp77qfSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181549;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TjsmV2gDN4jIr6kui1caZgeF2Lb5RCb2TY4FnroWuI4=;
	b=BTA/I27OpLdfaJk6JszBnHV9lIuXvhf62UP+v/2wNFGC3WrRmmcihBKxeOfJmuFICwWC
	 GiQ2nFwMYCBytYA1XmhrST1klFn+0v8hN3rsA6g2VzD6lZmmVuHjTflhiKCHf3/gg6F+g
	 flbf7TjQwMEID0MRKB58BLuLGEB4OE3AdxPl7se3uD2ovDSH2Ynqqg/x8grLMK4am5N+u
	 XgS2BC0D2gbQSz27S7qolL6AI7UZuLcA+4YLgCG3CcC7ArI/GFuTbNwEJWExHboayv5Nn
	 5OZtcMr4MgghBvT3wMnvg3EBcHWmJIq4bgNiCzXC9Pi17G8rvHAdRxCY2POSHgahuiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB7eODd+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FF7606A335;
	Wed,  2 Dec 2026 03:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB7eODd+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181548;
	b=WPrS3dGntBIeuaH+PBU3OxDyWefot2w6DOjnYHKw3ENiGHAqspyuUtTgmpGJIfP/E/n8
	 BM3iStK5mzo6n8Z40FgcRLCnZQSZfnuGJn8VwIPmGgzu2toznGRjPpZ5JMIqlL6ln/HvM
	 PMvWYwcVZoflskmKcKN3Z8qewvx5vKCEFaEqIy0jlkOYih1dZvHZFLHHpzkk2Fna1xZ0C
	 TUQGiG808ies7chofirPTzVS59XiRFdhKG23cgXOKt3o7pAHOTOaTLuXPnWI8EahZnIcO
	 7++fB1j7sQJXU1IjE7uxfXoqaYu+WFfl2w1HhdFuaa9Nq/1bZc+Rc1hTsDnuGWlbg+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181548;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TjsmV2gDN4jIr6kui1caZgeF2Lb5RCb2TY4FnroWuI4=;
	b=Zul1vYNpKOm2ghhruFaNCQ96HYH20tYF3bTMSn4wogjlRYA58Oqbjrm3E3AfabxS9fs+
	 wcAzDa7GRDMSlGf/XOa4zNmO7HcYYuP1mIole6APYOyZ4ml21C01gbduafz0rNZNykeT2
	 Tk3Bu6Zduh53pp377quUCSglJHUB1vpze2RAoWHB7TJ9HCw9tUeOoLILZEy7ZdCy3PN1o
	 d9TEZ3G8gEEiUF6lWNJ329qXIvdwWAXIpoQYZeo2Z9YLrD5y3lonjhO58X5wPFwskgdMc
	 ELP+ArMFEdftAaw+2/SKK6PVb6JkIESvhyJiaq1iI12ta8sOKZ3sE5frGzH2f33HNPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 796E11F00893;
	Wed,  2 Dec 2026 03:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181548;
	bh=TjsmV2gDN4jIr6kui1caZgeF2Lb5RCb2TY4FnroWuI4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BB7eODd+0ZRVqA8Y9AyPjlmIbCHj0xmgqSMbed/CQ8obwSiwwBha/Drbh1UZ0wr/a
	 jMfFX+nCsSK2AIz/2IXey3spg2sn35SiTR+51FdHMuTusfasRmev1LjKOnxF2/Lzd/
	 /jLNMU1i/c2BToTZsUVd5cJm4SmtDCEkDN7WPPNRg6YVacLcglX4W70OW6eUYbq2PI
	 wbifczzp+4Rgo9LoY/9GQmrSbK9svqumVo5jw/O+IEch+Jp/+UYBrhgqJNB0gxfdVI
	 ZM3VCrZSgL5AyWXGZBFsLo3lLv0VIQdPm7/8dTHArMvoR3rwUpdsCLTBrjR77WYuHl
	 3MUXUASfyEq4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 034EF4F20F;
	Wed,  2 Dec 2026 03:18:58 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 02 Dec 2026 11:18:57 +0800
Subject: [PATCH v3 3/9] media: i2c: tc358743: also report the standard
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
Message-Id: <20261202-upstream-it6625-alsa-i2s-v3-3-4747dd34b30c@ite.com.tw>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181536; l=2979;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=6URyCH170ZktqzUgpr5IReRWpzs+tPIkF20CQ5qpfyY=;
 b=/Ep8U6tQoaThaTd/bbokXyI2tu7cgHdvlWVK5HquT6Uqs7/Pz2/9ETmw4yB6BkASVx+1m9vZp
 Tf6H6a0V4r1B9D7WxDLVIflZ0zm71ZK9iqhR83RCssEESpzpoDI60yW
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

The driver reports the HDMI audio sampling rate and whether audio is
present through its custom controls TC358743_CID_AUDIO_SAMPLING_RATE and
TC358743_CID_AUDIO_PRESENT. There are now standard controls for both:
V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE and V4L2_CID_DV_RX_AUDIO_PRESENT.

Add the standard controls and set them together with the custom ones,
from the same values. The custom controls are kept, since userspace may
already use them.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 drivers/media/i2c/tc358743.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/tc358743.c b/drivers/media/i2c/tc358743.c
index d9cd0563d50b62e90387397210e80a8b10f0988f..873fc22d030a3cc87c79e35eb57579eba902432f 100644
--- a/drivers/media/i2c/tc358743.c
+++ b/drivers/media/i2c/tc358743.c
@@ -95,6 +95,8 @@ struct tc358743_state {
 	struct v4l2_ctrl *detect_tx_5v_ctrl;
 	struct v4l2_ctrl *audio_sampling_rate_ctrl;
 	struct v4l2_ctrl *audio_present_ctrl;
+	struct v4l2_ctrl *audio_sampling_rate_std_ctrl;
+	struct v4l2_ctrl *audio_present_std_ctrl;
 
 	struct delayed_work delayed_work_enable_hotplug;
 
@@ -589,17 +591,27 @@ static int tc358743_s_ctrl_detect_tx_5v(struct v4l2_subdev *sd)
 static int tc358743_s_ctrl_audio_sampling_rate(struct v4l2_subdev *sd)
 {
 	struct tc358743_state *state = to_state(sd);
+	int rate = get_audio_sampling_rate(sd);
+	int ret;
 
-	return v4l2_ctrl_s_ctrl(state->audio_sampling_rate_ctrl,
-			get_audio_sampling_rate(sd));
+	ret = v4l2_ctrl_s_ctrl(state->audio_sampling_rate_ctrl, rate);
+	if (ret)
+		return ret;
+
+	return v4l2_ctrl_s_ctrl(state->audio_sampling_rate_std_ctrl, rate);
 }
 
 static int tc358743_s_ctrl_audio_present(struct v4l2_subdev *sd)
 {
 	struct tc358743_state *state = to_state(sd);
+	bool present = audio_present(sd);
+	int ret;
 
-	return v4l2_ctrl_s_ctrl(state->audio_present_ctrl,
-			audio_present(sd));
+	ret = v4l2_ctrl_s_ctrl(state->audio_present_ctrl, present);
+	if (ret)
+		return ret;
+
+	return v4l2_ctrl_s_ctrl(state->audio_present_std_ctrl, present);
 }
 
 static int tc358743_update_controls(struct v4l2_subdev *sd)
@@ -2217,11 +2229,20 @@ static int tc358743_probe(struct i2c_client *client)
 	}
 
 	/* control handlers */
-	v4l2_ctrl_handler_init(&state->hdl, 3);
+	v4l2_ctrl_handler_init(&state->hdl, 5);
 
 	state->detect_tx_5v_ctrl = v4l2_ctrl_new_std(&state->hdl, NULL,
 			V4L2_CID_DV_RX_POWER_PRESENT, 0, 1, 0, 0);
 
+	state->audio_sampling_rate_std_ctrl =
+		v4l2_ctrl_new_std(&state->hdl, NULL,
+				  V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE,
+				  0, 768000, 1, 0);
+
+	state->audio_present_std_ctrl =
+		v4l2_ctrl_new_std(&state->hdl, NULL,
+				  V4L2_CID_DV_RX_AUDIO_PRESENT, 0, 1, 1, 0);
+
 	/* custom controls */
 	state->audio_sampling_rate_ctrl = v4l2_ctrl_new_custom(&state->hdl,
 			&tc358743_ctrl_audio_sampling_rate, NULL);

-- 
2.34.1


