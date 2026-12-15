Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353032;
	b=OVGCyUgeNnFXjh8AQunZcyUYkbjzdImAcA/5hBFpuP2vYup3VnTkBDCFYNHMrCwSnMby
	 ABjaimaZZr/7XlNGMGtkoaiXqa7j8dsBDr6arSqtale5lRN2Op9nmYiltbEzOqEhWG1gd
	 iLyfs8wTNGOuK5gbyvLY7qpSHG1FB4eNLiX/g7A0ZhfQpKt7zFNbNZ2QCWP08BWSqdcWV
	 jrOPuI0BL6jOHYHoNUTUkTqaLZV3JuCnJDD8gYCmirhWLbdB6KAFItKAmWTFk1dGLGWpB
	 z2weBuFndrgUfNB3FZx4NJDkrm6Mxte0PsfUyEmutFdpMtoi775eaYvBXulOKldeIEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=c+9WhKWW1SxwgADpzwsG+wDNlEBxm8hjyg0UJBjDeRI=;
	b=IslKjHpU4Ex0G3PflYxcY/YxAI2QEstEwQUwj5R92l+/IoolkdOSRnjHRfWQBAVoOFHf
	 wEkX7MfVQtZl0M7k1FBmgYaLCK4likfTLLiRzcOsENphQtMwLR2d/FB7K7bJutVK9UO+V
	 Usrhili7x8yolHMNUPz9My1wqy/dsd6hyRnYNRCdbtaY8prmLAkluBUqcWqubbQ1d0/AH
	 tz6PuHCJxiw7Q9mq9T6dMrKAuHswvFZxFn/oGHK5oh6TEBWbRNvJpn6+o/9x2lBGSMaNF
	 WglE1eMSWGkRefyT1bsJgLdNR0w2zu+M2mqPITMqcIpwN1UoSehp5OmsK3le/h+UBDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aBeCuKg/";
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C10606A321
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 16:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C10606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBeCuKg/
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9a13fe9a76bso238115241.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 08:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353031; x=1797957831; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c+9WhKWW1SxwgADpzwsG+wDNlEBxm8hjyg0UJBjDeRI=;
        b=aBeCuKg/1Raye8cNhwQHFw9C5YIeX7XUpKl+GNPyt/PYhzaM8y26jM8WXqNf1a4Nlo
         GWtPS3w/gSQZVNCornWdtZNY/kLLga4EyrqYhlZztOpZtjOgwjObLTf6d+d5QLHKZkBN
         /VEay4qdPzHWGhsdi8Rqus9qcPePz3SvxcGkQOqsKIpIYQmA1+i3oFRGMuKxFfzSmJi9
         RlC91HEPLA50AyaXZk65rfBsrE+6ZFPRNMitb7QovRtaARL2wMsPAczRanvK/gUeWthb
         wdIh63AY90AEVxOpbYQuatOaOJstOX3M92eFWqosnmzxRao9cjaQPOiyEjpkxViXAHTe
         WfQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353031; x=1797957831;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+9WhKWW1SxwgADpzwsG+wDNlEBxm8hjyg0UJBjDeRI=;
        b=t6NE7Lfouk64SvRZIRPf0oFBS51oEg5jWk9BTqAvABzdGdkUr9/0k4YglKqvyRirqD
         TsOoFLQptD5bKV4YpG0YRq/oSVtyctz0hOjVLaTsB3TDDXEs1OZ5FPv9Cv0RiGPAD66/
         YbMZtvf0jaOYL/CxN6eyxqtlqzdkszbCghzhPsz4xxCThN5pfo4KRwrnhGfp2V6xjwx1
         ARSpG66wa6/q1fVb5/qJtemxrnAZUv1cwbG0miSB/ox9vn39cAFc3uB281R2RiZFiL6N
         jjFiVc7SeQ39HxJsD6kNuq4v0IdBQ3B847DbuOAdoTH+CaHN5gfewz31ApZX4QEW5PbK
         uvsg==
X-Forwarded-Encrypted: i=1; AL+hErFxYtvkLOeAUG9qpsbWESn9TnZgo/q8wQwsdLj3hOqClCGFHCHq/O8q288HuV7R1jylBZKIFRtiSmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGxU5VRdgh9f06Ihk9vR9AdLyWgxDciiEJO02qJ93op6uPhCxl
	P1iyDoqRWgQSriNMW28cGCc6m4bRUfTAYWEky3E7AzzRMOgLNeSvidzy
X-Gm-Gg: AZFdTZd/kvHmyzjlT/xIi2lx2u+2OnoJUsDPMcpSwRdbbXK9o9gyNZq3S94drZEH38o
	TWvre7TwKFxXGW0ilxeQxqBTXi5nP/xc1sS8bXpCWM9lRMkjBAjy5RTS1NvuWSLSBExukf0sbmO
	p3DW5E1wNFQ7HJxPQar+KKYJ2rfZ47yGTsCN0c3wYZMzqmfekME0Xceb+59lc652RbMMcWtVMEr
	Kt+J8dnjJaT3XPeMT19hKu5CR5ET84mZ4NBbIIPXQp/Q7FCV53usbhBGYlMFM8CpF7km8i4+f+G
	VOzFetEB09QfFgvsneq76KX73uYLR2KF1jfgcIBpiBfmnfUlJhDO62gBv+bO1Yhh9rlX6FUIvdi
	nGuws3cAmT3DcQ83pTEchd5REF/ms+/QH9l/7qt3cnPw2EftgN0wBmez3VkUvSZPN9EwSA+J8Mg
	AMi2qmJj9Ew9eZcQQs0pPSWc2urjcOwE1uLqApToOS9He+hZ6LyunhHzAxJeCKRPtjXMwFcZFsS
	Rjt9TI5mjomD1RtTtlwS2LZ6B69/Up5aiA5W3UjuXzEPfqKAGDwwvmoeU29ZG1sOhOXC5EYDKtp
	YW4mY69mf7uaY/ltIdvOAmVjeh5x+UCWfjjb+fxaW5P6FLX2V/+QJM1tLzTdPWoiVC/2T2n8G5+
	l1WAlwrnUQZFAVvZ70yZafTbkNqdZc6wYwG+/ETluJRE/HCxzczUJQ8o=
X-Received: by 2002:a05:6102:6c4:b0:7db:2005:4c24 with SMTP id ada2fe7eead31-7dbbf37475cmr1144900137.34.1797353031282;
        Tue, 15 Dec 2026 08:43:51 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f4asm875832137.6.2026.12.15.08.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:43:50 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 08:43:48 -0800
Message-Id: <DNLGH2EYA9G0.WFF2P9M7T8J6@gmail.com>
Cc: "Jens Axboe" <axboe@kernel.dk>, "Pavel Begunkov"
 <asml.silence@gmail.com>, <linux-api@vger.kernel.org>, "Christian Brauner"
 <brauner@kernel.org>, <bpf@vger.kernel.org>, "Shouvik Kar"
 <auxcorelabs@gmail.com>
Subject: Re: [RFC PATCH 0/3] io_uring/net: expose sockaddr filter context
 for SENDMSG and BIND
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Zixin Wang" <w1355457260@gmail.com>, <io-uring@vger.kernel.org>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 03:03 AM Zixin Wang <w1355457260@gmail.com> wrote:
> That means a policy that constrains CONNECT destinations can be bypassed
> by using SENDMSG on an unconnected socket, and BIND cannot be filtered
> by local address at all. The RFC patches extend the existing filter
> context to those opcodes.

I don't think we need this. cgroup-bpf does it today, for both io_uring
and syscalls:

  SEC("cgroup/sendmsg4")
  int sendmsg4(struct bpf_sock_addr *ctx)
  {
          return ctx->user_ip4 == allowed_ip;
  }

Same for cgroup/bind4 and cgroup/connect4.

With this series the task can still bypass the filter:

  request                               filter sees     kernel uses
  ------------------------------------  --------------  -----------
  sendmsg(2) to A                       nothing         A
  SEND or SEND_ZC with A in sqe->addr2  no address      A

> 4. Longer term, is extending per-opcode context the right direction, or
>    would you prefer a different model for opcodes whose arguments cannot
>    be safely or sufficiently exposed (e.g., paths, uring_cmd)?

imo it's not the right direction. Use bpf-lsm.
It has hooks for paths and uring_cmd.
