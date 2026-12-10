Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937592;
	b=DAeVpFuqLEaKMQBStxQ8C12eS2Y2mOE91SXuKy1evQRpnlRPDFUy1zj4BQFziDSzgp38
	 kcvlHegroEm0l/VGwRzD42VZerM9SabX9vFyO1eDkW8vEN+tYb/J9LxSJXTMIQtOOyhza
	 BKy3N9J579xbQYqno2cyLc4uWEm7qjSG78BoM4SBXMlsBR75Bt3FVoT44Vdop+woQHQhH
	 rmYbP1beSxt0hX312T7CDTzaVoVwHEH76StQveSIhUnw4bwq/z8RKRBtbqs+JJHlq72T+
	 Zv38BZIuKo/c07TtVcDh/3goHI/cvX0TQCHXIlTA54zH/d6giFoz4l4ClT1w3VEZhBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
	b=Dz9Tc3/lL3L09IHyKsnbORdQ53HR7rr6yAtVrkmL8U473qlibYOInDixY50dIAxWIoAr
	 Hi+hoYIFlmSjl8zBnjpP9JfNA0u3wFdqIz3oWbhY+Sh1800dILjHSHaRPvKqKRKED1T79
	 RwP8b3264Rc9qXg/7QwZ09N53QqoT1pgASzk3eOtuIfeVJ9NAtRYbtLsbN0DBlgKic5MO
	 j94QJx7nqdT0oUdWIY5c21MVLe6T5Jviq54kD7eKUGqwymEtG3magU7Fva5ADTurKHMSd
	 OjZqMu5YiRptUx3fj9zylkZts0wprfISK0sA8aqX3w9SV2CHv0nvnrUpxP9A0hC9qaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91225606A329
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 21:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91225606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso333135e9.2
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 13:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937591; cv=none;
        d=google.com; s=arc-20260327;
        b=Y8dmaQb7P7u4VCavXR1bUjpTO8XOdeRY60EmxkrSHJ9JhQYXTE9clCmN5Mh9wFodWg
         Ddfias2r7uClwfsj5lsPZvyQ39KYdsHdXpkPE2zV1yz3ayJQt/mAnzXcLoItlfGedlr8
         AapZgEuSE8Hw3MzHHo+hfFhJ1q0eEjlbQj82Je+qc7vvfbVwhOfMWIhnPY+dZHNqwbBi
         RCYJ/60dFZTkxrTS5Tl0taPU1KTDwhw/0hcWA8VPyMQifSrIED+8dmhGryIEcOzJ0IXD
         c+HBg14zfnUQX/AC/lPhIqDCAm14k309wAOSJlfgvvfYF6UihegkutTxuXp9HzOO/cbG
         k18g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        fh=aneTPld5WV2skSabDgO6lczTWsblw8QM3j0+1ZSqlaA=;
        b=a/AuwcV4C6XpsYyuOwyN+KZzr++lW2hM01Z/9AIehv0P4VJwRcR5F6N2Xbk6GS2WlW
         h3Pi8TEauWfsk8jQfFu7HCVDpj1ntNRGhC33uQ4MhgsRIRPerL4NYcEbQVAoYt3FUTb5
         1M6Uh/G22OWjhvVCB8JvoPEwYAGuvgnKYVKft/fGDtaAVl0E9/twlvSxVyLTeoI5dMvD
         aA9q6fUp8bEE4EE9iszZMppacINlZ87hwGRTETCT+d84BZe5P4YwP0NEqxh2qamR64Y7
         0KBYIK+GfkVKv1XoUEf8tJpUI/9IQUmr8FrhxmShrq4QLF8t/JVV2DRddLx75kt2ix8q
         T0dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937591; x=1797542391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=XQZL3EOwN1ysXu9Qt3oyr8vSzTMAQVLn7QSwrvwjlOSVqFd1poF3ozn4MavMvz3ZoJ
         0EsXiF/mC5gt2Sp5TIqOU4oBfS7w5gixjtwzeAM3s8xKQA3tZlhxv5JkAvQl/g5cSkeg
         3shyR5zaOPH6LKpYdp/egAIUNDhFQX2Se3+rrFccXCp9Nmod5/bUT0TSRdppi3MGwBlO
         6SpWhkbArmLYr6fX1xYCBUbtm3yZd0AGqlIvTG677LHZQmQOAJ2DP0e/qIWnrtgKRS5n
         GDKcwdPx6+RmX/S8TBcvte1UQ9NoseSb6+5ewYunQ8ox31f2WpiS6s2yOOjPAEaRq9gE
         SrnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937591; x=1797542391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=WUsY1ekg4VUjM1lgs40VKNHLK9t29iAEzhqGnXj4WjkTNei55IWma0iAcvhKEWGkq8
         j507xk0TCKqxJi1L/9ZKiVKfSMJyyCHrK7w7mEUChqpW1tNN/S63tJ3QaxRq05FZjtfB
         /RpIeuZYB+8lreX3zSgzdJjRfZzx4rp5UXgQIZ8rroA6Coa6dcncTfz+PL9+/ZWVRY6G
         2+C1NYiHEAN7mxFYj/sUazNQLPtkIoL+FC//ueRCCmK+YurnAb+5UJPWUycm3fO/2Y7V
         M/TgIx4BB2coqIxC6mahrAHwMstSBpzhaCxcq/wDPSqUS2VIBzi2CyqdCsRFhtSnKE8L
         zP7A==
X-Forwarded-Encrypted: i=1; AL+hErFSZ2wxCRmdOObKRTs7/6IZ4xmsDOZgF8IK55D6Rd5vMvFw9zZ5mPM4fgwMsYhOo6G9ztwZ0APjsbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zvqj2cKpR54RQwDLg+MFtBzSqJNv/23WGOVemuFa9BPvzf2z6
	63vXYWGzWFG1b4AkdTW1gwYXEVA8VgKuyP0iBpyILjFuTFg6iigmaGYUjYfBMW6FjWyi8smbggp
	1Ix6tG8JaY6iHKN4vX6gAx5Hl83ZZnZi4nT1WLn5G9WdutlrmtBzxW1U=
X-Gm-Gg: AZFdTZc1bdpG7iqyy/GNO+7u6h4+HgA3bH6zw5Wqjwoyzj8MadFsrkjI7JyVq/9B1gG
	8QxIB0r2+euIDkRgldABCJWpz9dodjQaQ1fxdOPIeGAcdAr9q39JAilYUOHDJL3B9FKP1z+eXoX
	vj3U7XebPo6ZgRs2dyzsLb+EI7kpZXeVr1GNGcUkWM4+2QDRhGHLCzhtZQ6qEn5r8G3Vuc0ktr+
	5OikXehNbF2fc5F/tN7cIqS4KkiZnlcikb+Ja84OLgYyyRsBn2J/Y0gWFnb90saunXsC4x6EIdw
	3ZM1sNq/4DmVQL7rF+6CfXkOpuMx2cHm1Ajbkmq2Q9J7Jo8L2uFLpWf7FB8IwqLHmKbhlJ7wQTY
	rVVayHArTf05Sbz10HTtPl34kR3dePe/x397iC89mBHhFQxTNGTJUncs3bEn1IimWogrRp0wuHe
	HsbrkVQf1sCa35TyrszstqEKGo+uEmtlJFULzUFIFHLs6NSV9F4IUkYV+AkI4LL0AIXxR0Bo/H6
	Orq6CyywzyMmLNZBWp2r4MT2gIkvzcPdsfjIXTCIHIc1gJEM3b0oIQnZIF0NndMZFVdQNcg454=
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id
 5b1f17b1804b1-4bc279fdd3amr11000565e9.7.1796937590409; Thu, 10 Dec 2026
 13:19:50 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org> <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
 <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
In-Reply-To: <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 13:19:38 -0800
X-Gm-Features: Aa3M54qRPIYIu7CCymqXbUPG3MIA5Mv4VkGdTywOCwmiVFHqvLKnd4ULa8FFjWY
Message-ID: <CANDhNCqB2dmF4sHE1gY3peFVUBJwQ_ed6NpJy9p1BgiLTA=6Ww@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:51=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
> On 26/12/09 12:56PM, John Stultz wrote:
> > This may be a little more complex for applications to utilize. As it
> > seems to require them to always have an async design around the task
> > being stopped on a fault (potentially even after UNFREE was called)
> > and having the userfautltd thread to id the buffer and do the re-fill
> > (or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).
> >
> > So I wonder if it might still be useful to have some return value from
> > MADV_UNFREE to signal pages had been discarded?
>
> I don't think this is too difficult to add.
>
> ...but the migration of entires will delay the call return.

Not sure I'm following this bit, I assume it's the cost of actually
evaluating whether each entry is still there or not when marking
UNFREE?
I'll let others with better context comment if that's a problem, but I
suspect its not a major dealbreaker as the old volatile ranges had to
do a similar iterating over the range.

>
> And never written pages would be reported as a lost page (does it
> matter?)

I don't think so, you have to re-fill either way (or intentionally get
zeroed pages).

thanks again!
-john
