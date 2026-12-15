Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358130;
	b=Fl9Pb6pyIvPgHnSVEhbx7lIQGPVOnxEVH0GSBh7/6s3ar0hr7KMf9sIcoGlDjvABP+/v
	 wugyhhL4qlEq1xbcD9pPIG3I9HC3EXFs2PWqpNFRHFf6ySEa2DLACWN1gM1+JhZQA9Oy4
	 gdkEti1wh4Syyr8GsKgH5RTLpDKy5BZPYmGAqnGwHy2fkc2DDOAZpmru/2qNZAWdxSRNo
	 pdPAxM6nTVPUonpXyKtnCnesDJUTJS/IK4na7ubbDKY8nEi1pUQddv6xsUfU0vmAQXO9m
	 VB13j6l6fq3vzqS+zFyYFD913GYsiUT0Yb3ARbiYzxda0ZmRdRducYgN01FRtv29zaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4hqvh2RDzVFbw6ebWcmpyU1qlZny1xHp+RJ/tV/R66c=;
	b=uilsniy2L65WK5F3PR0mucwXU2oLdoLhiNqSqac1nGcxc5CN7HTlczCGRL1m+ErNqMEA
	 BsYrvXXW+PUHyheo8sm2jOVpokKsPs/qd6tKycd6SrwSpZzJLlOBrdLeiZLpUIEQ5P2gQ
	 B/Iop+VHqJH/YDPwmOgwWsCbFo4Dfc9TIDdRpbMKyAKyD90Uz+yzU2e8QgXFHrNy4KYC/
	 kr0PTbHJVGS79izx+leQEK2GfX6+tToHl5bNClO9UFmXzj4zWke9ccILDVr0fb+XGzJFN
	 0jhmUraze+fxN7MXNHrhzp4nWpau4qSdQk4+PRQipgh1DgMJsnj4EPXwqPjTYJgreig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="k6JX/y8t";
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093D9606A321
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 18:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093D9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k6JX/y8t
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4b28d7c729fso665669b6e.0
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 10:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797358129; x=1797962929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hqvh2RDzVFbw6ebWcmpyU1qlZny1xHp+RJ/tV/R66c=;
        b=k6JX/y8tDLKDnJa2v8CwuOfvq2P3E0T1P4krou/YetPEDzd8eWC/Yv7FnMyZPYyFHv
         m9UKz18kQKfcyWdoCDk/c8dHGbAGttIArXtPK2sEGf77vJefQkKHqy9lGeTOpziNVuPq
         QqQqAnbDp2IpkFsJQXLPgayELaXORYGZLKOWf4NGPiXFaskSkyi3uGzPduvoUbtouhBf
         GaGKYthALKaTTjBIt4q2BsnBpiVLTLtaunBsjko5nw5xGXsiFNAGlkoc8lODKyJGHz76
         Pb+hX1BvlahwhnbKJQvcOnQTVO8BxwIH5TcPFOUnqRXrNohMmBEC5TwarGaea+l46BfW
         c8Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358129; x=1797962929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hqvh2RDzVFbw6ebWcmpyU1qlZny1xHp+RJ/tV/R66c=;
        b=iNKgMhsVwheHGw1jH0yTbFWzh19/KN/80c01WRZtwPkNny3qunkjNi9RLQsrU5SOOg
         i5PMazcZpBT+/bURlMnEyESC0wOl/Vs10xDk5mBGfAst9ne0jGT7BN5UriXfdRcSgZl7
         2nt4k2RZfwXEkab+1Js/H0HrqMw68fdal93fcQit8ULS8ZcXRAxYEZ5rJmJYbaxvRuu4
         1TErP9mf4yh5vNscWwuVgNvIYlKnLJesuWitkMDuYZH0WnlVOj9BED35/6NPJuM6IXPa
         QxGQA3Sb3B0jj+vjjce3CcBK7u8PtdVs/67DMNEK0432lQBsprR/FVdptVe1Ov3ZEcaC
         iOCw==
X-Forwarded-Encrypted: i=1; AL+hErFWTJdTkE7NCVVdOzF4BJup6iUAMyQcZ5Huio6yYod+Z+NbN1L0YrE2nH4I3XoTeCOiE4PGd/3w4pg=@vger.kernel.org
X-Gm-Message-State: APuU4Z91ohncTQfJcxM174+URpBflpKTQA0AbOd8xxKLfDMmmvLq9sWS
	XG8tVWU4dfN6huuKcziQgpkLTPgOFaVh2S+nIiaIPI496mebonfcYlyuz5KlEikP0wwYVOFiQbd
	q0jIrMJs=
X-Gm-Gg: AZFdTZc/HKcuC6/vyyymFAJUFuOODC5Qq2jMjRPGyvzpo9UHJXMloH8sON9bxga7eyE
	a3qucJ5prbe04hOoBlPkaUji4zGf2Psdxw0VAF3TbtG1nTdJ53tnWlgn3gLwivrbH9n5vqU1Ufd
	Q/m16wq1Q99XqX7oNqZlW+M9AUM6KrgZV6naOLDbo8wDxJnbtU1XPHlYS0Huv7Zj0nu54RGvZ5H
	i6nzTQC9TmPSSc6X+7fCkfdNZ8t67TyT5eRRkk/hnwQxXzyR7uw1OGDqRWy4ulEgDiTDLehQFTe
	C531Dj+9zR70XZKyGVch8jlSemgu826WTxZSS/ej40zhH0PjLKxLsBXIxVWsPXXx0DyBvvWqpqZ
	fMk9R90lXwEbmblF5pFX+nlabHyevNb6Zk6h3Uc0Whubw5GT6nxKh9BSD3TTUSVgnYiKig4XmZy
	CeCjtfYLoGI8t/nzDYcNY7E0zCDMqFg9eFIgXMUaz7BdP0GbYRFbLpYHS9l2Q5P5v6nUDIwJNgw
	QoyZ8iRt+KJO7g63LHYXSS31kndfwbKLWbnDYplK1G3kOkQz4X44txLbsBaxo0MVwAD1+lTa9Dw
	ABP3CCbAo1/mg7J5lIR4XINipgpIBDipgajXr/P8302on1Zjsd2wZOrb+4BCgSEpPockeclq6C7
	VzPNuLMGOolulMs7ePZV7xbbyvnE6M7NYr/6RVx7/NJ9SiiM=
X-Received: by 2002:a05:6808:15a2:b0:571:7119:5855 with SMTP id 5614622812f47-581e55a66ffmr400070b6e.52.1797358128753;
        Tue, 15 Dec 2026 10:08:48 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf5bf7sm1809018b6e.4.2026.12.15.10.08.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:08:47 -0800 (PST)
Message-ID: <073c2988-34b1-42df-945b-e5ef9ffa7cea@kernel.dk>
Date: Tue, 15 Dec 2026 11:08:45 -0700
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
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: brauner@kernel.org, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <90b914fa-663f-4e37-a318-0e4cb027cd59@kernel.dk>
 <31B04909-7120-4FF9-B791-182E27D1F9C2@linux.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <31B04909-7120-4FF9-B791-182E27D1F9C2@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 10:49 AM, Bradley Morgan wrote:
> On 15 December 2026 16:00:54 GMT, Jens Axboe <axboe@kernel.dk> wrote:
>> On 12/15/26 3:19 AM, Bradley Morgan wrote:
>>> Thank you, so so so sooo much for trying my series and deciding io_uring
>>> should be the home, I have one short question tho, what about rusage?
>> Have
>>> you tested/accounted for that? Since it seems you've got a better rig(s)
>>> then me :)
>>
>> It supports rusage, but if you want that with your waitid with
>> multishot, you need to use provided buffers for it to have a space to
>> attach it. multishot works with a CQE32/CQE_MIXED ring as well, but then
>> you don't get rusage. So yes, it's all there.
> 
> That kills one of my concerns, but what about sync callers with no ring?
> (Edge case, but let's look)

They get what we have now, obviously. Or setup a ring and there you go.

-- 
Jens Axboe

