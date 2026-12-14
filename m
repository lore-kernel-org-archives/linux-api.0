Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277107;
	b=auyZUG13349ptA2qWOE/0Eq3PW5F1XVfFw0bmSWx06MfGn9+Y3MMAyeY48Y2vOk5Q0KD
	 8xx2t+kPje8Z7y8M1rdmlaNt7x429KshJBPFWaEjtooebL7QLvf+O5xFAIcWarYrEI41v
	 L/2l/Xj8LwYjEqxlqW4sU7+t7tIZ+N7glQGd/6rapcUQUPxOJFCcmVHHhsZ00s1xE6Xkl
	 fQDcVZHCZL22S7k46m4SJPD9fXH1QmlTzVPru/Ur2DwNp/2K8f415nsMthKzD42gLuIqD
	 LN2X41xLgF2RGj5I72/23KiiSW1wbZtf0NoJCkbAUI6akwnvcGA/Ty6W4zUn5WNKhxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277107;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=L7yc4SIK7GdQ9ooqHAbFvaMfPDNXTgOI9N6x64pmOMo=;
	b=q4MmUG1TAf4rbsPGL9ZpOjVUHmONef4yM4jx0TPpv2TwoxTUT/wBkNE9QjqMuqX5hHJm
	 DEgneCNwqWDwEl/0qlcgdBpZj/k15U9qI04gBx7b34PatdWZDM8xFGw2/VTfiD57yyf8K
	 VkIBPYQGepO/8ikcZkdPWzPS472gke6JUzAKhwMyr36hkYrcTTFAem09t+X8CHGbE65Ns
	 tKTnqyqdCAuskVsQmTn7JX/bDfsd0JyfPHTZ1jNA4WiigiOGInzEV85Y/m7ntRqe+2XYw
	 A3w9GyvwLhYU+82t8a/m4MEO0ovpN5i2aWA6bv9h2tlwp+gCDVYoeoonr5LKAGpYuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=EKhR67hP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="4A4Dj7/M";
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0201606A6A5
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0201606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=EKhR67hP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=4A4Dj7/M
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 16ED51380368
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:38:26 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277105;
	 x=1797280705; bh=L7yc4SIK7GdQ9ooqHAbFvaMfPDNXTgOI9N6x64pmOMo=; b=
	EKhR67hPry4WTzU7WWwwaeH/euFFB/Lfx2XjiORGxI6MXSXdWthDvd5ZvkxmnST9
	OG/c3KbT6unGhw8qX2jYb5U22saSHNzrAGvdmC9mIAsQ7iO/8EEkuNvgkDQAzgqU
	TesQfeaQ9OdSOCkZSiakZB/Zqceg8/JQiYmTThdEzm/kv+vzW8NB6dAu1KiwRcJG
	ECzIJLAsMeHpAP+mhTZ0UDZnR2PNRAji+Js63Kw/T6R6DMLEwC/qwTkOU/UID8Oy
	zJsvCsKWbKPBZInktn8TdS9w7kXkUB+AH2ePVo8amm2UEm4TmDW3Cx3fkDSlOTVb
	lyfElWFPr9pyHc4r+SVB7A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277105; x=
	1797280705; bh=L7yc4SIK7GdQ9ooqHAbFvaMfPDNXTgOI9N6x64pmOMo=; b=4
	A4Dj7/MWd7th5bafgFk1Q+6k5mJZaZBLQIZQsY2RiVymyODqMcaCgYFrKXzJcmmv
	HeMEkOIKeE1dxKgi7uQUhbhmeNgWTW90Z6sPTOVTNcKi/PLwg1LJbYt6nL+1jFwJ
	uILJjyof2JEj+0bwIdbUrSs03iogY7i+w6J/0BKz+hBV2oyo55lCw9Y52sF1uQMr
	EpAffO0DtutaJZiGLVZHuIss3bGYwQwGdbnMXpJhq2x8oiNI/LV7W0AzX7LeTWD4
	xOWHOA8iHCvI8cZhNoH+zMYVMbradAQGde9zktrx2V1KyT9t4k7mXaKWuV0pd4D9
	slWGcXCUNajhJw7zVl6kA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277105; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TX6VrSxj0Uo9Z2ucd/jl8pNnCTnl87iAPYcqeklPfoWhQYs
	csmWoT1G604d0gkrBIiwco74rS+yjpaxkPBcbi4PbcGLE330GDhgneZKIOmDUZmh
	zx9PxWgmxb9bfvpCZ3IOL3P7F2Ran3PQiIghuacG4qTabSVZ4qwGFfuUrauIejjG
	yB4PCgRse31F1jD0Me6U7jVrt4NIAGIj6PD+/3DiHVqzbAiqkNI90DfzGLzVqS0o
	XKSx0miTWgX4JB9tRzISXXFsOohlt09ZX1gSn7X5tJ2pYd5wZ8LkmRybsFbr0OPs
	Vlh1a6hhnUwbTdv4FMgJ5XDOmc3FumjI4RQvjlg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cNNG5Pd+jwvixbAeLE/mMIANZud2WFDA/PE1UM/UxLQ=:p2ihIyGN+qHcWUhvN7cVFSmXpxleGObS+wjFLzTemA0=;
X-ME-Sender: <xms:sUUga419m4AoRWEabxvLcH1ruCUy-X8EEuiUE6umQcsHXzKAeiHLBA>
    <xme:sUUga972i1TwgBAvgeANQUdwWY1wt26wZMs8CdnQU_K_QHzp0Te0DoKvqqxcqlHXg
    mrn_R4jFxIhqRRr0X7hAnpSUxHHCYc60eChnww5XQ_VlS-1eZnM9KqU>
X-ME-Proxy-Cause: dmFkZTGd2Om1hDZgGRG4pKS75JQxEu6irOOEX+SfmNUcrVsyTDMmW7Lzu6k8u7C53jDWgh
    8x+R7OeH91UyE3g41f4qVDs0pVF03h9arolLd2HuwWWA7epOixosS+sIq6EWQo0Jae0z9W
    x8gXVcXClFFwJpBfEL9wgBuHdJWrk08eAip3zpQSVThqkAlUyWr23zmkrETAWlY/3gZ+hG
    nuXliPj6XJpQMA9gw9gbMRrSzMUgOYhRIvm/4udi4RKAfWRI2LeCRrAxK4Q+hOPK1Idtv3
    K4HynEuUXt/EsEiC1/D0zEMzpyPD3DhvYtuEs3BW43q/ywOGQ/HoRtXF1Ayx8+B+/jemeF
    keQV37VC3aGCZQrxKy9gHKw1lf7X5bawK4Hdx9uuOJLZJh3+DxeDBwtzlE6Ti8MwqaqA+b
    XF4htaMb61vSm4G3HQayJEg15W3YOkxiP+G9Vt4xDxW9Xtj7kgVsrwV1dI9oFW2Tqr9hPs
    7zU4lNUBrvMTYayDHP6d1jNjEQqL+tNsYutfDyPIg4pB3jbvZF4hPF+lhMEL98sb4V0gWB
    ZwtUmuI+BPol6jgkgohyWE0XOapFQU7M5MfJ2PyQAipir8rEzyruGDLJGE3k1Px9thpNCB
    P/XOa2gl7OdZdE/dcKONHJqW/zKZ3OW8XVP8eDfoQ57GptfEtCKxKfg86R1Q
X-ME-Proxy: <xmx:sUUga85vd783NKTIY2_9X9zf1WR93L_8zeVWNFGnr-LYO3-BNeHeGQ>
    <xmx:sUUgazPkqFTyfbfhqydHo-fa_zpxNuIsIGjvENuFaQinkP4BWh6Ovg>
    <xmx:sUUga3jzwL7l_ona-1BbK-TT6XJvNhB3aEB5C6zZjfNaPmfiNjfdFQ>
    <xmx:sUUga9tcEvOsXRJcevhQhzPMzq06lLa0-T5xTnoXeyUi18x_0U2gKQ>
    <xmx:sUUga8CtB6Y1dhQhQWHn1wKad0CIdI-SS9tKI4uVo2KDWrJP_yECTNkc>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 5DC15B6006E; Mon, 14 Dec 2026 14:38:25 -0500 (EST)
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
X-ThreadId: AB-iJVyrODcZ
Date: Mon, 14 Dec 2026 14:38:05 -0500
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
 "Jens Axboe" <axboe@kernel.dk>, "Eric Dumazet" <edumazet@kernel.org>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261214-b4-ofd-seals-v1-10-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 10/13] Documentation: describe the seals of open files
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Add a document about how to add seals, who can do that, and what each of
them covers and doesn't cover.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 Documentation/userspace-api/index.rst     |   1 +
 Documentation/userspace-api/ofd-seals.rst | 260 ++++++++++++++++++++++
 2 files changed, 261 insertions(+)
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
index 0000000000000..39f103082e2cb
--- /dev/null
+++ b/Documentation/userspace-api/ofd-seals.rst
@@ -0,0 +1,260 @@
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
+The ``F_OFD_SEAL_*`` values are in ``<linux/ofd_seals.h>``.
+
+``fcntl(fd, F_ADD_SEALS, F_SEAL_OFD | seals)``
+  adds ``seals`` to the open file and returns all of its seals.  If ``seals``
+  is 0, it only reads them, which every holder may do.  It works for ``O_PATH``
+  descriptors, too.
+
+  ``EINVAL``
+    The kernel does not have one of the seals, or not for this kind of file.
+  ``EPERM``
+    The caller may not seal the file, or ``F_OFD_SEAL_SEAL`` is set and this
+    would add a seal.
+
+Without ``F_SEAL_OFD``, ``F_ADD_SEALS`` is about the seals of a memfd, such as
+``F_SEAL_WRITE``, which are on the inode and have nothing to do with these.
+``F_GET_SEALS`` always is, because it never had an argument that could tell the
+two apart.
+
+Who may add seals
+-----------------
+
+A seal binds every holder, so not every holder may add one.  It takes one of
+these:
+
+- the same filesystem user id as the task that opened the file
+- ``CAP_SYS_ADMIN`` in the user namespace that the file was opened in
+
+If you share a file with a task that has the same user id, and it must not add
+seals, add ``F_OFD_SEAL_SEAL`` first.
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
+``F_OFD_SEAL_SEAL``     yes        yes     yes
+``F_OFD_SEAL_BENEATH``  yes
+======================  =========  ======  ==========
+
+``F_OFD_SEAL_ALL`` adds every seal that the running kernel has for the file, so
+it can add more on a newer kernel.  ``fcntl()`` also returns it if the file has
+all of them.
+
+Every seal except for ``F_OFD_SEAL_SEAL`` also adds ``F_OFD_SEAL_REOPEN``, or
+``F_OFD_SEAL_BENEATH`` for a directory.  Otherwise the file could be opened
+again without the seal.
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
+- ``open_by_handle_at()`` with a handle that somebody already has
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
+  needs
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
+- SCTP, which also binds and connects with socket options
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
+- sending control data other than ``SCM_RIGHTS`` and ``SCM_CREDENTIALS``, so
+  ``AF_ALG`` and the TLS record types of kTLS do not work
+- ``MSG_DONTROUTE``
+- changing the owner of the socket, which routing rules can depend on
+
+The sockets that ``accept()`` returns do not have the seal, because whoever
+accepts a connection has to set it up.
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
+- ``F_SETPIPE_SZ``, ``F_SET_RW_HINT``, ``FS_IOC_WRITE_STREAM_SET``, and
+  ``F_ADD_SEALS`` for a memfd
+- taking a lease or a delegation
+
+The mode that the file was opened with still decides about the rest, so whoever
+may write to the file may also truncate it.
+
+The seal does not cover other ioctls that change the inode, such as
+``FS_IOC_ENABLE_VERITY``, which need ``F_OFD_SEAL_IOCTL``.
+
+F_OFD_SEAL_SEAL
+---------------
+
+No more seals can be added.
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
+unless the caller passed ``RESOLVE_BENEATH`` itself.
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
+``execveat()`` of a script fails with ``ENOENT``, because the interpreter could
+not open ``/dev/fd/N/script``.
+
+The seal does not cover:
+
+- absolute paths, the working directory, and other open files that the task has,
+  even of the same directory
+- ``open_by_handle_at()`` with any other file of the filesystem as the mount
+
+What no seal covers
+===================
+
+- the file offset and locks
+- system calls for special kinds of files, such as ``epoll_ctl()``,
+  ``timerfd_settime()``, ``bpf()``, ``pidfd_send_signal()`` and ``setns()``
+- what a netlink socket asks of the kernel

