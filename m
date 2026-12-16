Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452496;
	b=2CteWzXBlsEYPVAJZpRrJSu8g6H5xvtX3SsLc333yydWxpp09zBKMmHnTES7PB3oAF3q
	 Gy+F2qxwwMt2TKPv2Br26ODWF4wTutY8N/ZlavaUZlpNXyQ8v9VdGvt8mawvuCesJ5qXY
	 CDrFtNr6fFcfZnjaYF6/VqRhOwtfJ8MNH72CLEtWOW1SWWwhVFMJtxRMEgCseBXsPQ62K
	 3qA3/JYAVnSsWqRtGmFl9VwkHv9A612hLQ+xKgKugn+hYLlv3HQywIbjJflpxq1vPEKPS
	 T8J7hJx0Bfn+gyaout77RisTRk+7JJEizr544Es2d5RqS/aKM/XDzwZJ1ET+oio9wFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=AWtTLMgk6DEYZEkcG6YBwwyE9kR3lsAC54lw74akK8c=;
	b=LekFURkz40PhdDXXz/fV/qea1R+gkq10UU4p8hygUX1nirDUYE88Z54F58eEUDIMk8Cd
	 G+jPEcvdQMR2aK7/eRM/E5jtg1FlIAY5LRy4QTJW5sttmd13ihlMFLVifR8zHaZgisgje
	 w98d9EcBh6dif0/f606C2bInNHfeHg5GcaCZfssx8Zw4sLD6+FgvTT+Jb+LlmZoXaFuO9
	 UJgz/KeKm1y7YJ7vMTWO2d6udJ3+VaDNPCXPoVW82aUcM3Me6K+1onqjzdaktal4H6Ev7
	 8syX+sgrLApe7TQh5RxOaR/kdiWUPoK+gI3XCuGHJZUWta3BcOt5pwOO6mRMlofIWkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=BF3PWelL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZRGy2WJp;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D0E606B542
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D0E606B542
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=BF3PWelL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZRGy2WJp
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.stl.internal (Postfix) with ESMTP id 8A1CD13007A6
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 15:21:25 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 15:21:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452480;
	 x=1797456080; bh=AWtTLMgk6DEYZEkcG6YBwwyE9kR3lsAC54lw74akK8c=; b=
	BF3PWelL3yMzbkTxpk7toWRep0d+n3c3KXFneeJSSM2y4aZGsGd7kBIPrO8UntmT
	yLu4qWWxJ5uyeZUR/WaV87iLh2nrV/p/r5jbmYuu5A5gheZ2m33FdKF+VvjRsM1d
	Deh5ZLd9+98z4Cmb3n2tQPqX4wYeUrFcwVrBA1J7BP5SQcQAv40QJYhnNacgVA+6
	+o4BUFKuVKvpLdw/TxIwRiRrLwDyC8FLvQmR5Xcr7qXRVYSeZipD1RPwkOoE9oRa
	rpK5n1S3DLq1Wv+t6apXCunKfN7a3Ss6c+TRfc27bDjGfhGYf+tdyYmcBxsbHaF3
	bX1tJ0fg8wnZRCTJMTQnLw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452480; x=
	1797456080; bh=AWtTLMgk6DEYZEkcG6YBwwyE9kR3lsAC54lw74akK8c=; b=Z
	RGy2WJpIl5+yfmEJWyM4ohj7GGU/Jw3aAb/vHqrUIDugfR+Oma6xtIzIcMgoFm0+
	7mWeLDGJZcwgQXSMSvgiQLfvMH9cMNDvg8Rb2dslypfOvchJYqH9OvLVS4k/nzVD
	mrds5hF8wCFOhUBSpaaF/4MVymosreWnFRKM6FpPtZeHCbZ4wr0GIphTOoMDfJ6c
	01UBZ4wg1HcFFdIfO312lavfltk2M7AD/XW/L75rS26vULDu3lbtXttj3QANq8o2
	bF1nGtc2knmIaCFNvWKQl/Q0CQwuhQDP1+X+X5KIxCxy1/NDlhtsd0AraZia3vB/
	1494y68ib7pc8vz2a5XDQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452480; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:RRuKtm0UJHDVZTuAXCxGF3w3Zmac6ZQbO27NsfZKKgAZLJ9
	APXmY1o5FxTY6FRE2j/YNDcZL7QbhR8CpT4c0ai9/pcYJWi4BPC/e64k20f49iLl
	PM5iVPtb7ZCb7ByShXvqKeD20hy61BuBnaCoaZgBuT/+Io0w0rjHFQVi9HqFD5qh
	7qcylQDRXPLrSwU/f0U/Y2Es+Og4cdG5iBKuzqoELhlKO93MiBZCf0W3WjiEZMjy
	mtAZeZUNThS+Tl1WmS3dXeAppNKW/FCUUzviNtpExHFjftrRaoATTxI0ghFz1RIY
	8BqW0u8//xgmaQQ6Iph3RgErXGjDCq0bPtboD8Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:WDdoOEteYMLWbKYYxCVd0SQZSfXU6x3RjAvj+CHxdFY=:LjE9l664CH/ua9XrOhbtjpaRlS1lIkjSF4DeD9HTzUI=;
X-ME-Sender: <xms:v_IiawVK6TjLMg_JCRcOm8Ea2BsRLaVgX1XA4rz0qjRx04onhv_l_A>
    <xme:v_Iia_IPW9R_WG9Bo8oLWVUpQ4N4nBz-3p5CRY1GLnBnH_my5tSLxyq8DlUvz7esO
    2pFIyswgf3E6hYQ5ywjvcuUH_psNYfidEzulSATj1sfbWPDQfV8G0dY>
X-ME-Proxy-Cause: dmFkZTEPXjJBnWLZZeFYHLKYNRCyJ6kXWnZ7ZJqJ9sVo+WUVj+o/QyAZHyOFugVGKxfUSQ
    1NmW/68Rgyv5xwUNT3Wmo+JxWkosPmeGiF0sIXYMu3YZ/MOZr9/OouNhFF+eBSCksgLYru
    Xv4lUblRpyJuRdHXjmNIc3LMUrOUC+lo5l4+L8hSNpp7KQOwVkLBtYKrHVd4vMgRh1hsLY
    Cix4SXPCOWP3EAPvJu1sHT2rfxvumzGLLqgW9ZcyMEo6vZBrWQHJlzRdu1IN5tsr+3Qb7/
    i6KpPvl8kc2EMGIirhEtbCV4rZRM2YaZ/ANni37mROoNVmdehBE+rYFiuV7p7LsPCXJ/mQ
    sGHaYonQmKWybr3A3gDr/Kx/YZfjQQrl531Nrse4P4bYtuF4i54vKqDBWuNzdqz4eeoWik
    shlTNHMG6Wc/qob7/mzxQ/j16X1nm0X7mxcUMhjKkBAfvy8r3lgdPYnloVzEeqQ5KP/bQb
    x8TKal7XKNLc++mRe/R6Aiyqxxci82crUdjvQKTdFbjSW22C8hk7ki1GJpjHigsSRz5L1Y
    Dlpo20r2VpcRslmXaUX35kAQwkTwCraIP6IMeJVDV3h7LfTqyaLu8uYSvNcqLk0MGLGXEI
    Kh1jeQYCcbJEIDLAlQEHeUgbnirDziWL9uiDl7RFyeIGMJZ3kc3wMjsRm68Q
X-ME-Proxy: <xmx:v_Iia5fl-3FB1fYK6z1v39KWNV8ITVPH4Ai0_jcGWZOA5HJhh57VMg>
    <xmx:v_Iia0agakUq7psDuAc0kxrilnEfCMgLNIQJP-hHpkTk0OGkC8iADw>
    <xmx:v_Iia7Fv8GN8Pmyj_UHceHnd2IY5RnuaUaWqpMPq4q-75e5DXtk1og>
    <xmx:v_IiaykyIMF9oEkzqMBob-kt2NQP7ed4AdFYoAKiiOYL73Z6ALFZ0g>
    <xmx:wPIia7_mjvvDL3pfAARAU3aFbObCPmXkW4oktfDVLEAmpzXRT0HQC5De>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id A980EB6006E; Wed, 16 Dec 2026 15:21:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ag91wvT7BWfZ
Date: Wed, 16 Dec 2026 15:20:59 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>,
 "Chuck Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-ofd-seals-v2-12-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 12/15] Documentation: describe the seals of open files
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Add a document about how to add seals, who can do that, and what each of
them covers and doesn't cover.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 Documentation/userspace-api/index.rst     |   1 +
 Documentation/userspace-api/ofd-seals.rst | 267 ++++++++++++++++++++++
 2 files changed, 268 insertions(+)
 create mode 100644 Documentation/userspace-api/ofd-seals.rst

diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea57a85..2905861025606 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -21,6 +21,7 @@ System calls
    ebpf/index
    ioctl/index
    mseal
+   ofd-seals
    rseq
 
 Security-related interfaces
diff --git a/Documentation/userspace-api/ofd-seals.rst b/Documentation/userspace-api/ofd-seals.rst
new file mode 100644
index 0000000000000..c3204b6d882fa
--- /dev/null
+++ b/Documentation/userspace-api/ofd-seals.rst
@@ -0,0 +1,267 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=================================
+Seals on an open file description
+=================================
+
+A seal takes one kind of control over an open file away from everybody who
+holds it, and still lets them use the file.  Seals are for handing a file to
+somebody who should use it, but not change it: a log file for a program that
+must not open it again for reading, a device for a helper that must not
+reconfigure it, a listening socket for a worker that must not bind it elsewhere,
+or a directory that a worker must not leave.
+
+Seals are on the open file description, which is what ``open()``, ``socket()``
+or ``accept()`` create, and what ``dup()``, ``fork()`` and ``SCM_RIGHTS`` share.
+So a seal binds every holder of the open file, including the one who added it.
+To keep control over a file, open it twice, and only seal the one that you hand
+over.
+
+Seals are never removed.
+
+.. contents:: :local:
+
+Interface
+=========
+
+``fcntl(fd, F_OFD_ADD_SEALS, seals)``
+  adds ``seals``, which are ``F_OFD_SEAL_*`` values, to the open file.
+
+  ``EINVAL``
+    The kernel does not have one of the seals, or not for this kind of file.
+  ``EPERM``
+    The caller may not seal the file.
+
+``fcntl(fd, F_OFD_GET_SEALS)``
+  returns the seals of the open file.  Every holder may do that.
+
+Both also work for ``O_PATH`` descriptors.
+
+``F_ADD_SEALS`` and ``F_GET_SEALS`` are for the seals of a memfd, such as
+``F_SEAL_WRITE``, which are on the inode and have nothing to do with these.
+
+Who may add seals
+-----------------
+
+A seal binds every holder, so not every holder may add one.  It takes one of
+these:
+
+- being the process that opened the file
+- ``CAP_SYS_ADMIN`` in the user namespace that the file was opened in
+
+So a process cannot seal a file that it inherited or received.  It can open the
+file again and seal that, except for a socket.
+
+Seal a file before you hand it over.  A call that has already started when a
+seal is added may still succeed.
+
+Which seals a file takes
+------------------------
+
+======================  =========  ======  ==========
+Seal                    Directory  Socket  Other file
+======================  =========  ======  ==========
+``F_OFD_SEAL_REOPEN``   \          yes     yes
+``F_OFD_SEAL_FLAGS``    yes        yes     yes
+``F_OFD_SEAL_IOCTL``    yes        yes     yes
+``F_OFD_SEAL_ADDR``     \          yes
+``F_OFD_SEAL_SOCKOPT``  \          yes
+``F_OFD_SEAL_META``     \          yes     yes
+``F_OFD_SEAL_BENEATH``  yes
+======================  =========  ======  ==========
+
+Every seal also adds ``F_OFD_SEAL_REOPEN``, or ``F_OFD_SEAL_BENEATH`` for a
+directory.  Otherwise the file could be opened again without the seal.  A later
+kernel may prevent that in another way, so if a read-only file has to stay
+read-only, add ``F_OFD_SEAL_REOPEN`` yourself.
+
+``F_OFD_SEAL_ALL`` adds every seal that the running kernel has for this kind of
+file.  Use it if you do not trust whoever gets the file, because it also adds the
+seals that a later kernel has.  Something that works today can fail there, so if
+that matters more, list the seals that you need.  ``F_OFD_GET_SEALS`` returns the
+seals that were added, but not ``F_OFD_SEAL_ALL``.
+
+Seals
+=====
+
+A call that a seal forbids fails with ``EPERM``, no matter who makes it.  The
+exception is a lookup or rename that would leave a directory with
+``F_OFD_SEAL_BENEATH``, which fails with ``EXDEV``.
+
+F_OFD_SEAL_REOPEN
+-----------------
+
+The open file cannot be opened again.  Without this, whoever has a descriptor
+can open the file through ``/proc/self/fd``, and only the permissions of the
+inode decide how.  For example, that makes the read end of a pipe a write end.
+
+The seal forbids:
+
+- using ``/proc/pid/fd/N`` as a path, such as for ``open()``, ``truncate()`` or
+  ``chmod()``, and with ``O_PATH``, too
+- using the descriptor with an empty path, such as for ``openat()`` with
+  ``O_EMPTYPATH``, or for ``execveat()`` or ``linkat()`` with ``AT_EMPTY_PATH``
+- ``move_mount()`` of the descriptor, which would give the file another name
+- ``PR_SET_MM_EXE_FILE``, because ``/proc/pid/exe`` opens the file again
+- ``FUSE_DEV_IOC_CLONE`` of the descriptor
+
+``stat()``, ``readlink()`` and ``access()`` with ``F_OK`` still work, and so
+does opening the file by its name.
+
+The seal does not cover:
+
+- ``/proc/pid/map_files``, which needs ``CAP_CHECKPOINT_RESTORE``
+- ``/dev/tty``, if the file is the controlling terminal
+- ``open_by_handle_at()`` with a handle that somebody already has, and
+  ``XFS_IOC_OPEN_BY_HANDLE``, which needs ``F_OFD_SEAL_IOCTL``
+- ``BPF_OBJ_PIN``, DRM leases, and what fanotify and FUSE passthrough open for a
+  task with ``CAP_SYS_ADMIN``
+
+Programs that open ``/dev/stdout`` or ``/dev/stderr`` fail if it is sealed.
+
+F_OFD_SEAL_FLAGS
+----------------
+
+The file status flags except for ``O_NONBLOCK``, the owner and the signal of the
+open file do not change.
+
+The seal forbids:
+
+- ``F_SETFL``, if it would change ``O_APPEND``, ``O_ASYNC``, ``O_DIRECT`` or
+  ``O_NOATIME``
+- ``F_SETOWN``, ``F_SETOWN_EX`` and ``F_SETSIG``, and the ioctls ``FIOASYNC``,
+  ``FIOSETOWN`` and ``SIOCSPGRP``
+- taking a lease, a delegation or a dnotify watch, which can change the owner
+  and ``O_ASYNC``
+- giving a pipe to autofs, which turns on ``O_DIRECT``
+
+Giving up a lease that was taken before still works, and resets the owner, the
+signal and ``O_ASYNC``.
+
+F_OFD_SEAL_IOCTL
+----------------
+
+Only these ioctls still work:
+
+- ``FIOCLEX``, ``FIONCLEX`` and ``FIONBIO``
+- ``FIOQSIZE``, ``FIGETBSZ`` and ``FS_IOC_FIEMAP``
+- ``FIONREAD`` for a regular file, a pipe, a socket or a terminal
+- ``TCGETS``, ``TCGETS2`` and ``TIOCGWINSZ`` for a terminal, which ``isatty()``
+  needs, and which fail with ``ENOTTY`` for other files
+
+All others fail, including those that a later kernel adds.  So does
+``IORING_OP_URING_CMD``, except for a socket, where it stands for socket calls.
+
+There is no way to allow single ioctls.  For example, a shell needs its terminal
+without this seal.
+
+F_OFD_SEAL_ADDR
+---------------
+
+A socket stays bound, connected and listening where it is.  Add this seal when
+the socket is set up.
+
+The seal forbids:
+
+- ``bind()``, ``listen()`` and ``connect()``, also with ``AF_UNSPEC``
+- sending to an address, so a datagram socket has to be connected
+- ``shutdown()`` of a listening socket
+
+The sockets that ``accept()`` returns have the seal, too.
+
+The seal does not cover:
+
+- the route and the source address, which need ``F_OFD_SEAL_SOCKOPT``
+- SCTP, and the groups of TIPC and netlink, which need ``F_OFD_SEAL_SOCKOPT``
+- protocols that use ioctls for this, which need ``F_OFD_SEAL_IOCTL``
+- the addresses in what raw and packet sockets send
+
+F_OFD_SEAL_SOCKOPT
+------------------
+
+The options of a socket do not change.
+
+The seal forbids:
+
+- ``setsockopt()``, except for ``SO_DEVMEM_DONTNEED``
+- ``getsockopt()`` with ``SOL_SCTP``, which can also connect a socket or split
+  one off
+- sending control data other than ``SCM_RIGHTS`` and ``SCM_CREDENTIALS``, so
+  ``AF_ALG`` and the TLS record types of kTLS do not work
+- ``MSG_DONTROUTE``
+- changing the owner of the socket, which routing rules can depend on
+
+The sockets that ``accept()`` returns do not have the seal, because whoever
+accepts a connection has to set it up.
+
+The seal does not cover KCM, PSP and the sockmaps of BPF, which take a socket by
+its descriptor.
+
+F_OFD_SEAL_META
+---------------
+
+The metadata of the inode cannot be changed through the open file.
+
+The seal forbids:
+
+- ``fchmod()``, ``fchown()``, ``futimens()``, ``fsetxattr()`` and
+  ``fremovexattr()``
+- ``file_setattr()`` and the ioctls ``FS_IOC_SETFLAGS`` and
+  ``FS_IOC_FSSETXATTR``
+- ``F_SETPIPE_SZ``, ``F_SET_RW_HINT``, ``FS_IOC_WRITE_STREAM_SET`` and
+  ``F_ADD_SEALS``
+- taking a lease or a delegation
+
+The mode that the file was opened with still decides about the rest, so whoever
+may write to the file may also truncate it.
+
+The seal does not cover other ioctls that change the inode, such as
+``FS_IOC_ENABLE_VERITY``, which need ``F_OFD_SEAL_IOCTL``.
+
+F_OFD_SEAL_BENEATH
+------------------
+
+Lookups that start at the directory stay beneath it, as with ``RESOLVE_BENEATH``
+of ``openat2()``, and fail with ``EXDEV`` otherwise.  This goes for all calls
+that take a directory descriptor, such as ``openat()``, ``unlinkat()`` or
+``statx()``.
+
+If a rename or a mount races with ``..``, they do not fail with ``EAGAIN``,
+unless the caller passed ``RESOLVE_BENEATH`` or ``RESOLVE_IN_ROOT`` itself.
+
+A directory that is opened through this one gets all of its seals, and lookups
+that start there stay beneath *that* directory.
+
+The seal forbids these, because nothing would keep the lookups that come after
+them beneath the directory:
+
+- ``fchdir()`` and ``fchroot()``
+- ``open_tree()`` and ``move_mount()``, with the directory or with a lookup that
+  starts there
+- ``open_by_handle_at()`` with the directory as the mount
+- making the directory an overlayfs layer with ``FSCONFIG_SET_FD``
+- following ``/proc/pid/fd/N`` to the directory, which fails with ``EXDEV``
+- moving a directory into or out of it, which fails with ``EXDEV``
+
+It also forbids ``mount_setattr()``, with the directory or with a lookup that
+starts there.  So a detached mount that is read-only stays so for whoever gets
+it.
+
+``execveat()`` of a script fails with ``ENOENT``, because the interpreter could
+not open ``/dev/fd/N/script``.
+
+The seal does not cover:
+
+- absolute paths, the working directory, and other open files that the task has,
+  even of the same directory
+- ``open_by_handle_at()`` with any other file of the filesystem as the mount
+- ``XFS_IOC_OPEN_BY_HANDLE``, which needs ``F_OFD_SEAL_IOCTL``
+- what fanotify opens for a task with ``CAP_SYS_ADMIN``
+
+What no seal covers
+===================
+
+- the file offset and locks
+- system calls for special kinds of files, such as ``epoll_ctl()``,
+  ``timerfd_settime()``, ``bpf()``, ``pidfd_send_signal()`` and ``setns()``
+- what a netlink socket asks of the kernel

