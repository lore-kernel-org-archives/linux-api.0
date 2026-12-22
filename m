Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948826;
	b=Z98sXO5wa8Ad8DZfg5JvbDndQsYDWUTZXi3Z046g3bzjWfCh9gYlg9kxflhDM9FBhLzK
	 qNnOl9w94woxmbpVN08yaLsXIspTV2jZhbvhqv1pKwTAhH7bOrz5tTW7DmblIKMkd6zjV
	 JfNKGHZ+D03ExX7q+kM2y3TUwBgeeY3kPAgm9zZrpLyrlipavs1RCIN6qQcTA4bluFFyA
	 hXdrabOosrZA5Oko/S546z8KVxFQUygpZEhMDbDKjgc9HlB/1PbOy/hT1EHnDKR1K9YKN
	 ZlxeG0Ncv8YJWDqE1CvPtor8JyfOEAF8l6kIJno/y6FDsNKY43iVXre6uf9OZmViAPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948826;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YpGKXNlvQcjYpnq8OA81gLVFeK8uKjRBiu73jG6jiVQ=;
	b=s64hkRLyZ2JiKLXb9bNbGh/Ls8og6nnJsJflZvedfnl1rwb5GtR0wJeu8pdj9he71ZWT
	 kGOF5099tRMwHbgr7hs6PM1LDUYOIIdkN2IY5lHXmg8F37pQ9/kj2Ch0Ry3Gn3cQ3lEAz
	 GH5/kYBI+GvIIkurMco2ey/qRb/epNiW4kXpTXXwcEVsCEhlMnv7Fdi4qcEPwOt4Ya+N9
	 UiqQu8Rf1XsoYtYIFZGbpyhefLmRLdhmh5OBCAEGGI9ajsqXxgKRc+YPdn5TRKwPEjjOh
	 OnQ/YjXhifs0wTvItksuhKYxs9hmp7xAL7PYWKuEAyoC7l3mAXna9F7Uz3ALYifjs+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRA9aeQU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE176606A31A;
	Tue, 22 Dec 2026 14:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRA9aeQU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B07F1F000DA;
	Tue, 22 Dec 2026 14:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948826;
	bh=YpGKXNlvQcjYpnq8OA81gLVFeK8uKjRBiu73jG6jiVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SRA9aeQU2/zjayMKLMr0CYcFaC8NaUryaemMSku+rgVh11Prn80iCJGLmB1cF3d7c
	 haqp5iuQIcrsOKYq0mlTky5mi4aq+g8YutemYeFf3VffxTsiM/LEMhN9JAJqqDFexe
	 OA9RVij38wPptdsjsWGcbttDzS+DjGC03aHTvlB1jXNB9rOtZEK5TNBO/ZUEE8zO6u
	 4fgYlz8sjQG2LUCSd0IdRV7qg61HQTYKFRc6DgWTjBg19iEn8spb5XbZ9rBL25wKqI
	 0Fm8VZLT+DntHCNpWugDynSyGe9NWlospTxEDM3rQQvhy6TLaVsORFgnT6VFfhI6HK
	 wlFNNQSpxMmuw==
Date: Tue, 22 Dec 2026 15:13:37 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: John Ericson <mail@johnericson.me>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org, 
	Ian Kent <raven@themaw.net>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Alexander Aring <alex.aring@gmail.com>, autofs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Andy Lutomirski <luto@kernel.org>, Jann Horn <jannh@google.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, David Laight <david.laight.linux@gmail.com>, 
	Li Chen <me@linux.beauty>, Farid Zakaria <farid.m.zakaria@gmail.com>, 
	Sergei Zimmerman <sergei@zimmerman.foo>, linux-api@vger.kernel.org
Subject: Re: [RFC PATCH] man/man2/setns.2: Document FD_NULL_NS
Message-ID: <aypr5ZHFV1RngefM@devuan>
References: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
 <20261222080027.3214231-1-mail@JohnEricson.me>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pjht6qbncldfjgc4"
Content-Disposition: inline
In-Reply-To: <20261222080027.3214231-1-mail@JohnEricson.me>


--pjht6qbncldfjgc4
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: John Ericson <mail@johnericson.me>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org, 
	Ian Kent <raven@themaw.net>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Alexander Aring <alex.aring@gmail.com>, autofs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Andy Lutomirski <luto@kernel.org>, Jann Horn <jannh@google.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, David Laight <david.laight.linux@gmail.com>, 
	Li Chen <me@linux.beauty>, Farid Zakaria <farid.m.zakaria@gmail.com>, 
	Sergei Zimmerman <sergei@zimmerman.foo>, linux-api@vger.kernel.org
Subject: Re: [RFC PATCH] man/man2/setns.2: Document FD_NULL_NS
Message-ID: <aypr5ZHFV1RngefM@devuan>
References: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
 <20261222080027.3214231-1-mail@JohnEricson.me>
MIME-Version: 1.0
In-Reply-To: <20261222080027.3214231-1-mail@JohnEricson.me>

Hi John,

> Date: 2026-12-22 03:00:27-0500
> From: John Ericson <mail@JohnEricson.me>
>
> setns(FD_NULL_NS, CLONE_NEWNS) moves the caller into the null mount
> namespace, with root and cwd on failfs. This exact command, and the
> concept of "not being in a mount namespace" are both described within.
>=20
> The intent is that there will be more types of namespaces for which a
> process doesn't need to be in a namespace of that type, in the future. The
> docs are structured with this intent in mind.

Please keep the body of the commit message within 72 columns
Also, please use 2 spaces after period in the commit message.

>=20
> Signed-off-by: John Ericson <mail@JohnEricson.me>
> ---
>  man/man2/setns.2 | 181 ++++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 180 insertions(+), 1 deletion(-)
>=20
> diff --git a/man/man2/setns.2 b/man/man2/setns.2
> index 9e9315b38..81162217d 100644
> --- a/man/man2/setns.2
> +++ b/man/man2/setns.2
> @@ -34,6 +34,10 @@ directory (or a bind mount to such a link);
>  .IP \[bu]
>  a PID file descriptor (see
>  .BR pidfd_open (2)).
> +.IP \[bu]
> +the special value
> +.B FD_NULL_NS
> +(since Linux 7.6).

LGTM.

>  .P
>  The
>  .I nstype
> @@ -149,6 +153,72 @@ setns(fd, CLONE_NEWUSER | CLONE_NEWNET | CLONE_NEWUT=
S);
>  .EE
>  .in
>  .\"
> +.SS fd is FD_NULL_NS
> +Since Linux 7.6,
> +.\" commit: nsproxy: let setns() enter the null mount namespace

Let's remove this.  Please keep the commit reference in the commit
message.  I don't like the existing references in comments too much, and
would prefer keeping comments in commit messages, where git-blame(1) can
show them.

> +.I fd
> +may be the special value
> +.BR FD_NULL_NS ,
> +which refers to the absence of a namespace.
> +In this usage,
> +.BR setns ()
> +.I unsets
> +the calling thread's
> +.I nstype
> +namespace,
> +removing the thread from the namespace of that type it was in before,
> +if it was in one.
> +Threads not in any namespace of a given type
> +are as isolated from each other
> +as they are from threads in some namespace of that type.

I think it might be more readable talking about a null namespace, rather
than the absence of a namespace.  How about this?

	.I
	may be the special value
	.BR FD_NULL_NS ,
	which refers to a null namespace.
	In this usage,
	.BR setns ()
	sets the calling thread's
	.I nstype
	namespace
	to the null namespace.
	Threads in the null namespace
	are isolated from every other thread.

The main issue with not being in any namespace is that, in most other
contexts, not being in a namespace is equivalent to being in the global
namespace (the root namespace).  I think that might cause confusion.

> +For such a thread,
> +the corresponding
> +.B CLONE_NEW*
> +flag of
> +.BR clone (2)
> +and
> +.BR unshare (2)

unshare(2) will now have UNSHARE_* flags instead of CLONE_* flags.
Christian merged this a few weeks ago.  Thus,

	the corresponding
	.B CLONE_NEW*
	flag of
	.BR clone (2)
	and the corresponding
	.B UNSHARE_*
	flag of unshare (2)

> +has its usual requirements and side effects, but no main effect.

Which side effects?

> +It leaves the thread (or the new child)
> +not in any namespace of that type,
> +because there is no namespace to either clone or share in that case.

If we change to talking about null namespaces instead of their absence,
I'd change this to:

	Unsharing a null namespace results in a null namespace.

> +.P
> +.B FD_NULL_NS
> +must be paired with an
> +.I nstype
> +that explicitly names the type of namespace to be unset.
> +An argument of 0 is rejected,
> +because
> +.B FD_NULL_NS
> +does not refer to any type of namespace in particular,
> +so there is no type to infer.

It could mean to use all null namespaces.

> +Currently, only
> +.B CLONE_NEWNS
> +is supported,
> +but the intent is to support more types in the future.
> +.P
> +As an example of
> +.B FD_NULL_NS
> +usage,
> +the following unsets the mount namespace of the calling thread,

s/following/& code/

> +without needing
> +.B CAP_SYS_CHROOT
> +(see
> +.I "Not in any mount namespace"
> +below):
> +.P
> +.in +4n
> +.EX
> +prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);

	prctl(PR_SET_NO_NEW_PRIVS, 1L, 0L, 0L, 0L);

See PR_SET_NO_NEW_PRIVS(2const).

> +setns(FD_NULL_NS, CLONE_NEWNS);
> +.EE
> +.in
> +.P
> +The meaning of not being in any namespace varies per type.
> +It is therefore described under
> +.I "Details for specific namespace types"
> +below for each namespace type that supports it.
> +.\"
>  .SS Details for specific namespace types
>  Note the following details and restrictions when reassociating with
>  specific namespace types:
> @@ -195,18 +265,99 @@ and
>  capabilities in its own user namespace and
>  .B CAP_SYS_ADMIN
>  in the user namespace that owns the target mount namespace.
> +If the caller also joins a user namespace in the same call
> +(by specifying both
> +.B CLONE_NEWUSER
> +and
> +.B CLONE_NEWNS
> +with a PID file descriptor),
> +.\" See kernel/nsproxy.c:validate_nsset()
> +the caller's own user namespace
> +(and not the one that owns the target mount namespace)
> +is the one joined.

This doesn't seem related to null namespaces, right?
If you want to apply any refactors, please apply them in a separate
patch, preceding the main one.

>  .IP
> -A process can't join a new mount namespace if it is sharing
> +A process can't join a new mount namespace,
> +or leave its mount namespace,
> +if it is sharing
>  filesystem-related attributes
>  (the attributes whose sharing is controlled by the
>  .BR clone (2)
>  .B CLONE_FS
>  flag) with another process.
>  .\" Above check is in fs/namespace.c:mntns_install() [3.8 source]
> +.\" and, for leaving it, fs/namespace.c:mntns_install_null()
> +.IP
> +.\" See fs/namespace.c:mntns_install()
> +Joining a mount namespace resets the caller's root directory
> +and current working directory to the root of that namespace.
> +This is only where they start:
> +as usual, they may later be changed with
> +.BR chroot (2)
> +or
> +.BR fchroot (),
> +and
> +.BR chdir (2)
> +or
> +.BR fchdir (2).

This seems unrelated to null namespaces, right?

>  .IP
>  See
>  .BR user_namespaces (7)
>  for details on the interaction of user namespaces and mount namespaces.
> +.RS
> +.TP
> +Not in any mount namespace
> +A thread not in any mount namespace has no mount tree
> +and can never change mount state, regardless of its capabilities.
> +.IP
> +When a thread leaves its mount namespace,
> +its root directory and current working directory are reset
> +to the root of
> +.IR failfs ,
> +on which every lookup fails,

We should add a failfs(5) manual page.

> +even if the thread was already not in any mount namespace.

Do you mean that going from the null mountns to the null mounts causes
this change?  It's weird to talk about leaving a mount namespace when
you're meant to already not be in a mount namespace.  This seems to
reinforce that we should talk about setting the null mountns.

> +Without
> +.BR CAP_SYS_CHROOT ,
> +this is allowed under
> +.I no_new_privs
> +(see
> +.BR PR_SET_NO_NEW_PRIVS (2const))
> +when not in a
> +.BR chroot (2).
> +A root directory that is already
> +.I failfs
> +does not count as being in a
> +.BR chroot (2)
> +for this purpose.
> +.IP
> +.\" See fs/namespace.c:mntns_install_null()
> +.B CAP_SYS_CHROOT
> +is checked in the same user namespace
> +as when joining a mount namespace.
> +.IP
> +When a thread not in any mount namespace calls
> +.BR execve (2),
> +set-user-ID and set-group-ID mode bits and file capabilities are ignored.
> +This is actually not a special case,
> +but follows from the general rule that they are ignored
> +for any file on a mount
> +outside the mount namespace of the caller.

I'd entirely remove the paragraph above.  The page is growing too much,
and this redundant information distracts from other information.

You could keep it in the commit message, as a curious detail.

> +.IP
> +.\" See fs/namespace.c:copy_mnt_ns()
> +Such a thread can't create an empty mount namespace either,
> +since that contains a copy of the root mount
> +of the current mount namespace
> +(an empty, immutable directory),
> +and there is no current root mount in this case.
> +Concretely,
> +.B CLONE_EMPTY_MNTNS
> +and
> +.B UNSHARE_EMPTY_MNTNS
> +fail with the error
> +.BR EPERM .

We should add documentation for *_EMPTY_MNTNS.

> +.IP
> +Joining, via a PID file descriptor, the mount namespace of a thread

Why via a PID file descriptor?  Can't we join the mount namespace of
PID 42 by using an O_PATH of /proc/42/ns/mnt?  Doesn't it have the same
consequences?

> +not in any instead removes the caller from its own to match.
> +.RE
>  .TP
>  PID namespaces
>  In order to reassociate itself with a new PID namespace,
> @@ -305,6 +456,23 @@ is a PID file descriptor and
>  .I nstype
>  is invalid (e.g., it is 0).
>  .TP
> +.B EINVAL
> +.I fd
> +is
> +.B FD_NULL_NS
> +and
> +.I nstype
> +is not
> +.BR CLONE_NEWNS .

Let's use generic wording here:

fd is FD_NULL_NS, and nstype refers to a namespace type that does not
have a null namespace.


Have a lovely day!
Alex

> +.TP
> +.B EINVAL
> +.I fd
> +is
> +.B FD_NULL_NS
> +and the caller shares filesystem
> +.RB ( CLONE_FS )
> +state with other processes.
> +.TP
>  .B ENOMEM
>  Cannot allocate sufficient memory to change the specified namespace.
>  .TP
> @@ -312,6 +480,17 @@ Cannot allocate sufficient memory to change the spec=
ified namespace.
>  The calling thread did not have the required capability
>  for this operation.
>  .TP
> +.B EPERM
> +.I fd
> +is
> +.BR FD_NULL_NS ,
> +the caller lacks
> +.BR CAP_SYS_CHROOT ,
> +and either it has not set
> +.I no_new_privs
> +or its root directory is neither the root of its mount namespace nor on
> +.IR failfs .
> +.TP
>  .B ESRCH
>  .I fd
>  is a PID file descriptor but the process it refers to no longer exists
> --=20
> 2.56.1
>=20
>=20

--=20
<https://www.alejandro-colomar.es>

--pjht6qbncldfjgc4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsqhYEACgkQ64mZXMKQ
wqlV3w//ZBWbPdX1xHIRQo3z/5mylYizXjb8QPBu5ajeg6qzSK+oF+xr1orfEcpw
wjtiHkxy3YlL/Ft/nxj0IoSk7CrYrOGcYh+JbAkal3mNGjme682uf2BA9i8VnkGZ
hI5IZogIkOOxNjB/VvcyTLYUCBjYPHE+f7VkmFKdaz34lRV6xAzFMHP8JwMeESso
hxwEeM8Js21AIHtdpGBxkkPsw3+kDwU64jV+0RCJBQC5Zp5GmicMJFfTyTi/H5Ha
5EhSkthqpOhdCimMXYNvk5c1+W41+Tibjlx1wMwESkCFs0VCwSkqOi1vZshejdYr
637A1EcHC2ptDpOVQfex3VwwYNYjthN8bZ90lKS92a2bmiyD6eEhdoq6K1JPdQuN
t2wnAo8i6FTfV9VonNppAauyzUc2Ur9X0IY6Cav2x7t9vzkSizoqM9rntcYhQp5M
5TZAoJxGi4RxlbN1EdttlnNxdW4RcK5O7R25sl2sN1bCYq9k/QHimWcpvK80pTW3
p7Xuq0c5UrHuY42YQ2mRBcbatBmIFmrUa2SFcoA8u7iUYXFLJFLDLUkmY7qiGM33
JH/oHRT+MJplfm6p7J0ScCl6S8FO2/AXQXd+WBRVeYLFNxpkAhiebPDJ2Zx7Cl2G
NcO0Hm17dx/YOVm95p/YMh4u/ZW9bVWTxob6JDpBvsqxwwd3UCo=
=zcRX
-----END PGP SIGNATURE-----

--pjht6qbncldfjgc4--
