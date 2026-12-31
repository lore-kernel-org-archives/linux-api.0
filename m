Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730419;
	b=A714Y0wrFkkLxEKtCcGTkUYgQH9h0bBsn0WbhJdrowTLSaOwPptTfGzGdUFElsGwG1X9
	 9UBLYjLb3S26ov8ZiTgsLAOvdPDrjzjeuhWpaWT9NY0oWEBI0Oyp0su5paMg3cHRs86iN
	 S4aRAy5NSQ2ZeDZFEBmD/lYvPajXksnVOuU6MPRmNFjnI+VrD0tymf5XIYwS9aWIC2MHy
	 rQO03TUMzG8TMkr/js1Wg+eLzMa+bNOK9ClHSxiSwCy4Av5T+QeIDSkm7iimSPshTsHd6
	 IJPz13JeU+U69d7LhruQSObx+ukZvetTulliyGoKZBoiYonPlr5saYFA1JKKBFJpo2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730419;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=wBrHBoVAs3SKThSUL5Y5X6IAfXpYb0GgLMJv7EeLWFM=;
	b=cB5P9ea0mWs4GuJTmIJczaw9B20ViWtfieh1iGrQXYuK+7QgfvCt3bSKXeIcpha6ywlw
	 fbcHMeo+UWz3KFIgMQ/jBkvP+CNYPes92HWgp+tytFtjCxXGOAE2hzxdJaVqQXzubvnV5
	 GBApt6zpYrlBqobZQjYX++6PY1qPN1xps0/kOJkkvGkNV3PQWHmYyCfl3DZUCb9J0jzav
	 IvluqENRcYEYejX8Vhm2BDrIdTUdoUFx1bVKvLHHU0sNiQNVDe7eJVLsB8cflxvweuruk
	 ephLFmFllziMkEbquKJQVI48m+4OmycfRnkFzl7Ws25TglUktGIO00W3xYXnQeUs5pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=GMDORGJC;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBCD606A684;
	Thu, 31 Dec 2026 15:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBCD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=GMDORGJC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1798730416;
	bh=pkGWZo658Rr3XS4xVhYXnmG+9cfkv9pZHcNbpSO6flI=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=GMDORGJCLZHdANi+EoN9iJ3uLw2TshJ2hIUr++5Mj+YtukpDW6UJNGuRx70hrIYxW
	 BbY7Iz2hKV8RWQKo1VYXMMRuGS19J1kBskH6V54RbMSzvcTYbhGhkBPUe4rxKVioro
	 LNSML85CibFap2TvaxmK2ZOHCrbKpuRVshN51vIg=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id A3B7C1C01C3;
	Thu, 31 Dec 2026 10:20:15 -0500 (EST)
Message-ID: <104f4309d22e1b78de64d7f2e73f2a9f9e16e91e.camel@HansenPartnership.com>
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Andy Lutomirski <luto@kernel.org>, Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro	
 <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Jeff Layton	
 <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein	
 <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai	
 <aleksa@amutable.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>,
 =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?=	 <mic@digikod.net>,
 =?ISO-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,  Colin Walters
 <walters@verbum.org>, Paul Moore <paul@paul-moore.com>, Serge Hallyn
 <sergeh@kernel.org>,  David Howells <dhowells@redhat.com>, Jarkko Sakkinen
 <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>, Eric Dumazet
 <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, Paolo
 Abeni	 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "David
 S. Miller"	 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Simon
 Horman	 <horms@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jiri Slaby	 <jirislaby@gmail.com>,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, keyrings@vger.kernel.org, 
	netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 10:20:15 -0500
In-Reply-To: <CALCETrXGmDqY9zv-e8z8=VDe=Aq9-MoHovyYXoEmc8zHhitZUA@mail.gmail.com>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
	 <CALCETrXGmDqY9zv-e8z8=VDe=Aq9-MoHovyYXoEmc8zHhitZUA@mail.gmail.com>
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

On Wed, 2026-12-16 at 12:31 -0800, Andy Lutomirski wrote:
> On Wed, Dec 16, 2026 at 12:20=E2=80=AFPM Josef Bacik <josef@bacik.io> wro=
te:
[...]
> > - Only the process that opened a file can seal it now, instead of
> > everybody with the same uid.=C2=A0 Otherwise a child could use it
> > against its parent (G=C3=BCnther).
>=20
> I continue to think that this is problematic.=C2=A0 And I still kind of
> think the best solution is to make sealing be an open/reopen-time
> operation instead of something that one does to an existing OFD.

For container managers that's not going to work because a container
manager likely wants to do privileged operations on the fd before
sealing it and passing it on to the container (say
creation/modification of configuration or attestation data and passing
it on read only).  If the system only trusts the container manager so
far, the latter may only have the bare fd to work with and so might not
have enough access to reopen ... unless we add some kind of new
O_REOPEN flag to openat that actually does a reopen of the underlying
struct file*.

Regards,

James
