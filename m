Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550197;
	b=lDJqoEpSZPy0bC68Z8ESq0voeoEkj9jb9WxeV5qcROzy8env21VKQhsTq/cEl/uqywKT
	 8FsOpW5usr9VTP6XcPk2KYF1ifIowidGz/qO8zXpABXHHlrtshunvzwaZkLDj4Mqv0+jY
	 nJz1yVHDw5fhVLj2mZwqVb7FP63oA/leGqsXsyfANYooODzJKNuxUcDde6d6s1HxgJ1tZ
	 l78jEqZLi4pb5gq/LxrybTIoaf9EN46QUYHLf8tU9eryPI3roCfnVPLujCL/zFFSsQM+d
	 QpvltUh9I23Ifv94DmoS8K2URo/iITBACe5h8Qg5P3NCR/bu/aV5WvMcTJlbotv5dpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2yjNWt41t0hXaghW7GMw9hGw+40wSAAETqj9T3FACkc=;
	b=AMCCCmf/coUmyCLVbFCy0zFRaXAyCINONf9qB5hLG29PSBiHXKMOFZIzbqcYhfsoCgFk
	 wkzAeV/jNtE5WLUdYD7njYBUwstU9e2RJXgj7oZAvGXhIviDORFWBVIJ/poKYCrCAGhjg
	 wuWiCZP2nk+865l2dDjwL+4lA07BLlC7WJSuCUGyiT1hTj8vTuCDeMoS7EgFwL3cmbDqN
	 GcqEJkgNEI6PartX1pVHgJpTsiB0YE49FdoWvecLznyv3XpRBeucGyfZZGenYlKmxyL2e
	 SBiScR56A+f3YjtegVrjfBFxToU4XaLNEZwWuBDyO9QSDrZnbugVvQ7MU5YMHr+zH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SOKYudNy;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9599606A32C
	for <linux-api@vger.kernel.org>; Thu, 17 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9599606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SOKYudNy
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so979695eec.1
        for <linux-api@vger.kernel.org>; Thu, 17 Dec 2026 15:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797550195; x=1798154995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2yjNWt41t0hXaghW7GMw9hGw+40wSAAETqj9T3FACkc=;
        b=SOKYudNy532RBsBU1LrmEWMIMLhILD81OayR1KlM3KThE3pg81poqEAk28J04bJ/QB
         t80oYuBjGdjLPuJFdpL0tjO8O071S3gt5ZGb47Uw3oKT3Wd8XwyEAptf5+bi4jgPjtxL
         LCxv0KQtsYnM7TXKeKn/PzoqpPL8Pt4ZmGtblEOaO5YkN/10PbrCLUQ++8gYLjLmd/Vx
         dlQmDqs2ZjlJYJ/2sFvSFA228Y48orlrIAyLIBw718zr9nJnT/fiWCEG4WXF1rKjP1dp
         jgZTSZz7BXrrvEd317HRE9ZIwgi28o5UWev19VID8rtFhd3LWveiVD91RUF1cfUoKdGN
         cbaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550195; x=1798154995;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2yjNWt41t0hXaghW7GMw9hGw+40wSAAETqj9T3FACkc=;
        b=umCEWKZN4lyJOX8co6lrhLO/s/ev6Oa1ednwjpIaKDubJ8jQ3eDh1olwWMhIRIr6k+
         vBt4HqOcwTUrsr5f/mnJAZen5IXi/2l0RbOxOnW+ko6tNs1QLlZqo+NCn6/T2q1AUpCN
         AIwmRkfO3gJwXK37y/KCQHGBiQiKT/zutI1dhXTl9XYih4pOEU3ydIHj6RrUfib1NsiT
         5fmRLjHeSTmpN3t87sP36feQZpCzVzlCxYG0vlJ0vT4ohgR7cBQtXlSQ+J49ZdIcVlXi
         SDxroEzIhwVvK0fLn2hX2KwF7UeKcUYYkGzQuX5Pl0oO5ejbMMvT3dEMcV4r8tM2Wsn7
         r0Ig==
X-Forwarded-Encrypted: i=1; AL+hErG8emG5s7AFy5HnHWIVgRixfYX3Bb0139xvZ8wI14e9BK3I7TY5TyKqp1eWJeAmborX/S3OXbrzNrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8GPcwB5llfRreNt4WZiHUse9yObIyYdfBPuzNb9F3CfhK/sZR
	aAX7FLQ8wsDOSQYs5d7YOpiTTaTuMBC9WjBR/+pv936XkUWZfMGTNkuUBa0BC9npI2Y=
X-Gm-Gg: AZFdTZda8eTdlhqRKoTWDDsm95a6Gv4dYFnOOmyQE9sSJnUqMRzs6MgY6osOM61G4LE
	GTrH99O0XORl5DEa2jfTEgLHANsMFRAFTuCExwxVeOAqha6kAotyzqJVvzXtGhOotLWrWdIuoY5
	Wh/8F8LLwHJ1jFffxz5gFy9/KPvX0EXy0zM+sHqPSV3iSOf2cZ32BmqqDcjb7lHOtQ7iSmPQXVq
	gHulmy7XKNfNAkfOFCpwMwhQdYBNV0fSqFFlLgwStakFpcgZPpEow1F2+90ngX9Jgs4hOXaOQHy
	59RPIg2AuFbhD3v8AJh9Cia7iSC6JiC+/1v7mTwjivghZVE4OKT1TQKbQmDZj4nV+sYFEMkN/h5
	K9dw7psKhqvPB8XbZCZd/FBqep0qGbhLoUMLZguR2sy2VWq6R+twhUipEFbnddoyYPMOg6gnHLM
	npAAjy8jQ/8PtKllZdyUcE+zWNw+WzUaEi0dCsRTu0xyZraPtQkRA4bRPsI5eM+CyWmS4sFLJn+
	TQRhJNs/rTJoQ4pzwA8VlqPZINA7pQtnqcTLr5qLGhDP3S/U3Olvipxq47rFUI/prXZElM8hqXV
	dZsLSfgyPKvM4jrOVSw+pLIIRHc34LeRwqwPcaWbLwNrBvp9gKO9N31bAPAe4zeM4gWdFUJ5ql0
	aSm6uw9augH44sWEE8qnoLjiphhNmnWA8CL/rOzWi43QnUncTvKgkrNnBgY5qYgG0MPNW1us=
X-Received: by 2002:a05:7300:7244:b0:389:acac:40f1 with SMTP id 5a478bee46e88-38a7264cc68mr4609459eec.29.1797550194582;
        Thu, 17 Dec 2026 15:29:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm22517728eec.5.2026.12.17.15.29.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:29:53 -0800 (PST)
Message-ID: <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
Date: Thu, 17 Dec 2026 16:29:53 -0700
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
From: Jens Axboe <axboe@kernel.dk>
To: Mateusz Guzik <mjguzik@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
 <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk>
Content-Language: en-US
In-Reply-To: <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 8:58 AM, Jens Axboe wrote:
> On 12/16/26 7:48 AM, Mateusz Guzik wrote:
>> On Tue, Dec 15, 2026 at 08:18:34PM +0100, Christian Brauner wrote:
>>> On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
>>>> On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote:
>>>>> So yes, I do think io_uring is the right interface for this, and your
>>>>> refactoring is certainly useful for the last few io_uring optimizations.
>>>>> Not strictly needed, but they do get us further.
>>>
>>> I don't think it has to be one or the other. Multishot waitid makes a
>>> lot of sense for anything that already runs a ring.
>>>
>>> So I'm fine with having both. Both can easily sit on top of the same
>>> code and report the same thing. IOW, the claim/finish split goes in once
>>> and the system call and multishot waitid are just two ways to get at it.
>>> That's how sys_waitid() and IORING_OP_WAITID work today.
>>>
>>>> Thank you, so so so sooo much for trying my series and deciding io_uring
>>>> should be the home, I have one short question tho, what about rusage? Have
>>>> you tested/accounted for that? Since it seems you've got a better rig(s)
>>>> then me :)
>>>
>>> waitid_batch() always collects rusage for every child and there's no way
>>> to turn it off. Rusage needs to be opt-in in both.
>>>
>>> For the system call it can just follow the model where the array size is
>>> determined by userspace and we have a reasonable cap in the kernel.
>>
>> I don't know if there are real programs where this helps and I'm not
>> going to argue otherwise.
>>
>> I'm going to argue that the first order of business is removal of read
>> locking in the waitpid path and whatever further work should build on
>> top of it. Note this would also help the new machinery. Worst case,
>> whatever new code must make sure to not get in the way of removing said
>> lock acquire.
>>
>> Everyone's favourite workload of building stuff does have the following
>> characteristic: first call to waitid & co after fork finds there is
>> nothing to reap. If the call is blocking, the wakeup finds someone to
>> reap. This can happen on all CPUs in parallel leading to quite a bit of
>> contention on tasklist_lock when paired with fork and exit paths.
>>
>> The first iteration which typically does not find eligible processes
>> justifies taking tasklist_lock for reading. Even then, actual reaping
>> requires a write lock.
>>
>> While the fact that the lock is global puts a ceiling in scalability,
>> the read -> write usage pattern exacerbates the problem.
>>
>> I have not seriously looked into this in the Linux kernel and it may be
>> there is nasty stuff making it complicated.
>>
>> However, chances are decent this is solvable with a per-process (not
>> task!) sequence counter updated on every reaping, reparenting and
>> whatnot in lists the caller would look at. The fast path should be able
>> to reliably walk the list and "consider" all threads without resorting
>> to taking the tasklist_lock at all as long as the counter did not
>> change.
>>
>> This is my $0,03. I am not signing up to doing any work here.
> 
> Promising idea imho, I'll take a look at that.

OK, so I did that, and ran some testing too. One interesting fallout is
that the mutex of the percpu allocator in mm_init() is the limiting
factor for a plain fork(). That's kind of sad, honestly. Taking a look
at that separately, not included in the below, just worked around it
with vfork()/exec

Find the mix of patches here:

https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git/log/?h=io_uring-waitid-ms

A wait takes tasklist_lock for reading to look at its children. Each
fork, exit and reap takes it for writing. With many CPUs, a workload
that makes and reaps tasks spends most of its time on that one lock.

This series has two parts. The first part removes tasklist_lock from
the wait path. The second part lets io_uring reap many children at a
time.

The kernels
-----------
A is mainline at 7.4-rc7 and later, commit d74658b96e25.

B is A, plus for-7.5/io_uring, plus patches 1-13:

  1      Add signal->wait_lock, a spinlock for each process.
  2-9    Take that lock where a child or a tracee changes: fork,
         exit, release, reparent, ptrace attach and detach, and
         exec. The lock that is taken is that of the parent and of
         the tracer.
  10     A wait holds ->wait_lock of its own process. It does not
         take tasklist_lock for reading.
  11-12  Preparation: pidfs_exit() can run with interrupts off, and
         release_task() is split into a locked and an unlocked part.
  13     A task that nobody waits for releases itself when it exits.
         It did that with two write acquisitions of tasklist_lock,
         now it is one. This applies to threads and to children of
         a parent that ignores SIGCHLD.

C is B plus patches 14-21:

  14-15  Helpers: free a batch of pids, and get the CPU time of a
         thread group once for accounting and rusage.
  16-17  Split release_task() and the wait helpers into a claim
         step and a finish step.
  18     Add __do_wait_batch(). It claims many children in one
         scan and releases them with one write acquisition of
         tasklist_lock.
  19-20  io_uring helpers for the next patch.
  21     io_uring multishot waitid reaps in batches.

Setup
-----
AMD EPYC 9754, 2 sockets with 128 cores each. The test runs in a KVM
guest with 128 vCPUs and 32G of memory. Each vCPU is pinned to its
own core on one socket. Guest memory is bound to that socket. The
guest uses 3.2G at most and has no swap.

Each kernel ran 8 times, in the order A B C. Each data point is a
10 second run. The tables show the mean of the 8 runs.

"k/sec" is thousands of operations per second. "sys" is system time
of the full guest for one operation, in microseconds.

The children share the mm of the parent. Thus the tests measure the
cost to make, end and reap a task, and not the cost of an mm.

Syscall results
---------------
                              k/sec               sys
                          A     B     C      A      B      C
vfork + waitpid(pid)
   16 procs             218   255   254    73.3   59.3   59.6
   64 procs             190   231   230   302.7  226.0  224.6
  128 procs             235   293   290   301.2  236.5  238.1

16 children per proc, wait for any
   16 procs             240   282   282    94.8   84.7   85.7
   64 procs             213   258   257   293.5  242.8  243.3

thread create + join
   16 procs             372   372   373    35.4   35.1   35.2
   64 procs             302   413   424   190.8  132.5  127.8
  128 procs             310   427   429   202.4  142.7  141.7

vfork, parent ignores SIGCHLD
   16 procs             342   358   356    54.2   44.7   45.1
   64 procs             269   322   322   223.5  159.7  159.8
  128 procs             315   396   385   228.0  170.8  172.2

Job server results
------------------
32 procs. Each proc keeps 64 short lived children in work and reaps
them. "idle" adds 2000 children per proc that never exit. Mainline
has no multishot waitid.

                              k/sec               sys
                          A     B     C      A      B      C
no idle children
  waitpid(-1)           212   251   252   229.3  201.7  200.7
  io_uring waitid       218   259   264   225.5  197.4  185.5
  io_uring multishot      -   241   240       -  213.6  212.0

2000 idle children per proc
  waitpid(-1)            24   104   104  1773.2  450.7  458.3
  io_uring waitid        25   106   105  1653.5  438.1  447.5
  io_uring multishot      -   211   226       -  240.6  224.7

Summary
-------
B against A:

- A parent that waits is 17% to 24% faster.
- Thread exit is 37% to 38% faster at 64 procs and more.
- Children of a parent that ignores SIGCHLD are 20% to 26% faster
  at 64 procs and more.
- System time for one operation is 10% to 30% lower.
- With 2000 idle children per proc, a wait for any child is 4 times
  faster. That wait looks at all children. In A, all procs do that
  with tasklist_lock held. In B, each proc holds its own lock.
- 16 procs that only make threads do not change.

C against B:

- The syscall results are the same. The claim and finish split has
  no cost there.
- Multishot waitid with idle children is 7% faster.
- The other results are less than one standard deviation apart.
- In this job server the children exit 20 usec apart, so one wakeup
  finds few children to reap. A load with bursts of exits shows more
  from the batching.

The standard deviation is 1% to 6% of the mean at 16 and 64 procs,
and 10% to 16% at 128 procs.

Testing
-------
- A stress test of wait4 and waitid against fork, exit, reparent,
  ptrace, stop and continue, process groups, exec from a thread,
  and ignored SIGCHLD. It ran for 180 seconds on a kernel with KASAN
  and lockdep. It passes, and dmesg is clean.
- The pidfd, clone3 and ptrace selftests give the same results as
  mainline.
- The liburing waitid and waitid-mshot tests pass.

All done in a 128 cpu vm, no bare metal testing done just yet.

Known change in behavior: a wait holds ->wait_lock with interrupts
off while it looks at its children. Before, it held tasklist_lock
for reading with interrupts on.

-- 
Jens Axboe
