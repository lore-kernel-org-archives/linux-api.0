Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996552;
	b=A3NXYhDSFQDGP4erjHcMNq2B6afPUOC1TtnqT+6UjBQxCQQVbHeWvIcwYHF3EaPCtvXg
	 Dm9IlmbQGykYtJMSWU4Yb3lMTlb8VLkxXgkiTsEcASvR16QhwgwuklUi+zAbcIdFMB4PV
	 +qn37+0TfrcKkgRIM92/9cJ+iKkf9gmE82/Tottjm59sosQ7fTrbxrspc1312Q9eXdnIn
	 QuQuvvI5GvZD47qbCYpzBwKIeNTCI0qg2Egq/tqfapcWq9Pz4G3vSHuqdTHU76vReH0la
	 W4YtAkho7drodmbKy5D/JeYJE9LejDXTGmR5UIYsOpUe+DovNP+z5l48TPJWi56ChFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=L3cdUXq/XUIrcVj6XR4CcwZ/1xFVzKzQudlV5c60dMo=;
	b=e2pRuEe/PKXqcV6kJpz/7+H68jKKO1j2eyI6XAyCj7qNdmVgEUM7TjgHm/v0dI9nuPJT
	 C0wL9v1NwwKzX8HdH8XE7uR/4NrwS81RMZ1TwXfDHN1XkSJPx0mJH1Id8UXNwdLZdaw9O
	 LL481BV4R+NgPgqnNzgl7jB6PFJ0wqAf0C+lBJ+eZC8nDQDxcVDBMAT/zqS9B3sGoXXU7
	 uOoFtOVp69tA5vHDWhvy26EfyZc03xBP8F/Q2ZfKNSp1TVR9tSBDNwTepD8xydrWT2C7F
	 5CNh1JBuFP5FNbJEJFLcRH3Vqt0CJ2NBffuESNs3rZJ3MuUGmAQBkFSY2/7i5HbKahQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SmsBG4uH;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3DD606A333
	for <linux-api@vger.kernel.org>; Wed, 23 Dec 2026 03:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3DD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SmsBG4uH
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3305022eec.0
        for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 19:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797996550; x=1798601350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3cdUXq/XUIrcVj6XR4CcwZ/1xFVzKzQudlV5c60dMo=;
        b=SmsBG4uHKhtrRmfRsKvPH8xGpKoWDN1Sog4FHiUzp525nhm/Ir8ra4IV7uTyonU3Mp
         5/CFavUUJb/FOlL/xx8oACkuBbutJfuF9X0TN0RoA09PBsO2eQgckxJLv6oiHdDypZTe
         IqgeSNrJoOSjVR76FRuKi2ME4umKxzbepExKd/8rJfQPZEGT37SJYjHknSOOnncSmkUk
         gcCvTynu24DW7TbXVcjKouc/ef5vEHaP8F2aoCrDxWyzWDjvddsjJLQDsshiUcAtsAWs
         X1kxDSr41qyv5vifGy6Zh2zvSJNBUv8rWrcfEw+5KEZdx9eYkRCjhBN3k9QcKLz2rEBr
         0/mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996550; x=1798601350;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3cdUXq/XUIrcVj6XR4CcwZ/1xFVzKzQudlV5c60dMo=;
        b=F/u6Q4zyQjW3MGhLpmFnmYDlGziVBO0tQ77xi/PIfGvjsv4rHGmwTIhtrEapzVcLKF
         Dv4tq8eC4c43ia+8FOGEqz7QiYA9O1ThmMElPY1HNNGNo6neUXHB/iBcfjdnNoTs/IHX
         vaHKIwfWjddTFvh0hHGI/QrIdvEy1q/CWL4AueHSCz/CHadvDvTQekBvf50EO9F50hgE
         XCC0ZYA2p5NHc8G9pJCOZtxME/kJnEYhlHu5owHJo0e1ULpTpNQqIx9ti4jC/FWCLsl4
         A6Kf5OJ5lqND9L59/Wi9eWB5C77ANty7QCgZeh+PUHusDu/3GWQ7ROBo6btEEG31yRj0
         S9gw==
X-Forwarded-Encrypted: i=1; AL+hErHBcVvg2WfhqJAwVUj823ouJjEsGvTSYqreG0T1j2t7RBRNBACvmqU4MDesi/M2481Vuk8EiAgPf2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQL2T15bjmSc9XalPdYT2Mw4tCdcEteFmePuZ9hkmHGw74aYDE
	Wi4STNvEzCL9gX0W0hLn1EeWPiVSP+xK7CT14dDeX/7Mpk4oaeVoId2N/DVfPuq0U/8=
X-Gm-Gg: AZFdTZcrpxB4/yFaZ8F1J6Ga0sCCK9t1cmDkTCwmKJ+SQmlYdaEIFxaUbtn+zaVaoB+
	mbaJMnugWMucfZ/KIPwQ3azBxJ6+9PWszWo4HMt2CeabafW69jHnnhjOFBFEkD0adnQur83gWdu
	sLmVu/noCUPOqyINFH9+MXV0j3kXo2GGRVOYgMKl4Ozy/t5FbtimFlaPzRWKxL1Jvyis8D+eE1Z
	v6K2yoWRqXnJtHl8ME4yzEMbMjABKLzdm8Gzw+5jR3Yevx0egbPnWE1FLPwd4ER9Lyc1DZlxl4j
	m03vS/n0jnAcwSarNZqXiPMCAbcDAgD3Xp4oPH5g04Y8932mc2B6mLeLWu9vwqBI+WyypJ2eY3v
	gHAXvsqIZOez6XSrsGGP9djj4BZ3yN11OdDRi585yCIU2hvulvUbRj5MJyjxxJZxEajIU4YRZWb
	d3MdKX4QsSKp4aq4bwfp2EgYSBp4r7GrDQNNWMKioIb0qQzOpDEFA+W1R5PGXSIhthF0dU/QFrj
	jt3jh/maQmEIB/4suHwmUl4JzXK7ZMcwcihoO7j0TE+hbQ8my8yD3uq0B/X4fEtb/g4tuGV3RS0
	MfnOQ37/N3MPS5ObK+8r6d9Ts9XjaGSkFqVK3xJTAZLOZ9hAD0veyvaoAFWLRgJVCR06tm2yoDU
	wz10xaVCcaMDD9EB9XNj9cukG+sMbMKIqqWb8vKVys7aAktO0cYCoeji27gWv/EjR+qypxDTQ8m
	BrZdsrVZpj3xIcREnVrA==
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr3772960eec.31.1797996549679;
        Tue, 22 Dec 2026 19:29:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm37393507eec.28.2026.12.22.19.29.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:29:09 -0800 (PST)
Message-ID: <47bba591-07f4-439d-a049-5e670f144b10@kernel.dk>
Date: Tue, 22 Dec 2026 20:29:08 -0700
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
References: <179776880693.62062.447167484027149051@gmail.com>
Subject: Re: [RFC PATCH v3 0/2] io_uring/net: expose sockaddr filter context
 for send and BIND
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <179776880693.62062.447167484027149051@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 04:13:26 -0800, Zixin Wang <w1355457260@gmail.com> wrote:
> Hi everyone,
>
> Thanks to Jens for the feedback on v2.
>
> This is v3 of the RFC. The cBPF admission filters expose a sockaddr
> context for CONNECT, open_how for OPENAT/OPENAT2, and socket creation
> fields for SOCKET. The send opcodes and BIND can carry a sockaddr that
> filters cannot see.
>
> v1 exposed the SENDMSG/SENDMSG_ZC destination and BIND local address by
> reusing the CONNECT layout. Review identified that omitted msg_name and
> an explicit AF_UNSPEC sockaddr both produced an all-zero context, that
> some protocols interpret the sockaddr family differently, and that SEND
> and SEND_ZC also carry a destination via sqe->addr2/addr_len.
>
> v2 added an extended sockaddr context with ADDR_PRESENT, but also looked
> up the socket family to derive an effective family. That lookup ran at
> submit time while the request file is assigned later at issue time, so
> linked SQEs or fd replacement could make the filter and the operation
> see different sockets. Protocol-specific family guesses could also fail
> open, for example IPv6 UDP vs L2TPv6 AF_UNSPEC or dual-stack SCTP BIND.
>
> v3 drops the socket lookup entirely. The context describes only what
> the request supplied:
>
> - family is the sockaddr family supplied by the user (zero-extended),
>   not an inferred socket or protocol family;
> - flags carries IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT and is set whenever
>   addr_len > 0, including addr_len == 1;
> - addr_len records the length of the sockaddr copy used by the request,
>   at most 128 bytes;
> - port and address are populated only for AF_INET (when addr_len covers
>   sockaddr_in) and AF_INET6 (when addr_len covers the 24 bytes through
>   sin6_addr), and are zero otherwise.
>
> This keeps an explicit AF_UNSPEC destination distinct from an omitted
> one. Because AF_UNSPEC can still carry an address that a protocol
> interprets (for example IPv4 bind or L2TPv6 send), filters must reject
> families and layouts they do not understand instead of treating zero
> port/address as a wildcard or connected send. The UAPI comment documents
> this; BIND has no valid address-less form, so filters should reject
> requests with ADDR_PRESENT clear and still reject AF_UNSPEC/unknown
> families when it is set.
>
> The context covers all four send opcodes (SEND, SEND_ZC, SENDMSG,
> SENDMSG_ZC) and BIND. CONNECT and the size/layout of the existing
> io_uring_bpf_ctx fields are unchanged.
>
> Known limitations: non-INET families are family-only; AF_UNIX paths and
> similar data are not exposed (unchanged from CONNECT). Because the
> context describes only the request-supplied sockaddr, filters cannot
> restrict SEND, SEND_ZC, SENDMSG, SENDMSG_ZC or BIND by the target
> socket's actual family, type or protocol; SOCKET opcode filters can
> restrict socket creation fields.
>
> The changes were tested in QEMU with updated local liburing tests
> covering SEND, SEND_ZC, SENDMSG, SENDMSG_ZC and BIND, including
> explicit AF_UNSPEC handling and short/long addr_len boundaries. The
> liburing patches are not included in this series.
>
> AI assistance: an AI coding assistant was used to analyze the v1/v2 RFC
> and the review feedback; the changes were modified and validated
> manually.

This looks better. Since we're in the merge window now, a bit too
late to look seriously at this. But it's in my queue to properly
review and test post that.

-- 
Jens Axboe

