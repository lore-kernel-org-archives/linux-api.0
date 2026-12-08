Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752585;
	b=3GDv83Ebi8vRe3F9NvwqL7I6FSl39WZzyhZgEQBluPwu/I5x5yJkMuy0RK/HM8ZkL7XW
	 2CtCICXoT2VWPvv5l0WIFC3Xw4TwTQ2Dgps9z8k1MQe861xKc3xqh3Jr7k3GWR0JuZMdf
	 R7ACsp+5aydzDIL613Yi4RIBaenBnAFZBEaLyduk7coQqdaaTp5ZIif7GZDLWdFCqvDoL
	 fTV3+RcJy/slTXmRx9YvAAfwiYv4DQ8Tp6bF+1wwAGaVrz7oDSDwqN7r7gagTZIlk+qlq
	 GAyplOrjLqexBPLI4tIcwDVxE7JDioqnetS0ttSkyFLZTUU3HoDrUiGGkSjB94XXDkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/5mSdkjkrH9DKT1X9cCw7Uc3BMSgwcflMbbZKFCZQj4=;
	b=ek3IYjhSZHQ8i9etaSLVigO31txPVWezhRetZ6dcm1EtXkrxQoUXHN00lROH86QFwaWy
	 Me2rbWtdhzLiC91KqE1Yv3ipNANp3Q20biwgw/OgAHZlDmYMnx8ALb1zKyET6qIw4Q9HJ
	 e7GIda+XUxW/X9NwiK6RSU0SyhkLquy0XwYThJ9+gh8+XCbjeujl52hy4iUYmz/+r6kk4
	 xpr0uPT+U4uVRTAdyKpj2tvjtPLb5nGtOcWYOk1NWEpHj+RlD2Bdw9HKOslUXvX0PoEfx
	 yDRkmphDkKIdwr5tDvmtYvyvATfTnzmljGMV3fc2YzzrPkZ/3XUFjutd6wnHhYtWsLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZq1YV9V;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE270606A68F
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 17:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE270606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZq1YV9V
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8470d7d430fso63548a34.3
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 09:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752583; x=1797357383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5mSdkjkrH9DKT1X9cCw7Uc3BMSgwcflMbbZKFCZQj4=;
        b=qZq1YV9VxGanoFiHO2WQue1zYMvJ7/Ouxk74xC+7/A5bZgEjVR4ivm0/mj8nurJczv
         SmtQ0SzgHwNtPRy4qpkOKBVIIkL5QoBx5Li1PuN+Br/wC++EPPXZ8d+VFrw3TTNY6GwH
         kUmcAXA+6ahAPwKvTYTPubPbQd4Tu5TzVgKewes/vUf5l4pWOYkq9cCn74Mkv012HYJ8
         juV5RGHcIPpaXV/TSJYbTtDU4g0R2hiA+Cbb6iSyGWx15/DfHuKfoEQ9sRjVD563FaDJ
         vr6mpdLAomD8mwTt4eoYTJGfKgP9iJBGjCIJyIY3vs0cZzMCVreVpJkpEfputlYu1T0Y
         1Yig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752583; x=1797357383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/5mSdkjkrH9DKT1X9cCw7Uc3BMSgwcflMbbZKFCZQj4=;
        b=JyNurDEl9bu2vMqYQsdncXmrI6jTRUDgpHhd51+gTRlOddWNhXv7vZc6gH/+Ire37x
         cFusOIIMgV3GJy6AwYl5di8IHDDfL/3RdiIEXq+k7cTebTPp/eC0GlCm2K1YsQq+gBjF
         6dVqRtAasFsLIp9sPVde+EUH3vM9mimJ92Kono0ln66GOPnvZvz7cj1cZnqG0rjRKK2w
         qVGfJI/qC7sHPU/10k1FqJV2LablVrlskwLIBfrd6Vs7kYW1oYrQ2bVlMUXJ6lVMP3hh
         OIUj/o1NO4SeAxSs68URZVOxxKRJxwQjIvFkKiEBHotKwC/ae/HQ86zSJraCtcS/9Ups
         sTtQ==
X-Forwarded-Encrypted: i=1; AL+hErGDtMju9liVQhD6OqCcJeQjMokKlhUTds9pXZl7e0ULpU4CJpW/LixOtp7ht6BS6BUQm5beDDplKY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eadO63FIJW0W+pOn6FJYL/nQryCu8V9f5LQwFOhB7VmruzaVO
	sqILqvxMsSAAFyuaCGWBDNHrww44VwI8MXoywV/+xwp53vjZEQYiftNY
X-Gm-Gg: AZFdTZeN+b+8yZxKXxrcZbKIG6JzkkHThNnisHJgumoqlSX0JvYQmca5o9H2v/o+kKv
	A7nw/gFax7E/DSrkCJQG/D4mqp3rSgEXFiRvjzdM9n9CJ9xRxbMztvNR1/SH25k1pZpuRCZMK8j
	tl92VSmM7VH96Wx06Ta+Wj028NU44mnqvaTDW1QYM+APlsDjvmeqjJeuUQdH9BLA5frTlDyDjA3
	Qwtu280EzYVgYZ725HLvbERjD7+WgJ9TK022JUF9brP56g66HCfVx3qdm7pD/uvnC8g9pjZGHYh
	mtCCvFVqY6/MdW2M5XEiPAX4LhfusxYbm6HbyWUFP82Zbq2Hk5/CuUyadCnYUDyzM8OHf/5Uo03
	dnD7ZPNesKmIJ11qOTtkb672xoqu64t+1qnrINlLle+Ut4TGq6C3zpa14R/S1fTf599rRtgnDd6
	zWkVjzJ3wWiI8pcXvphN5I+SYJO6OSaBewJWJmEddtj2UwdGi63V5vctrBlYmOhlx0+Z9Ixo6kY
	cJ2ItlWV719WXE7fw+cc9tchZEMG48nMru2UQCefGXzdBud3GUohrjGb9dGqwv6vnhuxK4Vtb6w
	R8P6xdebaco7GcoUIOqaVGV2mUrl7m45jH5EZFbQtqoH1LIJOpGVsUgjupDC1/FIrKGoG8fQgmx
	YzO0jfvqgRdTW5xatHv/EJ+e245MVonvmYGfFNr2u4P8WZ15BQ3LueFY3KOaqs9SxAiBn0O/32K
	5ihrsUL9MDXbXWN3Ed6NgKgoD8inoLdlzbOIwLp9a516OBHe5QKAKzi6c=
X-Received: by 2002:a05:6830:3110:b0:862:9993:2d27 with SMTP id 46e09a7af769-8643c34d93emr77434a34.20.1796752582729;
        Tue, 08 Dec 2026 09:56:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:08 -0700
Subject: [PATCH 2/7] serial: core: add atomic framed transmit execution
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-2-07c7754dbdee@gmail.com>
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

Ordinary TTY writes do not reserve a UART through physical transmitter
completion, so they cannot express an atomic array of frames separated by
wire-idle intervals.

Implement the framed transmit ioctls in serial core. Serialize a request
with ordinary writers and termios changes, and copy and validate its
descriptors and payload once it owns the TTY writer queue, before it
changes UART state. Writers waiting for the queue therefore hold only the
fixed message header. Drain pre-existing output to TEMT, and enforce each
post-TEMT guard and start-to-boundary interval with absolute
high-resolution waits.

Defer normal output and priority characters while a request owns the port.
Report progress only at safe frame boundaries. If hardware fails to reach
one, keep output blocked until the port is closed and reopened.

Add a write_frame() callback for drivers which can commit a complete frame
without a scheduler-dependent refill. Optional prepare_frame() and
finish_frame() callbacks bracket standard RS-485 direction control. Honor
the configured pre- and post-send delays, include them in timeout
calculation, and reject RS-485 address-bit mode.

Export the existing TTY write serialization helpers so modular serial core
can share ordinary write ordering.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/serial_core.c | 591 ++++++++++++++++++++++++++++++++++++++-
 drivers/tty/tty.h                |   3 -
 drivers/tty/tty_io.c             |   4 +
 include/linux/serial_core.h      |  46 +++
 include/linux/tty.h              |   3 +
 5 files changed, 636 insertions(+), 11 deletions(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 98c78e2c7e87..3098a70855e7 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -16,6 +16,7 @@
 #include <linux/console.h>
 #include <linux/ctype.h>
 #include <linux/gpio/consumer.h>
+#include <linux/hrtimer.h>
 #include <linux/kernel.h>
 #include <linux/of.h>
 #include <linux/pm_runtime.h>
@@ -53,6 +54,15 @@ static struct lock_class_key port_lock_key;
  */
 #define RS485_MAX_RTS_DELAY	100 /* msecs */
 
+#define UART_MSG_MAX_TRANSFERS		1024U
+#define UART_MSG_MAX_BYTES		SZ_1M
+#define UART_MSG_MAX_DELAY_NS		NSEC_PER_SEC
+#define UART_MSG_MAX_TIMEOUT_NS		(60ULL * NSEC_PER_SEC)
+#define UART_MSG_SLACK_NS		NSEC_PER_SEC
+#define UART_MSG_BUSY_WAIT_NS		(10ULL * NSEC_PER_USEC)
+#define UART_MSG_FAST_POLL_NS		(50ULL * NSEC_PER_USEC)
+#define UART_MSG_MAX_POLL_NS		NSEC_PER_MSEC
+
 static void uart_change_pm(struct uart_state *state,
 			   enum uart_pm_state pm_state);
 
@@ -130,7 +140,7 @@ static void uart_stop(struct tty_struct *tty)
 	unsigned long flags;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (port)
+	if (port && !port->framed_tx_active)
 		port->ops->stop_tx(port);
 	uart_port_unlock_deref(port, flags);
 }
@@ -323,6 +333,12 @@ static int uart_port_startup(struct tty_struct *tty, struct uart_state *state,
 	if (retval)
 		return retval;
 
+	/* Release a port kept by a framed message that failed to finish. */
+	scoped_guard(uart_port_lock_irqsave, uport) {
+		uport->framed_tx_active = false;
+		uport->framed_tx_x_char = 0;
+	}
+
 	retval = uport->ops->startup(uport);
 	if (retval == 0) {
 		if (uart_console(uport) && uport->cons->cflag) {
@@ -684,7 +700,8 @@ static void uart_flush_buffer(struct tty_struct *tty)
 	if (!port)
 		return;
 	kfifo_reset(&state->port.xmit_fifo);
-	if (port->ops->flush_buffer)
+	/* A flush must not truncate a frame already committed to hardware. */
+	if (port->ops->flush_buffer && !port->framed_tx_active)
 		port->ops->flush_buffer(port);
 	uart_port_unlock_deref(port, flags);
 	tty_port_tty_wakeup(&state->port);
@@ -717,14 +734,18 @@ static void uart_send_xchar(struct tty_struct *tty, u8 ch)
 	if (!port)
 		return;
 
-	if (port->ops->send_xchar)
+	if (port->ops->send_xchar) {
 		port->ops->send_xchar(port, ch);
-	else {
+	} else {
 		guard(uart_port_lock_irqsave)(port);
-		port->x_char = ch;
-		/* It goes out even if the transmission is stopped */
-		if (ch && !(port->flags & UPF_DEAD))
-			uart_port_start_tx(port);
+		if (port->framed_tx_active) {
+			port->framed_tx_x_char = ch;
+		} else {
+			port->x_char = ch;
+			/* It goes out even if the transmission is stopped */
+			if (ch && !(port->flags & UPF_DEAD))
+				uart_port_start_tx(port);
+		}
 	}
 	uart_port_deref(port);
 }
@@ -1057,6 +1078,556 @@ static int uart_set_info_user(struct tty_struct *tty, struct serial_struct *ss)
 	return uart_set_info(tty, port, state, ss);
 }
 
+struct uart_framed_message {
+	struct serial_ioc_message header;
+	struct serial_ioc_transfer *transfers;
+	u8 *tx_buf;
+	size_t total_bytes;
+};
+
+static void uart_framed_message_free(struct uart_framed_message *message)
+{
+	kvfree(message->tx_buf);
+	kfree(message->transfers);
+}
+
+static int uart_framed_copy_header(struct serial_ioc_message __user *user,
+				   struct serial_ioc_message *header)
+{
+	if (copy_from_user(header, user, sizeof(*header)))
+		return -EFAULT;
+
+	if (header->version != SERIAL_MSG_ABI_VERSION || header->flags ||
+	    memchr_inv(header->reserved, 0, sizeof(header->reserved)))
+		return -EINVAL;
+	if (!header->transfers || !header->transfer_count)
+		return -EINVAL;
+	if (header->transfer_count > UART_MSG_MAX_TRANSFERS)
+		return -EMSGSIZE;
+	if (header->initial_guard_ns > UART_MSG_MAX_DELAY_NS ||
+	    header->timeout_ns > UART_MSG_MAX_TIMEOUT_NS)
+		return -EINVAL;
+
+	header->completed_transfers = 0;
+	header->completed_bytes = 0;
+
+	return 0;
+}
+
+static int uart_framed_copy_transfers(struct uart_framed_message *message)
+{
+	unsigned int count = message->header.transfer_count;
+	struct serial_ioc_transfer *transfers;
+	size_t total = 0;
+	unsigned int i;
+	u8 *buf;
+
+	transfers = memdup_array_user(u64_to_user_ptr(message->header.transfers),
+				      count, sizeof(*transfers));
+	if (IS_ERR(transfers))
+		return PTR_ERR(transfers);
+	message->transfers = transfers;
+
+	for (i = 0; i < count; i++) {
+		const struct serial_ioc_transfer *transfer = &transfers[i];
+
+		if (!transfer->tx_buf || !transfer->len || transfer->flags ||
+		    transfer->guard_ns > UART_MSG_MAX_DELAY_NS ||
+		    transfer->min_interval_ns > UART_MSG_MAX_DELAY_NS ||
+		    memchr_inv(transfer->reserved, 0, sizeof(transfer->reserved)))
+			return -EINVAL;
+		if (transfer->len > UART_MSG_MAX_BYTES - total)
+			return -EMSGSIZE;
+		total += transfer->len;
+	}
+
+	buf = kvmalloc(total, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+	message->tx_buf = buf;
+	message->total_bytes = total;
+
+	for (i = 0; i < count; i++) {
+		if (copy_from_user(buf, u64_to_user_ptr(transfers[i].tx_buf),
+				   transfers[i].len))
+			return -EFAULT;
+		buf += transfers[i].len;
+	}
+
+	return 0;
+}
+
+static int uart_framed_sleep_until(ktime_t expires, bool interruptible)
+{
+	for (;;) {
+		s64 remaining_ns = ktime_to_ns(ktime_sub(expires, ktime_get()));
+
+		if (remaining_ns <= 0)
+			return 0;
+		if (interruptible && signal_pending(current))
+			return -ERESTARTSYS;
+
+		if (remaining_ns <= UART_MSG_BUSY_WAIT_NS) {
+			ndelay(remaining_ns);
+			continue;
+		}
+
+		/* A pending signal makes an interruptible sleep return at once. */
+		set_current_state(interruptible ? TASK_INTERRUPTIBLE :
+						  TASK_UNINTERRUPTIBLE);
+		schedule_hrtimeout(&expires, HRTIMER_MODE_ABS);
+	}
+}
+
+static int uart_framed_software_empty(struct uart_port *uport)
+{
+	guard(uart_port_lock_irqsave)(uport);
+
+	if (uart_tx_stopped(uport))
+		return -EBUSY;
+	if (!uport->x_char && kfifo_is_empty(&uport->state->port.xmit_fifo))
+		return 1;
+
+	uport->ops->start_tx(uport);
+	return 0;
+}
+
+static int uart_framed_wait_empty(struct uart_port *uport, ktime_t deadline,
+				  bool include_software, bool interruptible)
+{
+	ktime_t fast_poll_end = ktime_add_ns(ktime_get(),
+					    UART_MSG_FAST_POLL_NS);
+
+	for (;;) {
+		int software_empty = 1;
+		s64 remaining_ns;
+		u64 min_poll_ns;
+		u64 poll_ns;
+		ktime_t now;
+
+		if (include_software)
+			software_empty = uart_framed_software_empty(uport);
+		if (software_empty < 0)
+			return software_empty;
+		if (software_empty &&
+		    (uport->ops->tx_empty(uport) & TIOCSER_TEMT))
+			return 0;
+
+		now = ktime_get();
+		remaining_ns = ktime_to_ns(ktime_sub(deadline, now));
+		if (remaining_ns <= 0)
+			return -ETIMEDOUT;
+
+		min_poll_ns = !include_software &&
+			      ktime_before(now, fast_poll_end) ? 1 :
+			      UART_MSG_FAST_POLL_NS;
+		poll_ns = clamp_t(u64, uport->frame_time,
+				  min_poll_ns, UART_MSG_MAX_POLL_NS);
+		if (uart_framed_sleep_until(ktime_add_ns(now,
+							 min_t(u64, poll_ns,
+							       remaining_ns)),
+					    interruptible))
+			return -ERESTARTSYS;
+	}
+}
+
+static void uart_framed_rs485_delays(const struct uart_port *uport,
+				     u64 *before_ns, u64 *after_ns)
+{
+	*before_ns = 0;
+	*after_ns = 0;
+	if (!(uport->rs485.flags & SER_RS485_ENABLED))
+		return;
+
+	*before_ns = (u64)uport->rs485.delay_rts_before_send * NSEC_PER_MSEC;
+	*after_ns = (u64)uport->rs485.delay_rts_after_send * NSEC_PER_MSEC;
+}
+
+static u64 uart_framed_default_timeout(struct uart_port *uport,
+				       const struct uart_framed_message *message)
+{
+	u64 timeout_ns = message->header.initial_guard_ns + UART_MSG_SLACK_NS;
+	u64 before_ns;
+	u64 after_ns;
+	unsigned int i;
+
+	uart_framed_rs485_delays(uport, &before_ns, &after_ns);
+
+	/* The validated limits keep this sum far below U64_MAX. */
+	for (i = 0; i < message->header.transfer_count; i++) {
+		const struct serial_ioc_transfer *transfer =
+			&message->transfers[i];
+
+		timeout_ns += before_ns +
+			      (u64)uport->frame_time * transfer->len +
+			      max3(transfer->guard_ns, after_ns,
+				   transfer->min_interval_ns);
+	}
+
+	return min(timeout_ns, UART_MSG_MAX_TIMEOUT_NS);
+}
+
+static bool uart_framed_supported(const struct uart_port *uport)
+{
+	return uport->ops->write_frame && uport->ops->tx_empty &&
+	       !uport->ops->send_xchar && uport->framed_tx_max;
+}
+
+static bool uart_framed_rs485_supported(const struct uart_port *uport)
+{
+	return uport->ops->prepare_frame && uport->ops->finish_frame;
+}
+
+static int uart_framed_preflight(struct tty_struct *tty,
+				 struct uart_port *uport,
+				 const struct uart_framed_message *message)
+{
+	unsigned int i;
+	bool stopped;
+
+	if (!tty_port_initialized(&uport->state->port) || !uport->port_dev ||
+	    uport->suspended || uport->flags & UPF_DEAD)
+		return -EIO;
+	if (!uart_framed_supported(uport))
+		return -EOPNOTSUPP;
+	if (uart_console_registered(uport) ||
+	    uport->iso7816.flags & SER_ISO7816_ENABLED)
+		return -EOPNOTSUPP;
+	if (uport->rs485.flags & SER_RS485_ENABLED) {
+		if (!uart_framed_rs485_supported(uport) ||
+		    uport->rs485.flags & SER_RS485_ADDRB)
+			return -EOPNOTSUPP;
+	}
+	if ((tty->termios.c_iflag & (IXON | IXOFF)) ||
+	    (tty->termios.c_cflag & CRTSCTS) || !uport->frame_time)
+		return -EOPNOTSUPP;
+
+	scoped_guard(spinlock_irqsave, &tty->flow.lock)
+		stopped = tty->flow.stopped;
+	if (stopped)
+		return -EBUSY;
+
+	scoped_guard(uart_port_lock_irqsave, uport) {
+		if (uport->hw_stopped || uport->framed_tx_active)
+			return -EBUSY;
+	}
+
+	for (i = 0; i < message->header.transfer_count; i++)
+		if (message->transfers[i].len > uport->framed_tx_max)
+			return -EMSGSIZE;
+
+	return 0;
+}
+
+static int uart_framed_begin(struct uart_port *uport)
+{
+	guard(uart_port_lock_irqsave)(uport);
+
+	if (uart_tx_stopped(uport))
+		return -EBUSY;
+	if (uport->x_char ||
+	    !kfifo_is_empty(&uport->state->port.xmit_fifo))
+		return -EAGAIN;
+
+	uport->framed_tx_active = true;
+	uport->ops->stop_tx(uport);
+
+	return 0;
+}
+
+static int uart_framed_prepare_frame(struct uart_port *uport,
+				     ktime_t deadline)
+{
+	if (!(uport->rs485.flags & SER_RS485_ENABLED))
+		return 0;
+
+	for (;;) {
+		ktime_t retry;
+		int ret;
+
+		ret = uport->ops->prepare_frame(uport);
+		if (ret != -EAGAIN)
+			return ret;
+		if (signal_pending(current))
+			return -ERESTARTSYS;
+		if (!ktime_before(ktime_get(), deadline))
+			return -ETIMEDOUT;
+
+		retry = ktime_add_ns(ktime_get(),
+				     clamp_t(u64, uport->frame_time,
+					     UART_MSG_FAST_POLL_NS,
+					     UART_MSG_MAX_POLL_NS));
+		ret = uart_framed_sleep_until(min(retry, deadline), true);
+		if (ret)
+			return ret;
+	}
+}
+
+static int uart_framed_finish_frame(struct uart_port *uport)
+{
+	if (!(uport->rs485.flags & SER_RS485_ENABLED))
+		return 0;
+
+	return uport->ops->finish_frame(uport);
+}
+
+static void uart_framed_end(struct uart_port *uport, bool safe_boundary)
+{
+	guard(uart_port_lock_irqsave)(uport);
+
+	/*
+	 * Keep the port exclusively owned if the transmitter failed to reach a
+	 * physical boundary. Closing and reopening the port performs recovery;
+	 * allowing normal output here could append it to an incomplete frame.
+	 */
+	if (!safe_boundary)
+		return;
+
+	uport->framed_tx_active = false;
+	if (uport->framed_tx_x_char) {
+		uport->x_char = uport->framed_tx_x_char;
+		uport->framed_tx_x_char = 0;
+	}
+
+	if (uport->x_char)
+		uport->ops->start_tx(uport);
+	else if (uart_tx_stopped(uport))
+		uport->ops->stop_tx(uport);
+	else if (!kfifo_is_empty(&uport->state->port.xmit_fifo))
+		uport->ops->start_tx(uport);
+}
+
+static int uart_framed_send(struct uart_port *uport,
+			    struct uart_framed_message *message,
+			    ktime_t deadline, bool *safe_boundary)
+{
+	ktime_t boundary;
+	u64 before_ns;
+	u64 after_ns;
+	unsigned int i;
+	int ret;
+
+	/* Close the race between observing TEMT and claiming the port. */
+	ret = uart_framed_wait_empty(uport, deadline, false, true);
+	if (ret)
+		return ret;
+
+	boundary = ktime_add_ns(ktime_get(), message->header.initial_guard_ns);
+	if (ktime_after(boundary, deadline))
+		return -ETIMEDOUT;
+	ret = uart_framed_sleep_until(boundary, true);
+	if (ret)
+		return ret;
+
+	uart_framed_rs485_delays(uport, &before_ns, &after_ns);
+
+	for (i = 0; i < message->header.transfer_count; i++) {
+		const struct serial_ioc_transfer *transfer =
+			&message->transfers[i];
+		const u8 *buf = message->tx_buf +
+				message->header.completed_bytes;
+		u64 wire_ns = (u64)uport->frame_time * transfer->len;
+		u64 frame_ns = wire_ns + max3(transfer->guard_ns, after_ns,
+					      transfer->min_interval_ns);
+		ktime_t estimate;
+		ktime_t start = 0;
+		ktime_t temt;
+
+		if (signal_pending(current)) {
+			ret = -ERESTARTSYS;
+			break;
+		}
+
+		ret = uart_framed_prepare_frame(uport, deadline);
+		if (ret)
+			break;
+
+		ret = uart_framed_sleep_until(ktime_add_ns(ktime_get(),
+							   before_ns), true);
+		if (!ret && ktime_after(ktime_add_ns(ktime_get(), frame_ns),
+					deadline))
+			ret = -ETIMEDOUT;
+		if (!ret) {
+			guard(uart_port_lock_irqsave)(uport);
+			ret = uport->ops->write_frame(uport, buf, transfer->len,
+						      &start);
+		}
+		if (ret) {
+			if (uart_framed_finish_frame(uport))
+				*safe_boundary = false;
+			break;
+		}
+
+		/* A started frame always reaches its safe boundary before return. */
+		estimate = ktime_add_ns(start ?: ktime_get(), wire_ns);
+		uart_framed_sleep_until(estimate, false);
+		ret = uart_framed_wait_empty(uport,
+					     ktime_add_ns(estimate,
+							  UART_MSG_SLACK_NS),
+					     false, false);
+		if (ret) {
+			*safe_boundary = false;
+			break;
+		}
+
+		temt = ktime_get();
+		if (!start)
+			start = temt;
+		uart_framed_sleep_until(ktime_add_ns(temt, after_ns), false);
+		ret = uart_framed_finish_frame(uport);
+		if (ret) {
+			*safe_boundary = false;
+			break;
+		}
+
+		boundary = ktime_add_ns(temt, max(transfer->guard_ns, after_ns));
+		boundary = max_t(ktime_t, boundary,
+				 ktime_add_ns(start, transfer->min_interval_ns));
+		if (uport->rs485.flags & SER_RS485_ENABLED)
+			boundary = max(boundary, ktime_get());
+		uart_framed_sleep_until(boundary, false);
+
+		message->header.completed_transfers++;
+		message->header.completed_bytes += transfer->len;
+		if (ktime_after(boundary, deadline))
+			return -ETIMEDOUT;
+	}
+
+	if (i == message->header.transfer_count)
+		return message->total_bytes;
+	if (ret == -ERESTARTSYS && message->header.completed_transfers)
+		return -EINTR;
+	return ret;
+}
+
+static int uart_framed_execute(struct uart_port *uport,
+			       struct uart_framed_message *message)
+{
+	u64 timeout_ns = message->header.timeout_ns ?:
+			 uart_framed_default_timeout(uport, message);
+	ktime_t deadline = ktime_add_ns(ktime_get(), timeout_ns);
+	bool safe_boundary = true;
+	int ret;
+
+	/* Drain earlier output, then claim the port once none is queued. */
+	do {
+		ret = uart_framed_wait_empty(uport, deadline, true, true);
+		if (ret)
+			return ret;
+		ret = uart_framed_begin(uport);
+	} while (ret == -EAGAIN);
+	if (ret)
+		return ret;
+
+	ret = uart_framed_send(uport, message, deadline, &safe_boundary);
+	uart_framed_end(uport, safe_boundary);
+
+	return ret;
+}
+
+static int uart_get_framed_caps(struct uart_state *state, void __user *user)
+{
+	struct serial_ioc_message_caps caps = {
+		.version = SERIAL_MSG_ABI_VERSION,
+		.max_transfers = UART_MSG_MAX_TRANSFERS,
+		.max_message_bytes = UART_MSG_MAX_BYTES,
+		.max_guard_ns = UART_MSG_MAX_DELAY_NS,
+		.max_interval_ns = UART_MSG_MAX_DELAY_NS,
+		.max_timeout_ns = UART_MSG_MAX_TIMEOUT_NS,
+	};
+	struct uart_port *uport;
+
+	scoped_guard(mutex, &state->port.mutex) {
+		uport = uart_port_check(state);
+		if (!uport || !uart_framed_supported(uport))
+			return -EOPNOTSUPP;
+		caps.max_frame_bytes = min_t(unsigned int,
+					     uport->framed_tx_max,
+					     UART_MSG_MAX_BYTES);
+		if (uart_framed_rs485_supported(uport) &&
+		    uport->rs485_supported.flags & SER_RS485_ENABLED)
+			caps.flags |= SERIAL_MSG_CAP_RS485;
+	}
+
+	return copy_to_user(user, &caps, sizeof(caps)) ? -EFAULT : 0;
+}
+
+static int uart_framed_run(struct tty_struct *tty,
+			   struct uart_framed_message *message)
+{
+	struct uart_state *state = tty->driver_data;
+	struct uart_port *uport;
+	int ret;
+
+	ACQUIRE(rwsem_read_intr, termios)(&tty->termios_rwsem);
+	if (ACQUIRE_ERR(rwsem_read_intr, &termios))
+		return -ERESTARTSYS;
+	ACQUIRE(mutex_intr, port_lock)(&state->port.mutex);
+	if (ACQUIRE_ERR(mutex_intr, &port_lock))
+		return -ERESTARTSYS;
+
+	uport = uart_port_check(state);
+	if (!uport || tty_io_error(tty))
+		return -EIO;
+	ret = uart_framed_preflight(tty, uport, message);
+	if (ret)
+		return ret;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(&uport->port_dev->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	return uart_framed_execute(uport, message);
+}
+
+static int uart_framed_write(struct tty_struct *tty,
+			     struct uart_framed_message *message)
+{
+	struct tty_ldisc *ld;
+	int ret;
+
+	ld = tty_ldisc_ref_wait(tty);
+	if (!ld)
+		return -EIO;
+	if (ld->ops->num != N_TTY) {
+		tty_ldisc_deref(ld);
+		return -EOPNOTSUPP;
+	}
+
+	ret = tty_write_lock(tty, false);
+	if (!ret) {
+		/* Copy the payload only once this request owns the writer queue. */
+		ret = uart_framed_copy_transfers(message);
+		if (!ret)
+			ret = uart_framed_run(tty, message);
+		tty_write_unlock(tty);
+	}
+	tty_ldisc_deref(ld);
+
+	return ret;
+}
+
+static int uart_write_framed_message(struct tty_struct *tty,
+				     struct serial_ioc_message __user *user)
+{
+	struct uart_framed_message message = {};
+	int ret;
+
+	ret = uart_framed_copy_header(user, &message.header);
+	if (ret)
+		return ret;
+
+	ret = L_TOSTOP(tty) ? tty_check_change(tty) : 0;
+	if (!ret)
+		ret = uart_framed_write(tty, &message);
+	if (copy_to_user(user, &message.header, sizeof(message.header)))
+		ret = -EFAULT;
+	uart_framed_message_free(&message);
+
+	return ret;
+}
+
 /**
  * uart_get_lsr_info - get line status register info
  * @tty: tty associated with the UART
@@ -1598,6 +2169,10 @@ uart_ioctl(struct tty_struct *tty, unsigned int cmd, unsigned long arg)
 
 	if (tty_io_error(tty))
 		return -EIO;
+	if (cmd == TIOCGSERMSGCAPS)
+		return uart_get_framed_caps(state, uarg);
+	if (cmd == TIOCSERWRITEMSG)
+		return uart_write_framed_message(tty, uarg);
 
 	/* This should only be used when the hardware is present. */
 	if (cmd == TIOCMIWAIT)
diff --git a/drivers/tty/tty.h b/drivers/tty/tty.h
index 93cf5ef1e857..12fce6e93f3f 100644
--- a/drivers/tty/tty.h
+++ b/drivers/tty/tty.h
@@ -64,11 +64,8 @@ int tty_ldisc_lock(struct tty_struct *tty, unsigned long timeout);
 void tty_ldisc_unlock(struct tty_struct *tty);
 
 int __tty_check_change(struct tty_struct *tty, int sig);
-int tty_check_change(struct tty_struct *tty);
 void __stop_tty(struct tty_struct *tty);
 void __start_tty(struct tty_struct *tty);
-void tty_write_unlock(struct tty_struct *tty);
-int tty_write_lock(struct tty_struct *tty, bool ndelay);
 void tty_vhangup_session(struct tty_struct *tty);
 void tty_open_proc_set_tty(struct file *filp, struct tty_struct *tty);
 int tty_signal_session_leader(struct tty_struct *tty, int exit_session);
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 150052f6d9db..43a0cd5734d4 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -935,6 +935,7 @@ void tty_write_unlock(struct tty_struct *tty)
 	mutex_unlock(&tty->atomic_write_lock);
 	wake_up_interruptible_poll(&tty->write_wait, EPOLLOUT);
 }
+EXPORT_SYMBOL_GPL(tty_write_unlock);
 
 int tty_write_lock(struct tty_struct *tty, bool ndelay)
 {
@@ -946,6 +947,7 @@ int tty_write_lock(struct tty_struct *tty, bool ndelay)
 	}
 	return 0;
 }
+EXPORT_SYMBOL_GPL(tty_write_lock);
 
 /*
  * Split writes up in sane blocksizes to avoid
@@ -2926,6 +2928,8 @@ static long tty_compat_ioctl(struct file *file, unsigned int cmd,
 #endif
 	case TIOCGSOFTCAR:
 	case TIOCSSOFTCAR:
+	case TIOCGSERMSGCAPS:
+	case TIOCSERWRITEMSG:
 
 	case PPPIOCGCHAN:
 	case PPPIOCGUNIT:
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index ca8d009e5c36..371bf1814bae 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -11,6 +11,7 @@
 #include <linux/compiler.h>
 #include <linux/console.h>
 #include <linux/interrupt.h>
+#include <linux/ktime.h>
 #include <linux/lockdep.h>
 #include <linux/printk.h>
 #include <linux/spinlock.h>
@@ -50,6 +51,41 @@ struct gpio_desc;
  *	Interrupts: caller dependent.
  *	This call must not sleep
  *
+ * @write_frame: ``int ()(struct uart_port *port, const u8 *buf, size_t len,
+ *			     ktime_t *start)``
+ *
+ *	Queue the complete frame @buf to the empty transmitter so that it goes
+ *	out without idle gaps between characters, or return an error without
+ *	writing any byte. Serial core has stopped ordinary transmission. Set
+ *	@start to a time no earlier than submission of the first byte, or leave
+ *	it zero to make serial core use the observed transmitter-empty time.
+ *
+ *	Locking: @port->lock taken.
+ *	Interrupts: locally disabled.
+ *	This call must not sleep
+ *
+ * @prepare_frame: ``int ()(struct uart_port *port)``
+ *
+ *	Assert RS-485 direction control for the next @write_frame; serial core
+ *	then waits @port->rs485.delay_rts_before_send. Return -EAGAIN while an
+ *	earlier transmission is still releasing the line. Errors must leave
+ *	the hardware unchanged. Required for framed transmit with RS-485.
+ *
+ *	Locking: @port->state->port.mutex taken, @port->lock not taken.
+ *	Interrupts: enabled.
+ *	This call may sleep
+ *
+ * @finish_frame: ``int ()(struct uart_port *port)``
+ *
+ *	Release the direction control asserted by @prepare_frame. For a sent
+ *	frame, serial core first observes transmitter-empty and waits
+ *	@port->rs485.delay_rts_after_send; it does not call this operation if
+ *	transmitter-empty is never observed. Required with @prepare_frame.
+ *
+ *	Locking: @port->state->port.mutex taken, @port->lock not taken.
+ *	Interrupts: enabled.
+ *	This call may sleep
+ *
  * @set_mctrl: ``void ()(struct uart_port *port, unsigned int mctrl)``
  *
  *	This function sets the modem control lines for @port to the state
@@ -374,6 +410,10 @@ struct gpio_desc;
  */
 struct uart_ops {
 	unsigned int	(*tx_empty)(struct uart_port *);
+	int		(*write_frame)(struct uart_port *port, const u8 *buf,
+				       size_t len, ktime_t *start);
+	int		(*prepare_frame)(struct uart_port *port);
+	int		(*finish_frame)(struct uart_port *port);
 	void		(*set_mctrl)(struct uart_port *, unsigned int mctrl);
 	unsigned int	(*get_mctrl)(struct uart_port *);
 	void		(*stop_tx)(struct uart_port *);
@@ -574,6 +614,7 @@ struct uart_port {
 	bool			cons_flow;		/* user specified console flow control */
 	unsigned int		mctrl;			/* current modem ctrl settings */
 	unsigned int		frame_time;		/* frame timing in ns */
+	unsigned int		framed_tx_max;		/* maximum atomic TX frame */
 	unsigned int		type;			/* port type */
 	const struct uart_ops	*ops;
 	unsigned int		custom_divisor;
@@ -599,6 +640,8 @@ struct uart_port {
 	struct gpio_desc	*rs485_term_gpio;	/* enable RS485 bus termination */
 	struct gpio_desc	*rs485_rx_during_tx_gpio; /* Output GPIO that sets the state of RS485 RX during TX */
 	struct serial_iso7816   iso7816;
+	bool			framed_tx_active;	/* protected by port lock */
+	unsigned char		framed_tx_x_char;	/* deferred priority char */
 	void			*private_data;		/* generic platform data pointer */
 };
 
@@ -1148,6 +1191,9 @@ int uart_resume_port(struct uart_driver *reg, struct uart_port *port);
 static inline int uart_tx_stopped(struct uart_port *port)
 {
 	struct tty_struct *tty = port->state->port.tty;
+
+	if (READ_ONCE(port->framed_tx_active))
+		return 1;
 	if ((tty && tty->flow.stopped) || port->hw_stopped)
 		return 1;
 	return 0;
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 833bb7b97ceb..d4521798deae 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -403,6 +403,9 @@ static inline struct tty_struct *tty_kref_get(struct tty_struct *tty)
 
 const char *tty_driver_name(const struct tty_struct *tty);
 void tty_wait_until_sent(struct tty_struct *tty, long timeout);
+int tty_check_change(struct tty_struct *tty);
+int tty_write_lock(struct tty_struct *tty, bool ndelay);
+void tty_write_unlock(struct tty_struct *tty);
 void stop_tty(struct tty_struct *tty);
 void start_tty(struct tty_struct *tty);
 void tty_write_message(struct tty_struct *tty, char *msg);

-- 
2.53.0

