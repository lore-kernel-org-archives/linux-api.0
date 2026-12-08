Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756922;
	b=C17SI/SwFPhdHEfBuDWlHp9fxFYYZrCHMTQ/Q6n+LG3QuNdVR94MJni3yMpPgfTA0qNQ
	 yDfxmK1EvqcqVvlc1WJqgcG4Em4EZ2FdjU+0338Py1Py8GQQLN2mx6Dzq4hR0oKUgQmHC
	 Z+fF49WN0aFs47jjxHKcGWgBG4AlSM8vOVswrVMZmmN+qPMEdnB2io/TM5GtiKJatBeqR
	 aHZFcTsPDtQ8uDZHWEXtN5KbQXyCrYOvpf6Yw+82wjWkj8l3d5+AVOv2fvUwR4tHUKDWT
	 j7ha/IaWotZKGjEmzJ6wEgNQijSRU5nZChbEw1kcBPH+wIrRSt/unTQr3DttE/GAPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756922;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=kvCpp7MDwxz/VL2f29gKd0ZrH3Iu8nSowkPp9ggruB4=;
	b=cy6dOaAg5ru7woZS0yvWMW1qsVb4xGhzGTC0MPok4HbDSgZ4U32sOiFvkZWVQbyHPLWu
	 8ltm2WO6+0qXQ4otg8clwfwXLQArHH073LoCdNFV7tCYHjmoEyGHGHMRXGF9B9aonl2Fj
	 gvpQ3xQsoNjsMXAJqr3yjpOh61xMraOvzb0LQzwfXHWWpu9+aKK7zatFOdAfxYQLUBY+y
	 zJQl7u0hEww4WPR9bi08EZWuwA4cDaD5i5MEB6k+XdWinSawtunSypKomFwsy93pnl1Fd
	 r2tjz9jWKFTUfvpj/PHmeBEjP08ohL+R0/28Y5F1KnCNmu/IWvjAh+TnwOReBVm30Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=fECOY7l7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qymQHL65;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CFF60A2616
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 19:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05CFF60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=fECOY7l7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qymQHL65
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 477921D0007C
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 14:08:41 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 14:08:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796756916;
	 x=1796843316; bh=kvCpp7MDwxz/VL2f29gKd0ZrH3Iu8nSowkPp9ggruB4=; b=
	fECOY7l7uMaWIj4iFn/y+2xMUGw6HJ31f63EI0nNeQnfOoOJ35GgMi9X5ajoBlIz
	+BL9GN22PnHT4iLqeen47aoR8E9FaaYdIsaXG3/ZavZLCnjx50Lji1q2kAB59zFt
	jO8JrCVUxW7XRT5++a5eqIkdmIhz6wnYXQaa7qsvC5llPzqYR0Nzg2kRKqtb1KpJ
	YFEgFHUYu9lnLK6ZZZcCa5DvBEzEu3CoL0WR00IvOTnKNKpEYFhlku/vhpCfLijN
	+OY/8+gsvBEnQa37lW5RUQy6VSLdr1PK/e10sq1p62tmP6e13v0V7En4m6LTn3DF
	QIsRvYTJ7RwsKnDS0Xjv7w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796756916; x=
	1796843316; bh=kvCpp7MDwxz/VL2f29gKd0ZrH3Iu8nSowkPp9ggruB4=; b=q
	ymQHL658jS3bCTiXjbbyW69lU9mnRIgP2OEtY4wWuql/AFGDnZ2uxnzDwIkUGBVQ
	vo/Yf+0pZP/hi1/oSvwhxxBQhPhp8z7Jv8H8tjmYB8DU6ftoy4P3MHmdo7aQK9Z6
	vvQtFCJcLvbu3Rp2hya0AJQYYzb5hweVX9910r+HISVulggaMhNFrdPyRla34xmq
	nFBQOVhbF9RhD+D9eJp+vuC+vFmz0C7CWdPHzof4UbD8azEjXw6ed+MP3s9A/8QU
	7A65L2DUOiqVKDPsqtb24XTE03vnc12W7hhKWW7zbUMJfg31NzkFXGCTAMw51Tnq
	sUSG788Edc7ZWJ9kCgRmQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796756916; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:epn49QAC26jjkNWOLZWKN2Ohx9SS8yagMcyBxh6C1ESCAOa
	XK5bYiKC5O6Ss0qQW9TkCGE7XmPU7oT+5adkb1RhT7i28/duiCFuaP9lWhaG7EQh
	EDKOGUuyVjJql+Qbnw3jfM5pd/Rn/6xahnAcjPQtVTQGdjsF3zXm8L060GWnpqeL
	ROAIji0wpZ4CIp2XBasFgjyXhOdKfEMSQeB4GMCwQdXFw6GTkEsaI1B0ZqDm1cL1
	ZXATGVsR1BUkjDGd349EEj6wXnUTYvsFcqWEP1C1pgWVs9Mo6pwZbZbVeT1kwh3u
	V+0EDn04R2fdLsJ0d3WOsFOl00KeVoNVycTNp8w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:59exMnocIvxv2s1fKFIH+CUxvbj2xDGj3680wYWFgGY=:HLSe2gzLvn3WyIZm3faVWfE24LDyveKAt2kU2A+NlwE=;
X-ME-Sender: <xms:sFUYa4DUxKiAYjfFk0bstQJZ-LgU_aBn1wVB6_CFnDIOCmKqc8WzMw>
    <xme:sFUYa1VOSHSmhdJ3jsnjl-8cKnQD0nPW_xG8MVpDWlGioq2IIk9ckcHyaEKhMNJky
    RsYYY8izp7xzVKpruR3rpjdLnV7dPkQ69lqbZPWihgTNrUIqsu-Nu0O>
X-ME-Proxy-Cause: dmFkZTFpGrqmgUkJoF70JbDys+FgI895qHbOKahB+q3XJaEMvSUzmn6M+4TuW2P1TnygJN
    d1EDkGVcFl4OwTZFTAT8Iw967EJZPIEIJQtg5ZAhQkktSx7YKeDEFc1376pEMr0dWooEJx
    c7blWdotV4hgI65kiBhx6rc9Q8LrNoQWsAgOLClD8TuJlyBO8uHHbv/2aNIAM5mR3ggaE5
    gGXRT25HSYOWilzMoi29TYV91DDjYfKJ3+A4kvvzjioKGyFCQAucdvRs3nYItko2AirqSv
    z8B+6fN451R4mXMEBGrAwhYBbokm2xfHbWrq/cI+STziYujE9mB1D9/Hfw4+8Pb4dIGrVU
    qyuIi3wagtyn0K3EPuHohLbLmPknS+zE+fh5pM0qqUvhG44+mCYxb5U1R0Ao0C7/D/jyG+
    uDVTiAYsZ3r+1S4PfT/Ax7ywj5m8Z0FYvQjCz5jinSn7YKACyXcWM6VGvCZskFV4yT6TRf
    XaRGyQCgkRo6iyy0cqKKlFraMzruyx5IkQpEw2GLTnUHG/HVQwAAMt/pDdX9pCu3yTEBXa
    aHIDzlDly2KpqnSvl6SiLcJxS/Rb2fMz/WMduWw71QMe1KgBp0r0pf77vU+deKiZQGdoew
    Ypj4mBL/9GsY2Uvb3Wnvz7NLXUXSketNC8XZweeV+MUgMV2ehdYhTq+uD5Pw
X-ME-Proxy: <xmx:slUYa1TJwc43vX0DzGFMn-BEPyelTSJotdDcJXPJMd1NBHv6scMXwQ>
    <xmx:slUYa1TQQfov7E3UsP_m68s7mi9edv_nVy8W8SoUG9fkEwlk8dzZnw>
    <xmx:slUYa402iy18xrkEgS344s94CLSv9wNcM7ea1_MMyqzBF_gXb9FiWw>
    <xmx:slUYa_wz7xR25mTVHvbrjeAYEh9MsaoVEg1eDSiV7-yJGYpDH4X5AA>
    <xmx:tFUYazYASxs80KHqZcjb54FgxuDKO4Kb5QsWOnz2cLiZR7eltjQ4lRqW>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3AD8232A009E; Tue,  8 Dec 2026 14:08:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: An1zanAEgf6J
Date: Tue, 08 Dec 2026 20:08:11 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Hilliard" <james.hilliard1@gmail.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
Cc: "Jens Axboe" <axboe@kernel.dk>, linux-kernel@vger.kernel.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org,
 linux-api@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <8792ca35-9d61-4c03-844f-bd9647087ada@app.fastmail.com>
In-Reply-To: 
 <20261208-submit-serial-framed-tx-v1-v1-2-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
 <20261208-submit-serial-framed-tx-v1-v1-2-07c7754dbdee@gmail.com>
Subject: Re: [PATCH 2/7] serial: core: add atomic framed transmit execution
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 8, 2026, at 18:56, James Hilliard wrote:

> +static int uart_framed_copy_header(struct serial_ioc_message __user 
> *user,
> +				   struct serial_ioc_message *header)
> +{
> +	if (copy_from_user(header, user, sizeof(*header)))
> +		return -EFAULT;
> +
> +	if (header->version != SERIAL_MSG_ABI_VERSION || header->flags ||
> +	    memchr_inv(header->reserved, 0, sizeof(header->reserved)))
> +		return -EINVAL;

Please do not add version fields to ioctl ABIs. Just define a new
command if this needs to change in the future.

> +	for (i = 0; i < count; i++) {
> +		const struct serial_ioc_transfer *transfer = &transfers[i];
> +
> +		if (!transfer->tx_buf || !transfer->len || transfer->flags ||
> +		    transfer->guard_ns > UART_MSG_MAX_DELAY_NS ||
> +		    transfer->min_interval_ns > UART_MSG_MAX_DELAY_NS ||
> +		    memchr_inv(transfer->reserved, 0, sizeof(transfer->reserved)))
> +			return -EINVAL;
> +		if (transfer->len > UART_MSG_MAX_BYTES - total)
> +			return -EMSGSIZE;
> +		total += transfer->len;
> +	}
> +
> +	buf = kvmalloc(total, GFP_KERNEL);

Why do you need such larger transfers? Would it be possible to make
UART_MSG_MAX_BYTES a lot smaller and use the cheaper kmalloc() here
in place of kvmalloc()?

       Arnd
