Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735964;
	b=HaTL5CidmsjnBfVHKO/rMH1e6vldfxEscHc8XNHV7TJIWlzLg3qXQlMyOt0L1MzoSkWl
	 RzcsNp092c37emGt5LNShu8I/8ASgPCYN1tfFCC9k9PVnAN9uUGISM3H9kahRHqDxqXFN
	 IJx6i0nRrXOcj/oa9jxk6xuCNYizq4Hg+lW7u4dpp0P5Oik7se6KH47nQzyJHEIEBSx+i
	 MQzfIeiAQ56kFxNU5aSSAh9AVhQVBmg1LxVjw+ea/Yggopr6Yg5jQIoCILjLgbVk+EgHH
	 Q5U5z4VwOB/Ir8SSWby33fsDOBm4rqQwCvIBCFN3ZXs7+5sPkPu6tFOaOZq0YTpwaKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=u/KrAVUX/I6cfJQC4z6f6i6iOYLLDoAKCvrLWEsJ00g=;
	b=TZltvwzNcIuX41jZ6YikJNzgRbcxV9xsgx0Ne6MSZbSwOs56hbUoTIDQZIaZI3p10y/j
	 udqUuBOdCumtdh2w7sh3poXJMW5J9sbIJar4gURMiB/UTqtXNaC2vYbFOkUExuEo/oVdy
	 jn0e3sKqsSP/YHW332DEsRM15KJFoeBPfY/farwhmsF4RrcY0EJ0pK7aUevkWWU47dXDR
	 vfhZzeGPV8v2s952vBXrVaFAoVYcOJUv3ZNf0IRUmx28DuNHD20CxsmgAeawOsk3iTti6
	 vffTia6FMMPrU3eAPt5pKWJf3Mf7agny8BMiD/kdPCdmbccN2Qt5yOTLfN1o8HsW66A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XupB+yda;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FF8606A687
	for <linux-api@vger.kernel.org>; Thu, 31 Dec 2026 16:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FF8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XupB+yda
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-515e9ea9af1so4963908fac.0
        for <linux-api@vger.kernel.org>; Thu, 31 Dec 2026 08:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1798735962; x=1799340762; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/KrAVUX/I6cfJQC4z6f6i6iOYLLDoAKCvrLWEsJ00g=;
        b=XupB+ydaZQBgaZ8u7m9CQSj5duyIhgqnbWxUVNIkKXHpEvFfzUgabJJNtVPZL/jCyl
         x11/qHyNUvIVoILrK/+YiFCLi3Sr9fglxfNhrX/3xsrZ4pYlxhDcIG21yciRgzewvuO/
         AnsDvnLMYgx7mZxYyIMjf5GcLwsSYyz2qq9k3FT82ig/tHSzJgFBGySlU6n0Ny/8sVha
         hQvEU2M5istbH0yoFIYSO5q7BPTlZggghG7PvlqyyrX7rZqn2XqB1KPV2BSEP49VuC2z
         7Hz3yqQ0xlZqk0rN4MK6I3qBfD5Xl2eIyRk3ldtg2x142AFtQMTJ73EOQWWC+8/1VNdA
         SAPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735962; x=1799340762;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/KrAVUX/I6cfJQC4z6f6i6iOYLLDoAKCvrLWEsJ00g=;
        b=2TgccGhqTUWzbJhd5FsNd4N5ez//ox/B9iYX/fDar2MRuPDUjSbiE0E5YQUkIdrzFu
         Acu5GFW8AZcMmAsyz7qjb0B57eclRTdK8MM5DJ2XZaSwAiyx/av9rGNKrfiRZSO1FQ2M
         zum0c+s4qJKJtojm/vSuIBc2pJMPX2BWFKaIBXWV+dx/qW4/DgrJ0Ov63qZvFNzhc5W3
         thEW71qkA8NhbBr1VYLgzACVHo3ZokViEYy69whbCZZn4nRa+eDe27K+xDtc+hhr9zIs
         5gdafCExK8lkaSp3gtiGRyqSMonM9vrYm1Kx+IcLzmWGl8TRoBePfL/yKYLKO/T7ylh+
         wK6Q==
X-Forwarded-Encrypted: i=1; AL+hErExo1WdJdVcBV3K3akk7WRUo7cIjaBIidQMl3MDAbasu3ZgWDVLkklv4lsRSbhYfYvmI2Tzvgy7CR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsLtmLf16HJqQ7TJeS3EI1LYmW+tmTFeM4Q2HWdYRMm28TwZV2
	fO5nE9LYRfTA1K+jRE5LR47doS3yl/MJGwfdfeQUM1Z6JNvp7YTkvDjOO74OqeFTXH09UfIsrBV
	Wd2pNrw==
X-Gm-Gg: AZFdTZcNkQDOJIWqVQZvPu1H6PnICRE3ywPkTOUQA1ZO7sTnabaWTdqe49EGz1byGvo
	wJnYvF15ghJNpjtUAy4GhIwQ1a2g2B5YiikHOJa2fuybF2AKdOZMgCb7NATazknZDKwpDqIy+ez
	iFliBVZo2EsfuRejr5InmdSxcOU/cO/wHH1C7A7qvVU+LNKodgPjr0fmaH9g1uHmnGYusu5iDIj
	MOoZB/XTmVuVTsi83/VlCyOuDW//D7zjAUG8Qvd/vT3PZJdA/BAXITmgG9R/7YNDBLIZDyqDOR2
	QaCVn/GdXDb754hM1NbfjHNK5xuXJppg2EVL3vAyinY9ktOijcRhqXCGC1CIcB438yYtz0pnRBm
	MvYmtO4/2YONjBbHgrumMEh1vj+QTLiGadUWppJnX1wJTUvxYx6UW6Ipy0+iyhrEgPqDqreQ/Zz
	8prnhqsrWkmP85pPshHSSzSUDTya0QWKfra3Y0sD76e3aj7u7Qa2HJHitlI7olAPpf5vMCltnQg
	GFc4wHiFF0aq2nBe0M8T/NHYhnBGclcdCXKux8UVz6LvH+rlag7VpHiDLOKWk9IwX/UteovUowf
	Pf9aC86ZSenF90u0GgXl/g4rCkka+GepRFKjJaatIiMBvY76L2N50YhcgtICgYRWhfmr4jzte3W
	zcnQJ
X-Received: by 2002:a05:6870:174c:b0:494:9254:5b75 with SMTP id 586e51a60fabf-51a7741b88amr24382904fac.27.1798735962538;
        Thu, 31 Dec 2026 08:52:42 -0800 (PST)
Received: from smtpclient.apple ([172.58.167.242])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b31a3c9acsm23307754fac.3.2026.12.31.08.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:52:40 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
Date: Thu, 31 Dec 2026 10:52:26 -0600
Message-Id: <0B59E4AA-3E2B-4CFD-BABA-86873AD477F5@amacapital.net>
References: <104f4309d22e1b78de64d7f2e73f2a9f9e16e91e.camel@HansenPartnership.com>
Cc: Andy Lutomirski <luto@kernel.org>, Josef Bacik <josef@bacik.io>,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
 Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>,
 Sarai Aleksa <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Eric Dumazet <eric.dumazet@gmail.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Abeni Paolo <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <104f4309d22e1b78de64d7f2e73f2a9f9e16e91e.camel@HansenPartnership.com>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
X-Mailer: iPhone Mail (24B156)


> On Dec 31, 2026, at 9:20=E2=80=AFAM, James Bottomley <James.Bottomley@hans=
enpartnership.com> wrote:
>=20
> =EF=BB=BFOn Wed, 2026-12-16 at 12:31 -0800, Andy Lutomirski wrote:
>> On Wed, Dec 16, 2026 at 12:20=E2=80=AFPM Josef Bacik <josef@bacik.io> wro=
te:
> [...]
>>> - Only the process that opened a file can seal it now, instead of
>>> everybody with the same uid.  Otherwise a child could use it
>>> against its parent (G=C3=BCnther).
>>=20
>> I continue to think that this is problematic.  And I still kind of
>> think the best solution is to make sealing be an open/reopen-time
>> operation instead of something that one does to an existing OFD.
>=20
> For container managers that's not going to work because a container
> manager likely wants to do privileged operations on the fd before
> sealing it and passing it on to the container (say
> creation/modification of configuration or attestation data and passing
> it on read only).  If the system only trusts the container manager so
> far, the latter may only have the bare fd to work with and so might not
> have enough access to reopen ... unless we add some kind of new
> O_REOPEN flag to openat that actually does a reopen of the underlying
> struct file*.

That=E2=80=99s more or less what I meant.  Imagine a syscall like reopen_sea=
led(fd, seals, =E2=80=A6).  It opens a new OFD referring to the same underly=
ing object but with seals attached.

Windows has had DuplicateHandle, which does approximately this, since the ea=
rly days of NT.  I grew up programming on Win32, and this is one of the thin=
gs that I thought Windows did much better than Linux.

FWIW, Windows has handles that have privilege masks, and multiple differentl=
y privileged handles can refer to the same opened file (called FILE_OBJECT).=
  We could do this too - put our =E2=80=9Cseals=E2=80=9D or privilege on the=
 fd, cloexec-style, instead of on the struct file.

In fact, I like that idea. I think we will also want bits like on on cwd, ro=
ot, and the results of path-lookup operations that never create a struct fil=
e (all the syscalls that look up a path and do something like readlink, chmo=
d, etc).  Having a privilege mask that=E2=80=99s an independent object as op=
posed to a field in struct file might give a cleaner implementation.

Sometimes a good way to design something is to find an existing system that a=
lready did it well :)

=E2=80=94Andy

>=20
> Regards,
>=20
> James
>=20
