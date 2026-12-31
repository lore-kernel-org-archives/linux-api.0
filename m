Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738714;
	b=zIvLLLSWKui5Iy2otb0K69ZD1Nx+sz0GuTIC0G1Q/pTnJ+KnfBWeUOnCcnra6tNmNPPc
	 9MI5/dgAegpygfh5gcHQNCstRjBMyhwV+YpteMukRA8UYOvJ4JDPGQjfAPFkco5rJxWVL
	 NH/gFHIwgrTpPGEc9D0YZmC5IY40vqNsTF7VqM/GlAYsMbtbJxWdE7O7Dr+lJE+x6zXlg
	 U7GhcVyE1uRn7MwmiPZmEutP8/yVnMHyFZd9vMmIRPJRcO+CGeBq2YxTkZe28BCr5pXhe
	 7okv9T66Byj3PzndHwBrh6q4WacXlmeLdFUbGIbpSUhNKX2CuuO+ngxtqGaURcHp2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738714;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=T879z+6yg2zbCQ0ElhbtRELRO8wH4qVranVGBOEOIVY=;
	b=XPJH+Yv+8VomIczXQCvMGV0FYL3Aykc1RNZD8VNfVHWRY0lU5hCjdqkYcsKhSijKPm1x
	 xQ3l6DLIQwRqbdTNsLFsS2iDCObBFbNORs5MWsGb796GIg7+MbVXS3NRsJLNvYMRv7WSI
	 CiI9t3UvrD7Ag6P61yLM/JTHGQ8+FiwSc9Xj5/F4IRI44WTAydfNMqi61sT8xCmNf6euX
	 oOI/eSIvZF7ikC9EsoCD4VKAVADNDSaC1MN5cYOcFu4k3J79fODHl5q3UwmJwAqvQGF+D
	 MsYKjqkmI9LmIQofxaEEOSjgFs2ftE/oy2W8w+3dHNBinJ8eJGzVBMzlFpfnbzdHuEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b="h/BcSDPq";
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9AD606A31F;
	Thu, 31 Dec 2026 17:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA9AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=h/BcSDPq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1798738712;
	bh=Fo6DQq6lONhcMkGxRp5uGo0zTUoBbIlMPYzNeSkymy0=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=h/BcSDPq6I5f9RWFL//Ane+RvNoT08Q0zauZY+EMR/iAz05XCsNiYDvavO51UIujg
	 TjWLOQE2WIDPB8ijoV0jS50krg/JdA5Y31iOLimTxSz7ORcjSgBhF/QZgh5QCQmQ1t
	 WKeqvptEN5lPNSDN6S5ByIs23tS1W/FSnxjtEGvA=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 7F43C1C0388;
	Thu, 31 Dec 2026 12:38:31 -0500 (EST)
Message-ID: <d9c3b55f6f9f7f8ab9b1ac992ec58b82fdfe3924.camel@HansenPartnership.com>
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Andy Lutomirski <luto@amacapital.net>
Cc: Andy Lutomirski <luto@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Christian Brauner	 <brauner@kernel.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Jan Kara	 <jack@suse.cz>, Jeff Layton
 <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,  Amir Goldstein
 <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, Sarai Aleksa
 <aleksa@amutable.com>,  Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
 =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?=	 <mic@digikod.net>,
 =?ISO-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,  Colin Walters
 <walters@verbum.org>, Paul Moore <paul@paul-moore.com>, Serge Hallyn
 <sergeh@kernel.org>,  David Howells <dhowells@redhat.com>, Jarkko Sakkinen
 <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>, Eric Dumazet
 <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, Abeni
 Paolo	 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "David
 S. Miller"	 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Simon
 Horman	 <horms@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jiri Slaby	 <jirislaby@gmail.com>,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, keyrings@vger.kernel.org, 
	netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 12:38:30 -0500
In-Reply-To: <0B59E4AA-3E2B-4CFD-BABA-86873AD477F5@amacapital.net>
References: 
	<104f4309d22e1b78de64d7f2e73f2a9f9e16e91e.camel@HansenPartnership.com>
	 <0B59E4AA-3E2B-4CFD-BABA-86873AD477F5@amacapital.net>
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-31 at 10:52 -0600, Andy Lutomirski wrote:
>=20
> > On Dec 31, 2026, at 9:20=E2=80=AFAM, James Bottomley
> > <James.Bottomley@hansenpartnership.com> wrote:
> >=20
> > =EF=BB=BFOn Wed, 2026-12-16 at 12:31 -0800, Andy Lutomirski wrote:
> > > On Wed, Dec 16, 2026 at 12:20=E2=80=AFPM Josef Bacik <josef@bacik.io>
> > > wrote:
> > [...]
> > > > - Only the process that opened a file can seal it now, instead
> > > > of everybody with the same uid.=C2=A0 Otherwise a child could use i=
t
> > > > against its parent (G=C3=BCnther).
> > >=20
> > > I continue to think that this is problematic.=C2=A0 And I still kind
> > > of think the best solution is to make sealing be an open/reopen-
> > > time operation instead of something that one does to an existing
> > > OFD.
> >=20
> > For container managers that's not going to work because a container
> > manager likely wants to do privileged operations on the fd before
> > sealing it and passing it on to the container (say
> > creation/modification of configuration or attestation data and
> > passing it on read only).=C2=A0 If the system only trusts the container
> > manager so far, the latter may only have the bare fd to work with
> > and so might not have enough access to reopen ... unless we add
> > some kind of new O_REOPEN flag to openat that actually does a
> > reopen of the underlying struct file*.
>=20
> That=E2=80=99s more or less what I meant.=C2=A0 Imagine a syscall like
> reopen_sealed(fd, seals, =E2=80=A6).=C2=A0 It opens a new OFD referring t=
o the
> same underlying object but with seals attached.

Well, sys_dup<n> does that but it installs a new fd with the same
underlying file object.  What you want is a new fd with a new struct
file pointing at the same object as the original.  There are marginal
uses for this outside sealing (like a process wanting two fd's with
separate offsets into a file) so I suppose adding an O_DUP (instead of
O_REOPEN) would cover this.

> Windows has had DuplicateHandle, which does approximately this, since
> the early days of NT.=C2=A0 I grew up programming on Win32, and this is
> one of the things that I thought Windows did much better than Linux.
>=20
> FWIW, Windows has handles that have privilege masks, and multiple
> differently privileged handles can refer to the same opened file
> (called FILE_OBJECT).=C2=A0 We could do this too - put our =E2=80=9Cseals=
=E2=80=9D or
> privilege on the fd, cloexec-style, instead of on the struct file.

Struct file has no uniqueness requirements.  If a process does two
opens of the same file, it will get two struct file objects (with two
different fds).

> In fact, I like that idea. I think we will also want bits like on on
> cwd, root, and the results of path-lookup operations that never
> create a struct file (all the syscalls that look up a path and do
> something like readlink, chmod, etc).=C2=A0 Having a privilege mask that=
=E2=80=99s
> an independent object as opposed to a field in struct file might give
> a cleaner implementation.

Well fd is an integer in table pointing to a structure (currently
struct file), so what you're suggesting is effectively splitting struct
file in two.  I suppose we're sort of already accepted this by adding
the close on exec bitmap; however, I don't really see the benefit of
the split since we can do everything you want with a unitary struct
file.  If we really could save resources by having a light and heavy
version of the split where most ops only needed the light version,
perhaps that would be more appealing.

> Sometimes a good way to design something is to find an existing
> system that already did it well :)

Heh, I'll tell my colleagues that ... they like to hear about Windows
doing stuff better than Linux ...

Regards,

James
