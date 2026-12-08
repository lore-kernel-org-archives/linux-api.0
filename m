Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752582;
	b=vwi5kRspsIoXDCT2MsB5suYScAzbVkXZL1p9ifWQ/fFIN8essxjosvqbeBApT00J1e4n
	 w1atg5/R7Y5NS0Y9GZb3dJRo8avBy4LpfKPNj7Opd5Mr7/UDePzTSfnZOmMz779daC4Pe
	 RyQS3q+xxpCqnGiOhhMk2CpnnYd3Mzs1kj64krl3CqdWtN6ZHMMKvmm/A6Y10a3LclnVC
	 usc9wAi8Ne9gfhYgNWB0OVG50NacMtYf4xjo6XI0C4ZLIvLDjwoNVUKAcnTfvLYuM2DIL
	 ySVseEjH/WCwjOwY5AaNC3bxMRKVIKbEK+NFHrfs6CDePmc2h4SRd90qwHkV1aPxVVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=op41ULwUdfZyAN6AaOnObv269Vn22WO2cR6ZQLUuujs=;
	b=S0cdCzzgJJS5OIZgxhl2U7Qcmux7dR7XJsnG1a5EZpT7CTWqWsjhuGp66cP9nFjS3QZa
	 Uas/EkkT3Qt5E1Kr7Gag/skiveF/pcLQCulZDuk5Ce8gM/BWLEV+lvERydIEv2atPYmlW
	 4uFU0NJ9HqsObW5ZZTWlaZj1D4H/O/nNvqc7z2LsPcHLZy4FMInyXn7q/oh0ANqX0ttvt
	 YAv3wkSmpNmRcAuqI/0z+v98fosmKRbkmuVrndvE9BDFtYxllZdiURUzZAopVisiLgCT5
	 F8JHwCH2usJ3kQEWQ6TzjUF5EJbm46aucAMUFkhjBpBRt1bZYe2Lugj33CnqSQ/stsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQ5A9qyq;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D91C606A330
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 17:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D91C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQ5A9qyq
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862d919fb1cso73356a34.0
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 09:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752581; x=1797357381; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=op41ULwUdfZyAN6AaOnObv269Vn22WO2cR6ZQLUuujs=;
        b=eQ5A9qyqCVXQONg1UtcWKh8dretOgs26Xt+27zmikEQQeTJFq1hTMeUeBrhlSitYeU
         yAWNWOJKMqDAxFlSh85ZsCUqk3gdFw8/N5Qupi+SBsFCbzckNuOOLyMrn2d/40N0dn/S
         FxiVNI5qC1UDGz9+dihZBkLAnSPuM5NTBLeuhdntM+KuDj1gh/K/c43gK0mL/jD4wQd2
         S4xU0IYporjCKdXr1rRB0XCLoLETkBcNUomQaE1379fiJAppMb3oW41og8a4DLCoOwC5
         Wl8nc6HVJBLScp7VXg9tHuE25rn9PjpZl1irsdnD8fBISGHBFaKhuo33ZRoOtOZRqqFP
         9D+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752581; x=1797357381;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=op41ULwUdfZyAN6AaOnObv269Vn22WO2cR6ZQLUuujs=;
        b=XheEqdmOxwW6tazB+I2EsJ5Bl2QFVid0F95TiPFynVaw3+wT8FAjYaaXWKpynCijyw
         ZrkL1JwFbFNG2fgqvZGTEiYA8PNEdTFpqUVo6fw1/4qBi390LNNe1wPpbx/fX3KLNZka
         D+6C2mmE5i4uwHcfN2WRm86sC06j5nNwaF4rrVXbAQkszHjvMrCR3zOwpW0jrHQ6th6R
         mM1ATiPDFD52ruNk+es+lJt5qwNNmtUfxjgpCZ4WmF0ulDbn81di3KM0wg75l2/Rrk0u
         cZXjGEISrUZEDFTynVAbH3HIDUOQoOJoXraRjmxXwqtWCRxs8bLINAzbtWWdqdwOYFlG
         EPew==
X-Forwarded-Encrypted: i=1; AL+hErEPJpE0BmCyPq6rRYyIBnomfEMhpcsy/BJERC9PY7ez6iTnH0Iz7yiBJe7QWOfS79FEcOP6O6qmIeA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oGCA5k4UlqsIOpOO3G1Uhpt65mZ1VKULt7XXfj4eHlYq8USNp
	/ho7egI068sjq3ECWIb0ND5absXCvlUjqtYFuF3Wp864b7QJQwcLQknj
X-Gm-Gg: AZFdTZe1mqiD2ZjNWhvvVz7X5kNuqese3p+4stNcti3ZMlMbl5zWkVL6Rs1hiPdJ3Ih
	wvkK7brcRzkgn6xLi7rGBCOrDVdc4Y9l0w+CknaFaTbRnUx7KL9m1RwZoMjsfdZ5wXtESm3qCNe
	qCD8w7VsFGqnPUfeKfjwr9M5RdG6WrN44gnZuhTKSzL8A8uUo9mSgxGMi0rFXc2g4SMjw1IiVnH
	WpO87Ld1MJQkDRSq+VUoGI286m4PIBZBzWUyxYFOkO3FoBPjP2jAzz5WpFPKn9pmUEGzDBt/tHp
	ooICuWaHZDld8m1HBviF2S3XSXOJo4airegmxLyaWtLUeEr06gTGNF4dKSVqM+uUhJcOA3Xg8a6
	yxoLs9OYR6gpQqccyzLGvnbrK1Wtzb0eEupyQOVU5GTUn8AnUCCpVrL7ILpElnpLtOh7IHfJLmo
	phrSivCh0b87ry5XL4ieN69CjeA7HlpDdTCP8y/XeC+T7yWTWk/uv+tDM1kzx5n23IiEWyM8fmo
	R9hs6qwDJn5U4rRgkwZwABF9kJS4XCME2zq5lj31di2CRYIWzzSRiAjHD72c+SaGjJFI9noByFN
	Wvx0ci6eup/3J8emF9MvQTquKp2co6jwvFneRF8BXpm8JEquJQ66LiUp41wHAAa3X7JvrqTOZqb
	M7V5nSEY7BEOwi++RVEJH4hlysREx5VkSuA6D0q5VF3u2ghAgSzk5/9tu71XADxpM3Tro7rhYdV
	hZGlT8wZk/fKnf499BZ/hsMQEtV1qyUtR8wVwLC89Sj2UFhMuI5PN3z3ktsblXB9TpLrW/GW/n+
	mT8
X-Received: by 2002:a05:6830:4ac3:b0:829:9992:20f0 with SMTP id 46e09a7af769-8643c4abffcmr49474a34.28.1796752581079;
        Tue, 08 Dec 2026 09:56:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 0/7] serial: add atomic framed transmit with 8250 DMA and
 io_uring
Date: Tue, 08 Dec 2026 10:56:06 -0700
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqFMAxA0a1Ixi9gI2hxK/IGtUaN+KOtIoh7t
 +rwDO49wbMT9lAmJzjexcsyR6hfArY3c8coTTRQSnmqSaHf6kkCPpkZsXVm4gbDgbtCzTqriQp
 SNoc4WB23crzz6v851gPb8Bzhum63qugufgAAAA==
X-Change-ID: 20260821-submit-serial-framed-tx-v1-8e83b22721c6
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

Some UART protocols use idle time as an in-band frame delimiter. They need
each frame to remain contiguous on the wire, with each guard interval
beginning only after the transmitter becomes physically empty.

Existing interfaces cannot express that operation. write() boundaries are
lost below the TTY layer, tcdrain() does not reserve the port through the
following delay, and N_HDLC packets may still be split into partial driver
writes and scheduler-dependent FIFO refills. A 2008 discussion considered
a global inter-character delay instead [0].

This series adds a transmit-only interface for an ordered array of opaque
frames. TIOCGSERMSGCAPS reports port limits, and TIOCSERWRITEMSG submits a
message either as an ioctl or as the cmd_op of an IORING_OP_URING_CMD.
Each frame has a post-TEMT guard and an optional minimum start-to-boundary
interval.

Serial core copies and validates the fixed header before queueing. Once
the request reaches the head of the TTY writer queue, it copies and
validates every descriptor and payload before taking ownership of the
UART. It serializes against ordinary writers and termios changes, drains
existing output to TEMT, and defers normal output and priority
characters. Progress is reported only at safe frame boundaries. If
physical completion cannot be established, output remains blocked until
the port is closed and reopened.

The io_uring command applies TOSTOP job control on its nonblocking issue,
then runs the ioctl path from an io-wq worker. Cancellation and ring
teardown interrupt the worker as a signal would: the message stops before
its next frame and reports its progress, and a frame which has started
always reaches its boundary first.

Drivers opt in with a write_frame() operation that commits one complete
frame without a scheduler-dependent refill. Optional callbacks bracket
standard Linux RS-485 direction handling.

The 8250 implementation provides a FIFO-sized PIO path and a DMA path. DMA
uses a dedicated coherent buffer and one descriptor for the complete frame;
its completion callback cannot consume or restart ordinary TTY output. The
runtime frame limit grows to the smaller of UART_XMIT_SIZE and the DMA
segment limit. Ordinary TX DMA drains before framed ownership and resumes
afterward, while RX DMA remains active. Standard DesignWare ports opt in
when their FIFO and THRE/TEMT behavior are known.

The initial interface requires N_TTY and rejects console use, ISO 7816,
software flow control, RTS/CTS flow control, and RS-485 address-bit mode.
Standard Linux RS-485 is available only when the driver advertises
support. For Modbus RTU, userspace supplies one complete ADU, including
its CRC, as a frame and requests at least t3.5 as the guard; receive
framing, response timeouts, and retries remain in userspace.

[0] https://lore.kernel.org/linux-serial/200802181336.26328.rgetz@blackfin.uclinux.org/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
James Hilliard (7):
      uapi: serial: define framed transmit message ioctls
      serial: core: add atomic framed transmit execution
      serial: 8250: implement contiguous framed transmit
      serial: 8250_dw: enable framed transmit on standard ports
      serial: 8250: transmit complete frames with DMA
      tty: forward io_uring commands to drivers
      serial: core: submit framed messages with io_uring

 arch/alpha/include/uapi/asm/ioctls.h   |   2 +
 arch/mips/include/uapi/asm/ioctls.h    |   2 +
 arch/parisc/include/uapi/asm/ioctls.h  |   2 +
 arch/powerpc/include/uapi/asm/ioctls.h |   2 +
 arch/sh/include/uapi/asm/ioctls.h      |   2 +
 arch/sparc/include/uapi/asm/ioctls.h   |   2 +
 arch/xtensa/include/uapi/asm/ioctls.h  |   2 +
 drivers/tty/serial/8250/8250.h         |  13 +
 drivers/tty/serial/8250/8250_core.c    |   1 +
 drivers/tty/serial/8250/8250_dma.c     |  95 ++++-
 drivers/tty/serial/8250/8250_dw.c      |  11 +
 drivers/tty/serial/8250/8250_port.c    |  98 +++++
 drivers/tty/serial/serial_core.c       | 630 ++++++++++++++++++++++++++++++++-
 drivers/tty/tty.h                      |   3 -
 drivers/tty/tty_io.c                   |  36 ++
 include/linux/serial_core.h            |  46 +++
 include/linux/tty.h                    |   3 +
 include/linux/tty_driver.h             |  13 +
 include/uapi/asm-generic/ioctls.h      |   2 +
 include/uapi/linux/serial.h            |  49 +++
 20 files changed, 1001 insertions(+), 13 deletions(-)
---
base-commit: db526cdf196e184b39089ac5e7418d2bcf2e7868
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20260821-submit-serial-framed-tx-v1-8e83b22721c6

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

