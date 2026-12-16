Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453163;
	b=WMw5KwECXXCK9C0tcHN9AeEhQ7itpJP7OGQ3ohK00ddHuHfoQniBH4ToZLrYWX2Ro/fZ
	 UiQNSITCEQXUPzKG8Lt4wkihdO29t6D4NyUCha1yeyD6R92RO5VhQj8PEyzAqKAVnMDBu
	 5r2VCCfJ90/dS/DSsjPXU2WChB5IaXm2ErCOc16EC8SlejGrSWc8gMYXzd3Hp6RAttYYJ
	 vvvCYJqpAk7Q6lYnWfDROVt0Qf3agh0f7qOlcHGr65tQiiure1Rg6Pw+9wp7c27i/4oSu
	 37u0l3hssMvMlJY4UygpIcPsj3YEu4PsHMVS+86N2/nZ0jTP0VkMihMiDYvDdpBW1og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453163;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GNUVRjytzC2x7rNu+P+JstTJIMfIiKA8O6SecKDxPGY=;
	b=ZA+UGnnfMATdqZBikGcIhTCvk8UT060jXOqbYTl0XjDcCQgShtskapByMH6SuQmny1+A
	 T1jDYkBA/YOepUvviZX+ohnGI5fAmH87l2L+/pqaVyw46J65G7IiUr6qgMibQj2o4l5cs
	 t6bL6In5CAuU8oT9s9YhKkE2AMr8olSHPbtWlKtKsnCNBGN6dkombgj/EkshMfJCNGI7y
	 egeHZPj0LzYdt/LedJ4Ir4x0z/c9Ix4LFt7CQQrOS/Mo05QDL+DF5damI5w49+CY56JaD
	 qmY2rEA2LPXlhGb0AMO1T7KlcCgyc6oo5kmmxgXzZx7J3GFJjqv+A2GseZZmx7fI+kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxzdV4kw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A01606A6A3
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxzdV4kw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E89C1F0156D
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453163;
	bh=GNUVRjytzC2x7rNu+P+JstTJIMfIiKA8O6SecKDxPGY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FxzdV4kwHuya491fc9U28cSIZWobYppfkOvJjT2jIoWkmGUIZTZ5r9I3rdsHdcSNR
	 5dMn4vh5KRjgFjLaHH8XHLHu65VEf+3X+sKaPFXTaZQeklRlfx7Lhitg7x34xAAmAF
	 eL8KNuweIpq8TEbsIwvj0rLnO3jS08Um8CqCnEru0wWilFQldKXanl5X85dg/DAcnC
	 jsRSoFSHhybzM/6uw4LjtLPpysZqzHIV406dTTqRRIhbFgT5OKWsk1SGzPrY5tjeZ/
	 j17NtBzye1L6djpw6f8Enna72lRqQDqjB5m7DQ9iseoE8PkD4rjHUBcDRBfyXta0mN
	 MoZySDRiO+urw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so2112685e87.0
        for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 12:32:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqEoShRpjCTj51VpIZTwhnG+5vDJe6a+ACTXAWDohqwlhnH3Q6Wh6qrL0W62mYQDsNezqZdKw3lgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK5ip7MaJo3Hp6v5BzmsQVusvT/Vmjqwd0VQdMipiRjxt2/gLy
	Fmzs+Dx7AXHxslIhy2yUPKm5Yt6QRXs58AiaUEV46TZdmMWJXmbhdSabFCYdKazjRw2mGQVlStZ
	fY/gwBoKJ7N7ctEzYJaglOWkLKxEde6x2rlSZZpUG
X-Received: by 2002:a05:6512:3ca9:b0:5c3:994a:404f with SMTP id
 2adb3069b0e04-5c54bfdb85emr1333981e87.46.1797453161464; Wed, 16 Dec 2026
 12:32:41 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io> <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Wed, 16 Dec 2026 12:32:30 -0800
X-Gmail-Original-Message-ID: <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
X-Gm-Features: Aa3M54pUPwfOcU-SVvyjqDFQ3B9ugD-fyifVBLIu4DuXvMrRregMKgE6M5wmQQs
Message-ID: <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 01/15] cred: add a cookie for the process
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>, 
	Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, keyrings@vger.kernel.org, 
	netdev@vger.kernel.org, io-uring@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:20=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote=
:
>
> F_OFD_ADD_SEALS needs to know if it was the current process that opened a
> file.  f_cred has the credentials that it was opened with, but they don't
> say which process they're from.
>
> struct cred already has the keyring of the process, so add a cookie to it
> too.  fork() sets a new one, and threads, execve() and everything that
> changes the credentials keep it.


Doesn't the fact that execve doesn't change it (and setuid doesn't
change it, etc) seem like a further indication that this design is
problematic?
