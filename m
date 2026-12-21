Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818851;
	b=0YGUXCI1SPW6Lygo0T/LInByVwM6aZSa/LofSutnP3pz68WNfFic7Rz09h1weLcbNjqg
	 BQYm6ZsEgKDzivo70MUc43bNLLuuabp4GF5+m0Ha+GcnDYnuNRpt+h9ZA4vRb1DaGHhCH
	 xeLp+qmCv6XoqObSxN4hAaS/PmqqTRwrhflYrh8OXEKlTz0D1Ql9I0UZTRlOW2SpvcUD7
	 qQG0h8v2/w+AXOw+/b1jbXcFCaZzz09yaRkVT0jC/ldBzkOUEY1d95RbFbh+8vxmLMj9t
	 Gj2F1n1XKqcW3YfqVoxYD+eL+RY/t1eEWK9WnC0v37UaAGS+slD0n4CVZFm9zhjaBUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818851;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qwjrbffKkj2qyqJTArIJ7K9DOELRc417PS7U2P7a+qM=;
	b=wPiHGQg7gxPXx/S+iI41nGaWWlOgHjh5MDOou4Mg3wGM49anCujdLqR9G4OYPQVI0gEh
	 +8jyj7/cvVeiAonpj3N8LJksm6y5aSWAOCs/X8rGaBygY3K/p5MsEhjI2OqZcLawvlZVU
	 YaDXJ1n1200MlvAiXQ548Ve7z9OyV5sLtFw/cf7t5hCor+kt8PEN79ucHc2PMwiDnVCzn
	 PZczCGpmJvtFuMx+z8gEFmZx0D/ZTgmJzDeKJGJq8a+ZF244XpqkI1f8tTzPyuf2VI0z2
	 zMA2CfbtzZoLx8gSnLEfi+xXHKTZr7cwQ39F/V/rua40N4mYTtYJ+dZxS2SSqnCjlrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=TQOq8wSm;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26188606A31A;
	Mon, 21 Dec 2026 02:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26188606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=TQOq8wSm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797818841; bh=gJaSLBTNGDp4xps86Lc4jni7TeAWXlujMDunZAu8Np8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=TQOq8wSmUTBIuStygr6PDCMkah7vKgfZ2C0AGVCkFJGPj38be3gcgT1QN+LYdrtSV
	 aTqtkwhN8iPH7ZqK21QMIT306p2VBsIE+PDWzbOPvB4qXnAfEhEEyJmHPpGf+dyGS6
	 IhJKDRWietGIopV4Npfw6O4OSrAxHP4jt1nnXwDul2o+xVMhsdy592WBWEfwMpUgl/
	 6lJDmlL7oAW66whOVh0BNuhPJ6xVU45sO243tZI/n16DZJLHAY4oBZXIXjws0gQjmk
	 dPSYJzvQgokcmToxbgw+UzAppFBEVUnS1nUvhRsHxgjIBkQ2ka1fTUM+bhgy4ZjC0T
	 fhRIsM188QZyQ==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id E8C489C4; Sun, 20 Dec 2026 20:07:21 -0600 (CST)
Date: Sun, 20 Dec 2026 20:07:21 -0600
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
Message-ID: <ayiJ2TSMqSwcV6EK@hallyn.com>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
 <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
 <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
 <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org>
 <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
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
In-Reply-To: <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>

On Sat, Dec 19, 2026 at 10:46:05AM -0800, Andy Lutomirski wrote:
> On Fri, Dec 18, 2026 at 10:58 AM Kees Cook <kees@kernel.org> wrote:
> >
> > I think you're right about the hooks. NNP needs them because an LSM policy
> > may rely on it, but nobody can rely on a new flag that's documented to
> > go away with the next user namespace.
> >
> > I'd want two things from it:
> >
> > - A name and a prctl() of its own, so that nobody takes it for NNP by
> >   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
> >   would keep reporting only NNP.
> > - It doesn't count where we ask for NNP today, as in seccomp, Landlock,
> >   and io_uring.
> 
> I think this latter one may almost completely defeat the purpose.
> 
> I thought about all this yesterday and overnight, and here's a sort of
> philosophical answer in the form of a counterfactual scenario:
> 
> Suppose we we back in time (or had enormous staffing or, um, enormous
> LLM resources) and we designed a spiritually Linux-like system from
> scratch.  And we wanted to get the security model right, remembering
> all the lessons from the last few decades.  I bet we would settle on
> something where exec (or spawn) just starts a process and does nothing
> that that a process couldn't do itself.  The evolution of a task's

I haven't read this thread in enough detail, but felt I should point out
that this idea flies in the face of "type enforcement" in systems like
selinux, a well thought out and studied system where the new execution
domain very much is dependant on what is being executed.  Exec is in
fact the main place where auto transitions happen.

Can you be a bit more precise about what you do propose as the
credential or privilege switching mechanism?  It sounds like you are
suggesting that new privilege only comes in a VM or a container?  So
once init launches something, it can never change privilege again?

There's a strong push right now to use large centralized network
services to hand out credentials and resources (like user namespace
ranges) and ban setuid (or filecap) executables entirely.  I've also
previously submitted p9auth patches, but centralized services have
their downsides (for instance challenge in providing separation that
TE provides) and completely lose their advantage when they become
large, complicated, consolidated, and frequently updated.  So I'm
curious what you're envisioning.

-serge
