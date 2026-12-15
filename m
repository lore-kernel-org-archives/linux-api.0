Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347954;
	b=NBrBe3d0JwuXKEXGLDLeNedQKsJqW20ChOCzJamRUzEjeE2mtoNEFKI/ENwPRipcqn79
	 CgZvQQ7+4XKbFOkNyYGg28YOVQQAuR/GmXK3yahBgx/kP41U8gjH7mk36wROjcms3Vb4r
	 2bC95Ea4FaI9wmKzc2K040nnEnVctNvmKeyKFh9n++LJyx8tVO/4w0edTjs8GEsNrMEQu
	 XsoAhqZpX99ZCHMjpD40LgjREl6m+8Sfbd5AR9uQWThOzy4m61Uv9TGyPpb4FHjdFGbnl
	 7UiBS4U4elkfRU4BMhpHQWhzBX29QUnaVT/w9JNX+4WIC0Lcj5GGaJ2JGApoWUtB+fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=7hkourcSE9CavP9AFzvu9cGoIdsYPD4wYDqJZ4E9fAw=;
	b=R/BFGQjKlJoKrSMWbLVTnytKKtwMovjnNd6Coj3GWvA8skUXrdrvuwN2T6r0jyRUglvw
	 Ce48hlY4kx+nny177Et8fpJ6B7yZng1f2YO4SiIp2lh5R7NOLs0Mw5/lsfd9HH4rGvB+N
	 11/fw7YwcBUQgIcVEMoFQ23Vf7l3OA9R3dhFNynH+cNpWQzTFVpbCMu7rYQtsq18xGf2k
	 F3SwkrVcEsJ3S2m3mmS0VmOi/Uuj7U4cA1oEnS07ArH7SAvoOMnXKKOureXUAS7g0Uz3b
	 17Hs8BTU+pb4Ch49l78RF/RCOD6KzMXs84BkN98xa7oAZfYqfcOZlA3B5D0CLOy0DtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gnoack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ERG5jTmm;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E7A606A31F
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 15:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gnoack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ERG5jTmm
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc3915415dso8886595e9.2
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 07:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797347952; x=1797952752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7hkourcSE9CavP9AFzvu9cGoIdsYPD4wYDqJZ4E9fAw=;
        b=ERG5jTmmFK0weiO8ZdcjCE4VzxpRyW3IrnxBa7QFDqOfWb/lwIgd5GbtB70jDRtKVk
         QlL5QHMoA26c+odq+SbFx8BMckIUuOb7vufCNvfRYK/MyMjq+gQ/fnQwo5XJI4euhMDl
         No9ruy+emYvGiBWr7BTV9TF0KvbYxQN3evVIrFUUlC3eEqjDZyaVJRI6Lag9unAJun1A
         5eA6ucgEZlVcH1T9D1xzKdNAjJWncV4vakVIBfrMS81wJbK2gq8JVDtzZ+G/q9azfFap
         4pSUXHmnX1FtOlkv5GIFHgxLn5/n16HrUUhWkxI9fBmSaN8LQYkA4Uy7BOCRjS+S3E07
         j65A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347952; x=1797952752;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hkourcSE9CavP9AFzvu9cGoIdsYPD4wYDqJZ4E9fAw=;
        b=xb7GskI93FrJ/4Ay28piFAVQjeU3QfRaWpjjIWheHv5xiq2rC+edbKxTK/T9/0PyMm
         psRH/5Rb8qDUbKbojCoR8FLXCn/jKDjCg6cjKCUZEl3Ey7K8HS7ulUYBBCeK3dxP9phO
         y5elARV0ODIaqXJfq8MNinSjZV/yNbOtyqzQr8XQ68BcuWzxre+sKJkzfwxlpC+jXv24
         +HBNMCb4HskMEQej66XNb/BFyYolnS1WSFogXH9GVz8x9/zzKtzIx8swMJdCfABg7brH
         hax34By+SAUboxpdId7v0mqQOm8QIUnvlhFF/RbNBVuHAT1MZcUMfeVdd3Yr/hfUY4Ot
         +RNg==
X-Forwarded-Encrypted: i=1; AL+hErEvqtUXlHGaxIaN+BlipWQHk4QHLdO4I+N7qR8rl6dw0vLaZRDSvhHT+5ZiFIzyI9x4ESgOJz09UNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpdLK4xrk26q4ZkY0uWRGLcT3vd2Dq3c3l2ZddIvWfN3emetjN
	PuWEFg5jsAzJqFzjrofqaPvpGgXhKK1dbYFDTWA5mEy7n562gH11R7EBr2A054YgslQEuyb8+Lw
	N2XWW0g==
X-Received: from wrpz1.prod.google.com ([2002:adf:f741:0:b0:4b7:fd6a:1010])
 (user=gnoack job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:4513:b0:4a1:da58:1ee
 with SMTP id 5b1f17b1804b1-4bc368c02acmr199060215e9.31.1797347952150; Tue, 15
 Dec 2026 07:19:12 -0800 (PST)
Date: Tue, 15 Dec 2026 16:19:09 +0100
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Message-ID: <ayFabYutgXp3UohF@google.com>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
From: "=?utf-8?Q?G=C3=BCnther?= Noack" <gnoack@google.com>
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, "=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?=" <mic@digikod.net>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <edumazet@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hello!

To start with, I have huge sympathy for this proposal.  If I am reading thi=
s
correctly, stuff like SEAL_BENEATH would make it possible to build Capsicum=
-like
sandboxes where only access to certain directories works (combined with fai=
lfs).
That would be very nice. :) So, all wordy responses below are in the hope o=
f
driving this forward and weeding out issues at an early stage. :)


On Mon, Dec 14, 2026 at 02:37:33PM -0500, Josef Bacik wrote:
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

I assume that "mode" is considered part of flags here?  (Might be worth
mentioning)

Minor wording nit: s/changing its inode/mutating its inode/?  (The inode it=
self
anyway stays the same, but the inode properties change.)


A question about F_OFD_SEAL_SEAL:

You are not going into very deep detail on this, so I assume that the purpo=
se of
SEAL_SEAL is to prevent funny "spooky action at at distance" interactions
between processes that share FDs, such as a parent process opening the FD a=
nd
sealing it, passing it down to a more constrained (sandboxed) child process=
, and
then when the child process were able to seal the file even further, that w=
ould
then affect the parent as well?  So by slapping SEAL_SEAL on it before shar=
ing,
the parent can prevent that?

(a) Aspirationally, I wish it was possible for the child to seal the file e=
ven
    further for its own use case, without that affecting the parent's use.
    (Dropping the things that you can do yourself feels generally like a go=
od
    thing for sandboxing.)

(b) How about programs that already do file descriptor sharing across proce=
sses
    today?  Does that mean that they would now have a spooky sealing intera=
ction
    that they would need to fix by adding SEAL_SEAL?

    (For example, if a program seals IOCTL on its stdout, other programs us=
ing
    that TTY would presumably have issues detecting it as a terminal,
    determining terminal size, etc.)

It feels like these issues could potentially be prevented by rooting the
sealability of a file during its initial creation at open(), socket() etc? =
 That
would mean, either you'd have to specifically make a file sealable during o=
pen()
so that it then *is* sealable (preventing (b)), or you'd need to just direc=
tly
apply the necessary seals directly at file creation time?  (Yes, it's just =
a
quick idea, I don't find the idea of adding flags to open() very compelling
either.) =20

The other alternative that would address it is presumbably to attach it to =
the
FD like FreeBSD did with FD_RESOLVE_BENEATH, so that the flag does not affe=
ct
other processes?  That feels a bit cleaner and then presumably wouldn't req=
uire
SEAL_SEAL?  On the other hand, it requires more care for propagating it
correctly (e.g., https://nvd.nist.gov/vuln/detail/cve-2026-101306).


> Landlock and seccomp are for tasks, so you'd have to set them up in every
> task that gets the file, and they can't tell it from the other files that
> the task has.

FYI: Landlock does track a small subset of Landlock access rights attached =
to
the opened file (TRUNCATE and IOCTL_DEV, and probably the one about metadat=
a
editing in the future) - these are in the LSM blob in struct file.

When you pass such a file to another task that is not in a Landlock domain =
(or
that is in a different Landlock domain), the truncation- and IOCTL permissi=
ons
that apply are the ones that were in effect *at the time of opening the fil=
e in
the other process*.

FWIW, apart from these access rights calculated at the time of opening the =
file,
you can also inspect the Landlock domain that the file was opened with thro=
ugh
->f_cred on the struct file, so it is possible to tell such files apart if =
they
get passed around across Landlock domain boundaries.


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
> - F_ADD_SEALS.  Bit 31 says that it's not about a memfd.  fcntl.h reserve=
s
>   that for signed error codes, but it's never returned.  F_GET_SEALS has =
no
>   argument, so adding 0 seals is how you read them.  I can also add new
>   fcntl commands instead.
>=20
> - F_OFD_SEAL_ALL.  A newer kernel can have more seals, so a program that
>   uses this may break there.  Without it, you'd have to change all progra=
ms
>   for each new seal.

I agree, this feels like it is backwards incompatible.  (The reasoning is t=
he
same as in Landlock, where users also have to spell out everything that the=
y
want to restrict, so that it is backwards compatible.)


> - Who can add seals.  That's the user who opened the file, or CAP_SYS_ADM=
IN
>   in that user's namespace.

From a sandboxing perspective, I find that making decisions based on user I=
D is
always slightly irritating, since even within the same user ID, there are
processes at multiple levels of privilege, for lack of a better word.
(Different AppArmor/SELinux/Landlock sandbox, different seccomp policy, loc=
ked
into a failfs, etc.)  When talking about processes, ptrace-ability tends to=
 be a
better proxy for "who has more privileges than who", but I assume you can't=
 map
it to that any more when you only have a struct file?

The use case where UID-based decision making doesn't work well is the one w=
here
a process launches a subprocess in a more restricted seccomp/Landlock polic=
y
running as the same UID, passing down its pre-opened sealed file.  In that =
case,
when the decision is made based on UID, the restricted process might still =
be
able to seal the file further and that will then also affect the parent pro=
cess
who shared the same struct file.

=E2=80=94G=C3=BCnther
