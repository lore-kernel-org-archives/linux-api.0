Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350459;
	b=LYQAdbzpKLm2ra/mPVboTlrexLJg8uNPtQEGqoEQB64oUWBC0LP4ywrr21897TdBUHB5
	 Hja9TJKtmyjRqWcz3YBK2ma9yxAu+3BekVPi8L72dxBikKAr94JTD4iZ8UMej1ySgfVm/
	 5WUI7v7p3HEHxYBVRn66AvMjjBGZuan80gs7WUvmaz6laGxgFbAyx59kAk1VA6+32sgA7
	 rY6CtQFwTLnP0t9Ht4FRSpI8ZQk93WFYYUaeB1RRrhi32cpyZ/Gb6kuKJ3GLOCJqYxd2R
	 lqQXP2dNvWqTck0z+hkeGiomAJcyLUcO8K21GliR90EgNyHGJayviyRdnORmcQ3zmgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KQ+BU+jSUhWYIRHEw/SSBE+k+vSQEV51YBPJsrlo3fo=;
	b=mwKOGalxtkU1wNUaHRBoLi2E1LhyB332xYf/cRrMC9k/BsdmdftBPBSpfXVy0EVXYbgx
	 OwTijx/5G1ncRYuSJUKuSlyGvIr5A50g1F4UiFfDDYTROnwj1etnhycSPYJaHWFdlOys/
	 TrOvJoiTm5+mBwvShQDapVocbYKKJcD2+6KIAKpcERNheYABKs0qtZRIfiaX83mXe5eKg
	 2G9FzVvwJqK0AqR+qU6wv7lvwoC7gEHDF18HOWLvbOzgsMFIGOoe7JDHmVxiwpfeOopxH
	 iAe+QF9ZJdQLNJPwVGuCH7uk+6SzyYKHV09FtsBCh21Mi7bE9A3AifPRLP+tRxkfnPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MXzHSnKD;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB52606A31D
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 16:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MXzHSnKD
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-53ec2cc397aso485865b6e.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 08:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797350457; x=1797955257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KQ+BU+jSUhWYIRHEw/SSBE+k+vSQEV51YBPJsrlo3fo=;
        b=MXzHSnKD1WsNWz4/De/MGw47mXk9QkXhrG3k14JfBMv9txea8uuRrtdnpperTKurcR
         9F/Etiuojpyrw6k+ERWJx7unyYujHOf3aenmbMvbDIFuNhHPhXQAt8WFkQK9vC5NikZo
         jei7LK080t6dpE0iVEWaNm/YkpUTUUcWAD55e/IF8zSo1sUjKl4uIR5RmACvJXXFy3OY
         tMfcIL3vXWYQu7dBqBiE70wAbCjHB81Zlc9Dup/+Ia6o0PhplAQ7013WbelEnywmDoUg
         ylEIIqRWAH2ReUatpI3kSowA8IMbyrby5CHSVEpNHe2EjAIXFKt+LhAmOMlZ1J11z1BT
         DRlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350457; x=1797955257;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQ+BU+jSUhWYIRHEw/SSBE+k+vSQEV51YBPJsrlo3fo=;
        b=a+N2bXht3MEr4i6josDrQZ8x/303ImJqvKjnELwcxQjSPhNFZMNdszt/UWZF/QKRHW
         L8DB0AIZMXIDSjtiH3d9cVKXp0PBiB2A7k8+rPQt4PjUaU6EYXINcyAyg5V3xQ+/lsgB
         Dt+uQCvW+4+KlIgqCpcHve3RgVjCWaMn43dT3eDygHi9+wskSFog6qVF+bD+VbkO0hLA
         R7BKwmSmnUySBBV9cRfwx1oBgUnlBlWZ3YlfYUDiqBbjStBog/6v+bEVMsWYTFUlpnCy
         mO9sVLB6G+a5r0cf6nbN5Q8zRIy+r3tczVEUcduFxYd8pt7mBE0ID0j/NQjJDxRi5umO
         RUiQ==
X-Forwarded-Encrypted: i=1; AL+hErGTklId1g43niaCfjJseWO/PVTod2n/c/ZuPNccqNw7wnWTt6f5yRlWlmAGYOEoQnGvQ8Q7NWRBGMw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fO+mKKDnstYqfaStHbWAzD54Of5HZi/ktP89A69Es7cmuMObg
	XIQpZEyk0EDoWiVijeM9pnlaPdhK07lyH/r0RE607eCZxQQR5h/3rrWM93BJdyh4BH0=
X-Gm-Gg: AZFdTZc9fCordA76ESpjDKpcKE9MK3DiNPmSX52o40STqMN4TEAyy8w7PQ7eLKuyNZR
	dVrYsmyNMIX0EmZbckw4LUsP3/rpqBU4vs99hjfpLnenLtSc+1GlVcRvmZIP4lfvWy+8cYaLpY/
	wACASqKSiBBU1y1dkHP23nIrxjFGQDaZuxeF7uxaSRNItnl+Cd4xGfSW5EKZhN16vqqevUJynEV
	Vw2G+5clVksqFRPm8mJ0rTFmVZKujMEaOGwwrSyzKoeZ0ReunmppMOXIlAXKQwXoVstI9IBCqDq
	t0Yxig9KRmU/kG9HIh6PFOUG7xVs3ByKAI9i63uQXNh9q4yhUcdH5pnf15URZd91xYi1lcHoRxH
	DPovzwl0lxQ+qxkmaYNc2aWBGyUKt6Ggv8xwAn7sPZWPlR1cC3HlcmGHiPjFJTiXtvQ0JfzSHIY
	uzrBAKWTeE4GA5zA/MSWtjk206s/5ykitwDWVNZNU0o7FciHUGecHXGB7E8pWERb8RA3nxebyCR
	SGxMKMgKhmjtOPGEEYy5NgW1ORAL0oUt3JchE70QF13kklOrt/KWfQ9J/55rv98SWGLTqrif3Xs
	8KAY1fJkYxGbgc4tltKMvOVGFnC9e3m4W+6H4MQYN58xoGAry924fHCh9uPgXkA1ZRmsNBzt2rb
	FbM30yQUn3jeSr5GDPsEIBG50axJ7v0k/HlvsrrskIl26C84=
X-Received: by 2002:a05:6808:5395:b0:4d6:90d3:e183 with SMTP id 5614622812f47-57fedd409aamr9774695b6e.44.1797350457084;
        Tue, 15 Dec 2026 08:00:57 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm1494568b6e.12.2026.12.15.08.00.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:00:55 -0800 (PST)
Message-ID: <90b914fa-663f-4e37-a318-0e4cb027cd59@kernel.dk>
Date: Tue, 15 Dec 2026 09:00:54 -0700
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
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:19 AM, Bradley Morgan wrote:
> Thank you, so so so sooo much for trying my series and deciding io_uring
> should be the home, I have one short question tho, what about rusage? Have
> you tested/accounted for that? Since it seems you've got a better rig(s)
> then me :)

It supports rusage, but if you want that with your waitid with
multishot, you need to use provided buffers for it to have a space to
attach it. multishot works with a CQE32/CQE_MIXED ring as well, but then
you don't get rusage. So yes, it's all there.

-- 
Jens Axboe
