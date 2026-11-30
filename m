Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065201;
	b=HKAkicn7yEyY0wa2XACali/fd3fRypr4kwcgHpyYxsdErb2LnkegyWWtRqrwzuSlf5GP
	 9SdN9o21AWy32Fu5ZCj4Co1BqMjCBMxwQ01GX0Fw8BpWQUAnb9Cm26PCPPfRotMGueDlX
	 6qUyILvHJyDU6IaD8aChSLti28kI0fWGhOZkYRG3/ocmMbMubMdHe2uujBrxNB+3SOrar
	 +WZ/KwG2qLGnK3Q2x5TS6hueXX+SQZs+2L4Dih7GU4YcLM5DSo305liZCu4WM/l60K6C5
	 y8YCXf31uXdTA/EBag205zV3G+uH02umtw+PWGafc2WycNCgYi3HZmltGVihX/mkzig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
	b=HtB3nFI8/QkVaj+xPft6+GY/aDzk7XwoNFGy1AsChyv110rUjRvbtnrRhQg4nRc/Vd7v
	 5NYWdlIK11QuVbCPN8bzzBpGNmerdlXidBHLeJzGx02OO2SRXRUHXJeWnDYWRpSDCen0w
	 rHYNNwLEfMExEEE6migDgQMMa9gAhakUwv41LWp7EbjNv3AxnS3B12uwk+CLC4JMf2eBa
	 l9x4AQzNSz0ZOZKidZrw0zvTnl0ZHPhG4HF0VzJHHD+pOraIVi9wSuLMHD2sIUgsDSOjq
	 KdYXBEZlc3lo6TjEYFwVDI1ayKP0pgtHQXpbqcNf+vE5F4ZO6JUO0tQ0jnXowbMIuqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bje+soTQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C5D606A330
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 19:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C5D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bje+soTQ
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3afa1c39d76so54995291fa.0
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 11:00:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065200; cv=none;
        d=google.com; s=arc-20260327;
        b=jtgQzbVOYjW9WGZJIIN5WvURL+ygB0KYm0Z1YUPf+ARCn6HpgEux6aboQcGsYZR0+a
         uk8lF1JLMrgJGe+AllewxMiRItIAfaG3CahO4XAGoeXK2cM3MSiMg4Nkad0ZxdwvmPkn
         c1IcjJuuEC87kS1dElKoiDSL6Ar8jJ6GU5e+CijFdT8fiQifdH1RQma2dAFvLfM84Wtq
         N0XpsAeTJbru8GKOp+mRSUJ4jkITCAO3KuBaLpN9P3Y+WY0tX89EpCAekUHug/Nf1gss
         fJioAYrtKhyLceH82fSNZhqw4axor44UEQGzJZElND8VwgvirNxBSTvFCamW7tAEJkLl
         cHkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        fh=V+Nfrbn7bZjcKEeYv+2mPO+gWwzLiOaWfM1FZI0vffM=;
        b=n8aBar4iMAzoON0ZZLlzYB3F/Qt4nq7ZOrAUIKlyBzJG9PMuhLW4uF+Z9KxCnYAklK
         1+MKBjSmsDCkeI3iRyll4WyHwjL2sOYI5scVsVGFy2hVlSOSL5LLgYKdfVdl2CHQD3hO
         v0x2TAX/vUOsZBBi02cTrSpDtDM+xSwUjfr3u5FkyPq5485hRnUfUtVi6EbjOA7je04W
         /QMTIX+SKeKXxziBF+g1CzpulyJkcc7XQvblekoYJSO4Mp2ALH30vDcLKZVFS8sh9jbM
         3qVCC2Q4YvktaGX+lSg9a/p7RPHm17ZcDXaroopwy5gqn2+/xtd8xz8X4+InuGGDpLPd
         8tZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796065200; x=1796670000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=Bje+soTQMePnj9u2UBgEDCOMV8On8oeM/tsP4OqG8CL6Iue1K/eM9AkbXspN+lQJZ3
         QW9nAxsO57Pk/Pndj985fkyg6u9YusEvfAfIIYe6YmJE7YAfBONQF4RMfvob98E4sGEt
         thRGmIRQhVqNpQFpUk76Rh+nqiYB/0jNlTyZGPcmSW/bg7isMsRqBmNhnl4S8v5LFeDG
         7eiCf1irzm1L7P103YrZdiWQeFzShoX9sFnfhrL4J0JMu0SzjcUAKuVsUZAoYNVlUKin
         QX3eHwsBn3kA9N1KD2Mx2qfbAobl1dsefmiMUhyqrIxm8J0YTZmg78AGE6BnhEA03Grq
         N/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065200; x=1796670000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=clExWjkvHoei8TuqsJAiqbpXsTO9Hl23oRVGyQmb0X80Gil6cegmUeLCC7hMsXHVD5
         cBaLog286Xzpvg8tbId5ma3GOFEkqt1v//1Wp9zbhzarqhFvmVLobDWjhnJR2I42+Yp0
         G0E9unJDZU5pInP2cxjlYlfbUYu5AZh5Dr/nL1P4uYwsko+yxBxntBZvfRvcqH+6luM/
         xi4+rjBRcL250wuPWrvyoSFlGCV2Hpjl2VFZ1zw969uVrMWcU6xQB80gUt+4NsuxyZsg
         0DxMiRiV00I6teN3kL0zQx/zgO25MUGy3pe3EToAvZPSViI0ULCnnRr1GxPZwYZDkkuF
         eJ8w==
X-Forwarded-Encrypted: i=1; AL+hErE07pPOJHSGGeLucBtph4VzeJzicD21Glll16774zxi8nQ8TAIEAYnTVpf9zBPAtlDmLZzd4QJrBUg=@vger.kernel.org
X-Gm-Message-State: APuU4Z85L1JPEV1fcX0yoQv1eIMvxTE+rqxJBMq1Fqm9m3KI4masiJhe
	cOcvqIOeKIc2MoeJqoX9mo3mzz04w9pQc9Cjt1G3TobmMsQWd7XN7M8cRetf+73xAqxYQy4nu7b
	tggdhgrH/Y5oApz7yeURZaJ03Rlk80pBIaC63VdJ/
X-Gm-Gg: AZFdTZcy1xMP9QvL8gVD4SKn98vyk2VxtdpD19DDvIerH693/Qv9naeVhfWTyTd8Ipa
	r0Ac2Ik2OivW+h5z0nwdrlMLDquQoqm2UC7T2knOiQhdvML9LZqn+ja1HsRxo6dHGqyzNyFxma3
	KTauZIFppKjLERHwOUJazJKY2LRpVJVJl1w0QOoE55qXtHsCLbPcXnjA4nqISQlikZmxXJd+ZhW
	X1A3jLTlY+pADGxCnk8hA1Gl77W4cnNCi4VxmXYqct4OLGtnFvcJP0QNiNITDWsCm8EWy8eD3EX
	evhB87uobFtd77GLzed+mQKpG1HEn7jnvqPIbNuzXNlwXrTfbVEhS62eqChm3U7qB3P45lAbkR8
	qEXYyBzF4yJ4gO3tw+InaKfQtKqWhm0Q2Hzlv
X-Received: by 2002:a05:6512:3f0c:b0:5bf:b22d:bf30 with SMTP id
 2adb3069b0e04-5c1bc8466b1mr12059552e87.11.1796065199611; Mon, 30 Nov 2026
 10:59:59 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
In-Reply-To: <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 10:59:47 -0800
X-Gm-Features: Aa3M54r7TqyfX9Nbj1U-RY5BLpaEuHTu_WeFEQqMym5W_iCa_Jm4TZTy_nuPGHs
Message-ID: <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[replying twice because this is two different logical threads]

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Fri, Nov 20, 2026 at 09:09:47AM -0800, Andy Lutomirski wrote:
> > Define a whole new set of privilege bits.  As a
> > poorly-painted-bikeshed option, I'll call them eprivs (for exposure
> > privileges - it's a crappy name but at least it's pronounceable).
> > EPRIV_NET_ADMIN: may use traditional CAP_NET_ADMIN abilities (all
> > CAP_NET_ADMIN checks will also check EPRIV_NET_ADMIN)
> > EPRIV_FSOPEN_VIRT: may fsconfig, fsopen, etc a virtual fs like fuse or
> > tmpfs or overlayfs.
> > available, and that my epriv proposal captures much of this but the
> > cap_userns proposal may be too coarse-grained.
>
> I'm rather skeptical about this. It means yet another set of completely
> new bits that will have to be checked all over the tree. Some poor idiot
> (aka me) then has to keep "may use netlink at all" or "may clone a mount
> tree" meaning the same thing while the code behind it gets completely
> rewritten. So especially for the VFS part I'm very very skeptical. I
> would absolutely consider splitting various mount operations off from
> CAP_SYS_ADMIN into dedicated capabilities and I'd have a pretty good
> idea of what they would need to be initially. But new "attack bits"
> don't really do it for me.
>
> I don't think that plumbing a bunch of separate bits on top is going a
> good direction. I remain confused why we would go down that route
> instead of just breaking CAP_* bits into finer pieces and massaging the
> codepaths accordingly.
>

So I think there are two ways that my epriv thing is different from
cap_userns.  On reflection, I think they're actually sort of
orthogonal:

1. My proposal is completely decoupled from userns (aside from the
fact that I suggested a bit that affects userns creation).
Specifically, my bits don't have the complexity of being tied to a
userns and don't have namespace-related evolution rules.  Instead they
are simply a task-based upper bound to the privileges that may be
exercised over *any* namespace.

I like #1 - I think it makes the API simpler and it makes it easier to
reason about them.  The cap_userns proposal could be switched to work
like this, too -- there would be a cap_maximum or something, and
ns_capable would return false *regardless of namespace relationships*
if the requested permission is outside cap_maximum.  (I'm not wedded
to that name.)

2. I'm making finer grained capabilities than we currently have, and
they differ in a couple ways.  First, most of them split existing
capabilities into smaller pieces.  Second, I think it's valid in my
scheme to take an operation that currently does not require a bit,
make it start requiring a bit, and default that bit to on.  I think it
would be confusing if we added a new capability that was default-on
(included in cap_ambient, etc).  Third, I'm actually doing this with
EPRIV_TUNTAP and EPRIV_UNSHARE_USERNS.

If you have a way to deal with #2 that is tidier or more maintainable
than my proposal, I'd love to hear it -- I'm not actually thrilled by
the idea of adding a whole new kind of permission bit.  But I haven't
thought of a better solution yet.

I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
new bit using the existing capability system is straightforward.  I
suppose we could say that CAP_SYS_ADMIN also grants it, but then we
have sort of the same issue as with NNP: there is lots of existing
code, including things that will live in containers, that wants
CAP_SYS_ADMIN and won't know how to handle having only a subset of
that subset does not involve having the literal CAP_SYS_ADMIN bit set.
(Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
confused.  I even have a script that does that for reasons that I
consider to be utterly ludicrous.)
