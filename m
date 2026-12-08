Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752585;
	b=aw0BM2dODakzZjJlyXgjUPlMuDTTCqmSlgMwtHj3+yPhE4N260AwkQS8bvx/yxoylzGy
	 vvL1U+aFT4LS5tvSPUx0wU0oz2KvgqdNLPUlfonCMqCZ+bDkVS0bqV7XK8zY+bioB2eal
	 +GcDppl4CyDUXMfZaloBhJbnw2NYeqw0DN92J6H2uxFnI/b6X7427NTc0n8hfCqgTz+oI
	 qbQ+gSFwqioEypOmvojzYiGBzBZ5qJQ6GGAggEVfbgGNAfoJPg3qt6cp40MM/o35F3U+X
	 /M9N9XXA6SOi0WxJaCHQ3kNAXiBMZez0skEM9lWv4yQfBgeilYtqTSws1sqT0TRkdog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oqKMB09jSMmtObBoKsxJMvWgAR3RkrdR/9ZZjtXCW1o=;
	b=r5+OlHe5/PeZ1n/GLg771JuVDfL2ZHh46qGOShnf/N9xWJs+NN31CqCUEfapM2owBFL5
	 CBqAn6J5l0YvUtsxRueTkOrkafk9M5gkB98Kd8qZ8TlZSpIscKbmsTH6KgiSBWI819yx9
	 2bL/k/33EPxHYqG1T0pi7mTYqcHKGwuUf0l7a8aUhUJtc52H4TLIkrvD+pVEoUDGvDdHN
	 WkBdXEZW/UpGWLDNuzZePrxo9fI5y8+FTFA6XigES7C/tkKYMARMJ/1SKdPgQHfTiOpvY
	 njKlDxtDjSt9l9MLDaa4DEIHRvpq1mFk0duuEvx/UBZQwHUAw8ZcTIzt96cKa45E/Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdyVfii+;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0143606A33B
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 17:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0143606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdyVfii+
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862d919fb1cso73373a34.0
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 09:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752584; x=1797357384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqKMB09jSMmtObBoKsxJMvWgAR3RkrdR/9ZZjtXCW1o=;
        b=PdyVfii+glHfTNpuPYwa1kVvsR64qGK+iZywfqp4oMkV1vNqWWf8MEckLuH91EC5W5
         yHOi3qCfpVAHJnEwSBEFB022dJ7zpiKLMNZzbpX5KRJ2yw7pr4WetogfCliAawQJ+sAg
         k1R/QxD8DQo5NsAalqYGQD5XRiIivBQb1E2H34/X5NRjlYMti1F9mxh72dwBC0ofEJOf
         HhK8KJVuL58Nr4x0OdmlSenyJF5HhZa/42nN2t7STcrwrsyxkL7z4Aw9BnVHjWXtm+Pi
         6wk+ILRF77+X9purUH3gSTi4KMRC3v4Cr73PoUHHBzzeDVVzDpZlxBhxCVrWuLrCSZOG
         9X9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752584; x=1797357384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqKMB09jSMmtObBoKsxJMvWgAR3RkrdR/9ZZjtXCW1o=;
        b=EVuctByQvoAXXjREYfzKTkIVq1O/gybhWI8D2Y4JK3xSrlSpcpp6o9tyjpkRoMEkNv
         yS54u5kwVguBa442AnOefmbULK7gZkjMou2exRaDh+EsHS/JRX4kbJwRc0bfH06ikehC
         HqUkt0zqxIvMBgzJplJ13ZbKZf+RhrtVlorIXol1pRa18TGUzVLI0SU/yCTfBuU0zJH0
         WvXS5unXgqZHj0F7hGxVKIuQZwZanf3NiQkmurDMtt27u1pcQ9dwMafvBMJXfXhkQIxL
         TqKMwHaqG8EkhGheuaE3EXl7z/J2vh+LdM6xp3mFRntXGQPGiSZW/4yaopkilMos2z9V
         DHcQ==
X-Forwarded-Encrypted: i=1; AL+hErEc70fKoFDmocPSwJLCyWtH2iVEYwE6vNnPhZrky4tX8TzQYb6M4DkLsH4PQqAEQemxNg7no0cJFHM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MSW+ALQvF6OXwvorJROYVUaLGB1P3r/t5K/MTooB9uEFAvfuv
	DQgwuAKzc7NgyVxG2l2GyFY5VfkerguQHYrfgleHnDW+P/mzfODAXz/q
X-Gm-Gg: AZFdTZdue3VCnmY7DhJVlePVQ5XtR0k0SCpC8tvIZpakVtrnN4ZtduTwmehmWe+Rb+V
	kgp9kl5Gg6ywtrNp2221Mr9LAN1NCPDd63vQoMdNiRj+F64QhQ3B1Fz16fMjpuF/GKkuTXYN5tY
	Jh0AwikRR5Tr+NF9LZx4kHmgAwtLbFVdFIR+0vpuGbSG2z2ne9Bfpo7n8dWhDAT5BbDlk3FHtHm
	EXJQEumGjYliq7v1dvaJpqqfhcOY5vJ4LLAhoRxy/1YHhKNLSOls4NxyfeT8i4fGrmpf108FOC4
	DIXKMVbEsbw/omP091aPkGVMhJdhLTf1wDh9AW3cC2o3uEahil2k9z3zxGOt4EQPNG5FAmkhZxw
	KxmbVY8ZJC5I3xlyQexjpTZC8TnQaoEgY6ILPzknXsEl6t+RC2UNma4aSHanQRCyLk6gTq3dkCr
	GBge8XEFXWyFv5f4EfTXUdfDFHUSV7a8xDDmq2fZZYjVNK991x94JOa4fQneZiJZJsu8ESOs2M+
	X/JmJmu0hKWR/gsmu1JRBFN+2jkm/HLXhbmX4t6pSF5dG9GFIZMzvlCwncVBSZySIiFzSyG0mxb
	GzWzXMEzVzgpAECihd9BVniRhKrUZ4qX8OZS4Q3MjurR40WR6CI07Cc8Uc5HRv/gu4P4bR3TIAo
	Lrpm16tvhFWSgZbobOR41m1VPyrKlPIXfwiH2ZqgjEpekQZc6H4xuw5w26Oh0AAnZWIA3QHuHmI
	TT+fzoH2dGG3KEfJ2W8TQ41ndNgIfowR24tHyeLjTB5YSDI2WBTHMzP64=
X-Received: by 2002:a05:6830:2308:b0:85a:e0c5:dc91 with SMTP id 46e09a7af769-8643c3f4d4dmr59381a34.16.1796752583740;
        Tue, 08 Dec 2026 09:56:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:09 -0700
Subject: [PATCH 3/7] serial: 8250: implement contiguous framed transmit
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-3-07c7754dbdee@gmail.com>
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

An empty 8250 transmit FIFO can accept a complete short frame without an
interrupt- or scheduler-dependent refill. Add a write_frame() operation
which disables THRI, rechecks THRE and TEMT under the port lock, and writes
the complete frame directly to the FIFO.

Reject ports and runtime states for which the FIFO or completion guarantee
is unreliable. A configured TX DMA channel is allowed only after its
previous transfer has drained.

For software-emulated RS-485, wait for pending ordinary-transmit direction
handling, then assert and release the configured direction around each
frame. DesignWare hardware-controlled RS-485 retains its automatic
direction control.

Front-end drivers opt in by setting a FIFO-sized PIO frame limit. A later
8250 DMA change can raise that runtime limit while retaining this path as a
fallback.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c |  1 +
 drivers/tty/serial/8250/8250_port.c | 90 +++++++++++++++++++++++++++++++++++++
 2 files changed, 91 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index b9ce22948389..69acfceea5d2 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -753,6 +753,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.irqflags     = up->port.irqflags;
 	uart->port.uartclk      = up->port.uartclk;
 	uart->port.fifosize     = up->port.fifosize;
+	uart->port.framed_tx_max = up->port.framed_tx_max;
 	uart->port.regshift     = up->port.regshift;
 	uart->port.iotype       = up->port.iotype;
 	uart->port.flags        = up->port.flags | UPF_BOOT_AUTOCONF;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..0f7b0637d4b9 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1908,6 +1908,93 @@ static int serial8250_tx_threshold_handle_irq(struct uart_port *port)
 	return serial8250_handle_irq(port, iir);
 }
 
+static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
+				  size_t len, ktime_t *start)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	u16 lsr;
+	size_t i;
+
+	lockdep_assert_held_once(&port->lock);
+
+	if (!(up->capabilities & UART_CAP_FIFO) ||
+	    !(up->fcr & UART_FCR_ENABLE_FIFO) ||
+	    (up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
+				 UART_CAP_RPM)) ||
+	    (up->bugs & UART_BUG_TXRACE) ||
+	    (up->lcr & UART_LCR_SBC))
+		return -EOPNOTSUPP;
+	if (!len || len > port->framed_tx_max || len > up->tx_loadsz)
+		return -EMSGSIZE;
+	/* A configured TX DMA channel is safe only after its transfer drains. */
+	if (serial8250_tx_dma_running(up) || port->x_char)
+		return -EBUSY;
+
+	/* Keep deferred normal output from using a TX interrupt mid-frame. */
+	serial8250_clear_THRI(up);
+	lsr = serial_lsr_in(up);
+	if (lsr == 0xff && !(port->flags & UPF_BUGGY_UART))
+		return -EIO;
+	if (!uart_lsr_tx_empty(lsr))
+		return -EBUSY;
+
+	serial_out(up, UART_TX, buf[0]);
+	*start = ktime_get();
+	for (i = 1; i < len; i++)
+		serial_out(up, UART_TX, buf[i]);
+	port->icount.tx += len;
+
+	return 0;
+}
+
+static int serial8250_prepare_frame(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485;
+
+	if (!(port->rs485.flags & SER_RS485_ENABLED) || !up->em485)
+		return 0;
+
+	guard(uart_port_lock_irqsave)(port);
+	em485 = up->em485;
+	if (em485->active_timer == &em485->stop_tx_timer)
+		return -EAGAIN;
+	if (em485->active_timer || !up->rs485_start_tx || !up->rs485_stop_tx)
+		return -EBUSY;
+
+	/* Settle an already empty ordinary transmission before taking over. */
+	if (!em485->tx_stopped) {
+		up->rs485_stop_tx(up, true);
+		em485->tx_stopped = true;
+	}
+
+	em485->tx_stopped = false;
+	up->rs485_start_tx(up, true);
+
+	return 0;
+}
+
+static int serial8250_finish_frame(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485;
+
+	if (!(port->rs485.flags & SER_RS485_ENABLED) || !up->em485)
+		return 0;
+
+	guard(uart_port_lock_irqsave)(port);
+	em485 = up->em485;
+	if (WARN_ON_ONCE(em485->active_timer))
+		return -EBUSY;
+	if (em485->tx_stopped)
+		return 0;
+
+	up->rs485_stop_tx(up, true);
+	em485->tx_stopped = true;
+
+	return 0;
+}
+
 static unsigned int serial8250_tx_empty(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -3174,6 +3261,9 @@ static const char *serial8250_type(struct uart_port *port)
 
 static const struct uart_ops serial8250_pops = {
 	.tx_empty	= serial8250_tx_empty,
+	.write_frame	= serial8250_write_frame,
+	.prepare_frame	= serial8250_prepare_frame,
+	.finish_frame	= serial8250_finish_frame,
 	.set_mctrl	= serial8250_set_mctrl,
 	.get_mctrl	= serial8250_get_mctrl,
 	.stop_tx	= serial8250_stop_tx,

-- 
2.53.0

