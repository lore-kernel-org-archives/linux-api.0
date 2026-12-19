Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700877;
	b=WOm5Uieegiho4hT6suh97FyLFxu2sW7rjG9WNkPJkb3QBKRLEOnRAms++JYbI94/umPp
	 XZSWfdwbGFH7jSmtve+SlIEMs51EkIbsTF2eVqCzR0AjFRXQe5dVqS51JFQTAtXibZhym
	 wk+TpC8wolOcnljdq5xYBdsnukFCwgw1wk04FWN91yJNMqZVB4+wtOsM4cBGtkK+FFYzh
	 S28sMx05eEQkU4pal1AXnwt9tRwLFcst3ErHGL8vF6GAMUk/wxUrCRFA3p3bCcY7ieSJW
	 qGQd/KTJ+mtuaD+y1Yz5x1FB9fQQ3yr91NhQXyE2OG3wWQGFZwXrW6D74phc6ZVABxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700877;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Eari/qR2xLPFO9jMuWPOKBTkrE3ef0F7RQhphj7aDZ0=;
	b=L97Ssi1mqNmDw5BghFVSziIW93Zem+AXgk+DEs8gWZ3sIm1ZiEk/okayEUtXHN9RIv1f
	 oeTIlktZBCL5eBVBvptFrsxRWNfgEM1DbdJ3LYSrWHxllhaONjlAXDuzihE7UdbexT90/
	 B1KNVf628ArhYoVjJ0JPgzucdHZMOcSqfJ1u23v2B0tKvflhUy3rRYYuLoXyCiAfa6p62
	 xN05qGS66ua5W1oKyf+YMwojus+FpRJ18s0tfTtrXl6W5xM2QUIv5j6SLVY7N6Knvfu0r
	 9YiNdt6NjfCQ3o+hz+OkqeLQU96BCbr/dnmrGIk+Kyf3jEZNbuGAZBd1y2HMimMranA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ny7650AF;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD3E606A336;
	Sat, 19 Dec 2026 17:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD3E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ny7650AF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:From:To:
	Content-Type; bh=Eari/qR2xLPFO9jMuWPOKBTkrE3ef0F7RQhphj7aDZ0=;
	b=ny7650AFTieChUUiMqKdWOizNcN1WlZ6PlfmF4ikgmnWAqhrZ5B5Q3VDAuNKtY
	D2+Jx13xuJ6Qr8/iNArSVGEf16lP5+juwbGrg5Q5iSxs6dol1lczSoaY9psCQiRV
	FrMmG9zF+Cc0kxzJsbjkMQveRz64zUUgGCs2+YyX8hqx0=
Message-ID: <bc9ad44b-d1bb-4665-b3d3-990690c3b726@163.com>
Date: Sun, 20 Dec 2026 01:19:58 +0800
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
Subject: Re: [PATCH v14] exfat: add EXFAT_IOC_COMBINE to append a file's
 clusters to another
From: Shaopei Zhu <shaopei_1012@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>, Sungjong Seo <sj1557.seo@samsung.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Matthew Wilcox <willy@infradead.org>, Andy Lutomirski <luto@amacapital.net>,
 David Timber <dxdt@dev.snart.me>
References: <20261201203802.1008792-1-shaopei_1012@163.com>
In-Reply-To: <20261201203802.1008792-1-shaopei_1012@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PSgvCgDnQhq+vCZrQM0dMA--.15103S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW8Xw4fZFyUCF4DXryrWFg_yoW5JrWDpF
	WFgw1rKrykJr17Crn2van7GrWFvrs3Ga43Jrn0q34rZ3WYgr1Iv348Kw4jga9rCw4xZr1j
	vr4Fqa4UW3sIgFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UY0PhUUUUU=
X-CM-SenderInfo: pvkd01phlbiiirs6il2tof0z/xtbC6R-CUWsmvL-9qgAA38

Hi Namjae, David and all,

Following up on the exfatprogs discussion [1], here's why we have
two files to begin with and what we save by combining them.

Our mobile app uses timestamps to match gyro and accelerometer samples
to video frames for stabilization after capture. It also needs exposure
timing and rolling shutter readout timing. We want users to be able to
copy just the video and still adjust stabilization and horizon leveling.

Our MP4 muxer writes video independently of the sensor recorder. The
app expects a trailer after the MP4 boxes. We don't know where that
trailer starts until the muxer finishes, so we stream the sensor data
to a temporary file on the same exFAT volume.

   Recording:  video.mp4   [MP4 boxes ...]
               motion.tmp  [timestamped sensor and exposure data]

   Final:      video.mp4   [MP4 boxes][padding][sensor trailer]

The application handles the format and alignment. Once the destination
is fully written up to a cluster boundary, EXFAT_IOC_COMBINE transfers
the source clusters without rewriting the payload. The application
then unlinks the empty source.

I tested v14 in an arm64 Linux VM with 128 KiB clusters and I/O limits
of 90 MiB/s read and 30 MiB/s write. For 128 MiB of simulated video and
a 16 MiB trailer, the medians of three runs were:

                                     copy_file_range    COMBINE
   Append and cleanup                     553.05 ms    19.25 ms
   Device writes during that phase          ~16 MiB       2 KiB
   Extra space before unlink                 16 MiB           0
   Total stop time including writeback      5.256 s     4.720 s

Most of the stop time went to writeback in both cases. With a smaller
trailer (about 152 KiB), copying won: 5.05 ms vs 14.27 ms for append
and cleanup.

A muxer that accepts asynchronous metadata can avoid a merge entirely.
At 60 fps with delayed sensor batches, median frame submission latency
was 25.18 ms when waiting for each frame's metadata, 2.63 ms when
batching it in one file and 2.70 ms with separate files. The ioctl
helps when the two files already exist on disk.

These tests used synthetic data and real filesystem operations, without
a physical SD card or production muxer. All 33 runs passed byte-for-byte
verification after remount.

David, the multipart download case could also fit if the parts meet
the alignment requirements. I haven't tested that workload.

[1] 
https://github.com/exfatprogs/exfatprogs/pull/412#issuecomment-7870916582
[2] Diagram: 
https://github.com/exfatprogs/exfatprogs/pull/412#issuecomment-7870921673

Thanks,
Shaopei

