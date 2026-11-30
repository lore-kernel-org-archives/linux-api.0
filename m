Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017801;
	b=cveBeOECamgxk8J/DpVQds5bK8SAM/l0daiLTEQvIxgOID05eGrMlitM9yR55Pt/DnC3
	 j22lp+/2bFfO2xsZi70K9JqmmJ3vK5JeaSjPO7Q+0Ny5/KeIJpLpJ4iUXmqqCGGfz9Dqz
	 Xn/eQFWdFPUaRhwj4gzQqrjDd6cFXN80DiWuWGeHCyZwix7eqcKH3gfwpIpbd/SUKbXXO
	 pkGKqRelsxsI691FbvUOwti39U0/nOjZpL2Gdo7nTjlest5ZbNaCedkPeD53bCuu8EhiB
	 CDJTrDYBR9rjR4DSrgCPWuAdPogU7obdIr4ZSrJy3sTHWZw2n569ZuoQp3+aS8goUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1rl/8rx4EkKhaMcqmtxmTMKcWabYrV7pHyovnVkx5JQ=;
	b=WOhIBozxlgU24sEW2ZBjusgcLW02Xz+7Kaf67VEgxqGHmu3bdxzpJlgkkkaivD2UmsWG
	 5AFKJHOM0xVAmRzsP+26iCSUBdeVXM+Oqlg2igQ8ZSzy5pMxw/d7Vv3f9sF+QWQxUEfv1
	 CjAoIULxA/1CGgbIZtgs28JYE5kVjn5V+0YYkwrRqguFB5pqfJL88MALy1ovqgjsHb4CO
	 d9oxV4rIYzOvPa/JNQHNWBNow6m0wnxdGFNxtRftqHJU6VwX0CheDNIL0p4oUOCle9rDx
	 tB1Rm7lXtB76yAkVDkZxfX78CnZkK5JPJ3rqaDh5A7EisANvosusQw0xGP0bux5CXKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOZyV56E;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F13606A31C
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 05:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F13606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOZyV56E
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f01f296937so74011035ad.3
        for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 21:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017801; x=1796622601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rl/8rx4EkKhaMcqmtxmTMKcWabYrV7pHyovnVkx5JQ=;
        b=hOZyV56EY6B1VaC8YOieQQPq7GrPmwRYTJtNCEsHvlQL/vnoY+CICi7M0HkF9ZjisP
         hmLDFyFHJbcU1rRHFzxOoy/oVEm+V+fo9Y/n420g09/p6HXKSKfoJa2OJ5FHfEm1dew2
         /U0qxQoWsb1/JO6h9RBGMZy8Ds9nGYulgEBq6EZVWIgCxcoTn6bMPgMWZj0CSUQ4x8xX
         T8SRHdrxmALYcobKOJs1boFdS23eWO1HKLL4HtPnaZ3q18SyXEa/cdNC4o1UGsKpxf4F
         /2oJ6MDYg+KAZyvWuJ4F6wULGFvCfR3UG84mmNSZ8vTOQj1gTkYDtQxTQc0liTrzEfY1
         RGdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017801; x=1796622601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1rl/8rx4EkKhaMcqmtxmTMKcWabYrV7pHyovnVkx5JQ=;
        b=q8YFeylL9sXVnbyELP2/BWlILTkR296+bsFhr3r/3zNuIZm7Q2AtleN7JWtBv51y9s
         1SZRUoE6N2jvQVxHFW+rzYT00D43NUe+2ha8hk4a+XPuB8g+EqhehemZSUcDALE7C0vZ
         L14ibbmrsbvWUNyfOQCYEizZOHJzQKUNRNtPmT8ue8D7QPfK9bdh0O4Bp9nLUZ2tRtzV
         6+UNUZ7YpSR1XB5tM8JYLH0qTpNkiBj+OOqXvUeN4fLXV4AR3vWvbNJjFPHHbcifWSlz
         iXAKVau0urH2yJ1/do4m+OexEvyH80KVRa8lwazRLqAQj5UN7BGyVdrn3+MZK4KTND1S
         ofyA==
X-Forwarded-Encrypted: i=1; AL+hErFbodhtDq6fRg1nxGOdrVDeU23BrXeAxT66WtW+pRBxI5mGyDZkD2LbnWYDjdhCQQbhwE3nmV50ico=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cDtIRshnh60eFtq7FoskIjgm4ugJqP2ibY29KVYbYpiF+n4wh
	GJPqQbNOZA5givUCmtzxq5xNNqsGqE43z5MuuZTbGV7Y96PiRUteM6oelmuMJA==
X-Gm-Gg: AZFdTZfmWvNDW13V5mukJjoMqdxUzF3+S6RwcdfluyYX60YuZtBH/DUnn2cdGNsaJ0m
	+T004FSYP77QKDZHS4Axn0oTUzVgjfEirQxFAUdmegs1/ftrXmN+jBAH/N8pHUW0jp35LLoJqfh
	ihFytu8HL/O8MryD+KlUPtwUiXnGpGSM97WJjy8bh5kL/zP3hQxfnwC2pBGuuvoecEU3f15WlC0
	KJSwY9stGHGIN2b59YPIACKNg34YEE6DwFPP3tjc14IPNF1Qe3QNkCTpou+9xR6GsqFeerznmST
	BIO4qntyti4ZhQ4MYYUG+HNKZG4HviOaoVNnbVXOZWjmJsCnn4i1FOAIaNw5zkCFR4cepOw1W7Y
	W6w+A7equRlGnudFa0bZbmO1rIO1uYCrD1cqc51u2Plm1bxXqqlFhDJp//7wniOKT8m3W5LJk9J
	F8wsNmhrYnTF/nMtERS6fXYGx2OBz+lc2+l2vG2GDoXi1RNmuBh6wZUB2kPxvJn1KnVV1KDVKmi
	wITHp0C8Z2gSyvIcygVTFtsr4FzWWqojUpocHB82BKDppX6ip/iynKRAT8zLyB5cYN8tqoKNjRa
	3SEv0s6PNzt3wfmCGYvFsJpShXsvsEpi6l4xwAoh3yKLEO7CYQ==
X-Received: by 2002:a17:902:cccc:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f0d9767d6amr166043995ad.14.1796017800508;
        Sun, 29 Nov 2026 21:50:00 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0667679d8sm141564605ad.48.2026.11.29.21.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:50:00 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id 561D94163B7F;
	Mon, 30 Nov 2026 13:49:58 +0800 (CST)
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-api@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	alvinzhou@mxic.com.tw
Subject: [PATCH 1/2] spi: spidev: Allow userspace to request DTR transfers
Date: Mon, 30 Nov 2026 13:49:30 +0800
Message-Id: <20261130054931.2441438-2-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130054931.2441438-1-chengminglin@mxic.com.tw>
References: <20261130054931.2441438-1-chengminglin@mxic.com.tw>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The SPI core supports Double Transfer Rate transfers through
spi_transfer.dtr_mode, which __spi_validate() checks against
spi_controller.dtr_caps, and the spi-mem fallback to the regular SPI
API already makes use of it. However, there is no way for userspace to
request such a transfer through spidev: struct spi_ioc_transfer only
carries the bus width in tx_nbits and rx_nbits.

The size of struct spi_ioc_transfer is encoded in SPI_IOC_MESSAGE(N)
and cannot change, so turn the last padding byte into a flags field and
add SPI_IOC_XFER_DTR to set dtr_mode on the corresponding transfer. The
uapi header already asks userspace to zero-initialize the unused fields
for future updates, and commit 2ed6692e8ce9 ("spi: spidev: Enable
control of inter-word delays") used part of the same padding for
word_delay_usecs.

Reject unknown flags so that more of them can be added later. DTR
transfers on controllers without dtr_caps are still rejected by
__spi_validate().

Signed-off-by: Cheng Ming Lin <chengminglin@mxic.com.tw>
---
 drivers/spi/spidev.c            | 12 +++++++++++-
 include/uapi/linux/spi/spidev.h |  9 ++++++++-
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spidev.c b/drivers/spi/spidev.c
index 15d2aaeb0..276ad9f7f 100644
--- a/drivers/spi/spidev.c
+++ b/drivers/spi/spidev.c
@@ -66,6 +66,9 @@ static_assert(N_SPI_MINORS > 0 && N_SPI_MINORS <= 256);
 				| SPI_RX_CPHA_FLIP | SPI_3WIRE_HIZ \
 				| SPI_MOSI_IDLE_LOW)
 
+/* Flags userspace may set in spi_ioc_transfer.flags */
+#define SPIDEV_XFER_VALID_FLAGS	(SPI_IOC_XFER_DTR)
+
 struct spidev_data {
 	dev_t			devt;
 	struct mutex		spi_lock;
@@ -234,6 +237,11 @@ static int spidev_message(struct spidev_data *spidev,
 		 */
 		unsigned int len_aligned = ALIGN(u_tmp->len, ARCH_DMA_MINALIGN);
 
+		if (u_tmp->flags & ~SPIDEV_XFER_VALID_FLAGS) {
+			status = -EINVAL;
+			goto done;
+		}
+
 		k_tmp->len = u_tmp->len;
 
 		total += k_tmp->len;
@@ -275,6 +283,7 @@ static int spidev_message(struct spidev_data *spidev,
 		k_tmp->cs_change = !!u_tmp->cs_change;
 		k_tmp->tx_nbits = u_tmp->tx_nbits;
 		k_tmp->rx_nbits = u_tmp->rx_nbits;
+		k_tmp->dtr_mode = u_tmp->flags & SPI_IOC_XFER_DTR;
 		k_tmp->bits_per_word = u_tmp->bits_per_word;
 		k_tmp->delay.value = u_tmp->delay_usecs;
 		k_tmp->delay.unit = SPI_DELAY_UNIT_USECS;
@@ -285,11 +294,12 @@ static int spidev_message(struct spidev_data *spidev,
 			k_tmp->speed_hz = spidev->speed_hz;
 #ifdef VERBOSE
 		dev_dbg(&spidev->spi->dev,
-			"  xfer len %u %s%s%s%dbits %u usec %u usec %uHz\n",
+			"  xfer len %u %s%s%s%s%dbits %u usec %u usec %uHz\n",
 			k_tmp->len,
 			k_tmp->rx_buf ? "rx " : "",
 			k_tmp->tx_buf ? "tx " : "",
 			k_tmp->cs_change ? "cs " : "",
+			k_tmp->dtr_mode ? "dtr " : "",
 			k_tmp->bits_per_word ? : spidev->spi->bits_per_word,
 			k_tmp->delay.value,
 			k_tmp->word_delay.value,
diff --git a/include/uapi/linux/spi/spidev.h b/include/uapi/linux/spi/spidev.h
index 0c3da08f2..f43acf6db 100644
--- a/include/uapi/linux/spi/spidev.h
+++ b/include/uapi/linux/spi/spidev.h
@@ -45,6 +45,10 @@
  * @word_delay_usecs: If nonzero, how long to wait between words within one
  *	transfer. This property needs explicit support in the SPI controller,
  *	otherwise it is silently ignored.
+ * @flags: Bitmask of SPI_IOC_XFER_* flags. SPI_IOC_XFER_DTR requests a
+ *	Double Transfer Rate transfer and needs explicit support in the SPI
+ *	controller, otherwise the message is rejected. Unknown flags are
+ *	rejected as well.
  *
  * This structure is mapped directly to the kernel spi_transfer structure;
  * the fields have the same meanings, except of course that the pointers
@@ -80,7 +84,7 @@ struct spi_ioc_transfer {
 	__u8		tx_nbits;
 	__u8		rx_nbits;
 	__u8		word_delay_usecs;
-	__u8		pad;
+	__u8		flags;
 
 	/* If the contents of 'struct spi_ioc_transfer' ever change
 	 * incompatibly, then the ioctl number (currently 0) must change;
@@ -91,6 +95,9 @@ struct spi_ioc_transfer {
 	 */
 };
 
+/* Flags for spi_ioc_transfer.flags */
+#define SPI_IOC_XFER_DTR		_BITUL(0)	/* Double Transfer Rate */
+
 /* not all platforms use <asm-generic/ioctl.h> or _IOC_TYPECHECK() ... */
 #define SPI_MSGSIZE(N) \
 	((((N)*(sizeof (struct spi_ioc_transfer))) < (1 << _IOC_SIZEBITS)) \
-- 
2.25.1

