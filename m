Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606970;
	b=urFu0oQYQZl+0yztdwvp0TqclS9gUaa6B2A+GnhdSt961bRn63eqQEWPl5DfHyggV/uv
	 39I7/RI5Lz3JPKcKMYTRLzruW7ay0Ehf8m9qVg7kx5g2rpvtHkr4GocYqZfKp7QKuE/x7
	 uPkp/xIxWwKKtyAjRvxW5SbpW39z2slYVQU/yiPot42ySnjdBwg0XCNvm5e47GF/YRq8v
	 OV6ncwUOorA9YKuJeVFMbzonmew4j/6UiNxOHdxLrkuoz/u334EKKqSlf0DgZtASa2cJc
	 /6pwTnrxXhzouatgIRfj6UakLRXCg35RWBRymHrNlr/v4PN7ZNKsnfPDLOwD/ZSqtGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606970;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=VwV8b4Or8Jf2nt8eIUSIIS44HZ/L4rxeUOODck8l2gw=;
	b=Rwx3I0/F05ZbxA+MyZLdnQP+EvEmXjs5UxQzhYzRbi0omUEbBvUkwa6+xuHMa2vxTDT9
	 +JJS+DWmHibxTRtXPNjlYs0bARI3H47PO/kTosZavhfmdN4JaSkyAIESz3Uumi9GgEMJh
	 9tWHEYBW5jgdYDBnWRnWlIC7y8qQ2LxUG9s19vF17LDsKAc9vaZAK32eGNh5zaVCkuZat
	 RG+0CbdgxmcU9VWPBD0GNsMyNhSHCju2PCbpF5x6xjiyUGkC2R5ou3CtaN+DdmeM1xyGC
	 tKhZlz9fodXqEFwqfXOLc3sSz3w+S9KmLS4LzbpSn0jVuuVXSQxvHVHt9t8MXgYnDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZiROkqg6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YaaB6nBD;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7632C606A6A6
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7632C606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZiROkqg6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YaaB6nBD
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id CE3BA13008E7
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:16:02 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:16:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606957;
	 x=1797610557; bh=VwV8b4Or8Jf2nt8eIUSIIS44HZ/L4rxeUOODck8l2gw=; b=
	ZiROkqg6P4sg5V8dhO8rXKObisTDU/IQb1nJzETlF65180FOUe1scWvXJfhWS5e8
	joDQV0dAhu1NXwlapjGK5R9C1GtomPQpMksEQYemu3BcYeVFHDkV275wD8e62iGq
	F6Js5Mtm2mJ2CHkECDP/LQy77yIyn63xuCNpmg48iDSSGwLojTv/wbCDt3nzFBNq
	ZR1j1hSSefYexR9SkUN9VfevS63/61rqXkQTVcM8Bm/Tla6NAHmtykQE1rPgRpeF
	YYZuZFBz1xxHq8oCkG2JsiE/DYiH6+Q6NGCSjUJTRSqTvsvEKrQBa7R4qNIS/MVL
	opL1bMCffknLkFdMo4RQKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606957; x=
	1797610557; bh=VwV8b4Or8Jf2nt8eIUSIIS44HZ/L4rxeUOODck8l2gw=; b=Y
	aaB6nBDChkVd6nkJShjuVyRppPd1y6MiKldx9fXkz1hBrpCSnn3CqLd3FZR3wM2F
	E/1lY1sefr/NckE/4ofTPrTbAo6wvHVjLG62Z/D40SwFbQs7S/zT1dRKwMcFdiOC
	Fi7IFz0c/F+JLalTsWS8Gr1OtSfmB9Av0JLDL6ts070JiwIFRa6Tb9aTpecJnrqX
	sDsvkrX7KZaE3XHrZnDOiMANm0VMsFnxV5BF5oPbIzjRXrMSjjSmWw/N7Mir02C8
	TYbEIJYdQ+PtukNfCZX5DiolzlJF0nB3tVEHgS95BKe1aAoRGAoaUDZjUN1bTPnJ
	5SpIcFpdMPvbEJYP2nz3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606957; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Y3qi/eBNTxUBm3eGD016p6Bmg77tvhMQTAhwfnyk/+ibz5y
	Kwv8DPdg6s/c/f27U/nEjD2fSYIV6vg7dU2k5U8f3/SgfBo6MsD2WwwO7chrLWRD
	cB0aE+zeXiiw3mn8m7Da2kXsVZ0xPsJwPVpNINqPZv1i4cYFEhS6QtINv35ywKEZ
	gyRB2gjZu3PGa1Q5Q4nfu2NpahE/A+xVxht/QVKtj+t6fiSyL13oR5Uauy8k5IcK
	Kj3AI8WMRtWJ9yV7YEpBJDjc4aQZBR5qJv1lc9IpT2WWBqC6k1YxPRdbLXwAfOt7
	bbkXzaVVoxNqR9wnqQi+IgbLuQxoc+CZ7ZbPzFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:A61q71wOdHsEPYVmMFTtI4QX0+PCqmyIwZLszGSPWbc=:iY2ycBrR5yi1mGOyAD0p7zEQAmeho+3QzwbVnLSe8/4=;
X-ME-Sender: <xms:LE4layk0zz5xZsv11Y3CiEdKVogf6gGDEsyaBeLFcmF9KwlgS40kXA>
    <xme:LE4la0rfcGZjb5VoQgRJoUJr_bi_S4iUbpaDTxDqr-tLIwuQQB92mAEAyI4wxD1OO
    zoDGmhO1vDbDDWXX1YB3ewXdP97XscOVBUdPUYhKTkrTZgqad5PgzHf>
X-ME-Proxy-Cause: dmFkZTFL3iuAul/QOWXZhVPhigBLo9gciZiw4Gz3eUdGRe8GhmXlfNGvOdb6Z0ZCzT4+Fs
    TweawMr2zkCsdhacSXrA4J2+mGR720tUmQQs0rQOOnGcgcwyNDJJJbsURkIbayyq4dVkds
    rI3spYHu7+sWn8xW7gGr57pBQggEePrRB92zuBA/WMm0C7tI3p9NEz/96a6OAfwWHmrlCi
    jVPTmL8eDUXw0PxEm3BVEYruz+BYy9i4PGvPR8IotwvjoDVvdxBtXyxLqDG6N+wFj5cnli
    ECwe3A4tMctLL7Ijy0T5HznUDLi6Jz8kR7AHxD2+Yq01i5vJ3J7C84A0RHuFENcaazZQe0
    a4mQ30vEd1O3iSeRuth+dUmzLD4EoSy1bEc9uQH8RyeqIiS64KgOD29OVJY5kKmpXXokgs
    zSyS7SQllHtH9Vo15P0jTXTRsSiyupiagxsF91ydKtaJ7wT5QiL2qTVjhn+og+peKszUAP
    KD11mBt19OYffUkLf/HBrJCrYzPMBqrSEkoOWTRAaPtRiFulsoI6quFSypz1o9FpB0mU7J
    QXWElyjXt7nW7Ut0NjNUJ1/nCt0Q/qTqZRGkRW8ITtkx/HayUsePrm4N9Oo6eSp93XI11E
    f7Q2D5p73ewzbZCvPvCOQHw1L0O8cJrCJ4BTgPAPqtIaWEY4H7p40rFDEUEA
X-ME-Proxy: <xmx:LE4la8huKRkFw9gFJq39-JR4hvWhe_QSYEu5YnL_j5NvGdb3d5HeBQ>
    <xmx:LE4la7hQGHLUSZ231gSSpbq7zAXUB-SmRH1uAAUXa-GlDv-TMsnFvg>
    <xmx:LE4la3RPfMWZwAmdI628pmG4dCfoJdwsBFeQBG1rfftzeZJCx7W__w>
    <xmx:LE4la3ShoNrPWvWuGQbAQGMbPKeexxNWBBjSlMajUjuoizogdmYsdw>
    <xmx:LU4la8ic3N38hzGefGf3gUxcfh_1X-0Io0rQ0imKGdxM2zRVRJrY1s0I>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 904AEB6006E; Fri, 18 Dec 2026 10:15:56 -0500 (EST)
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
Date: Fri, 18 Dec 2026 10:15:31 -0500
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
Message-Id: <20261218-b4-ofd-seals-v3-13-93593b025d9b@bacik.io>
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
Subject: [PATCH RFC v3 13/15] selftests: test the seals of open files
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Test adding and reading seals, and that F_OFD_SEAL_REOPEN,
F_OFD_SEAL_FLAGS, F_OFD_SEAL_META and F_OFD_SEAL_IOCTL prevent what they
should, but nothing else.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 tools/testing/selftests/Makefile              |   1 +
 tools/testing/selftests/ofd_seals/.gitignore  |   6 +
 tools/testing/selftests/ofd_seals/Makefile    |   7 +
 tools/testing/selftests/ofd_seals/config      |  13 +
 tools/testing/selftests/ofd_seals/flags.c     | 434 ++++++++++
 tools/testing/selftests/ofd_seals/ioctl.c     | 436 ++++++++++
 tools/testing/selftests/ofd_seals/meta.c      | 577 +++++++++++++
 .../selftests/ofd_seals/ofd_seals_test.h      | 392 +++++++++
 tools/testing/selftests/ofd_seals/reopen.c    | 629 ++++++++++++++
 tools/testing/selftests/ofd_seals/seals.c     | 806 ++++++++++++++++++
 10 files changed, 3301 insertions(+)
 create mode 100644 tools/testing/selftests/ofd_seals/.gitignore
 create mode 100644 tools/testing/selftests/ofd_seals/Makefile
 create mode 100644 tools/testing/selftests/ofd_seals/config
 create mode 100644 tools/testing/selftests/ofd_seals/flags.c
 create mode 100644 tools/testing/selftests/ofd_seals/ioctl.c
 create mode 100644 tools/testing/selftests/ofd_seals/meta.c
 create mode 100644 tools/testing/selftests/ofd_seals/ofd_seals_test.h
 create mode 100644 tools/testing/selftests/ofd_seals/reopen.c
 create mode 100644 tools/testing/selftests/ofd_seals/seals.c

diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
index f8fb771d3b0e8..fd0b36b0e28c4 100644
--- a/tools/testing/selftests/Makefile
+++ b/tools/testing/selftests/Makefile
@@ -102,6 +102,7 @@ TARGETS += net/rds
 TARGETS += net/tcp_ao
 TARGETS += nfsd
 TARGETS += nolibc
+TARGETS += ofd_seals
 TARGETS += pci_endpoint
 TARGETS += pcie_bwctrl
 TARGETS += perf_events
diff --git a/tools/testing/selftests/ofd_seals/.gitignore b/tools/testing/selftests/ofd_seals/.gitignore
new file mode 100644
index 0000000000000..69d1b13094b07
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/.gitignore
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+flags
+ioctl
+meta
+reopen
+seals
diff --git a/tools/testing/selftests/ofd_seals/Makefile b/tools/testing/selftests/ofd_seals/Makefile
new file mode 100644
index 0000000000000..3755a2431f271
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/Makefile
@@ -0,0 +1,7 @@
+# SPDX-License-Identifier: GPL-2.0
+CFLAGS += -Wall -O2 -g -pthread $(KHDR_INCLUDES)
+
+TEST_GEN_PROGS := $(patsubst %.c,%,$(wildcard *.c))
+LOCAL_HDRS += ofd_seals_test.h ../filesystems/wrappers.h
+
+include ../lib.mk
diff --git a/tools/testing/selftests/ofd_seals/config b/tools/testing/selftests/ofd_seals/config
new file mode 100644
index 0000000000000..95ac7ad95de5d
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/config
@@ -0,0 +1,13 @@
+CONFIG_AF_KCM=y
+CONFIG_DNOTIFY=y
+CONFIG_FHANDLE=y
+CONFIG_FILE_LOCKING=y
+CONFIG_IA32_EMULATION=y
+CONFIG_INET=y
+CONFIG_IO_URING=y
+CONFIG_IP_SCTP=y
+CONFIG_MEMFD_CREATE=y
+CONFIG_OVERLAY_FS=y
+CONFIG_TMPFS=y
+CONFIG_TMPFS_XATTR=y
+CONFIG_UNIX=y
diff --git a/tools/testing/selftests/ofd_seals/flags.c b/tools/testing/selftests/ofd_seals/flags.c
new file mode 100644
index 0000000000000..da33c6fe3f38f
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/flags.c
@@ -0,0 +1,434 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * F_OFD_SEAL_FLAGS: the file status flags, the owner and the signal of an
+ * open file stay as they are. O_NONBLOCK is the one flag that may still flip.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/uio.h>
+#include <sys/wait.h>
+#include <linux/sockios.h>
+
+#include "../kselftest_harness.h"
+#include "ofd_seals_test.h"
+
+#ifndef F_GETOWNER_UIDS
+#define F_GETOWNER_UIDS		17
+#endif
+#ifndef RWF_NOAPPEND
+#define RWF_NOAPPEND		0x00000020
+#endif
+
+/* Every call that the seal refuses. Returns how many were not refused. */
+static int refused(struct __test_metadata *_metadata, int fd)
+{
+	struct f_owner_ex ex = { .type = F_OWNER_PID, .pid = getpid() };
+	int fl = fcntl(fd, F_GETFL);
+	int pid = getpid();
+	int on = !(fl & O_ASYNC);
+	int bad = 0;
+
+#define REFUSED(call) do {						\
+	errno = 0;							\
+	if ((call) != -1 || errno != EPERM) {				\
+		TH_LOG("%s went through, errno %d", #call, errno);	\
+		bad++;							\
+	}								\
+} while (0)
+	REFUSED(fcntl(fd, F_SETFL, fl ^ O_ASYNC));
+	REFUSED(fcntl(fd, F_SETFL, fl ^ O_APPEND));
+	REFUSED(fcntl(fd, F_SETFL, fl ^ O_NOATIME));
+	REFUSED(fcntl(fd, F_SETFL, fl ^ O_DIRECT));
+	REFUSED(fcntl(fd, F_SETFL, (fl ^ O_ASYNC) ^ O_NONBLOCK));
+	REFUSED(fcntl(fd, F_SETOWN, pid));
+	REFUSED(fcntl(fd, F_SETOWN, 0));
+	REFUSED(fcntl(fd, F_SETOWN_EX, &ex));
+	REFUSED(fcntl(fd, F_SETSIG, SIGUSR1));
+	REFUSED(fcntl(fd, F_SETSIG, 0));
+	REFUSED(ioctl(fd, FIOASYNC, &on));
+#undef REFUSED
+	return bad;
+}
+
+FIXTURE(flags)
+{
+	int fd;
+	int peer;
+};
+
+FIXTURE_SETUP(flags)
+{
+	int sv[2];
+
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM, 0, sv));
+	self->fd = sv[0];
+	self->peer = sv[1];
+}
+
+FIXTURE_TEARDOWN(flags)
+{
+	close(self->fd);
+	close(self->peer);
+}
+
+TEST_F(flags, all_of_it_works_without_the_seal)
+{
+	struct f_owner_ex ex = { .type = F_OWNER_PID, .pid = getpid() };
+	int fl = fcntl(self->fd, F_GETFL);
+	int pid = getpid();
+	int on = 1, off = 0;
+
+	ASSERT_LE(0, fl);
+	EXPECT_EQ(0, fcntl(self->fd, F_SETFL, fl | O_ASYNC));
+	EXPECT_EQ(0, fcntl(self->fd, F_SETFL, fl));
+	EXPECT_EQ(0, fcntl(self->fd, F_SETOWN, pid));
+	EXPECT_EQ(0, fcntl(self->fd, F_SETOWN_EX, &ex));
+	EXPECT_EQ(0, fcntl(self->fd, F_SETSIG, SIGUSR1));
+	EXPECT_EQ(0, fcntl(self->fd, F_SETSIG, 0));
+	EXPECT_EQ(0, ioctl(self->fd, FIOASYNC, &on));
+	EXPECT_EQ(0, ioctl(self->fd, FIOASYNC, &off));
+	EXPECT_EQ(0, ioctl(self->fd, FIOSETOWN, &pid));
+	EXPECT_EQ(0, ioctl(self->fd, SIOCSPGRP, &pid));
+}
+
+TEST_F(flags, refuses_the_flags_the_owner_and_the_signal)
+{
+	int pid = getpid();
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN, seals_of(self->fd));
+	EXPECT_EQ(0, refused(_metadata, self->fd));
+
+	/* A socket has two more ways to set the owner of its file. */
+	EXPECT_EQ(-1, ioctl(self->fd, FIOSETOWN, &pid));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(self->fd, SIOCSPGRP, &pid));
+	EXPECT_EQ(EPERM, errno);
+}
+
+TEST_F(flags, keeps_what_was_set_before)
+{
+	int fl = fcntl(self->fd, F_GETFL);
+	int pid = getpid();
+
+	ASSERT_EQ(0, fcntl(self->fd, F_SETFL, fl | O_ASYNC));
+	ASSERT_EQ(0, fcntl(self->fd, F_SETOWN, pid));
+	ASSERT_EQ(0, fcntl(self->fd, F_SETSIG, SIGUSR1));
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_FLAGS));
+
+	EXPECT_EQ(O_ASYNC, fcntl(self->fd, F_GETFL) & O_ASYNC);
+	EXPECT_EQ(pid, fcntl(self->fd, F_GETOWN));
+	EXPECT_EQ(SIGUSR1, fcntl(self->fd, F_GETSIG));
+	/* Turning O_ASYNC off is a change like turning it on. */
+	EXPECT_EQ(0, refused(_metadata, self->fd));
+	EXPECT_EQ(O_ASYNC, fcntl(self->fd, F_GETFL) & O_ASYNC);
+
+	/* What F_GETFL gave, written back with O_NONBLOCK flipped. */
+	fl = fcntl(self->fd, F_GETFL);
+	EXPECT_EQ(0, fcntl(self->fd, F_SETFL, fl | O_NONBLOCK));
+	EXPECT_EQ(O_NONBLOCK | O_ASYNC,
+		  fcntl(self->fd, F_GETFL) & (O_NONBLOCK | O_ASYNC));
+}
+
+TEST_F(flags, leaves_nonblock_the_reads_and_the_descriptor)
+{
+	struct f_owner_ex ex;
+	uid_t uids[2];
+	int fl, on = 1, off = 0, pid, fd2;
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_FLAGS));
+
+	fl = fcntl(self->fd, F_GETFL);
+	ASSERT_LE(0, fl);
+	EXPECT_EQ(0, fcntl(self->fd, F_SETFL, fl));
+	EXPECT_EQ(0, fcntl(self->fd, F_SETFL, fl | O_NONBLOCK));
+	EXPECT_EQ(O_NONBLOCK, fcntl(self->fd, F_GETFL) & O_NONBLOCK);
+	EXPECT_EQ(0, fcntl(self->fd, F_SETFL, fl & ~O_NONBLOCK));
+	EXPECT_EQ(0, fcntl(self->fd, F_GETFL) & O_NONBLOCK);
+	EXPECT_EQ(0, ioctl(self->fd, FIONBIO, &on));
+	EXPECT_EQ(O_NONBLOCK, fcntl(self->fd, F_GETFL) & O_NONBLOCK);
+	EXPECT_EQ(0, ioctl(self->fd, FIONBIO, &off));
+	/* FIOASYNC that changes nothing is no change. */
+	EXPECT_EQ(0, ioctl(self->fd, FIOASYNC, &off));
+
+	EXPECT_EQ(0, fcntl(self->fd, F_GETOWN));
+	EXPECT_EQ(0, fcntl(self->fd, F_GETOWN_EX, &ex));
+	EXPECT_EQ(0, fcntl(self->fd, F_GETSIG));
+	/* Only a kernel with CONFIG_CHECKPOINT_RESTORE has this one. */
+	if (fcntl(self->fd, F_GETOWNER_UIDS, uids))
+		EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, ioctl(self->fd, FIOGETOWN, &pid));
+	EXPECT_EQ(0, ioctl(self->fd, SIOCGPGRP, &pid));
+
+	fd2 = fcntl(self->fd, F_DUPFD, 0);
+	ASSERT_LE(0, fd2);
+	close(fd2);
+	fd2 = fcntl(self->fd, F_DUPFD_CLOEXEC, 0);
+	ASSERT_LE(0, fd2);
+	EXPECT_EQ(FD_CLOEXEC, fcntl(fd2, F_GETFD));
+	EXPECT_EQ(0, fcntl(fd2, F_SETFD, 0));
+	EXPECT_EQ(0, fcntl(fd2, F_GETFD));
+	close(fd2);
+
+	/* The file is still a socket that works. */
+	EXPECT_EQ(1, write(self->fd, "x", 1));
+	EXPECT_EQ(1, read(self->peer, &on, 1));
+}
+
+TEST_F(flags, binds_every_holder)
+{
+	int dupfd, got, via[2], status;
+	pid_t child;
+
+	dupfd = dup(self->fd);
+	ASSERT_LE(0, dupfd);
+	/* Sealed through one descriptor, bound through all of them. */
+	ASSERT_EQ(0, seal(dupfd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(0, refused(_metadata, self->fd));
+	EXPECT_EQ(0, refused(_metadata, dupfd));
+	close(dupfd);
+
+	child = fork();
+	ASSERT_LE(0, child);
+	if (!child)
+		_exit(refused(_metadata, self->fd) ? 1 : 0);
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	EXPECT_TRUE(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM, 0, via));
+	ASSERT_EQ(0, send_fd(via[0], self->fd));
+	got = recv_fd(via[1]);
+	ASSERT_LE(0, got);
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN, seals_of(got));
+	EXPECT_EQ(0, refused(_metadata, got));
+	close(got);
+	close(via[0]);
+	close(via[1]);
+}
+
+/*
+ * Taking a lease, a delegation or a dnotify watch turns O_ASYNC on or makes
+ * the caller the owner of a file that has none, so the seal refuses it. Giving
+ * one up is let through: whoever breaks a lease waits for that.
+ */
+FIXTURE(taking)
+{
+	char dir[32];
+	char path[64];
+	int fd;
+};
+
+FIXTURE_SETUP(taking)
+{
+	int fd;
+
+	self->fd = -1;
+	strcpy(self->dir, "/tmp/ofd_flags.XXXXXX");
+	ASSERT_NE(NULL, mkdtemp(self->dir));
+	snprintf(self->path, sizeof(self->path), "%s/file", self->dir);
+	fd = open(self->path, O_CREAT | O_WRONLY | O_CLOEXEC, 0600);
+	if (fd < 0)
+		rmdir(self->dir);
+	ASSERT_LE(0, fd);
+	close(fd);
+}
+
+FIXTURE_TEARDOWN(taking)
+{
+	/* Closing gives up what the test left, before the unlink breaks it. */
+	if (self->fd >= 0)
+		close(self->fd);
+	unlink(self->path);
+	rmdir(self->dir);
+}
+
+TEST_F(taking, a_lease)
+{
+	int fd;
+
+	/* A read lease wants the file open by nobody for writing. */
+	fd = open(self->path, O_RDONLY | O_CLOEXEC);
+	ASSERT_LE(0, fd);
+	self->fd = fd;
+	if (fcntl(fd, F_SETLEASE, F_RDLCK))
+		SKIP(return, "no lease to be had here: %s", strerror(errno));
+	/* The lease made this task the owner. */
+	EXPECT_EQ(getpid(), fcntl(fd, F_GETOWN));
+	/* The sealed file is another one, without both, and stays so. */
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(-1, fcntl(fd, F_SETLEASE, F_RDLCK));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(F_UNLCK, fcntl(fd, F_GETLEASE));
+	EXPECT_EQ(0, fcntl(fd, F_GETOWN));
+}
+
+TEST_F(taking, a_delegation)
+{
+	struct test_delegation deleg = { .d_type = F_RDLCK };
+	int fd;
+
+	fd = open(self->path, O_RDONLY | O_CLOEXEC);
+	ASSERT_LE(0, fd);
+	self->fd = fd;
+	if (fcntl(fd, F_SETDELEG, &deleg))
+		SKIP(return, "no delegation to be had here: %s",
+		     strerror(errno));
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(-1, fcntl(fd, F_SETDELEG, &deleg));
+	EXPECT_EQ(EPERM, errno);
+}
+
+TEST_F(taking, a_watch)
+{
+	int dfd;
+
+	dfd = open(self->dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_LE(0, dfd);
+	self->fd = dfd;
+	if (fcntl(dfd, F_NOTIFY, DN_CREATE | DN_MULTISHOT))
+		SKIP(return, "no dnotify in this kernel: %s", strerror(errno));
+	ASSERT_EQ(0, seal(dfd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(-1, fcntl(dfd, F_NOTIFY, DN_CREATE));
+	EXPECT_EQ(EPERM, errno);
+}
+
+TEST(a_pipe_and_a_regular_file)
+{
+	int p[2], fd, fl;
+
+	/* The write end gets O_ASYNC and this task as its owner below. */
+	signal(SIGIO, SIG_IGN);
+	ASSERT_EQ(0, pipe(p));
+	ASSERT_EQ(0, seal(p[0], F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(0, refused(_metadata, p[0]));
+	fl = fcntl(p[0], F_GETFL);
+	EXPECT_EQ(0, fcntl(p[0], F_SETFL, fl | O_NONBLOCK));
+	/* The other end is another open file. */
+	fl = fcntl(p[1], F_GETFL);
+	EXPECT_EQ(0, fcntl(p[1], F_SETFL, fl | O_ASYNC));
+	EXPECT_EQ(0, fcntl(p[1], F_SETOWN, getpid()));
+	close(p[0]);
+	close(p[1]);
+
+	/* A memfd is a regular file that needs no directory to live in. */
+	fd = memfd_create("ofd_seals_flags", 0);
+	if (fd < 0)
+		SKIP(return, "no memfd_create(): %s", strerror(errno));
+	fl = fcntl(fd, F_GETFL);
+	EXPECT_EQ(0, fcntl(fd, F_SETFL, fl | O_APPEND));
+	EXPECT_EQ(0, fcntl(fd, F_SETFL, fl));
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(-1, fcntl(fd, F_SETFL, fl | O_APPEND));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, fcntl(fd, F_GETFL) & O_APPEND);
+	EXPECT_EQ(0, fcntl(fd, F_SETFL, fl | O_NONBLOCK));
+	/*
+	 * A regular file has no ->fasync, so F_SETFL ignores O_ASYNC on it
+	 * with the seal as without, and sets nothing.
+	 */
+	EXPECT_EQ(0, fcntl(fd, F_SETFL, fl | O_ASYNC));
+	EXPECT_EQ(0, fcntl(fd, F_GETFL) & O_ASYNC);
+	/* FIOASYNC says what it always said of such a file. */
+	fl = 1;
+	EXPECT_EQ(-1, ioctl(fd, FIOASYNC, &fl));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(1, write(fd, "x", 1));
+	close(fd);
+}
+
+/* RWF_NOAPPEND turns O_APPEND off for a single write. */
+TEST(a_write_that_does_not_append)
+{
+	struct iovec iov = { .iov_base = "new", .iov_len = 3 };
+	char buf[8] = {};
+	int fd;
+
+	fd = memfd_create("ofd_seals_append", 0);
+	if (fd < 0)
+		SKIP(return, "no memfd_create(): %s", strerror(errno));
+	ASSERT_EQ(0, fcntl(fd, F_SETFL, O_APPEND));
+	ASSERT_EQ(3, write(fd, "old", 3));
+	ASSERT_EQ(3, pwritev2(fd, &iov, 1, 0, RWF_NOAPPEND));
+	EXPECT_EQ(3, pread(fd, buf, sizeof(buf), 0));
+	EXPECT_EQ(0, memcmp(buf, "new", 3));
+
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(-1, pwritev2(fd, &iov, 1, 0, RWF_NOAPPEND));
+	EXPECT_EQ(EPERM, errno);
+	/* Without it, the write goes to the end, whatever offset it names. */
+	EXPECT_EQ(3, pwritev2(fd, &iov, 1, 0, 0));
+	EXPECT_EQ(6, pread(fd, buf, sizeof(buf), 0));
+	close(fd);
+}
+
+#ifdef __x86_64__
+/*
+ * The 32-bit entry points, fcntl, fcntl64 and ioctl of i386, from a 64-bit
+ * task. Without CONFIG_IA32_EMULATION the instruction faults, so this runs in
+ * a child and skips when the child dies of it.
+ */
+TEST_F(flags, the_32_bit_entry_points)
+{
+	int fl = fcntl(self->fd, F_GETFL);
+	int status;
+	pid_t child;
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_FLAGS));
+	child = fork();
+	ASSERT_LE(0, child);
+	if (!child) {
+		int fd = self->fd, pid = getpid();
+		/* The i386 entry takes 32-bit pointers: below 4 GiB. */
+		int *arg = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
+				MAP_PRIVATE | MAP_ANONYMOUS | MAP_32BIT, -1, 0);
+
+		no_core_dump();
+		if (arg == MAP_FAILED)
+			_exit(20);
+		if (int80(I386_NR_fcntl, fd, F_SETOWN, pid) != -EPERM)
+			_exit(1);
+		if (int80(I386_NR_fcntl64, fd, F_SETOWN, pid) != -EPERM)
+			_exit(2);
+		if (int80(I386_NR_fcntl64, fd, F_SETSIG, SIGUSR1) != -EPERM)
+			_exit(3);
+		if (int80(I386_NR_fcntl64, fd, F_SETFL, fl | O_ASYNC) != -EPERM)
+			_exit(4);
+		if (int80(I386_NR_fcntl64, fd, F_SETFL, fl | O_NONBLOCK) != 0)
+			_exit(5);
+		if (int80(I386_NR_fcntl, fd, F_GETFL, 0) != (fl | O_NONBLOCK))
+			_exit(6);
+		/* The ioctls that do the same, by the compat entry. */
+		*arg = 1;
+		if (int80(I386_NR_ioctl, fd, FIOASYNC, (long)arg) != -EPERM)
+			_exit(7);
+		*arg = pid;
+		if (int80(I386_NR_ioctl, fd, FIOSETOWN, (long)arg) != -EPERM)
+			_exit(8);
+		if (int80(I386_NR_ioctl, fd, SIOCSPGRP, (long)arg) != -EPERM)
+			_exit(9);
+		*arg = 1;
+		if (int80(I386_NR_ioctl, fd, FIONBIO, (long)arg) != 0)
+			_exit(10);
+		_exit(0);
+	}
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	if (WIFSIGNALED(status))
+		SKIP(return, "no 32-bit system calls here (signal %d)",
+		     WTERMSIG(status));
+	EXPECT_EQ(0, WEXITSTATUS(status));
+}
+#endif
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/ofd_seals/ioctl.c b/tools/testing/selftests/ofd_seals/ioctl.c
new file mode 100644
index 0000000000000..c807310a3ade0
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/ioctl.c
@@ -0,0 +1,436 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * F_OFD_SEAL_IOCTL: ioctl() on a sealed open file does a few things that every
+ * file has, and nothing that belongs to the driver behind it. The same goes
+ * for io_uring's IORING_OP_URING_CMD on anything but a socket.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <termios.h>
+#include <unistd.h>
+#include <net/if.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/mount.h>
+#include <sys/socket.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <sys/uio.h>
+#include <sys/wait.h>
+#include <linux/fiemap.h>
+#include <linux/fs.h>
+#include <linux/sockios.h>
+
+#include "../kselftest_harness.h"
+#include "ofd_seals_test.h"
+
+/* A command that nothing implements. */
+#define IOCTL_NOBODY	_IO('!', 0xfe)
+
+static int seal_ioctl(int fd)
+{
+	return seal(fd, F_OFD_SEAL_IOCTL);
+}
+
+FIXTURE(regular)
+{
+	char path[64];
+	int fd;
+};
+
+FIXTURE_SETUP(regular)
+{
+	strcpy(self->path, "/tmp/ofd_seals_ioctl.XXXXXX");
+	self->fd = mkstemp(self->path);
+	ASSERT_LE(0, self->fd);
+	ASSERT_EQ(5, write(self->fd, "hello", 5));
+	ASSERT_EQ(0, lseek(self->fd, 0, SEEK_SET));
+}
+
+FIXTURE_TEARDOWN(regular)
+{
+	close(self->fd);
+	unlink(self->path);
+}
+
+/* Everything on the list goes on as before. */
+TEST_F(regular, allowed)
+{
+	struct fiemap fm = { .fm_length = ~0ULL };
+	long long qsize;
+	int n, one = 1, zero = 0;
+
+	ASSERT_EQ(0, seal_ioctl(self->fd));
+	EXPECT_EQ(F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN, seals_of(self->fd));
+
+	EXPECT_EQ(0, ioctl(self->fd, FIOCLEX));
+	EXPECT_EQ(FD_CLOEXEC, fcntl(self->fd, F_GETFD));
+	EXPECT_EQ(0, ioctl(self->fd, FIONCLEX));
+	EXPECT_EQ(0, fcntl(self->fd, F_GETFD));
+
+	EXPECT_EQ(0, ioctl(self->fd, FIONBIO, &one));
+	EXPECT_NE(0, fcntl(self->fd, F_GETFL) & O_NONBLOCK);
+	EXPECT_EQ(0, ioctl(self->fd, FIONBIO, &zero));
+	EXPECT_EQ(0, fcntl(self->fd, F_GETFL) & O_NONBLOCK);
+
+	n = -1;
+	EXPECT_EQ(0, ioctl(self->fd, FIONREAD, &n));
+	EXPECT_EQ(5, n);
+	qsize = -1;
+	EXPECT_EQ(0, ioctl(self->fd, FIOQSIZE, &qsize));
+	n = -1;
+	EXPECT_EQ(0, ioctl(self->fd, FIGETBSZ, &n));
+	EXPECT_LT(0, n);
+	/* Not every filesystem maps extents. The seal must not be the reason. */
+	if (ioctl(self->fd, FS_IOC_FIEMAP, &fm))
+		EXPECT_NE(EPERM, errno);
+}
+
+/*
+ * What isatty() and a read of the window size send goes to a terminal only.
+ * On any other file the numbers may be a command of the driver's own, so the
+ * driver is not asked, and the answer is the ENOTTY that a file that is no
+ * terminal should have given anyway. isatty() says no as it did before.
+ */
+TEST_F(regular, terminal_queries_are_for_terminals)
+{
+	struct termios tio;
+	struct winsize ws;
+
+	EXPECT_EQ(-1, ioctl(self->fd, TCGETS, &tio));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(-1, ioctl(self->fd, TIOCGWINSZ, &ws));
+	EXPECT_EQ(ENOTTY, errno);
+
+	ASSERT_EQ(0, seal_ioctl(self->fd));
+	EXPECT_EQ(-1, ioctl(self->fd, TCGETS, &tio));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(-1, ioctl(self->fd, TIOCGWINSZ, &ws));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(0, isatty(self->fd));
+	EXPECT_EQ(ENOTTY, errno);
+}
+
+/* Whatever is not on the list is refused, known to the kernel or not. */
+TEST_F(regular, refused)
+{
+#ifdef FS_IOC_GETFSUUID
+	struct fsuuid2 uuid;
+#endif
+	int flags = 0, one = 1;
+	int before;
+
+	/* How the commands fare without the seal depends on the filesystem. */
+	before = ioctl(self->fd, FS_IOC_GETFLAGS, &flags) ? errno : 0;
+	EXPECT_NE(EPERM, before);
+	EXPECT_EQ(-1, ioctl(self->fd, IOCTL_NOBODY));
+	EXPECT_EQ(ENOTTY, errno);
+
+	ASSERT_EQ(0, seal_ioctl(self->fd));
+
+	EXPECT_EQ(-1, ioctl(self->fd, FS_IOC_GETFLAGS, &flags));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(self->fd, FS_IOC_SETFLAGS, &flags));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(self->fd, FICLONE, self->fd));
+	EXPECT_EQ(EPERM, errno);
+#ifdef FS_IOC_GETFSUUID
+	EXPECT_EQ(-1, ioctl(self->fd, FS_IOC_GETFSUUID, &uuid));
+	EXPECT_EQ(EPERM, errno);
+#endif
+	EXPECT_EQ(-1, ioctl(self->fd, IOCTL_NOBODY));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(self->fd, FIOASYNC, &one));
+	EXPECT_EQ(EPERM, errno);
+}
+
+/* The seal is on the open file: every descriptor for it is bound alike. */
+TEST_F(regular, every_holder)
+{
+	int copy, status;
+	pid_t pid;
+
+	ASSERT_EQ(0, seal_ioctl(self->fd));
+
+	copy = dup(self->fd);
+	ASSERT_LE(0, copy);
+	EXPECT_EQ(-1, ioctl(copy, IOCTL_NOBODY));
+	EXPECT_EQ(EPERM, errno);
+	close(copy);
+
+	copy = pass_fd(self->fd);
+	ASSERT_LE(0, copy);
+	EXPECT_EQ(-1, ioctl(copy, IOCTL_NOBODY));
+	EXPECT_EQ(EPERM, errno);
+	close(copy);
+
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid)
+		_exit(ioctl(self->fd, IOCTL_NOBODY) == -1 && errno == EPERM ? 0 : 1);
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	EXPECT_TRUE(WIFEXITED(status) && !WEXITSTATUS(status));
+}
+
+/* Another open of the same file is another open file, with no seal. */
+TEST_F(regular, other_open_file)
+{
+	int other;
+
+	ASSERT_EQ(0, seal_ioctl(self->fd));
+	other = open(self->path, O_RDONLY);
+	ASSERT_LE(0, other);
+	EXPECT_EQ(0, seals_of(other));
+	EXPECT_EQ(-1, ioctl(other, IOCTL_NOBODY));
+	EXPECT_EQ(ENOTTY, errno);
+	close(other);
+}
+
+/* FIONREAD on a pipe is answered by the pipe, and still is. */
+TEST(pipe_fionread)
+{
+	struct termios tio;
+	struct winsize ws;
+	int p[2], n = -1;
+
+	ASSERT_EQ(0, pipe(p));
+	ASSERT_EQ(3, write(p[1], "abc", 3));
+	ASSERT_EQ(0, seal_ioctl(p[0]));
+	EXPECT_EQ(0, ioctl(p[0], FIONREAD, &n));
+	EXPECT_EQ(3, n);
+	EXPECT_EQ(-1, ioctl(p[0], IOCTL_NOBODY));
+	EXPECT_EQ(EPERM, errno);
+	/* A pipe is no terminal, and says so. */
+	EXPECT_EQ(-1, ioctl(p[0], TCGETS, &tio));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(-1, ioctl(p[0], TIOCGWINSZ, &ws));
+	EXPECT_EQ(ENOTTY, errno);
+	/* The other end is another open file. */
+	EXPECT_EQ(-1, ioctl(p[1], IOCTL_NOBODY));
+	EXPECT_NE(EPERM, errno);
+	close(p[0]);
+	close(p[1]);
+}
+
+/*
+ * A socket's ioctls about the network are refused, its FIONREAD is not.
+ * FIOASYNC is refused: O_ASYNC is set with fcntl(F_SETFL), where
+ * F_OFD_SEAL_FLAGS decides.
+ */
+TEST(unix_socket)
+{
+	struct ifconf ifc = { .ifc_len = 0 };
+	int sv[2], n = -1, one = 1, zero = 0;
+
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM, 0, sv));
+	ASSERT_EQ(2, write(sv[1], "ab", 2));
+	EXPECT_EQ(0, ioctl(sv[0], SIOCGIFCONF, &ifc));
+	EXPECT_EQ(0, ioctl(sv[0], FIOASYNC, &one));
+	EXPECT_NE(0, fcntl(sv[0], F_GETFL) & O_ASYNC);
+	EXPECT_EQ(0, ioctl(sv[0], FIOASYNC, &zero));
+
+	ASSERT_EQ(0, seal_ioctl(sv[0]));
+	EXPECT_EQ(0, ioctl(sv[0], FIONREAD, &n));
+	EXPECT_EQ(2, n);
+	EXPECT_EQ(-1, ioctl(sv[0], SIOCGIFCONF, &ifc));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(sv[0], SIOCGSTAMP, &ifc));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(sv[0], FIOASYNC, &one));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, fcntl(sv[0], F_GETFL) & O_ASYNC);
+	EXPECT_EQ(0, fcntl(sv[0], F_SETFL, O_ASYNC));
+	EXPECT_NE(0, fcntl(sv[0], F_GETFL) & O_ASYNC);
+	close(sv[0]);
+	close(sv[1]);
+}
+
+/*
+ * A character device that is no terminal gets none of the queries that go on
+ * to a driver: FIONREAD, TCGETS and TIOCGWINSZ are its driver's to give a
+ * meaning to. The two questions of a terminal are answered with ENOTTY,
+ * FIONREAD is refused like any other command. What the kernel answers by
+ * itself for every file goes on.
+ */
+TEST(a_device_that_is_no_terminal)
+{
+	struct termios tio;
+	struct winsize ws;
+	int null, n = -1, one = 1;
+
+	null = open("/dev/null", O_RDWR | O_CLOEXEC);
+	ASSERT_LE(0, null);
+	EXPECT_EQ(-1, ioctl(null, FIONREAD, &n));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(-1, ioctl(null, TCGETS, &tio));
+	EXPECT_EQ(ENOTTY, errno);
+
+	ASSERT_EQ(0, seal_ioctl(null));
+	EXPECT_EQ(-1, ioctl(null, FIONREAD, &n));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(null, TCGETS, &tio));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(-1, ioctl(null, TIOCGWINSZ, &ws));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(0, isatty(null));
+	EXPECT_EQ(0, ioctl(null, FIONBIO, &one));
+	EXPECT_EQ(0, ioctl(null, FIOCLEX));
+	EXPECT_EQ(1, write(null, "x", 1));
+	close(null);
+}
+
+/*
+ * A terminal: a program can still tell that it is one and how large the
+ * window is, and cannot change its settings, its size or its process group.
+ */
+TEST(terminal)
+{
+	struct termios tio;
+	struct winsize ws = { .ws_row = 30, .ws_col = 100 };
+	int master, slave, n = -1;
+	pid_t pgrp;
+
+	master = posix_openpt(O_RDWR | O_NOCTTY);
+	if (master < 0)
+		SKIP(return, "no /dev/ptmx: %s", strerror(errno));
+	if (grantpt(master) || unlockpt(master))
+		SKIP(return, "no pty: %s", strerror(errno));
+	slave = open(ptsname(master), O_RDWR | O_NOCTTY);
+	if (slave < 0)
+		SKIP(return, "cannot open %s: %s", ptsname(master),
+		     strerror(errno));
+
+	ASSERT_EQ(0, ioctl(slave, TIOCSWINSZ, &ws));
+	ASSERT_EQ(0, tcgetattr(slave, &tio));
+	ASSERT_EQ(0, tcsetattr(slave, TCSANOW, &tio));
+
+	ASSERT_EQ(0, seal_ioctl(slave));
+
+	EXPECT_EQ(1, isatty(slave));
+	EXPECT_EQ(0, tcgetattr(slave, &tio));
+	EXPECT_EQ(0, ioctl(slave, TCGETS, &tio));
+	memset(&ws, 0, sizeof(ws));
+	EXPECT_EQ(0, ioctl(slave, TIOCGWINSZ, &ws));
+	EXPECT_EQ(100, ws.ws_col);
+	EXPECT_EQ(0, ioctl(slave, FIONREAD, &n));
+	EXPECT_EQ(0, n);
+
+	EXPECT_EQ(-1, tcsetattr(slave, TCSANOW, &tio));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(slave, TIOCSWINSZ, &ws));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(slave, TIOCGPGRP, &pgrp));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(slave, TIOCSCTTY, 0));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, ioctl(slave, TIOCSTI, "x"));
+	EXPECT_EQ(EPERM, errno);
+
+	/* The other side of the pty is another open file. */
+	ws.ws_col = 80;
+	EXPECT_EQ(0, ioctl(master, TIOCSWINSZ, &ws));
+	EXPECT_EQ(0, ioctl(slave, TIOCGWINSZ, &ws));
+	EXPECT_EQ(80, ws.ws_col);
+
+	close(slave);
+	close(master);
+}
+
+#ifdef __x86_64__
+/* ioctl() by the 32-bit entry of a 64-bit kernel, which has its own switch. */
+static long ioctl32(int fd, unsigned long cmd, unsigned long arg)
+{
+	return int80(I386_NR_ioctl, fd, cmd, arg);
+}
+
+TEST_F(regular, compat)
+{
+	int *flags, works = int80_works();
+
+	/* Without IA32 emulation, int $0x80 is a fault and not an error. */
+	if (!works)
+		SKIP(return, "no 32-bit system calls on this kernel");
+	ASSERT_EQ(1, works);
+	EXPECT_EQ(0, ioctl32(self->fd, FIONCLEX, 0));
+
+	flags = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
+		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_32BIT, -1, 0);
+	ASSERT_NE(MAP_FAILED, flags);
+
+	EXPECT_NE(-EPERM, ioctl32(self->fd, FS_IOC32_GETFLAGS,
+				  (unsigned long)flags));
+	EXPECT_EQ(-ENOTTY, ioctl32(self->fd, IOCTL_NOBODY, 0));
+
+	ASSERT_EQ(0, seal_ioctl(self->fd));
+
+	EXPECT_EQ(-EPERM, ioctl32(self->fd, FS_IOC32_GETFLAGS,
+				  (unsigned long)flags));
+	EXPECT_EQ(-EPERM, ioctl32(self->fd, FICLONE, self->fd));
+	EXPECT_EQ(-EPERM, ioctl32(self->fd, IOCTL_NOBODY, 0));
+	EXPECT_EQ(0, ioctl32(self->fd, FIOCLEX, 0));
+	EXPECT_EQ(FD_CLOEXEC, fcntl(self->fd, F_GETFD));
+	*flags = -1;
+	EXPECT_EQ(0, ioctl32(self->fd, FIONREAD, (unsigned long)flags));
+	EXPECT_EQ(5, *flags);
+	munmap(flags, 4096);
+}
+#endif
+
+/* Run IORING_OP_URING_CMD with @cmd_op on @fd, and return its result. */
+static int ring_uring_cmd(struct ring *r, int fd, unsigned int cmd_op)
+{
+	struct io_uring_sqe *sqe = ring_sqe(r);
+	int res = 0, err;
+
+	sqe->opcode = IORING_OP_URING_CMD;
+	sqe->fd = fd;
+	sqe->cmd_op = cmd_op;
+	err = ring_run(r, &res);
+	return err ? err : res;
+}
+
+/*
+ * /dev/null answers every uring_cmd with 0, which makes it the one file whose
+ * command interface can be called without any hardware. A socket's commands
+ * are not the IOCTL seal's to refuse.
+ */
+TEST(uring_cmd)
+{
+	struct ring r;
+	int null, sock, err;
+
+	err = ring_init(&r);
+	if (err)
+		SKIP(return, "no io_uring: %s", strerror(-err));
+	null = open("/dev/null", O_RDWR);
+	ASSERT_LE(0, null);
+
+	err = ring_uring_cmd(&r, null, 0);
+	if (err == -EINVAL || err == -EOPNOTSUPP)
+		SKIP(return, "no uring_cmd on /dev/null: %s", strerror(-err));
+	ASSERT_EQ(0, err);
+	ASSERT_EQ(0, seal_ioctl(null));
+	EXPECT_EQ(-EPERM, ring_uring_cmd(&r, null, 0));
+	close(null);
+
+	/* Not every kind of socket has commands, UDP has. */
+	sock = socket(AF_INET, SOCK_DGRAM, 0);
+	if (sock >= 0 &&
+	    ring_uring_cmd(&r, sock, SOCKET_URING_OP_SIOCINQ) >= 0) {
+		ASSERT_EQ(0, seal_ioctl(sock));
+		EXPECT_LE(0, ring_uring_cmd(&r, sock, SOCKET_URING_OP_SIOCINQ));
+	} else {
+		TH_LOG("no uring_cmd on a UDP socket, not tried");
+	}
+	if (sock >= 0)
+		close(sock);
+	ring_exit(&r);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/ofd_seals/meta.c b/tools/testing/selftests/ofd_seals/meta.c
new file mode 100644
index 0000000000000..fd4e0bc7cbb86
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/meta.c
@@ -0,0 +1,577 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * F_OFD_SEAL_META: the inode behind a sealed open file is not changed through
+ * it. See Documentation/userspace-api/ofd-seals.rst.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/file.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/mount.h>
+#include <sys/socket.h>
+#include <sys/stat.h>
+#include <sys/statfs.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <sys/xattr.h>
+#include <linux/fs.h>
+
+#include "../kselftest_harness.h"
+#include "ofd_seals_test.h"
+
+#ifndef F_SEAL_SHRINK
+#define F_SEAL_SHRINK		0x0002
+#define F_SEAL_GROW		0x0004
+#endif
+#ifndef F_GET_RW_HINT
+#define F_GET_RW_HINT		(1024 + 11)
+#define F_SET_RW_HINT		(1024 + 12)
+#endif
+#ifndef RWH_WRITE_LIFE_SHORT
+#define RWH_WRITE_LIFE_SHORT	2
+#endif
+#ifndef __NR_fchmodat2
+#define __NR_fchmodat2		452
+#endif
+#ifndef __NR_setxattrat
+#define __NR_setxattrat		463
+#define __NR_removexattrat	466
+#endif
+#ifndef __NR_file_getattr
+#define __NR_file_getattr	468
+#define __NR_file_setattr	469
+#endif
+
+/* struct file_attr and struct xattr_args, for headers that lack them. */
+struct ofd_file_attr {
+	uint64_t fa_xflags;
+	uint32_t fa_extsize;
+	uint32_t fa_nextents;
+	uint32_t fa_projid;
+	uint32_t fa_cowextsize;
+};
+
+struct ofd_xattr_args {
+	uint64_t value;
+	uint32_t size;
+	uint32_t flags;
+};
+
+FIXTURE(meta)
+{
+	char dir[64];
+	char path[96];
+	int fd;
+};
+
+FIXTURE_SETUP(meta)
+{
+	strcpy(self->dir, "/tmp/ofd_meta.XXXXXX");
+	ASSERT_NE(NULL, mkdtemp(self->dir));
+	snprintf(self->path, sizeof(self->path), "%s/file", self->dir);
+	self->fd = open(self->path, O_RDWR | O_CREAT | O_EXCL, 0600);
+	ASSERT_LE(0, self->fd);
+	ASSERT_EQ(4, write(self->fd, "data", 4));
+}
+
+FIXTURE_TEARDOWN(meta)
+{
+	close(self->fd);
+	unlink(self->path);
+	rmdir(self->dir);
+}
+
+/* The seal is there, with the one that every seal brings along. */
+TEST_F(meta, reads_back)
+{
+	ASSERT_EQ(0, seals_of(self->fd));
+	EXPECT_EQ(0, seal(self->fd, F_OFD_SEAL_META));
+	EXPECT_EQ(F_OFD_SEAL_META | F_OFD_SEAL_REOPEN, seals_of(self->fd));
+}
+
+TEST_F(meta, fchmod)
+{
+	struct stat st;
+
+	ASSERT_EQ(0, fchmod(self->fd, 0640));
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+	EXPECT_EQ(-1, fchmod(self->fd, 0600));
+	EXPECT_EQ(EPERM, errno);
+	ASSERT_EQ(0, fstat(self->fd, &st));
+	EXPECT_EQ(0640U, st.st_mode & 07777);
+}
+
+TEST_F(meta, fchown)
+{
+	ASSERT_EQ(0, fchown(self->fd, getuid(), getgid()));
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+	EXPECT_EQ(-1, fchown(self->fd, getuid(), getgid()));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, fchown(self->fd, -1, -1));
+	EXPECT_EQ(EPERM, errno);
+}
+
+TEST_F(meta, futimens)
+{
+	struct timespec ts[2] = { { 1, 0 }, { 2, 0 } };
+	struct stat st;
+
+	ASSERT_EQ(0, futimens(self->fd, ts));
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+	ts[1].tv_sec = 3;
+	EXPECT_EQ(-1, futimens(self->fd, ts));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, futimens(self->fd, NULL));
+	EXPECT_EQ(EPERM, errno);
+	ASSERT_EQ(0, fstat(self->fd, &st));
+	EXPECT_EQ(2, st.st_mtim.tv_sec);
+}
+
+TEST_F(meta, xattr)
+{
+	char buf[16];
+	int ret;
+
+	ret = fsetxattr(self->fd, "user.ofd", "one", 3, 0);
+	if (ret && (errno == ENOTSUP || errno == EOPNOTSUPP))
+		SKIP(return, "no user.* xattrs on this filesystem");
+	ASSERT_EQ(0, ret);
+	ASSERT_EQ(0, fsetxattr(self->fd, "user.gone", "x", 1, 0));
+	ASSERT_EQ(0, fremovexattr(self->fd, "user.gone"));
+
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+	EXPECT_EQ(-1, fsetxattr(self->fd, "user.ofd", "two", 3, 0));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, fsetxattr(self->fd, "user.new", "two", 3, 0));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, fremovexattr(self->fd, "user.ofd"));
+	EXPECT_EQ(EPERM, errno);
+
+	/* Reading goes on. */
+	EXPECT_EQ(3, fgetxattr(self->fd, "user.ofd", buf, sizeof(buf)));
+	EXPECT_EQ(0, memcmp(buf, "one", 3));
+	/* How long the list is, since other attributes may be in it too. */
+	EXPECT_LT(0, flistxattr(self->fd, NULL, 0));
+}
+
+TEST_F(meta, socket_xattr)
+{
+	char link[64], buf[16];
+	int sk, ret;
+
+	sk = socket(AF_UNIX, SOCK_STREAM, 0);
+	ASSERT_LE(0, sk);
+	ret = fsetxattr(sk, "user.ofd", "one", 3, 0);
+	if (ret) {
+		close(sk);
+		SKIP(return, "no user.* xattrs on a socket here");
+	}
+	ASSERT_LE(0, seal(sk, F_OFD_SEAL_META));
+	EXPECT_EQ(-1, fsetxattr(sk, "user.ofd", "two", 3, 0));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, fremovexattr(sk, "user.ofd"));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(3, fgetxattr(sk, "user.ofd", buf, sizeof(buf)));
+
+	/* By the link in /proc: no way round, F_OFD_SEAL_REOPEN is set too. */
+	snprintf(link, sizeof(link), "/proc/self/fd/%d", sk);
+	EXPECT_EQ(-1, setxattr(link, "user.ofd", "two", 3, 0));
+	EXPECT_EQ(EPERM, errno);
+	close(sk);
+}
+
+TEST_F(meta, lease)
+{
+	int fd, ret;
+
+	/*
+	 * A read lease wants the file open by nobody for writing. The
+	 * teardown closes self->fd, and with it gives the lease up, before
+	 * its unlink would break it.
+	 */
+	close(self->fd);
+	self->fd = open(self->path, O_RDONLY);
+	fd = self->fd;
+	ASSERT_LE(0, fd);
+	ret = fcntl(fd, F_SETLEASE, F_RDLCK);
+	if (ret)
+		SKIP(return, "no lease to be had here: %s", strerror(errno));
+	EXPECT_EQ(F_RDLCK, fcntl(fd, F_GETLEASE));
+
+	ASSERT_LE(0, seal(fd, F_OFD_SEAL_META));
+	/* The sealed file is another one, without the lease, and takes none. */
+	EXPECT_EQ(-1, fcntl(fd, F_SETLEASE, F_RDLCK));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(F_UNLCK, fcntl(fd, F_GETLEASE));
+}
+
+TEST_F(meta, delegation)
+{
+	struct test_delegation deleg = { .d_type = F_RDLCK };
+	int fd, ret;
+
+	/*
+	 * The teardown closes self->fd before it unlinks the file, and so
+	 * gives the delegation up before the unlink would break it.
+	 */
+	close(self->fd);
+	self->fd = open(self->path, O_RDONLY);
+	fd = self->fd;
+	ASSERT_LE(0, fd);
+	ret = fcntl(fd, F_SETDELEG, &deleg);
+	if (ret)
+		SKIP(return, "no delegations here: %s", strerror(errno));
+	ASSERT_LE(0, seal(fd, F_OFD_SEAL_META));
+	/* Not taken along, and no other taken, as with a lease. */
+	memset(&deleg, 0, sizeof(deleg));
+	EXPECT_EQ(0, fcntl(fd, F_GETDELEG, &deleg));
+	EXPECT_EQ(F_UNLCK, deleg.d_type);
+	memset(&deleg, 0, sizeof(deleg));
+	deleg.d_type = F_RDLCK;
+	EXPECT_EQ(-1, fcntl(fd, F_SETDELEG, &deleg));
+	EXPECT_EQ(EPERM, errno);
+}
+
+/*
+ * A directory is never kept from being walked to: chmod() of "." and
+ * fchmodat() with an empty path get to it whatever its open file says. So a
+ * directory does not take this seal, alone or beside another, and a dnotify
+ * watch, which only a directory has, is F_OFD_SEAL_FLAGS's to refuse.
+ */
+TEST_F(meta, a_directory_does_not_take_it)
+{
+	int dfd;
+
+	dfd = open(self->dir, O_RDONLY | O_DIRECTORY);
+	ASSERT_LE(0, dfd);
+	EXPECT_EQ(-1, seal(dfd, F_OFD_SEAL_META));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, seal(dfd, F_OFD_SEAL_META | F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, seals_of(dfd));
+	EXPECT_EQ(0, fchmod(dfd, 0700));
+	close(dfd);
+}
+
+TEST_F(meta, pipe_size)
+{
+	int p[2], size;
+
+	ASSERT_EQ(0, pipe(p));
+	size = fcntl(p[1], F_SETPIPE_SZ, 2 * 4096);
+	ASSERT_LE(2 * 4096, size);
+	ASSERT_LE(0, seal(p[1], F_OFD_SEAL_META));
+	EXPECT_EQ(-1, fcntl(p[1], F_SETPIPE_SZ, 4096));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(size, fcntl(p[1], F_GETPIPE_SZ));
+	/* The other end is another open file, with no seal on it. */
+	EXPECT_EQ(0, seals_of(p[0]));
+	EXPECT_LE(4096, fcntl(p[0], F_SETPIPE_SZ, 4096));
+	/* Data goes through as before. */
+	EXPECT_EQ(1, write(p[1], "x", 1));
+	close(p[0]);
+	close(p[1]);
+}
+
+TEST_F(meta, rw_hint)
+{
+	uint64_t hint = RWH_WRITE_LIFE_SHORT;
+	int ret;
+
+	ret = fcntl(self->fd, F_SET_RW_HINT, &hint);
+	if (ret && errno == EINVAL)
+		SKIP(return, "no write hints here");
+	ASSERT_EQ(0, ret);
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+	hint = 0;
+	EXPECT_EQ(-1, fcntl(self->fd, F_SET_RW_HINT, &hint));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, fcntl(self->fd, F_GET_RW_HINT, &hint));
+	EXPECT_EQ((uint64_t)RWH_WRITE_LIFE_SHORT, hint);
+}
+
+TEST_F(meta, memfd_seals)
+{
+	int mfd;
+
+	mfd = syscall(__NR_memfd_create, "ofd_meta", MFD_ALLOW_SEALING);
+	if (mfd < 0)
+		SKIP(return, "no memfd_create()");
+	ASSERT_EQ(0, fcntl(mfd, F_ADD_SEALS, F_SEAL_SHRINK));
+	ASSERT_LE(0, seal(mfd, F_OFD_SEAL_META));
+	/* The seals of the memfd are part of its inode. */
+	EXPECT_EQ(-1, fcntl(mfd, F_ADD_SEALS, F_SEAL_GROW));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(F_SEAL_SHRINK, fcntl(mfd, F_GET_SEALS) &
+		  (F_SEAL_SHRINK | F_SEAL_GROW));
+	EXPECT_EQ(F_OFD_SEAL_META | F_OFD_SEAL_REOPEN, seals_of(mfd));
+	close(mfd);
+}
+
+TEST_F(meta, inode_flags)
+{
+	unsigned int flags, old;
+	struct fsxattr fsx;
+	int ret;
+
+	ret = ioctl(self->fd, FS_IOC_GETFLAGS, &old);
+	if (ret)
+		SKIP(return, "no inode flags on this filesystem");
+	flags = old | FS_NOATIME_FL;
+	ret = ioctl(self->fd, FS_IOC_SETFLAGS, &flags);
+	if (ret)
+		SKIP(return, "inode flags cannot be set here: %s",
+		     strerror(errno));
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+	EXPECT_EQ(-1, ioctl(self->fd, FS_IOC_SETFLAGS, &old));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, ioctl(self->fd, FS_IOC_GETFLAGS, &flags));
+	EXPECT_EQ(old | FS_NOATIME_FL, flags);
+	if (!ioctl(self->fd, FS_IOC_FSGETXATTR, &fsx)) {
+		EXPECT_EQ(-1, ioctl(self->fd, FS_IOC_FSSETXATTR, &fsx));
+		EXPECT_EQ(EPERM, errno);
+	}
+}
+
+/* What goes by the mode the file was opened with, and what only reads. */
+TEST_F(meta, use_goes_on)
+{
+	struct flock fl = { .l_type = F_WRLCK, .l_whence = SEEK_SET };
+	struct statfs sfs;
+	struct stat st;
+	char buf[4];
+	int ret;
+
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+	EXPECT_EQ(0, fstat(self->fd, &st));
+	EXPECT_EQ(0, fstatfs(self->fd, &sfs));
+	EXPECT_EQ(0, fsync(self->fd));
+	EXPECT_EQ(0, fdatasync(self->fd));
+	EXPECT_EQ(0, ftruncate(self->fd, 8192));
+	ret = fallocate(self->fd, 0, 0, 16384);
+	if (ret)
+		EXPECT_EQ(EOPNOTSUPP, errno);
+	EXPECT_EQ(0, ftruncate(self->fd, 4));
+	EXPECT_EQ(4, pread(self->fd, buf, 4, 0));
+	EXPECT_EQ(4, pwrite(self->fd, "DATA", 4, 0));
+	EXPECT_EQ(0, lseek(self->fd, 0, SEEK_SET));
+	EXPECT_EQ(0, flock(self->fd, LOCK_EX));
+	EXPECT_EQ(0, flock(self->fd, LOCK_UN));
+	EXPECT_EQ(0, fcntl(self->fd, F_SETLK, &fl));
+	fl.l_type = F_UNLCK;
+	EXPECT_EQ(0, fcntl(self->fd, F_SETLK, &fl));
+	fl.l_type = F_WRLCK;
+	EXPECT_EQ(0, fcntl(self->fd, F_OFD_SETLK, &fl));
+	fl.l_type = F_UNLCK;
+	EXPECT_EQ(0, fcntl(self->fd, F_OFD_SETLK, &fl));
+	EXPECT_EQ(F_UNLCK, fcntl(self->fd, F_GETLEASE));
+	EXPECT_LE(0, fcntl(self->fd, F_GETFL));
+	EXPECT_EQ(0, fcntl(self->fd, F_SETFD, FD_CLOEXEC));
+}
+
+/* Every descriptor of the open file is bound, however it came about. */
+TEST_F(meta, every_holder)
+{
+	int sk, dupfd, sv[2], status;
+	pid_t pid;
+
+	/* A socket is sealed in place, when it has other holders already. */
+	sk = socket(AF_UNIX, SOCK_STREAM, 0);
+	ASSERT_LE(0, sk);
+	ASSERT_EQ(0, fchmod(sk, 0600));
+	dupfd = dup(sk);
+	ASSERT_LE(0, dupfd);
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM, 0, sv));
+
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid) {
+		/*
+		 * Waits for the seal, then tries its copy and the sent one.
+		 * With its own sending end shut it sees when the parent
+		 * has gone without sending.
+		 */
+		int fd;
+
+		close(sv[0]);
+		fd = recv_fd(sv[1]);
+
+		if (fd < 0)
+			_exit(10);
+		if (fchmod(sk, 0600) != -1 || errno != EPERM)
+			_exit(11);
+		if (fchmod(fd, 0600) != -1 || errno != EPERM)
+			_exit(12);
+		if (futimens(fd, NULL) != -1 || errno != EPERM)
+			_exit(13);
+		_exit(0);
+	}
+
+	/* Sealed through the duplicate: the first descriptor is bound. */
+	ASSERT_LE(0, seal(dupfd, F_OFD_SEAL_META));
+	EXPECT_EQ(-1, fchmod(sk, 0600));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(F_OFD_SEAL_META | F_OFD_SEAL_REOPEN, seals_of(sk));
+	ASSERT_EQ(0, send_fd(sv[0], sk));
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	EXPECT_TRUE(WIFEXITED(status));
+	EXPECT_EQ(0, WEXITSTATUS(status));
+	close(sk);
+	close(dupfd);
+	close(sv[0]);
+	close(sv[1]);
+}
+
+/*
+ * The calls that take a descriptor and an empty path walk to the file, and
+ * F_OFD_SEAL_REOPEN, which comes with every seal on a file that is no
+ * directory, stops that walk. So does the link in /proc.
+ */
+TEST_F(meta, path_forms)
+{
+	struct timespec ts[2] = { { 1, 0 }, { 2, 0 } };
+	char link[64];
+
+	snprintf(link, sizeof(link), "/proc/self/fd/%d", self->fd);
+	ASSERT_EQ(0, chmod(link, 0640));
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+
+	EXPECT_EQ(-1, chmod(link, 0600));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, chown(link, getuid(), getgid()));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, setxattr(link, "user.ofd", "x", 1, 0));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, utimensat(AT_FDCWD, link, ts, 0));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, syscall(__NR_fchmodat2, self->fd, "", 0600,
+			      AT_EMPTY_PATH));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, fchownat(self->fd, "", getuid(), getgid(),
+			       AT_EMPTY_PATH));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, utimensat(self->fd, "", ts, AT_EMPTY_PATH));
+	EXPECT_EQ(EPERM, errno);
+}
+
+static int setxattrat_fd(int fd, const char *name, const char *value)
+{
+	struct ofd_xattr_args args = {
+		.value = (uint64_t)(unsigned long)value,
+		.size = strlen(value),
+	};
+
+	return syscall(__NR_setxattrat, fd, "", AT_EMPTY_PATH, name, &args,
+		       sizeof(args));
+}
+
+static int removexattrat_fd(int fd, const char *name)
+{
+	return syscall(__NR_removexattrat, fd, "", AT_EMPTY_PATH, name);
+}
+
+/*
+ * With a descriptor and an empty path these take the open file as it is and
+ * walk nowhere, so F_OFD_SEAL_REOPEN does not see them. They end in the same
+ * functions as fsetxattr() and fremovexattr(), which have the test.
+ */
+TEST_F(meta, xattr_at_with_no_path)
+{
+	char buf[8];
+
+	if (setxattrat_fd(self->fd, "user.at", "one")) {
+		if (errno == ENOSYS)
+			SKIP(return, "no setxattrat()");
+		if (errno == ENOTSUP || errno == EOPNOTSUPP)
+			SKIP(return, "no user.* xattrs on this filesystem");
+	}
+	ASSERT_EQ(0, setxattrat_fd(self->fd, "user.at", "one"));
+	ASSERT_EQ(0, setxattrat_fd(self->fd, "user.gone", "x"));
+	ASSERT_EQ(0, removexattrat_fd(self->fd, "user.gone"));
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+
+	EXPECT_EQ(-1, setxattrat_fd(self->fd, "user.at", "two"));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, removexattrat_fd(self->fd, "user.at"));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(3, fgetxattr(self->fd, "user.at", buf, sizeof(buf)));
+	EXPECT_EQ(0, memcmp(buf, "one", 3));
+}
+
+/*
+ * file_setattr() with a descriptor and no path sets what FS_IOC_FSSETXATTR
+ * sets, and walks nowhere either. The test writes back what it read, which a
+ * tmpfs takes. A filesystem that cannot set these attributes says EOPNOTSUPP,
+ * which still shows that the call got as far as the filesystem.
+ */
+TEST_F(meta, file_setattr_with_no_path)
+{
+	struct ofd_file_attr fa = {}, again = {};
+	int got, before;
+
+	got = syscall(__NR_file_getattr, self->fd, "", &fa, sizeof(fa),
+		      AT_EMPTY_PATH);
+	if (got && errno == ENOSYS)
+		SKIP(return, "no file_getattr()");
+	if (got && (errno == ENOTSUP || errno == EOPNOTSUPP))
+		SKIP(return, "no file attributes on this filesystem");
+	ASSERT_EQ(0, got);
+	fa.fa_nextents = 0;
+	before = syscall(__NR_file_setattr, self->fd, "", &fa, sizeof(fa),
+			 AT_EMPTY_PATH);
+	ASSERT_TRUE(!before || errno == EOPNOTSUPP);
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+
+	EXPECT_EQ(-1, syscall(__NR_file_setattr, self->fd, "", &fa, sizeof(fa),
+			      AT_EMPTY_PATH));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(0, syscall(__NR_file_getattr, self->fd, "", &again,
+			     sizeof(again), AT_EMPTY_PATH));
+	EXPECT_EQ(fa.fa_xflags, again.fa_xflags);
+}
+
+/* io_uring's fsetxattr ends in the same function as the system call. */
+static int ring_fsetxattr(struct ring *r, int fd, const char *name,
+			  const char *value, size_t len)
+{
+	struct io_uring_sqe *sqe = ring_sqe(r);
+	int res = 0, err;
+
+	sqe->opcode = IORING_OP_FSETXATTR;
+	sqe->fd = fd;
+	sqe->addr = (unsigned long)name;
+	sqe->addr2 = (unsigned long)value;
+	sqe->len = len;
+	err = ring_run(r, &res);
+	return err ? err : res;
+}
+
+TEST_F(meta, io_uring_fsetxattr)
+{
+	struct ring r;
+	int ret;
+
+	ret = ring_init(&r);
+	if (ret)
+		SKIP(return, "no io_uring here: %s", strerror(-ret));
+	ret = ring_fsetxattr(&r, self->fd, "user.ofd", "one", 3);
+	if (ret == -ENOTSUP || ret == -EOPNOTSUPP || ret == -EINVAL) {
+		ring_exit(&r);
+		SKIP(return, "no fsetxattr through io_uring here: %d", ret);
+	}
+	ASSERT_EQ(0, ret);
+	ASSERT_LE(0, seal(self->fd, F_OFD_SEAL_META));
+	EXPECT_EQ(-EPERM, ring_fsetxattr(&r, self->fd, "user.ofd", "two", 3));
+	ring_exit(&r);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/ofd_seals/ofd_seals_test.h b/tools/testing/selftests/ofd_seals/ofd_seals_test.h
new file mode 100644
index 0000000000000..9002497ebdcc2
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/ofd_seals_test.h
@@ -0,0 +1,392 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Include this after kselftest_harness.h, with _GNU_SOURCE defined. */
+#ifndef OFD_SEALS_TEST_H
+#define OFD_SEALS_TEST_H
+
+#include <errno.h>
+#include <fcntl.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/mman.h>
+/*
+ * Ahead of the kernel's own mount header, which <linux/io_uring.h> and
+ * wrappers.h bring in: a C library may declare MS_RDONLY and the like as
+ * enumerators, and only knows what to do about the macros if it comes first.
+ */
+#include <sys/mount.h>
+#include <sys/resource.h>
+#include <sys/socket.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <linux/io_uring.h>
+#include <linux/openat2.h>
+
+/*
+ * sys_open_tree(), sys_move_mount(), sys_fsopen(), sys_fsconfig() and
+ * sys_fsmount() with their constants, and system call numbers that are right
+ * on every architecture.
+ */
+#include "../filesystems/wrappers.h"
+
+#ifndef F_ADD_SEALS
+#define F_ADD_SEALS	(1024 + 9)
+#endif
+#ifndef F_GET_SEALS
+#define F_GET_SEALS	(1024 + 10)
+#endif
+#ifndef F_GETDELEG
+#define F_GETDELEG	(1024 + 15)
+#define F_SETDELEG	(1024 + 16)
+#endif
+/* <fcntl.h> can have F_GETDELEG without struct delegation. */
+struct test_delegation {
+	uint32_t d_flags;
+	uint16_t d_type;
+	uint16_t __pad;
+};
+
+#ifndef MFD_ALLOW_SEALING
+#define MFD_ALLOW_SEALING	0x0002U
+#endif
+#ifndef O_EMPTYPATH
+#define O_EMPTYPATH	0x04000000
+#endif
+#ifndef AT_EMPTY_PATH
+#define AT_EMPTY_PATH	0x1000
+#endif
+/* <linux/fcntl.h> has these, but does not go with <fcntl.h>. */
+#ifndef F_OFD_ADD_SEALS
+#define F_OFD_ADD_SEALS		(1024 + 17)
+#define F_OFD_GET_SEALS		(1024 + 18)
+#define F_OFD_SEAL_REOPEN	0x0001
+#define F_OFD_SEAL_FLAGS	0x0002
+#define F_OFD_SEAL_META		0x0004
+#define F_OFD_SEAL_IOCTL	0x0008
+#define F_OFD_SEAL_BENEATH	0x0010
+#define F_OFD_SEAL_ADDR		0x0020
+#define F_OFD_SEAL_SOCKOPT	0x0040
+#endif
+
+/* Every seal for a file that is neither a directory nor a socket. */
+#define EVERY		(F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS | \
+			 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
+/* Every seal for a directory. */
+#define EVERY_DIR	(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
+			 F_OFD_SEAL_BENEATH)
+/* Every seal for a socket. */
+#define EVERY_SOCK	(EVERY | F_OFD_SEAL_ADDR | F_OFD_SEAL_SOCKOPT)
+
+/* Skip all tests if the kernel does not have the seals. */
+static void __attribute__((constructor)) ofd_seals_required(void)
+{
+	int fd = open("/dev/null", O_RDWR | O_CLOEXEC);
+	int ret = fcntl(fd, F_OFD_GET_SEALS);
+
+	close(fd);
+	if (ret >= 0)
+		return;
+	ksft_print_header();
+	ksft_exit_skip("The kernel does not have F_OFD_GET_SEALS\n");
+}
+
+/*
+ * Where @fd can be opened again, only that gives it seals, so it becomes the
+ * sealed copy. 0 if the seals were added, -1 with errno if not.
+ */
+static inline int seal(int fd, unsigned int seals)
+{
+	struct open_how how = { .flags = O_EMPTYPATH, .seals = seals };
+	int copy, flags;
+
+	if (!fcntl(fd, F_OFD_ADD_SEALS, seals))
+		return 0;
+	if (errno != EOPNOTSUPP)
+		return -1;
+	flags = fcntl(fd, F_GETFL);
+	how.flags |= flags & (flags & O_PATH ? O_PATH :
+			      O_ACCMODE | O_APPEND | O_DIRECT | O_NOATIME |
+			      O_NONBLOCK);
+	copy = syscall(__NR_openat2, fd, "", &how, sizeof(how));
+	if (copy < 0)
+		return -1;
+	flags = fcntl(fd, F_GETFD);
+	if (dup3(copy, fd, flags & FD_CLOEXEC ? O_CLOEXEC : 0) != fd)
+		return -1;
+	close(copy);
+	return 0;
+}
+
+static inline int seals_of(int fd)
+{
+	return fcntl(fd, F_OFD_GET_SEALS);
+}
+
+/* A child that may die of a fault leaves no dump where the programs are. */
+static inline void no_core_dump(void)
+{
+	struct rlimit none = { 0, 0 };
+
+	setrlimit(RLIMIT_CORE, &none);
+}
+
+/* The exit status of @pid, or -1 if it did not exit by itself. */
+static inline int wait_for(pid_t pid)
+{
+	int status;
+
+	if (waitpid(pid, &status, 0) != pid || !WIFEXITED(status))
+		return -1;
+	return WEXITSTATUS(status);
+}
+
+static inline int send_fd(int sock, int fd)
+{
+	char data = 'f';
+	struct iovec iov = { .iov_base = &data, .iov_len = 1 };
+	union {
+		char buf[CMSG_SPACE(sizeof(int))];
+		struct cmsghdr align;
+	} u = {};
+	struct msghdr msg = {
+		.msg_iov = &iov, .msg_iovlen = 1,
+		.msg_control = u.buf, .msg_controllen = sizeof(u.buf),
+	};
+	struct cmsghdr *cmsg = CMSG_FIRSTHDR(&msg);
+
+	cmsg->cmsg_level = SOL_SOCKET;
+	cmsg->cmsg_type = SCM_RIGHTS;
+	cmsg->cmsg_len = CMSG_LEN(sizeof(int));
+	memcpy(CMSG_DATA(cmsg), &fd, sizeof(int));
+	return sendmsg(sock, &msg, 0) == 1 ? 0 : -1;
+}
+
+static inline int recv_fd(int sock)
+{
+	char data;
+	struct iovec iov = { .iov_base = &data, .iov_len = 1 };
+	union {
+		char buf[CMSG_SPACE(sizeof(int))];
+		struct cmsghdr align;
+	} u = {};
+	struct msghdr msg = {
+		.msg_iov = &iov, .msg_iovlen = 1,
+		.msg_control = u.buf, .msg_controllen = sizeof(u.buf),
+	};
+	struct cmsghdr *cmsg;
+	int fd;
+
+	if (recvmsg(sock, &msg, MSG_CMSG_CLOEXEC) != 1)
+		return -1;
+	cmsg = CMSG_FIRSTHDR(&msg);
+	if (!cmsg || cmsg->cmsg_level != SOL_SOCKET ||
+	    cmsg->cmsg_type != SCM_RIGHTS)
+		return -1;
+	memcpy(&fd, CMSG_DATA(cmsg), sizeof(int));
+	return fd;
+}
+
+/* Send @fd over a socket pair to ourselves, and return the copy. */
+static inline int pass_fd(int fd)
+{
+	int sv[2], copy = -1;
+
+	if (socketpair(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0, sv))
+		return -1;
+	if (!send_fd(sv[0], fd))
+		copy = recv_fd(sv[1]);
+	close(sv[0]);
+	close(sv[1]);
+	return copy;
+}
+
+/*
+ * io_uring by hand, so that the tests need no library. One ring, one entry at
+ * a time: ring_sqe() hands out the entry to fill in, ring_run() submits it,
+ * waits until its completion is there and returns the result of the
+ * operation.
+ */
+struct ring {
+	int fd;
+	unsigned int *sq_tail, *sq_mask, *sq_array;
+	unsigned int *cq_head, *cq_tail, *cq_mask;
+	struct io_uring_sqe *sqes;
+	struct io_uring_cqe *cqes;
+};
+
+/* Returns 0, or the negative errno of what failed: there is no ring then. */
+static inline int ring_init(struct ring *r)
+{
+	struct io_uring_params p = {};
+	char *sq, *cq;
+
+	memset(r, 0, sizeof(*r));
+	r->fd = syscall(__NR_io_uring_setup, 4, &p);
+	if (r->fd < 0)
+		return -errno;
+	sq = mmap(NULL, p.sq_off.array + p.sq_entries * sizeof(unsigned int),
+		  PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE, r->fd,
+		  IORING_OFF_SQ_RING);
+	cq = mmap(NULL,
+		  p.cq_off.cqes + p.cq_entries * sizeof(struct io_uring_cqe),
+		  PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE, r->fd,
+		  IORING_OFF_CQ_RING);
+	r->sqes = mmap(NULL, p.sq_entries * sizeof(struct io_uring_sqe),
+		       PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE,
+		       r->fd, IORING_OFF_SQES);
+	if (sq == MAP_FAILED || cq == MAP_FAILED || r->sqes == MAP_FAILED) {
+		int err = -errno;
+
+		close(r->fd);
+		return err;
+	}
+	r->sq_tail = (unsigned int *)(sq + p.sq_off.tail);
+	r->sq_mask = (unsigned int *)(sq + p.sq_off.ring_mask);
+	r->sq_array = (unsigned int *)(sq + p.sq_off.array);
+	r->cq_head = (unsigned int *)(cq + p.cq_off.head);
+	r->cq_tail = (unsigned int *)(cq + p.cq_off.tail);
+	r->cq_mask = (unsigned int *)(cq + p.cq_off.ring_mask);
+	r->cqes = (struct io_uring_cqe *)(cq + p.cq_off.cqes);
+	return 0;
+}
+
+/* The mappings go with the process. */
+static inline void ring_exit(struct ring *r)
+{
+	close(r->fd);
+}
+
+/* The next entry, zeroed. */
+static inline struct io_uring_sqe *ring_sqe(struct ring *r)
+{
+	struct io_uring_sqe *sqe = &r->sqes[*r->sq_tail & *r->sq_mask];
+
+	memset(sqe, 0, sizeof(*sqe));
+	return sqe;
+}
+
+/*
+ * Submit the entry that ring_sqe() gave out and wait for its completion.
+ * Returns 0 with the result of the operation in @res, or the negative errno
+ * of the ring itself. A wait that a signal cut short is taken up again, and a
+ * completion is read only once the tail of the queue says that it is there.
+ */
+static inline int ring_run(struct ring *r, int *res)
+{
+	unsigned int tail = *r->sq_tail, idx = tail & *r->sq_mask, head;
+	unsigned int submit = 1;
+	int tries;
+
+	r->sq_array[idx] = idx;
+	__atomic_store_n(r->sq_tail, tail + 1, __ATOMIC_RELEASE);
+	head = *r->cq_head;
+	for (tries = 0; tries < 100; tries++) {
+		if (syscall(__NR_io_uring_enter, r->fd, submit, 1,
+			    IORING_ENTER_GETEVENTS, NULL, 0) < 0) {
+			if (errno != EINTR)
+				return -errno;
+			continue;
+		}
+		submit = 0;
+		if (head != __atomic_load_n(r->cq_tail, __ATOMIC_ACQUIRE))
+			break;
+	}
+	if (head == __atomic_load_n(r->cq_tail, __ATOMIC_ACQUIRE))
+		return -EIO;
+	*res = r->cqes[head & *r->cq_mask].res;
+	__atomic_store_n(r->cq_head, head + 1, __ATOMIC_RELEASE);
+	return 0;
+}
+
+/*
+ * One openat through the ring, with @dfd as where a relative name starts.
+ * An open through the ring may say EAGAIN where it would have to wait, which is
+ * no answer yet, so it is asked again a few times. Returns 0 with the
+ * result of the open in @res, which the caller closes, or the negative errno
+ * of the ring.
+ */
+static inline int uring_openat(struct ring *r, int dfd, const char *path,
+			       int flags, int *res)
+{
+	int err, tries = 20;
+
+	do {
+		struct io_uring_sqe *sqe = ring_sqe(r);
+
+		sqe->opcode = IORING_OP_OPENAT;
+		sqe->fd = dfd;
+		sqe->addr = (uintptr_t)path;
+		sqe->open_flags = flags;
+		err = ring_run(r, res);
+	} while (!err && *res == -EAGAIN && --tries);
+	return err;
+}
+
+#ifdef __x86_64__
+/*
+ * A system call by the 32-bit entry of a 64-bit kernel, with the numbers of
+ * i386. The result is the raw one: a negative errno on failure.
+ */
+static inline long int80_5(long nr, long a, long b, long c, long d, long e)
+{
+	long ret;
+
+	asm volatile("int $0x80"
+		     : "=a"(ret)
+		     : "a"(nr), "b"(a), "c"(b), "d"(c), "S"(d), "D"(e)
+		     : "memory", "r8", "r9", "r10", "r11");
+	return ret;
+}
+
+static inline long int80(long nr, long a, long b, long c)
+{
+	return int80_5(nr, a, b, c, 0, 0);
+}
+
+/* Memory that a 32-bit system call can point at: below 4 GiB. */
+static inline void *low_page(void)
+{
+	void *p = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
+		       MAP_PRIVATE | MAP_ANONYMOUS | MAP_32BIT, -1, 0);
+
+	return p == MAP_FAILED ? NULL : p;
+}
+
+#define I386_NR_getpid	20
+#define I386_NR_ioctl	54
+#define I386_NR_fcntl	55
+#define I386_NR_fcntl64	221
+#define I386_NR_bind	361
+#define I386_NR_connect	362
+#define I386_NR_listen	363
+#define I386_NR_setsockopt	366
+#define I386_NR_sendmsg	370
+
+/*
+ * Without CONFIG_IA32_EMULATION, or with ia32_emulation=0, int $0x80 is a
+ * fault and no error, so a child tries it first. Returns 1 if the entry is
+ * there, 0 if the child died of it, and -1 if it is there and getpid() failed.
+ */
+static inline int int80_works(void)
+{
+	int status;
+	pid_t pid = fork();
+
+	if (pid < 0)
+		return -1;
+	if (!pid) {
+		no_core_dump();
+		_exit(int80(I386_NR_getpid, 0, 0, 0) == getpid() ? 0 : 1);
+	}
+	if (waitpid(pid, &status, 0) != pid)
+		return -1;
+	if (WIFSIGNALED(status))
+		return 0;
+	return WIFEXITED(status) && !WEXITSTATUS(status) ? 1 : -1;
+}
+#endif /* __x86_64__ */
+
+#endif /* OFD_SEALS_TEST_H */
diff --git a/tools/testing/selftests/ofd_seals/reopen.c b/tools/testing/selftests/ofd_seals/reopen.c
new file mode 100644
index 0000000000000..70b9d235be9a2
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/reopen.c
@@ -0,0 +1,629 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * F_OFD_SEAL_REOPEN: no new open file can be made from a sealed one.
+ *
+ * The ways from an open file to another open file of the same object that
+ * walk no name are tried before the seal, where they have to work, and after,
+ * where they have to fail with EPERM: the links in /proc/<pid>/fd and what
+ * leads to them, an empty path, exec of the descriptor, linkat(), a file
+ * handle and io_uring's openat. What only looks has to go on working.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/inotify.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/mount.h>
+#include <sys/socket.h>
+#include <sys/stat.h>
+#include <sys/statfs.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <sys/un.h>
+#include <sys/wait.h>
+#include <sys/xattr.h>
+#include <linux/kcm.h>
+#include <linux/sockios.h>
+
+#include "../kselftest_harness.h"
+#include "ofd_seals_test.h"
+
+static void fd_link(char *buf, size_t len, const char *task, int fd)
+{
+	snprintf(buf, len, "/proc/%s/fd/%d", task, fd);
+}
+
+/* open() and close again: 0, or the errno. */
+static int try_open(const char *path, int flags)
+{
+	int fd = open(path, flags | O_CLOEXEC, 0600);
+
+	if (fd < 0)
+		return errno;
+	close(fd);
+	return 0;
+}
+
+static int try_openat_empty(int dfd, int flags)
+{
+	int fd = openat(dfd, "", flags | O_EMPTYPATH | O_CLOEXEC);
+
+	if (fd < 0)
+		return errno;
+	close(fd);
+	return 0;
+}
+
+FIXTURE(reopen)
+{
+	char dir[64];
+	char path[128];
+	char link[128];
+	int fd;
+};
+
+FIXTURE_SETUP(reopen)
+{
+	strcpy(self->dir, "/tmp/ofd_reopen.XXXXXX");
+	ASSERT_NE(NULL, mkdtemp(self->dir));
+	snprintf(self->path, sizeof(self->path), "%s/file", self->dir);
+	snprintf(self->link, sizeof(self->link), "%s/link", self->dir);
+	self->fd = open(self->path, O_CREAT | O_RDWR | O_CLOEXEC, 0600);
+	ASSERT_LE(0, self->fd);
+	ASSERT_EQ(5, write(self->fd, "hello", 5));
+}
+
+FIXTURE_TEARDOWN(reopen)
+{
+	char other[160];
+
+	close(self->fd);
+	unlink(self->link);
+	snprintf(other, sizeof(other), "%s/name", self->dir);
+	unlink(other);
+	unlink(self->path);
+	rmdir(self->dir);
+}
+
+/* Every way in works while there is no seal. */
+TEST_F(reopen, works_without_seal)
+{
+	char p[64], dev[64];
+
+	fd_link(p, sizeof(p), "self", self->fd);
+	EXPECT_EQ(0, try_open(p, O_RDONLY));
+	EXPECT_EQ(0, try_open(p, O_WRONLY));
+	EXPECT_EQ(0, try_open(p, O_PATH));
+	EXPECT_EQ(0, try_openat_empty(self->fd, O_RDONLY));
+	EXPECT_EQ(0, try_openat_empty(self->fd, O_PATH));
+	fd_link(p, sizeof(p), "thread-self", self->fd);
+	EXPECT_EQ(0, try_open(p, O_RDONLY));
+
+	snprintf(dev, sizeof(dev), "/dev/fd/%d", self->fd);
+	if (!access("/dev/fd", F_OK))
+		EXPECT_EQ(0, try_open(dev, O_RDONLY));
+
+	/* A chain of links that ends at the link in /proc. */
+	fd_link(p, sizeof(p), "self", self->fd);
+	ASSERT_EQ(0, symlink(p, self->link));
+	EXPECT_EQ(0, try_open(self->link, O_RDONLY));
+	EXPECT_EQ(0, seals_of(self->fd));
+}
+
+TEST_F(reopen, open_is_refused)
+{
+	char p[64], dev[64];
+
+	EXPECT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+	EXPECT_EQ(F_OFD_SEAL_REOPEN, seals_of(self->fd));
+
+	fd_link(p, sizeof(p), "self", self->fd);
+	EXPECT_EQ(EPERM, try_open(p, O_RDONLY));
+	EXPECT_EQ(EPERM, try_open(p, O_WRONLY));
+	EXPECT_EQ(EPERM, try_open(p, O_RDWR));
+	EXPECT_EQ(EPERM, try_open(p, O_PATH));
+	EXPECT_EQ(EPERM, try_open(p, O_RDONLY | O_CREAT));
+	EXPECT_EQ(EPERM, try_openat_empty(self->fd, O_RDONLY));
+	EXPECT_EQ(EPERM, try_openat_empty(self->fd, O_PATH));
+
+	fd_link(p, sizeof(p), "thread-self", self->fd);
+	EXPECT_EQ(EPERM, try_open(p, O_RDONLY));
+
+	snprintf(dev, sizeof(dev), "/dev/fd/%d", self->fd);
+	if (!access("/dev/fd", F_OK))
+		EXPECT_EQ(EPERM, try_open(dev, O_RDONLY));
+
+	/* A chain of links that ends at the link in /proc. */
+	fd_link(p, sizeof(p), "self", self->fd);
+	ASSERT_EQ(0, symlink(p, self->link));
+	EXPECT_EQ(EPERM, try_open(self->link, O_RDONLY));
+
+	/* The name still opens: the seal is on the open file, not the inode. */
+	EXPECT_EQ(0, try_open(self->path, O_RDONLY));
+
+	/* And the open file is as good as before. */
+	EXPECT_EQ(0, lseek(self->fd, 0, SEEK_SET));
+	EXPECT_EQ(5, read(self->fd, dev, 5));
+}
+
+TEST_F(reopen, looks_go_on)
+{
+	char p[64], buf[PATH_MAX];
+	struct stat st;
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+	fd_link(p, sizeof(p), "self", self->fd);
+
+	EXPECT_EQ(0, stat(p, &st));
+	EXPECT_EQ(5, st.st_size);
+	EXPECT_EQ(0, lstat(p, &st));
+	EXPECT_EQ(0, fstatat(self->fd, "", &st, AT_EMPTY_PATH));
+	EXPECT_EQ(0, fstat(self->fd, &st));
+	EXPECT_EQ(0, access(p, F_OK));
+	EXPECT_LT(0, readlink(p, buf, sizeof(buf)));
+
+	/* Whether it could be opened is not a look. */
+	EXPECT_EQ(-1, access(p, R_OK));
+	EXPECT_EQ(EPERM, errno);
+}
+
+/* Only stat(), access() with F_OK and readlink() count as a look. */
+TEST_F(reopen, other_reads_through_the_link_are_refused)
+{
+	char p[64], buf[64];
+	struct statfs sfs;
+
+	fd_link(p, sizeof(p), "self", self->fd);
+	ASSERT_EQ(0, statfs(p, &sfs));
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+
+	EXPECT_EQ(-1, statfs(p, &sfs));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, getxattr(p, "user.none", buf, sizeof(buf)));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, listxattr(p, buf, sizeof(buf)));
+	EXPECT_EQ(EPERM, errno);
+
+	/* The descriptor itself answers all of them. */
+	EXPECT_EQ(0, fstatfs(self->fd, &sfs));
+	EXPECT_LE(0, flistxattr(self->fd, NULL, 0));
+}
+
+TEST_F(reopen, path_calls_that_change_are_refused)
+{
+	char p[64], name[160];
+	int ifd;
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+	fd_link(p, sizeof(p), "self", self->fd);
+	snprintf(name, sizeof(name), "%s/name", self->dir);
+
+	EXPECT_EQ(-1, truncate(p, 0));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, chmod(p, 0644));
+	EXPECT_EQ(EPERM, errno);
+#ifdef SYS_fchmodat2
+	EXPECT_EQ(-1, syscall(SYS_fchmodat2, self->fd, "", 0644, AT_EMPTY_PATH));
+	EXPECT_EQ(EPERM, errno);
+#endif
+
+	/* A new name would be a way to open it again. */
+	EXPECT_EQ(-1, linkat(self->fd, "", AT_FDCWD, name, AT_EMPTY_PATH));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, linkat(AT_FDCWD, p, AT_FDCWD, name, AT_SYMLINK_FOLLOW));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, access(name, F_OK));
+
+	ifd = inotify_init1(IN_CLOEXEC);
+	if (ifd >= 0) {
+		EXPECT_EQ(-1, inotify_add_watch(ifd, p, IN_MODIFY));
+		EXPECT_EQ(EPERM, errno);
+		close(ifd);
+	}
+}
+
+TEST_F(reopen, linkat_works_without_seal)
+{
+	char name[160];
+
+	snprintf(name, sizeof(name), "%s/name", self->dir);
+	ASSERT_EQ(0, linkat(self->fd, "", AT_FDCWD, name, AT_EMPTY_PATH));
+}
+
+/*
+ * A mount of one file that is attached nowhere yet gets a name when it is
+ * attached, and the name opens the file again. With the descriptor itself as
+ * what is moved no path is walked, so move_mount() asks the seal there. This
+ * runs in a mount namespace of its own, so that what it mounts goes with it.
+ */
+TEST_F(reopen, a_mount_of_the_file_gets_no_name)
+{
+	pid_t pid;
+	int ret;
+
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid) {
+		char other[128];
+		int mnt, fd;
+
+		snprintf(other, sizeof(other), "%s/name", self->dir);
+		fd = open(other, O_CREAT | O_WRONLY | O_CLOEXEC, 0600);
+		if (fd < 0)
+			_exit(1);
+		close(fd);
+		if (unshare(CLONE_NEWNS) ||
+		    mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL))
+			_exit(77);
+
+		/* Without the seal it is attached over the other file. */
+		mnt = sys_open_tree(AT_FDCWD, self->path,
+				    OPEN_TREE_CLONE | OPEN_TREE_CLOEXEC);
+		if (mnt < 0)
+			_exit(77);
+		if (sys_move_mount(mnt, "", AT_FDCWD, other,
+				   MOVE_MOUNT_F_EMPTY_PATH))
+			_exit(errno == ENOSYS ? 77 : 2);
+		close(mnt);
+		if (umount2(other, MNT_DETACH))
+			_exit(3);
+
+		mnt = sys_open_tree(AT_FDCWD, self->path,
+				    OPEN_TREE_CLONE | OPEN_TREE_CLOEXEC);
+		if (mnt < 0)
+			_exit(4);
+		if (seal(mnt, F_OFD_SEAL_REOPEN))
+			_exit(5);
+		if (sys_move_mount(mnt, "", AT_FDCWD, other,
+				   MOVE_MOUNT_F_EMPTY_PATH) != -1 || errno != EPERM)
+			_exit(6);
+		_exit(0);
+	}
+	ret = wait_for(pid);
+	if (ret == 77)
+		SKIP(return, "may not mount here, or no new mount interface");
+	EXPECT_EQ(0, ret);
+}
+
+/* A sealed file without a name cannot be given one. */
+TEST_F(reopen, tmpfile_gets_no_name)
+{
+	char name[160], p[64];
+	int fd = open(self->dir, O_TMPFILE | O_RDWR | O_CLOEXEC, 0600);
+
+	if (fd < 0)
+		SKIP(return, "no O_TMPFILE here");
+	/* The teardown removes this name, should a linkat() get through. */
+	snprintf(name, sizeof(name), "%s/name", self->dir);
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_REOPEN));
+
+	EXPECT_EQ(-1, linkat(fd, "", AT_FDCWD, name, AT_EMPTY_PATH));
+	EXPECT_EQ(EPERM, errno);
+	fd_link(p, sizeof(p), "self", fd);
+	EXPECT_EQ(-1, linkat(AT_FDCWD, p, AT_FDCWD, name, AT_SYMLINK_FOLLOW));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, access(name, F_OK));
+	EXPECT_EQ(ENOENT, errno);
+	close(fd);
+}
+
+/* Any seal on a file that is not a directory brings this one along. */
+TEST_F(reopen, comes_with_any_seal)
+{
+	char p[64];
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN, seals_of(self->fd));
+	fd_link(p, sizeof(p), "self", self->fd);
+	EXPECT_EQ(EPERM, try_open(p, O_RDONLY));
+}
+
+/* The seal is on the open file, so every descriptor for it is bound. */
+TEST_F(reopen, dup_is_bound)
+{
+	char p[64];
+	int fd2;
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+	fd2 = dup(self->fd);
+	ASSERT_LE(0, fd2);
+	fd_link(p, sizeof(p), "self", fd2);
+	EXPECT_EQ(EPERM, try_open(p, O_RDONLY));
+	EXPECT_EQ(EPERM, try_openat_empty(fd2, O_RDONLY));
+	close(fd2);
+}
+
+TEST_F(reopen, fork_is_bound_both_ways)
+{
+	char p[64];
+	int pfd[2], status;
+	pid_t pid;
+	char c;
+
+	ASSERT_EQ(0, pipe(pfd));
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid) {
+		close(pfd[1]);
+		fd_link(p, sizeof(p), "self", self->fd);
+		if (try_open(p, O_RDONLY) != EPERM)
+			_exit(1);
+		/* Stay until the parent has looked at us. */
+		if (read(pfd[0], &c, 1))
+			_exit(2);
+		_exit(0);
+	}
+	close(pfd[0]);
+	snprintf(p, sizeof(p), "/proc/%d/fd/%d", pid, self->fd);
+	EXPECT_EQ(EPERM, try_open(p, O_RDONLY));
+	close(pfd[1]);
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	EXPECT_TRUE(WIFEXITED(status));
+	EXPECT_EQ(0, WEXITSTATUS(status));
+}
+
+TEST_F(reopen, scm_rights_copy_is_bound)
+{
+	char p[64];
+	int sv[2], status, fd;
+	pid_t pid;
+
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0, sv));
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid) {
+		/* Without its sending end it sees a parent that is gone. */
+		close(sv[0]);
+		close(self->fd);
+		fd = recv_fd(sv[1]);
+		if (fd < 0)
+			_exit(2);
+		if (seals_of(fd) != F_OFD_SEAL_REOPEN)
+			_exit(3);
+		fd_link(p, sizeof(p), "self", fd);
+		_exit(try_open(p, O_RDONLY) == EPERM ? 0 : 1);
+	}
+	ASSERT_EQ(0, send_fd(sv[0], self->fd));
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	EXPECT_TRUE(WIFEXITED(status));
+	EXPECT_EQ(0, WEXITSTATUS(status));
+	close(sv[0]);
+	close(sv[1]);
+}
+
+/* The read end of a pipe cannot be turned into a write end. */
+TEST(pipe_end_stays_what_it_is)
+{
+	char p[64];
+	int pfd[2];
+
+	ASSERT_EQ(0, pipe2(pfd, O_CLOEXEC));
+	fd_link(p, sizeof(p), "self", pfd[0]);
+	EXPECT_EQ(0, try_open(p, O_WRONLY | O_NONBLOCK));
+	ASSERT_EQ(0, seal(pfd[0], F_OFD_SEAL_REOPEN));
+	EXPECT_EQ(EPERM, try_open(p, O_WRONLY | O_NONBLOCK));
+	EXPECT_EQ(EPERM, try_open(p, O_RDONLY | O_NONBLOCK));
+	/* The other end is another open file. */
+	fd_link(p, sizeof(p), "self", pfd[1]);
+	EXPECT_EQ(0, try_open(p, O_WRONLY | O_NONBLOCK));
+	close(pfd[0]);
+	close(pfd[1]);
+}
+
+TEST(memfd_stays_one_open_file)
+{
+	char p[64];
+	int fd = memfd_create("ofd_reopen", MFD_CLOEXEC);
+
+	if (fd < 0)
+		SKIP(return, "no memfd_create(): %s", strerror(errno));
+	fd_link(p, sizeof(p), "self", fd);
+	EXPECT_EQ(0, try_open(p, O_RDWR));
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_REOPEN));
+	EXPECT_EQ(EPERM, try_open(p, O_RDWR));
+	EXPECT_EQ(EPERM, try_open(p, O_RDONLY));
+	close(fd);
+}
+
+/*
+ * A directory is where a walk goes on from, and is never kept from being
+ * opened again. So it does not take this seal, alone or beside another.
+ */
+TEST_F(reopen, a_directory_does_not_take_it)
+{
+	char p[64];
+	int dfd, fd;
+
+	dfd = open(self->dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_LE(0, dfd);
+	EXPECT_EQ(-1, seal(dfd, F_OFD_SEAL_REOPEN));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, seal(dfd, F_OFD_SEAL_REOPEN | F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, seals_of(dfd));
+
+	fd = openat(dfd, "file", O_RDONLY | O_CLOEXEC);
+	EXPECT_LE(0, fd);
+	if (fd >= 0)
+		close(fd);
+	/* A fresh open file for the same directory, with no seal on it. */
+	fd = openat(dfd, ".", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	EXPECT_LE(0, fd);
+	if (fd >= 0) {
+		EXPECT_EQ(0, seals_of(fd));
+		close(fd);
+	}
+	fd_link(p, sizeof(p), "self", dfd);
+	EXPECT_EQ(0, try_open(p, O_RDONLY | O_DIRECTORY));
+	close(dfd);
+}
+
+/*
+ * Another seal on a directory does not bring this one along. It brings
+ * F_OFD_SEAL_BENEATH, which is what keeps a directory from shedding its seals.
+ */
+TEST_F(reopen, another_seal_on_a_directory_brings_beneath)
+{
+	int dfd = open(self->dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	int fd;
+
+	ASSERT_LE(0, dfd);
+	ASSERT_EQ(0, seal(dfd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_BENEATH, seals_of(dfd));
+	/* A new open file of it, by ".", is sealed like it. */
+	fd = openat(dfd, ".", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	EXPECT_LE(0, fd);
+	if (fd >= 0) {
+		EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_BENEATH, seals_of(fd));
+		close(fd);
+	}
+	close(dfd);
+}
+
+/* To run a file is to open it once more. */
+TEST(exec_of_the_file_is_refused)
+{
+	static const char * const argv[] = { "true", NULL };
+	static const char * const envp[] = { NULL };
+	const char *bin = "/bin/true";
+	int fd, status;
+	pid_t pid;
+
+	if (access(bin, X_OK)) {
+		bin = "/usr/bin/true";
+		if (access(bin, X_OK))
+			SKIP(return, "no true(1) to run");
+	}
+	fd = open(bin, O_RDONLY | O_CLOEXEC);
+	ASSERT_LE(0, fd);
+
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid) {
+		syscall(SYS_execveat, fd, "", argv, envp, AT_EMPTY_PATH);
+		_exit(100);
+	}
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	ASSERT_TRUE(WIFEXITED(status));
+	/* A shell script as true(1) cannot be run from a close-on-exec fd. */
+	if (WEXITSTATUS(status) != 0)
+		SKIP(return, "%s does not run by descriptor", bin);
+
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_REOPEN));
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid) {
+		syscall(SYS_execveat, fd, "", argv, envp, AT_EMPTY_PATH);
+		_exit(errno == EPERM ? 100 : 101);
+	}
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	ASSERT_TRUE(WIFEXITED(status));
+	EXPECT_EQ(100, WEXITSTATUS(status));
+	close(fd);
+}
+
+TEST_F(reopen, handle_is_refused)
+{
+	struct {
+		struct file_handle fh;
+		unsigned char bytes[MAX_HANDLE_SZ];
+	} h = { .fh.handle_bytes = MAX_HANDLE_SZ };
+	int mnt_id, ret;
+
+	ret = name_to_handle_at(self->fd, "", &h.fh, &mnt_id, AT_EMPTY_PATH);
+	if (ret && (errno == EOPNOTSUPP || errno == ENOSYS))
+		SKIP(return, "no file handles here: %s", strerror(errno));
+	ASSERT_EQ(0, ret);
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+	h.fh.handle_bytes = MAX_HANDLE_SZ;
+	EXPECT_EQ(-1, name_to_handle_at(self->fd, "", &h.fh, &mnt_id,
+					AT_EMPTY_PATH));
+	EXPECT_EQ(EPERM, errno);
+}
+
+/*
+ * The links in map_files are not covered: following one takes a capability
+ * over the initial user namespace, and tracers open them to name mapped code.
+ */
+TEST_F(reopen, map_files_still_opens)
+{
+	char p[96];
+	void *map;
+	long page = sysconf(_SC_PAGESIZE);
+	int fd;
+
+	if (geteuid())
+		SKIP(return, "map_files needs CAP_SYS_ADMIN");
+	ASSERT_EQ(0, ftruncate(self->fd, page));
+	map = mmap(NULL, page, PROT_READ, MAP_SHARED, self->fd, 0);
+	ASSERT_NE(MAP_FAILED, map);
+	snprintf(p, sizeof(p), "/proc/self/map_files/%lx-%lx",
+		 (unsigned long)map, (unsigned long)map + page);
+	if (try_open(p, O_RDONLY))
+		SKIP(return, "map_files does not open here");
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+	fd = open(p, O_RDONLY);
+	EXPECT_LE(0, fd);
+	if (fd >= 0) {
+		/* A new open file, so it has no seals. */
+		EXPECT_EQ(0, seals_of(fd));
+		close(fd);
+	}
+	munmap(map, page);
+}
+
+/* io_uring's openat walks the same way. */
+TEST_F(reopen, io_uring_openat_is_refused)
+{
+	struct ring r;
+	char p[64];
+	int res = 0, ret;
+
+	ret = ring_init(&r);
+	if (ret)
+		SKIP(return, "no io_uring here: %s", strerror(-ret));
+	fd_link(p, sizeof(p), "self", self->fd);
+	ASSERT_EQ(0, uring_openat(&r, AT_FDCWD, p, O_RDONLY | O_CLOEXEC, &res));
+	ASSERT_LE(0, res);
+	close(res);
+
+	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_REOPEN));
+	ASSERT_EQ(0, uring_openat(&r, AT_FDCWD, p, O_RDONLY | O_CLOEXEC, &res));
+	EXPECT_EQ(-EPERM, res);
+	if (res >= 0)
+		close(res);
+	ring_exit(&r);
+}
+
+/* Another KCM socket of the same multiplexor would not have the seal. */
+TEST(kcm_clone_is_refused)
+{
+	struct kcm_clone info = { .fd = -1 };
+	int fd;
+
+	fd = socket(AF_KCM, SOCK_DGRAM | SOCK_CLOEXEC, KCMPROTO_CONNECTED);
+	if (fd < 0)
+		SKIP(return, "no KCM: %s", strerror(errno));
+
+	ASSERT_EQ(0, ioctl(fd, SIOCKCMCLONE, &info));
+	close(info.fd);
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_REOPEN));
+	EXPECT_EQ(-1, ioctl(fd, SIOCKCMCLONE, &info));
+	EXPECT_EQ(EPERM, errno);
+	close(fd);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/ofd_seals/seals.c b/tools/testing/selftests/ofd_seals/seals.c
new file mode 100644
index 0000000000000..1a41ca2ee63e0
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/seals.c
@@ -0,0 +1,806 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Seals on an open file description: adding and reading them.
+ *
+ * What each seal refuses is tested in the file that bears its name. This one
+ * tests F_OFD_ADD_SEALS and F_OFD_GET_SEALS themselves. See
+ * Documentation/userspace-api/ofd-seals.rst.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <grp.h>
+#include <poll.h>
+#include <pthread.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/eventfd.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <linux/capability.h>
+#include <linux/openat2.h>
+
+#include "../kselftest_harness.h"
+#include "ofd_seals_test.h"
+
+#define SOMEBODY	1000
+
+/*
+ * A regular file with no name. O_TMPFILE would do, but not every filesystem
+ * that /tmp is on has it.
+ */
+static int tmpfile_fd(void)
+{
+	char path[] = "/tmp/ofd_seals_XXXXXX";
+	int fd = mkstemp(path);
+
+	if (fd >= 0)
+		unlink(path);
+	return fd;
+}
+
+/* A file that can not be opened again, so it is sealed in place. */
+static int socket_fd(void)
+{
+	return socket(AF_UNIX, SOCK_STREAM, 0);
+}
+
+/* Run the rest of the child as somebody who is not root, without a capability. */
+static int become_somebody(void)
+{
+	if (setgroups(0, NULL) || setresgid(SOMEBODY, SOMEBODY, SOMEBODY) ||
+	    setresuid(SOMEBODY, SOMEBODY, SOMEBODY))
+		return -1;
+	return 0;
+}
+
+TEST(a_new_file_has_no_seal)
+{
+	int fd = tmpfile_fd();
+
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, seals_of(fd));
+	close(fd);
+}
+
+TEST(a_seal_can_be_added_to_any_kind_of_file)
+{
+	int p[2], s[2], fd;
+
+	fd = tmpfile_fd();
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN, seals_of(fd));
+	close(fd);
+
+	ASSERT_EQ(0, pipe(p));
+	EXPECT_EQ(0, seal(p[0], F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN, seals_of(p[0]));
+	/* The other end is another open file. */
+	EXPECT_EQ(0, seals_of(p[1]));
+	close(p[0]);
+	close(p[1]);
+
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM, 0, s));
+	EXPECT_EQ(0, seal(s[0], F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN, seals_of(s[0]));
+	EXPECT_EQ(0, seals_of(s[1]));
+	close(s[0]);
+	close(s[1]);
+
+	/* Where there is no memfd_create() the other kinds have to do. */
+	fd = memfd_create("ofd_seals", 0);
+	if (fd >= 0) {
+		EXPECT_EQ(0, seal(fd, F_OFD_SEAL_IOCTL));
+		EXPECT_EQ(F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN, seals_of(fd));
+		close(fd);
+	}
+
+	/*
+	 * Nothing is walked from a file that is no directory, so it does not
+	 * take the seal for directories, by itself or beside another.
+	 */
+	fd = tmpfile_fd();
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_BENEATH));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_FLAGS | F_OFD_SEAL_BENEATH));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, seals_of(fd));
+	close(fd);
+	ASSERT_EQ(0, pipe(p));
+	EXPECT_EQ(-1, seal(p[1], F_OFD_SEAL_BENEATH));
+	EXPECT_EQ(EINVAL, errno);
+	close(p[0]);
+	close(p[1]);
+}
+
+static int add_in_place(int fd)
+{
+	int ret = fcntl(fd, F_OFD_ADD_SEALS, F_OFD_SEAL_IOCTL);
+
+	return ret ? -errno : ret;
+}
+
+/* What can be opened again is for openat2(), and everything else for fcntl(). */
+TEST(only_what_can_not_be_opened_again_is_sealed_in_place)
+{
+	int fd, p[2];
+
+	fd = tmpfile_fd();
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(-EOPNOTSUPP, add_in_place(fd));
+	EXPECT_EQ(0, seals_of(fd));
+	close(fd);
+	fd = open("/tmp", O_RDONLY | O_DIRECTORY);
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(-EOPNOTSUPP, add_in_place(fd));
+	close(fd);
+	fd = open("/tmp", O_PATH);
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(-EOPNOTSUPP, add_in_place(fd));
+	close(fd);
+	fd = memfd_create("ofd_seals", 0);
+	if (fd >= 0) {
+		EXPECT_EQ(-EOPNOTSUPP, add_in_place(fd));
+		close(fd);
+	}
+	ASSERT_EQ(0, pipe(p));
+	EXPECT_EQ(-EOPNOTSUPP, add_in_place(p[1]));
+	close(p[0]);
+	close(p[1]);
+
+	fd = socket_fd();
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, add_in_place(fd));
+	EXPECT_EQ(F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN, seals_of(fd));
+	close(fd);
+	fd = open("/dev/null", O_RDWR);
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, add_in_place(fd));
+	close(fd);
+	fd = eventfd(0, 0);
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, add_in_place(fd));
+	close(fd);
+	fd = syscall(SYS_pidfd_open, getpid(), 0);
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, add_in_place(fd));
+	close(fd);
+}
+
+/*
+ * A directory is never kept from being walked to, so it takes neither REOPEN
+ * nor META. What it takes comes with BENEATH, which hands the seals on to
+ * what is opened through it.
+ */
+TEST(a_directory_has_seals_of_its_own)
+{
+	int fd = open("/tmp", O_RDONLY | O_DIRECTORY);
+
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_REOPEN));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_META));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_FLAGS | F_OFD_SEAL_META));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, seals_of(fd));
+
+	EXPECT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_BENEATH, seals_of(fd));
+	EXPECT_EQ(0, seal(fd, EVERY_DIR));
+	EXPECT_EQ(EVERY_DIR, seals_of(fd));
+	close(fd);
+}
+
+/* F_ADD_SEALS and F_GET_SEALS are about the seals of a memfd, as ever. */
+TEST(the_seals_of_a_memfd_are_apart)
+{
+	int fd = memfd_create("ofd_seals", MFD_ALLOW_SEALING);
+	int p[2], memfds;
+
+	if (fd < 0)
+		SKIP(return, "no memfd_create(): %s", strerror(errno));
+	/* With vm.memfd_noexec set, a new memfd has F_SEAL_EXEC already. */
+	memfds = fcntl(fd, F_GET_SEALS);
+	ASSERT_LE(0, memfds);
+	memfds |= F_SEAL_SHRINK;
+	EXPECT_EQ(0, fcntl(fd, F_ADD_SEALS, F_SEAL_SHRINK));
+	EXPECT_EQ(memfds, fcntl(fd, F_GET_SEALS));
+	EXPECT_EQ(0, seals_of(fd));
+
+	EXPECT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN, seals_of(fd));
+	EXPECT_EQ(memfds, fcntl(fd, F_GET_SEALS));
+	/* And memfd's seal does what it did: the file grows and does not shrink. */
+	EXPECT_EQ(0, ftruncate(fd, 4096));
+	EXPECT_EQ(-1, ftruncate(fd, 0));
+	EXPECT_EQ(EPERM, errno);
+	close(fd);
+
+	/*
+	 * A file that has no seals of memfd's kind: a pipe, since a file on a
+	 * tmpfs has them, whether memfd_create() made it or not.
+	 */
+	ASSERT_EQ(0, pipe(p));
+	EXPECT_EQ(-1, fcntl(p[1], F_ADD_SEALS, F_SEAL_SHRINK));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, fcntl(p[1], F_GET_SEALS));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, seals_of(p[1]));
+	close(p[0]);
+	close(p[1]);
+}
+
+TEST(a_value_the_kernel_does_not_have_is_refused)
+{
+	int fd = tmpfile_fd();
+
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(-1, seal(fd, 0x0200));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, seal(fd, 0x40000000));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_FLAGS | 0x0200));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, seals_of(fd));
+	close(fd);
+
+	fd = socket_fd();
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_FLAGS | 0x0200));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, seals_of(fd));
+	close(fd);
+}
+
+TEST(seals_are_only_ever_added)
+{
+	int fd = socket_fd();
+
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(0, seal(fd, F_OFD_SEAL_IOCTL));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN,
+		  seals_of(fd));
+	EXPECT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN,
+		  seals_of(fd));
+	close(fd);
+}
+
+TEST(every_seal_can_be_added)
+{
+	static const unsigned int one_by_one[] = {
+		F_OFD_SEAL_REOPEN, F_OFD_SEAL_FLAGS, F_OFD_SEAL_IOCTL,
+		F_OFD_SEAL_META, F_OFD_SEAL_ADDR, F_OFD_SEAL_SOCKOPT,
+	};
+	unsigned int i, set = 0;
+	int fd = tmpfile_fd();
+
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, seal(fd, EVERY));
+	EXPECT_EQ(EVERY, seals_of(fd));
+	close(fd);
+
+	/* One by one, too. */
+	fd = socket_fd();
+	ASSERT_LE(0, fd);
+	for (i = 0; i < ARRAY_SIZE(one_by_one); i++) {
+		EXPECT_EQ(set ? (int)(set | F_OFD_SEAL_REOPEN) : 0,
+			  seals_of(fd));
+		EXPECT_EQ(0, seal(fd, one_by_one[i]));
+		set |= one_by_one[i];
+	}
+	EXPECT_EQ(EVERY_SOCK, seals_of(fd));
+	/* Nothing is left to add, so asking again is fine. */
+	EXPECT_EQ(0, seal(fd, EVERY_SOCK));
+	close(fd);
+}
+
+TEST(every_seal_leaves_the_plain_use_of_a_file)
+{
+	char path[] = "/tmp/ofd_seals_XXXXXX", buf[4], names[1024];
+	int fd = mkstemp(path), dirfd, s[2];
+	struct pollfd pfd;
+	void *map;
+
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, seal(fd, EVERY));
+	EXPECT_EQ(4, write(fd, "abcd", 4));
+	EXPECT_EQ(0, lseek(fd, 0, SEEK_SET));
+	EXPECT_EQ(4, read(fd, buf, 4));
+	EXPECT_EQ(0, memcmp(buf, "abcd", 4));
+	map = mmap(NULL, 4, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
+	EXPECT_NE(MAP_FAILED, map);
+	if (map != MAP_FAILED) {
+		EXPECT_EQ(0, memcmp(map, "abcd", 4));
+		munmap(map, 4);
+	}
+	close(fd);
+
+	dirfd = open("/tmp", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_LE(0, dirfd);
+	EXPECT_EQ(0, seal(dirfd, EVERY_DIR));
+	EXPECT_LT(0, syscall(SYS_getdents64, dirfd, names, sizeof(names)));
+	fd = openat(dirfd, path + strlen("/tmp/"), O_RDWR);
+	EXPECT_LE(0, fd);
+	unlink(path);
+	close(fd);
+	close(dirfd);
+
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM, 0, s));
+	EXPECT_EQ(0, seal(s[0], EVERY_SOCK));
+	EXPECT_EQ(0, seal(s[1], EVERY_SOCK));
+	EXPECT_EQ(4, send(s[0], "abcd", 4, 0));
+	pfd = (struct pollfd){ .fd = s[1], .events = POLLIN };
+	EXPECT_EQ(1, poll(&pfd, 1, 0));
+	EXPECT_EQ(4, recv(s[1], buf, 4, MSG_DONTWAIT));
+	close(s[0]);
+	close(s[1]);
+}
+
+static int open_sealed(int dfd, const char *path, __u64 flags, __u64 seals)
+{
+	struct open_how how = { .flags = flags, .seals = seals };
+
+	if ((flags & O_CREAT) || (flags & O_TMPFILE) == O_TMPFILE)
+		how.mode = 0700;
+	return syscall(__NR_openat2, dfd, path, &how, sizeof(how));
+}
+
+TEST(openat2_seals_what_it_opens)
+{
+	char path[] = "/tmp/ofd_seals_XXXXXX";
+	int fd = mkstemp(path), sealed;
+	struct stat st;
+	char other[64];
+
+	ASSERT_LE(0, fd);
+	snprintf(other, sizeof(other), "%s.other", path);
+	ASSERT_EQ(4, write(fd, "abcd", 4));
+	sealed = open_sealed(AT_FDCWD, path, O_RDWR, F_OFD_SEAL_FLAGS);
+	ASSERT_LE(0, sealed);
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN, seals_of(sealed));
+	EXPECT_EQ(0, seals_of(fd));
+	close(sealed);
+
+	/* With a seal that the file does not take, it is not even truncated. */
+	EXPECT_EQ(-1, open_sealed(AT_FDCWD, path, O_RDWR | O_TRUNC,
+				  F_OFD_SEAL_BENEATH));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, open_sealed(AT_FDCWD, path, O_RDWR | O_TRUNC, 0x0200));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, open_sealed(AT_FDCWD, path, O_RDWR | O_TRUNC, 1ULL << 32));
+	EXPECT_EQ(EINVAL, errno);
+	ASSERT_EQ(0, fstat(fd, &st));
+	EXPECT_EQ(4, st.st_size);
+	/* Nor is it created. */
+	EXPECT_EQ(-1, open_sealed(AT_FDCWD, other, O_RDWR | O_CREAT,
+				  F_OFD_SEAL_BENEATH));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, access(other, F_OK));
+	EXPECT_EQ(-1, open_sealed(AT_FDCWD, path, O_RDONLY | O_DIRECTORY,
+				  F_OFD_SEAL_BENEATH));
+	EXPECT_EQ(ENOTDIR, errno);
+
+	/* An open file can be opened again with seals, but not a sealed one. */
+	sealed = open_sealed(fd, "", O_RDONLY | O_EMPTYPATH, EVERY);
+	ASSERT_LE(0, sealed);
+	EXPECT_EQ(EVERY, seals_of(sealed));
+	EXPECT_EQ(0, seals_of(fd));
+	EXPECT_EQ(-1, open_sealed(sealed, "", O_RDONLY | O_EMPTYPATH, EVERY));
+	EXPECT_EQ(EPERM, errno);
+	close(sealed);
+	unlink(path);
+	close(fd);
+
+	fd = open_sealed(AT_FDCWD, "/tmp", O_RDONLY | O_DIRECTORY,
+			 F_OFD_SEAL_BENEATH);
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(F_OFD_SEAL_BENEATH, seals_of(fd));
+	/* What is opened through it has its seals and those that it asks for. */
+	sealed = open_sealed(fd, ".", O_PATH, F_OFD_SEAL_IOCTL);
+	EXPECT_LE(0, sealed);
+	EXPECT_EQ(F_OFD_SEAL_BENEATH | F_OFD_SEAL_IOCTL, seals_of(sealed));
+	close(sealed);
+	close(fd);
+	EXPECT_EQ(-1, open_sealed(AT_FDCWD, "/tmp", O_PATH, F_OFD_SEAL_REOPEN));
+	EXPECT_EQ(EINVAL, errno);
+
+	/* O_CREAT with O_DIRECTORY makes a directory. */
+	fd = open_sealed(AT_FDCWD, other, O_CREAT | O_EXCL | O_DIRECTORY,
+			 F_OFD_SEAL_BENEATH);
+	EXPECT_LE(0, fd);
+	EXPECT_EQ(F_OFD_SEAL_BENEATH, seals_of(fd));
+	close(fd);
+	rmdir(other);
+
+	fd = open_sealed(AT_FDCWD, "/tmp", O_TMPFILE | O_RDWR, EVERY);
+	if (fd >= 0) {
+		EXPECT_EQ(EVERY, seals_of(fd));
+		close(fd);
+	} else {
+		EXPECT_EQ(EOPNOTSUPP, errno);
+	}
+}
+
+static void *seal_in_thread(void *fd)
+{
+	return (void *)(long)seal(*(int *)fd, F_OFD_SEAL_IOCTL);
+}
+
+/*
+ * A seal binds every holder, so not every holder may add one: the program that
+ * opened the file, and who has CAP_SYS_ADMIN over its user namespace. Every
+ * holder may read them.
+ */
+TEST(who_may_add_a_seal)
+{
+	int s[2], fd, file, theirs, ret;
+	pid_t pid;
+
+	fd = socket_fd();
+	ASSERT_LE(0, fd);
+	file = tmpfile_fd();
+	ASSERT_LE(0, file);
+	/* So that somebody else can open it again. */
+	ASSERT_EQ(0, fchmod(file, 0666));
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM, 0, s));
+
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid) {
+		struct open_how how = {
+			.flags = O_RDWR | O_EMPTYPATH, .seals = F_OFD_SEAL_FLAGS,
+		};
+		int mine, again;
+		pthread_t thread;
+		void *err;
+
+		if (!geteuid() && become_somebody())
+			_exit(77);
+		/* A file that the parent opened. Reading its seals is fine. */
+		if (seals_of(fd) != 0)
+			_exit(11);
+		if (seal(fd, F_OFD_SEAL_FLAGS) != -1 || errno != EPERM)
+			_exit(12);
+		if (seals_of(fd) != 0)
+			_exit(13);
+		/* The child's own. */
+		mine = socket_fd();
+		if (mine < 0 || seal(mine, F_OFD_SEAL_FLAGS))
+			_exit(14);
+		/* All of its threads are the same process. */
+		if (pthread_create(&thread, NULL, seal_in_thread, &mine) ||
+		    pthread_join(thread, &err) || err)
+			_exit(15);
+		/* And it can have a sealed copy of the parent's file. */
+		again = syscall(__NR_openat2, file, "", &how, sizeof(how));
+		if (again < 0 || !seals_of(again) || seals_of(file))
+			_exit(16);
+		if (send_fd(s[1], mine))
+			_exit(17);
+		_exit(0);
+	}
+	/* Only the child sends, and what it does not send is not waited for. */
+	close(s[1]);
+	ret = wait_for(pid);
+	if (ret == 77) {
+		close(s[0]);
+		close(file);
+		close(fd);
+		SKIP(return, "cannot become user %d here", SOMEBODY);
+	}
+	ASSERT_EQ(0, ret);
+	EXPECT_EQ(0, seals_of(fd));
+
+	theirs = recv_fd(s[0]);
+	ASSERT_LE(0, theirs);
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN,
+		  seals_of(theirs));
+	/* Root has the capability over the user namespace of that opener. */
+	if (!geteuid()) {
+		EXPECT_EQ(0, seal(theirs, F_OFD_SEAL_META));
+	} else {
+		EXPECT_EQ(-1, seal(theirs, F_OFD_SEAL_META));
+		EXPECT_EQ(EPERM, errno);
+	}
+	close(theirs);
+	close(s[0]);
+	close(file);
+	close(fd);
+}
+
+/* Gives up CAP_SYS_ADMIN and nothing else. */
+static int drop_sys_admin(void)
+{
+	struct __user_cap_header_struct head = {
+		.version = _LINUX_CAPABILITY_VERSION_3,
+	};
+	struct __user_cap_data_struct caps[_LINUX_CAPABILITY_U32S_3];
+
+	if (syscall(SYS_capget, &head, caps))
+		return -1;
+	caps[CAP_TO_INDEX(CAP_SYS_ADMIN)].effective &= ~CAP_TO_MASK(CAP_SYS_ADMIN);
+	caps[CAP_TO_INDEX(CAP_SYS_ADMIN)].permitted &= ~CAP_TO_MASK(CAP_SYS_ADMIN);
+	return syscall(SYS_capset, &head, caps);
+}
+
+/* Opens a file, gives up some privileges with @drop and tries to seal it. */
+static int seal_after(int (*drop)(void))
+{
+	pid_t pid = fork();
+
+	if (!pid) {
+		int fd = socket_fd(), own;
+
+		if (fd < 0 || seal(fd, F_OFD_SEAL_IOCTL))
+			_exit(11);
+		if (drop())
+			_exit(77);
+		if (seal(fd, F_OFD_SEAL_FLAGS) != -1 || errno != EPERM)
+			_exit(12);
+		if (seals_of(fd) != (F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN))
+			_exit(13);
+		/* What it opens with what it has left is its own. */
+		own = socket_fd();
+		if (own < 0 || seal(own, F_OFD_SEAL_FLAGS))
+			_exit(14);
+		_exit(0);
+	}
+	return wait_for(pid);
+}
+
+/*
+ * Somebody may still use the file with the privileges that it was opened with,
+ * so whoever has dropped them may not add a seal any more.
+ */
+TEST(who_dropped_privileges_may_not_add_a_seal)
+{
+	int ret;
+
+	if (geteuid())
+		SKIP(return, "there is nothing to drop");
+	ret = seal_after(drop_sys_admin);
+	EXPECT_EQ(0, ret);
+	ret = seal_after(become_somebody);
+	if (ret == 77)
+		SKIP(return, "cannot become user %d here", SOMEBODY);
+	EXPECT_EQ(0, ret);
+}
+
+#define AFTER_EXEC	"OFD_SEALS_AFTER_EXEC"
+
+/* What the next test executes is this program, and only gets this far. */
+__attribute__((constructor)) static void after_exec(void)
+{
+	const char *fd = getenv(AFTER_EXEC);
+
+	if (fd)
+		_exit(seal(atoi(fd), F_OFD_SEAL_FLAGS) != -1 || errno != EPERM);
+}
+
+/* A new program did not open the files that it has from the last one. */
+TEST(a_new_program_may_not_add_a_seal)
+{
+	pid_t pid;
+	int ret;
+
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid) {
+		char path[] = "/tmp/ofd_seals_XXXXXX", number[16];
+		int fd, rubbish;
+
+		if (!geteuid() && become_somebody())
+			_exit(77);
+		fd = socket_fd();
+		snprintf(number, sizeof(number), "%d", fd);
+		if (fd < 0 || setenv(AFTER_EXEC, number, 1))
+			_exit(11);
+		/* This fails late, once the new credentials are there. */
+		rubbish = mkstemp(path);
+		if (rubbish < 0 || write(rubbish, "rubbish\n", 8) != 8 ||
+		    fchmod(rubbish, 0700) || close(rubbish))
+			_exit(12);
+		execl(path, path, NULL);
+		if (errno != ENOEXEC || unlink(path))
+			_exit(13);
+		/* So it's still the same program. */
+		if (seal(fd, F_OFD_SEAL_IOCTL))
+			_exit(14);
+		execl("/proc/self/exe", "seals", NULL);
+		_exit(15);
+	}
+	ret = wait_for(pid);
+	if (ret == 77)
+		SKIP(return, "cannot become user %d here", SOMEBODY);
+	EXPECT_EQ(0, ret);
+}
+
+/* The seals are on the open file, so every descriptor to it reads the same. */
+TEST(every_copy_of_the_descriptor_is_bound)
+{
+	int s[2], p[2], fd, copy, sent;
+	pid_t pid;
+	char c;
+
+	fd = socket_fd();
+	ASSERT_LE(0, fd);
+	copy = dup(fd);
+	ASSERT_LE(0, copy);
+	EXPECT_EQ(0, seal(fd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN, seals_of(copy));
+
+	/* What the parent adds, a child is bound by that has it already. */
+	ASSERT_EQ(0, pipe(p));
+	pid = fork();
+	ASSERT_LE(0, pid);
+	if (!pid) {
+		close(p[1]);
+		_exit(read(p[0], &c, 1) != 1 ||
+		      seals_of(fd) != (F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL |
+				       F_OFD_SEAL_REOPEN));
+	}
+	EXPECT_EQ(0, seal(copy, F_OFD_SEAL_IOCTL));
+	EXPECT_EQ(1, write(p[1], "", 1));
+	EXPECT_EQ(0, wait_for(pid));
+	close(p[0]);
+	close(p[1]);
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN,
+		  seals_of(fd));
+
+	/* And what came over a socket is the same open file still. */
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM, 0, s));
+	ASSERT_EQ(0, send_fd(s[1], fd));
+	sent = recv_fd(s[0]);
+	ASSERT_LE(0, sent);
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN,
+		  seals_of(sent));
+	EXPECT_EQ(0, seal(sent, F_OFD_SEAL_META));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | F_OFD_SEAL_META |
+		  F_OFD_SEAL_REOPEN, seals_of(fd));
+
+	/* A second open of the same inode is another open file. */
+	close(sent);
+	close(s[0]);
+	close(s[1]);
+	close(copy);
+	close(fd);
+}
+
+TEST(another_open_of_the_same_inode_is_not_bound)
+{
+	char path[] = "/tmp/ofd_seals_XXXXXX";
+	int fd = mkstemp(path), other;
+
+	ASSERT_LE(0, fd);
+	other = open(path, O_RDWR);
+	unlink(path);
+	ASSERT_LE(0, other);
+	EXPECT_EQ(0, seal(fd, EVERY));
+	EXPECT_EQ(0, seals_of(other));
+	close(other);
+	close(fd);
+}
+
+/*
+ * fcntl() on an O_PATH descriptor takes a few commands only. These are among
+ * them, since a directory is handed over as an O_PATH descriptor as often as
+ * not. Those for a memfd are not.
+ */
+TEST(an_o_path_descriptor_is_sealed_and_read)
+{
+	char path[] = "/tmp/ofd_seals_opath.XXXXXX";
+	int dirfd = open("/tmp", O_PATH | O_CLOEXEC);
+	int fd, tmp;
+
+	ASSERT_LE(0, dirfd);
+	EXPECT_EQ(0, seals_of(dirfd));
+	EXPECT_EQ(0, seal(dirfd, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_BENEATH, seals_of(dirfd));
+	EXPECT_EQ(0, seal(dirfd, EVERY_DIR));
+	EXPECT_EQ(EVERY_DIR, seals_of(dirfd));
+	/* The seals of a memfd are not for such a descriptor. */
+	EXPECT_EQ(-1, fcntl(dirfd, F_ADD_SEALS, F_SEAL_SHRINK));
+	EXPECT_EQ(EBADF, errno);
+	EXPECT_EQ(-1, fcntl(dirfd, F_GET_SEALS));
+	EXPECT_EQ(EBADF, errno);
+	close(dirfd);
+
+	/* On a file that is no directory REOPEN comes along here too. */
+	tmp = mkstemp(path);
+	ASSERT_LE(0, tmp);
+	fd = open(path, O_PATH | O_CLOEXEC);
+	unlink(path);
+	close(tmp);
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(0, seal(fd, F_OFD_SEAL_META));
+	EXPECT_EQ(F_OFD_SEAL_META | F_OFD_SEAL_REOPEN, seals_of(fd));
+	close(fd);
+}
+
+#ifdef __x86_64__
+/*
+ * The 32-bit entries, reached from a 64-bit program with int $0x80: fcntl is
+ * 55 and fcntl64 is 221 in the i386 table. Both end up in do_fcntl(). Where the
+ * kernel has no 32-bit system calls the instruction faults, so int80_works()
+ * tries it in a child first.
+ */
+TEST(the_32_bit_entries_take_the_commands)
+{
+	int fd, works = int80_works();
+
+	if (!works)
+		SKIP(return, "no 32-bit system calls on this kernel");
+	ASSERT_EQ(1, works);
+	fd = socket_fd();
+	ASSERT_LE(0, fd);
+
+	EXPECT_EQ(0, int80(I386_NR_fcntl, fd, F_OFD_GET_SEALS, 0));
+	EXPECT_EQ(0, int80(I386_NR_fcntl, fd, F_OFD_ADD_SEALS, F_OFD_SEAL_FLAGS));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_REOPEN,
+		  int80(I386_NR_fcntl, fd, F_OFD_GET_SEALS, 0));
+	EXPECT_EQ(0, int80(I386_NR_fcntl64, fd, F_OFD_ADD_SEALS, F_OFD_SEAL_IOCTL));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN,
+		  int80(I386_NR_fcntl64, fd, F_OFD_GET_SEALS, 0));
+	EXPECT_EQ(-EINVAL, int80(I386_NR_fcntl64, fd, F_OFD_ADD_SEALS, 0x0200));
+	EXPECT_EQ(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | F_OFD_SEAL_REOPEN,
+		  seals_of(fd));
+	close(fd);
+}
+#endif
+
+/*
+ * Only a socket is bound and connected and has socket options, so only a
+ * socket takes F_OFD_SEAL_ADDR and F_OFD_SEAL_SOCKOPT.
+ */
+TEST(a_socket_has_two_seals_more)
+{
+	int s[2], p[2], fd;
+
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM, 0, s));
+	EXPECT_EQ(0, seal(s[0], F_OFD_SEAL_ADDR));
+	EXPECT_EQ(F_OFD_SEAL_ADDR | F_OFD_SEAL_REOPEN, seals_of(s[0]));
+	EXPECT_EQ(0, seal(s[0], F_OFD_SEAL_SOCKOPT));
+	EXPECT_EQ(F_OFD_SEAL_ADDR | F_OFD_SEAL_SOCKOPT | F_OFD_SEAL_REOPEN,
+		  seals_of(s[0]));
+	EXPECT_EQ(0, seal(s[1], EVERY_SOCK));
+	EXPECT_EQ(EVERY_SOCK, seals_of(s[1]));
+	close(s[0]);
+	close(s[1]);
+
+	fd = tmpfile_fd();
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_ADDR));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_FLAGS | F_OFD_SEAL_SOCKOPT));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, seals_of(fd));
+	close(fd);
+
+	ASSERT_EQ(0, pipe(p));
+	EXPECT_EQ(-1, seal(p[0], F_OFD_SEAL_ADDR | F_OFD_SEAL_SOCKOPT));
+	EXPECT_EQ(EINVAL, errno);
+	close(p[0]);
+	close(p[1]);
+
+	fd = open("/tmp", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_LE(0, fd);
+	EXPECT_EQ(-1, seal(fd, F_OFD_SEAL_ADDR));
+	EXPECT_EQ(EINVAL, errno);
+	EXPECT_EQ(0, seals_of(fd));
+	close(fd);
+}
+
+TEST_HARNESS_MAIN

