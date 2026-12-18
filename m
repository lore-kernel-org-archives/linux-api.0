Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602280;
	b=WV9qcwHpo1llVy3rhvt9Zs/LDPWOFsriD3D43egQVNsJuSGXIvygVQj4ltX9H+9GwIoO
	 8bCL0H6gr4sadnioJTXuIJ9LqEIwIxQoiWeazHdJaoFTueNDVFZrfvDLin6XD9wOnjxUC
	 0QNPPyajOUxFhqIirDz9pII4zcRTLZLBBOp/sxS5db6K6rt2l5fPl9NZ3TRT5J1b62QPv
	 U5lOaJStomfwlTo7JPYCmf3/usVkMzufXIznDAfzckft3emDCHX8jLnrvyTKcpMwWEokm
	 U1Sj3Ll6Fkqqya4hEe7ZFuc5nIhJ9E5mP9Geg0vCJBJO30TB8e9+Lzm9wGzGx3+bE+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zgwh9PMZbplr1y2q+FKYZEdX/0zBlNy4uvV+seruUj4=;
	b=FvSkBq3rPMI4vm8eU1J9dOHgpwF5xkQC+0ncNf0fQ0E8CoZ1+lDYY0vZg9FtRV14Vw9y
	 EHYxszHGEWj4Y7KL8NTjtdCyvxx0Zx+J/ueMmp7BJAgQWCnwmcfND7yZosD41nqLEWT8j
	 alVG7kMvHHRtfk2sqvr2HWD9mxSQjyWF01DK3jJnD7kganLMAd6I4nmNFVcxmmfsZZArD
	 05kBY1BQf6NHxtCGiU5268jTGS33cCyoYtAOzQZNK13zUIoLcLHi9YVxVYNekGuA0rheY
	 rtqS381x8eQn+yNmlvPOwkPtBpNpvdUcgo/pT3+9WgN5RUpiw8/hM3ZL5MrLDfhisaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zzvXT8a3;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927A5606A32F
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 13:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zzvXT8a3
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso2661891c88.0
        for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 05:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602279; x=1798207079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zgwh9PMZbplr1y2q+FKYZEdX/0zBlNy4uvV+seruUj4=;
        b=zzvXT8a3m6ISHS9byEcT2fehh2Sq1/csgq6SN5hBJ3bpJXDcWNo4gQkiSbHizNO7sF
         zqdHA0wrKhao3Zw9kfnsFcDfnEn2mF/a1bZNXwZqUhhLQBb/P5laoAxyHL6HkBrjplMK
         ZW9BLef4QehqxRJi+ptvVl8d0OrcDMXT24VzrUB6EVm8Zp4spk5O5PrXkqTJEEeQ4RxW
         hrUeWBBkWtYoqeFqdkdTucEx7do2fKOnKyB7ZDEiBGtM36QJY8u671nh6HpVr3sIyYjb
         50We9LvbZXs+05BiSZzxCkbHNfQEZRFfFHTTFMwtxtmmuinWynmZZD9zJFZgEHf4kJvQ
         Hjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602279; x=1798207079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zgwh9PMZbplr1y2q+FKYZEdX/0zBlNy4uvV+seruUj4=;
        b=Ow143GvGLZLLPOCd07fEU85h3RYNpPCpBzd/AxtAZ2TNf2ovmnC6GtsYMNbdYdF4+t
         Eet6JzFKFjFj9BlTgxB2g1jIZ85HkrrEjf8rgxGN/BN25u3fLzxgfWuuTa4gix5mdg3c
         niGzUubhwmYSEo0XonrTIoegI9/dnFySwnhBNzCZQaxNkYTw18dzqcw6M7ZmfernZZWK
         BLNHelF8SrEhlZ4MA6JZW9azwPMsROSoJETw4yf2zEwE95j3RRbc79BThStkk5AX0/QP
         khJP7OnTKhWPQxY/uUDMQ67wM1pdu+wUVMpVU/uCBdH0LL11gwgVI7X59JUVKWNcQA/F
         6wuw==
X-Forwarded-Encrypted: i=1; AL+hErHbo2bnevFX2Mrj2PCQcq2J1rZNeqN0AA7DW3iLAi2qZDGTlVZM3leu8HUzds6pGUo5nyns+CruwcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8gAlZ7jYxCDchlg5wv+RdfP64roFqDTNEIjrjHpwsoycP2nco
	HyIbJTSxiRWssc3cLBc2GEEHqfamQZwcmbnTsJpIInta4289iuP6Ozyy0RvypPD6onI=
X-Gm-Gg: AZFdTZdUB1ryTifCHmPC2Q2kuDM0XQrDf4zAD8soA1MezsDk46WlinHffwrq85sS3yS
	bFdvmzqoCq/LxLkHRUu65mFBM90indjZc3erCeSo4JaPrDBu0LvXO2jvmmntNkmtlUq7I4GLjKd
	7S6XRCba3TEiPxUK+zPpEBUQ7YLKyU7yZp9+syRArfVxpjQwN42khFYMqiskLxM4UXWYqdq/1Pw
	/s5c59AzRgA9YXQT7z5rt5kZm5qUn7ardqzJU6Exir8peMyJE0xT8jvt7ocT5qXrhasD3rn562k
	Su9Jx7zy8gPJvAolvngCUyxwIXyUhUE7mzopqsX31ddoh68pTYFdO/T1GcrmWa/5/irtoCYbny1
	0VUzUIkM0a5OdKs9VXWOEIcT7vjBkmrxAuKwv829f5HxqpONvccTZSjP4BUeoTKCMj7FkKA0Z3g
	b9ZlR+pgL4hPvI09eLTMfsRY15Iy4i1QLdWmvdYXkwhoJ57poGgMZBxo7FZijmIDlgElzO2NDaZ
	dDzqpLyfQ95dPAMA6zh7GtXbW9vsssI0qqCKT8AmZFqXcA/3VQ1rups0wCBMpjviw3S2mkW2s6Z
	/k/tmZ2r/QONDURiA0Wh+CLUq32aRr/t3nbAnD0vuU4KS3GyAJw9QRJ1hLG9gSn2DN8GBihqLYR
	0BbMEhlIwy9cEEb3L9uvSTSvHJ6cGq2YPZ3Qok/00vrV6uYxXRmW+PN8ubbYYbMK8uAYwAQ==
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1bc0acc866amr5030215c88.12.1797602278588;
        Fri, 18 Dec 2026 05:57:58 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm7674738c88.2.2026.12.18.05.57.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:57:58 -0800 (PST)
Message-ID: <5e3a549e-22af-494f-8779-8cc1508fae89@kernel.dk>
Date: Fri, 18 Dec 2026 06:57:57 -0700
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
To: w1355457260@gmail.com
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com,
 linux-api@vger.kernel.org, brauner@kernel.org, bpf@vger.kernel.org,
 auxcorelabs@gmail.com
References: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
 <20261218-b4-io-uring-sendmsg-bind-v2-1-8846c0e6e83c@gmail.com>
Subject: Re: [RFC PATCH v2 1/2] io_uring/net: add send sockaddr filter context
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-1-8846c0e6e83c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> +static u16 io_sockaddr_bpf_family(struct io_kiocb *req, u16 *sock_type)
> +{
[ ... ]
> +	if (req->flags & REQ_F_FIXED_FILE) {
> +		struct io_rsrc_node *node;
> +
> +		node = io_rsrc_node_lookup(&req->ctx->file_table.data,
> +					   req->cqe.fd);
> +		if (!node)
> +			return 0;
[ ... ]
> +	file = fget(req->cqe.fd);
> +	if (!file)
> +		return 0;

The filter runs from io_submit_sqe(), right after prep. The request's
file is resolved later, by io_assign_file() at issue time. So this
looks up whatever sits at that fd or fixed slot when the SQE is
submitted, and that need not be the socket the send ends up using.

With a link it is fully deterministic:

	SOCKET (AF_INET, SOCK_DGRAM, direct slot 0), IOSQE_IO_LINK
	SENDMSG (fixed slot 0), msg_name = { AF_UNSPEC, 127.0.0.1:9001 }

Both SQEs are prepped and filtered before SOCKET runs. Slot 0 is
empty at that point, so sock_family is 0, and:

> +	} else {
> +		family = sock_family ? sock_family : addr_family;
> +	}
> +
> +	if (!family)
> +		return;

the context stays all zeroes, ADDR_PRESENT clear. That is exactly
what a send on a connected socket looks like. When the SENDMSG is
issued, slot 0 holds a UDP/IPv4 socket and udp_sendmsg() takes
AF_UNSPEC as AF_INET.

I tried this with a filter that allows "ADDR_PRESENT clear, or
AF_INET port 9000" on SEND and SENDMSG, as an unprivileged user:

  1. plain fd, UDPv4 socket open at submit
    SENDMSG AF_INET   127.0.0.1:9001 -> res -13
    SENDMSG AF_UNSPEC 127.0.0.1:9001 -> res -13
  2. SOCKET(direct slot 0) linked to SENDMSG on fixed slot 0
    SENDMSG AF_UNSPEC 127.0.0.1:9001 -> res 1
    datagrams received: port 9001 1
  3. SOCKET linked to SEND on the fd number it will get
    SEND    AF_UNSPEC 127.0.0.1:9001 -> res 1
    datagrams received: port 9001 1

Case 3 is the same thing for a normal fd: SOCKET returns the lowest
free fd, so the linked SEND can name it before it exists and fget()
fails at filter time.

A link isn't needed either. Another thread can dup2() over the fd
between submit and issue, or an earlier request can replace the fixed
slot, e.g. swap an unconnected UDP/IPv6 socket (AF_UNSPEC means "no
destination", context left zeroed) for a UDP/IPv4 one. I did not try
those two.

I don't see how this can be fixed while the filter runs before the
file is assigned. It cannot know the socket, so "effective family"
is a guess.

> +		case AF_UNSPEC:
> +			/*
> +			 * UDPv6 treats AF_UNSPEC as no destination (uses the
> +			 * connected peer), while rawv6 uses the sockaddr.
> +			 */
> +			if (sock_type != SOCK_RAW)
> +				return;
> +			family = AF_INET6;
> +			break;

This isn't true for every AF_INET6 SOCK_DGRAM socket, even when the
right socket is looked up. l2tp_ip6_sendmsg() does:

	if (lsa->l2tp_family && lsa->l2tp_family != AF_INET6)
		return -EAFNOSUPPORT;

	daddr = &lsa->l2tp_addr;

so AF_UNSPEC there sends to the address in the sockaddr, and
socket(AF_INET6, SOCK_DGRAM, IPPROTO_L2TP) needs no privilege. Same
filter as above, plain fd, socket open at submit time:

  5. plain fd, L2TP/IPv6 socket (SOCK_DGRAM) open at submit
    SENDMSG AF_INET6  ::1 -> res -13
    SENDMSG AF_UNSPEC ::1 -> res 1
    L2TP packets received on ::1: 1

This is the general problem with the approach. io_uring now carries
a copy of each protocol's sockaddr parsing rules, keyed on sk_family
and sk_type, and the filter fails open whenever that copy is
incomplete or a protocol changes.

I think the context should describe the request and nothing else:
family as supplied in the sockaddr, ADDR_PRESENT, addr_len, and
port/address for AF_INET and AF_INET6 when the length covers them.
No socket lookup. ADDR_PRESENT, which v2 adds, is what was missing
in v1. With it an allow-list filter is safe, since "AF_UNSPEC with
an address" is distinct from "no address" and gets denied like any
other family the filter doesn't know. The UAPI comment has to say
that AF_UNSPEC with ADDR_PRESENT set may still carry a destination.
That also drops the fget() per send and about 90 lines. With the
populate helper reduced to that, all of the cases above are denied
with the same send filter.

> + * flags is a bitmask of IO_URING_BPF_SOCKADDR_F_* values. If
> + * IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT is set, the request carried an
> + * address and addr_len is its length (clamped to 255). If it is not set,
> + * no destination/local address was provided (e.g. SENDMSG without
> + * msg_name) and family, port and address are zero.

With addr_len == 1 the code leaves ADDR_PRESENT clear but sets
family (from the socket) and addr_len. ADDR_PRESENT should be set
whenever addr_len > 0.


-- 
Jens Axboe

