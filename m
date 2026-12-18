Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606832;
	b=T7IedrYDBRZC9Uy7zqb0Nx9X2H0JXLjs66OGaAzwMZ8SykjQxj3gTBtUCIlKqMJPl+yc
	 pS1Uz4w97jvwAMqLFIP+YlyKPFTirlTsOMnT+GsZJQioS/gkfzmx1QnU1UVhjwJEZtERD
	 wfgHHup+xmGGhD5nVbcwjPb/h+trDsQYS3K1RvRCTJ6w1wxWZ2lFb5dI9vMtPMC7YKESh
	 cr76Xg8O9zvJYyRSdm72wBOhLavXGCj0lvO5uA8zQeBFcFx8znoY2cd3nR7fKFMycsgbh
	 hwfVckJwMutV1pZdcracEU3jmP/kBVbYebaN8yWPLsKPfrUtEH0d6KunQKrsu5tzgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606832;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=q0y2/TfLL4HsCJexxtaOgZjFThcdPZQX6U9R5oJqEp0=;
	b=ece3T+XyGjonV/pAKMgfOT4nwHAnzyYu19uOcfzNlboMnI3mko5tjL0IxTWmgZF2Ldcl
	 z7PH7F145x3K2qnxqxg1pO2y1n3nAp3zYUPTyVro2i9G/cEMKvcjdPunQVhVgH/Zt0xw7
	 fc7Bb0OVG24yWfzAi65oUuM8EMVrnQoKyJdcwa8aiom6XNiiDqRRTZ3/oi9wBFcKGQGfW
	 cYEPmamnMpMZeAtH3hdECYCLV+dSD3hhJXWRzbBrqC1qlLEdvd0Q80faW8v7X5onSSPt6
	 YiS+iNEzg9Cd2GcvDdZ8exMckWCrXUDXqp3h1uXROIeoZ/X8g7mwdy8D+JBxeSe8g8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="FF/Psq6Y";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G0Rpi8hL;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3494F606B117
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3494F606B117
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=FF/Psq6Y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G0Rpi8hL
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 87E4713008E7
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:13:47 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:13:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606822;
	 x=1797610422; bh=q0y2/TfLL4HsCJexxtaOgZjFThcdPZQX6U9R5oJqEp0=; b=
	FF/Psq6YQIDIrm5Jz4l/Y2tFVJxUytfMCA6xdpM8lP/viqTtFLay+7hQXRcwHloD
	CxbCj4IXG08MVaLHh5cIJMJd3AoEcL1Rod2B7WadBuwxyTQ0IzsEWtr9GyFAJXAF
	JsTDOJtGHebsmRTynPbEyyFN0+ecw0YUnq83sW1bXqYEt59XzJzyHjI/Vyt75SB1
	pKRe0UDm3O6etSAeWrH6LSZPit4o14JeuPXKYmanNHdrf/6DbfLF/gFbLB/BgMtG
	Q6QkOr4hQN0EdTtcImfb50qJimFK3kkY6/QoPDtyBO89C5feAUjFOMdpmWcfZ2QU
	jSTf0mdyTn2qKOkAUuAxFg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606822; x=
	1797610422; bh=q0y2/TfLL4HsCJexxtaOgZjFThcdPZQX6U9R5oJqEp0=; b=G
	0Rpi8hLrE6h2ZEu4Q5BRE+l8A7eWus4SuxTy4VuJfihkhDx7sY7QiOybkszbqRIz
	vnq5P8qTt3Q/8QtA4yBsJXLLiUaut0aqZeYgHQFByXnMoJd1L+7q3A5hEuKmKq+g
	+IvlWapJxKayLM/yfHNeij0WNPAEL5BQ1VD6v3Tsese4m+yWhOv3crxGQZ5mWlfe
	SOHOwA2TtrJamzPFAwAocqlljHpsIg1+EKiHNfX+2bdhD0wr4oLG74SJ+Xu3pTlH
	7UT6JE8HlLgeRYJN+elM4stkusruJ/k3flJRcPYd5YFULJBFkgxuXAIT0c1isDnx
	MolFMgyAs+WpS+wa+uhKw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606822; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:T4GGvArHwn7/NcaP4b4F31WrRWXJV3R45WqPOf6Hz0sCdg0
	38xKJkrkSGwLTQv5M3mpl5qzDPGPrRV6jRDBYeEy9Vu+zAGou7QyEvdzM+BmhJ+y
	Kl7jnlqBcHugd5rftKypkezZodZrp3MdvUKjjF4525JwrPOXd7hvdcXXsoq3dU38
	30ZDq0fTOhI02yukXc+liRx2dWEEFodxoF0uqk7juFmKBhWJLPQvXRnT2zmZrBZV
	n8ehMY8X81vk0dSQJnPPdpiVVbqzYJWnZ62e61DT4g2TOJ/KAd06bnAiNBsUHZtn
	/PfIjNviMI03RXkdsuI9PW9YFyiUeieWjOokwqA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:L9q78SKrUWHQ3+f7u5pNIZb2yKH16HWcvvO+zhp8/zU=:DHUjIPFMkwQN+x8sXMWFljxrR/gejUMA3n9rBByGjGg=;
X-ME-Sender: <xms:pU0la28YvAZFH-l2v0t98i7yBmSWeDeImLLLROMRtXQdYSMlKava4A>
    <xme:pU0laxj17H-Kxy1cnG_1MfJnK6uIN5nn-yOIGzEG8V3uRq6oSgQ9AvAFu78ZP1wbu
    UOhc6OclgN_DEznHYTtNR8RAwYBi0bqAkuf7wszMZZZEmyulyH7FstS>
X-ME-Proxy-Cause: dmFkZTGQ0/QKZLhT1mAjWM3JE0DrGVAfcArczjqPINsTB7auZFWi2fhmsD1XMk65+vRqCX
    hQx0nMD9KNv2RzxK1M1KDBJe6VUZKeOrQjd5Lgn8ZssmhfiT5SS/LE+/mMlnm09/SDewZI
    23lcCLkp0az/xupRdW5vtyLnKyrtFWX09RG3joKPB1MLuPI3Dxx7rrATmmYA8RaFHtZJsB
    3USm10HWvDLHrtE9eX6ceoxW1IGRx4PJNy5JctO1tFVgiOD8OlWdJZOp4KYSa2fXsd0OEY
    MP3kNoUi6YCVLY6voPXn9gYeHxSk/9bbNErF5w9TvUfvarAp9VSSjkcF+JVby8uo12HLPk
    VXS7GCwsdEg5xSHtoA7UG+b+ZZ2xmHuW+PGEO6z/DkJ9URWvNO3K4Hkzc0pbdg4zZ69kis
    2wfsQBz17KMRXZ2sTT04kNi4J09EHWYI+tF5EL0RrjFi5395cdN+CrhUmLxFFulP92ToaH
    bVo+7FBYuxzXhQanbLOvGK7YJnNnF05O82rQpLPEdWtquWLwWywvC8rv7/FjW/Q+plNFLa
    aeza61kzZXOf5gnPAxMvWGlDjIvgnPhfsZfiqV0RuRrNuEkWnzNttlxFmbLCRyaUn2BwaS
    yZS3dunWn2qcdxin1kfpuidZoUAdfIhASGHfZjGB2l3qQwQXuYZmWTzOKZRA
X-ME-Proxy: <xmx:pk0la139yBLFqF6FnsdA7Jn9TCdZqPm7l_wLG9KwyGRPbynFrFDp_w>
    <xmx:pk0laya3Wl5_lyWvN5XOlHB1vjhT-SDX0lPV7fDfsQN-j6m1QgrzrQ>
    <xmx:pk0la76UwGkTqqDSsffRGGs8m1t5XIbKacA4KcB9ZTujOWKb0CrgUA>
    <xmx:pk0lawKqxk67-L-CN8In29yt64Zv5efkVzX6EniFTVm56-VZ3tiPyw>
    <xmx:pk0la1j8dwpVFAiu2mRewvF2acvALdAt454HAFtMDOCrLguPMHovlEj7>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DF9B9B6006E; Fri, 18 Dec 2026 10:13:41 -0500 (EST)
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
X-ThreadId: A_jicILu1-_c
Date: Fri, 18 Dec 2026 10:13:21 -0500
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
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-security-module@vger.kernel.org, keyrings@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261218-b4-ofd-seals-v3-12-93593b025d9b@bacik.io>
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
Subject: [PATCH RFC v3 12/15] Documentation: describe the seals of open files
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Add a document about how to add seals, who can do that, and what each of
them covers and doesn't cover.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 Documentation/userspace-api/index.rst     |   1 +
 Documentation/userspace-api/ofd-seals.rst | 292 ++++++++++++++++++++++
 2 files changed, 293 insertions(+)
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
index 0000000000000..82eb274a416c8
--- /dev/null
+++ b/Documentation/userspace-api/ofd-seals.rst
@@ -0,0 +1,292 @@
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
+``openat2()`` with ``seals`` in ``struct open_how``, which are ``F_OFD_SEAL_*``
+values, opens a file that has these seals from the start.  If the file does not
+take one of them, it fails with ``EINVAL``, and does not create or truncate a
+file or open a device.  With ``O_EMPTYPATH`` it also opens a file again that is
+open already, and seals only the new one, which has an offset, flags and locks
+of its own.  This takes the permission to open the file once more, so it can
+fail for a file that somebody else has opened, such as a pipe of another user.
+
+That is not enough for files that have to be set up before they are sealed,
+because the seals forbid it: a listening socket has to be bound, and
+``/dev/net/tun`` needs ``TUNSETIFF``.  After that, a socket cannot be opened
+again, and neither can what ``eventfd()`` returns.  Others are not the same then:
+``/dev/net/tun`` and ``/dev/ptmx`` give another device, and a pidfd loses flags
+such as ``PIDFD_THREAD``.  So these files, and all other character devices, can
+also be sealed in place:
+
+``fcntl(fd, F_OFD_ADD_SEALS, seals)``
+  adds ``seals`` to the open file.
+
+  ``EINVAL``
+    The kernel does not have one of the seals, or not for this kind of file.
+  ``EOPNOTSUPP``
+    Only ``openat2()`` can seal this kind of file.  That includes pipes, because
+    they can be opened again.
+  ``EPERM``
+    The caller may not seal the file.
+
+``fcntl(fd, F_OFD_GET_SEALS)``
+  returns the seals of an open file of any kind.  Every holder may do that, also
+  with an ``O_PATH`` descriptor.
+
+``F_ADD_SEALS`` and ``F_GET_SEALS`` are for the seals of a memfd, such as
+``F_SEAL_WRITE``, which are on the inode and have nothing to do with these.
+
+Who may add seals
+-----------------
+
+Whoever can open a file can open it with seals, because nobody else uses the new
+open file yet.
+
+But ``F_OFD_ADD_SEALS`` binds everybody who holds the file already, so not every
+holder may use it.  It takes one of these:
+
+- being the program that opened the file, in any thread of its process, unless
+  it has changed its ids or given up a capability since
+- ``CAP_SYS_ADMIN`` in the user namespace that the file was opened in
+
+So a program cannot seal a socket that it inherited or received, from another
+process or through ``execve()``.  Neither can it seal one that it opened before
+it dropped privileges, because somebody who still has them may use the same
+socket.  That goes by the uid, the gid and the capabilities.  Seccomp filters,
+Landlock rules and supplementary groups do not count.
+
+Seal it before you fork or hand it over.  A call that has already started when a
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
+If you do not trust whoever gets the file, add every seal that it takes.  A
+later kernel may have more.  If the kernel does not have one of the seals, both
+calls fail with ``EINVAL``, so a program can ask for all that it knows, and
+leave out the newest ones if that fails.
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
+- ``FUSE_DEV_IOC_CLONE`` and ``SIOCKCMCLONE`` of the descriptor
+
+``stat()``, ``readlink()`` and ``access()`` with ``F_OK`` still work, and so
+does opening the file by its name.
+
+The seal does not cover:
+
+- ``/proc/pid/map_files``, which needs ``CAP_CHECKPOINT_RESTORE``
+- ``/dev/tty``, if the file is the controlling terminal
+- ``open_by_handle_at()`` with a handle, which fanotify and XFS also give for a
+  sealed file, and ``XFS_IOC_OPEN_BY_HANDLE``, which needs ``F_OFD_SEAL_IOCTL``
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
+- ``RWF_NOAPPEND``, if the file has ``O_APPEND``
+- ``F_SETOWN``, ``F_SETOWN_EX`` and ``F_SETSIG``, and the ioctls ``FIOASYNC``,
+  ``FIOSETOWN`` and ``SIOCSPGRP``
+- taking a lease, a delegation or a dnotify watch, which can change the owner
+  and ``O_ASYNC``
+- giving a pipe to autofs, which turns on ``O_DIRECT``, and which fails with
+  ``EBADF`` or ``EPIPE``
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
+- ``shutdown()`` of a listening Bluetooth or RxRPC socket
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
+It also forbids ``mount_setattr()`` and ``fspick()``, with the directory or with a
+lookup that starts there.  So a detached mount that is read-only stays so for
+whoever gets it.
+
+``execveat()`` of a script fails with ``ENOENT``, because the interpreter could
+not open ``/dev/fd/N/script``.
+
+The seal does not cover:
+
+- absolute paths, the working directory, and other open files that the task has,
+  even of the same directory
+- ``open_by_handle_at()`` with any other file of the filesystem as the mount,
+  also one that was opened through the directory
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

