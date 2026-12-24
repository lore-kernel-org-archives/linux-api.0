Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150897;
	b=RAao8TCEGGrqqLFgNMAI7Fdg+FPm4A8+hAORbL5/GUw6+hVmNYxhayfuoDlOEiF7uxpl
	 jHaM+aiuPlJ5m1MYT0hYRFKT6WaIeZw0y3+JpVpH++LbUGQDpcqvT0Egi1QrTGnx3vbPH
	 X1l+UlEJJ17hOy1HSXo8sDOTcGHbsjiYypLBV6DLJ7mjAuatvyH/JNYvPyJwyN3iJyFxS
	 HLAL5YITkmYCEIy56/NvLNQgTrravKM3C1mahDMeNpUbAqxlWXUBUkneV3CmChNQZVmLV
	 sJDYsnIuAj71gd5eVYRRCt/+HzlJqxL1BFUKuZ7YzqubEN0fTsrD7LhcP9hn8IUg+0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150897;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vAWzPzWOhIBoFaEYkX+95CFidtC4c+ei3Uc27qlE6Tw=;
	b=EEIFrIqG3YO/p5p2Q92nL4YWfNcJSDH94hKI8pXApzyfzSNYYONIjCaRp6HyEdJdgFT4
	 7JeIPy8jBSEMxzNnI+fGLW1LxILqquWUkX0l/XghpX4CL0GRI1YPuXCF0gEqlgzL/mj+n
	 tPUNoePih1C7zItTN7sF60xfcZlqn8ZDhs4KjY0PA3CY76VQhZtYgjWfKSASKMEUQCFL3
	 KqSoJxDL7fzK6E1/GKhMtoQ7KIkfndoG/EwILyJ6QTBUKsQTKHf2ZfxOX5oswTjl7iuRr
	 RnP+scatodQVf5161PELhuP57vwxG/PtYYFRs7pWrT1q0VwzvYDWonTN0A31cOAWSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=NV5ANrYI;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1E3606A31F;
	Thu, 24 Dec 2026 22:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=NV5ANrYI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798150893; bh=hbZrKy64BasNO8VZQAq0C6Aj48TULrxPGCB1Pw0gHe0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NV5ANrYIjTbF/UdgEXk/7vjadrRtD4in+1xq3t9sT5cSOfMbKUZzZZ4Sk+iR29yFg
	 okCtVBNQAhbbv1Rgtfw4kyeBSbI3hVTbbQsfOkpZaPRMtT7869SVbUkwn88d5U1/+5
	 aQNl3yF4nGPgz6PIkyNYbYejAMgH5xj/dsOEmXx/pAuwYh/ofct8mHWeZ48XpkeYxk
	 Yvigsu4RbCnHv/IhvrXpKLoP/eto+5T1L2l3KMSnO0m4ZvDUCq6wI74RbXHFpIAg8u
	 tktwTlmQfaRkPvQnIbw2ey1UQsMZ2jpAHOgTACnpoFH2OVujlEHsSmeKt416elnLOf
	 Jeh2D2r+9LF2A==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 006E410F6; Thu, 24 Dec 2026 16:21:32 -0600 (CST)
Date: Thu, 24 Dec 2026 16:21:32 -0600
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
Message-ID: <ay2a7POv4chOaMaX@hallyn.com>
References: <ay0pS3yYavthp5cS@hallyn.com>
 <65693068-2855-426E-A753-792475DBB970@amacapital.net>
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
In-Reply-To: <65693068-2855-426E-A753-792475DBB970@amacapital.net>

On Thu, Dec 24, 2026 at 02:44:36PM -0600, Andy Lutomirski wrote:
> >> In any case, I'm not actually advocating that Linux fully implement my
> >> dream, although I think it would be nice.  But I am trying to argue
> >> that no_new_privs=1 is a bit like my dream, and this sort of
> >> interpretation of no_new_privs=1 is fully compatible with running a
> >> container that has no_new_privs=0 inside.  And Linux could spell that
> >> CLONE_CLEAR_NNP | CLONE_NEWUSER.
> > 
> > I'm not a big NNP user, but I'd have two comments,
> > 
> > 1. If you do CLONE_CLEAR_NNP | CLONE_NEWUSER, then you should not be
> >   allowed to map uid 0 into the container, right?
> 
> Do we need a special rule here?  If you’re already uid 0 or CAP_SETUID, you can map outer 0.  If you’re uid 1000, you can call it 0 inside, but it’s still uid 1000 to the outside world.

I don't know whether we need a special rule, we just need to make sure
it's not a way to escape intended NNP, through some tricky use of
newuidmap or a request to some service that grants subuid ranges.

> If you have NNP set outside, you can’t run newuidmap directly, but you are welcome to ask another service to do it for you, and that service need to have its own policy.
> 
> > 2. If people use NNP with the expectation that it prevent exercising
> >   less-trusted kernel code, then I guess this would not be ok unless
> >   the new user namespace continues to have no capabilities.  If that's
> >   not the case, then that's no problem.
> 
> I don’t think anything changes here. NNP has never prevented anyone from acquiring a capability inside a userns they create.  This isn’t elevation-on-exec; it’s just the built-in behavior of CLONE_NEWUSER and of ns_capable.  If you know of a juice kernel bug in iptables, you can exploit it from an unprivileged context using just clone or unshare and socket without calling execve at all.
> 
> (We should really consider a way to tell the init-ns module loader user code when a request originates from a cgroup and/or userns so that the loader can choose to deny it.)
> 
> There’s a whole extra thread with ideas like “epriv” and “cap_userns” to improve this situation (in respect to API, not specifically modules), but I think it’s largely orthogonal.
