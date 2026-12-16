Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387596;
	b=Py+Y1xyfr+dp+shD5kMZePqBLtHw6++vrKA4BfmrFyjl+cn6UwUwK8WggP5OXQLJUIj5
	 xjXVHKWW0z2YxjmNjZQRtPSpDXxI/Uhwf1AfmkcEXXvXRM/ilT7bsED5eTmTpJUAWG0mt
	 rZF2nhebXj9so3FvG7zPfnKnwIyO+LgWIZWc9eac8g8VfGSBp96zZLGSDCBUxxbxTVtwo
	 E/1BJnmXUJe0y4W72PKkYKFOh8myONfjDAUJpSOAmgTfL6NsJdtCc+pXra/+3D0nJVUee
	 tY2szg8owXEXr3U2PzLNnOTGd+G6vDq6Yg1ZN835i7O2qVS4qYoCm1YjusqsZtldXJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=21aRwKZKGqZW/YWqsubSSkZ6FgRAjBapeLavOwNVuQU=;
	b=10GDPEbNwDhyiBfXwaW8ExvWhv3cCmGXa+TISAiz5E+94Wo3DMKLRNfHiztE+pkzQtvF
	 +pUlyiFj5/6fv8WwIOW0MW2p2uixeFegJONzIdaWKRqIqiJ/S9rYPHqvEZ+FHIQOSsU3r
	 DAWzkgD4mdoNTC4TrX8d2Cc3PzarmFkSGkTRD+kHxrGRHsA3IEBi/riCFNiEGBIfDPE6T
	 XxCBQNu6V/R5TlC9whZDfbqMGTbvu+64SkBjP282tSUHJrzBqaEzLs+nv8u4/xhO4qzRf
	 tVlgSktxVN1IyP209czA/wivWZOS6y3d+lBIReR0IRGsoPfZcUgd1urBGPiMWp0hkrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gTOvsExU;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F76E606A321
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 02:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F76E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gTOvsExU
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a4e434818so791218eec.0
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 18:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797387595; x=1797992395; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21aRwKZKGqZW/YWqsubSSkZ6FgRAjBapeLavOwNVuQU=;
        b=gTOvsExUjQFGqS5LrzBTyStDIcwlmo59W8pvn588cU8wzvdep/2LBXa8CIuIUoWps2
         mGIprnBmEwLI/Y+jouJIpMWOXB+VdJMGx71MlFqzrUzVEwRF5uyyVCHmaiVx04tA9Os7
         6VYslgaItCPHcJfy5gygq++9D6ihy8MzBjsGgSrUM4XoIrIXrSMOlnGKtqpUrPlt/xoI
         uOTsE6Yn8s46ByT7IRLZQZRLqoQgkVKjsx2SQ9tv59pJf8HUN6l9i80Nj/DcwOuxa2CJ
         ZG6dDguX3JWyv6pagVE9rzEpkhpq29XdenqIWnYSGAsOf20O6PTXsmHRn3xFcMjbC5nn
         SuGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387595; x=1797992395;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21aRwKZKGqZW/YWqsubSSkZ6FgRAjBapeLavOwNVuQU=;
        b=q90VGExTYMjVg/wkuf8lwxdtRBMDD0A7gIglGSDk/wFqcCzayKcyMSLwjHjxs0/r3/
         18yM/XWhA/Tf9VWTs8t3uZNtzTZ3HGtxoQ+1t70ANkqCePp6aSblb/w5illGRL9/wNOJ
         kbIahtx2+kvAm88GZlBi4TY2yH3Xiiz8WyjqchRUvr/g8FRqK22PVzyO1aq/qhaO0dh5
         8VctOxmJPUBQzHIcNKnzaZDglLlgzK8U1jkdggNtJ4jldzhU/nW1s+2+CpC+ne7oUzTf
         Gk/sCkuFrXExxovIi74vAloS/m3G4iOBELXm7IHwmlZHpjsfqHR0PtK8rTnuqIQ7QYSm
         J1rg==
X-Forwarded-Encrypted: i=1; AL+hErHAhvBSKxoKkyJOnQvJ9IpY46RRo+PTWJ9UwZwEBgvK7Gp46uU+o6ZGhuXbWNuVrJMOGzKvJoHo5Io=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSIiruhkciGXobtFdCNOPZcuzLE6IUf5mWR3PWMp1oG5cd8GXY
	X+Xazyw+eaXuLYvfW9plwEufc526ddBtkbnqHxOqfXPD8LI33iUFeDwykQnTdJE2SIw=
X-Gm-Gg: AZFdTZfL9Gf1zvBGLHjRfiENigZXWJl0STt8TyEFsWzIBCxaq8w5KcYulKV8ZzFmJmR
	jEV5EgkLCfB8nRCBT6tHWxv9viBeIqveo4RhtjqsNj292+4BBdLbWIjJU8Fi5Oe4G88+dwAwG3f
	W0PRtR3UNm4l/2so6fTrNxhN40hL/cnRFtGP7kGW+p88iT6Y/FTI/KlNxAb3g/A0nGkqYs/RXj1
	qJXXfGgEW2prpDfEVsAyvtZf1vBCl8uQhjIuAX1jXdsgbxRgvRDrBBFLXyBAOrKcVdGEwhhUfim
	fUMEAdSpnSeEN58RFHzB103gUVlSJjxRnz5L/Dlogf2JdJJCrX8znqPgCMexxVG5cGYYlQY3GNB
	0Zv45gIumpAWecj8KouhVASoGLBcJN3gxEAwGP6br2fH7Spbvf0bX0SGCvTRk/xtqGFZnjpr3Q4
	oCLff2uL/bK6c4MkotH0sAnaEw9ch6S2la9/wbpXGEfwZ9C7m5RRTA1y6AqQNF29hbsr6s9VABm
	A1UySiSq3cZeCSCp6mWL34Hxsbf3Ot1NXX5v2fcbmKnuhkadheyHm6D5TSrZ03Uy1yJ6P7vHKZ0
	KM7vnbgNmk34GrPIDrKwAx9xfuKOPKgHP4cSC0XTxzlGtbsglBp1/uNwc+6UhsjX+0J56W3ODAX
	x2OCEGa4KRyitQgjd/mSSG+zsZ6IB4Dy/K8QbuPUDawJhQRAqRxo/LMFlAdEjeKknjPYdOz4=
X-Received: by 2002:a05:7300:ed85:b0:383:9f52:e54d with SMTP id 5a478bee46e88-38a57ac3122mr777759eec.8.1797387595442;
        Tue, 15 Dec 2026 18:19:55 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm8233861eec.20.2026.12.15.18.19.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 18:19:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------3TWbxuUAqYLdTnSo60gJsvpT"
Message-ID: <0b3884f0-075d-4733-880c-6048cda88c84@kernel.dk>
Date: Tue, 15 Dec 2026 19:19:53 -0700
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
Subject: Re: [RFC PATCH v2 0/2] io_uring: add CLOCK_TAI support for waits and
 timeouts
To: miolini@gmail.com
Cc: asml.silence@gmail.com, io-uring@vger.kernel.org,
 linux-api@vger.kernel.org
References: <20261216000112.77497-4-miolini@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261216000112.77497-4-miolini@gmail.com>

This is a multi-part message in MIME format.
--------------3TWbxuUAqYLdTnSo60gJsvpT
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Doesn't apply to axboe/for-next or for-7.5/io_uring (one-line
conflict in io_uring/wait.c with 8e802010faeb, ext_arg is now by
value). It applies to axboe/io_uring-7.4 and to the cover letter's
base 822ba3a89c78. io_uring/ builds clean with W=1 after each patch,
and so does a full bzImage. Has issues: v2 fixes relative waits, but
min_wait on an absolute TAI wait and relative TAI OP_TIMEOUTs still
move with clock steps.

I re-ran the v1 test in a VM on io_uring-7.4 + the series
(PROVE_LOCKING), with new min_wait cases added. The test is attached
as attach/test/tai-test.c and the output as results/tai-test.log. The
basic function checks all pass, and dmesg has no splats. The clock is
stepped 100 msec into each wait. Times are CLOCK_MONOTONIC.

  stepped back 3 sec                              v1        v2
    ring TAI, rel wait 500 msec                 3500 ms    500 ms
    ring TAI, rel 2000, min_wait 500            5000 ms   2000 ms
    OP_TIMEOUT rel TAI 500 msec                 3500 ms   3500 ms
  stepped forward 3 sec
    ring TAI, rel wait 2000 msec                 100 ms   2000 ms
    OP_TIMEOUT rel TAI 2000 msec                 100 ms    100 ms

  min_wait 500 msec, 1 CQE pending, wait_nr 2, stepped back 3 sec
    ring MONOTONIC, rel or abs                    500 ms
    ring TAI, rel                                 500 ms
    ring TAI, abs (deadline +2000 msec)          3500 ms

Since this is a new feature, v3 should be rebased on for-7.5/io_uring.
The conflict itself is trivial.

Side note: Artem's "[RFC PATCH v2] io_uring/loop: add timeout support
for BPF event loops" calls io_get_time(ctx), and 1/2 here changes that
to io_get_time(clockid). Whichever series goes in second has to be
updated, or the build breaks.

[RFC PATCH v2 1/2] io_uring: snapshot clockid per wait and drop clock_offset

Looks fine. The Fixes: tag is justified. In my v1 review I said the
race only costs the time spent suspended. That was wrong: worst case
is worse. Switching BOOTTIME -> MONOTONIC stored clock_offset = 0
before clockid, and 0 is TK_OFFS_REAL. A waiter that saw the old
clockid with the new offset got wall time as start_time, so its
relative deadline landed decades out on a MONOTONIC timer. I found
this by reading the code; not reproduced, since the window is a
couple of stores wide.

[RFC PATCH v2 2/2] io_uring: add CLOCK_TAI support for waits and timeouts

In io_cqring_wait():

>  	iowq.nr_timeouts = atomic_read(&ctx->cq_timeouts);
>  	iowq.hit_timeout = 0;
>  	iowq.clockid = READ_ONCE(ctx->clockid);
> +	if (iowq.clockid == CLOCK_TAI && !(flags & IORING_ENTER_ABS_TIMER))
> +		iowq.clockid = CLOCK_MONOTONIC;

This fixes relative waits, see the table above. With
IORING_ENTER_ABS_TIMER, though, min_wait is still on the TAI base.
io_cqring_schedule_timeout() arms

	timeout = ktime_add_ns(iowq->min_timeout, start_time);

on iowq->clockid. min_wait_usec is a duration, so a step of TAI
stretches or shortens it. Confirmed in the VM: with a CQE already
posted and wait_nr 2, an absolute TAI wait with min_wait 500 msec
returns after 3500 msec when the clock steps back 3 sec. The same
wait on a MONOTONIC ring, or as a relative TAI wait, returns after
500 msec. A bigger step (a PTP first sync, say) holds the waiter that
much longer while CQEs sit in the ring.

There's no one-line fix. The min_wait timer becomes the main timeout
timer in io_cqring_min_timer_wakeup() through hrtimer_set_expires(),
so both have to be on the same base. The options are to run min_wait
on CLOCK_MONOTONIC and re-arm a TAI timer from the waiter when it
expires, or to reject min_wait with an absolute TAI wait (-EINVAL),
or to document it. A one-line comment on the fallback above saying
why would also help.

In io_flags_to_clock():

>  		return CLOCK_BOOTTIME;
>  	case IORING_TIMEOUT_REALTIME:
>  		return CLOCK_REALTIME;
> +	case IORING_TIMEOUT_TAI:
> +		return CLOCK_TAI;

This is the open point from v1, and v2 doesn't change it. A relative
IORING_OP_TIMEOUT or LINK_TIMEOUT with IORING_TIMEOUT_TAI, and each
re-arm of a multishot one, still moves with clock steps (3500 and
100 msec in the table). With IORING_TIMEOUT_REALTIME it doesn't,
because __hrtimer_setup() moves relative CLOCK_REALTIME timers to
CLOCK_MONOTONIC. The changelog now gives exactly that as the reason
for the ring wait fallback, so the new flag behaves differently from
the ring clock and from the REALTIME flag next to it.

If it should match, the fix is small. Make io_timeout_get_clock()
take the hrtimer mode and return CLOCK_MONOTONIC for TAI + REL. Its
four hrtimer_setup() callers in timeout.c all have the mode at hand.
The update paths can switch between ABS and REL, so the clock has to
be picked at each setup, not stored at prep time.

Should relative IORING_TIMEOUT_TAI timeouts be immune to steps like
the REALTIME ones? Or is matching clock_nanosleep(CLOCK_TAI), which
is affected, fine as long as it's documented?

For min_wait with an absolute TAI wait, would you take -EINVAL, or
do you want the author to do the re-arm?

The rest of 2/2 looks right. Bit 8 is still free in for-next's
IORING_TIMEOUT_* flags, both prep paths reject more than one clock
through IORING_TIMEOUT_CLOCK_MASK, and timens_ktime_to_host() leaves
CLOCK_TAI alone. The v1 suggestion to split the register-clock and
IORING_TIMEOUT_TAI parts into separate patches wasn't taken up. That
would make sense, since they're two separate ABI additions.

-- 
Jens Axboe



--------------3TWbxuUAqYLdTnSo60gJsvpT
Content-Type: text/x-csrc; charset=UTF-8; name="tai-test.c"
Content-Disposition: attachment; filename="tai-test.c"
Content-Transfer-Encoding: base64

Ly8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IE1JVAovKgogKiBDTE9DS19UQUkgaW4gaW9f
dXJpbmc6IGJhc2ljIGZ1bmN0aW9uLCBhbmQgd2hhdCBhIHN0ZXAgb2YgdGhlIHdhbGwKICog
Y2xvY2sgZG9lcyB0byByZWxhdGl2ZSB3YWl0cyBhbmQgcmVsYXRpdmUgdGltZW91dHMuCiAq
IHYyIGFkZGl0aW9uczogbWluX3dhaXQgd2l0aCBhbiBhYnNvbHV0ZSBUQUkgd2FpdCwgd2l0
aCBvbmUgQ1FFIHBlbmRpbmcuCiAqCiAqIE5lZWRzIENBUF9TWVNfVElNRS4gU3RlcHMgQ0xP
Q0tfUkVBTFRJTUUsIHJ1biBpdCBpbiBhIFZNLgogKi8KI2RlZmluZSBfR05VX1NPVVJDRQoj
aW5jbHVkZSA8ZXJybm8uaD4KI2luY2x1ZGUgPHB0aHJlYWQuaD4KI2luY2x1ZGUgPHN0ZGlv
Lmg+CiNpbmNsdWRlIDxzdGRsaWIuaD4KI2luY2x1ZGUgPHN0cmluZy5oPgojaW5jbHVkZSA8
dGltZS5oPgojaW5jbHVkZSA8dW5pc3RkLmg+CiNpbmNsdWRlIDxzeXMvc3lzY2FsbC5oPgoj
aW5jbHVkZSA8c3lzL3RpbWV4Lmg+CiNpbmNsdWRlICJsaWJ1cmluZy5oIgoKI2lmbmRlZiBJ
T1JJTkdfVElNRU9VVF9UQUkKI2RlZmluZSBJT1JJTkdfVElNRU9VVF9UQUkJKDFVIDw8IDgp
CiNlbmRpZgojaWZuZGVmIENMT0NLX1RBSQojZGVmaW5lIENMT0NLX1RBSQkJMTEKI2VuZGlm
CgojZGVmaW5lIE1TRUMJMTAwMDAwMExMCgpzdGF0aWMgbG9uZyBsb25nIG5vd19ucyhjbG9j
a2lkX3QgY2xrKQp7CglzdHJ1Y3QgdGltZXNwZWMgdHM7CgoJY2xvY2tfZ2V0dGltZShjbGss
ICZ0cyk7CglyZXR1cm4gdHMudHZfc2VjICogMTAwMDAwMDAwMExMICsgdHMudHZfbnNlYzsK
fQoKc3RhdGljIGxvbmcgbG9uZyBzdGVwX21zOwpzdGF0aWMgdW5zaWduZWQgd2FpdF9uciA9
IDE7CgovKiBzdGVwIENMT0NLX1JFQUxUSU1FIChhbmQgd2l0aCBpdCBDTE9DS19UQUkpIGJ5
IHN0ZXBfbXMgYWZ0ZXIgMTAwIG1zZWMgKi8Kc3RhdGljIHZvaWQgKnN0ZXBwZXIodm9pZCAq
YXJnKQp7CglzdHJ1Y3QgdGltZXNwZWMgdHM7Cglsb25nIGxvbmcgdDsKCgl1c2xlZXAoMTAw
MDAwKTsKCXQgPSBub3dfbnMoQ0xPQ0tfUkVBTFRJTUUpICsgc3RlcF9tcyAqIE1TRUM7Cgl0
cy50dl9zZWMgPSB0IC8gMTAwMDAwMDAwMExMOwoJdHMudHZfbnNlYyA9IHQgJSAxMDAwMDAw
MDAwTEw7CglpZiAoY2xvY2tfc2V0dGltZShDTE9DS19SRUFMVElNRSwgJnRzKSkKCQlwZXJy
b3IoImNsb2NrX3NldHRpbWUiKTsKCXJldHVybiBOVUxMOwp9CgpzdGF0aWMgaW50IHJlZ19j
bG9jayhzdHJ1Y3QgaW9fdXJpbmcgKnJpbmcsIGludCBjbG9ja2lkKQp7CglzdHJ1Y3QgaW9f
dXJpbmdfY2xvY2tfcmVnaXN0ZXIgcmVnID0geyAuY2xvY2tpZCA9IGNsb2NraWQgfTsKCgly
ZXR1cm4gaW9fdXJpbmdfcmVnaXN0ZXJfY2xvY2socmluZywgJnJlZyk7Cn0KCi8qIHdhaXQg
Zm9yIG9uZSBDUUUgdGhhdCBuZXZlciBjb21lczsgcmV0dXJucyBlbGFwc2VkIENMT0NLX01P
Tk9UT05JQyBtc2VjICovCnN0YXRpYyBsb25nIGxvbmcgZG9fd2FpdChzdHJ1Y3QgaW9fdXJp
bmcgKnJpbmcsIGxvbmcgbG9uZyBucywgaW50IGFicywKCQkJIHVuc2lnbmVkIG1pbl93YWl0
X3VzZWMsIGludCAqcmVzKQp7CglzdHJ1Y3QgaW9fdXJpbmdfZ2V0ZXZlbnRzX2FyZyBhcmcg
PSB7IH07CglzdHJ1Y3QgX19rZXJuZWxfdGltZXNwZWMgdHM7Cgl1bnNpZ25lZCBmbGFncyA9
IElPUklOR19FTlRFUl9HRVRFVkVOVFMgfCBJT1JJTkdfRU5URVJfRVhUX0FSRzsKCWxvbmcg
bG9uZyBzdGFydCA9IG5vd19ucyhDTE9DS19NT05PVE9OSUMpOwoJaW50IHJldDsKCgl0cy50
dl9zZWMgPSBucyAvIDEwMDAwMDAwMDBMTDsKCXRzLnR2X25zZWMgPSBucyAlIDEwMDAwMDAw
MDBMTDsKCWFyZy50cyA9ICh1bnNpZ25lZCBsb25nKSAmdHM7CglhcmcubWluX3dhaXRfdXNl
YyA9IG1pbl93YWl0X3VzZWM7CglpZiAoYWJzKQoJCWZsYWdzIHw9IElPUklOR19FTlRFUl9B
QlNfVElNRVI7CglyZXQgPSBzeXNjYWxsKF9fTlJfaW9fdXJpbmdfZW50ZXIsIHJpbmctPnJp
bmdfZmQsIDAsIHdhaXRfbnIsIGZsYWdzLCAmYXJnLAoJCSAgICAgIHNpemVvZihhcmcpKTsK
CSpyZXMgPSByZXQgPCAwID8gLWVycm5vIDogcmV0OwoJcmV0dXJuIChub3dfbnMoQ0xPQ0tf
TU9OT1RPTklDKSAtIHN0YXJ0KSAvIE1TRUM7Cn0KCi8qIElPUklOR19PUF9USU1FT1VUOyBy
ZXR1cm5zIGVsYXBzZWQgQ0xPQ0tfTU9OT1RPTklDIG1zZWMgKi8Kc3RhdGljIGxvbmcgbG9u
ZyBkb190aW1lb3V0KHN0cnVjdCBpb191cmluZyAqcmluZywgbG9uZyBsb25nIG5zLAoJCQkg
ICAgdW5zaWduZWQgZmxhZ3MsIGludCAqcmVzKQp7CglzdHJ1Y3QgX19rZXJuZWxfdGltZXNw
ZWMgdHM7CglzdHJ1Y3QgaW9fdXJpbmdfc3FlICpzcWU7CglzdHJ1Y3QgaW9fdXJpbmdfY3Fl
ICpjcWU7Cglsb25nIGxvbmcgc3RhcnQgPSBub3dfbnMoQ0xPQ0tfTU9OT1RPTklDKTsKCWlu
dCByZXQ7CgoJdHMudHZfc2VjID0gbnMgLyAxMDAwMDAwMDAwTEw7Cgl0cy50dl9uc2VjID0g
bnMgJSAxMDAwMDAwMDAwTEw7CglzcWUgPSBpb191cmluZ19nZXRfc3FlKHJpbmcpOwoJaW9f
dXJpbmdfcHJlcF90aW1lb3V0KHNxZSwgJnRzLCAwLCBmbGFncyk7CglyZXQgPSBpb191cmlu
Z19zdWJtaXRfYW5kX3dhaXQocmluZywgMSk7CglpZiAocmV0IDwgMCkgewoJCSpyZXMgPSBy
ZXQ7CgkJcmV0dXJuIDA7Cgl9CglyZXQgPSBpb191cmluZ193YWl0X2NxZShyaW5nLCAmY3Fl
KTsKCWlmIChyZXQgPCAwKSB7CgkJKnJlcyA9IHJldDsKCQlyZXR1cm4gMDsKCX0KCSpyZXMg
PSBjcWUtPnJlczsKCWlvX3VyaW5nX2NxZV9zZWVuKHJpbmcsIGNxZSk7CglyZXR1cm4gKG5v
d19ucyhDTE9DS19NT05PVE9OSUMpIC0gc3RhcnQpIC8gTVNFQzsKfQoKc3RhdGljIHZvaWQg
d2l0aF9zdGVwKGxvbmcgbG9uZyBtcywgcHRocmVhZF90ICp0aHIpCnsKCXN0ZXBfbXMgPSBt
czsKCXB0aHJlYWRfY3JlYXRlKHRociwgTlVMTCwgc3RlcHBlciwgTlVMTCk7Cn0KCmludCBt
YWluKHZvaWQpCnsKCXN0cnVjdCB0aW1leCB0eCA9IHsgLm1vZGVzID0gQURKX1RBSSwgLmNv
bnN0YW50ID0gMzcgfTsKCXN0cnVjdCBpb191cmluZyByaW5nOwoJcHRocmVhZF90IHRocjsK
CWxvbmcgbG9uZyBtczsKCWludCByZXQsIHJlczsKCglpZiAoYWRqdGltZXgoJnR4KSA8IDAp
CgkJcGVycm9yKCJhZGp0aW1leCBBREpfVEFJIik7CglwcmludGYoIlRBSSAtIFJFQUxUSU1F
ID0gJWxsZCBtc2VjXG4iLAoJICAgICAgIChub3dfbnMoQ0xPQ0tfVEFJKSAtIG5vd19ucyhD
TE9DS19SRUFMVElNRSkpIC8gTVNFQyk7CgoJcmV0ID0gaW9fdXJpbmdfcXVldWVfaW5pdCg4
LCAmcmluZywgMCk7CglpZiAocmV0KSB7CgkJZnByaW50ZihzdGRlcnIsICJxdWV1ZV9pbml0
OiAlZFxuIiwgcmV0KTsKCQlyZXR1cm4gMTsKCX0KCglwcmludGYoIlxuLS0gYmFzaWMgZnVu
Y3Rpb25cbiIpOwoJcmV0ID0gcmVnX2Nsb2NrKCZyaW5nLCBDTE9DS19SRUFMVElNRSk7Cglw
cmludGYoInJlZ2lzdGVyIENMT0NLX1JFQUxUSU1FOiAlZCAoZXhwZWN0IC0yMilcbiIsIHJl
dCk7CglyZXQgPSByZWdfY2xvY2soJnJpbmcsIENMT0NLX1RBSSk7CglwcmludGYoInJlZ2lz
dGVyIENMT0NLX1RBSTogJWQgKGV4cGVjdCAwKVxuIiwgcmV0KTsKCWlmIChyZXQpCgkJcmV0
dXJuIDE7CgoJbXMgPSBkb193YWl0KCZyaW5nLCBub3dfbnMoQ0xPQ0tfVEFJKSArIDMwMCAq
IE1TRUMsIDEsIDAsICZyZXMpOwoJcHJpbnRmKCJhYnMgVEFJIHdhaXQsICszMDAgbXNlYzog
cmVzICVkIGFmdGVyICVsbGQgbXNlY1xuIiwgcmVzLCBtcyk7CgltcyA9IGRvX3dhaXQoJnJp
bmcsIG5vd19ucyhDTE9DS19UQUkpIC0gMTAwMCAqIE1TRUMsIDEsIDAsICZyZXMpOwoJcHJp
bnRmKCJhYnMgVEFJIHdhaXQsIGluIHRoZSBwYXN0OiByZXMgJWQgYWZ0ZXIgJWxsZCBtc2Vj
XG4iLCByZXMsIG1zKTsKCW1zID0gZG9fd2FpdCgmcmluZywgbm93X25zKENMT0NLX1JFQUxU
SU1FKSArIDMwMCAqIE1TRUMsIDEsIDAsICZyZXMpOwoJcHJpbnRmKCJhYnMgd2FpdCBnaXZl
biBpbiBSRUFMVElNRSwgKzMwMCBtc2VjOiByZXMgJWQgYWZ0ZXIgJWxsZCBtc2VjIChpbiB0
aGUgcGFzdCBmb3IgVEFJKVxuIiwKCSAgICAgICByZXMsIG1zKTsKCW1zID0gZG9fd2FpdCgm
cmluZywgMzAwICogTVNFQywgMCwgMCwgJnJlcyk7CglwcmludGYoInJlbCB3YWl0IDMwMCBt
c2VjOiByZXMgJWQgYWZ0ZXIgJWxsZCBtc2VjXG4iLCByZXMsIG1zKTsKCW1zID0gZG9fd2Fp
dCgmcmluZywgMzAwICogTVNFQywgMCwgMTAwMDAwLCAmcmVzKTsKCXByaW50ZigicmVsIHdh
aXQgMzAwIG1zZWMsIG1pbl93YWl0IDEwMCBtc2VjOiByZXMgJWQgYWZ0ZXIgJWxsZCBtc2Vj
XG4iLAoJICAgICAgIHJlcywgbXMpOwoKCW1zID0gZG9fdGltZW91dCgmcmluZywgbm93X25z
KENMT0NLX1RBSSkgKyAzMDAgKiBNU0VDLAoJCQlJT1JJTkdfVElNRU9VVF9BQlMgfCBJT1JJ
TkdfVElNRU9VVF9UQUksICZyZXMpOwoJcHJpbnRmKCJPUF9USU1FT1VUIGFicyBUQUkgKzMw
MCBtc2VjOiByZXMgJWQgYWZ0ZXIgJWxsZCBtc2VjXG4iLCByZXMsIG1zKTsKCW1zID0gZG9f
dGltZW91dCgmcmluZywgMzAwICogTVNFQywgSU9SSU5HX1RJTUVPVVRfVEFJLCAmcmVzKTsK
CXByaW50ZigiT1BfVElNRU9VVCByZWwgVEFJIDMwMCBtc2VjOiByZXMgJWQgYWZ0ZXIgJWxs
ZCBtc2VjXG4iLCByZXMsIG1zKTsKCW1zID0gZG9fdGltZW91dCgmcmluZywgMTAwICogTVNF
QywKCQkJSU9SSU5HX1RJTUVPVVRfVEFJIHwgSU9SSU5HX1RJTUVPVVRfQk9PVFRJTUUsICZy
ZXMpOwoJcHJpbnRmKCJPUF9USU1FT1VUIFRBSXxCT09UVElNRTogcmVzICVkIChleHBlY3Qg
LTIyKVxuIiwgcmVzKTsKCW1zID0gZG9fdGltZW91dCgmcmluZywgMTAwICogTVNFQywKCQkJ
SU9SSU5HX1RJTUVPVVRfVEFJIHwgSU9SSU5HX1RJTUVPVVRfUkVBTFRJTUUsICZyZXMpOwoJ
cHJpbnRmKCJPUF9USU1FT1VUIFRBSXxSRUFMVElNRTogcmVzICVkIChleHBlY3QgLTIyKVxu
IiwgcmVzKTsKCglwcmludGYoIlxuLS0gd2FsbCBjbG9jayBzdGVwcGVkIGJhY2sgMyBzZWMs
IDEwMCBtc2VjIGludG8gdGhlIHdhaXRcbiIpOwoJcmVnX2Nsb2NrKCZyaW5nLCBDTE9DS19N
T05PVE9OSUMpOwoJd2l0aF9zdGVwKC0zMDAwLCAmdGhyKTsKCW1zID0gZG9fd2FpdCgmcmlu
ZywgNTAwICogTVNFQywgMCwgMCwgJnJlcyk7CglwdGhyZWFkX2pvaW4odGhyLCBOVUxMKTsK
CXByaW50ZigicmluZyBjbG9jayBNT05PVE9OSUMsIHJlbCB3YWl0IDUwMCBtc2VjOiByZXMg
JWQgYWZ0ZXIgJWxsZCBtc2VjXG4iLAoJICAgICAgIHJlcywgbXMpOwoKCXJlZ19jbG9jaygm
cmluZywgQ0xPQ0tfVEFJKTsKCXdpdGhfc3RlcCgtMzAwMCwgJnRocik7CgltcyA9IGRvX3dh
aXQoJnJpbmcsIDUwMCAqIE1TRUMsIDAsIDAsICZyZXMpOwoJcHRocmVhZF9qb2luKHRociwg
TlVMTCk7CglwcmludGYoInJpbmcgY2xvY2sgVEFJLCByZWwgd2FpdCA1MDAgbXNlYzogcmVz
ICVkIGFmdGVyICVsbGQgbXNlY1xuIiwKCSAgICAgICByZXMsIG1zKTsKCgl3aXRoX3N0ZXAo
LTMwMDAsICZ0aHIpOwoJbXMgPSBkb193YWl0KCZyaW5nLCAyMDAwICogTVNFQywgMCwgNTAw
MDAwLCAmcmVzKTsKCXB0aHJlYWRfam9pbih0aHIsIE5VTEwpOwoJcHJpbnRmKCJyaW5nIGNs
b2NrIFRBSSwgcmVsIHdhaXQgMjAwMCBtc2VjLCBtaW5fd2FpdCA1MDAgbXNlYzogcmVzICVk
IGFmdGVyICVsbGQgbXNlY1xuIiwKCSAgICAgICByZXMsIG1zKTsKCgl3aXRoX3N0ZXAoLTMw
MDAsICZ0aHIpOwoJbXMgPSBkb190aW1lb3V0KCZyaW5nLCA1MDAgKiBNU0VDLCBJT1JJTkdf
VElNRU9VVF9SRUFMVElNRSwgJnJlcyk7CglwdGhyZWFkX2pvaW4odGhyLCBOVUxMKTsKCXBy
aW50ZigiT1BfVElNRU9VVCByZWwgUkVBTFRJTUUgNTAwIG1zZWM6IHJlcyAlZCBhZnRlciAl
bGxkIG1zZWNcbiIsCgkgICAgICAgcmVzLCBtcyk7CgoJd2l0aF9zdGVwKC0zMDAwLCAmdGhy
KTsKCW1zID0gZG9fdGltZW91dCgmcmluZywgNTAwICogTVNFQywgSU9SSU5HX1RJTUVPVVRf
VEFJLCAmcmVzKTsKCXB0aHJlYWRfam9pbih0aHIsIE5VTEwpOwoJcHJpbnRmKCJPUF9USU1F
T1VUIHJlbCBUQUkgNTAwIG1zZWM6IHJlcyAlZCBhZnRlciAlbGxkIG1zZWNcbiIsIHJlcywg
bXMpOwoKCXByaW50ZigiXG4tLSB3YWxsIGNsb2NrIHN0ZXBwZWQgZm9yd2FyZCAzIHNlYywg
MTAwIG1zZWMgaW50byB0aGUgd2FpdFxuIik7Cgl3aXRoX3N0ZXAoMzAwMCwgJnRocik7Cglt
cyA9IGRvX3dhaXQoJnJpbmcsIDIwMDAgKiBNU0VDLCAwLCAwLCAmcmVzKTsKCXB0aHJlYWRf
am9pbih0aHIsIE5VTEwpOwoJcHJpbnRmKCJyaW5nIGNsb2NrIFRBSSwgcmVsIHdhaXQgMjAw
MCBtc2VjOiByZXMgJWQgYWZ0ZXIgJWxsZCBtc2VjXG4iLAoJICAgICAgIHJlcywgbXMpOwoK
CXdpdGhfc3RlcCgzMDAwLCAmdGhyKTsKCW1zID0gZG9fdGltZW91dCgmcmluZywgMjAwMCAq
IE1TRUMsIElPUklOR19USU1FT1VUX1JFQUxUSU1FLCAmcmVzKTsKCXB0aHJlYWRfam9pbih0
aHIsIE5VTEwpOwoJcHJpbnRmKCJPUF9USU1FT1VUIHJlbCBSRUFMVElNRSAyMDAwIG1zZWM6
IHJlcyAlZCBhZnRlciAlbGxkIG1zZWNcbiIsCgkgICAgICAgcmVzLCBtcyk7CgoJd2l0aF9z
dGVwKDMwMDAsICZ0aHIpOwoJbXMgPSBkb190aW1lb3V0KCZyaW5nLCAyMDAwICogTVNFQywg
SU9SSU5HX1RJTUVPVVRfVEFJLCAmcmVzKTsKCXB0aHJlYWRfam9pbih0aHIsIE5VTEwpOwoJ
cHJpbnRmKCJPUF9USU1FT1VUIHJlbCBUQUkgMjAwMCBtc2VjOiByZXMgJWQgYWZ0ZXIgJWxs
ZCBtc2VjXG4iLCByZXMsIG1zKTsKCglwcmludGYoIlxuLS0gbWluX3dhaXQgNTAwIG1zZWMs
IG9uZSBDUUUgcGVuZGluZywgd2FpdF9uciAyLCBzdGVwcGVkIGJhY2sgMyBzZWMgYXQgMTAw
IG1zZWNcbiIpOwoJewoJCXN0cnVjdCBpb191cmluZ19jcWUgKmNxZTsKCQlpbnQgaTsKCgkJ
Zm9yIChpID0gMDsgaSA8IDQ7IGkrKykgewoJCQlpbnQgYWJzID0gaSAmIDEsIHRhaSA9ICEh
KGkgJiAyKTsKCQkJbG9uZyBsb25nIGRsOwoKCQkJcmVnX2Nsb2NrKCZyaW5nLCB0YWkgPyBD
TE9DS19UQUkgOiBDTE9DS19NT05PVE9OSUMpOwoJCQlpb191cmluZ19wcmVwX25vcChpb191
cmluZ19nZXRfc3FlKCZyaW5nKSk7CgkJCWlvX3VyaW5nX3N1Ym1pdCgmcmluZyk7CgkJCWRs
ID0gYWJzID8gbm93X25zKHRhaSA/IENMT0NLX1RBSSA6IENMT0NLX01PTk9UT05JQykgKyAy
MDAwICogTVNFQwoJCQkJIDogMjAwMCAqIE1TRUM7CgkJCXdhaXRfbnIgPSAyOwoJCQl3aXRo
X3N0ZXAoLTMwMDAsICZ0aHIpOwoJCQltcyA9IGRvX3dhaXQoJnJpbmcsIGRsLCBhYnMsIDUw
MDAwMCwgJnJlcyk7CgkJCXB0aHJlYWRfam9pbih0aHIsIE5VTEwpOwoJCQl3YWl0X25yID0g
MTsKCQkJcHJpbnRmKCJyaW5nIGNsb2NrICVzLCAlcyB3YWl0IDIwMDAgbXNlYywgbWluX3dh
aXQgNTAwIG1zZWM6IHJlcyAlZCBhZnRlciAlbGxkIG1zZWNcbiIsCgkJCSAgICAgICB0YWkg
PyAiVEFJIiA6ICJNT05PVE9OSUMiLCBhYnMgPyAiYWJzIiA6ICJyZWwiLCByZXMsIG1zKTsK
CQkJd2hpbGUgKCFpb191cmluZ19wZWVrX2NxZSgmcmluZywgJmNxZSkpCgkJCQlpb191cmlu
Z19jcWVfc2VlbigmcmluZywgY3FlKTsKCQl9Cgl9CgoJcHJpbnRmKCJcbi0tIGFicyBUQUkg
d2FpdCArMjAwMCBtc2VjLCBzdGVwcGVkIGZvcndhcmQgMyBzZWMgYXQgMTAwIG1zZWMgKGV4
cGVjdGVkIGVhcmx5KVxuIik7CglyZWdfY2xvY2soJnJpbmcsIENMT0NLX1RBSSk7Cgl3aXRo
X3N0ZXAoMzAwMCwgJnRocik7CgltcyA9IGRvX3dhaXQoJnJpbmcsIG5vd19ucyhDTE9DS19U
QUkpICsgMjAwMCAqIE1TRUMsIDEsIDAsICZyZXMpOwoJcHRocmVhZF9qb2luKHRociwgTlVM
TCk7CglwcmludGYoInJpbmcgY2xvY2sgVEFJLCBhYnMgd2FpdDogcmVzICVkIGFmdGVyICVs
bGQgbXNlY1xuIiwgcmVzLCBtcyk7CgoJaW9fdXJpbmdfcXVldWVfZXhpdCgmcmluZyk7Cgly
ZXR1cm4gMDsKfQoK
--------------3TWbxuUAqYLdTnSo60gJsvpT
Content-Type: text/plain; charset=UTF-8; name="tai-test.log"
Content-Disposition: attachment; filename="tai-test.log"
Content-Transfer-Encoding: base64

Ny40LjAtcmMxKwp1aWQ9MChyb290KSBnaWQ9MChyb290KSBncm91cHM9MChyb290KQpUQUkg
LSBSRUFMVElNRSA9IDM2OTk5IG1zZWMKCi0tIGJhc2ljIGZ1bmN0aW9uCnJlZ2lzdGVyIENM
T0NLX1JFQUxUSU1FOiAtMjIgKGV4cGVjdCAtMjIpCnJlZ2lzdGVyIENMT0NLX1RBSTogMCAo
ZXhwZWN0IDApCmFicyBUQUkgd2FpdCwgKzMwMCBtc2VjOiByZXMgLTYyIGFmdGVyIDMwMCBt
c2VjCmFicyBUQUkgd2FpdCwgaW4gdGhlIHBhc3Q6IHJlcyAtNjIgYWZ0ZXIgMCBtc2VjCmFi
cyB3YWl0IGdpdmVuIGluIFJFQUxUSU1FLCArMzAwIG1zZWM6IHJlcyAtNjIgYWZ0ZXIgMCBt
c2VjIChpbiB0aGUgcGFzdCBmb3IgVEFJKQpyZWwgd2FpdCAzMDAgbXNlYzogcmVzIC02MiBh
ZnRlciAzMDAgbXNlYwpyZWwgd2FpdCAzMDAgbXNlYywgbWluX3dhaXQgMTAwIG1zZWM6IHJl
cyAtNjIgYWZ0ZXIgMzAwIG1zZWMKT1BfVElNRU9VVCBhYnMgVEFJICszMDAgbXNlYzogcmVz
IC02MiBhZnRlciAzMDAgbXNlYwpPUF9USU1FT1VUIHJlbCBUQUkgMzAwIG1zZWM6IHJlcyAt
NjIgYWZ0ZXIgMzAwIG1zZWMKT1BfVElNRU9VVCBUQUl8Qk9PVFRJTUU6IHJlcyAtMjIgKGV4
cGVjdCAtMjIpCk9QX1RJTUVPVVQgVEFJfFJFQUxUSU1FOiByZXMgLTIyIChleHBlY3QgLTIy
KQoKLS0gd2FsbCBjbG9jayBzdGVwcGVkIGJhY2sgMyBzZWMsIDEwMCBtc2VjIGludG8gdGhl
IHdhaXQKcmluZyBjbG9jayBNT05PVE9OSUMsIHJlbCB3YWl0IDUwMCBtc2VjOiByZXMgLTYy
IGFmdGVyIDUwMCBtc2VjCnJpbmcgY2xvY2sgVEFJLCByZWwgd2FpdCA1MDAgbXNlYzogcmVz
IC02MiBhZnRlciA1MDAgbXNlYwpyaW5nIGNsb2NrIFRBSSwgcmVsIHdhaXQgMjAwMCBtc2Vj
LCBtaW5fd2FpdCA1MDAgbXNlYzogcmVzIC02MiBhZnRlciAyMDAwIG1zZWMKT1BfVElNRU9V
VCByZWwgUkVBTFRJTUUgNTAwIG1zZWM6IHJlcyAtNjIgYWZ0ZXIgNTAwIG1zZWMKT1BfVElN
RU9VVCByZWwgVEFJIDUwMCBtc2VjOiByZXMgLTYyIGFmdGVyIDM1MDAgbXNlYwoKLS0gd2Fs
bCBjbG9jayBzdGVwcGVkIGZvcndhcmQgMyBzZWMsIDEwMCBtc2VjIGludG8gdGhlIHdhaXQK
cmluZyBjbG9jayBUQUksIHJlbCB3YWl0IDIwMDAgbXNlYzogcmVzIC02MiBhZnRlciAyMDAw
IG1zZWMKT1BfVElNRU9VVCByZWwgUkVBTFRJTUUgMjAwMCBtc2VjOiByZXMgLTYyIGFmdGVy
IDIwMDAgbXNlYwpPUF9USU1FT1VUIHJlbCBUQUkgMjAwMCBtc2VjOiByZXMgLTYyIGFmdGVy
IDEwMCBtc2VjCgotLSBtaW5fd2FpdCA1MDAgbXNlYywgb25lIENRRSBwZW5kaW5nLCB3YWl0
X25yIDIsIHN0ZXBwZWQgYmFjayAzIHNlYyBhdCAxMDAgbXNlYwpyaW5nIGNsb2NrIE1PTk9U
T05JQywgcmVsIHdhaXQgMjAwMCBtc2VjLCBtaW5fd2FpdCA1MDAgbXNlYzogcmVzIDAgYWZ0
ZXIgNTAwIG1zZWMKcmluZyBjbG9jayBNT05PVE9OSUMsIGFicyB3YWl0IDIwMDAgbXNlYywg
bWluX3dhaXQgNTAwIG1zZWM6IHJlcyAwIGFmdGVyIDUwMCBtc2VjCnJpbmcgY2xvY2sgVEFJ
LCByZWwgd2FpdCAyMDAwIG1zZWMsIG1pbl93YWl0IDUwMCBtc2VjOiByZXMgMCBhZnRlciA1
MDAgbXNlYwpyaW5nIGNsb2NrIFRBSSwgYWJzIHdhaXQgMjAwMCBtc2VjLCBtaW5fd2FpdCA1
MDAgbXNlYzogcmVzIDAgYWZ0ZXIgMzUwMCBtc2VjCgotLSBhYnMgVEFJIHdhaXQgKzIwMDAg
bXNlYywgc3RlcHBlZCBmb3J3YXJkIDMgc2VjIGF0IDEwMCBtc2VjIChleHBlY3RlZCBlYXJs
eSkKcmluZyBjbG9jayBUQUksIGFicyB3YWl0OiByZXMgLTYyIGFmdGVyIDEwMCBtc2VjCnJj
PTAKWyAgICAwLjA0NjY1MF0gcmN1OiAJUkNVIGxvY2tkZXAgY2hlY2tpbmcgaXMgZW5hYmxl
ZC4KCg==

--------------3TWbxuUAqYLdTnSo60gJsvpT--
