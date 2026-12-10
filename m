Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930930;
	b=SFZfcsxwOyPsOZmVSIrfPPsju/yx5G5oowzdcXPs1oyrOSSR56Xi0qVV1J0NaP5d1KWu
	 lAlqDHxOrztNRO38jywXPO352fXYQhFRQwOT800eBW+lDR5K0scbWPieGsRApNPBZPssU
	 VvP2vNQDwHrp4BejhTkFPK/sSZX07OIvOylNIolTwtlVklKBHn40KCXoTukGqz+APKmLI
	 ZHL/WS2dL50JIdjscPHaCrbR1NYoweZ04oXZFC/vGauXcaXzA+OTREr9+MbUP6YSxCmSz
	 lbXGhKGuiB2oKfUeQ77kA0zqQhwoCgxWYzImRQ8OIlzuGtc7EhaToeqGg7fTmNEIrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=YufVnWf+LdYahpgm141HZDSPEhZTHau55/XGVwoqYt8rMsQD9TlqDwsLv1tPHcZfUgTU
	 mn5iBwgOCV9LpFyhO/VZOH2eM7DOhwR6PqNlQVRKat9R+FQ04jxNFps8ertRYUgvb9938
	 mGAfnpKry1PxqBs9cAVpI+pkfCf7h8N6z8XImmG6YYohnLGpbShO842C87M9+cIFvL+VM
	 PNeMHxmnbAIXR1BmrbrXX6pAOo3pSeBatbz2xZeH9EgZsKz8vAivKaCdSQkz7sd2oEGEM
	 +RkzgW5BHgc5jOszQA0kNN7QLywiA/fNSx/eo9fXgQqZJ8E2jPsbKPV4HfzuIk21RLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907FB60A2629
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907FB60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4b563403c7eso6189fac.1
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=0iAiteD846gpPs7+PAYw4EgXinG/j326YqFD+8h07VSFMP9ZoSqzfJ43Vu3Y2c8sQe
         Hk6s08IhFUKbWxwvfOx3Ir3uK4Iohyr7CcTsC2K827abaZ0607iOfFu1mgpB0mvU1fD/
         wQN3qLGv4vDyfvaYBFflR1rhXbp4RewIBxuZh+YvpA56dxREqAdXrfcncG4RlGn4foKQ
         VB5Ob29frlXs3uePrvA0MeqpPD5EQ0pknB7he5mQynkrg3faiakkI/XxACWyIlr8HG59
         aYtAsGuLRJwetYRMKnCf/eNll/bYal5bsjybAjoD7iIrcLnC7DR+WLUjk7s4FtyeAP6A
         ntBg==
X-Forwarded-Encrypted: i=1; AL+hErFWRT25nXOjfVJaVsVzex0cpWuUkBjeKHBTu4LtHAJ+L6/GVR6GrurQU+gelZdCP8Q0U3HRIIjgKHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z92CegxECVJae7Td/uzkXkFnHf1ywod71NTsZMkkywWhEEz3o3h
	St+XLQXzaIBKY/JrwH1iPzv9T7qzkROFB6ktAfKH1hXIyS0TsFRbFSrW
X-Gm-Gg: AZFdTZd9uvFIqEZZQ7N3dBBILARTEodTKU3mbLPvaQph1UT/LITvFvBtQKUZPf1UgsH
	Kd7Ds/np8m95RxYHydhwTe4NfE8NbS3YoZq0+BJBQEeCFdCnBw0kerGg2FlJQzYdPlfnAHKUwhi
	jHYYE9MLX3XzEAGQhNtP6PxHFzRAPPpaFATuHtv9dkVtUeONjqqm/46hOdvfJ6G/AHGu7Vpyrez
	AZY786ns48ORSiF531wJjfkKW8Npc3fqI5dOw6/lYAcx9+YkUEaERBuWh/xzS9UuoTGCK1x3mUW
	1EIM7Z9Vl1EJKWaYCLHq+N+mnkBwdHXq3Vmz1B8slN7N/fXf1TS7gmFY9TTeBzHfBo+grGhPsjy
	TKBWgUq1yX15ivKTMVsQ13aCWleWIj50Kx2BCJat3RzzE/vtQYSRMcdYAxqHd8ketjy4f9fCIbz
	vQjGUbmSeDfsA3Xj79STh4YRDKIFL+4VUVPH7p3lHcmarmb6eHbD8ceyVpY/IYnna7prZTqoeen
	S8LVU8Y/QR2syTlNAjCCzNq48QHQeIyJoroMLU2jCEsmjRt8dfi8gtzswSW517Qxgwz9eKqWRex
	AWCtBcFLwxJHgxNgHUYiqk+lbp5GTDA4UcU8T8R+3fb8EcxhxROGtHeOyp8D+YPFQqHrMOVsGQ6
	/IDEDpRz5BMgPy4/iYkpw/1WFRjbPU7n64vEbvEat2Bxv/owo9Sxh4MJrstuEACAdp+is6alA82
	YQ7OFskameD5P4f3PWpFPwu3LRO2p1HfvyXCfN7mg6TqizTj3JLwvBSoAdT8NDoQ4z36H++88T2
	Gw1eA==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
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

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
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
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

