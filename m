Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752583;
	b=uFLyzHEGQW+o5ZvDuHM4Ncsbf8jR2itCuRSnG0C6czkAUl/fm1C6LPJYmEdPondVPMvH
	 YAlMh7fJry/ki6Q43UtCPB4+GvTtpxr94Y2G6gextbvpOuKO/xaOuqMS+HUrqdpJUgQ2z
	 j+SoyzOtTYnpavVFoKe9X1ZymWH6pxbJyUOCSnP7Kft23p34WTD3eFqoNpJPxNsh5RRKF
	 TuSyqRcobJZi1BxlXPeeXC/hgI81uZPvItG0xX+F525zg8s/FsB370PUud2GqtRjb5Bcm
	 bwOairjOFVy/NzDJ4ojO2lC+bz8Yy22v9dtM0rDnC0fBCkYC83aXnjzBt73j3tVVL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=U+nQF5vAGDS5e29PQrAuOO9/rmf7mLZ/TbsiZ1/igwI=;
	b=nYlz/jh9I5In6YLu6GlRYH2vWnrHnwNrNZ7yWsFFqFD7XqN2Zq/F++uC19jvYJyzO1+T
	 wcG9z1UAQrDTnIOaAO7AvaRHRLbTzJKvEjcLoZR9aPBHZ/BeTSiLAMyRNs+JSDOWfJYI/
	 RslKp16Vs0xtGAjZO/AUW7wtNYooO0ALg7mJrSQPT7NLniRzGkflvrJTW30YC0CGyfnys
	 W/tqQv27INPo74rfVpdaF8VhiS7tqbsa1sqeQeN2IND+TuN5jFnN1rE6Uo3+j6fJkeIca
	 9ApvTAF8S6xQPXdqw62J+tz87PZwjOQkzVUYsNs/X72YJuM1uEl7qJDIYlJQ/zU4WXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFwOvABA;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0630606A338
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 17:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0630606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFwOvABA
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86288992de5so57586a34.1
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 09:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752582; x=1797357382; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+nQF5vAGDS5e29PQrAuOO9/rmf7mLZ/TbsiZ1/igwI=;
        b=aFwOvABAJiysGbWOFHfYL2DhuGqvNk+V2TQRb6fgJBeK8F9jO5AI8OXlk/lQ7oZ44Z
         j/PKv6SPpV2M2T0FrMhonh8ZGr/7HSQp2JcPOPS7/fbIhaYpiTUqA+jyqhnYk/4HWlSb
         Xabjl8R/E6hDHqzVa/cPzbxJ91dna527NxhfXTOuEBz2bdutzC3bBWnurjP3Sr5hLo/r
         FnloBvG3DRrHtqHeW/6g3NnLf7C8lCia219TKBHUiUR5TuwNCujNGfE982rKUgQ3C7Nk
         HL2UpgRA7pikIVhebP/UVehIWQmP1f2eiMclf86trEcYwX/WQf3rDSbjvJiiWJNzrFE6
         O4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752582; x=1797357382;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+nQF5vAGDS5e29PQrAuOO9/rmf7mLZ/TbsiZ1/igwI=;
        b=Uo1+TpGmiOhddVRSNRVBqW+3L8wnsU/HgpheGu2NI4UupDMgbLdYtWWOdUGQFTLAMr
         5oF3CU/BxrI6CNJ2TTtHnyPRUQoDMQR/kLNz/h405Byy9+vvQL+53KWo8TrMn+aIK6y4
         lfJ/+kRMBwueI/BlkJbhM0Lws4Hna9hFhysBlokL/wvP0EHVv+DnaVAHW7yaK1ytM4/H
         HAkt+jpFowJjETIW/AIR0eI5UuvHlLYOTSxPqZIQyBaIPYo5a2Ke7qNSo6kZv1hanivR
         Ah3KzwuCq/9dDPRvV/HIVFJbvhB6d/QH/y3BnouN1tUuVNYN4WdIaOXaG3jhnavcbB2c
         Sjbg==
X-Forwarded-Encrypted: i=1; AL+hErH1BnMOx/dR6vPDdf6mHssiJ9P3n/ACYlaM93DuNttMGcSlaFWCRkLcGpae8x2UnwlWyVcvSjG6nXU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uY9280TN2S8L121xuLD6ujHB1WgYaIRjGjG6vjQBrydBJu1sT
	qIjY6H3BJ2M3d3+ZEg7ALJYQMogWHCX9N7AVDUtrU9WrYwGqKf3FGjOH
X-Gm-Gg: AZFdTZfWmkuiUiNWjc8ayJIub+ENPTKoIVgeHT99q3IiJKuZRTXxdM+d8FvBkC122Z8
	XuJzwp7Cbm3/R9H98RukB5QOZ90hL/B65mFkGn4pLI6tmqa8xQ1Dm4uiTklp5GirkyOkwQc1nmS
	VyfumYNt2A1EobwWPu7h8ZyD7LCN72kvhhnTILQ+bjwHRWs+m37Zgw/XRIl1fIXY4ZS2i/2szo2
	w+XWwGnWTOa9mtNjc6qxWVSr1vKGuiO5aBpChmdh9ZvYyBfqH6rw/gvwc1eO6jBJQsjtOoDORb8
	oed1z86ZsyGidvUBC1dk69l4N8Q31Wr86H9BUqp4AwsiZps4Qdt7TBHW/+U51Vd0KAWB7A7LRik
	pzuHSzWtK2XRjZH/um8Oed3xYoleDYm7pDbWEXiL+Ogzs/7w3on9G17z99bFklDwQp8RDA5fU9m
	ac8f2fGnCELiWY8dDfno5nqEp8caq3k91eQz1VlEd3QMD7argXaXRRdexek2216Go08ZsQ9DE2X
	gPZItEdgPH59k2v/3r1HFHnfgetGol0Q42jY32BcXFBeFpUHQaXkDBEbSvUCVSzi5nFBo9XZZNf
	AVCfFmHFyzKXkqh4TOamlFwzhHi3A0JnUpWxL9B7Sm+8qcw3FO2UKVxlbZWEiZlFLodfnjzfRS/
	XWJ3j6DWz+17hEWexeNlm3KRlvO3o/k03dN93ZujmD3pGexlpetc+DNpkY2rVWo5+uMN7h+QZDA
	oBVmsZDQZ4/mdhzOrdutXc3Z9JU554jv7ISMjOH9M1QQxJkDC1QGMLfR8=
X-Received: by 2002:a05:6830:25d5:b0:862:c9e7:2d9e with SMTP id 46e09a7af769-8642a1f356emr2543216a34.2.1796752581896;
        Tue, 08 Dec 2026 09:56:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:07 -0700
Subject: [PATCH 1/7] uapi: serial: define framed transmit message ioctls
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-1-07c7754dbdee@gmail.com>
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

Some serial protocols treat an idle interval as an in-band frame
delimiter. Ordinary writes cannot express an atomic sequence of frames
with delays measured from physical transmitter completion.

Define a versioned UAPI for submitting ordered opaque transmit frames.
Each transfer has a post-TEMT guard and an optional minimum duration from
frame start to its completed boundary. A capability ioctl reports the
supported frame and message limits. SERIAL_MSG_CAP_RS485 indicates that
the driver can preserve the framed contract with standard Linux RS-485
mode enabled.

Use aligned 64-bit fields so native and compat tasks share one layout.
Reserve flag and padding fields for compatible extensions.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 arch/alpha/include/uapi/asm/ioctls.h   |  2 ++
 arch/mips/include/uapi/asm/ioctls.h    |  2 ++
 arch/parisc/include/uapi/asm/ioctls.h  |  2 ++
 arch/powerpc/include/uapi/asm/ioctls.h |  2 ++
 arch/sh/include/uapi/asm/ioctls.h      |  2 ++
 arch/sparc/include/uapi/asm/ioctls.h   |  2 ++
 arch/xtensa/include/uapi/asm/ioctls.h  |  2 ++
 include/uapi/asm-generic/ioctls.h      |  2 ++
 include/uapi/linux/serial.h            | 46 ++++++++++++++++++++++++++++++++++
 9 files changed, 62 insertions(+)

diff --git a/arch/alpha/include/uapi/asm/ioctls.h b/arch/alpha/include/uapi/asm/ioctls.h
index a09d04b49cc6..cb2a003ddff0 100644
--- a/arch/alpha/include/uapi/asm/ioctls.h
+++ b/arch/alpha/include/uapi/asm/ioctls.h
@@ -109,6 +109,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define TIOCSERCONFIG	0x5453
 #define TIOCSERGWILD	0x5454
diff --git a/arch/mips/include/uapi/asm/ioctls.h b/arch/mips/include/uapi/asm/ioctls.h
index 16aa8a766aec..9afdc1872f86 100644
--- a/arch/mips/include/uapi/asm/ioctls.h
+++ b/arch/mips/include/uapi/asm/ioctls.h
@@ -95,6 +95,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 /* I hope the range from 0x5480 on is free ... */
 #define TIOCSCTTY	0x5480		/* become controlling tty */
diff --git a/arch/parisc/include/uapi/asm/ioctls.h b/arch/parisc/include/uapi/asm/ioctls.h
index 74b4027a4e80..7e6ec9049266 100644
--- a/arch/parisc/include/uapi/asm/ioctls.h
+++ b/arch/parisc/include/uapi/asm/ioctls.h
@@ -64,6 +64,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define FIONCLEX	0x5450  /* these numbers need to be adjusted. */
 #define FIOCLEX		0x5451
diff --git a/arch/powerpc/include/uapi/asm/ioctls.h b/arch/powerpc/include/uapi/asm/ioctls.h
index b5211e413829..063d65e17bf9 100644
--- a/arch/powerpc/include/uapi/asm/ioctls.h
+++ b/arch/powerpc/include/uapi/asm/ioctls.h
@@ -104,6 +104,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define TIOCSERCONFIG	0x5453
 #define TIOCSERGWILD	0x5454
diff --git a/arch/sh/include/uapi/asm/ioctls.h b/arch/sh/include/uapi/asm/ioctls.h
index 11866d4f60e1..483d634d739a 100644
--- a/arch/sh/include/uapi/asm/ioctls.h
+++ b/arch/sh/include/uapi/asm/ioctls.h
@@ -97,6 +97,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define TIOCSERCONFIG	_IO('T', 83) /* 0x5453 */
 #define TIOCSERGWILD	_IOR('T', 84,  int) /* 0x5454 */
diff --git a/arch/sparc/include/uapi/asm/ioctls.h b/arch/sparc/include/uapi/asm/ioctls.h
index a8bbdf9877a4..ff84d0091f23 100644
--- a/arch/sparc/include/uapi/asm/ioctls.h
+++ b/arch/sparc/include/uapi/asm/ioctls.h
@@ -29,6 +29,8 @@
 #define TIOCSRS485	_IOWR('T', 0x42, struct serial_rs485)
 #define TIOCGISO7816	_IOR('T', 0x43, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x44, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x45, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x46, struct serial_ioc_message)
 
 /* Note that all the ioctls that are not available in Linux have a
  * double underscore on the front to: a) avoid some programs to
diff --git a/arch/xtensa/include/uapi/asm/ioctls.h b/arch/xtensa/include/uapi/asm/ioctls.h
index 6d4a87296c95..f491ba1907eb 100644
--- a/arch/xtensa/include/uapi/asm/ioctls.h
+++ b/arch/xtensa/include/uapi/asm/ioctls.h
@@ -109,6 +109,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define TIOCSERCONFIG	_IO('T', 83)
 #define TIOCSERGWILD	_IOR('T', 84,  int)
diff --git a/include/uapi/asm-generic/ioctls.h b/include/uapi/asm-generic/ioctls.h
index cdc9f4ca8c27..0e665b5f7ff8 100644
--- a/include/uapi/asm-generic/ioctls.h
+++ b/include/uapi/asm-generic/ioctls.h
@@ -81,6 +81,8 @@
 #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
 #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
 #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
+#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
+#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
 
 #define FIONCLEX	0x5450
 #define FIOCLEX		0x5451
diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
index e6f61538fc28..d80260883d6e 100644
--- a/include/uapi/linux/serial.h
+++ b/include/uapi/linux/serial.h
@@ -187,4 +187,50 @@ struct serial_iso7816 {
 	__u32	reserved[5];
 };
 
+/*
+ * Serial framed transmit message interface.
+ *
+ * A transfer describes one complete, opaque frame.  Drivers advertising this
+ * interface guarantee that the frame can be queued to hardware without an
+ * additional idle gap between its characters.  Timing values are in
+ * nanoseconds.
+ */
+#define SERIAL_MSG_ABI_VERSION	1
+
+/* serial_ioc_message_caps.flags */
+#define SERIAL_MSG_CAP_RS485	_BITUL(0)
+
+struct serial_ioc_transfer {
+	__aligned_u64	tx_buf;
+	__u32		len;
+	__u32		flags;
+	__aligned_u64	guard_ns;
+	__aligned_u64	min_interval_ns;
+	__aligned_u64	reserved[2];
+};
+
+struct serial_ioc_message {
+	__u32		version;
+	__u32		flags;
+	__aligned_u64	transfers;
+	__u32		transfer_count;
+	__u32		completed_transfers;
+	__aligned_u64	completed_bytes;
+	__aligned_u64	initial_guard_ns;
+	__aligned_u64	timeout_ns;
+	__aligned_u64	reserved[4];
+};
+
+struct serial_ioc_message_caps {
+	__u32		version;
+	__u32		flags;
+	__u32		max_transfers;
+	__u32		max_frame_bytes;
+	__aligned_u64	max_message_bytes;
+	__aligned_u64	max_guard_ns;
+	__aligned_u64	max_interval_ns;
+	__aligned_u64	max_timeout_ns;
+	__aligned_u64	reserved[3];
+};
+
 #endif /* _UAPI_LINUX_SERIAL_H */

-- 
2.53.0

