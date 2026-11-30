Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056746;
	b=PZaYVyZoB14vkt0VpxDLDWfDXyzXxoqCF5TXv0tV9flbf9pXMhs+pJ2auiA29IPAU159
	 /H2A5DO6rTY4cTx5uTioJSgpbwOs88+32rnTDvZv8eQWHnSr6qFmoYuZHGEGLRCapuh5j
	 hHJPvJI2H2Z+bldXJsKPQ6C7y5T/hU2HVr98lTOH6MeakkLqOxjuXJax3ug9m+7tVMAmR
	 DW2wSx1ul0oUCEgSPofodAkR9OHszwmFYemqkWI/PeD3/nKpjKsMxOKsMWfHracfWkhOm
	 CzXISTDE093FjZrXaiC9xgcgG2EUhSrsgMxZovgUBS6RfpOzDQbfrznE3tO1ziawTCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056746;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=i2Fas3ezTqqe/fiwv8PA6ymbQkHakZEGN1ZeEK8ud+s=;
	b=obTAw8o3EzVvPdt953Y6O14JeZyjLSQJNRhtuk1wrWz8DrtUjyV6n1p+W1BMB9fsUoaE
	 qHr2QPsSp6PLeybDD5YzlGOYGzW+fjVfemSwwG5q6MoXSxkIRa9w5CGa67iyXRvWdaFry
	 mb8VkBIG6d7VS2Ys2AQF192Jr0k1bBJi3zpJ1Ps5Js1NTB69Qp6JFG9HcQIVIi3vCb8cb
	 k0OVetLrfqdIV3kpJu8QSHvXbDI21RsHq0ULm1Jf8v3jkZKtwDDHvhgbNwDB5OJK7Z2P1
	 c5APp1qJUXJMNh0pe5F+Dx8x4jl+O3VStRdYCZQtIkZx6eflLLm8fCR/CVF/2N+BFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3mHT2xx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD47A606A31C;
	Mon, 30 Nov 2026 16:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3mHT2xx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E7B1F00923;
	Mon, 30 Nov 2026 16:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056746;
	bh=i2Fas3ezTqqe/fiwv8PA6ymbQkHakZEGN1ZeEK8ud+s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=R3mHT2xxp6FT++NUryF5o88eMePY358dLNyGfWxltUMEp8JD6VkFJ9kZM47b+7DXK
	 Qkhu9gcjwHKpxwDkyuhESOK0ntbRrnTRHh0BYvH3Y9wFDJWLv1pmZXnNJqByqgQMFP
	 d024AawxWFv7M3ryL15coydTOpuOuZRj/NwPzKb7uOCsfvTQaJT4afA5XLJmbTcEVQ
	 FIx9lgk32OXoWmvXuu8TqRhcWPN3N4wk8U5rvsmC7IhZFZLRbJciHl+8MswlNxwYbG
	 S47g/dmk2iO2ZmtDGc306xpZQvKuZt1yUgygYWBXUfwDII8qa1zUPb30pqk8wXykHf
	 SkgmqCvo7D7XQ==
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
Subject: Re: [PATCH 1/2] spi: spidev: Allow userspace to request DTR
 transfers
From: Mark Brown <broonie@kernel.org>
To: Cheng Ming Lin <linchengming884@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org, 
 linux-api@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>, 
 alvinzhou@mxic.com.tw
In-Reply-To: <20261130054931.2441438-2-chengminglin@mxic.com.tw>
References: <20261130054931.2441438-1-chengminglin@mxic.com.tw>
 <20261130054931.2441438-2-chengminglin@mxic.com.tw>
Date: Mon, 30 Nov 2026 16:39:02 +0000
Message-Id: <179605674208.253439.2718923999424060425.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=754; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Q8O+vFZpZaoVcW7xYZzSI7KFeE053jJsNr88GwBdoo0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5ly3LqVM5rBL52myCnYZg0faHj+dILCmcfO11gW3Cp
 SzdppagjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyk6xcjw0Np7odS+y6oT/mt
 el5hv+FvFs7bu21tA97Ns7I26X3aKcLIMPMv228jkz0CzjWHrjkvCdNqnRswVSfPwlFjcWZPvk0
 uFwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The SPI core supports Double Transfer Rate transfers through
> spi_transfer.dtr_mode, which __spi_validate() checks against
> spi_controller.dtr_caps, and the spi-mem fallback to the regular SPI
> API already makes use of it. However, there is no way for userspace to
> request such a transfer through spidev: struct spi_ioc_transfer only
> carries the bus width in tx_nbits and rx_nbits.

> @@ -80,7 +84,7 @@ struct spi_ioc_transfer {
>  	__u8		tx_nbits;
>  	__u8		rx_nbits;
>  	__u8		word_delay_usecs;
> -	__u8		pad;
> +	__u8		flags;

To avoid build breaks for something that initialises pad explicitly
rather than memset()ing the struct this probably ought to be an
anonymous union with pad.

-- 
Mark Brown <broonie@kernel.org>
