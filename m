Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849814;
	b=kpwMHycEUbjKKqm2CRoghJKTzvwCz512yR7O62Pc8lR/pL2vqb/SzAg9j6N+vXUL5SjG
	 k7k/njrc2clZhaWJgU0XtDozjxFhJgSei+4QFZuDjEvmo4iPzP4cvVOdJOdjqn6mjzPZw
	 MaZMMMKaVMJklF4X9XjPq1OyWNl3VPe2w9wENFWOVw/LgoXarp8Ynjv6VRXlUXBKo6KqF
	 TPRDYSo+C7NBVyZYWOtQfGcr7yFzJGHatvu345dXxw+iXNrCmlev/NRvOj5dU6TfiNNNo
	 f4MBU46+Ywg9CBfFIB4c+EBvLilZmf5U5LdCxigm6KsPZYTA0/Ue6trjK/O4Z2MXEpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
	b=JAHxKJtp4yDBHfnsEGDPb01Zq8yf46zSKjPHGWPBTNPyMG7YBnosunt6FMT5Kh/benJz
	 s8GhPQbtPgzcaWbARZQjRhCU+njuKcNCp0LWjd+r68qB4R3yP070vQpCYTCUZanZ2721N
	 Jvm8v4HGHDo0orSbEePmiWonPbG7OY2675u3w/RBtJER6ZJOV2pDcEU6uBKaiR90Y8qXK
	 bqvjwqFtlPn8rgr0hILQBNvtupu+b8Gz0kN+rY/uhABvfbMP9NHa/qnPM3jelHFwFpo2V
	 XzprkCPZRZRf9P8D7+Jwr4tEph3oSwnNn04wXLnvkqpVX4d+iJbUKYOWQ0yE46UbZJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82117606A325
	for <linux-api@vger.kernel.org>; Wed,  9 Dec 2026 20:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82117606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so1128012f8f.1
        for <linux-api@vger.kernel.org>; Wed, 09 Dec 2026 12:56:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849813; cv=none;
        d=google.com; s=arc-20260327;
        b=hOW3tcSJcSkj5bOovfscSNgbqCBHNu7AJ2ngnRUzgRTl28AubFT/++YhM4/dCychNj
         3PIX5AKspcpe7bUDuuLnURQxwL0vcJ8ILnxZCKoiBb0uK7bQGR0gq4079FYBHbLpkdRQ
         W4RD0V08fRUH/GDPg2cbjbYKicns6MR+sSq6hs73idwjMDlK6taiggzjZjSC0f8FM+1e
         VXKiIf0vywKATUlX7cmJFcoa3UH3UKCV/wv+qv6OIY9qHMYfk/sVjPb+pFhurcLPWR8e
         KjSgvFpiCT9v/fWwJ/bd/P+T5GVJEmeMVcA6JOrveQMPc2SPK3niRTadT11tMnt7VuF1
         tUKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        fh=GFg1M+oP4vSBqgWnEt48hiP3yVOt46z5IKn/b70RQCw=;
        b=b9BKEm7fIZGxXQo+k3emo3SqKwmU/kNEwcr9RBGuPc3dtn1rkjeACJvHm2eJ0QWwDy
         Q51gQmjoZ5e3zhdkf/a3R6eUCB5f6I4NF5XWythQAPEDbr0YKPO5T97VnoReLRrlFQZk
         Hn3a4EXK+gZ1UmGoWBeSLw1mwU6HoqR2eMJf2LmyktbkWkfUoJB62UPu7X4uNGYD92r+
         nO3hxCbFr795tuDeKoeKiF89lD9urphkiV7yoLaJ1p/79ZnQadIs7EeIJZiPi1YqaxHW
         NubbnnbCH6Tz/UxlCNX3QwSkEPC8QQo3yLgo9BpJ4byGtcEq0ERCwqssNU5lYiSTVbEd
         xXbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796849813; x=1797454613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=jHK6K7WjmKDY7jUX4WSmarFmoJfbZbhWBshNKTX+wTkDfiF5Fc1TPV9OOllRMwNrRL
         q18BXETi07dgHbWWGaEl7AKMZKxHq9XOeDK2OicyheGxDWi7T3FD7Yzm18QqrMm0H+1f
         /i19odcr2Kprm9YOc2Pc7yiMZ7cuCw+RZ3BvIHbBCvYE5yE0gx/1/Q3u3jKxNWrcjNoS
         F9L/TvFW0Q4gDiDOfPEkVo3qXOFr7WuoLPSbxVvfgI3LqCwQ+WDZa4L/tLL+T59i2Lyl
         GuMm3OzT+WIJQjhrDa+irwaVyxKp47rsAkJbuKWpR5pR0e1FTXmv/Pkz5HKnQOdoOP/Z
         gcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849813; x=1797454613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=THp9zV5+5GgBejufxtULhgoG8HVZJH87cZY6g81y781WoYu2sxQd7UIehQFjd/P+qV
         fX7Ta5BDVZtuOV8tHo/GV8zXFHfaEoKHWI26PbD9CSD85GeSGMZQIbxL+71tkJWh24Yj
         sbv5/b80gpmZXx7H4dWkCgVhGUjn+83QYoc0byLNnZ6PEpFCVjt5ChOvn41BAmtzVo3P
         eVsdtEzXRJXY8A4joDXs4xwWmULBRO3ujoj70+75mDiWHpO0X9/eFwwm6PQbZgvMBJRg
         yPNnT/uOKlqeRLwikUE5HG1QxCwxd3PSNmNKmU+nrZWUOZkV14J3okGs0ZmxWeXdAs+J
         ZkgQ==
X-Forwarded-Encrypted: i=1; AL+hErHGXIoU8EGSrPwLp7l2SW/MCYoaadNUJ5Gbxaf6NthbO0Q5VtofbH/00GQ3woI5+nQ4r2F9Wn9Xb50=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3KHlHdZTlMn2r3lUoh1waBKnTCQcKqpeYgD1SuqdSlq25WCx1
	mY8Av/rRYXbQmUmKqBrVNJMu4+3gLhhyzw+PODrMjNiQmILSYrDRFLSwy1CNFV7R9cWMEIvATEi
	2/8nOIrLV98di/kIpQ6M/0j9fAYQa+NVAZvtfOrU=
X-Gm-Gg: AZFdTZd9l6AVsMBI1qvq4fATom4ZLA0Vukhp0g3Glk8/p4ggVCiiPP8aPfganj/22Oc
	G4vB8k9jTwIUbCarapgl3orlobXpJhXXD3pw7OQn0/A6sFHmXKPeJeEYV7U4CY7gen/E76nFePN
	+pGJeaT827MRu9ijve36580XlaIBxrfntpjfdLd6jV/53ZK8F9aXZM3kwQiU69Zx9aavc+hSyJi
	R6mD4WL0a1VkwOoLsrmqwrTrcCFfImgwkRze66oCRX5iMv6as5zteqB5q7B1/gaKxNRQSRVOARV
	21U92eOYbtL71RzJwEff3zOMBJMIG5ZxPilRunY6fR4e9Qfo7iUgtTeqzr5i3biu0LTFoVVDiWY
	EZ1Tp4vwlZyrygQG8u/dYiW8VjvxP2/IAZ5+5sBXc62KNJwVmlNU3T/Dw2uieWeLznlvt90ofhU
	7jFnElm7RvHcJN9kVK3XoHqdF9OrITNAF0/OJbV+matjQ1fs3Cl3/JgNB+EudeHQ97HOWrktoTB
	zTLUuu4CnnujYcMxvbLrsuNwkAAZnbg1Yuv6ekUlJ3dWsNaz0fk636B2ODz9Cz7QMiPc0J4nqg=
X-Received: by 2002:a05:6000:4b06:b0:4b7:75cf:37fc with SMTP id
 ffacd0b85a97d-4e047fedb77mr7690642f8f.52.1796849812470; Wed, 09 Dec 2026
 12:56:52 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w> <20261209183228.1312235-1-liam@infradead.org>
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
From: John Stultz <jstultz@google.com>
Date: Wed, 9 Dec 2026 12:56:40 -0800
X-Gm-Features: Aa3M54qQSDL843Tl_WeqcR2vmInQQ3twCF1P94l5iJdM2U9sVP8VZAR3Lkmoxgs
Message-ID: <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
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

On Wed, Dec 9, 2026 at 10:32=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
>
> The volatile ranges RFC [1] wants a cache to be able to give buffers up
> to reclaim and take them back before use.  The replies pointed to
> MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> MADV_FREE today is to write to every page.
>
> This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed

Very cool!

> yet.  It marks the folios dirty, which reclaim already checks, so there
> is no vma flag, no vma split or merge, no TLB flush and no change to
> reclaim.  Pages that are already gone can be found with userfaultfd
> missing faults.

So, my involvement with volatile ranges was about a decade ago, and
the userfaultd work was just landing back then, so forgive some of my
ignorance!

I suspect it might be worth adding some extra explanation here on
expected usage with userfaultd, since a source of contention with the
old volatile range series was around the different semantic modes it
might provide so that userland could know if it needed to re-generate
data.

Initially it was just a binary return value when the range was marked
non-volatile (UNFREE here) if the entirety of the range was in-tact or
not. So applications knew if they needed to re-fill the buffer before
they used it - lets call this the "simple" method..

Then folks proposed an optional "lazy" method where you didn't
necessarily need to mark a volatile marked range as  non-volatile, you
just used the range and we'd hit the task with SIGBUS if it traversed
a discarded page. From there in the signal handler the application
could mark the range non-volatile (which still would return that pages
were discarded) and re-fill.  This method seemed very useful, but also
was also pretty complex to explain and seemed to give reviewers the
most pause.

It looks with this series, working with userfaultd would require the
common usage be closer to the second lazy method, as (if I'm reading
it right) the UNFREE doesn't seem to return any detail as if a page in
the range was discarded.

This may be a little more complex for applications to utilize. As it
seems to require them to always have an async design around the task
being stopped on a fault (potentially even after UNFREE was called)
and having the userfautltd thread to id the buffer and do the re-fill
(or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).

So I wonder if it might still be useful to have some return value from
MADV_UNFREE to signal pages had been discarded?

That might widen its use for folks who are more comfortable with the
"simple" method managing things on a per-buffer basis rather than the
more complex page granular "lazy" method.

Though, I may be just reading this wrong, so apologies for jumping in
with a very out-dated and foggy memory!  Either way, I'm excited to
see efforts on this sort of feature continue and very happy to see
others make progress where I couldn't.

thanks
-john
