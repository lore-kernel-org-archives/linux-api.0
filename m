Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319924;
	b=Q2akf+KUe/6DCoAVeYmwq+RCSZsRneBMeTwKJNnZ1lZt/yWT0ZGmoHsuOiiJ8R8yphXo
	 dwPCbK/avfHbkXI7844veXSdq7i97uTSYbzZOvNQdlw/gV28D9Wpbvf2nVuUOeepjzA6u
	 iCv0J49xGNXYgJdDS84xEe5bdShNYPtsTtHc2H6fUe0Ld3tgMRO/EukEMKzvTyG5YY+N7
	 s1z3y8lYO+w4ooqHOoJYyY4eXC8Hv6w+JoZm5JPW8jrhIWAKQ9sWTBXIXh+R+aXnD6tvI
	 FE/YwKPoKccHk5qK2MlIHHooAkoAw1k9ApwAF8yO+IZLTQfltq6lqxF5W54ZV1e7Meg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rfG+V/Mlpmiudtke+kEQ4Ksqb/1YUj5rUEvWjEr1ZWc=;
	b=Bx3ReoaYE03OLtehqVV2wDuwQcKxZAQjvJ/Htsx6v9TcLZ/diIAkqkzaJURS/cULNE6S
	 mb0pbrqLe0J7r8B1EQurfI4J26jy7IICXlRfTFgfRuifehz1Xe6Ko+SSBhQ4Iekdw2DzW
	 ESNAFiinnyZUqFU9s6+RTL+kOtx9jqRMfInJ8TbfgrFU4obUd8J4uQmKwiE7rftaku2ZZ
	 RM0rFxpSLhAorrPcgMo4s7qEW8xIi0D3fkPBcxDJnNvXnvH7XavXfJvYuDkQCvkIyH7+X
	 GOHYtFG4BHKMFEIrm1Wg6IMg21JLbMNQ0y7Ym3+kyrnYzqgaxKq9ua+NQ1vDx3drSVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jj5ibw9D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7056606A335
	for <linux-api@vger.kernel.org>; Thu,  3 Dec 2026 17:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7056606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jj5ibw9D
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4d5b2db4bbso14876066b.0
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 09:45:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319922; cv=none;
        d=google.com; s=arc-20260327;
        b=G8H5jpSaMcvZS07QwpmwBQVIFl6hPsApBP0iF+oUQ2oxiQBdUMILdtw3tFu+STZbGT
         m3wZj9efk5c1iQZb+hNfaqpHriS+gJkyDbCatT3VtDgFKql+pW+mS5yNpdF5Kug9zvCb
         49yyInYeahsP0pYx0MWzZprD5U9zgtbbHEFKdxOu/SPpk+S/Y/wDG5Mx07LDVaU2WQKJ
         XlKCVsYLzUubNgNxBsFGvvUGfWYXmD0o8dstdI05SzZgJQyXrVMHFDyChfflfYUilW6V
         mGr+IxGiQ1Znd+7scOkRY+PWuDlRT7r7gW7JYG4ZqEbJUgA15b9gGZDiyhwr5Svz76Rv
         VEWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rfG+V/Mlpmiudtke+kEQ4Ksqb/1YUj5rUEvWjEr1ZWc=;
        fh=wn3b3EGf9L72NjNt5JBCggU/vaXsTH+n8SDZwDduH2A=;
        b=LDWVfrUrLpXeZiQ4Mp5VyOW2SjSg0cHcyGf9QKsIgQ4VYSoNbwKmu4/9YFcsA6h5eY
         LiBCZj/d3TctGIg1G20aRhPBAZYv6g0WGbyufqwDcdxCTCX9a5049RCtLVDjKoIGthHB
         XED5yb9zIYTKbTzATDCpLYTjuI4jDjmB/GSxezQR300Vunpld6MG5TNmgpCgEmsUsi/y
         TtAN44fn/38CEyyr1JShrMNrUZW40XefI4DgVxSQb5d0rksEejk9aTuhk0yIK3KkUnN/
         /mlf7jVZGm6SmAtDTvf0wIUfYkq8FN7xtF6elgvyHOw2imhXeSRTkEyJJZERKk9aKZri
         cs0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319922; x=1796924722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rfG+V/Mlpmiudtke+kEQ4Ksqb/1YUj5rUEvWjEr1ZWc=;
        b=Jj5ibw9Dp84luYRpNOghu53lfmCJcjNfryCCjKpImdHh71AI+ua69BMZHODZoDSqZk
         0+Nj16dBqcsYXdtvBW7bUFvc4dQMsmWsFiteyh2Y6F5xGtOxCrsYN7E73IWx64FtPAi6
         tVX5sjThmadOwWfZCHf5szPPkHIrMlp1l4GwJJ5fKZVzEGN6pb/5dWVPZj269M/7evw2
         4LUX85fHrOeKbQUlv03Lso9mECeRB52kUNOrAMKAoNhqqPAd4ESgqWIZHH3/nNkIjJNY
         Pc6TJ8/aZsSz8xJYQlDHgqi74O7m26iY48ipgraXU+Ex+JOYrtdvUF/qIMO3whDyTFwC
         rF/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319922; x=1796924722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfG+V/Mlpmiudtke+kEQ4Ksqb/1YUj5rUEvWjEr1ZWc=;
        b=T6xUFOADkyC8cbKILsSWytjSTpkBc+kDBeI46V3PK1NjdLUpNSLvRd6/yr83ymoiUl
         zvYg9TI7PVlBQtjQ93CB0kiPYn97wRm7yq325TEp8FK7NwVzPsOWVseAJKO2ZQLqkzOu
         ZHcJC218wbFdBXwYmGUrjo+cu5tn5l3hNz+uETyTtLbepro//QLMQXUvmNTDfhJaskxu
         ASoPnTa66zzBzjJRoBT9PrAWJ1Nq0Tr6D0npHef7FLIsM+jvEPKqAfz9QA/xlwKmNkR6
         xywsxmnfGJhuJh0lzobCUfgn4thB1QgLnntVhg6Lv3mQ5iTHSZrqNfKhJ1Z4cGLSnp11
         jfPQ==
X-Forwarded-Encrypted: i=1; AL+hErFnyTbHTYffq4gVYCKgP2CXUpBqvWAVvl9j87FyNVhM8ZwapqopaFNudIku4kz9FQro4168dGFu1lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lrp8P2rD0sXPxFW1tAmiej8OiT/ATgtRq1QXPI0eauC3RyLz4
	qRfHpJklgURRGchghekRVqP7FdW5Q3Fh9X6FUR/f8iKMtRr/HWcIFZYL60J4Z8ezpmXK1ORS7VN
	0QgpPW3GeUMYjeoIlfxklh2+Ylv9Fg8A=
X-Gm-Gg: AZFdTZdUI34M0jp6//eVkMvtT/bJ+L378Ni0pum/712vDyAlNb7823HJJlG1PpyGIV8
	Y4Cum4XZDXfISS16vZPGQDkw9vzD2H0ihaRAYT/In4wR5djDplaiPqA0Ye3g6AgT4fNc1PIAhK5
	zFClbygkOigyZE2QqEkh0m9gWn/Xeon5nk9+XK89PmuPFM2Pr9/BUKCCo7y1PCMSqrEYRTaU995
	WJvN2Q3GOhlVtqfs8Gjm2GazjA51JYy2MARAhjxj5rtmfvDwBR09By5bPX7muBJtHZCRHNF6NPX
	lDSCIMrc/nYIGSzQcyJX0mxaUhFNmSeeu1bFwOvrHFgMeHVU2OF3ByyzqJJK+/o/t4DRlOl/oWS
	uJclo5s7plA+JjmEqH3Q4fHBqUUyUKtkFlf29MrL1wRrlUanKlo+WV5eDK1XDvX1bkhFeLw==
X-Received: by 2002:a17:907:9348:b0:c3e:2224:1b86 with SMTP id
 a640c23a62f3a-c5248f48396mr253946766b.2.1796319922038; Thu, 03 Dec 2026
 09:45:22 -0800 (PST)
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
In-Reply-To: <20261202215427.798262-8-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 18:45:10 +0100
X-Gm-Features: Aa3M54ovMq1YtcXU1WKDEVXoGOXMRR08qBlK4haeHf-HNporeH5YW-pnGWUvARY
Message-ID: <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Add documentation for the fileattr API.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  Documentation/filesystems/fileattr.rst | 469 +++++++++++++++++++++++++
>  Documentation/filesystems/index.rst    |   1 +
>  Documentation/filesystems/vfs.rst      |  19 +-
>  3 files changed, 481 insertions(+), 8 deletions(-)
>  create mode 100644 Documentation/filesystems/fileattr.rst
>
> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/files=
ystems/fileattr.rst
> new file mode 100644
> index 000000000000..ee47ae2c9447
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst
> @@ -0,0 +1,469 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +Fileattr API
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Overview
> +=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The fileattr API provides a modern way to query and modify file attribut=
es and
> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2const)`=
) and
> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> +
> +The "file attributes" that this document refers to are an overlap of the=
 ones
> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g. im=
mutable
> +or append-only). Not to be confused with "Extended attributes", which ar=
e
> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`.
> +
> +.. note::
> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
> +
> +Userspace API Summary
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +struct file_attr is versioned by size:
> +
> +- ``VER0``: The base structure, equivalent to struct fsxattr.
> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` fie=
lds,
> +  see :ref:`Masks <masks>` for more details.
> +
> +.. kernel-doc:: include/uapi/linux/fs.h
> +   :identifiers: file_attr
> +
> +.. _fileattr_flags:
> +
> +Flag Reference
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +This is the full list of currently implemented xflags.
> +
> +.. note::
> +   In the Mode column, "RO/RW" means that the flag is read-only via the =
xflags
> +   APIs (``FS_IOC_FSSETXATTR`` and file_setattr()), while some filesyste=
ms
> +   allow modifying its ``FS_*_FL`` counterpart via ``FS_IOC_SETFLAGS``.
> +
> +   "RW" means the flag is writable via file_setattr() (and via
> +   ``FS_IOC_FSSETXATTR`` / ``FS_IOC_SETFLAGS`` where applicable), and "R=
O"
> +   means it is read-only across all fileattr userspace APIs. Filesystem =
support
> +   may still vary.
> +
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| Flag Macro                     | Hex Value  | Mode   | Description and=
 Constraints                           |
> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=
=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+
> +| ``FS_XFLAG_REALTIME``          | 0x00000001 | RW     | Realtime volume=
 storage (XFS).                        |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_PREALLOC``          | 0x00000002 | RO     | File has preall=
ocated extents.                        |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_IMMUTABLE``         | 0x00000008 | RW     | Inode cannot be=
 modified. Requires                    |
> +|                                |            |        | ``CAP_LINUX_IMM=
UTABLE``.                              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_APPEND``            | 0x00000010 | RW     | All writes appe=
nd only. Requires                      |
> +|                                |            |        | ``CAP_LINUX_IMM=
UTABLE``.                              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_SYNC``              | 0x00000020 | RW     | File writes are=
 synchronous.                          |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_NOATIME``           | 0x00000040 | RW     | Do not update i=
node access time (atime).              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_NODUMP``            | 0x00000080 | RW     | Exclude file fr=
om dump/backup utilities.              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_RTINHERIT``         | 0x00000100 | RW     | Inherit realtim=
e bit on newly created files           |
> +|                                |            |        | (directories on=
ly).                                   |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_PROJINHERIT``       | 0x00000200 | RW     | Inherit project=
 ID on newly created files             |
> +|                                |            |        | (directories on=
ly).                                   |
> +|                                |            |        | Updates require=
 ``init_user_ns``.                     |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_NOSYMLINKS``        | 0x00000400 | RW     | Disallow creati=
on of symlinks (directories only).     |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_EXTSIZE``           | 0x00000800 | RW     | Extent size all=
ocator hint (regular files only).      |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_EXTSZINHERIT``      | 0x00001000 | RW     | Inherit extent =
size allocator hint                    |
> +|                                |            |        | (directories on=
ly).                                   |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_NODEFRAG``          | 0x00002000 | RW     | Disable filesys=
tem defragmentation for file.          |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_FILESTREAM``        | 0x00004000 | RW     | Enable filestre=
am allocator (directories only; XFS).  |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_DAX``               | 0x00008000 | RW     | Direct Access (=
DAX) I/O (regular files and            |
> +|                                |            |        | directories onl=
y); mutually exclusive with            |
> +|                                |            |        | ``FS_XFLAG_VERI=
TY``.                                  |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_COWEXTSIZE``        | 0x00010000 | RW     | Copy-on-Write e=
xtent size allocator hint              |
> +|                                |            |        | (regular files =
and directories only).                 |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_VERITY``            | 0x00020000 | RO     | fs-verity enabl=
ed, read-only (set via verity ioctl).  |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO/RW  | Case-insensitiv=
e lookups.                             |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO     | Case not preser=
ved in directory lookups.              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW     | Project ID valu=
e flag (VER1).                         |
> +|                                |            |        | Updates require=
 ``init_user_ns``.                     |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO/RW  | Compressed file=
 flag.                                 |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO     | Encrypted file =
flag (fscrypt). Read-only.             |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_HASATTR``           | 0x80000000 | RO     | Inode has exten=
ded attributes. Read-only.             |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +
> +
> +.. _masks:
> +
> +Masks
> +=3D=3D=3D=3D=3D
> +
> +In ``VER1``, the fileattr API introduced the ``fa_xflags_rw_mask`` and
> +``fa_xflags_ro_mask`` fields, to enable its usage without needing a
> +Read-Modify-Write cycle like ``FS_IOC_SETFLAGS`` and ``FS_IOC_FSSETXATTR=
``
> +require.
> +
> +To use this feature ``AT_FILEATTR_MASKS`` needs to be set in the ``at_fl=
ags``
> +argument of file_getattr() / file_setattr(), otherwise the normal behavi=
our is kept.
> +
> +.. note::
> +   For filesystems that don't support masks (and for userspace without
> +   ``AT_FILEATTR_MASKS``), conversion between the two formats on set is =
handled
> +   by the VFS as described :ref:`below <conversion>`.
> +
> +On file_getattr()
> +-----------------
> +
> +- If the filesystem supports mask reporting, file_getattr() populates
> +  ``fa_xflags_rw_mask`` with all xflags it supports modifying on this in=
ode,
> +  and ``fa_xflags_ro_mask`` with all read-only xflags it supports report=
ing.
> +- If the filesystem does not support masks, file_getattr() sets to ``0``
> +  both ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask``.
> +
> +.. caution::
> +
> +   Passing the result of file_getattr() directly into file_setattr()
> +   like this (e.g. in backup/sync workloads)::
> +
> +       file_getattr(file1, &fa, ..., AT_FILEATTR_MASKS);
> +       file_setattr(file2, &fa, ..., AT_FILEATTR_MASKS);
> +
> +   is a change of behaviour compared to the old RMW APIs, where unsuppor=
ted
> +   flags were often silently dropped:
> +
> +   - on filesystems without mask support, file_getattr() returns
> +     ``fa_xflags_rw_mask =3D 0``, causing file_setattr() to fail with
> +     ``-EINVAL``;
> +   - on filesystems with mask support, file_getattr() returns all suppor=
ted
> +     writable xflags in ``fa_xflags_rw_mask``, so file_setattr() tries t=
o set
> +     all of them on ``file2`` and fails with ``-EOPNOTSUPP`` if ``file2`=
`
> +     doesn't support all of them, instead of silently dropping them.
> +
> +   With masks, the program can inspect ``file2``'s masks first and decid=
e how
> +   to handle unsupported flags.
> +
> +On file_setattr()
> +-----------------
> +
> +- Userspace populates ``fa_xflags_rw_mask`` with the xflags it wishes to
> +  change. If ``fa_xflags_rw_mask`` is ``0``, the request fails with
> +  ``-EINVAL``.
> +- Any valid flag outside ``fa_xflags_rw_mask`` is ignored and left unmod=
ified.
> +- For boolean attributes:
> +
> +  - Setting the xflag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags`=
`
> +    enables the feature.
> +  - Setting the xflag bit in ``fa_xflags_rw_mask`` and clearing the bit =
in
> +    ``fa_xflags`` disables the feature.
> +
> +- For value attributes (like ``FS_XFLAG_PROJID`` and ``FS_XFLAG_COWEXTSI=
ZE``):
> +
> +  - Setting the flag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags``=
 sets
> +    the attribute, taking the value from the corresponding field in the =
struct.
> +  - Setting the flag bit in ``fa_xflags_rw_mask``, clearing the bit in
> +    ``fa_xflags`` and setting the field value to ``0`` unsets/clears the
> +    attribute. If instead the field value is left non-zero, the request =
fails
> +    with ``-EINVAL``.
> +
> +- Validation:
> +
> +  - If the filesystem supports masks, requesting modification of any fla=
g not
> +    advertised in the filesystem's writable mask fails with ``-EOPNOTSUP=
P``.
> +  - If the filesystem does not support masks, requesting modification of=
 any
> +    flag outside ``FSX_FSXATTR_SET_MASK`` fails with ``-EOPNOTSUPP``.
> +
> +Usage Examples
> +--------------
> +
> +See :manpage:`file_setattr(2)` for examples.
> +
> +Behaviour without ``AT_FILEATTR_MASKS``
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +When not using ``AT_FILEATTR_MASKS``, file_getattr() and file_setattr() =
behave
> +in the same way as ``FS_IOC_FSGETXATTR`` and ``FS_IOC_FSSETXATTR``
> +respectively.
> +
> +In-Kernel Filesystem Interface
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +
> +Filesystem Operations
> +---------------------
> +
> +Filesystems wanting to implement this API, need to set the ``fileattr_ge=
t`` and
> +``fileattr_set`` functions in ``struct inode_operations``:
> +
> +.. code-block:: c
> +
> +    struct inode_operations {
> +        ...
> +        int (*fileattr_get)(struct dentry *dentry, struct file_kattr *fa=
);
> +        int (*fileattr_set)(const struct mnt_idmap *idmap, struct dentry=
 *dentry,
> +                            struct file_kattr *fa);
> +        ...
> +    };
> +
> +Internal Structure: struct file_kattr
> +-------------------------------------
> +
> +Defined in ``<linux/fileattr.h>``:
> +
> +.. code-block:: c
> +
> +    struct file_kattr {
> +        u32  flags;              /* FS_*_FL legacy flags */
> +        u32  fsx_xflags;         /* FS_XFLAG_* modern flags */
> +        u32  fsx_xflags_rw_mask; /* Supported writable flags (get) / fla=
gs to set (set) */
> +        u32  fsx_xflags_ro_mask; /* Supported read-only flags (get) */
> +        u32  fsx_extsize;        /* Extent size hint */
> +        u32  fsx_nextents;       /* Extent count */
> +        u32  fsx_projid;         /* Project ID */
> +        u32  fsx_cowextsize;     /* CoW extent size hint */
> +        bool flags_valid:1;      /* Legacy flags valid */
> +        bool fsx_valid:1;        /* Modern xflags valid */
> +        bool has_masks:1;        /* Struct has valid masks */
> +        bool use_masks:1;        /* Set request uses masks (AT_FILEATTR_=
MASKS) */
> +        bool get_only_masks:1;   /* Transitional: fs supports ro_mask on=
 get, RMW on set */
> +    };
> +
> +Fields of struct file_kattr have the same semantics as their user-facing
> +counterparts in struct file_attr above.
> +In addition, struct file_kattr has:
> +
> +``flags``
> +    Bit mask of the ``FS_*_FL`` flags, used by ``FS_IOC_GETFLAGS`` and `=
`FS_IOC_SETFLAGS``.
> +
> +``flags_valid`` / ``fsx_valid``
> +    Selector indicating whether the field to be used is ``flags`` or
> +    ``fsx_xflags``. They should be treated as mutually exclusive.

Not accurate. On get they are hints, and on set both may be true (e.g. ksmb=
d).
Please describe what each means on get and on set.

> +
> +``has_masks``
> +    Indicates whether ``fsx_xflags_rw_mask`` and ``fsx_xflags_ro_mask`` =
contain
> +    valid masks.
> +
> +``use_masks``
> +    Indicates whether the set request uses mask semantics (the in-kernel
> +    equivalent of ``AT_FILEATTR_MASKS``).

Please describe the contract for a filesystem that accepts masks in set:
what it receives (only bits within fsx_xflags_rw_mask, value fields zero un=
less
selected, flags_valid false) and that it must change only what rw_mask sele=
cts.

> +
> +``get_only_masks``
> +    Transitional flag indicating that the filesystem supports ``fsx_xfla=
gs_ro_mask``
> +    on get, but still expects unmasked RMW input in ``->fileattr_set()``=
.

Please document the rule that a filesystem should accept masks on set
only after all of its writable FS_*_FL flags have xflag counterparts,
because FS_IOC_SETFLAGS of a flag without an xflag will fail with
EOPNOTSUPP. Until then, use get_only_masks.

> +
> +VFS Helpers
> +-----------
> +
> +When implementing ``->fileattr_get()``, filesystems can populate struct
> +file_kattr using either fileattr_fill_xflags() or fileattr_fill_flags():=
:
> +
> +    void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> +
> +    void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> +
> +This way filesystems can handle flags internally either as ``FS_*_FL`` f=
lags or
> +``FS_XFLAG_*`` xflags and let VFS translate the common ones (defined in
> +``FS_COMMON_FL`` / ``FSX_COMMON``).
> +
> +New and mask-aware drivers should use fileattr_fill_xflags() and set
> +``fa->has_masks =3D true`` along with their supported masks, while
> +``FS_*_FL``-only drivers use fileattr_fill_flags().
> +
> +Drivers that only support ``FS_*_FL`` flags can check for unsupported
> +xflags in ``->fileattr_set()`` using fileattr_has_fsx(), while
> +mask-aware drivers can validate against their allowed xflags masks with
> +fileattr_has_invalid_fsx_masks()::
> +
> +    bool fileattr_has_fsx(const struct file_kattr *fa);
> +
> +    bool fileattr_has_invalid_fsx_masks(const struct file_kattr *fa,
> +                                        const u32 allowed_rw,
> +                                        const u32 allowed_ro);
> +
> +The table below lists all ``FS_*_FL`` and ``FS_XFLAG_*`` flags and their
> +corresponding translations:
> +
> ++------------------------+--------------------------------+
> +| ``FS_*_FL``            | ``FS_XFLAG_*``                 |
> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+
> +| ``FS_IMMUTABLE_FL``    | ``FS_XFLAG_IMMUTABLE``         |
> ++------------------------+--------------------------------+
> +| ``FS_APPEND_FL``       | ``FS_XFLAG_APPEND``            |
> ++------------------------+--------------------------------+
> +| ``FS_SYNC_FL``         | ``FS_XFLAG_SYNC``              |
> ++------------------------+--------------------------------+
> +| ``FS_NOATIME_FL``      | ``FS_XFLAG_NOATIME``           |
> ++------------------------+--------------------------------+
> +| ``FS_NODUMP_FL``       | ``FS_XFLAG_NODUMP``            |
> ++------------------------+--------------------------------+
> +| ``FS_DAX_FL``          | ``FS_XFLAG_DAX``               |
> ++------------------------+--------------------------------+
> +| ``FS_PROJINHERIT_FL``  | ``FS_XFLAG_PROJINHERIT``       |
> ++------------------------+--------------------------------+
> +| ``FS_VERITY_FL``       | ``FS_XFLAG_VERITY``            |
> ++------------------------+--------------------------------+
> +| ``FS_CASEFOLD_FL``     | ``FS_XFLAG_CASEFOLD``          |
> ++------------------------+--------------------------------+
> +| ``FS_COMPR_FL``        | ``FS_XFLAG_COMPR``             |
> ++------------------------+--------------------------------+
> +| ``FS_ENCRYPT_FL``      | ``FS_XFLAG_ENCRYPT``           |
> ++------------------------+--------------------------------+
> +| ``FS_SECRM_FL``        |                                |
> ++------------------------+--------------------------------+
> +| ``FS_UNRM_FL``         |                                |
> ++------------------------+--------------------------------+
> +| ``FS_DIRTY_FL``        |                                |
> ++------------------------+--------------------------------+
> +| ``FS_COMPRBLK_FL``     |                                |
> ++------------------------+--------------------------------+
> +| ``FS_NOCOMP_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_BTREE_FL`` /      |                                |
> +| ``FS_INDEX_FL``        |                                |
> ++------------------------+--------------------------------+
> +| ``FS_IMAGIC_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_JOURNAL_DATA_FL`` |                                |
> ++------------------------+--------------------------------+
> +| ``FS_NOTAIL_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_DIRSYNC_FL``      |                                |
> ++------------------------+--------------------------------+
> +| ``FS_TOPDIR_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_HUGE_FILE_FL``    |                                |
> ++------------------------+--------------------------------+
> +| ``FS_EXTENT_FL``       |                                |
> ++------------------------+--------------------------------+
> +| ``FS_EA_INODE_FL``     |                                |
> ++------------------------+--------------------------------+
> +| ``FS_EOFBLOCKS_FL``    |                                |
> ++------------------------+--------------------------------+
> +| ``FS_NOCOW_FL``        |                                |
> ++------------------------+--------------------------------+
> +| ``FS_INLINE_DATA_FL``  |                                |
> ++------------------------+--------------------------------+
> +| ``FS_RESERVED_FL``     |                                |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_REALTIME``          |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_PREALLOC``          |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_RTINHERIT``         |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_NOSYMLINKS``        |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_EXTSIZE``           |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_EXTSZINHERIT``      |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_NODEFRAG``          |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_FILESTREAM``        |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_PROJID``            |
> ++------------------------+--------------------------------+
> +|                        | ``FS_XFLAG_HASATTR``           |
> ++------------------------+--------------------------------+

Still very much not happy about this section.
How about merging only some of it with with XFLAGS table above
For example:

> +| Flag Macro                     | Hex Value  | Xflags mode | Flags mode=
  | Description and Constraints                           |
...
> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-insensit=
ive lookups.                             |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case not pres=
erved in directory lookups.              |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Project ID v=
alue flag (VER1).                         |
> +|                                |            |        | Updates require=
 ``init_user_ns``.                     |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compressed fi=
le flag.                                 |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+
> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypted file=
 flag (fscrypt). Read-only.             |
> ++--------------------------------+------------+--------+----------------=
---------------------------------------+

Thanks,
Amir.
