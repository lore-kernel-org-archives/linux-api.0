Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930927;
	b=gU6U+qulU20ICSANaglHgEI0lgQraMMd2KTldKSYkN75sEK20GuJdxnfFeDEFrZ3qtkf
	 xwYsyPqNxms1TW3eNSthePYJRtoP782TI/EE2NujqBsLFpA2eX2Ij767/letSHZnoioXB
	 5X7NpUl4anA7ThaFEquTe5RJ4Ch58KROwUc01Fqw+MBjmLwfTG5GBPeP2Ekc3JdKaER8D
	 ycB4eZfb46rSTK6IfsSemZ42zq0a1eAl6spnTGAiZucyX0gevW5nWIvQQpLVXJwxXZHiu
	 dESjPM20D4qenFXCGy5Ul0+XrBD5hIxEM79I+Q5CWnA8THGtRLDVIPrqwovp1snH8mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=K0ZSVOCkZFHemqc82ft+BtxpID4CucXCfSAJ3lIONbM=;
	b=QQh+Gu6+JqdodOlKC5jq5PHcynwRM0E3sF7NIHcVKEf52MyxF6DY09OVvLS8zzX/0ns2
	 IoXwmGkIBNe44nUarZVTN7fECIivMh0syGCd/gguVhILz6trHo3cEZ94HcdgebZyAluFw
	 AXybLsOSufY/YISPZgtm1PVQRq25BiFPI1CfD14dRyafjyXwvhGt1EmjBA5lIxVKl0mwW
	 SvhFAWz7HfYWk1OqtA5b+MeCMfPVP8T8IBRDJg5sc0XRna6gS7b/VXQRBSBeSfn2OUaFa
	 9gjoJW264afFOK9rG04X8XDZF6UDG1NAuRxHJE9lbJbkdKkKzgIhI7E4wp25DqCbzVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkVJ42mk;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD68606A699
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 19:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD68606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkVJ42mk
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4cde045b023so10152fac.2
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 11:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930924; x=1797535724; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0ZSVOCkZFHemqc82ft+BtxpID4CucXCfSAJ3lIONbM=;
        b=qkVJ42mkHnNl22643WsuuY4B0E2y/FGyGyLT0U5F1jjK1zj8UDe55m4y36saNDs1GE
         QVLwQr9HRLlE1IzFoSGLwIOLr2ZXIUDS0IV1jT1hxKFPudFjcvy0T2d8XrSdFC+MnS3Y
         2r/qG30r1oMImx76LKjIiSEZmrIfgVZzYO3uu1CpuY8E+XxbjI0lCJaqsVCq4m3Nrqjf
         OTeRiMfZeXjEjTM+mhFpUT1IeUWeIgqpnF66KyMTNhQpvMPKtVfDuT7iAXM7Acd4CVgh
         9VnLZrO3P6SxUl6zJ2G8E6sZrm6ZYOPoy5xDof5nCrM9d/WLNGJT1dJdvTLkKbaR3EoU
         SS4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930924; x=1797535724;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0ZSVOCkZFHemqc82ft+BtxpID4CucXCfSAJ3lIONbM=;
        b=G2e15gu/948rBB42b2/4V+j6e3XbP71bsjv8sfmMfvs0icBnCVDy1gic3vP93OADZH
         N2hhl7fXCTnILn1+z3dnXMz0qxMf6+LRrSsbDRjAoeoHteZoq1kVyOW8MsleaNIPhG70
         Ft1bJf3yB2c3VjcuelPW/rQ0v5jXFmkoHsviqnZrB+kUJmZp5ay8/bpHlLvIR4HL5GjW
         /PMHfiJ2DZRb2c92yHyAyqtclAyfOSMJ07A4kk9gBaYkeMUYNbM+UJnbOCD7RSd7rSX6
         dTDrGQYuAGuH7qTjimikCdHLmozNWLtNuF5HgaMyVpe9PGQecnjPNdCzdFN/rTB/4qRG
         NtHg==
X-Forwarded-Encrypted: i=1; AL+hErH9zKrrY1nXcgKNOVA2Lt3/jb1mAdZ+OKXfGielmaQSFp6TPz0XvpxQr4Tl1bynWS/O1R+3smohmCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpWDEFjFexxueQcD12VvuwdkKw1JnzwAdVFevXawNgQKCrJhXo
	1KsjkbE+mezsjtuIiMdHTP1k+fXmvHBcHRo3kDGYBconxUAmVBKKbV/1
X-Gm-Gg: AZFdTZfpvLV/8XjJY8k3ErS0XGduyDrQeLTDqr2Un6Q2Bdza2r8L6ZwadMm6mOE30dM
	zNR8cMB43nVTsHKp5nmOK2FqteaQItHarH6i5wO/9QzInlnwPNn4k7tbZrKC4edA0jLB7iAUcVx
	3FOsTXwyXixBbBJd2/K06pALIOzykwftXkLcjEcZ6ODEMgC7o09+VykJPLRUzSG3Kstx6aj7Sgc
	Dj4jOnr5MmYN1RQn+Wxo5DkNTLRxVHmFZUfVa/STV37S6B+KYcu3mOb2aGcz1YJEuZjazkzZpR3
	ORYh7Ol14l2wVPM++Vm6pEWq9CHyXocInt1cHohZX35DzMt0n+L5ttCGQk1gp9/JZoizCs0FwfO
	XlC7j5kCeceMfh9MChTAMRFTzut22KcIQiTa1kAVOf/GA3k58sTaa8yD01otQSf2aFAA9lUL9aa
	JlHxKmE7c7kiElOOjX4da/zrwaQ7K7BI2XVRdjr00a9Q+nrngik6NQosiBgsr/8xLlHJUORV55k
	JVLZy8PgX9gS4sYKiIoosIcNzMR/jebPhOe/BPFK13vIyz2IQs5rXNeM4LsUL08GBFEBlGL0PFu
	Thq/z86RScFFwWE5EbZuBjJzY+1lZCXe/TRR6brVesJgaiRf4efxWB11/38dGMkQAf82/3YR2po
	wQrFWNcSaoXzkzGxWIXGAAqgrs//ZZXJh14C3zNGjS8gN2puW8se4Rh4tC9qdemDnBNDd4RK3ty
	hSzlmgBOwdSH5xhhx51W5WgS/BEy9xASnGuzvOckzNbr9K4E6+jFdETFOCkFWZ4vR66lnr+79Vw
	RnBGUt7LKe3K8cCjVMTnFtlZQ==
X-Received: by 2002:a05:6870:b020:b0:4e0:2ef0:e70e with SMTP id 586e51a60fabf-4fac3291acdmr112784fac.17.1796930924364;
        Thu, 10 Dec 2026 11:28:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:32 -0700
Subject: [PATCH v2 2/8] serial: core: add atomic framed transmit execution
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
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

Ordinary TTY writes do not reserve a UART through physical transmitter
completion. They cannot express a group of indivisible frames separated
by wire-idle intervals.

Require a writable file for transmission. Copy and validate the bounded
descriptor array and payload before taking the TTY writer lock so a
user fault cannot hold off ordinary writers. Serialize the hardware
operation with ordinary writes, termios changes and port removal.

Drain earlier output, reserve TX and let the driver release the line
before the first guard. Reserve time using the driver's start reference:
when the first byte cannot be timestamped, the minimum interval begins
at transmitter-empty. Count a frame only after the transmitter is empty
and the requested guard has elapsed. Defer priority characters until
the message ends. If the hardware cannot reach a safe boundary, report
I/O failure and retain TX ownership until shutdown rather than appending
ordinary output to an incomplete frame.

Provide driver hooks to commit a complete frame and to bracket RS-485
direction changes. Export the TTY write serialization helpers for
modular serial core.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/serial_core.c | 629 ++++++++++++++++++++++++++++++++++++++-
 drivers/tty/tty.h                |   3 -
 drivers/tty/tty_io.c             |   8 +
 include/linux/serial_core.h      |  68 +++++
 include/linux/tty.h              |   3 +
 5 files changed, 694 insertions(+), 17 deletions(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 98c78e2c7e87..a95b9cc0a9ad 100644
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
 
+#define UART_MSG_MAX_TRANSFERS		64U
+#define UART_MSG_MAX_BYTES		SZ_4K
+#define UART_MSG_MAX_DELAY_NS		NSEC_PER_SEC
+#define UART_MSG_MAX_TIMEOUT_NS		(2ULL * NSEC_PER_SEC)
+#define UART_MSG_SLACK_NS		(100ULL * NSEC_PER_MSEC)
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
@@ -238,7 +248,7 @@ static void uart_change_line_settings(struct tty_struct *tty, struct uart_state
 	old_hw_stopped = uport->hw_stopped;
 	uport->hw_stopped = uart_softcts_mode(uport) &&
 			    !(uport->ops->get_mctrl(uport) & TIOCM_CTS);
-	if (uport->hw_stopped != old_hw_stopped) {
+	if (uport->hw_stopped != old_hw_stopped && !uport->framed_tx_active) {
 		if (!old_hw_stopped)
 			uport->ops->stop_tx(uport);
 		else
@@ -323,6 +333,13 @@ static int uart_port_startup(struct tty_struct *tty, struct uart_state *state,
 	if (retval)
 		return retval;
 
+	/* Release a port kept by a framed message that failed to finish. */
+	scoped_guard(uart_port_lock_irqsave, uport) {
+		uport->framed_tx_active = false;
+		WRITE_ONCE(uport->framed_tx_failed, false);
+		uport->framed_tx_x_char = 0;
+	}
+
 	retval = uport->ops->startup(uport);
 	if (retval == 0) {
 		if (uart_console(uport) && uport->cons->cflag) {
@@ -660,7 +677,7 @@ static unsigned int uart_chars_in_buffer(struct tty_struct *tty)
 	unsigned int ret;
 
 	port = uart_port_ref_lock(state, &flags);
-	ret = kfifo_len(&state->port.xmit_fifo);
+	ret = port && port->framed_tx_failed ? 0 : kfifo_len(&state->port.xmit_fifo);
 	uart_port_unlock_deref(port, flags);
 	return ret;
 }
@@ -684,7 +701,8 @@ static void uart_flush_buffer(struct tty_struct *tty)
 	if (!port)
 		return;
 	kfifo_reset(&state->port.xmit_fifo);
-	if (port->ops->flush_buffer)
+	/* A flush must not truncate a frame already committed to hardware. */
+	if (port->ops->flush_buffer && !port->framed_tx_active)
 		port->ops->flush_buffer(port);
 	uart_port_unlock_deref(port, flags);
 	tty_port_tty_wakeup(&state->port);
@@ -717,14 +735,18 @@ static void uart_send_xchar(struct tty_struct *tty, u8 ch)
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
@@ -1057,6 +1079,577 @@ static int uart_set_info_user(struct tty_struct *tty, struct serial_struct *ss)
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
+	kfree(message->tx_buf);
+	kfree(message->transfers);
+}
+
+static int uart_framed_copy_header(struct serial_ioc_message __user *user,
+				   struct serial_ioc_message *header)
+{
+	if (copy_from_user(header, user, sizeof(*header)))
+		return -EFAULT;
+
+	if (header->flags ||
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
+	buf = kmalloc(total, GFP_KERNEL_ACCOUNT);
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
+static int uart_framed_queued(struct uart_port *uport)
+{
+	guard(uart_port_lock_irqsave)(uport);
+
+	if (uart_tx_stopped(uport))
+		return -EBUSY;
+	return kfifo_len(&uport->state->port.xmit_fifo) + !!uport->x_char;
+}
+
+static int uart_framed_begin(struct uart_port *uport)
+{
+	int ret;
+
+	guard(uart_port_lock_irqsave)(uport);
+
+	if (uart_tx_stopped(uport))
+		return -EBUSY;
+	if (uport->x_char || !kfifo_is_empty(&uport->state->port.xmit_fifo))
+		return -EAGAIN;
+	if (uport->ops->handoff_frame_tx) {
+		ret = uport->ops->handoff_frame_tx(uport, false);
+		if (ret)
+			return ret;
+	}
+	uport->framed_tx_active = true;
+	return 0;
+}
+
+enum uart_framed_wait {
+	UART_FRAMED_RESERVE,
+	UART_FRAMED_HANDOFF,
+	UART_FRAMED_COMPLETE,
+};
+
+static int uart_framed_wait_empty(struct uart_port *uport, ktime_t deadline,
+				  enum uart_framed_wait stage)
+{
+	ktime_t fast_poll_end = ktime_add_ns(ktime_get(),
+					    UART_MSG_FAST_POLL_NS);
+
+	for (;;) {
+		int queued = 0;
+		s64 remaining_ns;
+		u64 min_poll_ns;
+		u64 poll_ns;
+		ktime_t now;
+
+		if (stage == UART_FRAMED_RESERVE)
+			queued = uart_framed_queued(uport);
+		if (queued < 0)
+			return queued;
+		if (!queued && (uport->ops->tx_empty(uport) & TIOCSER_TEMT)) {
+			int ret = 0;
+
+			if (stage == UART_FRAMED_RESERVE) {
+				ret = uart_framed_begin(uport);
+			} else if (stage == UART_FRAMED_HANDOFF &&
+				   uport->ops->handoff_frame_tx) {
+				guard(uart_port_lock_irqsave)(uport);
+				ret = uport->ops->handoff_frame_tx(uport, true);
+			}
+			if (ret != -EAGAIN)
+				return ret;
+		}
+
+		now = ktime_get();
+		remaining_ns = ktime_to_ns(ktime_sub(deadline, now));
+		if (remaining_ns <= 0)
+			return -ETIMEDOUT;
+
+		min_poll_ns = stage == UART_FRAMED_COMPLETE &&
+			      ktime_before(now, fast_poll_end) ? 1 :
+			      UART_MSG_FAST_POLL_NS;
+		if (queued)
+			poll_ns = clamp_t(u64, (u64)uport->frame_time * queued,
+					  min_poll_ns, 20 * NSEC_PER_MSEC);
+		else
+			poll_ns = clamp_t(u64, uport->frame_time, min_poll_ns,
+					  UART_MSG_MAX_POLL_NS);
+		if (uart_framed_sleep_until(ktime_add_ns(now,
+							 min_t(u64, poll_ns,
+							       remaining_ns)),
+					    stage != UART_FRAMED_COMPLETE))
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
+static u64 uart_framed_duration(struct uart_port *uport,
+				const struct serial_ioc_transfer *transfer,
+				u64 wire_ns, u64 after_ns)
+{
+	u64 guard_ns = max(transfer->guard_ns, after_ns);
+
+	if (uport->ops->frame_start_at_temt &&
+	    uport->ops->frame_start_at_temt(uport, transfer->len))
+		return wire_ns + max(guard_ns, transfer->min_interval_ns);
+	return max(wire_ns + guard_ns, transfer->min_interval_ns);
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
+		u64 wire_ns = (u64)uport->frame_time * transfer->len;
+
+		timeout_ns += before_ns + uart_framed_duration(uport, transfer,
+							       wire_ns, after_ns);
+	}
+
+	return min(timeout_ns, UART_MSG_MAX_TIMEOUT_NS);
+}
+
+static unsigned int uart_framed_limit(struct uart_port *uport)
+{
+	lockdep_assert_held_once(&uport->lock);
+	if (uport->type == PORT_UNKNOWN || !uport->framed_tx_max ||
+	    !uport->ops->frame_limit || !uport->ops->write_frame ||
+	    !uport->ops->tx_empty || uport->ops->send_xchar)
+		return 0;
+
+	return min_t(unsigned int, uport->ops->frame_limit(uport), UART_MSG_MAX_BYTES);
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
+	unsigned int i, limit;
+	bool stopped;
+
+	if (!tty_port_initialized(&uport->state->port) || !uport->port_dev ||
+	    uport->suspended || uport->flags & UPF_DEAD)
+		return -EIO;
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
+		limit = uart_framed_limit(uport);
+		if (!limit)
+			return -EOPNOTSUPP;
+		if (uport->hw_stopped || uport->framed_tx_active)
+			return -EBUSY;
+	}
+	for (i = 0; i < message->header.transfer_count; i++)
+		if (message->transfers[i].len > limit)
+			return -EMSGSIZE;
+
+	return 0;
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
+	if (!safe_boundary) {
+		WRITE_ONCE(uport->framed_tx_failed, true);
+		return;
+	}
+
+	uport->framed_tx_active = false;
+	if (uport->ops->release_frame_tx)
+		uport->ops->release_frame_tx(uport);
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
+	ret = uart_framed_wait_empty(uport, deadline, UART_FRAMED_HANDOFF);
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
+		u64 frame_ns = uart_framed_duration(uport, transfer, wire_ns,
+						    after_ns);
+		ktime_t latest = ktime_sub_ns(deadline, before_ns + frame_ns);
+		ktime_t estimate;
+		ktime_t start = 0;
+		ktime_t temt;
+
+		if (signal_pending(current)) {
+			ret = -ERESTARTSYS;
+			break;
+		}
+
+		cond_resched();
+		if (ktime_after(ktime_get(), latest)) {
+			ret = -ETIMEDOUT;
+			break;
+		}
+		if (uport->ops->prepare_frame) {
+			ret = uport->ops->prepare_frame(uport);
+			if (ret)
+				break;
+		}
+
+		ret = uart_framed_sleep_until(ktime_add_ns(ktime_get(),
+							   before_ns), true);
+		if (!ret) {
+			guard(uart_port_lock_irqsave)(uport);
+
+			if (ktime_after(ktime_get(), ktime_sub_ns(deadline, frame_ns)))
+				ret = -ETIMEDOUT;
+			else
+				ret = uport->ops->write_frame(uport, buf,
+							      transfer->len, &start);
+		}
+		if (ret) {
+			int err = uart_framed_finish_frame(uport);
+
+			if (err) {
+				ret = err;
+				*safe_boundary = false;
+			}
+			break;
+		}
+
+		/* A started frame always reaches its safe boundary before return. */
+		estimate = ktime_add_ns(start ?: ktime_get(), wire_ns);
+		uart_framed_sleep_until(estimate, false);
+		ret = uart_framed_wait_empty(uport,
+					     ktime_add_ns(estimate,
+							  UART_MSG_SLACK_NS),
+					     UART_FRAMED_COMPLETE);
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
+	ret = uart_framed_wait_empty(uport, deadline, UART_FRAMED_RESERVE);
+	if (ret)
+		return ret;
+
+	ret = uart_framed_send(uport, message, deadline, &safe_boundary);
+	uart_framed_end(uport, safe_boundary);
+
+	return ret;
+}
+
+static int uart_get_framed_caps(struct tty_struct *tty, void __user *user)
+{
+	struct uart_state *state = tty->driver_data;
+	struct serial_ioc_message_caps caps = {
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
+		if (!uport || tty_io_error(tty))
+			return -EIO;
+		scoped_guard(uart_port_lock_irqsave, uport)
+			caps.max_frame_bytes = uart_framed_limit(uport);
+		if (!caps.max_frame_bytes)
+			return -EOPNOTSUPP;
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
+	ret = uart_framed_execute(uport, message);
+	if (READ_ONCE(uport->framed_tx_failed))
+		set_bit(TTY_IO_ERROR, &tty->flags);
+	return ret;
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
+		ret = uart_framed_run(tty, message);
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
+	ret = L_TOSTOP(tty) ? tty_check_change(tty) : 0;
+	if (ret)
+		return ret;
+	ret = uart_framed_copy_header(user, &message.header);
+	if (ret)
+		return ret;
+
+	ret = uart_framed_copy_transfers(&message);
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
@@ -1598,6 +2191,10 @@ uart_ioctl(struct tty_struct *tty, unsigned int cmd, unsigned long arg)
 
 	if (tty_io_error(tty))
 		return -EIO;
+	if (cmd == TIOCGSERMSGCAPS)
+		return uart_get_framed_caps(tty, uarg);
+	if (cmd == TIOCSERWRITEMSG)
+		return uart_write_framed_message(tty, uarg);
 
 	/* This should only be used when the hardware is present. */
 	if (cmd == TIOCMIWAIT)
@@ -1788,7 +2385,8 @@ static void uart_wait_until_sent(struct tty_struct *tty, int timeout)
 	if (!port)
 		return;
 
-	if (port->type == PORT_UNKNOWN || port->fifosize == 0) {
+	if (port->type == PORT_UNKNOWN || port->fifosize == 0 ||
+	    READ_ONCE(port->framed_tx_failed)) {
 		uart_port_deref(port);
 		return;
 	}
@@ -2508,7 +3106,8 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 				scoped_guard(uart_port_lock_irq, uport) {
 					if (!(uport->rs485.flags & SER_RS485_ENABLED))
 						ops->set_mctrl(uport, uport->mctrl);
-					ops->start_tx(uport);
+					if (!uport->framed_tx_active)
+						ops->start_tx(uport);
 				}
 				tty_port_set_initialized(port, true);
 			} else {
@@ -3473,13 +4072,15 @@ void uart_handle_cts_change(struct uart_port *uport, bool active)
 		if (uport->hw_stopped) {
 			if (active) {
 				uport->hw_stopped = false;
-				uport->ops->start_tx(uport);
+				if (!uport->framed_tx_active)
+					uport->ops->start_tx(uport);
 				uart_write_wakeup(uport);
 			}
 		} else {
 			if (!active) {
 				uport->hw_stopped = true;
-				uport->ops->stop_tx(uport);
+				if (!uport->framed_tx_active)
+					uport->ops->stop_tx(uport);
 			}
 		}
 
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
index 150052f6d9db..ce4702a44d75 100644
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
@@ -2672,6 +2674,10 @@ long tty_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	 * Factor out some common prep work
 	 */
 	switch (cmd) {
+	case TIOCSERWRITEMSG:
+		if (!(file->f_mode & FMODE_WRITE))
+			return -EBADF;
+		break;
 	case TIOCSETD:
 	case TIOCSBRK:
 	case TIOCCBRK:
@@ -2926,6 +2932,8 @@ static long tty_compat_ioctl(struct file *file, unsigned int cmd,
 #endif
 	case TIOCGSOFTCAR:
 	case TIOCSSOFTCAR:
+	case TIOCGSERMSGCAPS:
+	case TIOCSERWRITEMSG:
 
 	case PPPIOCGCHAN:
 	case PPPIOCGUNIT:
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index ca8d009e5c36..6b5555442fd4 100644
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
@@ -50,6 +51,58 @@ struct gpio_desc;
  *	Interrupts: caller dependent.
  *	This call must not sleep
  *
+ * @frame_limit: Return the maximum contiguous frame in the current port
+ *	configuration, or zero if unavailable. Called with @port->lock held.
+ *
+ * @handoff_frame_tx: Check ordinary TX under @port->lock before reserving
+ *	the port. After ordinary DMA has been synchronized and the transmitter
+ *	reports empty again (@synced = true), finish releasing RS-485 direction.
+ *	Return -EAGAIN to wait for an in-progress transfer or direction change.
+ *
+ * @release_frame_tx: Restore ordinary TX service when the reservation ends.
+ *	An interrupted handoff may still have an ordinary direction change to
+ *	finish. Called with @port->lock held, before restarting queued output.
+ *
+ * @frame_start_at_temt: Return true if @write_frame will leave @start zero
+ *	for a frame of this length. Serial core must then reserve the entire
+ *	minimum interval after transmitter-empty. The choice must remain stable
+ *	while the TTY port mutex is held. Without this hook, supply a timestamp.
+ *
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
+ *	Prepare the transmitter for the next @write_frame, including RS-485
+ *	direction control when enabled; serial core
+ *	then waits @port->rs485.delay_rts_before_send. Errors must leave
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
@@ -373,7 +426,15 @@ struct gpio_desc;
  *	This call must not sleep
  */
 struct uart_ops {
+	unsigned int	(*frame_limit)(struct uart_port *port);
+	int		(*handoff_frame_tx)(struct uart_port *port, bool synced);
+	void		(*release_frame_tx)(struct uart_port *port);
+	bool		(*frame_start_at_temt)(struct uart_port *port, size_t len);
 	unsigned int	(*tx_empty)(struct uart_port *);
+	int		(*write_frame)(struct uart_port *port, const u8 *buf,
+				       size_t len, ktime_t *start);
+	int		(*prepare_frame)(struct uart_port *port);
+	int		(*finish_frame)(struct uart_port *port);
 	void		(*set_mctrl)(struct uart_port *, unsigned int mctrl);
 	unsigned int	(*get_mctrl)(struct uart_port *);
 	void		(*stop_tx)(struct uart_port *);
@@ -574,6 +635,7 @@ struct uart_port {
 	bool			cons_flow;		/* user specified console flow control */
 	unsigned int		mctrl;			/* current modem ctrl settings */
 	unsigned int		frame_time;		/* frame timing in ns */
+	unsigned int		framed_tx_max;		/* maximum atomic TX frame */
 	unsigned int		type;			/* port type */
 	const struct uart_ops	*ops;
 	unsigned int		custom_divisor;
@@ -599,6 +661,9 @@ struct uart_port {
 	struct gpio_desc	*rs485_term_gpio;	/* enable RS485 bus termination */
 	struct gpio_desc	*rs485_rx_during_tx_gpio; /* Output GPIO that sets the state of RS485 RX during TX */
 	struct serial_iso7816   iso7816;
+	bool			framed_tx_active;	/* protected by port lock */
+	bool			framed_tx_failed;	/* last close resets the transmitter */
+	unsigned char		framed_tx_x_char;	/* deferred priority char */
 	void			*private_data;		/* generic platform data pointer */
 };
 
@@ -1148,6 +1213,9 @@ int uart_resume_port(struct uart_driver *reg, struct uart_port *port);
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

