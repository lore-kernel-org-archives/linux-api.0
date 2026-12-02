Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181553;
	b=TFmCn3fNXJpxKRwiQHhOMZJwGYVZjqXJQlsAPe5weRu28sFLJK6NfrbW5c4DBfmN2089
	 L+ds4mgu6NC41i/tyNm33fScYAbU6tjGatq0kvgnPP/YBw8JHTeeEC2rNTaC2fJysfxqW
	 aYryB1VgyIx9q/8ahgpEsRExtk9WfSrdyWrFXR+EkEn9YKi67/rpX9tXsXMcPWSL44OIg
	 PuEnv2+0ptRpOEeGciHMAr/bV5oijFSucSWfmVf9YPrQV+9wpOxtvfRoE4A9Ys4I71T9W
	 8BwdiBuFF8a0fP/A4BnHG865LYms9cQh2SNOsf0C0gLJyUS3E7E1aAbNQ0O2Txk5uQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181553;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ajDXKGyChgANCRo8m4vG1LVZh8SS843LmTlk9MM5dY=;
	b=XUzbnOhZ5K25ikg/fGWuSNKF4Mt1bDXKaCQlwTEbyqhyQ8x5Q7Cg5WHBplmrJ0KDnmOr
	 Q7+jF3WUS1qNfAWGW3OwLkhHMKBfdH0ZxvHSOx2wyIOjhcX/FIBOKKff0iEkQjSRK7WwN
	 RWYDEHnHgoI0ZOTjnU41gFX0mJVz24q85JZWdvhqPLjWb0ad+qW5mBEKay2QzMs9QqPrY
	 GBLNfqwwB60iCOFbeBfRU52YuvwlrX/p09HTbmn/EjwagzpUuv3tIhOIee/2DI9ib1WWf
	 iDnjkRkYlz5o6v+8xdBgfw8FzHCReqSlyrF08env6a9LfpLLpnkrcdjES21dvlzQM1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPW2tPLt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F52606A6B6;
	Wed,  2 Dec 2026 03:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPW2tPLt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181552;
	b=LUYoP832v4cXqggWN0VNvpLHWzcAH4N4Nb2EA+tRwXTAtswqbkBDsr5D5PgT2b1xmJ2b
	 ptEdlAgUEcFmtY0M/B0NcgWumm9n3m05NtaizN+btZlM/6gjKEt+9pJsSpvNNu5tT8usN
	 iZ9a8I7PYXfpLKAcfWbG8fk5f4v3EbUDo8CeBdvMvVZyzkYg5g9/eIur+7DpkaC79tDgG
	 272QbnYUjuXGLFWx07txn48qKV7UUKDWUmzVJoBmB/5fEIsaHnS6xz2z1PiMXh7nAa4zL
	 feqIEk+lhnBm3kzr3FMJjYUL7SwQTFxj9kH0WYPv505uoWHmRdGgcjhSOa379wOk/oQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181552;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ajDXKGyChgANCRo8m4vG1LVZh8SS843LmTlk9MM5dY=;
	b=Clh7I6XWJTC9IItBoRMtqsrSvnYJcfqzEIO0ySw+eJSkw3aV02B5koLtSFglpfvm7VuS
	 G5fMBiLgNVYZ/NV/chUvZ5JTBW5M36CT6sZHFb6w56ya284DRZyuhOocAMa3sTlGGHVeB
	 qCE8EdhY2m9eavbcH+rGPaQDl8JNeiMvZfvkw6haauLBQVFAvPTD8otaj7wut2/ewxyZR
	 B45TxQ4DNHOC79geWN2a2ZuWQe3dYoJ6dFY6Z2QJboHq6ScWYy519XxDP7ECVc+6NH57N
	 87RmoP7QUmOOo4NkhOLinkaJlK3TaceUzJWeamJyBdSD6F3N3fzGvrJYyW/D8iB8H0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF2431F00936;
	Wed,  2 Dec 2026 03:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181552;
	bh=1ajDXKGyChgANCRo8m4vG1LVZh8SS843LmTlk9MM5dY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FPW2tPLtpQSOK/ubNiAZpTeqYiwDWLH3284LHB0CrN3YYBdDJclz+yyTq+Ttj0Uco
	 pOz1uNGr8QFuVR3E/B7f6oH56Gjm+H3+0f6aC6vW3i0w3eGYhDO48guSMWZUj0z2pe
	 yFXsCjiXJTCxiOflBRvPJcUXO+vqor7pQqlOlOz7K7f4FskJiJQztclMvOF2IDQZml
	 79FVamxLlb8F0nByX5EwxCIXaSgr5D+nWQ/CSG+l3Ov2somA6uw2h/6XwmKW1+aSqp
	 wehobrSN+7HIY+aa7jxgvBthMUPZWUJ4Us9gHnOEfn8j7tyxWQFKF0sO2804P5lQp5
	 obvA77f5hCprA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA9504F223;
	Wed,  2 Dec 2026 03:18:58 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 02 Dec 2026 11:19:02 +0800
Subject: [PATCH v3 8/9] media: i2c: it6625: use the standard audio rate and
 present controls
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
Message-Id: <20261202-upstream-it6625-alsa-i2s-v3-8-4747dd34b30c@ite.com.tw>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181536; l=2309;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=Zb0g7OgEcborbaVA118wYETqHs33yycZRRmg9y+vWqg=;
 b=3dM5Qfy97QWsuTBxSXejizLLCVkYmZtPaIi004DMNIExQzllOvBzcSFTlF5RKglzExtXTtcPA
 O/cUbaZc369A4iWaWUJ9n/nraWxWNHCxnVqfIpd1YFCNTzMRR4glLOB
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

The driver reports the HDMI audio sampling rate and whether audio is
present through the driver-specific controls
V4L2_CID_IT6625_AUDIO_SAMPLING_RATE and V4L2_CID_IT6625_AUDIO_PRESENT.
There are now standard controls for both.

Report V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE and
V4L2_CID_DV_RX_AUDIO_PRESENT instead, with the same range and the same
values. The driver-specific control IDs are no longer used.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 drivers/media/i2c/it6625.c | 30 ++++--------------------------
 1 file changed, 4 insertions(+), 26 deletions(-)

diff --git a/drivers/media/i2c/it6625.c b/drivers/media/i2c/it6625.c
index 0b8fff8fd993b2090e97390e090043d4af32561c..3e63eb2054c5f6c5f133a4656acf3481390c03d1 100644
--- a/drivers/media/i2c/it6625.c
+++ b/drivers/media/i2c/it6625.c
@@ -2139,28 +2139,6 @@ static const struct v4l2_subdev_internal_ops it6625_internal_ops = {
 	.init_state = it6625_init_state,
 };
 
-static const struct v4l2_ctrl_config it6625_ctrl_audio_sampling_rate = {
-	.id = V4L2_CID_IT6625_AUDIO_SAMPLING_RATE,
-	.name = "Audio Sampling Rate",
-	.type = V4L2_CTRL_TYPE_INTEGER,
-	.min = 0,
-	.max = 1536000,
-	.step = 1,
-	.def = 0,
-	.flags = V4L2_CTRL_FLAG_READ_ONLY,
-};
-
-static const struct v4l2_ctrl_config it6625_ctrl_audio_present = {
-	.id = V4L2_CID_IT6625_AUDIO_PRESENT,
-	.name = "Audio Present",
-	.type = V4L2_CTRL_TYPE_BOOLEAN,
-	.min = 0,
-	.max = 1,
-	.step = 1,
-	.def = 0,
-	.flags = V4L2_CTRL_FLAG_READ_ONLY,
-};
-
 static int it6625_v4l2_init_controls(struct v4l2_subdev *sd)
 {
 	struct it6625 *it6625 = sd_to_6625(sd);
@@ -2175,11 +2153,11 @@ static int it6625_v4l2_init_controls(struct v4l2_subdev *sd)
 				  0, 1, 0, 0);
 
 	it6625->ctrl_audio_sampling_rate =
-		v4l2_ctrl_new_custom(hdl,
-				     &it6625_ctrl_audio_sampling_rate,
-				     NULL);
+		v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE,
+				  0, 1536000, 1, 0);
 	it6625->ctrl_audio_present =
-		v4l2_ctrl_new_custom(hdl, &it6625_ctrl_audio_present, NULL);
+		v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_DV_RX_AUDIO_PRESENT,
+				  0, 1, 1, 0);
 	it6625->ctrl_audio_type =
 		v4l2_ctrl_new_std_menu(hdl, NULL, V4L2_CID_DV_RX_AUDIO_TYPE,
 				       V4L2_DV_RX_AUDIO_TYPE_ONE_BIT, 0,

-- 
2.34.1


