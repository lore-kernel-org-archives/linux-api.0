Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603052;
	b=r0ISBKMhfu5GnzfLiVAoVfdPDA5+Ck1/SXs0XJaM5w4fhuLH8DB4DAF+TRoOzizIO2v0
	 8tEZeR8fqI7UB8hlZDW8E5x128ZlBDJ9A0J36hqhtvt7cuj61zezRVWnb0i+xJevBeLNq
	 dX/8MHmbbG6q3iFejPCYIjU6n6zZfSPsoCEmhNAUMzdadbXNX5mE7rWuzk708RUQzBcbB
	 sMk+UNI5ii2xPB30RflHRVtILSLRPsCG7Lw5sFkLAC4khOCqhlI21O5M81xE2N6inR9B/
	 JOUyllonJEVupVl+QSwC74YjQytVNYgpryLMfXB/D/M6gxSNBsrp9Es04kO53X5sdpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mg77Ly2V2BXPOS04TohcmHS58QF7RN7OZYS7s5fEyrg=;
	b=Kkva+rCHu3m9Mf9AzILH0sgdQafBM3wCsZy3Jb/hlqmCkN7uKwRZpcEvNh2TOYK72699
	 9ykTSAK0GPtcspX4aDWGRvK2527xDGAcE75Pm+zDOYF5WRVpxYy13luNMOLzmFvRSI12G
	 /kFnF4EhxGmId9vp6l/xYPo4T0JJ5JEmH4qMKiiCDfUvyWYgGW0WDvt5/EFpkQRgcdSJY
	 jZjr/WxQ2jlrWVgIzlAo1nyN5xzgTC5BkJg5e1zEfgW4ZBjtDcnqnKIEk+s4C5khpuoM1
	 uhAVGWzP6kYxCjbcfdc+Ls+k4e+Am1qr5rXD1TSbTp0iys5CM3S5wAvkVwmODE/SLzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yYbJeYxo;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6214F606A32E
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 14:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6214F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yYbJeYxo
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so5692837eec.1
        for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 06:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797603050; x=1798207850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mg77Ly2V2BXPOS04TohcmHS58QF7RN7OZYS7s5fEyrg=;
        b=yYbJeYxomh3j8OUVb8OL2G55ycWQZAuWaM2sNpLRsXSLVmlVdBoG+Yt1rL++gVDsm1
         9DiLocAWvBU4wqk0dL81kvoonNp1rp/te6YE0fnKFXYHEX+XrE61UlZ/t/ODv9oQCPyJ
         MabQGgHH11hYXNFz6oUBIL4zXMd7v0ufcMqb/H9tqo7LeIRoWU/rpqhPCfAeI7aZkYfy
         pYOxJWmgw67yWRhWMf00MjHO1HRrnOsTgezMw11ZL8KnIea971nR6HssS/qaEdQhnEmY
         Dx6Ky8Jj4SvBpnK9diD80yRF280s1zoGjTAKSWOgD5pdPyefIuzTQw4saCMNHJDgcG4X
         tw7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603050; x=1798207850;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mg77Ly2V2BXPOS04TohcmHS58QF7RN7OZYS7s5fEyrg=;
        b=hNaI9m4SwDgioTOk9Y2FHd1w/H++cgRAekCcxGjWluPQZ8z8Dk6hcUTyawbXWPQgUT
         OJGwkmJ+NOpTDJe4jnPdjVnXZ5m6WqsQHqv076TPopuQom0WIERa+JFf/8EfRVDUG+9n
         P71wxSTBP5aVr3OXKVLU73QVHPMGzbmbb1UyCm6EbugbMEYDrhzu4yHtXhYi25cp9XF0
         OM+td+MpFKiNOQg+0PCFZdBZ18s4nqt/jriLbmhDKpHRzEaHgHhNun2EOp36eWDvrFKC
         5xwYt3DJutLpbc7qse8MKPycQxaY40N9E7bldiRlIJ3z6mCvDH+SchWg4TwJfphysSR5
         CDVA==
X-Forwarded-Encrypted: i=1; AL+hErGPm4HM9N31FsfnDe7j0++TnyeqLZt2BI7UN440VEIy/Cb0kLSJZpcYdmTMmTMZxl8HciqwKf6krxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+uFjg8OtHNOk/hYOV6fuEV0NYM5wWaLM1W2sS6PpMUPIO+7Vp
	i1x0MWYbXI+thHq25xIY5PZIQiYc+20uT8iRa0w3AbBbgYVc6/3eRgrvQReYQZzgm0A=
X-Gm-Gg: AZFdTZe7ucuQ1RHa1wYbPXOPn2mILa+3xWR8t/ll3t1IX+v6m4wje/eibYVlwLgcXeS
	7jj9BLLny6ONtAgMmchRGGBdq3DHtGnMBMCuHyhAHc6qT6V60kKzQ/sIyhYsv2iD3aK+O2ak0UP
	ViFIHRoCUw6Aj9aHym9X3iLKrtxwWrvOjxhmLVq9vicSzHsXdI6b7ZmdTP8thHCfDK2Ycyxg6yl
	ue+BpmcwJOGUDxbdI/2T5ccU0FcEK+Fm592nNlq9rGUSFm7HYjZljTQpuO/nzu1liPx3xPWic8h
	ajkBxkdzedZScpBLS1tN04eddA7wswiila2nB5SOpLNJpMx7iZKKBw2kJG0bWiut2LK91qFZGa2
	Yb82BoLyFDx1bg+GvbHI7/PV6jsFpJ9pb0lLpetOyFB8GYD6FfRK6NOw5hAFfkIU+hr2PhwmycS
	41L+jP8DXnBfS2yYdILKRfKlejhwG0xXC95HtAu99cGCErBuua2SOOlgLFOvhM1GpwI+Ar1y/pX
	ry2meG/sV9iC5Ns0KSufsv7k3Ze585M8BgIAxwIIs7QU2+6YoroAPEj8/w0mj/F/liaPae9ufx7
	ky2yswq4R7DWEiO/9quZ9mr86hq5ydPKxmAtm7LnmtuP+Cct5P8hDZ5EUhPPUSUzybj/i5JSSLS
	HWFLKdk8kbxk5bZ+9lt8GNzELJr3Pga2/3+GtuWn2dV4WEqv29KQG0u8jwvYx2JNQn6zWwA==
X-Received: by 2002:a05:7301:9f0a:b0:38a:59bd:592d with SMTP id 5a478bee46e88-38a71e52a83mr7751936eec.0.1797603050235;
        Fri, 18 Dec 2026 06:10:50 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm28622625eec.15.2026.12.18.06.10.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:10:49 -0800 (PST)
Message-ID: <ab266018-f1ff-4a13-8dda-b52a214f2526@kernel.dk>
Date: Fri, 18 Dec 2026 07:10:49 -0700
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
To: Mateusz Guzik <mjguzik@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
 Bradley Morgan <bradley.morgan@linux.dev>, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
 <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk>
 <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
 <CAGudoHFf5ed7R=t7XR1-BLB0DUYkv5d4_Hj=DFRxTWz7S9nj7A@mail.gmail.com>
From: Jens Axboe <axboe@kernel.dk>
Content-Language: en-US
In-Reply-To: <CAGudoHFf5ed7R=t7XR1-BLB0DUYkv5d4_Hj=DFRxTWz7S9nj7A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 6:59 AM, Mateusz Guzik wrote:
>>> Promising idea imho, I'll take a look at that.
>>
>> OK, so I did that, and ran some testing too. One interesting fallout is
>> that the mutex of the percpu allocator in mm_init() is the limiting
>> factor for a plain fork(). That's kind of sad, honestly. Taking a look
>> at that separately, not included in the below, just worked around it
>> with vfork()/exec
>>
> 
> That's a known problem I ranted about at length. It has some
> experimental solutions, but the work has stalled.
> 
> See https://lore.kernel.org/all/CAGudoHHeqvtK83ub1FPuc4JYk4XMxPM+Es=Pp3V0Zq-EKGBs5A@mail.gmail.com/
> 
> You can probably add this to get rid of the bottleneck for the
> benchmark purposes.

Didn't care too much about it, just worked around it with vfork()
instead. Separate topic, and didn't want to nerd snipe myself on that
front.

>> Find the mix of patches here:
>>
>> https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git/log/?h=io_uring-waitid-ms
>>
>> A wait takes tasklist_lock for reading to look at its children. Each
>> fork, exit and reap takes it for writing. With many CPUs, a workload
>> that makes and reaps tasks spends most of its time on that one lock.
>>
>> This series has two parts. The first part removes tasklist_lock from
>> the wait path. The second part lets io_uring reap many children at a
>> time.
>>
> 
> The seqcount idea did not work out?

It did, but it only helps to answer the "is there anything to report"
side of it, reaping still needs the lock. Did try it and tested it,
didn't gain anything on top for my testing. Hence I didn't include it in
the series.

If we want to reap without the tasklist_lock we'd need to exclude the
write sections that do a basic EXIT_ZOMBIE check followed by an
EXIT_DEAD store (eg reparent_leader(), __ptrace_detach(), the leader zap
in release_task(), de_thread()) to avoid a  double release_task().
That'd either be a cmpxcgh swap of all of those, or a lock. And the per
process lock was a much smaller change.

With that lock in place, the seqcount look on top of it benchmarkred the
same here. In a 128 cpu vm, vfork+waitpid at 128 procs runs at 289k/sec
on master, 379k with the series referenced above, and 378k with the
seqcount added. With the per-process lock, it's entirely uncontended and
hence there's nothing that the lockless path saves on top of that.

-- 
Jens Axboe
