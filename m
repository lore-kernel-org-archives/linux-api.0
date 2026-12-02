Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181549;
	b=f80dJn4OvGosXic2tLYbPACRZjPLt6JChTjQ2y85CoOrpxdD5Q7LVLiZm6nFkNUTClkM
	 lHpEGQjtYHK19BQP/r9J1riEcm0CXw4buBHXzHDXJYpNhTAzLAssaQxF7/mpYgihaXZEi
	 utrrCVzNY6csr3ilGtkQhYteiqJsFrM74LWpy4f5sOGsHJyS3oIKVFCbCeV8h45ZJTu/2
	 8XVTgxgoYe18YjQeXGWpNJ69jlubLHtRai1vrEM0p9jo+eRamfmqkAEG4hZQB4I2Dd81S
	 y36tpw70SXx/PLHZ6DmcMf0LdJT9aAh8TZGIAvtOja4xC+hCssu9jp0HhB81yypPn8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181549;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7Y0b+EXqWgsC/2mTNzo3FSSaaPYeFJP1R3fny40byqw=;
	b=CoX+ozacwMw+IPGVwiuZxa4YTzkyK2wrCXrJ6pBC0xP6NA48I6B5S2xCqjLxshYrGiKR
	 By/QrGDbU1VFXqk8U1swAJYQcfxWIUhkWMGtqH1DsUZZvr1P1eofCV6Umbx9T8K4jqLCr
	 9HX2w7+Bo3vWJAOyLyPV2uKCjNxBZfIEo2iT2A0syjUifrz35YqkJdyf9YpLa4sxEQOes
	 bqRHG9nZVF2b/weQ+2IhxqGs87PxlIzb99Dmzaz1sD5BzSfry+YR6Jp3CW9g2QGGKnGm+
	 OpsPkYYlKvnsPEzLOgqNfPwEnmC2/7Poc9nu8nGUTek3n7JQZ/X8xhG8oq5cQl8AUYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kz5pFhE9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7704B606A338;
	Wed,  2 Dec 2026 03:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kz5pFhE9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181548;
	b=BCHTybEWD60Vx8kyW0pVuUZlUUWTXTSZGbBJ/Q5FDJbspAEQrS5fZQNIALT8J65BBI+K
	 Bkzewam1mi2RYkh8BmEvhl1IK+9l/18B4S0rOI1HO4HIk70AZBQcwXn8u4vL30XYm0pM2
	 uaA5D0fzktlkcWPrKk25cnBBNXOkWUW6znxftCgzU9auWbzyaKeowFFGLaiDQ25ZOfUeR
	 PQQxHNEMKhTLKknxKddVjZWAc9EHMc789taIeJvy4Ud1r1GlQsl9bLhs1LsqSXvIkcVWS
	 CCGL3SOdDbf/9hIjTqx1DRngK5J/okvdnIquPSxBVoaKupEFzqpRwAZP6MRebhoRTig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181548;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7Y0b+EXqWgsC/2mTNzo3FSSaaPYeFJP1R3fny40byqw=;
	b=JlYHTAsyz04VGi9trGANNh5+SjFt3SoGFMY4cok1v2YP1WaIqwXq3/W12s0pPOBWKyip
	 jGZ8M84qkHLOadKNhx0wVlkTy1E7yri3gytTX5QivRRq6kL92hWlZnVfTPgWRPmwc6+4p
	 HkF+5cdSiXmDdVsrFscHItH/kRSoEsADGy6b4Vv88IMQYMHjfpcKAGf+ZKSiUdU10oTaq
	 YiqYl+s6avR7VcNfGtzBiyZFlkHwcMuTOiQgMxj+0u55sYS8idX2RlGQqGQnleJVf/W/E
	 BNng423i8Zxd+g1/3mH4vN04C38pDTWEJ4NlV7cNxuaIALV43kk+mZ0iTb8j3Vkloww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F5981F0089A;
	Wed,  2 Dec 2026 03:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181548;
	bh=7Y0b+EXqWgsC/2mTNzo3FSSaaPYeFJP1R3fny40byqw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Kz5pFhE9w5VOtrQ82jcrlGHJAxQXTT+5GsopTH0gXiTYb+HQhylr23KdbnC8o6DId
	 Wk081zbhGxiGh3kxti1rZT8ThudFwExLzb842pzsgDlN+GrUJ8icsWps/5PmIpgHQx
	 zNScXGoNtl5jBiCmc1BcNhiydoW7zKWSLyEGbEmRb8onaTVYVH8xZl/ab6Z7tdkHWp
	 2b0VhiQbEvf3psdvogzVKD5yKmEPqa+17ha2CMYi4es152KcM/iJyJtL3BlxyC8XId
	 V3n9sthgXTDHaH2WRtWFK08H+as56n3uARMwNnAsrJvrt5P8Jk9zXZ4qxRko9+XAQF
	 fri4ED3436IJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 28D7F4F213;
	Wed,  2 Dec 2026 03:18:58 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 02 Dec 2026 11:18:58 +0800
Subject: [PATCH v3 4/9] dt-bindings: media: ite,it6625: add audio DAI
 properties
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
Message-Id: <20261202-upstream-it6625-alsa-i2s-v3-4-4747dd34b30c@ite.com.tw>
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
 linux-api@vger.kernel.org, Hermes Wu <Hermes.wu@ite.com.tw>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181536; l=2454;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=N60t6qifQy8+4kcZ9BAZBOwk+hdXLMCBdE9iiMQSH94=;
 b=AsVYeIJsOvyUSwRXIOWkmgYqIa3NHmdsYPU4ptz4bMB2uoszMcODUeU0he5I4vyuEqpJO6Pf8
 DtkhH7rqO8CCS+Qd41uuVc5quVSjEe62fdt1cNWHLBIs78abJHZke1a
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

IT6625 and IT6626 decode the HDMI audio stream and output it on an I2S
interface, driving the bit and frame clocks themselves. The bridge has up
to eight I2S data pins.

Add '#sound-dai-cells' so the bridge can be referenced as an audio codec
DAI, and 'ite,i2s-data-lanes' to describe which data pins are connected
to the audio receiver, in HDMI channel-pair order. Without the property
only SD0 is connected.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/media/i2c/ite,it6625.yaml  | 23 +++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/ite,it6625.yaml b/Documentation/devicetree/bindings/media/i2c/ite,it6625.yaml
index b766f075dedd4668446856aceb854b24726a1266..d00a3d607e8a7893118bd25fa93136656b31703e 100644
--- a/Documentation/devicetree/bindings/media/i2c/ite,it6625.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/ite,it6625.yaml
@@ -43,6 +43,23 @@ properties:
   ovdd-supply:
     description: I/O supply voltage
 
+  '#sound-dai-cells':
+    const: 0
+
+  ite,i2s-data-lanes:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    minItems: 1
+    maxItems: 8
+    uniqueItems: true
+    items:
+      enum: [ 0, 1, 2, 3, 4, 5, 6, 7 ]
+    description:
+      I2S audio data pins (SD0 - SD7) that are connected to the audio
+      receiver, in HDMI channel-pair order. The first entry is the pin
+      carrying HDMI channels 1 and 2, the second the pin carrying channels 3
+      and 4, and so on. The bridge drives the I2S bit and frame clocks. If
+      the property is absent, only SD0 is connected.
+
   ports:
     $ref: /schemas/graph.yaml#/properties/ports
     properties:
@@ -111,6 +128,7 @@ required:
   - ovdd-supply
 
 allOf:
+  - $ref: /schemas/sound/dai-common.yaml#
   - if:
       properties:
         compatible:
@@ -131,7 +149,7 @@ allOf:
                   required:
                     - bus-type
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
@@ -153,6 +171,9 @@ examples:
         vdd33-supply = <&vdd33_reg>;
         ovdd-supply = <&ovdd_reg>;
 
+        #sound-dai-cells = <0>;
+        ite,i2s-data-lanes = <0 1 2 3>;
+
         ports {
           #address-cells = <1>;
           #size-cells = <0>;

-- 
2.34.1


