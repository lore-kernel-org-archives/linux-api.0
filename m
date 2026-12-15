Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378706;
	b=P9CaAVgQalIIt4TFWYsh4NzldLvgo5xFBfUUhNxyxqb3bFQBhdmLqRD7gQUBLizCFFYH
	 Uo7QCyChu7PtAGgzRpwkhOmbjVjUoVqU/+beHAt/w/npLE/Zuqlh1cHSkVF6xDKvQPJ0k
	 4u5SMXptJbWxcK7d2uMOAMbv/xBe7AR9GcRJnReLINzTMaaQFjAq1FtrWHfNBEOMJxvez
	 HQrLP2F1UknTWJFM9UzdMvskPm1KSCZjgXxoH4vzvA9RhdoEJS4mAW4dVzHkPzIWR/og+
	 welBYZPlCvW45+Fm4byopsSYqWbJexPic3K+f5MLm3xEtd3KxYa64eExG2S+ErhCBDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A0+5rAQUdBgeY31xrvqVlNMZeFb8ED7m+FYL9vCIchs=;
	b=iQ+YHcivMgUoMgjNFxOob2QwEdjg1zZNnNnChNc+emwqNBnAB2bNqwg9r9SdpuaJ4TCj
	 3ddais1GSJm0ZX2HfoTIvZTtIJBXODySpjQPrszvNeuS3vmFmoajjSbsdvL91+j6/5n9J
	 O+a6HxmGek/GbHQrjaXAXJaOl0RjIwVd1iDxyM6M+9rE4Ns+kD0DZnJE9IyDvRMsfY796
	 YIFSjsKXaJCIVA/IuMxfioqK/wYPliHJ7Xhn1U00N2hbfs7G/n5INEHAAcOZ3JjVheVBp
	 lUbtnuVhDP5cBY1sC2yRnWXdQTnq0QVoWCQNhvTVnpnWFgpYJnqP8BmoLwujEud7E2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wZYay8Gt;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027CD606A31D
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 23:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wZYay8Gt
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso659506a91.3
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 15:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797378705; x=1797983505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A0+5rAQUdBgeY31xrvqVlNMZeFb8ED7m+FYL9vCIchs=;
        b=wZYay8GtwAiuooElrlp1UdGPC+mpQ4yn9/UAwDwCzF7hAVgX9WUNk4YXu/2te+fp/G
         gJ73qVcyOU5SlCmoGytqX+U7ayD/1NMLY8PdluNdjs6QseM9v7QlrzPYdq3yAjepcIkC
         HlK0V5U/io2DYeQo5RKKBPng5gRbu0G+rzB7lwl+TcdC3kOlWoIR87RqxOZZUaRTuFj4
         5olJYlyC5ksOdlZYHVkDnRl5qJTXLhVvECI6WwJ3tRU5syE+wxXDmdTb4uLgpfto7Y+T
         HEO0I/IWWgpbnCgiLm2MVUN+WFv8/IczivYMKnM1DOyfW4huI3BJk3c2ictZlmlaX36C
         BXdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378705; x=1797983505;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0+5rAQUdBgeY31xrvqVlNMZeFb8ED7m+FYL9vCIchs=;
        b=rQ9SyfpZ3KZo3FPLRR1QJE4xqDJ65Sut7fE6GuXUenjpWJX+z1Q+dlXeesr21jAlvQ
         Bpyw3ZZlgF/w7en7YzmXnlnChg24VtKKTHLcMxI7qibdJdB7uLNC5fGrBly2pgsZvTF0
         xLLchONDJP90eABxeV52E0NuXWA6xqrwq1ti0UtEkgwv8c+Q/8R9BjXisFrIRR0FPyVA
         Dx86vR5W/OHgFs/5XROAKclY5BPFMk0g+CxBnL8lRSrFjIE5w1IUr9etp/t0B0gDIflD
         o9HdOJsMwWLqjxWkhUNLghxMPMCzkMlkRlPJwPz950H+7GEuM1DbBb3UYKrx8nesjfnr
         p0NQ==
X-Forwarded-Encrypted: i=1; AL+hErE2X3XYrb1idF4T6u49ZE0q9YODcY9PuW/P7N+kuKg9AMXywK1YoCbtMjxsJ6CPvPyfFHt0DwMPEhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4TcR4xX7vGICY7/WiVr4hiv0TQDlYNpaXjU/NyKEoQ1btEFxp
	a/t4tUEXs2vn9a7AohXPfhDg9Z3bnPs5PfyMmyhaIg0SFnxnyV9w84etPaCu9LMPdCw=
X-Gm-Gg: AZFdTZcZUc4UAjEnHBr59gsgsOxeLQFgBmGBGmhFidlYgieiW4ALPNNgQRa6eeyhLk+
	+puLa9q8ZpLrgzghg8Led1cUisvuNrijgnAnPuvj/Odab7E0XhPD2p3tZuue3D2fHq4Q6R8liLy
	/RQejaCskEAIh+OrNrVe4c/j6llfo9Rn9ynxHuIq/XJz69Ppo4ZEeMeF9dLm5nPiYIYHHW/m4hk
	ONQMNvIbaUFvZ9BozS05UrqQGg7kbMBlTvukwfnH514Yb5/rIp+8ChN3LGTb8Q2EzvN+rINF0TW
	t7dvXyVUHGTfOJIL0NO6CuVlor6aTOW7Kb0FLN3gNPhFV1+zjUfjLVCzlebzc//Tm0XkjlAOcLt
	kpm/9ZlZs+jvVTpS9EiwAitVAsgqh8fJ1Wd2eE7dZaBexoc3kfWDF8nV+6FwqME9DmPTQTDejDB
	Ap502q9eZDgo98P9DHkLiTmqlkUhhD9yXw1Nygnsy9KJhbYlGgfl4Dq7Ionenjat6HoDjkL5mwl
	vD6xhFrS+ZXVcZPs+I2/hWuZr+bTR9uBpS/9HPaoXqeFYNy+1FinK4pX+F2t3w2jLT9SUFWAKF6
	0TgVyJaZNDcuMmwX2OBKaD4FQjjclLt5uPrUVGvGTy6uFyDBpYxD3KCJsHdnYPXnMsiTf2GeiIg
	C0MTDmtKzxRjin2vNymD2/RPE24U3pbOk68j2/6Vl9CZYVe9N
X-Received: by 2002:a17:90b:3c0d:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b945e61a39mr858768a91.7.1797378705343;
        Tue, 15 Dec 2026 15:51:45 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm6368985a91.11.2026.12.15.15.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:51:44 -0800 (PST)
Message-ID: <7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk>
Date: Tue, 15 Dec 2026 16:51:43 -0700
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
Subject: Re: [RFC PATCH 2/3] io_uring/net: allow filtering on SENDMSG
 destination
To: Zixin Wang <w1355457260@gmail.com>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 4:03 AM, Zixin Wang wrote:
> +void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
> +{
> +	struct io_async_msghdr *iomsg = req->async_data;
> +
> +	/*
> +	 * No msg_name means the destination is whatever the socket is
> +	 * already connected to, which is not part of this request.
> +	 */
> +	if (!iomsg->msg.msg_name)
> +		return;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->sendmsg, &iomsg->addr,
> +				     iomsg->msg.msg_namelen);
> +}

Can a filter tell "no msg_name" apart from an AF_UNSPEC msg_name?
Both reach the filter as family == 0 with port and addr zero,
because io_populate_sockaddr_bpf_ctx() stores only the family for
anything that isn't AF_INET or AF_INET6.

IPv4 does not treat AF_UNSPEC as "no address". udp_sendmsg() takes
it as AF_INET and sends to the address and port in it:

	if (usin->sin_family != AF_INET) {
		if (usin->sin_family != AF_UNSPEC)
			return -EAFNOSUPPORT;
	}
	daddr = usin->sin_addr.s_addr;
	dport = usin->sin_port;

raw_sendmsg() does the same for family 0.

A policy has to allow family 0, or connected sends stop working. A
policy that does allow it can be bypassed with an AF_UNSPEC
msg_name. Reproduced: the filter above rejects AF_INET
127.0.0.1:9001 with -EACCES, but AF_UNSPEC 127.0.0.1:9001 is
allowed and the datagram arrives on port 9001.

Could the context carry an explicit "address present" bit, so the
no-msg_name case is distinct (pad[2] would hold a flags field)?
Another option is to fill in port and v4_addr for AF_UNSPEC when the
length covers a sockaddr_in. The explicit bit seems cleaner, since
the filter doesn't know the socket's family.

> SENDMSG and SENDMSG_ZC can pass a destination address in msg_name, which
> means a filter that only constrains CONNECT destinations can be bypassed
> by sending through an unconnected socket.

IORING_OP_SEND and IORING_OP_SEND_ZC can also carry a destination,
in sqe->addr2/addr_len. io_send_setup() copies it into kmsg->addr
and sets msg_name, and the patch doesn't populate a context for
either opcode. The filter for those opcodes still sees nothing. The
policy above therefore cannot be expressed for SEND short of
denying SEND outright. Reproduced: a sendto-style SEND to
127.0.0.1:9001 is delivered.

Should SEND and SEND_ZC get the same populate hook? One thing to
handle there: the plain SEND path, io_send_is_plain(), has no
req->async_data, so the hook must check for that before it looks
at msg_name. That path is only taken when addr2 is zero, so "no
async data" just means "no address".

-- 
Jens Axboe

