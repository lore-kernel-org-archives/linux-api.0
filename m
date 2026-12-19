Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797705979;
	b=gZEJoX/0ZeMBtCecO9DZAGLSZYBH6L8kiXO5ai5hBykfcgwSpqj8zJZuk+hW0gS2skKd
	 YclFUdzqkPsm6CEypZPtqSiWnPRyM+7jy2S56D5YxVTKNhcBbsHUfqmThQsO9noueB12K
	 He2BeXybI0CSwQMro2cXWVeD15hxf4ImxP3otauZXQ4EEPgXNbNFwfD1PdJxu+gKVLIWH
	 TFJ+B4iGFwPTxc8/ZJn3/a/Ti9nZq/1EZapNT6a2qSx2akQjHm+4ig8QrSzdojjgcKGq0
	 usJzwPbhp7t9MZO3LkJhVOnCT8diHYFFKFosgfbYcp1/tA0i197+fPtQYp+9qTHQ9+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
	b=BMJpsTdUyz1MTW8n3ns8mubBzA95FLSpRZHOz3O8x71Og2J/OXFmvy1GBZu3SaSVR+g3
	 dKM+CHHkgya4ny358kEdfhrFVR2Vxmdq4Axn0DZtOD7JHY9Y+SEOHyxNFKKDcYA5FjRau
	 2hFV4uZPZqcd1JfnqeQfGO11umvDsxhazqvVZRNvhFLjUzPjD6uQWo47knjoXzZ6a+LNR
	 ZPeJQ4R1Jcz/qcQffAzys+8frT2Pz8siak9xa1NKmFYuBox5XlTuO7UDYBkUuUSrUqTAf
	 ZajFU4noB72v7Tvxy1pA+JD4z+HObruSAQqQiPVPBnFf3HhLQh0E5zuWYvTXLB7ZsBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Cix/k1zg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED66606A33B
	for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 18:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED66606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cix/k1zg
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so2097085e87.0
        for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 10:46:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797705977; cv=none;
        d=google.com; s=arc-20260327;
        b=A0DuWH5mcYZrIeceZ0tywRsUm3Bs2ixFCO7IpdrfxSa5CX5PBvsGYDocT1Qd0K0eMr
         Nh4L7m7GKun6L5ZuCpcFBJrNWBxtTF9Iy+cXRt569ze7yH4Zs0ytXwZxho8fN7pDfMOv
         ibZR2JrUDkF9dng31mD0RMqoOGR00ymIQ0w+vL3gwbibwgJTQAhrmaLBkbWbFpaQO/EG
         8Ed18U+nQGC6sXHajwVdGjPMoJTJ8wbTnIN4pHqc0+GSl9XWPgBd1ZQ9M3lJ92R3Kdvc
         y4DNae3aq7iGaBMIMjVI6OVz8aCDhvdY8FBjbm31Wzav+sOxw/6KXNmD6gFyAwzC0grV
         7gfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        fh=af6bJZW8tnGCjOCvChdYXuSso881UIuI1hJGnc5498w=;
        b=j2JeOooBtOHHevUbDRZAg+QKiqK9Wev9Q0BQLvqB0fdp4IvlzX8xdfMKgKHUj7BK4K
         zPgwmORRUU9S4N2b7bD31M6VWr/F5q4JRKIue3l3wD7bStvXZE/CVmVk7PkpLKYeg5Hw
         rCsfaOI6k/8DLKVbMU55JVoVn1yX0QgGyqscDHISiKe4fds/6iH9dMq4/Hzq2AisYQht
         b0bo8GuIwcFpQmNZOtYAt0M7Oog2IKjq3BwyDXQ6wwB6HHljKfnrF97wHMzxMw+HPOuZ
         JSM/kW6qqtf3lIi7X8L1x8dfHzpNAsuPU4xagHIaqWkjXBBL09rzg5whi1WE3czIgP+F
         3BHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797705977; x=1798310777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=Cix/k1zgZspKgYJ3FdkKh8RiXm0PyaOXou0EGXvFkD6qwjPjcE6vS56EHMp0izWrk5
         vLgyPdqP0xuUXBKgE+a4XcvDPZ1Tov+Qi2C1jfffi74u3KxlQ7nsgHEI9oKNTMz8NZGZ
         6wJSrBGu0Cx2qDBq4KuW5Kqs3yePrtUq3s+rqgYhe0VG8kCxPXaNwGLx1ZEX4J+RdhU9
         oQgQPm3M6PvMBGwj0Eifu1YbAASypR9fpn8JMkwuApUyLys9Dt6/HlQZIVSjatzxT6pw
         nEShI4jZtwi+9PPmOcEc2UWY6FJ7TNMNsB2m+/fipWCxiHUmeoPgoPUKl1Cb9YBAYKJR
         lmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705977; x=1798310777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=BS8OLLdHG7Jh/ehRAurPXGBjJ55QfTGhEZzFNDSeiWe1vUCo5iutUmtafPpepxTZQm
         PQIdoPkVj+ltx9rGg154vkuxlOE6cvUp3hZzZ1S1GBReP6FDHE4AMBWKbL0n/w2HAr6J
         v0k9ihnGryyfwv+tCkdVam2g3sYqkVRtLY2vIUjt+DKRn4wVGe1G2po90KNeMzrV+aon
         gRcOg/jT0PwJtbkmcPZgFuHR9zYJ5ZiqEl9e2hvncWz8KDLp9XpY0bEpdlWOguEGOTu5
         GSWX/q+kvGlJGwSngqMMuSo+k7TY46G3f9bF68k0uAOKkr8ZIsdisXRn3eQDhqYDdhC7
         ir8A==
X-Forwarded-Encrypted: i=1; AL+hErH0RtyEkhyEqpJ1CAr3ealqcfGSl1C0Qf35RGnfVLLnNhwdNlD85quuI5LJaC8yy4JyemDZCuHebFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdEkPLOttdP6SyGPSwpOBAlpF9F+D6UG0ulGtMdrDQBUZL+m2M
	dvQlJb5Pn3YQ88S0/k0m2ngiH0LZ7s5hgjbddlee38RMleycEDxhEYVppgV+QXaOnbF5/L8I2zx
	MC21vnPUkEpU9QjkCEcGlMDh33u/JHpY7yL9O8J2Z
X-Gm-Gg: AZFdTZd0mvJ+qOs1NSszlTFbA5OO2B/lf8XhyOmLsaEsgA10mQPLehoB6hrTqweY2B1
	6reNQvPDQHZDQ0IPSkN+agtw04V1lL9zPuxaQBmKec8d/ioagJX33rseuJWROviwJxBOdNYhDhd
	IaQKcHvr1P5DotmWuHQBj7CF56ayrxlfQdpF2PuZmkG5zBzjtwiE2KY1b8xNhPUzcKT+ltJWwXr
	TK8AOpEImfFyzBBkmRag00l0QDcxjVFHtjMJygGo3KtHF8srWZeaZJ+/ylRVam3eTYCXEYUD4+w
	0QoohIeQXtFG5+ORsxoClWZmpXS8OfMaAZlU3TB1VRpiwW0j00QM+s7foGkdLDByn9jU9I7Trjc
	hk21o8s4MdNiuWoVuejp5uBsubCymwSHOAHZCBTNmNODpwQC+T6dEdEk=
X-Received: by 2002:a05:6512:3a87:b0:5c5:5c16:db84 with SMTP id
 2adb3069b0e04-5c580a0cb2cmr470525e87.10.1797705976594; Sat, 19 Dec 2026
 10:46:16 -0800 (PST)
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
 <1797617882.e1a12170592c97ac@kernel.org>
In-Reply-To: <1797617882.e1a12170592c97ac@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Sat, 19 Dec 2026 10:46:05 -0800
X-Gm-Features: Aa3M54oiUfucSXUsPVqN6_WFiFppeSDe_F8zDqjCV5sePv-v2tSkSyHVu-V7w3c
Message-ID: <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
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

On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> I think you're right about the hooks. NNP needs them because an LSM polic=
y
> may rely on it, but nobody can rely on a new flag that's documented to
> go away with the next user namespace.
>
> I'd want two things from it:
>
> - A name and a prctl() of its own, so that nobody takes it for NNP by
>   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
>   would keep reporting only NNP.
> - It doesn't count where we ask for NNP today, as in seccomp, Landlock,
>   and io_uring.

I think this latter one may almost completely defeat the purpose.

I thought about all this yesterday and overnight, and here's a sort of
philosophical answer in the form of a counterfactual scenario:

Suppose we we back in time (or had enormous staffing or, um, enormous
LLM resources) and we designed a spiritually Linux-like system from
scratch.  And we wanted to get the security model right, remembering
all the lessons from the last few decades.  I bet we would settle on
something where exec (or spawn) just starts a process and does nothing
that that a process couldn't do itself.  The evolution of a task's
permissions would be strictly downwards except to the extent that
another service actually hands it a capability.

IOW the result would look like L4 or Fuscia or even Windows :)

And any task would be able to ptrace its children or seccomp them or
run them with full syscall interception freely with no interaction
with the system's security policy at all.  (Okay, if we went back in
time, the debugging API would not even slightly resemble ptrace.)

And the system would have /dev/kvm or something like it, and it could
run a whole little bubble that runs actual Linux, because we brought
all of Linux and Github etc through our time machine, and doing this
is useful.  And, inside the bubble, no_new_privs starts out as zero
(because that's how Linux works), and ptrace has all of its warts,
etc.

And it would be really useful to run non-VM containers, even
containers that work *exactly* like today's Linux, because, again,
there are terabytes of useful software that want this.  And the outer
system is enlightened and even formally proven correctly implemented,
so completely unprivileged outer tasks can run a little bubble inside.
(Unless their parent turned this off via seccomp or whatever.)

And here we have a choice to make.  In the outer system, we would have
a fully strict rule that there is no such thing as privilege elevation
on exec.  (It wouldn't be controllable -- this hypothetical outer
system would simply not *have* file caps or setuid bits or even LSM
labels that are consulted on exec for any purpose than asking for
permission to read/exec the file in the first place.)  But: to the
extent that the outer kernel views the inner tasks as tasks at all,
and to the extent that the outer kernel implements exec for the inner
tasks, what does the kernel do when an inner task calls exec on a
setuid root program?

I think the correct answer is that the outer kernel should honor that
setuid root within the scope of the little bubble it's in.  And that's
what my patches try to do.  Modulo the obnoxious LSM interaction,
since we don't actually live in greenfield paradise.

--Andy
