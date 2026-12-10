Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930932;
	b=mvpe813mcI+MgRU1HHNzsKZ6YDSx7Ss2ATu5y53iVaeXkVgYmoFbIJ/4hvn6Lgmf3qXc
	 Yvw9WNicRonmkPvw7nB/24L5eoCYrzPqGn7sOAs1mTU+0IoUnHTjlHa+fMJc3XYHgX/6P
	 R2sSoNMNCgpKTBdgzV29wIXcobL1vs2/gS9vAIH7ekr612Yz9jhfLwof1mD67ARutx/k9
	 gAEuAv9e/QUb/iPnzui8zl6a0G8YkOyymhFTSJLfFc9zBhjYHB5LNqjuLTZziazyAdXsE
	 WOGoDLpvuhRKlT8OEiSS4Lf0KBHiEK5qpxK3NRNzlh0YreKHy7bWGVbbw/udfRgKEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=K2lvebQk6T76sMnxPy5zYri+3Qq3oKdbmJzHIy8G+A8=;
	b=xjJ5uMmMhTlAcOuYybNybf64JuISjvGB6NjlDIuHKR/lXLJDg06020yxDzwW8c5oEpjE
	 39Pw7whFz97EfrH7dTXOZ9fHmGdH0HKcaBjSwqikFJ9dUCTt5OKU23KYUcqhAVmfHq70G
	 RganZqwaYHScFh9HV+m9KFbMs3YULOaHc9X2jefAepbED4piJsPd1R+WMud1SctLthVBl
	 QiNoxuv0USJuE/1k5x3qgE1xzCeNhtn12k6TJr08lQt6QF8ejDZI7mMr234yKKTWiRxek
	 WcpKw0OTAujyE1vhuoFDwTom/ue175vBTlebD7OMMOpWgD3PXNuo9wX10Eh82LIx5Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqIn0fC6;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C074606A31D
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 19:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C074606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqIn0fC6
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4cde21f3efcso6085fac.3
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 11:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930930; x=1797535730; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2lvebQk6T76sMnxPy5zYri+3Qq3oKdbmJzHIy8G+A8=;
        b=WqIn0fC6Ewtzj2w2MyrC/3d6xBk30W7SLDVvZevcImgCHHRlZQf8B/xdHUnV0xzHi/
         +Ip7FdE5v10odWi3BXYzwDWqq9+Q/DxQQfXqfEjQDHTGshRp1EI9WyIA1Eb0OSCgdj3o
         +7xqv6popx6HUWlguNFsnkmYzuFmvL1g+nslJt72MGQZPZLEBR9hkHG33Wt/Z6bmGTQ4
         ACP3W+K4coyDdthodrEkNg9+1tYIRCRjGnk7u+uusKn6oA2JWibiW9bvBgZIIDDTZ/nV
         6Xxz4anIfvGET5q+QZd3pJi8c9F+KzzzP9oLVZDrh5iZBU+xqG+8ESJ+kkvHUr6yLnWd
         kBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930930; x=1797535730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K2lvebQk6T76sMnxPy5zYri+3Qq3oKdbmJzHIy8G+A8=;
        b=R0PZ5V1LbjX2qJC0duSQnrHDjqsoUQsNCzhI+tR29cq7MrzYXIJsjMzA7zNQeTYjCA
         JWZinbhLeQ1eCDpLKYlDZGirWnfm4lkwPyz877XDxMsfDvsItraRQ/j0O37eycTcqcxG
         oABmlhGdei7pQu+Or1PGcGI9eK09jwClr8MSPLeOhnuyqWIdX4eK+bPZDCXxZUhbeByh
         obwre25SHVPCcqfbpzC1ZvDKri0+K+gDNeYBFwGuCa4I44mbO+G1iec9qyJVS8DLiAD4
         u4bgjHHwAVrKgQpHgFZMC9nRNfayLkcyWsDYj+pRwTQVCzDoLbpiLm6OILWFpZ4etOq2
         GZ/Q==
X-Forwarded-Encrypted: i=1; AL+hErEtHPpgcOaPLkvHtPvULvzJx4OCo8NMeDgt6/MKNOV7jGxvSdqOxLFRvfrz7+0SUoAUp321mzX8EtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSvanTrrDRT9fh8nBHra2Jig2hyRpsBeHIWGTO/1x5EJ77Lrl1
	P89IW4WvkZkRaiUv/p41elkW7rpP2m0EUlCeDgDiS81LDWs4GfGDUOMr
X-Gm-Gg: AZFdTZdNxU+VFA6np+0awVz3uZOJJ+D+5ZqxBdvmDG1zDH9cUGHYJ/MCMufdlYA+0P2
	1919MxtnqSNUp4G54F13Fx7ojLQMClCOeVsUmyPvGPrfRz5CmO6MtyMH+9YAurUcxO+lK3HVuZW
	FAcclRqUvsXbi3UiDMiNGzThthxp8oIqbTyV4NdkqNM5XdF+mAsLqQMT9EdzJsBKvXIsqJzBmsA
	sCPRvwwPXPrObJJMNsn40vc/U0oI4h4WsZXnAYYBf2heZnmNG75+vfWAU2r+rwX952XfgARUpRr
	rKHiEzqsodXY3Iv46umwswrWp9vcE8BAq8OxenAApI/OagtGgBiaPxO3TbTfsxTOek3EzlCGfUj
	HHgTPNfkoOUaGrPDrzDr0ye/sDyu+W+57Hh4s11bADQoFMWKErdgLbzFW5yueUW2J47iUyeNBXv
	HWB+AyU4nPjtuL2dCkqEEmHZzSHwVAok8LNDiY/N6JPfEDjH6P7rdVQ9WseyD7aYvfTuWou+5kd
	juEWLxY4JBmj+ROUqVUhVjUlBEO37D00gzJ2YQwB/nbJmFYCKJy5Ik/IhDQUGKpNJ9NJbb3LE5q
	12ud5OmhNupsS3yGVqnaihXM2omZqCu5kqV5wnGtqJ2Ss7DJBogkWB0zxpBK8K4vx1i7I8g/bbr
	LFoI7D1HLZ5jBRqav3x0VkKfnX2BQL74+BXFtBIjHgHtopawZB6pnC2NQGgx96erzpYD1FGPts4
	NjrW9MwftZ8ibVVegNrAE1yxZipmWwSgzqrifKOB/a7qJYNgP63EezMxuK+0AcXDRyUaI2CH3/b
	JTt
X-Received: by 2002:a05:6870:a103:b0:4ad:8124:9235 with SMTP id 586e51a60fabf-4fac1ed78b7mr106071fac.9.1796930930413;
        Thu, 10 Dec 2026 11:28:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:35 -0700
Subject: [PATCH v2 5/8] serial: 8250: transmit complete frames with DMA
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-5-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A FIFO prefill cannot carry a frame larger than the UART FIFO. On ports
using generic 8250 TX DMA, submit the whole frame in one descriptor.
Reserve up to 4 KiB after the ordinary TX FIFO in its allocation and map
both regions together. This leaves the FIFO available for ordinary TTY
output, including echo, while a frame is on the wire. Limit each frame
to the mapped space and one DMA segment. If the extra space cannot be
allocated or mapped, retain ordinary TX DMA and FIFO-sized PIO frames.

An ordinary TX flush can leave a callback outstanding after tx_running
has been cleared. Reserve TX before synchronizing the channel, then
recheck transmitter-empty before releasing ordinary RS-485 direction.
This covers a byte that reaches the UART during the drain. The framed
completion reports errors
without advancing the ordinary FIFO or starting another descriptor.
Count the frame only after DMA completion and hardware TEMT.

DMAengine does not report when the first byte reaches the UART. Measure
the minimum interval conservatively from observed TEMT on this path.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  20 +++++-
 drivers/tty/serial/8250/8250_core.c |   4 +-
 drivers/tty/serial/8250/8250_dma.c  | 126 +++++++++++++++++++++++++++++++++---
 drivers/tty/serial/8250/8250_port.c |  35 ++++++++--
 drivers/tty/serial/serial_core.c    |  39 +++++++----
 include/linux/serial_core.h         |   9 ++-
 6 files changed, 206 insertions(+), 27 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..739baa40fcde 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -47,6 +47,10 @@ struct uart_8250_dma {
 
 	size_t			rx_size;
 	size_t			tx_size;
+	size_t			tx_map_size;
+	size_t			framed_tx_size;
+	bool			framed_tx_running;
+	bool			framed_tx_needs_sync;
 
 	unsigned char		tx_running;
 	unsigned char		tx_err;
@@ -366,6 +370,9 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+int serial8250_sync_frame_tx(struct uart_port *port);
+int serial8250_tx_dma_frame(struct uart_8250_port *p, const u8 *buf,
+			    size_t len, ktime_t *start);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
@@ -392,7 +399,7 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
 
-	return dma && dma->tx_running;
+	return dma && (dma->tx_running || dma->framed_tx_running);
 }
 
 static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)
@@ -419,6 +426,17 @@ static inline int serial8250_tx_dma(struct uart_8250_port *p)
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
+static inline int serial8250_sync_frame_tx(struct uart_port *port)
+{
+	return 0;
+}
 static inline void serial8250_tx_dma_flush(struct uart_8250_port *p) { }
 static inline int serial8250_rx_dma(struct uart_8250_port *p)
 {
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2eba25e02603..36e63afd6904 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -957,8 +957,10 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	/* Finish any framed message before removing its direction control. */
 	if (uart->port.state) {
 		guard(mutex)(&uart->port.state->port.mutex);
-		scoped_guard(uart_port_lock_irqsave, &uart->port)
+		scoped_guard(uart_port_lock_irqsave, &uart->port) {
 			uart->port.framed_tx_max = 0;
+			uart->port.framed_tx_dma = false;
+		}
 	}
 	scoped_guard(uart_port_lock_irqsave, &uart->port)
 		serial8250_em485_destroy(uart);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..417aa788e7f6 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -4,13 +4,25 @@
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
 
+static void serial8250_tx_frame_complete(void *param,
+					 const struct dmaengine_result *result)
+{
+	struct uart_8250_port *p = param;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+	if (result->result != DMA_TRANS_NOERROR || result->residue)
+		WRITE_ONCE(p->port.framed_tx_failed, true);
+	p->dma->framed_tx_running = false;
+}
+
 static void __dma_tx_complete(void *param)
 {
 	struct uart_8250_port	*p = param;
@@ -25,6 +37,10 @@ static void __dma_tx_complete(void *param)
 	uart_port_lock_irqsave(&p->port, &flags);
 
 	dma->tx_running = 0;
+	if (p->port.framed_tx_active) {
+		uart_port_unlock_irqrestore(&p->port, flags);
+		return;
+	}
 
 	uart_xmit_advance(&p->port, dma->tx_size);
 
@@ -149,6 +165,64 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
+int serial8250_sync_frame_tx(struct uart_port *port)
+{
+	struct uart_8250_dma *dma = up_to_u8250p(port)->dma;
+	int ret;
+
+	/* No ordinary TX can be submitted between termination and drain. */
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (!dma || !dma->framed_tx_needs_sync)
+			return 0;
+	}
+	ret = dmaengine_terminate_sync(dma->txchan);
+	if (!ret) {
+		guard(uart_port_lock_irqsave)(port);
+		dma->framed_tx_needs_sync = false;
+	}
+	return ret;
+}
+
+int serial8250_tx_dma_frame(struct uart_8250_port *p, const u8 *buf,
+			    size_t len, ktime_t *start)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct dma_async_tx_descriptor *desc;
+	struct device *dev;
+	dma_cookie_t cookie;
+
+	lockdep_assert_held_once(&p->port.lock);
+
+	dev = dmaengine_get_dma_device(dma->txchan);
+	dma_sync_single_range_for_cpu(dev, dma->tx_addr, UART_XMIT_SIZE,
+				      len, DMA_TO_DEVICE);
+	memcpy(p->port.state->port.xmit_buf + UART_XMIT_SIZE, buf, len);
+	dma_sync_single_range_for_device(dev, dma->tx_addr, UART_XMIT_SIZE,
+					 len, DMA_TO_DEVICE);
+
+	/* One descriptor owns the complete frame; no callback refills it. */
+	desc = dmaengine_prep_slave_single(dma->txchan,
+					   dma->tx_addr + UART_XMIT_SIZE,
+					   len, DMA_MEM_TO_DEV,
+					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
+	if (!desc)
+		return -EBUSY;
+
+	desc->callback_result = serial8250_tx_frame_complete;
+	desc->callback_param = p;
+	cookie = dmaengine_submit(desc);
+	if (dma_submit_error(cookie))
+		return cookie;
+
+	dma->framed_tx_running = true;
+	p->port.icount.tx += len;
+	dma_async_issue_pending(dma->txchan);
+	/* DMAengine does not report when the first byte reaches the UART. */
+	*start = 0;
+
+	return 0;
+}
+
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -166,6 +240,8 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
+	if (p->port.framed_tx_max)
+		dma->framed_tx_needs_sync = true;
 	dmaengine_terminate_async(dma->txchan);
 
 	/*
@@ -220,6 +296,39 @@ void serial8250_rx_dma_flush(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
 
+static int serial8250_map_tx_buf(struct uart_8250_port *p, struct device *dev)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct uart_state *state = p->port.state;
+	size_t size = min_t(size_t, state->xmit_buf_size, dma_max_mapping_size(dev));
+
+	dma->framed_tx_size = 0;
+	if (p->port.framed_tx_dma && size > UART_XMIT_SIZE) {
+		size_t extra = min_t(size_t, size - UART_XMIT_SIZE,
+				     dma_get_max_seg_size(dev));
+		dma_addr_t addr;
+
+		addr = dma_map_single(dev, state->port.xmit_buf,
+				      UART_XMIT_SIZE + extra, DMA_TO_DEVICE);
+		if (!dma_mapping_error(dev, addr)) {
+			dma_addr_t frame = addr + UART_XMIT_SIZE;
+			unsigned long mask = dma_get_seg_boundary(dev);
+
+			dma->tx_addr = addr;
+			dma->tx_map_size = UART_XMIT_SIZE + extra;
+			/* Limit the last byte to this segment's boundary. */
+			dma->framed_tx_size = 1 + min_t(size_t, extra - 1, mask & ~frame);
+			return 0;
+		}
+	}
+
+	/* An unavailable frame area must not disable ordinary TX DMA. */
+	dma->tx_map_size = UART_XMIT_SIZE;
+	dma->tx_addr = dma_map_single(dev, state->port.xmit_buf,
+				      UART_XMIT_SIZE, DMA_TO_DEVICE);
+	return dma_mapping_error(dev, dma->tx_addr) ? -ENOMEM : 0;
+}
+
 int serial8250_request_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma	*dma = p->dma;
@@ -298,13 +407,12 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	/* TX buffer */
-	dma->tx_addr = dma_map_single(tx_dev, p->port.state->port.xmit_buf,
-				      UART_XMIT_SIZE, DMA_TO_DEVICE);
-	if (dma_mapping_error(tx_dev, dma->tx_addr)) {
+	dma->framed_tx_running = false;
+	dma->framed_tx_needs_sync = false;
+	ret = serial8250_map_tx_buf(p, tx_dev);
+	if (ret) {
 		dma_free_coherent(rx_dev, dma->rx_size,
 				  dma->rx_buf, dma->rx_addr);
-		ret = -ENOMEM;
 		goto err;
 	}
 
@@ -337,7 +445,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	/* Release TX resources */
 	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-			 UART_XMIT_SIZE, DMA_TO_DEVICE);
+			 dma->tx_map_size, DMA_TO_DEVICE);
+	dma->framed_tx_size = 0;
+	dma->framed_tx_running = false;
 	dma_release_channel(dma->txchan);
 	dma->txchan = NULL;
 	dma->tx_running = 0;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 5ea438482471..0517ae807e17 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1925,9 +1925,10 @@ static int serial8250_tx_threshold_handle_irq(struct uart_port *port)
 static unsigned int serial8250_frame_limit(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
+	unsigned int limit;
 
 	lockdep_assert_held_once(&port->lock);
-	if (up->dma || port->type == PORT_16C950 ||
+	if (port->type == PORT_16C950 ||
 	    !(up->capabilities & UART_CAP_FIFO) ||
 	    !(up->fcr & UART_FCR_ENABLE_FIFO) ||
 	    (up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
@@ -1936,7 +1937,12 @@ static unsigned int serial8250_frame_limit(struct uart_port *port)
 	    (up->lcr & UART_LCR_SBC))
 		return 0;
 
-	return min3(port->framed_tx_max, port->fifosize, up->tx_loadsz);
+	limit = min3(port->framed_tx_max, port->fifosize, up->tx_loadsz);
+	if (!limit || !up->dma)
+		return limit;
+	if (!port->framed_tx_dma)
+		return 0;
+	return max_t(unsigned int, limit, up->dma->framed_tx_size);
 }
 
 static int serial8250_handoff_frame_tx(struct uart_port *port, bool synced)
@@ -1947,7 +1953,7 @@ static int serial8250_handoff_frame_tx(struct uart_port *port, bool synced)
 	lockdep_assert_held_once(&port->lock);
 	if (!serial8250_frame_limit(port))
 		return -EOPNOTSUPP;
-	if (!uart_lsr_tx_empty(serial_lsr_in(up)))
+	if (serial8250_tx_dma_running(up) || !uart_lsr_tx_empty(serial_lsr_in(up)))
 		return -EAGAIN;
 	if (em485 && (!up->rs485_start_tx || !up->rs485_stop_tx))
 		return -EBUSY;
@@ -1981,6 +1987,13 @@ static void serial8250_release_frame_tx(struct uart_port *port)
 	}
 }
 
+static bool serial8250_frame_uses_dma(struct uart_port *port, size_t len)
+{
+	struct uart_8250_dma *dma = up_to_u8250p(port)->dma;
+
+	return dma && dma->txchan && len && len <= dma->framed_tx_size;
+}
+
 static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
 				  size_t len, ktime_t *start)
 {
@@ -1992,9 +2005,16 @@ static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
 		return -EOPNOTSUPP;
 	if (!len || len > limit)
 		return -EMSGSIZE;
-	if (port->x_char || !uart_lsr_tx_empty(serial_lsr_in(up)))
+	if (serial8250_tx_dma_running(up) || port->x_char ||
+	    !uart_lsr_tx_empty(serial_lsr_in(up)))
 		return -EBUSY;
 
+	/* Prefer DMA; frames that it cannot take are written to the FIFO. */
+	if (serial8250_frame_uses_dma(port, len))
+		return serial8250_tx_dma_frame(up, buf, len, start);
+	if (len > min3(port->framed_tx_max, port->fifosize, up->tx_loadsz))
+		return -EMSGSIZE;
+
 	serial_out(up, UART_TX, buf[0]);
 	*start = ktime_get();
 	for (i = 1; i < len; i++)
@@ -2510,6 +2530,7 @@ int serial8250_do_startup(struct uart_port *port)
 		if (msg) {
 			dev_warn_ratelimited(port->dev, "%s\n", msg);
 			up->dma = NULL;
+			port->framed_tx_dma = false;
 		}
 	}
 
@@ -3317,9 +3338,11 @@ static const char *serial8250_type(struct uart_port *port)
 
 static const struct uart_ops serial8250_pops = {
 	.tx_empty	= serial8250_tx_empty,
+	.sync_frame_tx	= serial8250_sync_frame_tx,
 	.frame_limit	= serial8250_frame_limit,
 	.handoff_frame_tx = serial8250_handoff_frame_tx,
 	.release_frame_tx = serial8250_release_frame_tx,
+	.frame_start_at_temt = serial8250_frame_uses_dma,
 	.write_frame	= serial8250_write_frame,
 	.prepare_frame	= serial8250_prepare_frame,
 	.finish_frame	= serial8250_finish_frame,
@@ -3387,6 +3410,10 @@ void serial8250_set_defaults(struct uart_8250_port *up)
 		if (!up->dma->rx_dma)
 			up->dma->rx_dma = serial8250_rx_dma;
 	}
+	port->framed_tx_dma = IS_ENABLED(CONFIG_SERIAL_8250_DMA) &&
+			      port->framed_tx_max && up->dma &&
+			      up->dma->tx_dma == serial8250_tx_dma &&
+			      !up->dma->prepare_tx_dma;
 }
 EXPORT_SYMBOL_GPL(serial8250_set_defaults);
 
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index a95b9cc0a9ad..30ba0f6c6b78 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -256,26 +256,31 @@ static void uart_change_line_settings(struct tty_struct *tty, struct uart_state
 	}
 }
 
-static int uart_alloc_xmit_buf(struct tty_port *port)
+static int uart_alloc_xmit_buf(struct uart_port *uport)
 {
-	struct uart_state *state = container_of(port, struct uart_state, port);
-	struct uart_port *uport;
+	struct uart_state *state = uport->state;
+	unsigned int size = UART_XMIT_SIZE;
 	unsigned long flags;
-	u8 *buf;
+	u8 *buf = NULL;
 
-	/*
-	 * Initialise and allocate the transmit and temporary
-	 * buffer.
-	 */
-	buf = kzalloc(PAGE_SIZE, GFP_KERNEL);
+	/* Leave the TTY FIFO available for ordinary output during a frame. */
+	if (uport->framed_tx_dma) {
+		size += UART_MSG_MAX_BYTES;
+		buf = kzalloc(size, GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN);
+	}
+	if (!buf) {
+		size = UART_XMIT_SIZE;
+		buf = kzalloc(size, GFP_KERNEL);
+	}
 	if (!buf)
 		return -ENOMEM;
 
 	uport = uart_port_ref_lock(state, &flags);
 	if (!state->port.xmit_buf) {
 		state->port.xmit_buf = buf;
+		state->xmit_buf_size = size;
 		kfifo_init(&state->port.xmit_fifo, state->port.xmit_buf,
-				PAGE_SIZE);
+			   UART_XMIT_SIZE);
 		uart_port_unlock_deref(uport, flags);
 	} else {
 		uart_port_unlock_deref(uport, flags);
@@ -305,6 +310,7 @@ static void uart_free_xmit_buf(struct tty_port *port)
 	uport = uart_port_ref_lock(state, &flags);
 	xmit_buf = port->xmit_buf;
 	port->xmit_buf = NULL;
+	state->xmit_buf_size = 0;
 	INIT_KFIFO(port->xmit_fifo);
 	uart_port_unlock_deref(uport, flags);
 
@@ -329,7 +335,7 @@ static int uart_port_startup(struct tty_struct *tty, struct uart_state *state,
 	 */
 	uart_change_pm(state, UART_PM_STATE_ON);
 
-	retval = uart_alloc_xmit_buf(&state->port);
+	retval = uart_alloc_xmit_buf(uport);
 	if (retval)
 		return retval;
 
@@ -1234,6 +1240,8 @@ static int uart_framed_wait_empty(struct uart_port *uport, ktime_t deadline,
 		if (!queued && (uport->ops->tx_empty(uport) & TIOCSER_TEMT)) {
 			int ret = 0;
 
+			if (READ_ONCE(uport->framed_tx_failed))
+				return -EIO;
 			if (stage == UART_FRAMED_RESERVE) {
 				ret = uart_framed_begin(uport);
 			} else if (stage == UART_FRAMED_HANDOFF &&
@@ -1419,7 +1427,14 @@ static int uart_framed_send(struct uart_port *uport,
 	unsigned int i;
 	int ret;
 
-	/* Close the race between observing TEMT and claiming the port. */
+	/* A flushed DMA descriptor may still write to the ostensibly empty UART. */
+	if (uport->ops->sync_frame_tx) {
+		ret = uport->ops->sync_frame_tx(uport);
+		if (ret) {
+			*safe_boundary = false;
+			return ret;
+		}
+	}
 	ret = uart_framed_wait_empty(uport, deadline, UART_FRAMED_HANDOFF);
 	if (ret)
 		return ret;
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 6b5555442fd4..346fc1a506ff 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -68,6 +68,10 @@ struct gpio_desc;
  *	minimum interval after transmitter-empty. The choice must remain stable
  *	while the TTY port mutex is held. Without this hook, supply a timestamp.
  *
+ * @sync_frame_tx: Drain outstanding ordinary TX callbacks after the framed
+ *	writer claims the transmitter and before timing the first idle guard.
+ *	Called once per message with the port mutex held; may sleep.
+ *
  * @write_frame: ``int ()(struct uart_port *port, const u8 *buf, size_t len,
  *			     ktime_t *start)``
  *
@@ -430,6 +434,7 @@ struct uart_ops {
 	int		(*handoff_frame_tx)(struct uart_port *port, bool synced);
 	void		(*release_frame_tx)(struct uart_port *port);
 	bool		(*frame_start_at_temt)(struct uart_port *port, size_t len);
+	int		(*sync_frame_tx)(struct uart_port *port);
 	unsigned int	(*tx_empty)(struct uart_port *);
 	int		(*write_frame)(struct uart_port *port, const u8 *buf,
 				       size_t len, ktime_t *start);
@@ -635,7 +640,7 @@ struct uart_port {
 	bool			cons_flow;		/* user specified console flow control */
 	unsigned int		mctrl;			/* current modem ctrl settings */
 	unsigned int		frame_time;		/* frame timing in ns */
-	unsigned int		framed_tx_max;		/* maximum atomic TX frame */
+	unsigned int		framed_tx_max;		/* maximum PIO frame size */
 	unsigned int		type;			/* port type */
 	const struct uart_ops	*ops;
 	unsigned int		custom_divisor;
@@ -662,6 +667,7 @@ struct uart_port {
 	struct gpio_desc	*rs485_rx_during_tx_gpio; /* Output GPIO that sets the state of RS485 RX during TX */
 	struct serial_iso7816   iso7816;
 	bool			framed_tx_active;	/* protected by port lock */
+	bool			framed_tx_dma;		/* reserve TX storage beyond the TTY FIFO */
 	bool			framed_tx_failed;	/* last close resets the transmitter */
 	unsigned char		framed_tx_x_char;	/* deferred priority char */
 	void			*private_data;		/* generic platform data pointer */
@@ -897,6 +903,7 @@ enum uart_pm_state {
  */
 struct uart_state {
 	struct tty_port		port;
+	unsigned int		xmit_buf_size;	/* allocation, including any framed TX space */
 
 	enum uart_pm_state	pm_state;
 

-- 
2.53.0

