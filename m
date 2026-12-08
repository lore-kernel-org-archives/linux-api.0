Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752586;
	b=U6+lmoV8dNFJmClty8PfttKzYe9NAf+v2cv5njg9vfWRkm6JCZabkYSq7IRNMGYP9M58
	 l5NqBJwnuMtmgY6qkRVXOU0Yd3kawKSs1YXk9y7jxgptK9+E8riIqV6LS3QWCyLPdaWPp
	 QO/5kvMDikzD2RE+e7MvNPKfsgHXt//4oM0ytjAh1snHpNO3Gn47wz4Pjhn0HWF4eoeEC
	 NM7xmrl4uaz8oHEM9gfaxEk4+n/y7ADOx8fmLx6GUE1ik22GD8zGINVvrPtQHJ5paD4tf
	 8Mz1QmGII+tLnNROHUIFMQeMLT7ndtRFLPhReYoCJcny8h4bq37yQCOKwMIYUunaQ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jEut2o9GOGMFEW4rYwrCh+1yZ78ixOLn5Lsvcjm9Fbw=;
	b=stYsTbumPECsL3bwtw3brozuXUYGv0hhSB+57G0PVHInuT/7I5lNd+u3lTPplvgXW9Bq
	 QYbMbk6SZF6rQXQnrXq9jOzn/g2lXRpsPJMGJ3Nn0y2ZBWz/i/vYFXGzNzUJh/gTt9elk
	 ZwOisolxwtH02y7udzEqmmc74A6ZvXcrVpnEu7utRZVo3pP8UlBuOpHRdiYUNSmtw9WWd
	 105aOHMmmwx8i+/ryVDepp5DenT3ZbmicB0Vxo0j900nBE9YiNUL4Gh90rGdrMCYkUwjK
	 CCA7UrxKaakfNFdVcRqMwvsHEBQq14JEa8+fkAqmS9ycUIMvIb7mbrGUVtinsI3/+Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJN1yV9o;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6322360A2601
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 17:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6322360A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJN1yV9o
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b45386310so2536035eaf.3
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 09:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752585; x=1797357385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEut2o9GOGMFEW4rYwrCh+1yZ78ixOLn5Lsvcjm9Fbw=;
        b=HJN1yV9og/VYKVbrP7e1AZEnzeMg4WrQeRWDoWUIv36+Ig025lKi25Kmv31u4Vnos7
         +hXFrEwSY6z9+FQ573jLpPyTIKnrhOW9z9ygjYCoreHsx8rcToxuctaz4GWLmSVHtsm9
         /sKR/tYnR8Qyqz6iE4b79ILxGb8DMycI0H1XC+mm8cuJgKd+d9iVzvrrPeCip9+vauy/
         /oScEKOVLpWc3fgnl1Q7hiR0gpm47Ztr4QDkCxmsgSShErs1JhUBmXdpaL7cARpBsi+K
         A3nwpbrUBcJyN+193PBZwc0LCCKtNqTLP107V5z3aGtHqPXZdNrYP+2m5kdu10ier5nI
         aCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752585; x=1797357385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEut2o9GOGMFEW4rYwrCh+1yZ78ixOLn5Lsvcjm9Fbw=;
        b=S3Ga82sUO1INdmtPR+DNhmRYVbc1nNCZgC1hvINV621KnecFCmUOAP/V8ZcSPWVX+L
         sz5y5gKy1kyfeOzWF1HxGGqaz+QUAspI4DDB/s4zcmPIciFYkOg6qkiQj5MZnGffZ5uH
         rGzlOE83rKObdmKftY8Ks1EPaEc1cuYaWOzhYH+uAK0u72Q+KM6fz8DTbnfgRvNNsp4m
         3JjHnQ+w0wYLEUPprxKnIOHilzvxC3DYRrLJ+ltg0m0PZmC7caKaE9KB3ZtBKy2Msirt
         RKk7BuRMI3EskyYJhbe9JePvewPzvA8mCnsgBIVzLhXsnYXF+lQTDCcoEJA2OklrOM5v
         6Q+A==
X-Forwarded-Encrypted: i=1; AL+hErGiyQInpwRNDMMn+0db8DbuQFEvFeiZc0PpVnKZZPITIOJyGpjen2Psc4fs3A76IFoIclIfuMJkhQM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R1J3GWOhunwM5VqAiBPssadlV9Sxl45O8gmzf2/vbY4u0k5+F
	VpDqRX/gSZUKLuTTOHpmaYqwN4ZcpLqCKpeFvRyOHmNLNO82I0wfJ9Vx
X-Gm-Gg: AZFdTZe2eAGwYfa51uXDjx+vCjIa3k/v9elG+nizrRJsnG0vrrORpEwdrSiNVrFx0NH
	di9wAZJ1/zLupPNPnjbpc5kKQ+57k8vnVUeeH1GDkC/xZtCRh46H2PhFfkiirswhjREZGVKxcrf
	oZolQxfipM4vfVMBESnuiAw5Wa/pC0sPPwgAfs3GFlF3COpUghkUABrQju0ot38eKzHkXj7jrwS
	FvM4sP9TZejmbEaZxi6s/YM4dSyYjGo1xyGtJc/DP0KU/RJcd29e4nPj6L6PNLdjAws5b1+09Sp
	McqwZjlrFfYFJpVsx2Jj2NzVgCPzVU3f8txBEvfjQ/gsbwvy29jxGMbEdYIZNeVBBF6NhUiV6cm
	xkHDLxMc1kOSqs9fFfW3Z+GBJ/sG2h3GLfW6CgCl9f27ErB1/YMP4f72rmAEPV1hdvg5GRXFsno
	be6JJSocFM2mr8P9xQz2EPEa/BIn5wMoviCPMA+RIsdpKF+VPQcyMx+Pb4Y2OC6T1q218nOjudN
	OJsVaTUreVj5K80L44Z7ZjpvLK8/sLIu0PBd2mZQHZXnWRfQcEnV1iqyRC7uK47YWm0lx1hs3qX
	y8+WkvNhQUAtbRTzafawS+0O3ohUPI6jX+ai2DKlVP2r5DAVWDrSgC6zlSMo0WgK3qagUENZlE+
	lw2sI5azrzcvn6O1SSzdWHeOZFYdVGV3Y6X2ACLRHfC0MokbF8H74tUIqoHJedYwgjY27hiC04R
	QZsNlTLt9TGnlaqBbTkeg1Lk89R2W64ACsSPFOsHIhPPCm34nv/6Pc1YU=
X-Received: by 2002:a05:6820:83d1:20b0:71b:7fd0:cb39 with SMTP id 006d021491bc7-71c29b89bb8mr201562eaf.17.1796752585365;
        Tue, 08 Dec 2026 09:56:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:11 -0700
Subject: [PATCH 5/7] serial: 8250: transmit complete frames with DMA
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-5-07c7754dbdee@gmail.com>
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

FIFO prefill limits framed transmission to the FIFO depth. DMA-capable
ports can preserve the same no-refill guarantee for larger frames when one
DMA transaction covers the complete transfer.

Allocate a dedicated coherent frame buffer when a front end opts in to
framed transmission and generic 8250 DMA starts successfully. Do not use
the ordinary TTY transmit ring because writers may fill it while a framed
message owns the hardware.

Submit each frame with one dmaengine_prep_slave_single() descriptor. Its
completion callback only retires the DMA state; it cannot advance or
restart ordinary output. Do not report TEMT while that transfer remains
active.

DMAengine does not expose when the first byte reaches the UART after
issue_pending(). Leave the frame-start reference unset on this path, so
serial core conservatively measures minimum intervals from observed TEMT
instead of allowing DMA setup latency to shorten them.

Raise the runtime frame limit to the smaller of UART_XMIT_SIZE and the DMA
segment limit, and restore the FIFO/PIO limit when DMA is released. Frames
which the DMA buffer cannot take, including every frame when the optional
allocation fails, still use the FIFO-sized PIO path.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 13 +++++
 drivers/tty/serial/8250/8250_dma.c  | 95 ++++++++++++++++++++++++++++++++++++-
 drivers/tty/serial/8250/8250_port.c | 10 +++-
 3 files changed, 115 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..91098e891c7f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -39,14 +39,18 @@ struct uart_8250_dma {
 	/* DMA address of the buffer in memory */
 	dma_addr_t		rx_addr;
 	dma_addr_t		tx_addr;
+	dma_addr_t		framed_tx_addr;
 
 	dma_cookie_t		rx_cookie;
 	dma_cookie_t		tx_cookie;
 
 	void			*rx_buf;
+	void			*framed_tx_buf;
 
 	size_t			rx_size;
 	size_t			tx_size;
+	size_t			framed_tx_size;
+	unsigned int		framed_tx_pio_max;
 
 	unsigned char		tx_running;
 	unsigned char		tx_err;
@@ -366,6 +370,8 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+int serial8250_tx_dma_frame(struct uart_8250_port *p, const u8 *buf,
+			    size_t len, ktime_t *start);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
@@ -419,6 +425,13 @@ static inline int serial8250_tx_dma(struct uart_8250_port *p)
 {
 	return -1;
 }
+
+static inline int serial8250_tx_dma_frame(struct uart_8250_port *p,
+					  const u8 *buf, size_t len,
+					  ktime_t *start)
+{
+	return -EOPNOTSUPP;
+}
 static inline void serial8250_tx_dma_flush(struct uart_8250_port *p) { }
 static inline int serial8250_rx_dma(struct uart_8250_port *p)
 {
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..9b652a63943d 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -4,13 +4,26 @@
  *
  * Copyright (C) 2013 Intel Corporation
  */
+#include <linux/dma-mapping.h>
+#include <linux/serial_reg.h>
+#include <linux/string.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
-#include <linux/serial_reg.h>
-#include <linux/dma-mapping.h>
 
 #include "8250.h"
 
+static void __dma_tx_frame_complete(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+	unsigned long flags;
+
+	uart_port_lock_irqsave(&p->port, &flags);
+	dma->tx_size = 0;
+	dma->tx_running = 0;
+	uart_port_unlock_irqrestore(&p->port, flags);
+}
+
 static void __dma_tx_complete(void *param)
 {
 	struct uart_8250_port	*p = param;
@@ -149,6 +162,54 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
+int serial8250_tx_dma_frame(struct uart_8250_port *p, const u8 *buf,
+			    size_t len, ktime_t *start)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct dma_async_tx_descriptor *desc;
+	dma_cookie_t cookie;
+
+	lockdep_assert_held_once(&p->port.lock);
+
+	if (!dma || !dma->txchan || !dma->framed_tx_buf ||
+	    len > dma->framed_tx_size)
+		return -EOPNOTSUPP;
+	if (dma->tx_running)
+		return -EBUSY;
+
+	memcpy(dma->framed_tx_buf, buf, len);
+	dma->tx_size = len;
+	serial8250_do_prepare_tx_dma(p);
+
+	/* One descriptor owns the complete frame; no callback refills it. */
+	desc = dmaengine_prep_slave_single(dma->txchan, dma->framed_tx_addr,
+					   len, DMA_MEM_TO_DEV,
+					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
+	if (!desc)
+		goto err;
+
+	desc->callback = __dma_tx_frame_complete;
+	desc->callback_param = p;
+	cookie = dmaengine_submit(desc);
+	if (dma_submit_error(cookie))
+		goto err;
+
+	dma->tx_cookie = cookie;
+	dma->tx_running = 1;
+	dma->tx_err = 0;
+	p->port.icount.tx += len;
+	dma_async_issue_pending(dma->txchan);
+	/* DMAengine does not report when the first byte reaches the UART. */
+	*start = 0;
+
+	return 0;
+
+err:
+	dma->tx_size = 0;
+	dma->tx_err = 1;
+	return -EBUSY;
+}
+
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -308,6 +369,27 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	/*
+	 * Ordinary writers may fill xmit_fifo while a framed message owns the
+	 * transmitter, so a framed DMA transfer cannot borrow the xmit buffer.
+	 * Allocate independent storage only for front ends which opted in to
+	 * framed transmission. Failure leaves their FIFO-sized PIO path intact.
+	 */
+	if (p->port.framed_tx_max) {
+		size_t size = min_t(size_t, UART_XMIT_SIZE,
+				    dma_get_max_seg_size(tx_dev));
+
+		dma->framed_tx_buf = dma_alloc_coherent(tx_dev, size,
+							&dma->framed_tx_addr,
+							GFP_KERNEL);
+		if (dma->framed_tx_buf) {
+			dma->framed_tx_size = size;
+			dma->framed_tx_pio_max = p->port.framed_tx_max;
+			p->port.framed_tx_max =
+				max_t(unsigned int, p->port.framed_tx_max, size);
+		}
+	}
+
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
@@ -336,6 +418,15 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	/* Release TX resources */
 	dmaengine_terminate_sync(dma->txchan);
+	if (dma->framed_tx_buf) {
+		p->port.framed_tx_max = dma->framed_tx_pio_max;
+		dma_free_coherent(dmaengine_get_dma_device(dma->txchan),
+				  dma->framed_tx_size, dma->framed_tx_buf,
+				  dma->framed_tx_addr);
+		dma->framed_tx_buf = NULL;
+		dma->framed_tx_size = 0;
+		dma->framed_tx_pio_max = 0;
+	}
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0f7b0637d4b9..058042893d53 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1914,6 +1914,7 @@ static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
 	struct uart_8250_port *up = up_to_u8250p(port);
 	u16 lsr;
 	size_t i;
+	int ret;
 
 	lockdep_assert_held_once(&port->lock);
 
@@ -1924,7 +1925,7 @@ static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
 	    (up->bugs & UART_BUG_TXRACE) ||
 	    (up->lcr & UART_LCR_SBC))
 		return -EOPNOTSUPP;
-	if (!len || len > port->framed_tx_max || len > up->tx_loadsz)
+	if (!len || len > port->framed_tx_max)
 		return -EMSGSIZE;
 	/* A configured TX DMA channel is safe only after its transfer drains. */
 	if (serial8250_tx_dma_running(up) || port->x_char)
@@ -1938,6 +1939,13 @@ static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
 	if (!uart_lsr_tx_empty(lsr))
 		return -EBUSY;
 
+	/* Prefer DMA; frames that it cannot take are written to the FIFO. */
+	ret = serial8250_tx_dma_frame(up, buf, len, start);
+	if (ret != -EOPNOTSUPP)
+		return ret;
+	if (len > up->tx_loadsz)
+		return -EMSGSIZE;
+
 	serial_out(up, UART_TX, buf[0]);
 	*start = ktime_get();
 	for (i = 1; i < len; i++)

-- 
2.53.0

