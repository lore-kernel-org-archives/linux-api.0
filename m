Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503319;
	b=5khoyOF6hX/GrLlrlq7r6jkpIU7qgN0iRKgzbtk/HvFDLGQQRFTMygI9Pz0EgOXo3FUO
	 dbahvGhMMFDxxJYYxcJOS1yueW2FN6QRVDxExh1hQM7WuR0ZYl1fb7iFzkfIZGAGbgtJX
	 g1lPGwQ2YqiOXP6yXi6/Y6VtnIl9L+XW24dZWkLObIwRZuU4zvNDzrmH47WxJ+B3OPbPQ
	 6Dr6TRMd1uOzsgJxKbpmRcMeEGJkGjBy2ebg99aq71okGR42QT+Wl34oZqv5RI1Xiw2jR
	 ILRrMZlrSJWw+nF6w2tVADZRuTWskV4YLI5Tx/uSrXPW9cJdvFTpRGo+qGcYMUIeceg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
	b=phMVp+U4qgL7PhwEeJlWvcw6JlARIgZKy275mfMtZprO0xnqPwsAxURkjsbXj26OlVQg
	 1+FvO4Czi87UHBvUYthzToES3fjTL6ggzRT2+sZ3nU6yakZfSkZRo6j1SNjfFLUA5sDSc
	 9Gv4/ZWLHBrwwHDfpt+YHKLozzuchdYNTYGKjP6TjCk3+zaj1AQoQYye71X25Dso7Voz7
	 FYhDSJU7G0dvhaDCM8dVBG9fvDNA39EOl21j3Hrw39QXjoPMNCfjp6RmR3omRyXw2P1jf
	 9cJkmP3MDN4VFlnzd9B0QcYH82zSNgENNbXQ+0iKgDLbQ3m8yeu515N+zqTAWRrGviA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48B0606A31F
	for <linux-api@vger.kernel.org>; Sat,  5 Dec 2026 20:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A48B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2536367a12.2
        for <linux-api@vger.kernel.org>; Sat, 05 Dec 2026 12:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503317; cv=none;
        d=google.com; s=arc-20260327;
        b=b3BU/g5/ZywhOItEexQ5qmd1a7cLQAEsy3UTB7aksyik55BuSVYNciu/Pjqb1rlF/Z
         JUV0ZJf5kCrpCrvj4iWqf9rdufEAnS3yoeyzGmeNwYCmPD4QgfSnO0z1ve1KtQo0Zol1
         lWvMRpOJrfKs6aSy2aYkiyc7/oBGm7Q7jnKHkdsuHsMwwMnMt/reLPBM7EUt96Wx2Ldu
         bnhlBgWtGKCyGTs+8oql/eEGz9Bp73k0qJh/S1gFNx059hZTfkshseS0jRP1SolgNdAS
         j/iQ+S1flrQ5qC4nDvzO7ni8VolZKH/zltEVkfbBaRzsS4CS5d9KaV9F7pkBMsgxKu50
         /26g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        fh=PE94JCcl3ofsxwKzoDKk8L91TEZREJbsJWHEYOw4dQc=;
        b=qCpPNJpW7uQNX1wYlDYB+RmyLr42FnQwHLBPFM4zpRSCSUOVFJ4xFsrmaCVTjw90eY
         nQVawzdVGTXGWAL67y4AALWqymzaSSRuTT325wfu3UArg2w9MiUptZ6M3bWEWWWZcFJi
         Sdz3MxPGAkFbDM74wE4Xx3dozgoPETYKeG70n+NWDGXc19XYUdavDEX63eGXN21rGWPC
         PfDeBNCUe7xpQCNsVwPUko0in4gCUKHAHcOHOrldjPklpquTZpqMyQ1fKe2/CM8WK1ag
         ATz1ci0NfqpYJSYiHOAjHc63yPAR1N8+lWksMvVo1b0r9gUkAb1WlbNuvYoeqK6XON+n
         EglQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503317; x=1797108117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=rX396U7IYN5V2yRUNj9egh/Ln28U3+oqet4pos/qMAd+nSDk3U8zIZYh1InihbkAl/
         ET7DNm9AJS8CM6FS1d+kn0AlT8TyyJnSyvBC0fk1teQWt+/R8mbaTA4G+N29AEQHtvve
         uYXj4UwWuTD2S9/ideZsKw/Pn4H6HNLnIe4LgokziKCqRKknINst1t9Inj9yNiZiMXog
         hRkrk652LGeFwxL7EVVQmmOIr2glM/sGeyud4QbSO4zk4oi3LVcNxydxlqwGXisTUzvt
         mUIVf8oWdGwVw0DeAJ7rSpZhER2kCiuTWI7etXHiseARi/2acC/Drt5jSS4EkCC1+M+6
         XUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503317; x=1797108117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=NQ4arHztW0QGnfpcwTyt6b4rN3Izehl1rmvbPruuyxl9F/yCVW9Wqv5XpxPvLipTGo
         6AuP2ans2EpLAtSxmsP3sdLfAD664+erNNv8FllnYDdmPV7sd13v4WEZ/6EZEp1jLL3i
         3cUXETgCxsyC6WxqXnuKQW+VMZ+h4qKaBD2JC29/GTZrfbIbSl5c8WLYQbkuFhJFs19k
         dBVDra8T7GWf5WJd+hEnpgb76QpYSg53hy5Xbkd5LQ7MA8wur0m2ySuF9giRAjQ2KpCr
         qHAHgUJgypcONxA/c2KzPgNm9MSo7RYQm2CTUYTY5un7FPRwPRgyUSJcFvvpb/5N2lPY
         onGQ==
X-Forwarded-Encrypted: i=1; AL+hErGbzQ4L4I4zNP3btCd5VHc/CbrAzD4IKQOABe7HPB5qPQbDv35ekdonP9CAx//KadR/+IUZCEYierw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFft0YHazy86wSg57t8CKi5zMgUgBidHGVZ2otWAUOtwhnoSYSh
	Nbh7RW1Pn+Wct3Ngj6GBJGs7nYo0cWHxlOk3HGHbAm4mGqa4l2mD6HuAgWgXEcYpFOOLEDkLTA9
	SDVkOPMY+yoPxMXB3JfPV82f+7YAu+wI=
X-Gm-Gg: AZFdTZf3xL5X8lq0G/cnweUohvWyLWkRKtIKoFOH1mPB9JKibyjJWHGzSs7Wm6lyo6R
	UINhMS+IEDU9Po68CeWV+oVtwQuu5x+dnQb2amY9xAecSuf7u/7cBJcyqoCzTuCtyyMeI/DQV31
	0tu20yGQ9Kte/JaTNCN7JpjXvmZFJFMtC32gPg7uYfgHdYqu/d1pMerc228mC83/zBFGZTKr0TL
	dLXOeDtCm+ELV/wrFmfWGaxGOCbOJWogSrfD+GIXHTf8za7I0wU7Atvmm0q12BHOHdfV7h0Wpak
	4TqmEkNO34WCQF5BV3uy0SI/sni6Ah9kOsVQTM2FMJBnabxJomv6Ei2YhEPrTTbBzt57azjibpj
	xGSnHugyl23bA3UePP+e2HBHsWQfOYQu9AjAKeIwC17IjJ2EXJvTay1sNHHiZZVqsZxy1DA==
X-Received: by 2002:a05:6402:3716:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5b9cmr2918548a12.5.1796503317007; Sat, 05 Dec 2026
 12:41:57 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
 <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:41:43 +0100
X-Gm-Features: Aa3M54oC0bp3nW6ovV_11FtQqC45XkPhVG6lASjgDgRWv8WqUnRdcWwObSa04q8
Message-ID: <CAOQ4uxh6acj7fs+Hjb_WqgUokLigjc8cveyE=NtFWgweBuB-wQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Sat, Dec 5, 2026 at 9:21=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> > fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> > advertise them too, in preparation for upgrading ntfs to the masks
> > API ([1] and newer versions).
> >
> > Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> > filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> > following the FS_XFLAG_CASEFOLD example.
> >
> > Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> > FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> > FSX_COMMON, following the FS_XFLAG_VERITY example.
> >
> > Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> > VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> > ntfs sees this as a change on already compressed or encrypted files and
> > rejects the operation. Fix this by checking for fa->flags_valid.
> >
> > Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.c=
om/ [1]
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, I kept your RVB since I just copy pasted your change, but tell me
> > if I should've dropped it.
>
> It's fine

Only the fs,ntfs: change it to fs: please

Thanks,
Amir.
