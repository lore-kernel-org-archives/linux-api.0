Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283296;
	b=GL6cHNXoWwOgSy6pD8Z1ZhEZ0kCRLXJKn1SNj9oRPIM0PJDswy+P4pt1hhPWbLyI3f8j
	 TaWJwqhxwr49xkmpEM1wG5m7czMyowqi4Lg0nH3+1yDP3Va6RBpHkHujVj71PFuo+ebbZ
	 h9FhHtaekT/uy5tnJ6zXVLX/WBclRgrOCbOwjH/mftbJ4rZAk/Pf8GbZjoJWZXkMY5CC6
	 dFMEAFq0Z/w39xciDhsAyIuszw2QjQMfJEq1Fewpg0GN0zIBw4ornuNhmyhPbR5eO9ADF
	 yqDYWRCKwj4kRTHb+4RgtdEQxEXsKwso6czYI7sA6UWsb3yCOi+CMXYEZyYV9yXxXkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283296;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=R8jDBNR0qUPjPO3Ijd2rr/x2z1pQ/lBrd6cyONIQTGI=;
	b=zPqlIk3klldxINfkMnve570dRvnBHLJzoLuLwlmUu+d91PcdTBRW/o+B2h09AZxz+TMv
	 1aZD7jUOzl2TCYmo4VraVb8X8slpC8oUM/8m8RJN4HsUoouuKnpcQl0Hlt8gc58knZxC7
	 pX0URRjcj5XTMxZcUJyGq35q0Styc3feaCtKQqA1RHFUfqyC69jM98KxriUDk8qy491e2
	 zWfLH4iyKYUx/+VS7GiBZToO4fbIZFvoleMYIi4XyoZyHXRYq1Tb4uZDz2L/RI8e5Epqn
	 90fqCvaTyXeD5E2XQXzbkYF1hSoBZgAFjuYroPLKB3e61Ko8SrazJ2f+rsJibDW/ppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXf8BqHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02E2606A31D;
	Mon, 14 Dec 2026 21:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXf8BqHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA941F00936;
	Mon, 14 Dec 2026 21:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283295;
	bh=R8jDBNR0qUPjPO3Ijd2rr/x2z1pQ/lBrd6cyONIQTGI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kXf8BqHDbxwMy0oTm76heAO1vIFSshHdJGyMzNKkoQ+/kYPIItPstmFOdSjUdtZVL
	 onHjY2xCC2el/eYRgeS2wXPb7f1XzwzgfUEs8JrGJkNHXaxx77co/6G04t8kd1WyeA
	 50m6+s/11ioIjbmlFDipOsCoFeBgjDdH7Ux2FHsw6+BsNFwZvU142obVfWay5PBGpZ
	 B32Ifr59tl2VgK1pnTQnKGezSBLiIrmAQFZLHI0gpzPgyFcr1J9BDqvsXvMpAXceDk
	 5ohmyFoBB9gokDW0htnzqo5uEMs19dFrEvCnh5Y5lvjT39+kYfXKf6INS+G1l9U7uO
	 6kbHEfoOL2vRQ==
Message-ID: <c5a7ef133960fc7d47600b4acf82d4b4053a1af6.camel@kernel.org>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
From: Jeff Layton <jlayton@kernel.org>
To: Josef Bacik <josef@bacik.io>, Christian Brauner <brauner@kernel.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>, Chuck Lever <cel@kernel.org>, Amir Goldstein	
 <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai	
 <aleksa@amutable.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, Andy Lutomirski
 <luto@kernel.org>,  =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?=	 <mic@digikod.net>,
 =?ISO-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,  Jens Axboe
 <axboe@kernel.dk>, Eric Dumazet <edumazet@kernel.org>, Kuniyuki Iwashima
 <kuniyu@google.com>,  Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, "David S. Miller"	 <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Simon Horman	 <horms@kernel.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby	
 <jirislaby@kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 16:21:31 -0500
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 14:37 -0500, Josef Bacik wrote:
> Hello,
>=20
> If you pass an fd to another task, it can do a lot more with it than you
> might want.  It can open the file again through /proc/self/fd with a
> different mode, do any ioctl, fchmod() it, connect a socket to something
> else, or leave a directory with "..".  There's no way to tell it "this is=
 a
> handle, use it, but don't change what it is".
>=20
> I want this for cells [1], which get their files from whoever creates the=
m,
> but I think it's useful for everybody who passes fds to something that th=
ey
> don't trust.  So this adds seals to struct file, a bit like those of a
> memfd.  Each of them takes something away from everybody who has the file=
,
> and nobody can remove it:
>=20
>     F_OFD_SEAL_REOPEN    opening it again through /proc or an empty path
>     F_OFD_SEAL_FLAGS     changing its flags, except for O_NONBLOCK
>     F_OFD_SEAL_META      changing its inode, like with fchmod()
>     F_OFD_SEAL_IOCTL     all ioctls, except for a few that don't hurt
>     F_OFD_SEAL_BENEATH   leaving the directory
>     F_OFD_SEAL_ADDR      binding or connecting the socket
>     F_OFD_SEAL_SOCKOPT   changing the options of the socket
>     F_OFD_SEAL_SEAL      adding more seals
>=20
> There's also F_OFD_SEAL_ALL, which is all of them, and any that we add
> later.
>=20
> Landlock and seccomp are for tasks, so you'd have to set them up in every
> task that gets the file, and they can't tell it from the other files that
> the task has.
>=20
> FreeBSD has Capsicum and FD_RESOLVE_BENEATH for this, which are on the fd=
.
> The seals are in struct file, so dup(), SCM_RIGHTS and so on don't have t=
o
> know about them.  The downside is that they're also for the task that add=
s
> them, so if that still wants to do any of this, it has to open the file
> twice.
>=20
> struct file grows from 176 to 184 bytes.  That's still three cache lines,
> but now ioctl(), sendto(), lookups that start at an fd and so on have to
> read the third one as well.
>=20
> I'd like to know what you think about the whole idea, and also about:
>=20

I haven't looked in detail yet, but overall this sounds like a
reasonable thing to add.

> - F_ADD_SEALS.  Bit 31 says that it's not about a memfd.  fcntl.h reserve=
s
>   that for signed error codes, but it's never returned.  F_GET_SEALS has =
no
>   argument, so adding 0 seals is how you read them.  I can also add new
>   fcntl commands instead.
>=20

I think adding new fcntl commands would be better. The weird "change
the flag namespace when this bit is set" is too clever. We have plenty
of space for new command values.

> - F_OFD_SEAL_ALL.  A newer kernel can have more seals, so a program that
>   uses this may break there.  Without it, you'd have to change all progra=
ms
>   for each new seal.
>=20

I'd probably leave that out, at least initially. Make userland specify
them explicitly. Do you envision adding new seals in the future?

> - Who can add seals.  That's the user who opened the file, or CAP_SYS_ADM=
IN
>   in that user's namespace.
>=20

Sounds reasonable.

> - /proc/pid/map_files, which F_OFD_SEAL_REOPEN doesn't cover, because you
>   need CAP_CHECKPOINT_RESTORE for it and tracers use it.
>=20
> Patch 10 has the details of what each seal covers.  The selftests pass wi=
th
> KASAN and lockdep.
>=20
> [1] https://lore.kernel.org/all/20261105-b4-cells-v3-0-bc9095937a84@toxic=
panda.com/
>=20
> This is against vfs.all.  Thanks,
>=20
> Josef
>=20
> ---
> Josef Bacik (13):
>       fs: let F_ADD_SEALS seal open files
>       fs: add F_OFD_SEAL_REOPEN
>       fs: add F_OFD_SEAL_FLAGS
>       fs: add F_OFD_SEAL_META
>       fs: add F_OFD_SEAL_IOCTL
>       fs: take mount_lock in path_is_under() only if needed
>       fs: add F_OFD_SEAL_BENEATH
>       net: add F_OFD_SEAL_ADDR
>       net: add F_OFD_SEAL_SOCKOPT
>       Documentation: describe the seals of open files
>       selftests: test the seals of open files
>       selftests: test F_OFD_SEAL_BENEATH
>       selftests: test the seals of sockets
>=20
>  Documentation/userspace-api/index.rst              |    1 +
>  Documentation/userspace-api/ofd-seals.rst          |  260 +++++
>  drivers/tty/tty_io.c                               |   12 +
>  fs/Makefile                                        |    2 +-
>  fs/autofs/autofs_i.h                               |    4 +
>  fs/exec.c                                          |   13 +-
>  fs/fcntl.c                                         |   63 +-
>  fs/fhandle.c                                       |    4 +
>  fs/file_attr.c                                     |    7 +
>  fs/file_table.c                                    |    1 +
>  fs/fuse/dev.c                                      |    5 +
>  fs/ioctl.c                                         |   61 +-
>  fs/namei.c                                         |  144 ++-
>  fs/namespace.c                                     |   18 +-
>  fs/ofd_seals.c                                     |  124 ++
>  fs/open.c                                          |   15 +
>  fs/overlayfs/params.c                              |    6 +
>  fs/proc/fd.c                                       |    1 +
>  fs/stat.c                                          |    4 +-
>  fs/utimes.c                                        |    3 +
>  fs/write_streams.c                                 |    3 +
>  fs/xattr.c                                         |   11 +-
>  include/linux/fs.h                                 |    2 +
>  include/linux/namei.h                              |    5 +-
>  include/linux/ofd_seals.h                          |   24 +
>  include/linux/tty.h                                |    3 +
>  include/uapi/linux/ofd_seals.h                     |   36 +
>  io_uring/uring_cmd.c                               |    6 +
>  kernel/sys.c                                       |    5 +
>  net/socket.c                                       |   91 +-
>  tools/testing/selftests/Makefile                   |    1 +
>  tools/testing/selftests/ofd_seals/.gitignore       |    9 +
>  tools/testing/selftests/ofd_seals/Makefile         |    7 +
>  tools/testing/selftests/ofd_seals/addr.c           |  366 ++++++
>  tools/testing/selftests/ofd_seals/beneath.c        | 1201 ++++++++++++++=
++++++
>  tools/testing/selftests/ofd_seals/config           |   11 +
>  tools/testing/selftests/ofd_seals/flags.c          |  414 +++++++
>  tools/testing/selftests/ofd_seals/ioctl.c          |  446 ++++++++
>  tools/testing/selftests/ofd_seals/meta.c           |  595 ++++++++++
>  tools/testing/selftests/ofd_seals/ofd_seals_test.h |  357 ++++++
>  tools/testing/selftests/ofd_seals/reopen.c         |  608 ++++++++++
>  tools/testing/selftests/ofd_seals/seals.c          |  552 +++++++++
>  tools/testing/selftests/ofd_seals/sock_util.h      |   68 ++
>  tools/testing/selftests/ofd_seals/sockopt.c        |  453 ++++++++
>  44 files changed, 5990 insertions(+), 32 deletions(-)
>  create mode 100644 Documentation/userspace-api/ofd-seals.rst
>  create mode 100644 fs/ofd_seals.c
>  create mode 100644 include/linux/ofd_seals.h
>  create mode 100644 include/uapi/linux/ofd_seals.h
>  create mode 100644 tools/testing/selftests/ofd_seals/.gitignore
>  create mode 100644 tools/testing/selftests/ofd_seals/Makefile
>  create mode 100644 tools/testing/selftests/ofd_seals/addr.c
>  create mode 100644 tools/testing/selftests/ofd_seals/beneath.c
>  create mode 100644 tools/testing/selftests/ofd_seals/config
>  create mode 100644 tools/testing/selftests/ofd_seals/flags.c
>  create mode 100644 tools/testing/selftests/ofd_seals/ioctl.c
>  create mode 100644 tools/testing/selftests/ofd_seals/meta.c
>  create mode 100644 tools/testing/selftests/ofd_seals/ofd_seals_test.h
>  create mode 100644 tools/testing/selftests/ofd_seals/reopen.c
>  create mode 100644 tools/testing/selftests/ofd_seals/seals.c
>  create mode 100644 tools/testing/selftests/ofd_seals/sock_util.h
>  create mode 100644 tools/testing/selftests/ofd_seals/sockopt.c
> ---
> base-commit: 4ee2c390d71c910f9d981bd18b895e6b85f572b4
> change-id: 20261214-b4-ofd-seals-491a8522e764

--=20
Jeff Layton <jlayton@kernel.org>
