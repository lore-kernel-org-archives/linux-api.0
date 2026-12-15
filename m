Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359011;
	b=dG+sbwgip7hF3fj7TJ1CR+SZPXl/lHOgRj2/aaYGVbxbfpoPIdSHRz9blRSL4Asvw8Qf
	 9NIErkOt4GH1qJtwcV3Xvgt34Z/ctCYS3CJTYL1X13OXDox4iiZnMEiGROpzoQKvYEa3h
	 VMv1G/MqbCxUmYDGoXG8Ex4B7l2FpyQZDefRpLoXWRiPpQU0sLqMyMnZtp62tshdLXYGr
	 tJ2NyUMjYB7xlpeiJC4RxPkc0WYiUR0eqyr9wI4zev1n1Q2EkIiiwMUN1pELFAsMOF/2o
	 2KCcRWR10FHJAG4n5e+Mmsu945+dMSnalLspgkKuaQgwQ6RQoyQxJtXZUUh+e1xwrMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359011;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D05rV5vK4xKdx8QBaJfdvfr7Xeypy+JApvWmPQVPpyk=;
	b=sL6Cdqhv7wudL2U/Q0XPROynGTY7W4k1i6+civTrxoz3cxscxScdUV6EU41KOpxL4ezN
	 0dMLicVkAVr3L1kV/zhIJPMNDTimBO1TE8XQiSBFUmcI+6U8Aa65SeXq43deUXZgZef8J
	 Y4oXjjN9reWkwU5JdjI3fO4e/1Ee/JmP2ADDMCfWnw7vxJkrUkVfOn8OJ6hgjHS8i4bTi
	 H+UovQTZykDL5EvDk8pKvTkZJsXLu9uO4c+RQY/fbPyaHuEEV2XSb6h1x2IPQygfGY/Rs
	 w7TzwryJnf+X37omXDMTF+D4QGcsnSOfhddaEEX8vA9B2CMLDnITPiTLJidYdMlS21Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aa5s6fT+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED1D606A322
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 18:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aa5s6fT+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41D741F01579
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 18:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359011;
	bh=D05rV5vK4xKdx8QBaJfdvfr7Xeypy+JApvWmPQVPpyk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aa5s6fT+3jNdv8T8J3khRwGRbFanEm5h42qvSIniYoaOcoK+OIsOEblXSbK2mFeEH
	 Grm53FupVfEGOX1wKkjGgYg1enrCy6o13SO6eXzT9lePYj0vc8nfHrjLwySui5NIEO
	 6h4xOKpLObNUyKFKv9ipA2DON/Si9M6dvqUbWmXWFYENrqTZjsMviGUiL8VrqpHK+1
	 NkrNpMV6PTRkR3rOHTY92G/IAPx4ZzK64pnv4CaxFd5gWVeR61SqxX3SO82vzZOLlI
	 7M7U2U6Si6CskJoel4t3QkFD0YeoQifMJsEiJ7H7oJr499jyhZywcRyDGfwd4FlByg
	 OXYMbHZOFsUVw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so10450191fa.2
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 10:23:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHdXJse20tvhd+7n4j4iUZUa6baszgYgDBT8A+h6kNg9GUl8ctFtYias3ajx/bRTOQNVpBi+i7bfXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLlsdNhlv+jDBj7MYR/FEvzm7np+ftVWKBadt1InLuQfgysbvK
	E7c2APuHHGwg0JOCy54tX4rzUNDYeawEL64qVyLDLZDPJ2IukRv43u8o68M0h090IHBg9pRjnOq
	2nPhu2F+QwcHgi0bmT9ESVCVThCUgis7VvMRNqe9S
X-Received: by 2002:a05:6512:3d8b:b0:5bf:f1fe:6c0e with SMTP id
 2adb3069b0e04-5c51892208fmr3611703e87.30.1797359009561; Tue, 15 Dec 2026
 10:23:29 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <CALCETrWJRV3PZOphC-5ovKwzVN6=ddKQEQd+T3-XnFBmYjLDDg@mail.gmail.com> <1797358464.571a96e4613e0f53@bacik.io>
In-Reply-To: <1797358464.571a96e4613e0f53@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Tue, 15 Dec 2026 10:23:15 -0800
X-Gmail-Original-Message-ID: <CALCETrV_-TC3tnuFLWKmZbBJU_9JuTj-h87-mB5qNrTVkw6Xeg@mail.gmail.com>
X-Gm-Features: Aa3M54ouitX7TZbrAoDiPFUzh6mJ6AYq3zJHUidXlMZBIyukaVbPTYx0M0vhiko
Message-ID: <CALCETrV_-TC3tnuFLWKmZbBJU_9JuTj-h87-mB5qNrTVkw6Xeg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
To: Josef Bacik <josef@bacik.io>
Cc: Andy Lutomirski <luto@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	Aleksa Sarai <aleksa@amutable.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Jens Axboe <axboe@kernel.dk>, Eric Dumazet <eric.dumazet@gmail.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:20=E2=80=AFAM Josef Bacik <josef@bacik.io> wrote=
:
>
> On Tue, Dec 15, 2026 at 09:26:46AM -0800, Andy Lutomirski wrote:
> > I've actually thought about this quite a lot, and I like the concept.
> > Sadly I think the formulation you gave has a big hole in it that will
> > either make it have quite limited utility with normal software or will
> > make it unsound: non-OFD paths.  The big obvious ones are cwd and
> > root.  If you have an F_OFD_SEAL_WRITE OFD to a directory (did you
> > really mean to omit that from the list?) and you fchdir to it, then
> > you have just exposed the struct path without the associated struct
> > file.
>
> It's the first one.  A sealed directory always has F_OFD_SEAL_BENEATH, an=
d
> then fchdir(), fchroot(), open_tree() and everything else that turns the =
file
> into a path fails.  That's in patch 7, I should've put it in the cover le=
tter
> too.

Oh, so "BENEATH" doesn't mean that openat is restricted to only
operating beneath?  It means that you can't use it for resolution at
all?

>
> So you can use it as a dirfd, but not as the cwd or root of normal softwa=
re.
> That's enough for what I want it for, and FreeBSD doesn't allow fchdir() =
with
> FD_RESOLVE_BENEATH either.  If somebody needs more than that, we can put =
the
> seals into fs_struct like you say, and then fchdir() can keep them instea=
d of
> failing.
>
> > Less insurmountably, there are whole lot of code paths that use
> > struct path and forget the association with the struct file
> > internally.  And there is even code that never has a struct file to
> > begin with, including basically every *at API that doesn't actually
> > open the result.
>
> That's why I left out F_OFD_SEAL_WRITE.  For a directory you'd have to ch=
eck
> it in all of those places, and for a file you can just open it read-only =
and
> add F_OFD_SEAL_REOPEN.  F_OFD_SEAL_BENEATH doesn't have that problem, bec=
ause
> it's only about the lookup, and that has the file.
>
> If you want to pass a read-only directory, you can clone the mount with
> open_tree(), make that read-only and seal it.  In v2, mount_setattr() is =
going
> to fail for a sealed directory too.  But you need CAP_SYS_ADMIN to clone =
it,
> so it's not as nice as what you describe in your brain dump.

Hmm.

How would this interact with my brain dump if someone were to
implement the latter?  I think my brain dump is both prettier and more
generally useful :)

--Andy
