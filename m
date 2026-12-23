Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003069;
	b=YtfTgJavnQUqzcRm90bbqLH3SCUQfWnKj0H6IJ6JKRrqfOTtPhXA4OiXHHWwy7PQ14LV
	 lzRkJiX8mhwKrg/2YSwC5SXTxHhqw7M5dsjYxNyUIf9BOCmRTH/EL6S4CbpWKh1GXISnx
	 /WPOHEWhcKU9gOl85acgFFyUJ1Yw9vPcri4n9ApIhEX6GwH0aDbk/lhy/cobM7NKl3eu+
	 FhrD9UGv/q4LKwdcxm9BI5Pn2GjLHJIZH09j5pcvjxClk8WXTZ+593UU+pFphO+uMIvf0
	 x87XnkCFTGL+LraSQZB4x6Ia4FPspa35SgnLPhEVFqZ6ECmJkV3QiVR3X7z4Q3+xF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OkuCfke+euVB4Of+Oiqicc+LFO/ehux2Eg3+2iPTuwU=;
	b=BPdVSPpsNJUly0rs/OZZnOFdO580/eURrtlSMMZaMFf36IFB4nI8BtU/zKilHRbyF4N6
	 TAnLJBCjAAZcchTPLuwOJv+cEVP9k2KI6KAyf7Fi3gSrKa16wurZjWqw5MgqWnvp/c3cU
	 oTgF6eboSncOOyDSFz0Lrb0J/Ck+TtPnu7Y5XN8VLN+9hawYtTCy5J9BEe5HsZyfI7b59
	 VB/uAVL6Vog/Ds4DcRqr9+U1WtLN1flGzQLTcF6O8eTt63bkUgmG5NSV9P8O6I196IqT0
	 AIDpd0+3Y47+PbiE3zXvBSFlCbSH7Ao9WXosAMIcLRQBNZOqFRlavCIHrJwqc5DJUbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yuuttIvE;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67754606A336
	for <linux-api@vger.kernel.org>; Wed, 23 Dec 2026 05:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67754606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yuuttIvE
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so948168a91.0
        for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 21:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798003068; x=1798607868; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OkuCfke+euVB4Of+Oiqicc+LFO/ehux2Eg3+2iPTuwU=;
        b=yuuttIvExwZNva4TQvIvNAFR/snk03efeqqTNCpvadH3ATNYhpA6Ifwb8t22AxJCZc
         IS9aLy2fMmByzrlauYBbqSTe06HhX/N5SrutOmvwlF85jNuTaUrdsCV2T+rTboouWcaf
         Nrylj2PoOpNCDuqFX5eDAmHUIAE9wN8QH7exSrdXAaWrzgwRz8gzFHiFVeM5WRT1oWfl
         qE3+dZC3lA2nCMugcugHiFjAa+hry/m1wKT77B1BkiFZgtV0RKqEA5h5UtqbBFKEnV0j
         uy3sX25y+D3nBnQiSSJ15q2c9zGMj8AhciaP1PtuLav1FnIml+IlhBh9tB8URr/UPTie
         9IOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003068; x=1798607868;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OkuCfke+euVB4Of+Oiqicc+LFO/ehux2Eg3+2iPTuwU=;
        b=jW+JllNNhaisOxMKpFYJwAT/UCt0rwv55hK2tTf1NcBRloqA0ix+6VBcZvA51Nmmqo
         h4rB8WrN0NxqSu0GjqheIj6sNjuqwH7TY0iKqVmWa/Lz3hD0XJbOCFm9S2Q0B9VZPiJs
         z4saJCGY8Mo5fH1zeIQsbg3o7x2gAWn86BVrMC4kv1RdtLGywyt4wvkJdvV9s13B5cuO
         IbrZXk7WQEdXwjmOAEugxjGkaBxlmAfFO7yG6crvlOx/IPuNv1KBljjtCoEyvRNzzcYd
         ab7XtX97GE0lhqX6vT8dqpNzy/eBRwXd6FJnvvS2MmcCIyliIlOYIN4LFkDzFdyA3hqo
         TulQ==
X-Forwarded-Encrypted: i=1; AL+hErHTptFbcVbG+upRzAYyD/eSXYJzJDdPe9G7ijyWMSJSg0RU08EQKCrH1GoaE4oActP66Lc+jkbeLxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/IgX8qE+8MH8rr3cho9jUe1aPQTkW5Y1clty6OQwkhWY+jTQE
	FRzb2S6Vr+5oV7BqKQMvHMhg0jZpvcc6e9A/pYxFwn2j2jNLmWngijE5
X-Gm-Gg: AZFdTZcYpobVvmRrdo5NDP3cZ0lCOm3KcvVK0GanP8mLd1m3VbiV2eTFWfxPOR/Pyg1
	/SPZrbdYBhSsFd/pbAhmqIQTQagTxSp9aUwgB2CiG/ZPyrLbkh67UtO//jV0ji5b+pjnG+Ek+i8
	e939MnbTsN2D+Vj2Z+Y0RFpzOeXV+JTN6f9KfafYkWyoI8DDES2OgGgKS0ipD58thEBK4wDfuci
	XnWd8Fr6fbJcXvj8mpuDpUguiiDegsxaaBoAL/5Mxht74gihbL6Z6P4B8ASNSwJcvSIuWMhc46A
	Z1eTzbF5uos0fUhdobFRiZdSzZ/B2Q3ngMAFgyYmeHEogHiI5NdOayL54TdmyiI1Pc3z8iG7daJ
	5e2ok4zkMFsQCXGiYwTssKc3qzFYrn38kMSB78rG0sKnmR5c8dElNQQ57Cj/eKNoIj/knsOtBkR
	nt5qEW7ZCjbVJ+8qA60LvMOZbGV1UwM846GIVzpdJUIwgtY8OHK/0gKz6c6KYwWfgtVNQb/9IGC
	CYtfNuwf0O9tWGnoBr9iJLGy4fV4yLrHFfqV74QQloeN9t1936Uy6nH/Eyt5ZctCaQz/yg4vo2W
	25J4WvSK2+f1E6GveBNfkbkD2XaGcm5UkH6jJKOu4tfxNVgU3h9EgdekHlU1ODcySEKFEHQoMBC
	s4c/pWICjLI9t7nm1r1UzHdvEoHXQxGxLP8aC+VN05V8l7wm8qWrwQ5aGpZzP577CqD7D
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr3822593a91.41.1798003068245;
        Tue, 22 Dec 2026 21:17:48 -0800 (PST)
Received: from [127.0.1.1] (2001-b030-a81d-0a00-0000-0000-0082-0318.hinet-ip6.hinet.net. [2001:b030:a81d:a00::82:318])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm20043930a91.1.2026.12.22.21.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:17:47 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>,
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
Subject: Re: [RFC PATCH v3 0/2] io_uring/net: expose sockaddr filter context
 for send and BIND
Date: Tue, 22 Dec 2026 21:17:42 -0800
Message-ID: <179800306215.42331.725241408369068846@gmail.com>
In-Reply-To: <47bba591-07f4-439d-a049-5e670f144b10@kernel.dk>
References: <179776880693.62062.447167484027149051@gmail.com>
 <47bba591-07f4-439d-a049-5e670f144b10@kernel.dk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jens,

Thanks for taking a look. I understand it's a busy time during the merge
window; I'll wait for your review after that and will be ready to address
any comments or run additional tests.

Thanks,
Zixin
