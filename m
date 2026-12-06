Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566145;
	b=lVqRBymwBKuimaZrKu3RL6XrvSwCtNR6zWmku2YrHNI9JuwM9lk6cdZzA9xY/ECIj2Ym
	 iS58YyuvedoEIXv6wlLxkNWgtFZYTBRMti8efy30/nHf0MQ2omuntLNqjTPxdZjMXlylC
	 QuwBpLzxRnA9JVzlCUEEqOOVMpSXUiIF/cmuWjDKqPmdS3FBOOcF0ibU7zxaQ/otRsjhn
	 oZRp/Sq27u2xAFwEiT6b5v6b+8ljxYjFHvikqsnJMaqbPqsYDn1S7AOHyqtWXethT33Tz
	 xu1zLSZWtTs5OtCSnliGGL1wRPdmPCa0l2hB+sTwqsCv5uIKMwWzaaDncpdMlCOowlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
	b=yG20ZJgI42IjhByuTjUljnMxWEFlivdsDXLpoYT03jqc+ua/rwcC88bASO5L+GvwjisH
	 yPOLSJhPW5fzHJHFd+KzO1NA5bWV6Jf7w/z24PsyjCY/CjgzIsNV2KSrxB0o0V0/fM5a4
	 +kTua7rN0KUy/U0xCEXc3VOriPCm2f79qQOlqeNc+dSlI6gIGjbxWIsB/OjdJQtTC6VzZ
	 mp0LD7FhZZw/pEQfkQWq5AazXgauM2pbxKy+M6i3f0zSzI9OxPv2oSSegv+T8cB1SvGI1
	 qSeTpQGsXUEGfige40taCWnReecFGCyOM5Gby1wQVMts5Iu1eOaP9Zdjdz6zMFTnjNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE671606A321
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 14:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE671606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3017466a12.3
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 06:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566143; cv=none;
        d=google.com; s=arc-20260327;
        b=IAOrAzSwkoX0ufvy6vw3W6MyIfHS7LqGEab58e0ueuyyKK0HiXK5E64EKE6m8nXC3r
         bTwW43F34925BFltCSJGZ2u1qZgoPRtLIz9HXillNqjclCHf0iVvfo29HAowHKnf8MeK
         3Fbzdv2EoH6fa4t68P/S0m+Hz0BTLgD+sQpflEYQtYSZVAGEBQuAFdIE0W1pmlio9DZl
         okpngoMmWVc2gI06nXNXiuhKBynUPiQcdH6Ltrugn9pmGBZ+QaTxWAWVjf//ixSSn2iM
         FGZx0LL4uL1DzqorHU22+1t47hiS+4hQwIC0Gp1zDuO6ZtlFgJUu8nmiZK5uhfefViPr
         Z0TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        fh=k5+zpa0n0rAQZfLAoOBgTDiAKezcmFhMfx4zXYQeTIQ=;
        b=fUyC5ML7sa9p1X7pjZXCrzZgDY4F8hm3KZoU9pP2goRNxaAJcKTmbJ89X0jvVDZyMn
         EX33qqDY9tKzi6BRkSz4x+1APK/E/Sue1rrXLajnEYzNHuk8IHyJ+PWNBlL8ABzEoc7H
         Uf8g3QULtgSsxq+w45yAw/YxcxiMupqizUXKmZEE7ZP4LBDXypGXOrijI0WBe5twSVXY
         i4CRamoQznkVoFYuw43QoPqzE5HG+Ct4kOSdiw70/OgGztPw5hNrJF4yJRRgmof5hybI
         t2aCHw9zJOPvMj7qJ2GSiY0K0YsQMUFb97y2R2UNaLZs0PdfE+E79BPiw21kszNayS9V
         EE8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566143; x=1797170943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=cqd9Ygp+MHM31dgK0mRb5YGO1K7Svi690LHFESA9ouBBhEMiKy7jQU3FGjMEDAvFBq
         KaTELCq2cRTcHRnMPusKZcdmSphMnPGvc7FkHZ9fqUOIxSjsEQFw52WCgnb9RIVrKjNS
         FTRLHP+LBENDPoVCLEFMaGVmcnJRLxQNFLz0N6KhGJV7UfKB9E94ubneyLohsnMWfJPT
         oHn4rVJth2JNxdaH6M5IGoR8+7bPOXJe4XAZHkp94Cpu+56DibyNiaxsg7B4ap18gATT
         ZQMgs29P6R7C/YtiwNlpxSqxhto/wHnsKiVdbCLptVwbbiddA/UhYQIqrhlbWvZWTTsS
         kGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566143; x=1797170943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=yEnD/SP8jIhJ3Wo7MkQmgC3gqNKKWZyO0KMsHnuXCapYkSIjTtYPgR8ZOU8Liy2FgF
         scM/lTZ2qvELlaTDl13eGEZwRzIPFJKYMwr+1oivl8BNCPkfJC/TH497NcCm+Fv76353
         ex0i2wHgdZn2Fdr++uBPzfnhHYuXE1HMKi++4aweFCF4MX7Jf5QMKgC2HcI7tIROSg7f
         1SbySdLMSni9h9Md6REEafZ2p0DBfZXq4ujgDpkJ/Odb62XPqiD8BUckDcdOzz55179T
         c4F1k9fa0syvUt2yUITzVGzm8JDPyXnlWjOuo7X1TYS8CIgbiVSjwHm7ohKBwdTDpUDg
         z6cQ==
X-Forwarded-Encrypted: i=1; AL+hErHMbWwqATNwQ2MRfHXo+A5r296/sDmv/ZmvE13Gl2SJWSqGuYw06EB0FvwSKpNkSMbE3hIA0ghkqUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdLZhsTQ8lhGnXrGCHXmPnwSTJX5UVlw/sqfoIhE7hcZv9non0
	IccQMdtPKVTKYarAZz6LmsLwRQJNupTn71gDy5r/3eVU6mhStFsUw7llps+rzVXTqE0V1Vt7zEk
	jHW7Zw77HbZMyAsmSxfFQ1XJBmRqo8gk=
X-Gm-Gg: AZFdTZdb8Sw/4UH4CYonHYNHS5wOYWOzkfUEcMuuCwptqsq08o2J6oni/3EwcjGpT0i
	bCzmomqDodL3RIGBqS6Bqpeww9Bavb2lmXZ+XHAEMJHgtZW9L47zr3P0gHS97sxy1RrwEMkL5/Q
	hj5Rut387xmURAj0Bh8MElJZFBg0rNnlyLIc27dJUbJiU4iF/67c2Q0z1ylmEdbUk6l2E5/lTW5
	V3tFo6RH6vLXOKrSjcBNw1WhvCXE/neXKJ1phOH0NpEHIr+ZTfqCitkj3dUdZTSzREIVvNMcU0/
	KI19P89D5xXEEFLzlhKZuYzowKbdW/hgQ456T9c4hdVpYFARf0nG9s3Gy327rEyUUkM8xs1+Uhx
	7bHdxJxl6TJpiZT9o78/wEwYTfmTndcFANilc9U2l4eXEkppH2piQpuktvsQRlqBCPXW10Q==
X-Received: by 2002:a05:6402:4441:b0:6bb:1354:220f with SMTP id
 4fb4d7f45d1cf-6bcc2252c8bmr4692805a12.36.1796566143330; Sun, 06 Dec 2026
 06:09:03 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-13-koray.fra@gmail.com>
 <CAOQ4uxjtk4co38fiRQY_7TQ2vJwUgGHA4xsrLtaoQ6Orr0+cgA@mail.gmail.com> <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
In-Reply-To: <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:08:51 +0100
X-Gm-Features: Aa3M54ocJqBJ7cnj9FKqHQ_WaHMapGItpS40Cv5iO58BVwf4nq28l5kv256rrYY
Message-ID: <CAOQ4uxjYcggYvcAsWUFOTfu6dFXSPMgu3NS+ffCwK10x4s040A@mail.gmail.com>
Subject: Re: [PATCH v5 12/12] docs: add fileattr API documentation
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

On Sat, Dec 5, 2026 at 11:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 10:14 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 465 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  3 files changed, 477 insertions(+), 8 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..dc52edee0ecf
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,465 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way to query and modify file attri=
butes and
> >> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> >> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2cons=
t)`) and
> >> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> >> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> >> +
> >> +The "file attributes" that this document refers to are an overlap of =
the ones
> >> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g.=
 immutable
> >> +or append-only). Not to be confused with "Extended attributes", which=
 are
> >> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`=
.
> >> +
> >> +.. note::
> >> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> >> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
> >> +
> >> +Userspace API Summary
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +struct file_attr is versioned by size:
> >> +
> >> +- ``VER0``: The base structure, equivalent to struct fsxattr.
> >> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` =
fields,
> >> +  see :ref:`Masks <masks>` for more details.
> >> +
> >> +.. kernel-doc:: include/uapi/linux/fs.h
> >> +   :identifiers: file_attr
> >> +
> >> +.. _fileattr_flags:
> >> +
> >> +Flag Reference
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +This is the full list of currently implemented ``FS_XFLAG_*`` and ``F=
S_*_FL``
> >> +flags.
> >> +
> >> +.. note::
> >> +   Each ``FLAG`` name in the Flag column corresponds to a ``FS_XFLAG_=
FLAG``
> >> +   and/or ``FS_FLAG_FL`` macro in ``include/uapi/linux/fs.h``.
> >> +
> >> +   The ``Flag`` and ``XFlag`` columns show how each flag can be handl=
ed,
> >> +   respectively, through ``FS_IOC_[GS]ETFLAGS`` and
> >> +   ``FS_IOC_FS[GS]ETXATTR``/``file_[gs]etattr()``:
> >> +
> >> +   - ``RW``: Read-write.
> >> +   - ``RW/M``: Read-write only with :ref:`masks <masks>`.
> >> +   - ``RO``: Read-only.
> >> +   - ``-``: Not supported by that API.
> >> +
> >> +   Filesystem support may still vary.
> >> +
> >> ++-----------------------+-----------+------+-------------------------=
-------------------------+
> >> +| Flag                  | XFlag     | Flag | Description and Constrai=
nts                      |
> >
> > Flag |....| Flag |
> >
> > That's weird. Maybe | Attribute | ....
>
> Ah, yeah, definitely.
>
> > Also I wanted to say last time and forgot - might be good to add a Valu=
e column
> > where fsx_projid and friends are documented (?)
>
> Yeah, I agree, something like
>
>  | Attribute | XFlag    | Flag   | Value Field | Description  and Contrai=
nts |
>  | IMMUTABLE | FS_XFL.. | FS_I.. |             | .....
>  | PROJID    | FS_XFL.. | -      | fsx_projid  | ....
>
> so empty value (or maybe - as the other columns?) for no value field and
> the name of the field if it has one.
>
> Or would it be better just as X if it has a value field and empty (or -)
> of it has none?
>

- is good

> > Either way feel free to add
> >
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> Thanks, btw I forgot to update the live html, now it's updated:
> https://koraynilay.neocities.org/vfs-masks/fileattr

Looks nice!

Thanks,
Amir.
