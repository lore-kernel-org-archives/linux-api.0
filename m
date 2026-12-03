Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796340596;
	b=LKwmrYlRU90z+uP/PlZWtcKovaVQuwBx7tv0EFxXsa5geTlUoFnL0rYxfapmzU9MU2El
	 y0HaB8KeWRM8qKBw4kuzcRpN5N7yy7itrMeNA3SaW17p1oYeMxRpEn3zVI+OxIWK48PgD
	 KyIE1V0ebIj+4vZaln0oELx3LVASrkjypxk+RiGqybIuGSd1EgSaZGgZNOjCZQ15iUCr9
	 pq1oY+3odYvuR2HAtxbhNUG5FLWdfqppu+FzPAmXPVKtBq4VSN/c8TCAwFuyDAxGvkhm/
	 b8OKuDM6c6HwLxxSkuJNHQWkXyM3BGBWg4LE82WRIAii3+AYznWlGF7c79ahXiAH42A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
	b=GcLfAF8jhV8WhT5cCnFZ6ug9RjvxvoWtMWY95xVmExIQ3A29nsl59YnNSZ6RvliVFklW
	 x08lx612YhvLDdfSIsMqAju3rCyMA2FH9Arnt2RspJCwGBZF+RPI5vpDhI3PbxR4uc2ag
	 wqUnYlk8YSNEfD9MDSbC50rhW3NxwdwVx9kbqhb4Dz379Fo/jO9ZAQbaL+G46w1wMRu+c
	 zTa0fqfq+D+DGCnm7YOhkoBZ3UbLU9w8Hloj8VlgcQqUSgArjvnTljezh1cE56bI++d54
	 bzsxTwjlF3Nx/hn3dySErt/0t6haiji9f8eKICe+AeqYCC4d5bf1ZXLkVfQ5o6LI6Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7373606A332
	for <linux-api@vger.kernel.org>; Thu,  3 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7373606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so2307403a12.1
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 15:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796340594; cv=none;
        d=google.com; s=arc-20260327;
        b=epijY6APS7Nnx5Z+wL/7WyBFUobYIETwAe3SrZL+pDQpzc2H8Ql2bpau3SC8AMKsrU
         XSgrBKofyC8nU8U61hibiRcZK0XPPyoPhUkk637S2QvbYdcvnD36rKqQyQCdzRe0k8iR
         eJtlcpMD6OWtk9u//ENARLqZcKjBZEp7t2cqFc4Ooql+5e8IeV2eTIxXi6AJ05nqhzYi
         ezwidDOiEgk9b+6U3RMTinws1e6OxVZMOWq4yJSUr93prIms75ifqnK07tY7fej5bVXD
         CE/yYetwB7FeCBfEbBQ019djUH7IF5w/f4VEbVLpHsuyFyRvA6MnSI/z2RYA8GTdtnK9
         NXFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        fh=KhW2ZoCbeVFg5RmK862xPPHFepOj7onCAr12i1eXR2c=;
        b=YcghBqKTxMe+LH7Ol1KIEuQ3xddLA8wYw+2T7HntFqh4vOGIoNUNUFS10Bc2whfazJ
         rioIVS12R45BKOnzy5g95nz+H2vohXYW5+pr4BwyOCtFoCVITPWLHvYmdBkul3cOO3mW
         0vnEce/whph45YDGI3QvzQXYentqUNT21yS501sXvlvLHiNWTWK2+JhjIucIzd/DRiMQ
         x07g7zPYkVkLzmtwsyKKnWfpSSqvWst+zq6qBnpN3wdYzqMtJysUBj+rr/w6ZT6v4jZq
         /1C6psFovF/sOcEA609Oqm68r1KSN7is0Wq5A3cJAYuAPFMngwpzLlLyQWgU9A01M3i4
         rb9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340594; x=1796945394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=O2Wy1s6oovfDNveQErqIF9d5+DmhZYSSsdVjzVT9eChor3MRNILzpNtyi1FGgdX0sS
         DDOVOf3KgXISZrcwuHgNYGdpM+4zJsCBK7oSmgGXgmByUHdHYUfx3h/HNmtG4JZZFIaB
         7jBAeNDxvNF1RLPNIkjNvNt5bLDNRKShTFAh8CAC83YuQYiWfks3C7nGhObSPQ5I8ldH
         m8C9V+e5o8SIl1Rn5LtBjg5vwiraV9VREerYYJMVrywkvnQcWpjA1poz9h3CLRlVVn8+
         7htOVK47NRwBy/Pl+B9oSzS5356+I9S9H6Mh1ceNEPvOSN9u6sOHJNOUzNuzTKj4Gi4W
         Az8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340594; x=1796945394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=Gdq6Y9AfharMS1UQprK64TLrXWTO6ZD4IC3kr8784fJA60xK4Uzhn6Vs27RoGTrzWi
         qDfRIBWuTNwhxrWOF8p8IMmBndkQJOcYZtouZhCj7Q+Z0/giWn+O30iZz9gE4K/u+S1d
         eSdx4K2Zptvd5b/SXet3eKv8tozVhWBYiGfvs1oj+fZ6fmsgEKbqX19mPmfqBPGbjsCP
         blCnFnmF8/FsKDhvHT5slFaAXmP7gZv7meVSYuhJt7J4hknFNL5PzRY4B/64v2j5WjlG
         yDsqCzwTeIG6selEM8rZKa91NB49GAU4OJNMkYRYRsZr+iovfRPH6VS0BzuDkrUa29S5
         6lSg==
X-Forwarded-Encrypted: i=1; AL+hErEUyCTiNzgMC9B3CmdwSIKCRJrj3UTjKklm8+8q1Q7oyi3ONRj4FHZ/OLJ3nBFmfu7unlgDpW4jkYQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iM2X+DvVeEvCdUmX0POsc1lvQiRdoeHLnuFZXyDKuDCpCKHSE
	o0+BzFG4G2nARuVLgEvVW4ae9vSfxenEBDMYJvkSVAowGlNUv8ivEmnv3jvHpsO7tforombjaoU
	S50RFiiw/uQzlR3ndBIKgh/Q1MLD59j4=
X-Gm-Gg: AZFdTZdcLnMeloo7iS6L16JFIyefzf5nQsLezFTAEYPVyZGNavgweZsKJNRhyAgO/7G
	yV54GYGpFSkS+dKEn6gnTbH2tA+q4LMSpnL3h3XNIlR9PegLkmmLUq9Muhp3tn22gLuiBpTt28V
	mqDJi6NiwHuBGrVXWNIPms5VtnelGJWeu99QvMrx9XfWy8Q37bQ9rFWrVbWsZjhFSBvJbVjr60y
	XRNKhR3ymFSfhobzuRrEiwCc1WVqJGdLJstJmS5uwhZiYonfPcwjul+SoGVHEllEKwHmDf/ODlv
	513WzqPK5Ek1j97KRPEvDDk5wnRMD742bhzPoN8kYT1rilK3wwbW1+VLSXEsstVuD2Hv/jYd4Wd
	CTEYcE83nOw5E3hFNxS/EljZ4HY1L8XkMpYcRJazr0qYQEkhK/bGeNQPg5DJbBkgZfAsYsg==
X-Received: by 2002:aa7:d597:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bc9c465d8emr1701287a12.5.1796340594326; Thu, 03 Dec 2026
 15:29:54 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
In-Reply-To: <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:29:41 +0100
X-Gm-Features: Aa3M54q8eDbaNIfUxF3EMJBl4UDGcttQvEV1lrcjFz5DYdtfaMQY6DF2kqA6SSA
Message-ID: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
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

On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>>
> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> ...
> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >>> >> ++------------------------+--------------------------------+
> >>> >
> >>> > Still very much not happy about this section.
> >>> > How about merging only some of it with with XFLAGS table above
> >>> > For example:
> >>> >
> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fla=
gs mode  | Description and Constraints                           |
> >>> > ...
> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-i=
nsensitive lookups.                             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case n=
ot preserved in directory lookups.              |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proje=
ct ID value flag (VER1).                         |
> >>> >> +|                                |            |        | Updates =
require ``init_user_ns``.                     |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compre=
ssed file flag.                                 |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypt=
ed file flag (fscrypt). Read-only.             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>>
> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so=
 we
> >>
> >> Yes.
> >>
> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and h=
ave
> >>> only 1 table instead of 2?
> >>
> >> One table, yes.
> >> Writing all the flags there like this and their hex values:
> >>
> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >>
> >> I think it's just silly and has no place in this doc.
> >
> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-m=
asks/fileattr
> > (don't mind the unclear writing in the note above it, I haven't read it
> > manually yet)

In my eyes it is ugly, because it looks like a page from a spec, which
is not what
this doc is about, but I can get over it if it means so much to you.

How exactly is this:

 | ``NOCOMP``       |   -   | RW  |  ....
 +------------------------+-----+-------+----------------------------------=
---------------------+
  | ``COMPR``          | RO | RW  | Compressed file flag.

Less informative than your expanded form?

As a design/overview doc, what is missing to you when you read this?

Thanks,
Amir.
