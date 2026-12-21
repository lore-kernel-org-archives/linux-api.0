Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797873817;
	b=YV9whEL9hPgNlO2IjrVZnNsA/wQibSr9fk1JLCw53p3ETN/CVlf0RS8PwEhl4tQlIf29
	 NoisOJGcbNpZgHv9JWW9IQRtkGu7qX9DTrOTqnqlXU+yMHKHKXmUVgI+d3aWqosAeufu4
	 k2I8P/kG9R++K+3N04nu6kejdPbfYUoeurjRaYL1yXzml6D1Rm+6SFATpVTFIIt2VqJpi
	 ntuDVwojzypN2jsxS7DZjf3mwJ5THHxvEJ0dVXAaU9h5NFu1TlWyz1BJ6pR4dMUPfwTN/
	 bRLWHfTmyaOT8N8Tol8WkEI887auUcb5ZmBtvpqylyfEjV3pp+raUCPEg0VUtsBylzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
	b=4YuYusy7cw6wO8hoTH/wnO0AjvrK/C+Dg52PETJR22XDNEi1I4s1CxlPyuyN2vCJ9eA/
	 s1133z7nFNKPvLnIzakuQP4YbWZ+ZxhID0gibu/eVLql7Of6rqWL1hwBmar6f7j769BCH
	 rskzN5whOfaHyRavULBAZCBjlParICpUBOo5870avKkQ0JD8lFmySkys4XIzRt3bw1R6h
	 lm/jM9RkLDO2oHzXZjh39M/C707IyUZKcj8AFjm+OZ5FyLQKMcFBrCjq2IdckwsIl6eUd
	 4IpQExkNnOOcq20VOX7MBB7DxPgZMqOqN7TSSSQDyq4Hgi/OWU3BiqeUg0ymzU05dew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="SE/XU+FL";
	arc=fail smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267A860BBC19
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 17:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 267A860BBC19
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SE/XU+FL
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so187761fa.0
        for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:23:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797873815; cv=none;
        d=google.com; s=arc-20260327;
        b=QaeTdJimt87W48Z9RRT51x73HLPLe2lDhZjqiGz4SHNTsHAor+jhGQ1yNUkdoK03KF
         YHN30Cx6C+aNmG5z5frQ4pNdR8n7rqZdkc5RYhEz9AXCwl5BoEIFoAnXVpqtzmgNqRnP
         SJQ+d6gyWwwTezlk4gtilwDMDDfHJAWmMeKeQfO9WZqmIPh/4DMUAzbFmIUqccMA8tKb
         5Ea/hlv6AKdUa7AzlPtlk3Tqmd7kIuKPTDObqvoJZZdmEK8Kstnxd2Yp7NIbK8ac02Fx
         IYsH3r6br+D/yiK1gqsRbQSHJ83eqFwYCJHsFARo2U673rf4/TEn+jt54H2tvHkpXMeZ
         MUfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
        fh=pH/qL0sTBoVrdH2FP+f8qKd4FuP5aGUvA9iwoWszdL0=;
        b=ojva1IZAOdhwpRzAj9F0n/5p8CXqX6FzkdZk01Rv+Co8tlfe1bV3Q2EPsYjeeVNdaa
         zarhwbgjc7THfsS8UtizsvGeMyj7XiXYRcqiwnf+tKhD53jzIGcipjRW7iNo408Ixivz
         F9eMWb9/+xCXlUiuZ+Qfnb1l+lTbqSOWVR1j+aTyuMS6sbkYG8hzAw/60uBP+cDD5vfG
         dYE843FRFrbq2LOdnFcrXo0X5WSUQgR9MjjKkt+qBTe+lQyuFJyr8+yf9tWPYc2xO68p
         TuKyroRJaoUoCdBGbTJcuOt22w1hvviZJrivTzk0+RcjM93OfUZVcQw6VoH8DZHRlKLn
         GXBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797873815; x=1798478615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
        b=SE/XU+FL3qLhSzomfCfJ6oyUsYCGDWfvEe2aMKX6xcF/ydkXih0RvP8V5bDEdnWCj0
         xjJDItfvQhUIV7acvt37vyzZNKhJhnrj22PSfEgaVUl0HgwEXT9u3WKsXEVwawVoc3J+
         vwp1zmCu/TiAr8T3i4rwSVYvNyKIjDa16SwPCHeYHzb29iIfRZHCycET7qnhaLKVJdmY
         HjcMHFxiZ6XPjkaG1Y0/R5JUNgmeZuMkrJ0l35dCwQWasDAiW7Hbo3bT3naY4GEsFuL6
         2yx1payrGSQmw2WwLSIggyStAKyoKf5QBdl9iEB4ukY1eAsAa2ed+l5dri2wtwtBv3Uw
         EBEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873815; x=1798478615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
        b=xRtB1xGryvjD3fjOxrbwhiTUK3eIj+fyjLpV9S0Ml+u3j3Gn+cBumL/AwUoeRsaPGk
         sGa9y78JBM/+D3oOwd6jY6EN2xXCNmHZV8vARX3OvNJTnVAWCbHjtE0Bs3ObAvFoj75f
         Pcsad4LoAax0hebgB76fXlpjcIcaYOfYS4NWxQhrtZYsIb9pW70MFadQofIv+Vb1nW2A
         LaQNjQdlmPv3TeqDNXnl4VRulnbK78C2KzP8rRVJ243/Eq13MVyhlGrNyclrEbGH2tqX
         aN1H8m8WR8Up2cduwZInJm3dPQvLDL5AiQ4WOBxio9XBej+CPDE+EU3qAeAJYuGD76hE
         Wwwg==
X-Forwarded-Encrypted: i=1; AL+hErEdjeZM8J2gYWLlJyZUmabrpYpL3JtGvDaqLcws3PRNA5+ZTtanA+aqOo1Co+6gQbWXv5b3A5SFPCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAR4Ya1TMTYd00RgtXT1gFMstK/XkvUbAaf8dFv4g0JMK2qmkA
	57SLxQRPyG11KwCmpjSBZS0WARythjbjR/SGHlbjMFREQqbn9qqbNAd3DWY9ucZP4kCFG80RW15
	/5U8PnaT3aJaQT/KMGfM4ZCwQyAG+6BplNENutAJr
X-Gm-Gg: AZFdTZeWAeqRdMQTobK4q7O8rbm1AYuda0N5bT7gMgiQb3jADDzi4vlJok9MmRsztmS
	Bt8zV4TjWovBco7NDFIwwCpPAkpRzAsdrbp1PzQOPmQH1TpwH4YEJjxIri+xmU+JqTYWIkDAhh6
	YMHYK2bGPrHmRUYM1aU7nbO7Xs6vE2TtYR1OJkzn2PBWXQFIIFGJKLEl7RhgwPaKI4CRNG3z2/A
	zKQ2OmZzH57gnHH12Ffix/p4AZ2lu1DPQGiVOmPlFSKlZpqBCP3NznFtsxgfCslMiQeEjdi3+7W
	vxaXRZsk5jaLdgDFFBvi53CSmwAwfhQzYOCDFcAOr9u2ziMwws0iBen9LG2Ff+jFd8nnbA/UlJ6
	dLWGcgqqojWkyojkPFKpbyUn+ZJoeEAfW74/yrxAss6P8H/Os4QWFeV8=
X-Received: by 2002:a05:651c:1511:b0:3b3:aac0:3d0f with SMTP id
 38308e7fff4ca-3be72227d44mr20585691fa.14.1797873814813; Mon, 21 Dec 2026
 09:23:34 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org> <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org> <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
 <ayiJ2TSMqSwcV6EK@hallyn.com>
In-Reply-To: <ayiJ2TSMqSwcV6EK@hallyn.com>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 21 Dec 2026 09:23:22 -0800
X-Gm-Features: Aa3M54omU60SIZljCKzSr9-XO1s6r0ZfXrJZnDju2ENU-4xCY4q4ieRzXWSJW5Y
Message-ID: <CALCETrVQo=kNk20-RHST3hfOpvk89=hfEh8G8EfbS17PX-VnPA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Kees Cook <kees@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	"Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 6:07=E2=80=AFPM Serge E. Hallyn <serge@hallyn.com> =
wrote:
>
> On Sat, Dec 19, 2026 at 10:46:05AM -0800, Andy Lutomirski wrote:
> > On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wr=
ote:
> > >
> > > I think you're right about the hooks. NNP needs them because an LSM p=
olicy
> > > may rely on it, but nobody can rely on a new flag that's documented t=
o
> > > go away with the next user namespace.
> > >
> > > I'd want two things from it:
> > >
> > > - A name and a prctl() of its own, so that nobody takes it for NNP by
> > >   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
> > >   would keep reporting only NNP.
> > > - It doesn't count where we ask for NNP today, as in seccomp, Landloc=
k,
> > >   and io_uring.
> >
> > I think this latter one may almost completely defeat the purpose.
> >
> > I thought about all this yesterday and overnight, and here's a sort of
> > philosophical answer in the form of a counterfactual scenario:
> >
> > Suppose we we back in time (or had enormous staffing or, um, enormous
> > LLM resources) and we designed a spiritually Linux-like system from
> > scratch.  And we wanted to get the security model right, remembering
> > all the lessons from the last few decades.  I bet we would settle on
> > something where exec (or spawn) just starts a process and does nothing
> > that that a process couldn't do itself.  The evolution of a task's
>
> I haven't read this thread in enough detail, but felt I should point out
> that this idea flies in the face of "type enforcement" in systems like
> selinux, a well thought out and studied system where the new execution
> domain very much is dependant on what is being executed.  Exec is in
> fact the main place where auto transitions happen.
>
> Can you be a bit more precise about what you do propose as the
> credential or privilege switching mechanism?  It sounds like you are
> suggesting that new privilege only comes in a VM or a container?  So
> once init launches something, it can never change privilege again?

No, that's not what I'm trying to say.

In my idealized model, processes/tasks would have a tree (just like in
most OSes including Linux).  But there would be two rules that Linux
does not have:

1. The ordinary spawn API never grants privilege: if task A directly
spawns task B, then task B cannot do anything that task A could not
have done.

2. The ordinary spawn API grants complete control over the child: if
task A directly spawns task B, then task A may fully control task B.

and there would be a couple features that Linux makes somewhat
awkward.  First, there would be real capability passing.  Second, the
process tree would be less entangled with terminals and such -- it
should be completely non-awkward for task C to ask task I to spawn D
where D lives in C's terminal.  And third, I'm fine with having tasks
have types, labels, etc, and even a way to attest to their labels (but
labels need to have an appropriately transitive definition here: a
task should not be able to arbitrarily label its children).

In this model, no_new_privs is basically implicit.

But I think that TE works even better than it does in Linux.  It just
feels a little different.  Let's suppose that we want to use TE to
make some rules: let's make it so that /home/user/.ssh can only be
accessed by ssh, sshd and ssh-agent.  We can make up labels for sshd,
ssh and ssh-agent.  sshd gets its label from systemd.  But ssh is
tricky.

In Linux, if I'm in bash and I do:

$ ssh host

then, with SELinux running, a transition rule gets evaluated
implicitly as part of the execve() call and, if no_new_privs is not
set, then ssh gets labeled ssh_t:user. [0]

In my hypothetical system, that doesn't work at all.  If bash is
labeled user:user/bash, then at best ssh can get labeled
user:user/bash/ssh, and user:user/bash/ssh can only do things that
user:user/bash can do, which had better not include accessing
/home/user/.ssh.

So instead bash doesn't directly spawn ssh.  Bash observes that the
user wants to run ssh and calls out to the user's service manager,
which is part of the user's TCB.  So bash says:

"Hey user:user/tcb, I'm user:user/bash.  Please run ssh host in my
terminal.  Here's the capability to launch into my terminal."

the service manager runs its AAA code and decides that this is okay.
It spawns ssh into the terminal with label user:user/tcb/ssh.  And the
MAC policy grants the appopriate access.

sshd, in contrast, can probably get its label directly as
systemd/service:sshd or something.

Notably, bash is free to set seccomp and io_uring task restrictions,
but those restrictions are not inherited by ssh, because ssh is not
actually bash's direct child.


Now we run a Linux container.  Per #2 above, it's completely fine for
a task (whatever unprivileged program decided to run the container) to
start the container tasks under completely different rules, so long as
the container itself can't do anything that the parent can't do.  If
that means that no_new_privs=3D0 inside the container, that's fine --
nothing in the container will ever gain a privilege that the parent
didn't have unless the container convinces an outside service to grant
a privilege.  (And the container can't even *talk to* outside services
without permission from the manager.)



[0] I'm pretending that ssh_t:user is the label for this particular
user's ssh client.  I imagine that selinux can do this, possibly with
extreme awkwardness.  I try to never write selinux policies.

>
> There's a strong push right now to use large centralized network
> services to hand out credentials and resources (like user namespace
> ranges) and ban setuid (or filecap) executables entirely.  I've also
> previously submitted p9auth patches, but centralized services have
> their downsides (for instance challenge in providing separation that
> TE provides) and completely lose their advantage when they become
> large, complicated, consolidated, and frequently updated.  So I'm
> curious what you're envisioning.

Did the above answer the question?

(FWIW, I really really dislike selinux, primarily because it does not
work the way


In any case, I'm not actually advocating that Linux fully implement my
dream, although I think it would be nice.  But I am trying to argue
that no_new_privs=3D1 is a bit like my dream, and this sort of
interpretation of no_new_privs=3D1 is fully compatible with running a
container that has no_new_privs=3D0 inside.  And Linux could spell that
CLONE_CLEAR_NNP | CLONE_NEWUSER.

--Andy
