Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453082;
	b=KRIXsJOmRUf75uDRHI/Xrlzzi50c5A8MExZVN2LAHIVdmT296/K4UjDQIHcKJt764pS/
	 gp6vU33hKnZToy2mFW7BRpfPbWh0aMIEFkq6IHDeTI+iez1RMx5M7brcxbQ9YKK3plXWF
	 kZ+EoIbgCTbMtz89J6cuZPd1DKvvQoaGSKT3PIQh91DkzY7fzRYMS4OJwhtoKaL9U2she
	 RNnU+m3QZdc8TV3LkMn0tQz4vc+eGAwTGI+9d3vCW0WuyawZvvh+QdI9k7WTZDbAgoJRY
	 NPkc6oA2gP02JyS+CzlHfvT5NDZT8Khh4TELHl0b7GL6cxZLwh8wDwaKyR5Nnt7i8dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453082;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NG/OdPed+Ebj3V6LTSV/e+ATGa6cEPcPPiyHgNdvVHc=;
	b=NPt74jQmqjN2USKFMkKIUvmtRE9IxLQY/MJye4RZpGa9fB9OAPcehGr/4szZhWV7+02R
	 aUTW8L/hW6DuIhD44wxP8kDjh+GWWtHpT9z1i/Mtc4hnUXM0U8BwNTHWj3I0dldfSKxVC
	 XOlABZEcymJoubQLPp0mVPeo34q4qjcz7PavJ+Z2/+lqhXyRYGUAxlrn/2WI7w6znZaUS
	 WBjIRIjSN4wRBMIreOAyWWWcjd93boqDVuPzORdQ9lWRbPEEKQT72ZyKOXHkdFzJMrWN3
	 lqKUEougL8C87Rtij2KCZV7Q7+5gTXp7fKtJYrO0ci6CGIg3dS36pPCLKgbUIhMhMPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5YrBAdC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EFA606A691
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5YrBAdC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D341F01566
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453082;
	bh=NG/OdPed+Ebj3V6LTSV/e+ATGa6cEPcPPiyHgNdvVHc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=X5YrBAdCU9FVm+9oTavNFBDDp3Unl81cTNYmI5am/Gcuhp41xVq7h2+xBfCIH0Oqa
	 FnQbazNzw1T+dmCheTdFuBS0bOB+OiF/ZnmwupK8UgbTPXopRaichUEJUse9BIKpLm
	 Cztj051K/CmKib18yK4YxtmDcGt7K7dIIXgNWmLTtAXJdRGAMQrA8SH/WgbrMCz0MF
	 U+Lq5qpRHoLqb62hdJIWZes2qi00PLlP3R/6fMgIrdJYOTHWB1y/1DYRE/z+4SWth/
	 aRO11ZQkKFQ28HLqUj4lvdY+aT1FOUh5WQMAvyseUKdTAntrbrx+HdTd7Is4FxkV29
	 C0PJmk2hQSzvg==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1608436e87.1
        for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 12:31:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH8b8PcHlCkVycc9t6oOnHeRTnzwzlu5LvUVPrH9gt/IA9b2KzAdpmuOcHlzOHRnA6GxP49Nl6lSZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhTgXpUEI0+hz6FpqucF5cS8Iv8+i5D/vkNvg9iI+mF92vYeWs
	4wymO00L+WnEqy0V1LoYjTQa21RuXGw7yRnaKHt8U8438KPx3ljZDaJtLPu+P/j0zzhgyNdxLR/
	8S9STalw7SaSicWNpwai9OvJVKDmjpFvYjQnFG11w
X-Received: by 2002:a05:6512:a8e:b0:5c3:a7d4:392 with SMTP id
 2adb3069b0e04-5c54bff6da3mr1177699e87.51.1797453080886; Wed, 16 Dec 2026
 12:31:20 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Wed, 16 Dec 2026 12:31:08 -0800
X-Gmail-Original-Message-ID: <CALCETrXGmDqY9zv-e8z8=VDe=Aq9-MoHovyYXoEmc8zHhitZUA@mail.gmail.com>
X-Gm-Features: Aa3M54r9gfFGmUKrAPdBxfxisZGvneWi8PGWb6pMUR26PnO3XeX8-fzJJb8TRuo
Message-ID: <CALCETrXGmDqY9zv-e8z8=VDe=Aq9-MoHovyYXoEmc8zHhitZUA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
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
> v1: https://lore.kernel.org/all/20261214-b4-ofd-seals-v1-0-568b92b95aa7@b=
acik.io/
>
> v1->v2:
> - Added F_OFD_ADD_SEALS and F_OFD_GET_SEALS instead of using F_ADD_SEALS,=
 as
>   Jeff suggested.
> - Kept F_OFD_SEAL_ALL, but in a patch of its own, and F_OFD_GET_SEALS doe=
sn't
>   return it anymore.  Jeff and G=C3=BCnther would rather not have it, but=
 a container
>   manager that passes files to something it doesn't trust should get new =
seals
>   without having to be updated.

And if someone adds F_OFD_SEAL_READ?  I don't see how this can work
well in practice without causing obnoxious breakage.

> - Only the process that opened a file can seal it now, instead of everybo=
dy
>   with the same uid.  Otherwise a child could use it against its parent
>   (G=C3=BCnther).

I continue to think that this is problematic.  And I still kind of
think the best solution is to make sealing be an open/reopen-time
operation instead of something that one does to an existing OFD.

A middle ground might be to only allow sealing an OFD if the refcount is 1.

--Andy
