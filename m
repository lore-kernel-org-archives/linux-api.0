Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052308;
	b=U0i0XR3JzQ0cQlmd8ZsVXIyoWJMTH7M+T4ZzbtHcgQmmUBGTgpz9cFlFJcy+yW3oAVYI
	 c3ozUPXCxFJtfm7XVFzXo03sfE5WoJJhbuSAIRzOw8afcjJOajMPjETszFvxDd6dhtx62
	 RnauL/eQdVgUi5ir9rWiuWn1RPRJTBj77aLxL+PnrO2GOqHraroA+sJqIMMK5a0RiV5Hv
	 wKZA/LVbXE6GtYfUtnDLBbBJg9BF3j+IlBrYCjGGdw9AC4Dk9EugT0DZZkEvvxRNJ2MOt
	 etezcG00tPhTNc6zh1DBitH6eoAJDZzXjWSmE8nzgGNx9Jeiyn6IZSJWjtoKDI+gJWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
	b=RNj2DFOuijOgZMNk6G5am+0LyJRLgwCzGqylne+lDSztTxlCSzf3QoD5C/p3ZNEbTak0
	 8OAJikVs3lW0faKBYxSlsAeQo0DW9fDDhrDVxpL5IP7metlE42ndLwPEJReUt3HspSMgi
	 LB0ivQhzN8oF3Ed0AkykSxIzgVJaWKXU7k/NjAxkeyk8ykn/81uG6MKGn/lliZwf1f09F
	 N5TPfiqx2qT4d0WGtQqTYxyGQtnVQ4nCYTtEQF5H3LGug8dnRrTaMqkuIyJEmHecGIpBx
	 /1WPP+F6FPaboQFJJHtAC0fibz2XpaLCZE8J4C2DCtudzoNNCq9157l4w+diOjQjV+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KJ1/MqUh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F315E606A32E
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F315E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ1/MqUh
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so13275117a12.1
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052306; cv=none;
        d=google.com; s=arc-20260327;
        b=dyQ13NnA2XrrLnr9xx8nCk5aDqJ2bi7FAIFfI2tRF9FP8oSgwJ+2pQaBB3RzbLquG4
         GGB8PJv0NGNR8xAtv7e97Tf+x20UxG0ktdGwCAa7YpquR8SGlCL4R6Z7ipsV96PH/sup
         f6CL6883M512l3ZrFPmsIx9FmfazSVih0eTTqnXEL8NnR5R75xWpcTcZuXlmLbHqbFxo
         ZRVeh6TiVLfm/w+/SJinoDW3DsEM7S5A7Cf5vw5FdwHPZZZuFbqKeCpbp4DpD4i54NYf
         nNB4q2S0/4sSs4w0LqM8GsdAa4jxZgGZYS8INpJZVoqbWKZpk9EVnUDMjI9evqrNNk6H
         AN/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        fh=1MWH14dsFOD6IpKMKiQCvmvste4wHqLOD2xN9W0scpo=;
        b=JQzFo/IejnNWrCZV5Ww1k3xMYiRJI3ir9/XN564MBdVKJtx6koX3kswscxOTt3dos5
         e6Jl1rVfe5aHqb4HdSfNqn7wLgnL9X0R1ugAEwx49X3Bh2mymKlLfqXTPzFFPS1nXzBG
         jdpwxpWmXpU+XUyMvFJj1ncduMsRPSJLrTQ2shWBtfUd8z7P2A399izEEwWoe2/CZeUa
         c6pMltM+m1Cfy2d614h0cv6O7qGfwpKk4Zr10dkPZeARiJHpGyxpSHFaTugeOeAoPuHA
         37QNe2J+bBxAuZyvojD/XMcnAVhdMP80PsA5XEIq/uJEyKHzo+NZ3CYrlhKJI1xbBB0O
         Clng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052306; x=1796657106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=KJ1/MqUhvkaBlzn169apsPP8k+xofonOrMt+oB2QHyjmUbSkGNhpIJNE5EjdmNXsyu
         SxKZ0uTXBG1953YcOq46UY4upAq7R+z/fsXUl/LLavbTh58m+JeTmvrJBx3nUKtYAHVs
         4/ia2XWB1ThjmhgCC+amnmgzwpixssvAt0lnG2prbUuIfBifV+DI0VmvdT8swFEFrUk2
         mW1TvZ7EirYgPQ3bO6XsvM5GtbfcOd+W4Rprh3neXR56jSvfVGfGS/GY3T/LZXxR29+8
         mnXGCPX2zU6nDZZHtwufgu7oGD6QSEKsg9Q5ek0q653IWdfB5RhqBC3E+x9D3h3fRVUS
         zO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052306; x=1796657106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=HEHLCHVsRVWzEVs3Ehl19epFlD7BZXKQ5b1zOSj+JnsjnJ5xIotcFIQUrrOxNWen+T
         uCF3B5oLPJRr8p3YH2m1zK3yKckv36g4/K8qHvNbKHyV6uBBQ7ozCAxQKIRnQobWzL1U
         GPywCkdzuPHbtlZjvUhh6VJFylWJbh6qdyaYQB2bo+hHakk+pbsj1EvV/Cy2F/Tqr3tU
         NpmRO+hhNXTCYmjNlRmlgZvm0JBaG55jMOKghHYFSpAoXqgP0G/iOpvrdA/BgSUVKEzi
         Q237Rp8dwcmfTv8vg1RYGRnHZaGy70xgsNVn1tgieQQrEP+ucWAodxQV4dkjfuXF4azH
         LEjA==
X-Forwarded-Encrypted: i=1; AL+hErE8KfSV2bVGpQGlxUk6Y0bf115kjpBu3kouXi9Lvf0BOocHnjCaVpDDHi2CZlnymcMHkQchopOjeZE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+540RsWumnF2rEcbM1jcHdHeDhEF7tEXW8Mk3TJWIqG6ktmHl
	7mlC3CouhKJJ2hQhuTqg/fA1fFDoiuqxpEH7J8fSeGaPDYCRva4ymCCyATxaZ5MckspRpMRqfue
	J/JiXGT1MfXBC2b3+aALRxjYAaURs6oo=
X-Gm-Gg: AZFdTZeNi8JIMt5ObfF5rZ1u7fIul9kvV6K/LVQXrdiRM/DNgWN9Mvkp/IDaiJcMax8
	4zOoArvTIKfiIhOOj+4euCJgZTjnbAmZtiZCrIxv1y3eLidRL1CfWKVRFF0+nn9ijIatoOodw93
	xaRAssruNBUBmEhAbbo2sJF2kvfjWuW3bosdWo4+LQS0uIyp7yGx69rjVnzkcRdw8qb02ZHoXBA
	L10WLzR6dvTgHHq6Hq+XkkmaSkFxRcdQhIfrjUjgVy7UvBsYdu+Pee4hytXd+ZM7z+qDxoGo7Y7
	uMYouCSCzgHIldFBKiK+LOXM+Cy7kzhnk2wexghrZd+uF4CG/7WWuftale1T/0sRag9R5zRSGah
	ioqu106B9egSJlx+nqFiRqDH3Ra3MZp5ygJdtd8Mj6yUxN1a8kJ5PLYIpbvOt9d7GrIuIb63M0j
	dO
X-Received: by 2002:a05:6402:51cd:b0:6bb:db98:d956 with SMTP id
 4fb4d7f45d1cf-6bbdb98db2amr3291586a12.37.1796052305986; Mon, 30 Nov 2026
 07:25:05 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <DN8LTF94TLFK.1NGER7L964334@gmail.com>
In-Reply-To: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:24:54 +0100
X-Gm-Features: Aa3M54pgzv4GzH0FXNAsv9j3r6DHDWg4UG9COmhzHJtvEppiwG9oVaHLAWVsEIA
Message-ID: <CAOQ4uxj4=Wocz0Kv0tYhj3f9FdPqyt5ET0aXTqkebe-eWt9DJQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Andrey Albershteyn <aalbersh@redhat.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:10=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> > On 2026-11-29 03:42:33, koraynilay wrote:
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 530 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  include/uapi/linux/fs.h                |  28 +-
> >>  4 files changed, 568 insertions(+), 10 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..9e3515dc4517
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,530 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way (instead of the older
> >> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query =
and modify inode
> >> +flags (like immutable and append-only).
> >
> > Note, there're man-pages for file_getattr()/file_setattr() merged
> > for a next release [1] and [2]. The `struct file_attr` man page is
> > already merged in 6.20 [3].
>
> Ah yes thanks, I was indeed modifying those files to add the masks.
> (But I'll probably finish those after having the actual code and doc
> finished)
>
> > I think it worth referencing these and maybe focus this doc more on
> > internals?
>
> Yes, I'll update the doc to reference these.
> Should I keep the doc with only stuff that isn't/won't be in the
> manpages or have *some* things duplicated?
>

You don't need to worry about duplication, only need to consider
who this doc you are writing is for and then use common sense to know
if this information is relevant (hint: all possible error codes are not).

It is NOT for userspace programmers, it is for the kernel and filesystem
developers. For fs developers wanting to convert an fs and for developers
wanting to add some new flag/value etc.

Thanks,
Amir.
