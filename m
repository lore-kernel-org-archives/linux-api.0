Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300202;
	b=3jEijdMs6af7fAsxTQpT8KEubZ6uPrgckTdkrpxXex3MmUjkHyFgVdbQAOE7t9pXMgwF
	 YRFYPacUrHRmx5LrgkcVLyrM4DjvZsQBg6QQ0opbX7cUPAX5k6Gyv3bnUxfOCm2PMjzov
	 vPUXdczeP8E5pXABEsJQALi28wL/76CHKVE+azrGmN0xkaXU10OUX565to2KVsLbq5VlO
	 oh7UpvlODWSKvw2K2vPX2fzARmSecmWMaV7QBwSStg7oSi6pwTkQpc9rPAqdOlvftuCdU
	 FE6S/d1yLh2Pf6i6yqg0u+cermtg0Bp10CV2bKIyiqKmL/V8W87+5cjK15HG+4TxZKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300202;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ca0YUYVdJd9VzUQ7YVQNYz1hMWnm4jf7WP4GgedktMw=;
	b=fzlkTjRT3XxOY9gBA4e+eZIi5I44lt/zsub7OV6GNDngL7GbpFPElKxMoo47nvOeAtAl
	 64J7bgmGb9njyIDyddC5xbI4500UdtRUT2dp/hX1R8MmMfGGDMcmeiwO1l86lqYL/gCQl
	 bD+eFq3ssZQpV5pZsK4OlvIQjLMSTKi5O0CGqS9dezj0cDJ2PHF6xhnZtVx/tDgYX6sdB
	 e8Y0Q3sAJaUJq3OX221lnEAGJSFL3HRn/BbQfQX+sqThlKCboOOfgpplOaSD9A55Qv4Fi
	 Uq+Xn+1yzSFqsYko2Jdp9Ci0btChWL0w3RQR6p0iPj9QSpotRNhUpORXLqr/7ltj+qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IogliuIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA42E606A33B;
	Thu,  3 Dec 2026 12:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IogliuIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE291F000C1;
	Thu,  3 Dec 2026 12:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300202;
	bh=ca0YUYVdJd9VzUQ7YVQNYz1hMWnm4jf7WP4GgedktMw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IogliuIs7vB0YpkzqHsfpQu504jlHcms6OBYJAZv1WiuulcUu/+dCWar+mhnh4nzM
	 70YEj0OQxAAGbKGRTZsFcZ6trNoCusMFAGFrDY0H4O/69BKUxoVBn6MD6IIZjfDS04
	 OAH4He2DslCfPGb0voWQySbcl+PZzuYYjrJ2klv1z5FZZ8dpt9UcGF4loKWvQcet01
	 vEs7RIHqIoCY7maalAENjKvGHqfKdfKNawtwuMY10aQo9omBHux/swTjwpTT4al+6l
	 Y7uDSkxQ5BvPaVoUmVEBcgcZcLQOkndbnapvkhtbROG6WAjapvHfyLwj6xlmeQ8k2Z
	 UAKcawS8F5ECw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id DCAFD35AFB52;
	Thu, 03 Dec 2026 12:16:39 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Cheng Ming Lin <linchengming884@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-api@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, alvinzhou@mxic.com.tw
In-Reply-To: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
References: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
Subject: Re: [PATCH v2 0/3] spi: spidev: Allow userspace to request DTR
 transfers
Message-Id: <179623454052.888730.18302796200290425386.b4-ty@b4>
Date: Wed, 02 Dec 2026 18:02:20 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2038; i=broonie@kernel.org;
 h=from:subject:message-id; bh=KCJnU1Dc+WZyjgJTquZolU/atnST/Eeg91YHKkkpabQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFY6e2BWx9vnLOej7LvI8Wro9Eg4Q1f2zn//j+9tzTb
 usYD2yN7ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBETJQYGeaWNP3aylXqFWax
 0eza1P47ImURdTtY+LrabEPUZQODyhn+B5i/NMy671276+zcQ29+iBYcEL8UFLm2a8une1XPv32
 7xwUA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 14:51:59 +0800, Cheng Ming Lin wrote:
> spi: spidev: Allow userspace to request DTR transfers
> 
> The SPI core can perform Double Transfer Rate transfers through
> spi_transfer.dtr_mode on controllers advertising dtr_caps, but there
> is currently no way for userspace to request them through spidev.
> 
> The first patch reuses the last padding byte of struct spi_ioc_transfer
> as a flags field, in an anonymous union with pad, and adds
> SPI_IOC_XFER_DTR. As SPI_IOC_MESSAGE never checked that byte, flags are
> only honoured by a new SPI_IOC_MESSAGE_FLAGS ioctl (number 6), which
> older kernels reject with -ENOTTY instead of silently performing a
> regular transfer. SPI_IOC_MESSAGE is unchanged. The struct size and
> layout are unchanged as well.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/3] spi: spidev: Allow userspace to request DTR transfers
      https://git.kernel.org/broonie/spi/c/b3098e451510
[2/3] spi: spidev_test: Add an option to request DTR transfers
      https://git.kernel.org/broonie/spi/c/4969a4eb1aa9
[3/3] spi: spidev: Document SPI_IOC_MESSAGE_FLAGS
      https://git.kernel.org/broonie/spi/c/d36981a5d18c

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

