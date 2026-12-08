Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752585;
	b=QCij1vm+ZWBSwg/bq92KKAkEc3nEq3TSx66pWAb9nL/ij3WjPbJtZwJ4aVRvxa9vZBWZ
	 HI8ySDRa/RlaZRNlgplzOdPZDqQVvntv1zWwv1lMYdbxXUpJ0awdtNHVJMzlUc9NQZqB8
	 HDjWlFaGHMs3z7tX/KA9GhburDxZIny4C+exgst98lrHnhMWhB6Xq8/qTYeN6rlP5GxQf
	 o1XP6LuZ7q2znkMKhYXfaWAqHHDt/uXiMyJZkdWe2MOpRQqoRAQOSuZoLBaAefLOvdu4a
	 W2i2NvlP6sNTf7rSYDuSTBMtkyITunh6tjj3CxrYtmZyBro3ZemrX5D9VZ7c8IWRM9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
	b=ICt9jxQ46kMTn3+WNtQYRg5jwfdL47VtlS5JBl2V43k7CzVDwh/ie2YQ49+0fkh4tEbr
	 Ak2f+p4F4+8bM6LO3R1DlklzauMdG9nDhVbOVOT35jvAt8Ks0thy6+e5S6+5LLlU0jyyk
	 udKwN/DxHL2Gj4wevKhve0yFB7UGFIAuaVbhbbRr9k2Ah3gsTF9phqgMSTgpPlmcknkBZ
	 h/F8+ofP4OfzhxYBN0VuSOzPXknCJlD+KdNz8jvUUhoiiZf487qZr2dBoKNzjOGWUenQR
	 dcsJMkAPFGoP/SHTiIPZMcuAP+u/I15IhaTnOqn/ucDeyLt6g0gP8ymieo8s7DMn4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8850C606A69A
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8850C606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70059e4dab6so2546266eaf.3
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 09:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752584; x=1797357384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=h904UEScOZQSPBWVGoEx48WcSNlNeICiBKgGFsTtNqiaO6MJXRDEu6ZTYoRxd34AhX
         uogkfQedDyBpnIu+7jSosJ3aXRLDj3BU8Z/sf7VClrjnrCgDdsMzT00OZgThAVV6e7lR
         9I/lfuuYayLwguRhgrb5jyehrMGuMDg+cvdzFC3yJUpotbQZiDY+kZo8989Vso/73Hq9
         GYGrBb10PezuNJXioX9ShCAGrR4f2jRGTMgtBARyHQXKbTNYjRyYfM8a6j4DyVUiio+a
         Pf5MMoH9vlo0I8Sm1qmAPxVQi3LcFt0O82JWIP3+PaLt6D3v51BM/fwaT4F8a4EKllBZ
         q9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752584; x=1797357384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=Pkfd0ZeQFvcPCwwMvBdug5dmO40HoPSg2Yx50P58euzh2WZQuYILWnZjrc0Qa/zW7H
         HXwuZB7vBjJHEQ4UXaJl443IiCgW05m+HiwzqN1W7ZMgeW3WiU5lgk4R3ywCDf6ekw5H
         0tsLcTW6pH2pBNKsS0YTTQc0TYNrGQSX554RdM7J2d1Y6AM7AnXUB3RawbvnmlyzRHvr
         od4ih1a7N1Ic48zuYJZSwzv/vsgoNpfmICceMcrMjCIycfSL8nXEQk8drpK5TISA1sXx
         lL/iDnI6ECMeX5/lCDXYEJ5G87lRcPKkMYD7rpDxy+SR7K9uk1IQgBZLrjNY9gsG80PZ
         wc4g==
X-Forwarded-Encrypted: i=1; AL+hErHKEkMDrmojDao7JGdOLUjwCV16GHIIlGSfHSrQKABxpSP6Xy+qfRoBev/hN9tvKsJf+ihk1ABanPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S8wJgDbLeOIHlXv2XPGgWJhTMgheIieJkaMfZ8zgoDPf99f6m
	7ZxaXjDzI7oVghuA/4sgKhFtT6fWeyqojNwAH5wShsXheqlwndUbcyl+
X-Gm-Gg: AZFdTZcq8fjniGfa/V5uSY0fEnl0N9VZRX/QgUbpson9dqwvPpAm2s47kevVE3XvKdO
	DmYo2TvjQBUH5mEh2ajSafRHOS7lk1fJigXh2xCAxi9BjccfxHPTEvMHxO+rdPMmImZLI/w74Zz
	bQG8I6kOFhVHOFY5cB+IGoXwq37h6SqURfjSjDRB6PGPsIHmKmWSzMfpfN1+gYx8FvjagMUGOi6
	yMxq9f8ZEwrsniwlyiVX6kDnFrdeIkAPDWr7PK8umdA30BOVPkNisHc38g+6H1Rl/bfbdTm4qVj
	jKJIA03SIjN24NFZbcQG5Rzd9pAuvJ/a98T0BhGscYCfulhmxh/vUokU44U9EUmgy0x5geiYIZV
	zst9t3FcN+bn3Dq8EQK4xTYyxHK9tIuFzqJdGffj+vbEoho3uxfkTadgFz+m96E/4qMZWIpFWmg
	WxXz5CaCu3Y9ADZNihdO9DL8hRvA9sSUe6C7cOFMIZTEDi+VUuV7ps6zrssat5okyM66CA6RM2D
	ZgGgbpFBoagr1/mMe6N8HDFtJsyUeKJXp0WNKW3RkeIAua9MFeqgA05zBQChoghRMemeDHcEig/
	C9NCsWEuXoEKeENv5xrFdM2trBV/713zA0D9rB/eOzdoT65e9ZzdnErzDP02wOmrGxa+GtnycWl
	c6MBCKn1ak7LdQqzXYwoiai2AvJYELpeY78XkUhqqHAUh7FBpwyNRZiZcSIn1biYb4MuDC6hZfT
	Kz0qEAlmHGvvAICPh0Its3cJBgpqxm6VSZ+A64EX0rwOcUh8JcR77KOV8=
X-Received: by 2002:a05:6820:a788:b0:709:fa95:9929 with SMTP id 006d021491bc7-71c29b6c493mr224091eaf.62.1796752584530;
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:10 -0700
Subject: [PATCH 4/7] serial: 8250_dw: enable framed transmit on standard
 ports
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-4-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Standard, unquirked DesignWare APB UARTs use normal 8250 THRE/TEMT status
and have a known transmit FIFO depth, discovered through the component
parameter register or supplied by firmware.

Advertise framed transmit for those ports. Limit the FIFO/PIO path to the
smaller of the FIFO depth, transmit load size, and 256 bytes, keeping the
interrupt-disabled load bounded. Generic 8250 DMA may raise the runtime
frame limit after DMA starts successfully.

At this point 8250 registration has not yet initialized an unset
transmit load size from the FIFO depth. Use that depth as the default
while retaining an explicit smaller load limit. CPR-only ports can then
opt in independently of firmware properties.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..a98654392837 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -637,6 +639,7 @@ static int dw8250_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct dw8250_data *data;
 	struct resource *regs;
+	unsigned int tx_loadsz;
 	int err;
 
 	regs = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -767,6 +770,14 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
+	tx_loadsz = up->tx_loadsz ?: p->fifosize;
+	if (data->pdata && !data->pdata->quirks &&
+	    up->capabilities & UART_CAP_FIFO &&
+	    !(up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
+				  UART_CAP_RPM)) &&
+	    !(up->bugs & UART_BUG_TXRACE) && p->fifosize && tx_loadsz)
+		p->framed_tx_max = min3(p->fifosize, tx_loadsz,
+					DW_UART_FRAMED_TX_MAX);
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

