Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602290;
	b=xr4iR397lv13ANGkD8rXuOALsrmDst3cQpkYk4XlNVRXB729bINiBNIohAZYTD2lJfn9
	 j5U8ptZGn0jIlTJl1ua55vi3IkjH0ofMarLWEBdkzJuZoEATbLDjkZsh7bGzNn/pMh/XX
	 pEXiQmOt/sRj0qTa0FRgEHhu1vkOuzCMvj11YLqf60y7qtjtZ63sWo4wQhawCSGlxpaCC
	 9fHAA6fe8689qYouzQyz9zIBmWaM34NDk8TMuhPa2cOd+AuKYvD3TITkULwyjzEZ44yMJ
	 xRxXcXf4gRXO47e5wVaOdrV1O96VN3XdcCXlFpyzQVJgFMiNt2+MZltrY55fMdRk7kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KVX/2vzB+cYj3UkvMgLfdtPC3Vb/VmE3259VyoZZsoY=;
	b=NmJ3JychpyQPChklmhBGTwm2iu0EgHJNvERu2EpYHgMrlcsdEjCC2xp45MiQOgZN/RQs
	 Vohl5lFRjkXq88w93/BzrfDJ6/6pzk4YJAarl7tHz0pKM+0SYu2pRMpadVniI5jh9Uy0f
	 haFpNecsDrUpaOwBDN12tUc65T053Y0UBdc2vQP+ZOxP0JKnaHTmLHxMxhKg1bemJKCic
	 9M20DW8Ixk7pvR9zA4inVYszz4ij/FypfTPAr7OOERLCEnl4zvu7GOGEh+xatdZ+bSv9Y
	 Kz1txq+6M9NgrkJMg5euO03myf732NI2nvfgPnnbp59zk3gyWeHcpMKP1x8g7+1R9ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VsFweNhS;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FC5606A339
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 13:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FC5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VsFweNhS
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso2813676eec.1
        for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 05:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602290; x=1798207090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVX/2vzB+cYj3UkvMgLfdtPC3Vb/VmE3259VyoZZsoY=;
        b=VsFweNhSqfrOGNstAP7nu76TiT2PsiU0LyYmG9jzRtbiXDbDP8JSF355FNwZc1rJIN
         ESziv53nK5N6nvxaZDWceePfHqpHgPe74UJQxLtkQWsQMNd9z3YK2mUckZwsKzetuUNb
         2CaAZHxcWBGFGJ4534d0PdqY0j8IWdtQhKfd6et7O7Km09vNGCwh/lYwNbTGGEwOm1DW
         y1TxB1QSA278M1YLlqD+kwI5ctDq9eJU22RhHk7sI5XpasGR2007n4sx4U6z3R6BKs4G
         ASLQjOQT6J7C4OUQ6zQh7rFXueZqmQyQWgRfqSe5ivlKWI0qq9P5VpvTlcP9mbA0z4PZ
         fDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602290; x=1798207090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVX/2vzB+cYj3UkvMgLfdtPC3Vb/VmE3259VyoZZsoY=;
        b=y/IRYzV9tZ5YZgs+Xk9KoN5mjtm/k16FFx9wxhPd8V8fXPl93zvMwjFZnvw+VwxJbg
         bNxGyLWRtHb5kaBDnqWgN4FKUsmRFg6YSipcyNyhf3PtL1O95/zbAWGKTuUqevwAHErm
         oPBLTXa6f6dbQoKDhYbqxY3NWKOmyy9JaOfT/Hq1dQOxTxFszuJkBsSL0MWxBoTXKj8a
         DffQ0f9f6WgeRIe2GOCCeQYNCWd5CH9dcrkVsCAyn2dsEQb88498IiARdl3Lkxy2GnZD
         bcguG7ecE+OrXIYk5v0KEN4h6JKeTJBDqOTljaXjdr5+z5XgPxscO+oUvU56YjlL5/r2
         GtTA==
X-Forwarded-Encrypted: i=1; AL+hErFgOAwEEkVGMuvTwqjpU4go16eFSkzXZrFPhWdqIPyu5RiHzKqTvjsiazeSkONiyIywr7xlQUiafz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPXo0vv3CJG3dB01Ks59IjZf5BJPOYspJOJYU4/tlPNvR17jMK
	y/9wK2TVN9tffEeoZ2ZG99xbUW92b5jJ1XQd84goZaI48iRmhISKBTVsWx7GAgLOt7S7V1S0Oof
	/4e/WHWM=
X-Gm-Gg: AZFdTZeidBVGmJWUXh2MVD+p0hEsbnNCoOs0ZLBdylRP9sQDKe/EKRL/YhHzuqcxf90
	HVhnBNbvPJKdcEIVuA43NdQKSpRX/JQS4g9BgcgYmS7L5lQ7IX8gzy/UfA29y2xLr39jTCInxXY
	ZfT162huO3NxVledxXK/3/0ToI/uizNLDiLiYfECqy4xHEuMNMurgD25jdYxL8Nbdw6OWPGO5g9
	yMASs9cixwtyGhYwauzetMTD1P0zeWdZK/skJhdppHk+bwiySjIhG9SgNkD526KQjvrET6lTnNq
	7h2qlDY02KX4Wt2tG074+vb05yIc23ywXIcuLvpVXh59lJLr58XpmJ9Bw7hPnzTi8Ubi/cT8iJr
	gvnRtSl+51l/SSomVjOeQn6notZ5Wj0LE3h6JrQ0ohd3jNDYnlBQQ9wLUz4zOUAyzWY5bcAdo7m
	UpIcEdRcZJKuaa3rd60b1QmOs/FrkGgl5yxmygMB6cM4SUb7AUeTgZAwFXfZRpRmTNb2zbMhfTo
	zLAcn2xYSNOOxXmA4VHkO1voip4tKLQRH7Yfm+5KNVmRUfC9SS0C2mssxvIr5hSTmi3Luo5i/qN
	+as21kZdUFa5/BJbe+obm+TazLvM5sc/RRFlkKvlqBSBcyP/rviYckKcH+6J5/kCB3XTTwBGF+j
	IxrSDxEUyMC+Z74+zftjn0M37Q0oPH7J9cJdk0b1cIlqUBXGU+J7xGieEbHlbR37cOTiYdQ==
X-Received: by 2002:a05:693c:8806:20b0:369:5583:bf4c with SMTP id 5a478bee46e88-38a7263a526mr4994515eec.28.1797602289455;
        Fri, 18 Dec 2026 05:58:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm23378905eec.19.2026.12.18.05.58.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:58:09 -0800 (PST)
Message-ID: <6f9827e1-9845-4dc0-9d6d-9b95d516a402@kernel.dk>
Date: Fri, 18 Dec 2026 06:58:08 -0700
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
 <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
Subject: Re: [RFC PATCH v2 2/2] io_uring/net: allow filtering on BIND address
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> +void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
> +{
> +	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
> +	struct sockaddr_storage *ss = req->async_data;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->bind, req, ss, bind->addr_len, true);
> +}

The socket's family is looked up when the SQE is submitted, in
io_sockaddr_bpf_family() from patch 1. The file BIND operates on is
only resolved at issue time, by io_assign_file(). The two need not
be the same socket, and there may be no socket yet at submit time:

	SOCKET (AF_INET, SOCK_STREAM, direct slot 1), IOSQE_IO_LINK
	BIND (fixed slot 1), addr = { AF_UNSPEC, 0.0.0.0:9002 }

Both SQEs are filtered before SOCKET runs. Slot 1 is empty then, so
sock_family is 0, the is_bind branch falls back to the sockaddr's
family, which is also 0, and the context is left all zeroes. At
issue time __inet_bind() accepts AF_UNSPEC with INADDR_ANY and binds
the port. With a BIND filter that denies port 9002:

  4. BIND, TCPv4 socket
    plain fd:  BIND AF_UNSPEC 0.0.0.0:9002 -> res -13
    SOCKET(direct) linked to BIND AF_UNSPEC 0.0.0.0:9002 -> res 0,
    bound port 9002

So the commit message's claim that the port is exposed "even when
the user supplies AF_UNSPEC" only holds if the fd already refers to
the final socket when the SQE is submitted. A BIND filter can defend
itself by denying requests without ADDR_PRESENT, as BIND always has
an address, but the UAPI comment promises the effective family and
nothing tells the filter author to do that.

As for the send opcodes, I'd drop the socket lookup and report the
sockaddr as the application supplied it, with ADDR_PRESENT and
addr_len. Then document that AF_UNSPEC (or any family the filter
doesn't expect) must be denied rather than read as "port 0". The
filter cannot know the socket before the file is assigned.


-- 
Jens Axboe

