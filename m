Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378715;
	b=TeHHvDpjBZe0PGhiHUO+e7a6sMqC2QBnnl6w46xMtZK+cnHxuOo5nXpYM9XwHL2lhqrd
	 WwgmNYgXEQK6vtYdCfoFhcJedbGgNKThm/qWvvdIBW6Eooh7d4Ekks2uEJ1kXCj7r0Q82
	 BZamCKi3qrKHNkAFI2h5dVhTCcjfpf09r4DKE+jEdd/OgtkjGLiA9iVO88ZFqw5dnAy6o
	 xoFoGXvDlBF+r1Y+9CC4OYB7m/uUUDZjzIFwcsEBix5ruqS+qgsRQECeP5OQKQs+K7vt6
	 mmgnt6hfhCauuSOqOGEqDrjeHkkNyuhNClPklG41Ny02V5CN2O5mXeLBfrOu4q4FCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8mco+dZj85ycMz42Zo2OmzSGyD3qGvzDPB+RJgoAfn0=;
	b=fLxHZ/W96LdxezZWPApuaOLeX2UskZ8cXBZk1GxB3bbgLXm8yVZGUsK9B+A1sg/koy+w
	 DhTP0GfLXcn0z5FqM23aqkk7kQqn+liuf8X6mbs1itM1cHNWZ6attoV0gkw4i+/wInU6F
	 8UsXEr4FvWc/96OIbx8UNR8YZ16+ksU7mSG/9HYobcZ2WyCEVEKXfNbcv07JhfXlHVRAa
	 COITho6YJXMKhhmfTdqRtcSP7hEwTMyDLNS8tfpLr2Vuq2p21e/m+mpM0tmyc4ys3E1A1
	 XPiF6voGSuHVjs9dyOvD0sHKaRr2b4qnAjXt5c+gL0g8FNDLeXRyVAcCssgA615IHmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JX3GG3ht;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A37606A31D
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 23:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JX3GG3ht
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so666287b3a.3
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 15:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797378714; x=1797983514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mco+dZj85ycMz42Zo2OmzSGyD3qGvzDPB+RJgoAfn0=;
        b=JX3GG3htDOSJThNlyAnZKTrpcucX0cbAAQ3SMmd/VwhddW7ppJFx1+gckoUZXY3A2Z
         IUhmw//HKwk4Bngg+Ax6EN08qsIvMPUvf/NrI9ECEuudhROykkqmDr0cTlJ3D5Yg4vkQ
         ZlKRFw/3Lw8SKuW6MuD0BuKXqImjeuHUhdkve5oRp1qEcE6zZxWrhR+KVXdqwi5H9fyv
         x4O43CIa2zCnakUp7v10/s4ifINrJ0U/Q1tPd31NYwJXnlOi15wmWmNrSBz5LTgYVcxw
         UjEmUujI+iqg10uK9/6tOtABTaeeoAwYpViWexDT0y/bGsqy0WA24WQSL5RiVckyxVTu
         qWdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378714; x=1797983514;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mco+dZj85ycMz42Zo2OmzSGyD3qGvzDPB+RJgoAfn0=;
        b=eaTriXNR3rqxmQN1mpcU6B0L9aP3QxDu/kEPP3YEYdXV//Vca32ir/mUFW0Tev+IH+
         +rT5PCXNqiSIUSlTHOXJUbxSFiOLrHEHVyink33wmGrYz4zi6RHVgNV5kSsaAvGGYSIn
         Efqca9cHE92vi5UHcmu4YmDI9tueIL3bVm6b99LlQzipJuiWf3E/SMCdS1rgLwTAlHda
         IiCp1Qqc68GzRaS0N7re/Jk5TAYwxmmuQo6us1i4WISdqHkg1Deyqy779slILoCiFmRT
         NDizV2r9PHmBhnwRgprUrGkD42kXSVv++UkdEwvnFASIcT5tJzJZ0IrYI3QFA8CWA9kl
         7+8g==
X-Forwarded-Encrypted: i=1; AL+hErE/ovzBPeb9f31VO5MX76r85hlSMiA3yV7SjWOGRYAQGToHfajs0hUmIbqSzK5Bm+dtH3S82GmALFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKaVYB3l/McLaYurjyhKlh8SvmfN2GwI27OJae2Gc+RpdP7IhA
	vnfsPymYluhB6iIw622EXxtmMgEimDYiVkGOPp+jHzcuwLK9xmPhZj+JkhTkpnuQBm4=
X-Gm-Gg: AZFdTZdnVhzLU3ydz9RFByj4GN/hPtD9ZMJiij611CmoYYslu+KaIv5EciZrKUhd4+i
	KiaAUVn/UHT+LkvZ8pq7L7IRRufLa0YWhAZOSQnCAQIJyp0n91SV/ICt1g076zJY9txFtribdsj
	i0M8BByjmwbUs/kFOMJ/k5XlmU2I5Rp0b+AFBLGqQgagKxbNag1YDJhcdAe8fLfW+cxzSMU1dIx
	F+sZBU4Vl77vv0oXzw+JULB8qQD1P/R3RoxXEmUo6xVzdhjrrb4DpBnYo9L4XEz7b+N3qyYwRE7
	lbJj2vtZQjiSwcKdPFdMFxAPUR9+OR7bGmIq4BAa7oo0H8SA9FNb/VmmtbC3q0YzofwSdt5m1Ln
	5zoVDNgux+uri2ZtGHf5/+P0CWKxFDYWf1hOCo/fJXDcmK8GjjnuE990vjr3smuGfIocd0zKrdK
	yu3rtGHGTS8eSWzx11gmkVg4muA3yvVGztpvfcrFJ7fWfIOncCag3W7XvoYmSgeFd2FoPR2VynU
	wu52jwss40j/lHv9PgwHktubMz1U7l++bQ4N051nzvDt7f7hURg+BMEORmtwnJOTKjrFgq1swBs
	K93rN3s2/vBTaaRU5A7czCQY8rv+ctkzqhpMNbJ1cW/bcjzoXnjNt3yTWm/AzL5kL3UNbzDMTPG
	CaL+Q452Ms1/+ukuoSov0u80X/EGWYmJlGWw34MP67q+qw95qcPrFFigf6jrGnzdpBxulQw==
X-Received: by 2002:a05:6a00:440d:b0:8dc:bcd5:73a5 with SMTP id d2e1a72fcca58-8f08dd88567mr409379b3a.52.1797378714226;
        Tue, 15 Dec 2026 15:51:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8876654asm3230105b3a.36.2026.12.15.15.51.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:51:53 -0800 (PST)
Message-ID: <cdd51069-8be6-4125-916e-f0d31aba04c6@kernel.dk>
Date: Tue, 15 Dec 2026 16:51:52 -0700
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jens Axboe <axboe@kernel.dk>
Subject: Re: [RFC PATCH 3/3] io_uring/net: allow filtering on BIND address
To: Zixin Wang <w1355457260@gmail.com>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
Content-Language: en-US
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 4:03 AM, Zixin Wang wrote:
> +void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
> +{
> +	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
> +	struct sockaddr_storage *ss = req->async_data;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->bind, ss, bind->addr_len);
> +}

Same AF_UNSPEC problem for bind. On IPv4, inet_bind_sk() accepts
AF_UNSPEC when the address is INADDR_ANY, and it still binds the
port in it:

	if (addr->sin_family != AF_INET) {
		/* Compatibility games : accept AF_UNSPEC (mapped to AF_INET)
		 * only if s_addr is INADDR_ANY.
		 */
		err = -EAFNOSUPPORT;
		if (addr->sin_family != AF_UNSPEC ||
		    addr->sin_addr.s_addr != htonl(INADDR_ANY))
			goto out;
	}

The filter sees family 0 with port 0. A filter that denies port
9002 rejects AF_INET 0.0.0.0:9002, but an AF_UNSPEC bind to the
same address succeeds and getsockname() shows port 9002.

Unlike sendmsg, a bind filter can deny family 0 outright, since
there is no "no address" case. But nothing in the UAPI comment says
so, and a port-only policy fails open. Should AF_UNSPEC be
populated like AF_INET here? At least the header comment should
warn about it.


On the cover letter's question 2: zeroing for "no msg_name" is the
right idea, but per the above it needs to be distinguishable from
an AF_UNSPEC address.

-- 
Jens Axboe
