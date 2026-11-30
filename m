Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008958;
	b=w59wAFlZ+0ttJyUMWdrPf1zwhu4LkOlOOGyFRjHhVfeuKkNaLtUMFokDGZQycGCofWvH
	 fPzfUv8I/f4dYPTQst25svzcxf5GrR5cNiqf3LfoD+7OGV0fcBhvTW1CREjxoM6Y1ml+4
	 pvhkhGgrzFGzveahuP8fDmH94rH4eddoNSfsUaEQzns/3/UEzfJCfOd2DAdKKdNRqxVjZ
	 ase8RlAMR2dPoPhZOm8E1Gjr1c7bjl7Dq/RebCk0zm7FvQ8IcmH5Rwl916bM4Y50j52tW
	 RxG2dQzQ3/jpRCOC4D1tPddTo0HcnnA1u/pDZGd0gpWD1kflfzhjQbqEjA0yIsbMnGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
	b=yzvFMlt1VUNmmbl+TE9L6X9BacJ2/jOArTSKk1z4wowClMpQsCB3JdMpKmBnqV01+UMP
	 ydNUdXNKbZpuMoF+sv4uLKeLog693duN1ZoXIiEATwr33WpPdqhdTEqJGg4jbHIE6Jbby
	 Rr8laaFUBA+t9ymPjEWP6LDG5dw3Ichq6dZ8P/Y7fQwppexoQZaYQpf63SgfjP619iQ38
	 twghB7NH6ppzhRebz1nIUUTX59AXThPpbsHYZikSlOyyqlmq5QG2Mw4fxlTJ7sZhfhplk
	 l2o6zQEpCD3Lmo9P0wkqh690GMZxICB7LmgV8MJUSBIOZR1DmmIqboyjlkZgnVhP+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrKttf7x;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B58606A32A
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 03:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B58606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrKttf7x
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so76501405e9.2
        for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 19:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008957; x=1796613757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
        b=jrKttf7x7cV9JNzjDfywxC/Rxt+m+NNhjdiX212Q/Col9lgWHqnjZftI/BG45OeT42
         5gZpip5kpTiDaxFwLSo4spHDdCIKd6vFqHjTw4Ggg10+3GQGfJkPk63zBjgfjMvTZoA5
         tsYGoldVCvE1PrWCX5vzDHVorvXPJc/7C7L994PExWlG/5CuLyshfG4CPnXa0YaD3PN2
         UhaJFfZ81dfe1PRmd4SsWRomrbnX68ucaZsdFRFmaSqZ2Q3p+cj//6ZSUoxlbZm5rDKv
         r1qQnRzBcFEhI2YdoO6sOqHJ2CxwKu5sRlBqfvLtVX5YEwUaDxQ8xMjogFJNYUMVoips
         YpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008957; x=1796613757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
        b=MQ2633T8EXE/c89FIyW7qDcH4wTF+KtIbaOav++Z6xjNfDQRE5ESaewm1L1ALcrmK1
         elJGB7CGRtjbpnY8FRIuGVie4GJauyFBPJTeJiauBKs9801Kbe0tTScWocDl6AsN3AaN
         wK92OGQlOBi+pKOnw+G35iI9ZoZd5M4+bFqR8ixYdFWXtuPbtaoUoLf2XupYP1RE4QCc
         Ug72mHZTAI36HwrZOCPJ27ILKbZ8oRzNfG2Mzlg7PTxzxCZ34VotvVTU3s3mCVMRwVLA
         r022KaG8NUZfDjv+NxcaqFzWGVb6+AF1/5Eupd+momlHNwBfirQzuawbEh6diM7d+IHU
         F6zA==
X-Forwarded-Encrypted: i=1; AL+hErEAdMkzO6709sNKAphDMOPbvADioeZ+2gG5CARVHQZW6ZbnLMu8tdXNnStOliKcUZHi7DnNNU06JRs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b29DKeZ0YFaosdkBUBe4U70uUDXfzvWFGIzz4TR+XtTs0+meP
	WLw1ihoqQxsSSlM+eRdP0g09ubf8/7F2fhi7jqPzSOFLPbDZOtZhIuzT
X-Gm-Gg: AZFdTZfbNcfKo463Tcz2dlxjn/MwISrZ2HcqE6JJHMpulH2wYc+yH+9Ox2Vv/pMvAWH
	h9tJqbwwQ2Q528NHGsIckhR/hv83LMuhlaXU0kbXgIifUX5yTuPia8R2+/cd2Ag9BaR6ctzYT+y
	OhZscx4pRpjbt8zpDZv7V8ct8aX/gslMPtsJdFeicVm9cFV83a/ctVmngnenCOxr0nqxXTItKNi
	Fl2EyvfK/AdfUsMccQ/Wywt+3MBOPk/LyadeqUhXP6+p+JTHh1x2YrwZVR1/ollZ0g9Q/ACW2wa
	L9AdsF3YLfFUmIgHGHCx34sm86cBjiP67yx9l+FKUfdNimzIvcTrc8ATqoyB/ZPtAA6QqEkdnhw
	ePxgKQ7/8677tgo1p7hRTHhPmF/xcipfpPi0Fp/c59Hoa+iMKM860KtdfKVI18xq37lXEqdqeQO
	cRXVjRvvVT2Wkv4pnP3ZdPymC3Vq48l1HK0ZwFw5LC6RbyKXL4UxaeHMXfH77Kls9Ubwc/hzqEC
	yRGvm4R8MHkz55jLNb0tZKm3afe5aRRnLgIQzTi8RYKQEpZo23QuDXy5w0YDaO33N7IIdhpYZtp
	FVbBkoNbD0ZcZt1kHbLZ3tboFA==
X-Received: by 2002:a05:600c:4f10:b0:4a1:88de:9e8b with SMTP id 5b1f17b1804b1-4bb88807909mr712482085e9.5.1796008956584;
        Sun, 29 Nov 2026 19:22:36 -0800 (PST)
Received: from localhost ([212.73.77.104])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb884911e3sm1102537545e9.6.2026.11.29.19.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 19:22:36 -0800 (PST)
From: Askar Safin <safinaskar@gmail.com>
To: jarkko@kernel.org
Cc: aleksa@amutable.com,
	alex@amutable.com,
	alexei.starovoitov@gmail.com,
	arnd@arndb.de,
	bpf@vger.kernel.org,
	brauner@kernel.org,
	containers@lists.linux.dev,
	corbet@lwn.net,
	dhowells@redhat.com,
	ebiggers@kernel.org,
	giuseppe@scrivano.org,
	hughd@google.com,
	jack@suse.cz,
	jlayton@kernel.org,
	josef@toxicpanda.com,
	kees@kernel.org,
	kpsingh@kernel.org,
	lennart@poettering.net,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	luto@amacapital.net,
	neal@gompa.dev,
	oleg@redhat.com,
	paul@paul-moore.com,
	ptikhomirov@virtuozzo.com,
	safinaskar@gmail.com,
	sergeh@kernel.org,
	skhan@linuxfoundation.org,
	viro@zeniv.linux.org.uk,
	zygmunt.krynicki@canonical.com
Subject: Re: [RFC PATCH v7 00/26] userland: Userland containers
Date: Mon, 30 Nov 2026 06:22:22 +0300
Message-ID: <20261130032222.3688140-1-safinaskar@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <awqkft-e6Tbj7dbJ@kernel.org>
References: <awqkft-e6Tbj7dbJ@kernel.org>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Jarkko Sakkinen <jarkko@kernel.org>:
> We all have things that I like but let's talk about facts instead.

Let me clarify: I don't mean that we necessary need to have
embyotic state. I meant that we should not have time window, when
we execute code of container manager and in the same time we are
already inside container. This can be achieved by different ways, such
as embryotic state or (somehow) by atomic fork+exec.

Every time I say I like embryotic state I really mean that I want
any kind of mechanism, which prevents that window.

When I first learned about fork+exec in UNIX, I thought that this is
very ugly design. Later I learned that this is needed to adjust
state before exec, for example, opening and closing descriptors, etc.

So I started to believe that fork+exec is clever design.

But then I have read "A fork() in the road"
( https://www.microsoft.com/en-us/research/wp-content/uploads/2019/04/fork-hotos19.pdf )
(disclaimer: this article comes from Microsoft)
and I changed my opinion.

Now I again believe that fork+exec is bad design. This is UNIX legacy.

Proper design should be what authors of this article proposing. Here is
text from that article:

> While a spawnlike API is preferred for most instances of starting a new
> program, for full generality it requires a flag, parameter, or
> helper function controlling every possible aspect of process
> state. It is infeasible for a single OS API to give complete
> control over the initial state of a new process. In Unix today,
> the only fallback for advanced use-cases remains code executed after fork, but clean-slate designs [e.g., 40, 43] have
> demonstrated an alternative model where system calls that
> modify per-process state are not constrained to merely the
> current process, but rather can manipulate any process to
> which the caller has access. This yields the flexibility and
> orthogonality of the fork/exec model, without most of its
> drawbacks: a new process starts as an empty address space,
> and an advanced user may manipulate it in a piecemeal fashion, populating its address-space and kernel context prior to
> execution, without needing to clone the parent nor run code
> in the context of the child. ExOS [43] implemented fork in
> user-mode atop such a primitive. Retrofitting cross-process
> APIs into Unix seems at first glance challenging, but may
> also be productive for future research.

I totally agree with this. And this is exactly what Bacik proposes.

Note: I don't mean that I agree with Bacik's design fully.
I just want to point out that I agree with his embryo design.
I also have a lot of objections to his patchset, you can see my answers to
his patchset.

Bacik wrote in cover letter (about existing containers):
> and a task can be half way between two sets of
> namespaces at any given moment, which is where a depressing number of
> our bugs come from.

He meant here set of namespaces of container manager and set of namespaces
of container itself.

And I agree. We should not have that half-state. And this is why
we should have embryotic state.

There already were a lot of attempts to finally fix fork+exec. Namely:
- https://lwn.net/Articles/908268/ (Introducing io_uring_spawn)
- https://lore.kernel.org/all/20241209234316.4132786-1-krisman@suse.de/
- https://lore.kernel.org/all/20260528095235.2491226-1-me@linux.beauty/
- https://lore.kernel.org/all/cover.1784204592.git.me@linux.beauty/

> CVE-2019-5736 was also not a sibling process racing the pre-execve
> window: it happened inside execve() itself via binfmt_script resolving
> container-controlled #!/proc/self/exe.

Okay, my mistake here.

> CLONE_INTO_USERLAND rejects CLONE_VM, CLONE_FILES, CLONE_FS, and
> CLONE_SIGHAND, keeps exec_state->user_ns in the caller's outer user
> namespace, and resets exec_state->dumpable to suid_dumpable (0) when
> installing userland->user_ns. Until execve(), ptrace_may_access() checks
> CAP_SYS_PTRACE against the outer user_ns, so processes inside the
> userland cannot ptrace the child or access /proc/<pid>/{exe,mem,fd}.

All this sounds like kludges, instead of proper design, i. e. embryos.

> I mean just saying but wwanting an embryonic task state in Linux is
> backwards architecturally for any possible topic.

We should break free from UNIX legacy.

Please, read this: https://prog21.dadgum.com/74.html .
Especially this part:

> Enough time has passed since the silly days of crazed Linux advocacy
> that I'm comfortable pointing out the three reasons Unix makes sense:
>
> 1. It works.
> 2. It's reliable.
> 3. It stays constant.
>
> But don't--do not--ever, make the mistake of those benefits being a reason
> to use Unix as a basis for your technical or design aesthetic. <...>
> Use Unix-like systems because of the three benefits above, and
> simultaneously realize that it's a crusty old system from a bygone era.
> If you put it up on a pedestal as a thing of beauty, you lose all hope
> of breaking away from a sadly outdated programmer aesthetic.

Next.

> The build phase on struct userland (USERLAND_INIT, before any task
> exists) lets clone3(CLONE_INTO_USERLAND) stay an atomic copy_process()
> step and execve() stay as it is.
>
> It fully lives in the *pre-existing syscall paths*".

Did you actually read Bacik's patchset? Know your enemy! :)

His changes to clone and exec codepaths are susprisiongly small, too.
"copy_process" stays. Changes to "copy_process" are minimal.

In his patchset we first do full-blown kernel_clone. The most
significant change is that new process has no (userspace) MM.
But it has kernel stack and can execute kernel code.
New task immediately starts executing kernel code (just as kernel
threads usually do). Then it calls kernel_execve and executes userspace
binary. Everything is very similar to user-mode-helpers.

So effectively (in Bacik's patchset) we keep usual fork and exec code paths. We just do not
execute parent userspace code between fork and exec.

Also, "It fully lives in the *pre-existing syscall paths*" is not
necessary something good. We should not be afraid of making big changes.

Also, I just asked Claude about your fork and exec implementation,
and it found a bug in your exec design:

> One exception: if the process has no read permission on the binary,
> would_dump() [during execve] moves bprm->user_ns up through parent namespaces
> until it reaches one that is privileged over the file.
> In that case exec_state->user_ns after exec can still be an outer namespace,
> and dumpable stays at suid_dumpable.

-- 
Askar Safin
