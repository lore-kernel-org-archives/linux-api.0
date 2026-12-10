Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921676;
	b=2dVYdftkJfbDmG+yoy5Xna084lHpcea8zSwXXD4i32PL9wY9GBMfrIBiZZTz3jkb3KbW
	 CK8+ebkenDOHcNLS07ipe3tA9RsCBuavR90jGAXXbvxaivHo3bw5Ez9LLC3j7zGtksJWH
	 RiTIw6T6LCLxxJVFbhVbs+81wwWc86Sv1vQifH5+1orV7DvsU8HD4fZUrggAVhyElfY+X
	 vWdySCU55MCvA2Uk5RaQg4FeJHDUmUYKm//EikO8tGJIembA3hCVfaUv41U+hCT1jh9QG
	 ItpvpjZgxvTYxOYmA+RlYl7rfndT0TNpxNy/sudrK7HQvAlxNLAv088Ii7Gy6bjNNYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
	b=MvbxHW+AhF/QEmuZu8rNzWeebQ0fbXD/NcGgn3fiKK7YHk1zcXw0wk6VxXiPdh64Hq1r
	 p4lpM2dYIbU/FUdA5XiJv8AwWu2HT5rqKb9mfGKJBTiEgOUxGNx+yYQUGSN9IlsxgFY7+
	 tYquRiq3Sey1frHFR+Vp1FYdwUZLNV33yfnlN3BzoAPqOsH/UPBqshyf7fWkYP8OF/bhe
	 +hbGCqSGX8JtfyOIAB6i/yyUyr5Wwdn6alBJSTWfU1aOmWU4SpCOURuOej9OaZ3tLvrg5
	 98zQJVNrdv9rb7Qh3Q2vsoyJOXlIU7t6ONl7kdMrw0r6KJuNY1iHRBsVow73mhs45lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmFRJt3s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248EE606A327
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 16:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248EE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmFRJt3s
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso197871fa.1
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 08:54:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921674; cv=none;
        d=google.com; s=arc-20260327;
        b=nt5OeiRjl0PFkGVs3Nf72uwl2OOgF7f9phkV/6TiXV38Us+z2+l0HlM7f37adfkHNl
         CqUp3QN2qVx0xQb0BnR7tX9jXdP4g5YjDXSszV57xZsBxU3sVl7rE0xvbL+S5jwIrNhd
         qtePyB4hig16QqqgLQFy2k2k9+M9XpnC0Ok3qLUhG/GVzyPKW6Z5sMN+VmlxBVwPLrlA
         vZG73kddwVDlhCCnv8sFtd1l+jqDaLd/xNLyoVhKCw+kUWoE+ICcDfedyW/IwPEXyHfK
         I/shuC2uie5bSrJYIoHy7Jl04t/A+iCEh+NwbHL1A8unt0qUr6z5UoNAwXeaXsfVs4mi
         rCdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        fh=HlBWW4FHfldU5WKZTm0F3feGJiPVj1ulmr1GxTBsizo=;
        b=DQYoZyYUPXVuNedHcliFK0QhiXXZR4f08rTCPSEsZCue0RUm+P8LcBrb0KEgrWtKZ9
         z2HVYOYuFZPwPjGUZUOS5+JIX2YE8iWm0peK1UydavCOBPDO8a8G5C7KMDQu0ZZPU1wH
         eGIAznjPstNsSzH+VAg/C6GZfBkpgZMKpPLNJRTXe7Ss1+G4lW/d6pEz6vyifenkXMua
         Aa/8S1y7P4HD0lM592xOBA2hXT98YM3KymLRD6iyGrExRrKKA2bNJaPhNGdZzYBCfDA0
         y54kD6HzDPeSuLccjgKkDwekR+d2J+IAdAblFPtWnm6MWSQDnqhJPw74ByNoljLfjpFf
         3azw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796921674; x=1797526474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=FmFRJt3sySgtozFs0Xke2BDo9f4VXv8R6B+eAbvbCqazxkX3h8Ss9rVntYizB3J0zt
         AF7iHzeQwegvMgv3juCDTxL/uzyyn2WybwigDzk8BojgfAwIsqPPuetA1INioE0xuILZ
         sieYojQ970QuMZd0kgvl7N8lVI2PErUbCLZBZQ3Wu1P3b3wzK7d48oTlAdmPE9noJyL7
         eWa1ldXvZp4GwkdtO7Jp61O33bM+BI7pvVIn1X/uC8f59WMCaab1im/nPIHhDRzxo6P9
         6qr3nQJOgwtMtq5MSi/eDoRZx9A5dCCvGMcolcW9rY1nicigTUj82A1Zpa5wLropCO0f
         5Oyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921674; x=1797526474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=XSwbbkKIK1UHHsnTdUEV4ADeaMHQzK/IikFUSUumutclZdFePNEKs9eBkdrC7484Ur
         0ViI4g2fpYytv6q9PVezcJOD4LDaePLvcVQIa3H9Iz+GfbzExzX4Qaw3Zi76CpZoTcCa
         Z5wK/gMTVqSJFUIhISiEC8RRHb6DYq0INPIwh7jk6juHqKfnBTSb+XSXrExd2jGSNmGZ
         6y273ceUsGRs5mNF/Y/0lOUgoz8iyBnRMGgi6ag/soc2IZl4CiozjQ2idkJ/VQPQ4Blg
         dNI58WJmy4tyoS06FJWMEdi1Mqyl+njyUHrvUGhEcpNMoEF27//A64MNHGd2HGPFsxoZ
         8GTQ==
X-Forwarded-Encrypted: i=1; AL+hErHLNsQjyoYJ+b2ADFTpPHQterL7lTcYsNbz3qRBodSj/FV79r4dxr8IIOG/vkA1vhuGWhVMdvEur7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMC1M40I5+rPJWWmlUu06LTlCIfWANkPP+v5y1qX54GVdfpfQG
	qklUCrrdMOhis4pAxsmPsqd18077Sifj2v/yxYTwQ1PuwlCHlPLUZ/jZJ8uw4OMbnPRVRCv2mEs
	X1/yQethNsh5rlQR5vcp10L8tvEfZUFKl8MVXTHFm
X-Gm-Gg: AZFdTZftVW1OkUsQvKrWkrj2ZTzR1MT/dO7p5P9nlgiV8Dk5sbXuS0a+nHug7goRG9K
	m4ct8nkUJUzaYC4kITFCpNfBz0gPccbim/V9YE5GYBGtSYEVOu0lmyT9tGiXCY4rGfm+ASq2zMR
	7QU47Boi6RRakK2hojoyNMIMl0s7HJFzct9cAliLN25OH8BMlWYQyewWBVwa7zmW8SoDNUnURs9
	re8jBwOffEu13mQbPs+XorCBpCVB4bIdqIkf8EQFbOTzKU9K8Az4W8NRkIxz5gaa9r7GgSUNu8+
	NRGWSLFfwxs4MJljOcwJSQxAHGCcgpNmwVqS6WZ9ha6JK7v1nUFtC9cUbRkNOYFmezBLKxiad+t
	5+bgWMvhAgV8Gxk5KmkaKvOWwexKFra/deqrz3O/qLStg9QmSbyhWiCw=
X-Received: by 2002:a05:6512:39c1:b0:5c3:5382:e57d with SMTP id
 2adb3069b0e04-5c3b4baba56mr1861780e87.60.1796921674191; Thu, 10 Dec 2026
 08:54:34 -0800 (PST)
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
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner> <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
 <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
In-Reply-To: <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Thu, 10 Dec 2026 08:54:22 -0800
X-Gm-Features: Aa3M54qtDjlj5hSih-09BfoYjzGEPlAsx74bAoIYhEFO6y9h8U-5arXBrcNEZUQ
Message-ID: <CALCETrV1q7_3cWhjcCVxXQYYn72NPytHrkxeL9-AnB92Ap=ayA@mail.gmail.com>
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
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Dec 10, 2026, at 6:19=E2=80=AFAM, Christian Brauner <brauner@kernel.or=
g> wrote:
>
> =EF=BB=BFOn Mon, Nov 30, 2026 at 10:59:47AM -0800, Andy Lutomirski wrote:
>> I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
>> new bit using the existing capability system is straightforward.  I
>> suppose we could say that CAP_SYS_ADMIN also grants it, but then we
>> have sort of the same issue as with NNP: there is lots of existing
>> code, including things that will live in containers, that wants
>> CAP_SYS_ADMIN and won't know how to handle having only a subset of
>> that subset does not involve having the literal CAP_SYS_ADMIN bit set.
>
> Hm, it is what we did for CAP_BPF, CAP_PERFMON and CAP_CHECKPOINT_RESTORE
> though. CAP_SYS_ADMIN keeps granting everything it grants today and the n=
ew
> capability grants only the subset.
>
> This means nothing that runs with CAP_SYS_ADMIN now changes. And code tha=
t
> insists the CAP_SYS_ADMIN bit only breaks if someone hands it the new
> capability instead of CAP_SYS_ADMIN. That's an opt-in by whoever sets up =
the
> container and it's on them to make sure their workload copes?

One issue is that some items in the list are things that currently
work without capabilities.  Very notably on my list is unshare itself.
But also ptrace and maybe clone_tree some day.  There is a whole lot
of software that assumes that all capabilities cleared is an
appropriate state for unprivileged software that should nonetheless be
able to access most of the subset of hopefully-harmless things that
Linux can do.

>
> And don't eprivs have the same problem, just worse? With eprivs a task
> has CAP_SYS_ADMIN and the operation still fails because some EPRIV_* bit
> is off. And since nothing looks at the capability sets yet can tell why.
> So with a split capability the task at least sees that it doesn't have
> CAP_SYS_ADMIN.
>
>> (Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
>> confused.  I even have a script that does that for reasons that I
>> consider to be utterly ludicrous.)
>
> --cap-add=3DCAP_SYS_ADMIN keeps doing exactly what it does today though?

I see it as a recursion issue. Today, I can do --cap-add=3DCAP_SYS_ADMIN
to do my one absurd Dockerfile line that needs it for nonsense
reasons.  But if the caller is running in a container whose host has
given it the split-off capabilities instead of full
--cap-add=3DCAP_SYS_ADMIN in whatever new bounding set we add, then the
code in that container can't use --cap-add=3DCAP_SYS_ADMIN, even if what
it's trying to do with it is something that would be allowed.

This is a little bit analogous to no_new_privs.  Right now a host can
run itself with no_new_privs if all its software knows how to work
correctly in that environment, but then no_new_privs leaks into all
containers, which is a problem and is what my other patchset is trying
to solve.  If we split CAP_SYS_ADMIN and fully disallow CAP_SYS_ADMIN
itself in containers, then those containers are forcibly operated in
an environment without the it they're familiar with set.

This isn't a fully fair analogy -- the host isn't trying to constrain
the container by using no_new_privs on itself, whereas the host really
is trying to constrain the container by removing, say, permission to
mount proc non-pidonly.  But with eprov the restriction only affects
container code that actually tries to do a non-pidonly mount but with
a capability split the restriction also affects container code that
uses pidonly but is unaware of the capability split.

--Andy

>
> --
