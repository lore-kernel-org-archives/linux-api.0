Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376855;
	b=nM/ihFcEQdpyZwDA/4aVfJX5866kmH/5CCEn6rIcEWT0qz9I3rKQbTfLH0iKAitUnIlm
	 vTUEZWPQaHsVC9VEZrXkBNxfzDSuBtqaytYGk7/MMRjUPluL9oTZm2Fk/HLdrAZgFSg64
	 ksjY6AWeBCyM8DyOSFtWsNR6y0nDUkK136LqfayxFjrq8AKG7swqSQG8grxKGxFhR3YO+
	 cCk5iPoJDjJRNEw0zKDCfUNx0FVcPvI2NIO6bWxmwDKS0lDLUr8ptEB8XI3MQ1+qOI5m7
	 Z5OSoGxUh3iN6tDg5URM4Yx75Id5TkdbYMWuDA8ELUF25I46d7CHVWXaa7s1sHi96/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eqWh7odDfP7E027AhHAqPhJOb8QIiitlp9p5VxhHopU=;
	b=Ft7cq1GgXEfH8tN+AGmpPUpLwzTsoSc+Gp6YsBK2eJ3aLDuxJowXlQiWQwfIY+h+2RJb
	 Q9wdSIqcfkx3JyfjZYsnloaxGVRSscTyKmbhnd8xGDIV74BHlUWfrwMluzA9TxGNtu/kD
	 pDbziZBbYcE8289co/tYeMlGROi8Gc6pCHHlz+x3GZlRm6Jda+IUN4uKDGrfHhdcz/C5e
	 RcfPD8gvu2gMO7VqsBEIbZ6XhSQXerb2y2bhzL1J/haNtW7WOcAM1uLpV0uiAPf+2JiTq
	 t/y2OobxTbe8MmdiWZtGMcUEzA6EUt0S3nS+7pOOTdMTsxkO1Pa/xFpctYioebE0l6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eGBniYXR;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671C6606A31D
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 23:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eGBniYXR
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so591129a12.0
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 15:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797376854; x=1797981654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eqWh7odDfP7E027AhHAqPhJOb8QIiitlp9p5VxhHopU=;
        b=eGBniYXRiMfXmLEdUFihfr7CsiOSrmjo/lR2N5MVrPkOudzbLMi6htq3D8SV+xc+Qk
         y42ZRKQM0kZObUnhBRzJ+1r8nVwaR2iw2kHv4kVhX8JTIHNmjJ61jSXQ7/TuINm5jF5L
         rwJRs//Hn1fYbRN4rqXnUa7KiQbN2nJy97cRzzKETw/4II+EIElg8vGSsDACoAgQY2ht
         ngETdV6KK9WorgM1MS+JH1kgvvhATeRqzTefhJUc2MvlJ0R6wr3bK06Nvl97shCSPZ+c
         9W7hRSKqdUGlHUWJWnHLBfx264mHtrffK4Tm55NCvkOkF4bGHQjP6F3mgdQrcAIbqm0E
         qUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376854; x=1797981654;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eqWh7odDfP7E027AhHAqPhJOb8QIiitlp9p5VxhHopU=;
        b=xDz4V/RxY+NMp/MBvshIxcaOfdCeIN9NWeqBGbkzMO/43sMKxEcHvIpSHGSkpMWws0
         9CATcedhuHrfh3wuNYdlg9CbdbiCI3lsg/09o4MVK9g+pc4vNJHYYXKhYv8pzhlPoA6F
         OXvHypcOA8lO5umYmb7PxlNU1HlIyrMyTWvMbUZ5X36PqaiNU8oymJGBZ1ISneZeriBs
         CzLy/61RG5BR6xbqrh9AUHxp/jCUTKpdvHpRw6oF8uTphTRrK8q3AJxnE2i/VsX5fjpY
         JaUunlt09QPRHt0KDoYMtvcYeeeK1rzURckMcDJ6/5D5c+cc7WD1vMd8frvNkUI3fpat
         4e1Q==
X-Forwarded-Encrypted: i=1; AL+hErG0BWNdWvA9pj+ZAY7I9chOCnpaxjsXnuz5D/BwlBMimfiAHDuunBQaFGBX8pukI2HGSsElGfhwYbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyn0+1LLGJq/Kvpydjpc/RQY/Y1P15zqMBXv4hP6hH6Mu5OgmY
	9d89Cqw0EyZdMCR1N9OuqgvTOjBm7Q27E8weapqSsyhz9Z1MtcY2PxQzJxD6B7OVIes=
X-Gm-Gg: AZFdTZc0k85A9FJIjn48guhH9qkD1I++sJLxeHPimDOdBJd85AZB9Dtb3Z8vdImcQ7I
	lG/xiQbuLl8dTTbJ6g3EajCLI2tpX+Km9u7+rQsu/npZnOm8WvYWDh6lQmb5nQFwNmpAEkYCGzK
	Scp1F2iN6LFhPlrHLqnyoB2EcsohCofzfKFlil+NhUjStPvYjUx1fQFjwa7GdEcqUCgD9dCJRAb
	UfcUXCZ+tU61Cx0GPH92+qkV/cjTM7WiofY5rinvRE3dA9cnKmjAuW4JdlNnar9Mh7w5dP81MIH
	TzuXNFixP4O7iSoGqTZC75BbbZA4njtpycyBL8emFOnE7ma/Mc3DqfNAfgJvS6h17ldaVgSnpCX
	6WRC/EqS2qixPldcWEEnFOAc/gpbUusbOg7srzrSqRPfhJcI30TcAHpi5gTioPkcILoJPEA0Gp4
	4WznNheOOUPxp8meytTrn8SEXmo1dH1JNFsweDbC8205IYNhYq2JWnDNxzUaqeJ+X8UY/845Xjc
	/S/obQ7FWsnqE+NUVFBb0zm/6xjqMYJpHEUqpQ/IiRg2d2wyjUCFQJGqg2lfUMMH/lrh2tiSF/M
	92SKJILUoN8bS97P7FIWyqRuZSrU+2Jb345C9m1rw9XwNb0ld1+hp2jJbYyIMfkywMYUwIZqfPQ
	MCGmEpYgFoIbuZhvgI5cSuYQ+9V8i6FoAwox2WnARdhPfLvXG
X-Received: by 2002:a17:90a:1596:b0:3b9:461a:788a with SMTP id 98e67ed59e1d1-3b9461a7c4fmr621403a91.41.1797376853653;
        Tue, 15 Dec 2026 15:20:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm3186466b3a.12.2026.12.15.15.20.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:20:52 -0800 (PST)
Message-ID: <abc43736-7d14-4f9f-8463-e388ff4a5aba@kernel.dk>
Date: Tue, 15 Dec 2026 16:20:52 -0700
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
To: miolini@gmail.com
Cc: asml.silence@gmail.com, io-uring@vger.kernel.org,
 linux-api@vger.kernel.org
References: <20261127212001.18516-4-miolini@gmail.com>
Subject: Re: [RFC PATCH 0/2] io_uring: add CLOCK_TAI support for waits and
 timeouts
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261127212001.18516-4-miolini@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applies to the base named in the cover letter (linus/master at
822ba3a89c78) and to axboe/for-next (e00ba7334fc2) as well. io_uring/
builds clean after each patch on both, no warnings. Has issues: one
real one in 2/2, in how a ring registered with CLOCK_TAI treats
relative waits. No other problems found.

I also booted for-next + the series under KVM (PROVE_LOCKING) and ran
a small test, attached as test/tai-test.c, output attached as
results/tai-test.log. The basic function works as the changelog says:
register CLOCK_TAI, absolute waits in the future and in the past,
IORING_OP_TIMEOUT with IORING_TIMEOUT_TAI absolute and relative, and
-EINVAL for TAI|BOOTTIME and TAI|REALTIME. No splats in dmesg.

[RFC PATCH 1/2] io_uring: snapshot clockid per wait and drop clock_offset

Looks fine. The race it describes is there: io_get_time() read
ctx->clockid and ctx->clock_offset separately, and
__io_cqring_wait_schedule() read ctx->clockid again for the hrtimer,
all without uring_lock. ktime_get_boottime() is the same thing as
ktime_get_with_offset(TK_OFFS_BOOT), and there are no other users of
clock_offset or io_get_time().

Today the worst case is a wait racing with IORING_REGISTER_CLOCK
getting a deadline that is off by the time spent suspended, so I
would not ask for a Fixes: tag. If one is wanted it is 2b8e976b9842
("io_uring: user registered clockid for wait timeouts").

[RFC PATCH 2/2] io_uring: add CLOCK_TAI support for waits and timeouts

> diff --git a/io_uring/register.c b/io_uring/register.c
> index 802cfd6a9..38495369f 100644
> --- a/io_uring/register.c
> +++ b/io_uring/register.c
> @@ -453,6 +453,7 @@ static int io_register_clock(struct io_ring_ctx *ctx,
>  	switch (reg.clockid) {
>  	case CLOCK_MONOTONIC:
>  	case CLOCK_BOOTTIME:
> +	case CLOCK_TAI:
>  		break;

CLOCK_TAI is the first clock allowed here that can be set, and the
wait path turns every relative timeout into an absolute deadline on
the registered clock:

io_cqring_wait() {
	...
	start_time = io_get_time(iowq.clockid);

	if (ext_arg->ts_set) {
		iowq.timeout = timespec64_to_ktime(ext_arg->ts);
		if (flags & IORING_ENTER_ABS_TIMER)
			iowq.timeout = timens_ktime_to_host(...);
		else
			iowq.timeout = ktime_add(iowq.timeout, start_time);
	}
	...
}

io_cqring_schedule_timeout() then arms that with HRTIMER_MODE_ABS on
the TAI base, and the min_wait timer is start_time + min_timeout on
the same base.

Does this make a relative wait depend on steps of the wall clock?
CLOCK_TAI moves with clock_settime(CLOCK_REALTIME), with an NTP or
phc2sys step, and with ADJ_TAI. Once a ring has registered CLOCK_TAI,
that applies to all of its waits, not only the IORING_ENTER_ABS_TIMER
ones the series is after.

Confirmed in the VM. The clock is stepped 100 msec into the wait,
times are CLOCK_MONOTONIC:

  stepped back 3 sec:
    ring clock MONOTONIC, rel wait 500 msec:        -ETIME at  500 msec
    ring clock TAI, rel wait 500 msec:              -ETIME at 3500 msec
    ring clock TAI, rel 2000 msec, min_wait 500:    -ETIME at 5000 msec
  stepped forward 3 sec:
    ring clock TAI, rel wait 2000 msec:             -ETIME at  100 msec

A larger step back keeps the waiter asleep for that much longer. PTP
setups step the clock when they first sync, which is the use case in
the changelog.

Since 1/2 now has a clockid per wait, could a relative wait simply
use CLOCK_MONOTONIC when the ring clock is CLOCK_TAI, the way
hrtimers move relative CLOCK_REALTIME timers to CLOCK_MONOTONIC? An
absolute TAI wait combined with min_wait would still have its
min_wait part on the TAI base.

> diff --git a/io_uring/timeout.c b/io_uring/timeout.c
> index db78059cf..43a6afd6d 100644
> --- a/io_uring/timeout.c
> +++ b/io_uring/timeout.c
> @@ -43,6 +43,8 @@ static clockid_t io_flags_to_clock(unsigned flags)
>  		return CLOCK_BOOTTIME;
>  	case IORING_TIMEOUT_REALTIME:
>  		return CLOCK_REALTIME;
> +	case IORING_TIMEOUT_TAI:
> +		return CLOCK_TAI;

Related, and less clear cut: a relative IORING_OP_TIMEOUT or
IORING_OP_LINK_TIMEOUT with IORING_TIMEOUT_TAI, and each rearm of a
multishot one, is also moved by a clock step. The same request with
IORING_TIMEOUT_REALTIME is not, because __hrtimer_setup() has

	if (clock_id == CLOCK_REALTIME && mode & HRTIMER_MODE_REL)
		clock_id = CLOCK_MONOTONIC;

and nothing equivalent for CLOCK_TAI. From the same test:

  stepped back 3 sec:
    OP_TIMEOUT rel REALTIME 500 msec:               -ETIME at  500 msec
    OP_TIMEOUT rel TAI 500 msec:                    -ETIME at 3500 msec
  stepped forward 3 sec:
    OP_TIMEOUT rel REALTIME 2000 msec:              -ETIME at 2000 msec
    OP_TIMEOUT rel TAI 2000 msec:                   -ETIME at  100 msec

That is what a relative clock_nanosleep(CLOCK_TAI) does too, so it is
consistent with the rest of the kernel, but it differs from the
REALTIME flag next to it. It should either be made to match or be
documented, since this is new ABI.

The rest of 2/2 checks out. Bit 8 is free and timeout_flags and the
stored flags are 32 bits wide, both prep paths reject more than one
clock through IORING_TIMEOUT_CLOCK_MASK, timens_ktime_to_host() leaves
CLOCK_TAI alone as it does CLOCK_REALTIME, and hrtimers have a TAI
base. Older kernels return -EINVAL for the new flag and the new
clockid, so userspace can probe for it.

On the question in the cover letter: I would split 2/2. The
IORING_REGISTER_CLOCK part and the IORING_TIMEOUT_TAI part are two
separate ABI additions, and only the first one has the problem above.

Is a clock step moving relative waits acceptable to you for a ring
that opted in to CLOCK_TAI, or should the author be asked to keep
relative waits on CLOCK_MONOTONIC?

-- 
Jens Axboe


