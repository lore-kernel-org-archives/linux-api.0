Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121807;
	b=464/HQv2Kj6vSVx1KYxJyfUbQ9mwLVfwMDLGFAdYnSeo6K9G/NftOWwEEZ0GQvKh4rmY
	 MQRhZpmuODmkM8myD3CWtIm7s+rXSDnuUPjWq7Mv4Ctlp0xdznht3SMUEK6oIqEwXT9xw
	 pJ2Y0XVmLL9qWw9Sd7ELqEPax20JYYwpdotnRe5QS28ykVDWQRzLSowZgWjXTjCAs28F3
	 cQXCto6eoQ9QklEV9N9oOzj8pM+TJ0sQjYWvJygbQOxQmr27cD+BJmtpJlUm/rnAaO0O7
	 Rfp/TY4ZzUSCEJtpu5Z59qlAcgDPKNOet0q2l8/ArUQgz4kA9H6auUB5K+PWw6ONUpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121807;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=XrZBZetF9/gTLxklP6IJrnRZKX6TnzTpxsnsbRHnjyk=;
	b=eYg1oWiz0Jr3DNk8Z65Qsj/qqrGzVBoQabc4HMsp3+qaQS1HRpzS1Dsy783xr0B8+jf2
	 69Gf7lkehzAr02+6dHzALN558z+fU0F6htpUmkP1iLg8XHQ9mpzl/q0DGsCvzaINL65ta
	 Aec75aZ1ip/ebMnYTwnxzxZujWhmdKlDPAr90bRm5PNNtvdTGwRQgnODoGEdLdAE6WnBj
	 X16AqLIUOlFKz5PL18Zuv4WE5lfJ+9HTc4NsOvAt9PO5dmBWhoxTnwkdZZjssmFOcIJue
	 aununCXFwPcvQnRmpl24qd+nH5ur2j9HKJvxAaf1Ehqg1hW0Ca5RzqvAVhfbsGjREgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=zYUncaPw;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33D1606A31F;
	Thu, 24 Dec 2026 14:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F33D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=zYUncaPw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798121803; bh=OGsuwi4BtK2Xl+oMGMb+pF1eOX6bNab0UpBuJF28Y40=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=zYUncaPwciNnHidjYhtXA8Nq4OD3KHNba75Y5lZNh8Ii4aC0yP0qg5YJOUFM8l3iK
	 SlW/9/3I6Ls2Dz/SXkZ19+Spu8j09DJTFZeB0q7POydPQ85QdAzLJDOlzb+IBC9bSO
	 idtjfrC64pm2zqQwypK0XZgJTfNZkUWd/ULhmiwFQQqoXCh2YlLrWXTx+msjBPcwLv
	 Ss5cWut7W78OXGL/uFZc09O0jYoRomA7+13Y86UfUiIRwkq1qvH/XEBuwAz4wKg8L5
	 N03GsUOWvR93aVmkDeWgKKvFd1KWp9Wv6W8NwugKQj0ng7DUSChZF/V1Oqp/+e/AS8
	 4oc8aTp2/Uw+Q==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id BB1413FE; Thu, 24 Dec 2026 08:16:43 -0600 (CST)
Date: Thu, 24 Dec 2026 08:16:43 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Andy Lutomirski <luto@amacapital.net>
Cc: Kees Cook <kees@kernel.org>, Christian Brauner <brauner@kernel.org>,
	Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	"Hallgrimur H. Gunnarsson" <halg@google.com>,
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Singh KP <kpsingh@kernel.org>,
	Casey Schaufler <casey@schaufler-ca.com>,
	Linux FS Devel <linux-fsdevel@vger.kernel.org>,
	LSM List <linux-security-module@vger.kernel.org>,
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
	keyrings@vger.kernel.org,
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
	linux-kselftest@vger.kernel.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
Message-ID: <ay0pS3yYavthp5cS@hallyn.com>
References: <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
 <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
 <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
 <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org>
 <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
 <ayiJ2TSMqSwcV6EK@hallyn.com>
 <CALCETrVQo=kNk20-RHST3hfOpvk89=hfEh8G8EfbS17PX-VnPA@mail.gmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALCETrVQo=kNk20-RHST3hfOpvk89=hfEh8G8EfbS17PX-VnPA@mail.gmail.com>

On Mon, Dec 21, 2026 at 09:23:22AM -0800, Andy Lutomirski wrote:
> On Sun, Dec 20, 2026 at 6:07 PM Serge E. Hallyn <serge@hallyn.com> wrote:
> >
> > On Sat, Dec 19, 2026 at 10:46:05AM -0800, Andy Lutomirski wrote:
> > > On Fri, Dec 18, 2026 at 10:58 AM Kees Cook <kees@kernel.org> wrote:
> > > >
> > > > I think you're right about the hooks. NNP needs them because an LSM policy
> > > > may rely on it, but nobody can rely on a new flag that's documented to
> > > > go away with the next user namespace.
> > > >
> > > > I'd want two things from it:
> > > >
> > > > - A name and a prctl() of its own, so that nobody takes it for NNP by
> > > >   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
> > > >   would keep reporting only NNP.
> > > > - It doesn't count where we ask for NNP today, as in seccomp, Landlock,
> > > >   and io_uring.
> > >
> > > I think this latter one may almost completely defeat the purpose.
> > >
> > > I thought about all this yesterday and overnight, and here's a sort of
> > > philosophical answer in the form of a counterfactual scenario:
> > >
> > > Suppose we we back in time (or had enormous staffing or, um, enormous
> > > LLM resources) and we designed a spiritually Linux-like system from
> > > scratch.  And we wanted to get the security model right, remembering
> > > all the lessons from the last few decades.  I bet we would settle on
> > > something where exec (or spawn) just starts a process and does nothing
> > > that that a process couldn't do itself.  The evolution of a task's
> >
> > I haven't read this thread in enough detail, but felt I should point out
> > that this idea flies in the face of "type enforcement" in systems like
> > selinux, a well thought out and studied system where the new execution
> > domain very much is dependant on what is being executed.  Exec is in
> > fact the main place where auto transitions happen.
> >
> > Can you be a bit more precise about what you do propose as the
> > credential or privilege switching mechanism?  It sounds like you are
> > suggesting that new privilege only comes in a VM or a container?  So
> > once init launches something, it can never change privilege again?
> 
> No, that's not what I'm trying to say.
> 
> In my idealized model, processes/tasks would have a tree (just like in
> most OSes including Linux).  But there would be two rules that Linux
> does not have:
> 
> 1. The ordinary spawn API never grants privilege: if task A directly
> spawns task B, then task B cannot do anything that task A could not
> have done.
> 
> 2. The ordinary spawn API grants complete control over the child: if
> task A directly spawns task B, then task A may fully control task B.
> 
> and there would be a couple features that Linux makes somewhat
> awkward.  First, there would be real capability passing.  Second, the
> process tree would be less entangled with terminals and such -- it
> should be completely non-awkward for task C to ask task I to spawn D
> where D lives in C's terminal.  And third, I'm fine with having tasks
> have types, labels, etc, and even a way to attest to their labels (but
> labels need to have an appropriately transitive definition here: a
> task should not be able to arbitrarily label its children).
> 
> In this model, no_new_privs is basically implicit.
> 
> But I think that TE works even better than it does in Linux.  It just
> feels a little different.  Let's suppose that we want to use TE to
> make some rules: let's make it so that /home/user/.ssh can only be
> accessed by ssh, sshd and ssh-agent.  We can make up labels for sshd,
> ssh and ssh-agent.  sshd gets its label from systemd.  But ssh is
> tricky.
> 
> In Linux, if I'm in bash and I do:
> 
> $ ssh host
> 
> then, with SELinux running, a transition rule gets evaluated
> implicitly as part of the execve() call and, if no_new_privs is not
> set, then ssh gets labeled ssh_t:user. [0]
> 
> In my hypothetical system, that doesn't work at all.  If bash is
> labeled user:user/bash, then at best ssh can get labeled
> user:user/bash/ssh, and user:user/bash/ssh can only do things that
> user:user/bash can do, which had better not include accessing
> /home/user/.ssh.
> 
> So instead bash doesn't directly spawn ssh.  Bash observes that the
> user wants to run ssh and calls out to the user's service manager,
> which is part of the user's TCB.  So bash says:
> 
> "Hey user:user/tcb, I'm user:user/bash.  Please run ssh host in my
> terminal.  Here's the capability to launch into my terminal."
> 
> the service manager runs its AAA code and decides that this is okay.
> It spawns ssh into the terminal with label user:user/tcb/ssh.  And the
> MAC policy grants the appopriate access.
> 
> sshd, in contrast, can probably get its label directly as
> systemd/service:sshd or something.
> 
> Notably, bash is free to set seccomp and io_uring task restrictions,
> but those restrictions are not inherited by ssh, because ssh is not
> actually bash's direct child.
> 
> 
> Now we run a Linux container.  Per #2 above, it's completely fine for
> a task (whatever unprivileged program decided to run the container) to
> start the container tasks under completely different rules, so long as
> the container itself can't do anything that the parent can't do.  If
> that means that no_new_privs=0 inside the container, that's fine --
> nothing in the container will ever gain a privilege that the parent
> didn't have unless the container convinces an outside service to grant
> a privilege.  (And the container can't even *talk to* outside services
> without permission from the manager.)
> 
> 
> 
> [0] I'm pretending that ssh_t:user is the label for this particular
> user's ssh client.  I imagine that selinux can do this, possibly with
> extreme awkwardness.  I try to never write selinux policies.
> 
> >
> > There's a strong push right now to use large centralized network
> > services to hand out credentials and resources (like user namespace
> > ranges) and ban setuid (or filecap) executables entirely.  I've also
> > previously submitted p9auth patches, but centralized services have
> > their downsides (for instance challenge in providing separation that
> > TE provides) and completely lose their advantage when they become
> > large, complicated, consolidated, and frequently updated.  So I'm
> > curious what you're envisioning.
> 
> Did the above answer the question?

Yes, thank you.

The "task A asks task C to start task D in A's terminal" is scary
given that A may be able to greatly control D through the terminal,
but I'm sure that's solvable.

> (FWIW, I really really dislike selinux, primarily because it does not
> work the way
> 
> 
> In any case, I'm not actually advocating that Linux fully implement my
> dream, although I think it would be nice.  But I am trying to argue
> that no_new_privs=1 is a bit like my dream, and this sort of
> interpretation of no_new_privs=1 is fully compatible with running a
> container that has no_new_privs=0 inside.  And Linux could spell that
> CLONE_CLEAR_NNP | CLONE_NEWUSER.

I'm not a big NNP user, but I'd have two comments,

1. If you do CLONE_CLEAR_NNP | CLONE_NEWUSER, then you should not be
   allowed to map uid 0 into the container, right?
2. If people use NNP with the expectation that it prevent exercising
   less-trusted kernel code, then I guess this would not be ok unless
   the new user namespace continues to have no capabilities.  If that's
   not the case, then that's no problem.
