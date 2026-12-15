Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370476;
	b=IYYJJwnVzt5m2ZiU8QLLl85XYJq175TJRI2DnEFLcsFULFd26UkZLp2GBHbfHFifRuLy
	 KONxcJFY24ifBLAH7/cpb6vu8na6z2Aa8g7JwwFa5DSejDveP+4ZLv1iJB90C0t8xJDmO
	 055DEYCv68AOuH6JNfMW8k/fPSx7w/ORp0cUvn4jnuDyFHRY0CcGdGzC6efsvAFHg/pZZ
	 7IfH/5NwENXbZY/pkEUE5J1shCcrIMe6NmWZOi+Y5Vtgn5EefZfyHF/kODC1wgcL1JaFF
	 ZpMBQ85VpqbsGX4kMbnIavB3+QCFaH4Vh+0pXbc2Oh1U7vs+6BMQfuzutyh3/t8xadA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PmrDuucF6e3oCv6UVs39ZTaODaKMp60oXG9ZQy81Gd0=;
	b=pUGt19lWfC1fZwQKkWw5qKazDmi8qEUglU/8NmX7t3VXIqFMLOIW6D1Febb1aaj2n2v3
	 MwKTseCS7LEJX2S0Tu9O3qJuWYQ5Mv5Svv1dhtvafXD8ls09gpPpi8ZQ6BAuuhSisCpGJ
	 0z8YyfXgpAeb8gNt1Ui6eHW1RuWGgDmaqKv8grcZmwIhTjabzM0q/h8PNpyTBztNQ8nRm
	 Re7e3+OUdaaho4wqN2Ypq8nJY1pJEZ4W6/nwbHkzIrCCdw4zKbx4Y28XyYYqO/I44/jE4
	 MUNBzNG5FViG3ZXWaAFWvsjvOKPpRYSraSATY83RmrBlgytUbYZKv/PmlCLE1oSFbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kr7B6LSR;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAF2606A31D
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 21:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABAF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kr7B6LSR
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-89d6bd67045so648958b3a.0
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 13:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797370475; x=1797975275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmrDuucF6e3oCv6UVs39ZTaODaKMp60oXG9ZQy81Gd0=;
        b=kr7B6LSR9v4m0T4yA3q6ZPXVg8yDuL/pUUyckXly0DAhBQ3gU9kjkbLkWgEoYluXl2
         B3i3dI3JG0jNTdhgKMhPiaWUmlYt0K4Zo8naK37C++ifdNBMoJcZMvY961+uS/gUWLIK
         5/1Cx7TYWq0iI9Uf2sqz4r6wCrCpb3AonD3sPr6pzMQTdM+CKrmTr4zyB5hhIbfcFJ9E
         J+EBYkbbyzzlKvIHxnH/d3+45KOhgCGb931kijJkIGXDM+DIKx7+q9ujpb9yHhMiUbhe
         1MXPXLNHknxpokYj0Pf8tbF7aUh5IJEh01VKsX7ZynNyWuLHLisBS5vFLt2OdwXH65ND
         GxRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370475; x=1797975275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PmrDuucF6e3oCv6UVs39ZTaODaKMp60oXG9ZQy81Gd0=;
        b=i4oW6351KgWQCoNJDdie/OvyaHD/QmWqxuQ78higYqeJmUzZVu3dRqbOokjMpmXA60
         TgDtiqwPy6lEODS5YZb0Tj1oiniOLt+mW2Hu036mse49hbnjuZSddqk0bAtqZ9S2yzzV
         r5ZeC2MKClLKaRUFbYFmvsCQd0vMIxKLjK/JDWtrC6KOTleXbhwFFKOlCVxfAmIjxW4D
         khDcE4arzv1HE1PnIpsxAmv2OiEk6p1A9d2oL64ZIn7hQoOxooNandLYeeoWFcg3JMoo
         VL2Iy0KWAWfoK05KnTKp1Tn1lfxCWfOanRWi6y5amxM+0i1ZZo2sCz31tgv4ffjn8vkl
         s9Zw==
X-Forwarded-Encrypted: i=1; AL+hErFumctLOA5c5zXXx8vJxFEfigEHyo2VpdluC8qW+QTqXZ1vc4Ccd3+/97w/O+M30mvUleKccvT20y0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFEb8/S1PzFI6aS3Ee+Ew/ykls4VBJ+w1+KNk7lAkXjMo2X54L
	3W1eZE5PRy//tKbx5tzzNnf3HVWp6B3rMvdLWzFwMAhk9UQURtWQdexMszVDB6+5RDo=
X-Gm-Gg: AZFdTZdnNR4SCLCaTdOg1T4+7vQuqTNwxJjPumuJeJW976Fbi3m60uvTEkqaCcb5wLf
	RPeawyWry0nMueOo2yo8Wsnq8QUjOD8q11YTTSpoyMGOgmQnTZblZZveSkMDsWpeq2yHfKNSsEu
	TJnc2UzHM2H3Rvom8Habz+qGJuw0dd67dCzR5+H2nwgxNSOdctC4wvZNJ55YgJlij/oD6lLmq72
	Rz5Gteg1tYe+NuCj4NZSmTZpGxwcO2hGgdDk6DbNAkMfwFWeRKUcGRUjovZsO3o8LyBu+kTO0ZZ
	p05RpAHIsmAgCWOAViKj5o55Nupm+axx1K1dqEBLK0WyEeuueUrEpa64ZqBHcrVdNY6RMC3wvfP
	+jvO9OOEC5JYT6DN7jv0iswDoSuHD9p9EOGgEdxS/nEkRq/EOq+V/JvgLNfo/gVdnyBkhCLXrzl
	BRt88v2LvidrpvmQVal03BP++E/8+HcUIg94TfWA5cGTyLbZ/sTRoU3O94zszUBXJePPm4oaOz3
	jAXFYYCmrGwXwEORhF9zpKpa0JGis41oWpVRgeFqOx4rIechBT+vZJ2Hui3WO6mh91IRHPQFcZe
	+792x87hoyYCkNvHbnXHPs7EyCOsbXxOPZjSh6jwhAw/puztDNsywqXOcE+/8BSMmB0MWLKLS12
	JKwZzWSXNvE/MijwFmDAnleN+6X0gLuMacTPOvnOc3W8+Cnki
X-Received: by 2002:a05:6a00:ac8a:b0:8c6:37f1:16cb with SMTP id d2e1a72fcca58-8f0a3515fc3mr79041b3a.47.1797370474991;
        Tue, 15 Dec 2026 13:34:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm3254896b3a.13.2026.12.15.13.34.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:34:34 -0800 (PST)
Message-ID: <a9f1f15c-adaf-480f-b0ff-a6b90299575d@kernel.dk>
Date: Tue, 15 Dec 2026 14:34:33 -0700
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
Subject: Re: [RFC PATCH 0/3] io_uring/net: expose sockaddr filter context for
 SENDMSG and BIND
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Zixin Wang <w1355457260@gmail.com>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <DNLGH2EYA9G0.WFF2P9M7T8J6@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <DNLGH2EYA9G0.WFF2P9M7T8J6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 9:43 AM, Alexei Starovoitov wrote:
> On Tue, Dec 15, 2026 at 03:03 AM Zixin Wang <w1355457260@gmail.com> wrote:
>> That means a policy that constrains CONNECT destinations can be bypassed
>> by using SENDMSG on an unconnected socket, and BIND cannot be filtered
>> by local address at all. The RFC patches extend the existing filter
>> context to those opcodes.
> 
> I don't think we need this. cgroup-bpf does it today, for both io_uring
> and syscalls:
> 
>   SEC("cgroup/sendmsg4")
>   int sendmsg4(struct bpf_sock_addr *ctx)
>   {
>           return ctx->user_ip4 == allowed_ip;
>   }
> 
> Same for cgroup/bind4 and cgroup/connect4.
> 
> With this series the task can still bypass the filter:
> 
>   request                               filter sees     kernel uses
>   ------------------------------------  --------------  -----------
>   sendmsg(2) to A                       nothing         A
>   SEND or SEND_ZC with A in sqe->addr2  no address      A

You're missing that the io_uring filters are explicitly cbpf so they can
be used in sandboxes, where ebpf is generally not allowed. cgroup-bpf is
more of an admin filter, ours are more like seccomp filters.

-- 
Jens Axboe
