Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569732;
	b=dSZIG88RP1ZLAQBsR0tdRyhNaGwfnfjQcOX/l37B9h5Qlkd/eRLvk8nMnX1zP9FBVzSO
	 p+L7RRHVY3mw8IUHXpQaS/6BUCXOYZ6a4XGQIdvz3m0Bs6Zzy2P7MuggM2QU+ps9TF1C/
	 NGX2C9TId6N2ljYTK6nDza3UaVJ78f/OlHiTm5H4xo1aUPDA56Y/cB5A+n9s/vUvp/4NI
	 heSzh1DKLOOzU1VrQK9Fv2bibhFarLXKQAVLQFfEhmto34DXt7L0RN5R7m/I5IzsccXF5
	 pmuNOjHw60u9MHf2eqKHKeGQEQMPQTGPIi1zbSuBLUBVysstq6cH5J/DxjmeLcgSeiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=oRNyqRBgjbFgvBCzGCSr5jrK5mmSchOVT3vhPcmY3U8=;
	b=GDOu20/ZHMgbGlOLLZdeuPuqpeWod5nEfMWosCDH+0hbOqUXxwIq+ezsczPW7tPMD/iC
	 1oTSNtQFikIJzWJ8HOot+X7MH+xLX1i0x4R4Sdy68Qv25ytITfAWZ+k7qBHrUSrtn0rf7
	 VMzwS91q/0V+i6tVdMEF3GJPxKw7TF1ro2BZ4PfDLsBIWx9TX+obLd0zG5v94gCfrW48N
	 cJ4cdNQETspdeQDDhuxLSwgLZ6VWgHgEHvlLva6n4gUAw6P49l+w9gV17RAQUEgWNejYz
	 YuTkGNYuPU3pBYfJRR1zDEhDvUhICJzhq4OCmKD97f21u7+j75ONKQYpKal8P6lk3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKhHHlcy;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD6C606A336
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 15:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD6C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKhHHlcy
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2357426f8f.1
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 07:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569729; x=1797174529; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oRNyqRBgjbFgvBCzGCSr5jrK5mmSchOVT3vhPcmY3U8=;
        b=DKhHHlcyPmPhPhVtbWKa8xaMZzZO6U8ujkf6EQmkTKADeus5aCQ6GbEh6bI7nxOhsU
         3jgaTD3CiG505+gA4kw88nIuFEFHTcm2B7Btq9u0ZURVLGO/OdSmkNtIMHDPTERj7uLG
         6ivq24LZXCVPsypXgltOm34UdFlCYh2r068oZJulyTReSKi69sMBhW2lHmN5eICPkpLZ
         abJp+bYxOFT0Zde85HxF6Qez7whxPBgaf0MBWUGF1jgN+hr2OpvYSWngJTQcahtxbwXP
         0k2788iupa3PhIkskkFQwctojOuPRBBmF4/l+zWCYTGI58DXRntcuKwSUam0FGp98pTi
         4TgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569729; x=1797174529;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oRNyqRBgjbFgvBCzGCSr5jrK5mmSchOVT3vhPcmY3U8=;
        b=Rsymexx9KUGIYYTVo6lKSYdPTtr327dbLgatXfWj1vwpph3/I3dgs7CV9QQDxLW6Su
         X6wvpsBB7PHa1yDwLNu3Mh/5BjBcM4M7KdzTa60E9BDzf/akn/9uKp82okg+xUy3grlk
         x//JiTid7cfQnV6fqRK9dOd7oD5Bajs6P70oDKO6UJNPsSHXLxwH+5ABOK8D8NNAK7QE
         9Dy4n/bRThjuc7GjfElGc9GACPDC1O70D6SPanOYOhd4AgK/GaJMcGi2UcnOtTvWMM6D
         O2g4SLgdP/mjNB6X/YP+KduHHSPtMfCrICqBPNyYTMIL+EWuaGW0t/Vndh7DYhukfgsn
         0f+A==
X-Forwarded-Encrypted: i=1; AL+hErGSsw4gnfmZqID4L+PrGJUNIL+QdhKHwRsqSPrgD18tzjKqMj4OHM8YJW+br4zxR9dyZSZaF8ThiXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5unGBz5mtoh+Js77MIy5hGx/bmSON2wB2zsQnNtErkkAi4l1T
	hWgH+9uW9bFrpRSr9yMt6Gl1DgB3dJeSaK/TJl1pAUVsS8AfS8iVhEPs
X-Gm-Gg: AZFdTZdX0uHHJpD+/FimNt/QmGKlLD4dr/cUiSQMUDrIS6337wUci1+tnrj+VdHfDDR
	RNeEn1OWPDbJXBwXvHfXKZIbh4bNOCEkgckf8CQOW74V4EAWCRqhlVew4hhAJiZISxsnCu3Xqha
	S9BoBG9NDlVjGocB5BUvFI2TdXc1e1U5wyiyG9HK/C6Sv7CVJmpoLKSRAAunfBvotU9tN2kKpkW
	TtcAHjyr0rXQc3MSvCeCYGJDMSwuLQnM9o9g4UZvn5RxSZAG9yd8pkp4O1NIHQwu6FafO23GHiW
	zqS8i8rJXvLWGkTealkk2Fhp00O6OV2/o7az7v26Ahbck5SFY76zYeHweWvb2g/M61Z6lffDhAk
	kRhP+HjjZHf8kR/WCGqyiEEIhfzkL0utRF6mns3BntKNlfkrOnS+Eo9LO8kaG/Q/CwW2w1c3FuP
	xT7jq8iBKV1eGsxbl/aQVrsN0PUpilMfIAFTka3k3vXO7EXOOQob3MmDUOCO9i1AWVMmZf85WC8
	lz5KTW4bWdaZPx53gViX/hyO5G/vZIjAcMGVGIoJEKmmDxvXhzTFKwkl52L6101sHQnh0uyb34d
	S2Zd8Qj2+Csvu5GcL730ysPlXQ==
X-Received: by 2002:a05:600c:3ac4:b0:4bb:e68d:786a with SMTP id 5b1f17b1804b1-4bbeb8bb2ebmr167590685e9.14.1796569729352;
        Sun, 06 Dec 2026 07:08:49 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm18548504f8f.47.2026.12.06.07.08.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:08:48 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=0552832e1eea6947a996620fb3eccb27f65eba3151b921afcf33920d6b71;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 16:08:47 +0100
Message-Id: <DNDQTER17V4M.2U3K414GUIMNV@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v5 06/12] fs: add UAPI implementation of xflags masks to
 fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-7-koray.fra@gmail.com>
 <CAOQ4uxg00KrZjvDTOiA16treyPU2cqGVERD10+fOj8TJzcgFQA@mail.gmail.com>
In-Reply-To: <CAOQ4uxg00KrZjvDTOiA16treyPU2cqGVERD10+fOj8TJzcgFQA@mail.gmail.com>

--0552832e1eea6947a996620fb3eccb27f65eba3151b921afcf33920d6b71
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 2:40 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> Add fa_xflags_rw_mask and fa_xflags_ro_mask to struct file_attr, both
>> __u64 to match fa_xflags' size, and bump FILE_ATTR_SIZE_LATEST to
>> FILE_ATTR_SIZE_VER1.
>>
>> Add FSX_FILEATTR_MASK macro to define VER1+ xflags, even though we have
>> none yet, since it makes the code clearer.
>>
>> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
>> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks,
>> otherwise normal FS_IOC_FSSETXATTR semantics are used.
>>
>> Without AT_FILEATTR_MASKS:
>> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
>>   xflags added in or after VER1, so older programs doing RMW don't pass
>>   them back on SET;
>> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
>>   necessary for masks filesystems or do normal RMW for non-masks
>>   filesystems.
>>
>> With AT_FILEATTR_MASKS:
>> - on GET: if the filesystem supports masks, they will be filled,
>>   otherwise they will be zero, either way return the full struct;
>> - on SET: convert the input as necessary for non-masks filesystems or
>>   pass the input directly to the filesystem if it supports masks; if the
>>   rw_mask is 0, reject it with -EINVAL; also reject with -EINVAL if a
>>   value xflag is in fa_xflags_rw_mask and it's cleared in fa_xflags, but
>>   the value field is non-zero.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c             | 104 ++++++++++++++++++++++++++++++-------
>>  include/linux/fileattr.h   |   9 +++-
>>  include/uapi/linux/fcntl.h |   6 +++
>>  include/uapi/linux/fs.h    |  31 ++++++++++-
>>  4 files changed, 127 insertions(+), 23 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 2cc06b5117f8..8b9785447e72 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -116,10 +116,10 @@ int vfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
>>                 return error;
>>
>>         if (fa->has_masks) {
>> -               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
>> -               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
>> +               fa->fsx_xflags_rw_mask &=3D FSX_FILEATTR_MASK;
>> +               fa->fsx_xflags_ro_mask &=3D FSX_FILEATTR_MASK;
>>         }
>> -       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
>> +       fa->fsx_xflags &=3D FSX_FILEATTR_MASK;
>>
>>         return 0;
>>  }
>> @@ -128,10 +128,13 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>>                                   struct file_attr *fattr)
>>  {
>> -       __u32 mask =3D FSX_FSXATTR_MASK;
>> -
>>         memset(fattr, 0, sizeof(struct file_attr));
>> -       fattr->fa_xflags =3D fa->fsx_xflags & mask;
>> +       /* Pass the masks to userspace if underlying fs uses them. */
>> +       if (fa->has_masks) {
>> +               fattr->fa_xflags_rw_mask =3D fa->fsx_xflags_rw_mask;
>> +               fattr->fa_xflags_ro_mask =3D fa->fsx_xflags_ro_mask;
>> +       }
>> +       fattr->fa_xflags =3D fa->fsx_xflags;
>>         fattr->fa_extsize =3D fa->fsx_extsize;
>>         fattr->fa_nextents =3D fa->fsx_nextents;
>>         fattr->fa_projid =3D fa->fsx_projid;
>> @@ -167,15 +170,50 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>>                                  struct file_kattr *fa)
>>  {
>> -       __u64 mask =3D FSX_FSXATTR_MASK;
>> +       bool use_masks =3D fa->use_masks && fa->has_masks;
>> +       u64 mask =3D use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
>> +       u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
>>
>>         if (fattr->fa_xflags & ~mask)
>>                 return -EINVAL;
>>
>> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
>> -       fa->fsx_extsize =3D fattr->fa_extsize;
>> -       fa->fsx_projid =3D fattr->fa_projid;
>> -       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> +       if (!use_masks) {
>> +               fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_=
MASK);
>> +               fa->fsx_extsize =3D fattr->fa_extsize;
>> +               fa->fsx_projid =3D fattr->fa_projid;
>> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> +               return 0;
>> +       }
>> +
>> +       if (rw_user_mask & ~FSX_FILEATTR_MASK)
>> +               return -EINVAL;
>> +
>> +       /*
>> +        * Pass xflags clamped to the rw_mask, so the rest of the code c=
an
>> +        * assume that if a flag is not in fsx_xflags, it isn't being ch=
anged.
>> +        */
>> +       fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask);
>> +       fa->fsx_xflags_rw_mask =3D rw_user_mask;
>> +
>> +       /*
>> +        * For value attributes, clearing the xflag bit in fa_xflags whi=
le
>> +        * selecting it in rw_mask requires the field value to be 0, to =
prevent
>> +        * accidental resets.
>> +        */
>> +       if (fa->fsx_xflags & FSX_EXTSIZE_MASK)
>> +               fa->fsx_extsize =3D fattr->fa_extsize;
>> +       else if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
>> +                fattr->fa_extsize)
>
> nit: this line break seems unneeded and break the flow
> FS_XFLAG_COWEXTSIZE doesn't do it
>
>> +               return -EINVAL;
>> +       else
>> +               fa->fsx_extsize =3D 0;
>> +
>> +       if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
>> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> +       else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowex=
tsize)
>> +               return -EINVAL;
>> +       else
>> +               fa->fsx_cowextsize =3D 0;
>>
>>         return 0;
>>  }
>> @@ -377,7 +415,7 @@ static int fileattr_set_prepare(struct inode *inode,
>>                               struct file_kattr *fa)
>>  {
>>         u32 rw_user_mask =3D fa->has_masks ?
>> -                          fa->fsx_xflags_rw_mask : FSX_FSXATTR_MASK;
>> +                          fa->fsx_xflags_rw_mask : FSX_FILEATTR_MASK;
>>         u32 changed =3D 0;
>>         int err;
>>
>> @@ -593,7 +631,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST=
);
>>
>> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
>> +       if ((at_flags &
>> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS))=
 !=3D 0)
>>                 return -EINVAL;
>>
>>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
>> @@ -602,7 +641,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char =
__user *, filename,
>>         if (usize > PAGE_SIZE)
>>                 return -E2BIG;
>>
>> -       if (usize < FILE_ATTR_SIZE_VER0)
>> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER=
1)
>> +               return -EINVAL;
>> +
>> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER=
1)
>>                 return -EINVAL;
>>
>>         CLASS(filename_maybe_null, name)(filename, at_flags);
>> @@ -627,6 +669,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char =
__user *, filename,
>>                 return error;
>>
>>         fileattr_to_file_attr(&fa, &fattr);
>> +       /*
>> +        * Caller doesn't know about masks, so it also doesn't know abou=
t
>> +        * xflags added in or after VER1.
>> +        * Zero out the masks and strip VER1+ xflags.
>> +        */
>> +       if (!(at_flags & AT_FILEATTR_MASKS)) {
>> +               fattr.fa_xflags &=3D FSX_FSXATTR_MASK;
>> +               fattr.fa_xflags_rw_mask =3D 0;
>> +               fattr.fa_xflags_ro_mask =3D 0;
>> +       }
>> +
>>         error =3D copy_struct_to_user(ufattr, usize, &fattr,
>>                                     sizeof(struct file_attr), NULL);
>>
>> @@ -646,7 +699,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST=
);
>>
>> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
>> +       if ((at_flags &
>> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS))=
 !=3D 0)
>>                 return -EINVAL;
>>
>>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
>> @@ -655,7 +709,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char =
__user *, filename,
>>         if (usize > PAGE_SIZE)
>>                 return -E2BIG;
>>
>> -       if (usize < FILE_ATTR_SIZE_VER0)
>> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER=
1)
>> +               return -EINVAL;
>> +
>> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER=
1)
>>                 return -EINVAL;
>>
>>         error =3D copy_struct_from_user(&fattr, sizeof(struct file_attr)=
, ufattr,
>> @@ -663,9 +720,9 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>>         if (error)
>>                 return error;
>>
>> -       error =3D file_attr_to_fileattr(&fattr, &fa);
>> -       if (error)
>> -               return error;
>> +       if (!(at_flags & AT_FILEATTR_MASKS) &&
>> +           (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
>> +               return -EINVAL;
>>
>>         CLASS(filename_maybe_null, name)(filename, at_flags);
>>         if (!name && dfd >=3D 0) {
>> @@ -682,6 +739,15 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char =
__user *, filename,
>>                         return error;
>>         }
>>
>> +       if (at_flags & AT_FILEATTR_MASKS) {
>> +               fa.has_masks =3D true;
>> +               fa.use_masks =3D true;
>> +       }
>> +
>> +       error =3D file_attr_to_fileattr(&fattr, &fa);
>> +       if (error)
>> +               return error;
>> +
>
> What is the reason to move this call after the path lookup?
> It changes the user visible error for invalid input, e.g. invalid
> fa_xflags on a non-existing path now returns ENOENT instead of EINVAL.
>
> I see no reason to do it and it is inconsistent with the get syscall.

Right, it was leftover from before adding AT_FILEATTR_MASKS, removed.

> With those monir comments fixed you may add
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>

Thanks,
koraynilay

> Thanks,
> Amir.



--0552832e1eea6947a996620fb3eccb27f65eba3151b921afcf33920d6b71
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxV6fwAKCRDmj22qf5IG
XLMgAQDPpZ8nMcQ5qeaRJh0vXCuxxIYPq8uKy+N5mTzEOaSEzQD/TvarKkKbx3Eh
NnW5mgzbieLJCqUYgmRyhAaTdsg7XgM=
=WHlt
-----END PGP SIGNATURE-----

--0552832e1eea6947a996620fb3eccb27f65eba3151b921afcf33920d6b71--
