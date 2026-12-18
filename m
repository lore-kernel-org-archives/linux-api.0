Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797610596;
	b=abDTFffGt+7QGgRu4xn43T0uMRVtNl5VMbDdslHPRn02O7WrIWpt31ICzrzLhgRljduD
	 wPYGNusuLSpvZd8G8IabWxCiu/szL0WTHZXIthpGvBVg+nt83fJ3Uf4z0cnz1YuBLhHm3
	 qpTPoWqFYceP4skn4F3eLjYal8WL1BL3tiRjsl4kScaDM9+dtY7RokIHui1AQIEc8vWjO
	 MmqTHELAMRrwlFbKR1qaTMHtWIoIXTvula1d1EaPjsvBRHWiw9kJ5A7JdlegR/q85zlTH
	 +LSjRtosW/jdyncMivsr8oSb5m13DIsr+wtXfAcnFwDaP93wrxh4XAFq4m3AXf0EHLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
	b=vS/8P0CEK3MRthjypVnGNUHc4eytBjGLDJGb7k1SrJCTxWBjdcMYsjn17Zo4ghATy7qn
	 De/DDSL7XLpWmLBcf2Ym/6tiTL43d39tVvwjMK2fxDtw9jwkNxPJOsqv9qAMGYcVE7ZA5
	 SqhiWIeIXG2sikFYWtJJksNtwOXS5cMjlc+luEmPTYCbyQUf4ZR+ymSknH+yZz0EsJ/qA
	 AD7UoUcDiLBsDq6ej8XgGopYYrNlIHUjYPP5jwwg0p6loWYhWkYjVb+SMdubc2IREqoP2
	 wEPBEC3A/4uMmEijNNgvvt5ZQ60noVGHAfiCWV0vydDoA+DOlowGNEVa3dTwbFHALWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd;
	arc=fail smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC76B606A32F
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC76B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-923f3cc84f5so14254936d6.2
        for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610595; cv=none;
        d=google.com; s=arc-20260327;
        b=jUfFDYd9qkbnd5x9Yu8Vy9jdRjesdVlTYBJO+/eXSYGbUO2gUSiYx4fQKxrK6hA7Wm
         Uubi4jl4N9d7rnETHf14kWKun2EpNl1K33H04lkxXGnJjTXpFRorgqqTqXHkztS//I6y
         44ycPdjhn1Sr343jpaGHDEGaB+E6otfynV9hQJwUX84ICB0SZ8uVBCbM+KW2w/h4WE5C
         hMMG20bSisOeuoT/s5VBaXMcUU8UPLn3bShbZ4C0fzMIxYiOVthvAMBmrmGXN6aA5sNf
         NDLbV9mMdxY6XmpV2ZD8iXeeSHSXXR4kGPXbRD2Y29373b/l7UeRcKY+OWzzn3lYHSn/
         Y09g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        fh=bBSOR1i1/jx67Hy+qNMxmQvO3Dk3ptylOWM8O3Gy1I4=;
        b=BMLtLjRl13VFn5EytjxJNX8PzTa31vfxaqSUoXGqlAO46Ni4cyxQ8JmWhbfCLmIPCz
         I7vyVpOKTE5dg/9jdO6ZrECQdeuU/SECjUYM0gwpmhRRzKj984S4TFbM9uzP08HZscZV
         gCdNW8NqPoaZQhYfaUtcHUP0bwLKHceSMIHIVbX6MsB8jJ/lCF7AxFgNiIsYaU8ify/v
         VYsqvqVnWyju308jUXFNyvLE6pdEYOQ3nNlVgNECDD2H+KwamoixmkA2AnFGpJ6THLai
         oylouxihWJ6vaYSA5EO2UioKkwyj8HHBRlRQdMYeZ7vOSXl9J6qynkpmd2d67GtPxS6Z
         DNqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797610595; x=1798215395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=ob0xJXKddpMMPOAF2wx17xsS0XgvVefI7a8y+PrqvkkrbXK2jsPT21GSZo69tvNaMO
         333a48Tac7QYKnOnY0XY89KvJaYxjr8NQdCyLlxvHsuWtsHMtZmGB6ClACXm8aY9Izpr
         8jTf6XLDShGTyFGB/Q08XtFxmeqtLriR1qUKQnE1Nnjhib+te/WXjgaV6rbb/FXwS2s5
         2j3tbWQFPUnju5XiMQl04tgdALtmPFfpNp1uN8PCx+wiKlPqGFnweovvYeThc9rlRAm5
         A5mVPnJHIiSgesqoopwGzYD4R25nkonfDdR2pYgQd+F/MusvOlKCc48XLEwg+q/Rl5n+
         jjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610595; x=1798215395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=tcdO5+4KU8xe1v4ArVhJ5D2S9QE5vtJmWbenLF8FQS7zwFj7h6MFP969G5iv6TnBIC
         dHTACVLwNGhlNQR6TlSnrxT8VYcUX4z85tqt0HihmNdDgUbosWxeB9oyC1W1WdKHCBwd
         poTW5zs+gK05eNJub6CHc4wNAbFP17gAPvFQbtVfrQLB7Mc+p2nx6km6/sGPmUcbcVzG
         2CcZF9oxqdsikxA+bntfVI3pKi2P+EB1+H7vZeIQOvkIRv+CHCiQtdep3jRXiNXOoAwI
         EUo9yOunAw7C6UpAh92ylBTegUzvlFVORNR2ndFz2xY2nx6KfeEnX9OUnk/s77FZBsSm
         hONQ==
X-Forwarded-Encrypted: i=1; AL+hErEUD+GRQJaZrlRIAcTuEYN77OnpOrFzQmkC1sXcEZanq7gPagrRPiqXLGIsxeTSG3FfKdOaR2xJL48=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt04T0914mBmcOLyQoA9gPr9vlMmW0P2aNNv0WEAOFT/lstsuX
	XN6eGrmUpBVZMx5ExuYWqpSskfxCu4F9swOGd0CyadqDQFu2wBBRsCRJZ+FNOt6qvx6pH33gyff
	HWOyWO/ZV/9lklJ7Bu6VttVuWrRHBZytLpRSphY1I
X-Gm-Gg: AZFdTZcLtcCX8Ut9Skhhq8STyC7QQgylLNGZvi1prCtfrgQrlGa2YmvEYMbIJAnPG9E
	FywFmhkgROo7xQt5srW4l0KuWiA5wk5c4WNub4VxJHN7oIWMznhZEbI38ds5X4QGcOS23DyWoT7
	GmuouUIYFDlJ4AVwJyd6d+hexsvqGGlQpsTtEPVOQnUjKMuXLqQ2TIh5Vw/4Xzi5dhjNKNtfTYC
	3R8sOvoh9XR4XpIppszpV78CB1oQvs58Z1u4ObN8KcgEmlhV5FeHFmaZvIEI8A4GFXOfe0k1Vyx
	utEzcHbjLENg/GfD5RLQARsDTYSRs6SbCfxdjlPWvcNsK3cBJE3jB3bJnreQ9zGD5fPw8O4lo8z
	8dIg+ZBP5k3YuZmkAzId9QLPrfwGERRfmtouY27wobkxBOWAxGO2sN96dUtgwsqvR6s3gEnoGyg
	Nl
X-Received: by 2002:a05:6214:2f0d:b0:923:c6dc:a72b with SMTP id
 6a1803df08f44-9245336d32bmr112495696d6.23.1797610594750; Fri, 18 Dec 2026
 08:16:34 -0800 (PST)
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
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
In-Reply-To: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 08:16:21 -0800
X-Gm-Features: Aa3M54r8ln3rUiR5g7SGgyJDSlnIjZZeYsX7UxTPt5lhegA2MZur1qhHxQlaOJY
Message-ID: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>

>
> I'll go dig through the thread, but I think we don't want a way to undo N=
NP at all. The whole point was to make it permanent, and a lot of the secco=
mp and LSM logic is predicated on it being irreversible. Why is this flag n=
eeded?

The idea is that CLONE_NEWUSER | CLONE_CLEAR_NNP is both useful and safe.

It's useful because people want to run entire host systems with nnp
set but still run non-nnp containers on them.  That needs an escape
hatch.

It's safe because of the CLONE_NEWUSER.  If I'm a task (even
unprivileged) and I make a new user namespace, then I automatically
have full capabilities inside the userns, and I get to be root inside
the userns, and I even get to set the id mappings to make myself be
any uid/gid in the namespace.  So letting my children use setuid-root
programs inside the namespace doesn't do anything I couldn't do
directly,

A task in a userns is already effectively nnp relative to the outside,
and we already rely on this.  For example, a fully unprivileged task
can create a userns and thus acquire CAP_SYS_ADMIN inside, and then it
can set seccomp rules without nnp.

--Andy
