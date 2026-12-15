Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329999;
	b=Z4KkES9q0VjRCELj4OVTkQ1f+y3XlYRU4PGK4ODi1WEKJ3pB58b0qjcVvbFxjhuGmrwE
	 QFUY00HVOHI9EpHLU8W7Jjh14G6wCOZH4XX/NyuSPjmSXB1/eYNzaJJPMoWc3+toi/lrA
	 QFMaMDjdXVO//66y4H94Kf/YFGGJgFwji7xwqkbmlSheHOmRxU6pPiHfFIA0fHHwXTXHW
	 CT2UWOMgS9q1QVlNwcTtmnz7BHktKHPtBNgvTrPGDQnEHCH00VjUDWw6yfHEaZwI5p2v4
	 dfurQK6rbUfoQKWVb7yxv6dI2z2/iBymlmFBIkllrhYiVCfnZb+Lgzq9XBSoB9he2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329999;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2CJeYdxEZl0tvdRAtqOaz/GVsH7MX5QUTtkSqxRPMYI=;
	b=CXfQ8BsYU9ZYfOpidkFhfvZE4Znr+atIz5h/ipwhE8kxGn/eOFTBs4ZEgMkZKGXLqDu/
	 ABJHc5Q+Jx1QcwuYjuoSO/W1JGf3sM0oM8bYLPd+4YzhPyUIORqmM04LW/+EyRoEmtjcS
	 hXKI0SatsECVHuY/mJn4GllvWVv0s9X6DLI3g7laUhWXB0lVSRg6PNsPaKRqBv0Xi2U0B
	 6dcXQ8JLP7eRWDxZacSqvk/0mt7ixA22+Gpe4ubBgbEAQcGbEO7rCjN+XVNPnNqE0tv4Y
	 tLcc0DOLJh4hAFF7Sbt/sfniYp4580d3jPBgXiwQVZ88tXuOl3bRAJFg/ESCdJauCog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qJ19276H;
	arc=none smtp.remote-ip=95.215.58.186
Received: from mta1.migadu.com (out-186.mta1.migadu.com [95.215.58.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1C0606A31D
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 10:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qJ19276H
X-Envelope-To: linux-api@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=d5Z+knjGWh4AipZhTHL3R37fWsTZDrmY72/E+Mmptu4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797329996; v=1; x=1797934796;
 b=qJ19276HbNJDaXyA53cEKgdOXRpqul/qW0a2CQQ7OgiD+0kO9LG8jBdZopWLMrS3gj61YQes
 NAdFc3ZpAUxymo6ng9Ms61sQE3WN0PmA9VNWehFH691L3N2172hteKaett4VJLlmIGhDVO73Nuo
 DE26CUDoHMUMi3a1v243VnyE=
X-Envelope-To: linux-api@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 403deceadd42fbb4;
	Tue, 15 Dec 2026 10:19:55 +0000
X-Mizu-Trace-ID: 403deceadd42fbb4
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 10:19:52 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Jens Axboe <axboe@kernel.dk>
CC: brauner@kernel.org, linux-api@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, oleg@redhat.com
Subject: =?US-ASCII?Q?Re=3A_=5BRFC_PATCH_0/8=5D_exit=3A_Add_NANA_-_Not?=
 =?US-ASCII?Q?ification_Aggregator_for_Nested_Activity?=
In-Reply-To: <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev> <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
Message-ID: <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote:
>Hi,
>
>Took a quick look at this, because my initial gut reaction was "this
>should be done via io_uring". So... hacked something up, as multi-shot
>with io_uring is the obvious candidate for this. There's a branch here:
>
>https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git/log/?h=io_uring-waitid-ms
>
>which has 2 basic steps:
>
>- 3 patches on top of my current devel branch, adding multishot support
>  for waitid.
>
>- Then on top of that, your 4 refactoring patches, and then a few
>  io_uring patches again on top for taking advantage of that.
>
>That leaves us with 3 different things to test:
>
>stock   master
>1-3     + per-pid hash fix, multishot, rusage
>all     + exit.c claim/finish refactor (Bradley Morgan), batched reaping
>
>and then I tossed in your waitid_batch() as well, so we can compare.
>Those come further down after the initial test.
>
>All was run on my test box, which is a 2x AMD EPYC 9754, 512 CPUs. And
>the tests were run in a VM: 256 vCPUs, 251G, each vCPU
>
>Test case
>---------
>
>A fake job server. Each server is one thread that first starts N long
>running children that never exit, then keeps W short jobs running for
>20 seconds: when a job is reaped, a new one is started. Jobs exit as
>soon as they start, so jobs/sec is how fast a server can start and
>reap. Jobs are started posix_spawn style (shared address space), not
>with fork().
>
>The long running children are what makes reaping expensive: they are
>ahead of the jobs on the children list, and they are what a waiter by
>pid has pending requests for.
>
>Scenarios
>  A  1 server,   16,000 long running, 256 jobs at a time
>  B  1 server,   16,000 long running, 4,096 jobs at a time (bursts)
>  C  32 servers in one process, each 4,000 long running, 256 jobs
>
>Modes
>  sync          blocking waitid(P_ALL), one child per call
>  batch         blocking waitid_batch(P_ALL), up to 128 children per call
>  iou-pall      io_uring, one waitid(P_ALL) request, re-armed each time
>  iou-pid       io_uring, one waitid(P_PID) request per child
>  iou-ms-buf    io_uring, multishot waitid(P_ALL), provided buffers
>  iou-ms-cqe32  io_uring, multishot waitid(P_ALL), state in 32b CQE
>
>With more than one server, each waits for its own children only
>(__WNOTHREAD). iou-ms-* need patches 1-3, batch needs the nana kernel.
>
>One run per cell. Six to seven users were logged in on the host during
>the runs. A second run of all of them were within a few percent. It's a
>stable test.
>
>Throughput, jobs/sec
>--------------------
>A: 1 server, 256 jobs
>                    stock       1-3       all
>  sync              1,940     1,984     2,040
>  iou-pall          1,877         -         -
>  iou-pid           2,003    27,110    26,715
>  iou-ms-buf            -    27,209    27,122
>  iou-ms-cqe32          -    27,426    27,172
>
>B: 1 server, 4,096 jobs
>                    stock       1-3       all
>  sync              1,886     1,795     1,833
>  iou-pall          1,864         -         -
>  iou-pid             N/A    27,625    28,086
>  iou-ms-buf            -    22,457    27,853
>  iou-ms-cqe32          -    22,558    27,805
>
>C: 32 servers
>                    stock       1-3       all
>  sync              6,680     5,965     7,162
>  iou-pall          7,478         -         -
>  iou-pid             N/A    61,609    60,879
>  iou-ms-buf            -   118,784   158,538
>  iou-ms-cqe32          -   124,542   160,597
>
>Stock iou-pid is listed as N/A for B and C. Every child that exits
>walks a waitqueue with a request for each child on it.
>
>The fast modes in A and B are limited by the cost of starting a job
>(~34 usec), not by reaping.
>
>Server CPU time spent reaping, usec/job
>---------------------------------------
>                         stock       1-3       all
>  A  sync                  473       463       448
>  A  iou-pid               5.0       2.2       2.3
>  A  iou-ms-buf              -       2.2       2.1
>  A  iou-ms-cqe32            -       2.0       2.0
>  B  sync                  488       516       504
>  B  iou-pid               N/A       1.9       2.1
>  B  iou-ms-buf              -      10.5       1.7
>  B  iou-ms-cqe32            -      10.3       1.6
>  C  sync                2,398     2,676     2,411
>  C  iou-pid               N/A       233       236
>  C  iou-ms-buf              -       117       6.6
>  C  iou-ms-cqe32            -       112       6.4
>
>Stock iou-pid looks cheap for the server because the cost is paid by
>the exiting children instead: each walks the full waitqueue.
>
>Time from child exit to reaped, p99
>-----------------------------------
>                         stock       1-3       all
>  A  sync               131 ms    129 ms    127 ms
>  A  iou-pid            119 ms    9.5 ms    9.5 ms
>  A  iou-ms-buf              -    9.2 ms    9.5 ms
>  A  iou-ms-cqe32            -    9.2 ms    9.5 ms
>  B  sync                2.2 s     2.3 s     2.3 s
>  B  iou-pid               N/A    143 ms    143 ms
>  B  iou-ms-buf              -     2.0 s    143 ms
>  B  iou-ms-cqe32            -     2.0 s    143 ms
>  C  sync               20.4 s    20.4 s    19.9 s
>  C  iou-pid               N/A    885 ms    287 ms
>  C  iou-ms-buf              -    209 ms    119 ms
>  C  iou-ms-cqe32            -    147 ms     96 ms
>
>waitid_batch()
>--------------
>batch is the median of three runs on the nana kernel. The others are
>repeated from the tables above: sync from stock, iou-* from all.
>
>Throughput, jobs/sec
>                         A         B         C
>  sync               1,940     1,886     6,680
>  batch             23,088    23,809   107,817
>  iou-pid           26,715    28,086    60,879
>  iou-ms-buf        27,122    27,853   158,538
>  iou-ms-cqe32      27,172    27,805   160,597
>
>Server CPU time spent reaping, usec/job
>                         A         B         C
>  sync                 473       488     2,398
>  batch                8.7       7.7      10.8
>  iou-pid              2.3       2.1       236
>  iou-ms-buf           2.1       1.7       6.6
>  iou-ms-cqe32         2.0       1.6       6.4
>
>Time from child exit to reaped, p99
>                         A         B         C
>  sync              131 ms     2.2 s    20.4 s
>  batch              11 ms    172 ms    385 ms
>  iou-pid           9.5 ms    143 ms    287 ms
>  iou-ms-buf        9.5 ms    143 ms    119 ms
>  iou-ms-cqe32      9.5 ms    143 ms     96 ms
>
>batch runs: A 23,593 23,088 23,015, B 24,174 23,765 23,809,
>C 112,768 104,924 107,817.
>
>batch returns the rusage of every child, the iou-* modes here don't
>ask for it.
>
>What each step get us
>---------------------
>
>1-3 vs stock
>  iou-pid goes from no better than sync to 14x in A, and does 27,625
>  jobs/sec in B and 61,609 in C.
>  Multishot matches iou-pid for one server, and is 2x iou-pid in C.
>
>all vs 1-3
>  A: nothing.
>  B: multishot from 18% behind iou-pid to level, p99 from 2.0 s to
>     143 ms.
>  C: multishot about +30%, reaping CPU from 112 to 6.4 usec/job.
>  Too few buffers: iou-ms-buf from slower than sync to 66-87% of
>  full speed.
>
>batch vs iou-ms-cqe32 (all)
>  15% behind in A and B, 33% behind in C.
>
>So yes, I do think io_uring is the right interface for this, and your
>refactoring is certainly useful for the last few io_uring optimizations.
>Not strictly needed, but they do get us further.
>

Thank you, so so so sooo much for trying my series and deciding io_uring
should be the home, I have one short question tho, what about rusage? Have
you tested/accounted for that? Since it seems you've got a better rig(s)
then me :)

>

--- Thanks!
