Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277117;
	b=ngvs46vPUtjW1ntCg/Gf6/1RVbPsBvdWsD3HI5uNNzTz588h8mYBrRabZ9YmZnOVBlxO
	 CAoq8a5/A9mAVp+Z9WqAJjfGCBdj7HhaDtyHyPIH2SmCl9fLaPTCE36te2nq0HF4Om0H8
	 pA5N17e8rd8zGtaZmTGW0YGcFKfK60LS8C/4PLQ7FH6AImTbyZi3sG4EwicGylVYUWfWa
	 1jT+uF7D4IN5Ed7UDErI7YJ1puUgjuTDxE9F6u1tDwg+OxYNuGe23um37aWvc288Lxm5T
	 +BWcKs9/QOnTuxO0TF170pzjkPvfLKFHFKZOGcjIfpztDFxdYC42TOyuj752BS/Wr7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277117;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=FgU8gukx2ihapGQzcmvFFaiVWQSj090V2yaRyNj6p6g=;
	b=3pe88gWozqUvcOzuQfFeJtWUSZxOhEqDJDs9IkDyN/ALVljKWa3YbGbzkDqXpNiRff4e
	 nPlHLCoteolbjxWnnkbrl78N3s8XxeQx6blHlg9ibVa3q7kAwToSXbsiJV8nPuV9Oibtl
	 z8eXGaqabiGiA/ShWPG1Yjq05IDF/IiAhKiOPOstyhwVqM5Fw2ZDCT1Q78BYvL8GizSHN
	 iUhOJL6fi0owSNa1uJXLYBrnsaeqxVF8WS9Ih/5KJWmDJSpYQvQCGF6iYaL5wa2XhaLr1
	 1fCUMI7LwwiJR/v31jmRN8ahACvqwJany+X3bCvAjyLsI3RP7CfLlATx84T8vSpNdNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=RZ9X1bDo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cQ16xsmF;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2939C60A3815
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2939C60A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=RZ9X1bDo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cQ16xsmF
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 93E741380381
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:38:35 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277115;
	 x=1797280715; bh=FgU8gukx2ihapGQzcmvFFaiVWQSj090V2yaRyNj6p6g=; b=
	RZ9X1bDoOFRGsQICXmAPCEqEWkHOu0vddQzKJ1VDhWAfFZsfG7kN1ZqNZGFEf2Xd
	Hdu3W7QgGWTWlV41Omu7aIXe3v0NMd5IrERTEUBl7GzAY9h3IcBQENXIDHeKlfN1
	fmIP9l9wPWJsn17045xfILw5nkO6p3ikW1uXS1q6SzEENqGZK8gC8AxTFPiFKFKR
	AFTuLjSK/wJekO1JvQJJ3S3wp0Oy3/wsLDpnNmW+oEc527ZbwYod0gYhw0pJG3o4
	M4+2Tov83YMujodwoqbl6BVc+Ep1uAO/xGMcPSvvEtpBYZvLW5LxDotCSM6S55xw
	xlXCz9Bjt+4QlECQ79L+pg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277115; x=
	1797280715; bh=FgU8gukx2ihapGQzcmvFFaiVWQSj090V2yaRyNj6p6g=; b=c
	Q16xsmFliv4IVLZtNNtNo7O6kXh/Itzdw7S+v4aa5UoxeXZ5SWEY6LrQAsA2bPKh
	/2ltuOJvEqvKE0bkA8Rjo6rxeBl0+U5bUuErcBHzzoEtL42TtGtDK5uK5NCNBs07
	UTWtI5ugptmEglBCY/tdCSNXC+IOMho5dur49ol2v35wW1CMUzfQzJGRulouhRu1
	RpyhdUYjYI4nSOrHkJCFyljl8Dmcisj/AvAbWNB6dYKTiCptBd1ab9Rt9cB7OyfZ
	AMFZjgog2gc50DDXnrSH31I5C8tBhEQsROVH3ci8evLvYcgGOtKYb5LELQi/WPxT
	/t44pldnjlTMfkOYi+QXQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277115; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FClXZS5hJyoA+sssUWwbE8dDgdfgzDfBvhPQsjcf0V98Uu0
	jQi4atCF8sHhMcsb/NzPfvKQCWT2nQBpajGuDaG4kTJ7FeTezNbC2Y96MLKs1lVm
	z6hEk6NzTZ5QujCZbPxly7agx9pM3ewbEntfkNMCudTeAaUNv98ATWLgu96uCIpB
	NmTZ5tRq9x0df4VH9WQIcr0DqS2eg/mST0sTxwzva/jd76cozyDcLF+E09GDxeJB
	9la7HgOJ4HAVIR0kHyw7UEZKfqX6VWwKJHbgm8nzi6wKj38XNIaMoHZ52JpuXsBw
	okiXBO9+dU6lrmOveTgDjkscghCo7ecv5wCza7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:WEf2FJXXWCTeGCNR9GsSVUxfacnzXD0d2G4CdfnR7Dk=:3KqbEvg/X0jRhGsprhLUsAEcvSgEwm9zNiWMDroRUew=;
X-ME-Sender: <xms:ukUgay6HTUBnG-NDxJpiEeSNvLgkhs-VsWsFUnYqzk0OwXQeTh6wvA>
    <xme:ukUga2u2bGZCZu8pM77IV7FvTbppKeP1yxq0g0vWoqGxUd94hV8rw1TCJUcQmS-vg
    iDTWiSSpcBhggS85uxutxhUMt8gz_fRZlU6tIusfBdvRjIflWazJneP>
X-ME-Proxy-Cause: dmFkZTEbt3zrJ6k0oPNkknjjhMPnKluBHIfnnLSOHw9YASDGARctLW2G1BzuIytOuLQ5qN
    yN5Hs8vxXKQT/nRFGqbquUl6VjwW3DWBbVGJcQpF/47kS1LFijf61ZrMYufGW96zapR7oX
    B+xFnYgG9UDicx9A7chhruictVYym7l3ZNvXhFuEgUDnRwNke+6k4zSqeePoWE6BNV6GtU
    o74e2GJAN56LT4Ivp+of5BzGahxxA94dyJU2zTQ5SAL6EC74Ysbm2OLg2MIz7kGRr3FrTc
    0fd3GYI7Nf6vBzOE/OeizofQPFxbf8792R009/J1o2FLgcImhr3jM/wLjaeANl2X8eXFOG
    PlyzLdeomDQlOeYGK+i3ZDG8quvfilAe4Pp3EyZbuEYwuYe5vFbp09JVC8OBFctKzzOHWu
    aKrj8/fx7rCcoBrvgmCC6scwU8OlSkZv3/VkyFFdT6ZXA3qPaNSZvyQR8oxg1e0qqUYsX5
    D1b2+lOZhgoPm9k6kBgJG7UZrMT3mY6vpEl2buodvZ5jCDJksN8haFj+AY4ncGqgmwJwro
    5CvHrvILx1F5qbmgeeP78AivNNocPlCRAv9NZeViHRR9LXh9h1eMmpg5xGMynYPfe1jfar
    hzbKsHLm0W6YF9kgjuqyQRqk3Dfkxo4fZeNYZU7aCA0s3+YpLY5skTaXXP3w
X-ME-Proxy: <xmx:u0Uga2cXAdTInYgAwJuHKNvNQgU3M6Ug_835o5NcQBPwEyvwnOr1sA>
    <xmx:u0Uga1i25O6O2Lx0-OkNLu3d-xxNHG4GReEq462qUVYtBVW4ErzNeQ>
    <xmx:u0UgazmrIvkY7SUdXe9N2dhOZ0UO4SiVPpcc8-rHlo-obrfMasaSSQ>
    <xmx:u0UgawgAsV1x6nyULd5Uwk4qR3gm09glndN6i66W06CvnDH6_ef0xw>
    <xmx:u0UgazGBin5sLfzrir-pnuMdXIKFhO2cpNyHA8i11A_1Y4rkGR3FaDPc>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id E46BFB6006E; Mon, 14 Dec 2026 14:38:34 -0500 (EST)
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
Date: Mon, 14 Dec 2026 14:38:14 -0500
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
Message-Id: <20261214-b4-ofd-seals-v1-13-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 13/13] selftests: test the seals of sockets
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Test that F_OFD_SEAL_ADDR and F_OFD_SEAL_SOCKOPT prevent what they should,
but nothing else, also with io_uring and with 32-bit system calls.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 tools/testing/selftests/ofd_seals/.gitignore  |   2 +
 tools/testing/selftests/ofd_seals/Makefile    |   2 +-
 tools/testing/selftests/ofd_seals/addr.c      | 366 ++++++++++++++
 tools/testing/selftests/ofd_seals/sock_util.h |  68 +++
 tools/testing/selftests/ofd_seals/sockopt.c   | 453 ++++++++++++++++++
 5 files changed, 890 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/ofd_seals/addr.c
 create mode 100644 tools/testing/selftests/ofd_seals/sock_util.h
 create mode 100644 tools/testing/selftests/ofd_seals/sockopt.c

diff --git a/tools/testing/selftests/ofd_seals/.gitignore b/tools/testing/selftests/ofd_seals/.gitignore
index 1c878f2a75b87..b7b575d5f09ba 100644
--- a/tools/testing/selftests/ofd_seals/.gitignore
+++ b/tools/testing/selftests/ofd_seals/.gitignore
@@ -1,7 +1,9 @@
 # SPDX-License-Identifier: GPL-2.0-only
+addr
 beneath
 flags
 ioctl
 meta
 reopen
 seals
+sockopt
diff --git a/tools/testing/selftests/ofd_seals/Makefile b/tools/testing/selftests/ofd_seals/Makefile
index 10b947ff8c4c4..889dfb3a4ffd5 100644
--- a/tools/testing/selftests/ofd_seals/Makefile
+++ b/tools/testing/selftests/ofd_seals/Makefile
@@ -2,6 +2,6 @@
 CFLAGS += -Wall -O2 -g $(KHDR_INCLUDES)
 
 TEST_GEN_PROGS := $(patsubst %.c,%,$(wildcard *.c))
-LOCAL_HDRS += ofd_seals_test.h ../filesystems/wrappers.h
+LOCAL_HDRS += ofd_seals_test.h sock_util.h ../filesystems/wrappers.h
 
 include ../lib.mk
diff --git a/tools/testing/selftests/ofd_seals/addr.c b/tools/testing/selftests/ofd_seals/addr.c
new file mode 100644
index 0000000000000..efc537dc593b0
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/addr.c
@@ -0,0 +1,366 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * F_OFD_SEAL_ADDR: a sealed socket stays bound and connected where it is.
+ * bind(), connect(), listen() and a send that names an address fail with
+ * EPERM, for everybody who holds the open file, and a listener cannot be shut
+ * down. Sending, receiving and accepting go on, and what accept() returns is
+ * sealed the same way.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <stdint.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/socket.h>
+#include "../kselftest_harness.h"
+#include "ofd_seals_test.h"
+#include "sock_util.h"
+
+/* A TCP listener, a client connected to it, and the connection it accepted. */
+FIXTURE(tcp)
+{
+	struct sockaddr_in sin;
+	int lfd, cfd, afd;
+};
+
+FIXTURE_SETUP(tcp)
+{
+	self->afd = -1;
+	self->lfd = bound_socket(SOCK_STREAM, &self->sin);
+	ASSERT_LE(0, self->lfd);
+	ASSERT_EQ(0, listen(self->lfd, 8));
+	self->cfd = socket(AF_INET, SOCK_STREAM, 0);
+	ASSERT_LE(0, self->cfd);
+	ASSERT_EQ(0, connect(self->cfd, (struct sockaddr *)&self->sin,
+			     sizeof(self->sin)));
+}
+
+FIXTURE_TEARDOWN(tcp)
+{
+	if (self->afd >= 0)
+		close(self->afd);
+	close(self->cfd);
+	close(self->lfd);
+}
+
+static int try_bind(int fd)
+{
+	struct sockaddr_in sin;
+
+	loopback(&sin, 0);
+	return bind(fd, (struct sockaddr *)&sin, sizeof(sin)) ? errno : 0;
+}
+
+static int try_unconnect(int fd)
+{
+	struct sockaddr sa = { .sa_family = AF_UNSPEC };
+
+	return connect(fd, &sa, sizeof(sa)) ? errno : 0;
+}
+
+TEST_F(tcp, listener)
+{
+	struct sockaddr_in sin;
+	socklen_t len = sizeof(sin);
+	int seals, one = 1;
+
+	/* Works before: to listen again only sets the backlog. */
+	ASSERT_EQ(0, listen(self->lfd, 4));
+	ASSERT_EQ(0, seal(self->lfd, F_OFD_SEAL_ADDR));
+
+	EXPECT_EQ(EPERM, try_bind(self->lfd));
+	EXPECT_EQ(-1, listen(self->lfd, 4));
+	EXPECT_EQ(EPERM, errno);
+	loopback(&sin, 9);
+	EXPECT_EQ(-1, connect(self->lfd, (struct sockaddr *)&sin, sizeof(sin)));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(EPERM, try_unconnect(self->lfd));
+	EXPECT_EQ(-1, shutdown(self->lfd, SHUT_RD));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, shutdown(self->lfd, SHUT_RDWR));
+	EXPECT_EQ(EPERM, errno);
+
+	/* Still a listener, and what it is used for goes on. */
+	EXPECT_EQ(0, getsockname(self->lfd, (struct sockaddr *)&sin, &len));
+	EXPECT_EQ(self->sin.sin_port, sin.sin_port);
+	self->afd = accept(self->lfd, NULL, NULL);
+	ASSERT_LE(0, self->afd);
+
+	/* The connection got this seal, the one that comes with any, no other. */
+	seals = seals_of(self->afd);
+	ASSERT_LE(0, seals);
+	EXPECT_EQ(F_OFD_SEAL_ADDR | F_OFD_SEAL_REOPEN, seals);
+	EXPECT_EQ(EPERM, try_unconnect(self->afd));
+	EXPECT_EQ(EPERM, try_bind(self->afd));
+	EXPECT_EQ(0, setsockopt(self->afd, IPPROTO_TCP, TCP_NODELAY, &one,
+				sizeof(one)));
+	EXPECT_EQ(1, send(self->afd, "a", 1, 0));
+	EXPECT_EQ(0, shutdown(self->afd, SHUT_WR));
+}
+
+TEST_F(tcp, listener_not_sealed)
+{
+	/* Without the seal none of this is new, and accept() adds nothing. */
+	self->afd = accept(self->lfd, NULL, NULL);
+	ASSERT_LE(0, self->afd);
+	EXPECT_EQ(0, seals_of(self->afd));
+	EXPECT_EQ(0, try_unconnect(self->afd));
+	EXPECT_EQ(0, shutdown(self->lfd, SHUT_RD));
+}
+
+TEST_F(tcp, connection)
+{
+	struct sockaddr_in sin;
+	socklen_t len = sizeof(sin);
+	struct iovec iov = { .iov_base = "c", .iov_len = 1 };
+	struct msghdr msg = { .msg_iov = &iov, .msg_iovlen = 1 };
+	char c;
+
+	self->afd = accept(self->lfd, NULL, NULL);
+	ASSERT_LE(0, self->afd);
+	/* TCP ignores the address of a send on a connection. */
+	ASSERT_EQ(1, sendto(self->cfd, "a", 1, 0, (struct sockaddr *)&self->sin,
+			    sizeof(self->sin)));
+	ASSERT_EQ(0, seal(self->cfd, F_OFD_SEAL_ADDR));
+
+	EXPECT_EQ(EPERM, try_unconnect(self->cfd));
+	EXPECT_EQ(EPERM, try_bind(self->cfd));
+	EXPECT_EQ(-1, sendto(self->cfd, "b", 1, 0, (struct sockaddr *)&self->sin,
+			     sizeof(self->sin)));
+	EXPECT_EQ(EPERM, errno);
+	msg.msg_name = &self->sin;
+	msg.msg_namelen = sizeof(self->sin);
+	EXPECT_EQ(-1, sendmsg(self->cfd, &msg, 0));
+	EXPECT_EQ(EPERM, errno);
+
+	/* An address of no length is no address. */
+	EXPECT_EQ(1, sendto(self->cfd, "b", 1, 0, (struct sockaddr *)&self->sin, 0));
+	msg.msg_name = NULL;
+	msg.msg_namelen = 0;
+	EXPECT_EQ(1, sendmsg(self->cfd, &msg, 0));
+	EXPECT_EQ(1, write(self->cfd, "d", 1));
+	EXPECT_EQ(1, recv(self->afd, &c, 1, 0));
+	EXPECT_EQ('a', c);
+	EXPECT_EQ(0, getpeername(self->cfd, (struct sockaddr *)&sin, &len));
+	EXPECT_EQ(self->sin.sin_port, sin.sin_port);
+	/* A connection may be closed by halves. */
+	EXPECT_EQ(0, shutdown(self->cfd, SHUT_WR));
+}
+
+TEST_F(tcp, every_holder)
+{
+	int fd = socket(AF_INET, SOCK_STREAM, 0), copy;
+
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_ADDR));
+	copy = dup(fd);
+	ASSERT_LE(0, copy);
+	EXPECT_EQ(EPERM, try_bind(copy));
+	close(copy);
+	copy = pass_fd(fd);
+	ASSERT_LE(0, copy);
+	EXPECT_EQ(EPERM, try_bind(copy));
+	EXPECT_EQ(F_OFD_SEAL_ADDR | F_OFD_SEAL_REOPEN, seals_of(copy));
+	close(copy);
+	EXPECT_EQ(EPERM, in_child(try_bind, fd));
+	/* Not set up and sealed, the socket is of no use, which is the point. */
+	EXPECT_EQ(-1, listen(fd, 1));
+	EXPECT_EQ(EPERM, errno);
+	close(fd);
+}
+
+TEST(udp_connected)
+{
+	struct sockaddr_in to, other;
+	struct mmsghdr mm[2];
+	struct iovec iov = { .iov_base = "u", .iov_len = 1 };
+	int rfd, ofd, fd;
+	char c;
+
+	rfd = bound_socket(SOCK_DGRAM, &to);
+	ofd = bound_socket(SOCK_DGRAM, &other);
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	ASSERT_LE(0, rfd);
+	ASSERT_LE(0, ofd);
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, connect(fd, (struct sockaddr *)&to, sizeof(to)));
+	/* Before: an address on a send goes over the connection. */
+	ASSERT_EQ(1, sendto(fd, "o", 1, 0, (struct sockaddr *)&other, sizeof(other)));
+	ASSERT_EQ(1, recv(ofd, &c, 1, 0));
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_ADDR));
+
+	EXPECT_EQ(-1, sendto(fd, "o", 1, 0, (struct sockaddr *)&other, sizeof(other)));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, connect(fd, (struct sockaddr *)&other, sizeof(other)));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(EPERM, try_unconnect(fd));
+	memset(mm, 0, sizeof(mm));
+	mm[0].msg_hdr.msg_iov = &iov;
+	mm[0].msg_hdr.msg_iovlen = 1;
+	mm[0].msg_hdr.msg_name = &other;
+	mm[0].msg_hdr.msg_namelen = sizeof(other);
+	mm[1] = mm[0];
+	EXPECT_EQ(-1, sendmmsg(fd, mm, 2, 0));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, recv(ofd, &c, 1, MSG_DONTWAIT));
+
+	EXPECT_EQ(1, send(fd, "t", 1, 0));
+	EXPECT_EQ(1, recv(rfd, &c, 1, 0));
+	EXPECT_EQ('t', c);
+	close(fd);
+	close(ofd);
+	close(rfd);
+}
+
+TEST(udp_server_cannot_answer)
+{
+	struct sockaddr_in sin, from;
+	socklen_t len = sizeof(from);
+	int sfd, cfd;
+	char c;
+
+	/* The limit that the documentation states: no address, so no reply. */
+	sfd = bound_socket(SOCK_DGRAM, &sin);
+	cfd = socket(AF_INET, SOCK_DGRAM, 0);
+	ASSERT_LE(0, sfd);
+	ASSERT_LE(0, cfd);
+	ASSERT_EQ(0, seal(sfd, F_OFD_SEAL_ADDR));
+	ASSERT_EQ(1, sendto(cfd, "q", 1, 0, (struct sockaddr *)&sin, sizeof(sin)));
+	EXPECT_EQ(1, recvfrom(sfd, &c, 1, 0, (struct sockaddr *)&from, &len));
+	EXPECT_EQ(-1, sendto(sfd, "r", 1, 0, (struct sockaddr *)&from, len));
+	EXPECT_EQ(EPERM, errno);
+	close(cfd);
+	close(sfd);
+}
+
+TEST(unix_datagram)
+{
+	struct sockaddr_un sun = { .sun_family = AF_UNIX };
+	int sv[2], fd;
+	char c;
+
+	/* An abstract name, so nothing is left in a directory. */
+	snprintf(sun.sun_path + 1, sizeof(sun.sun_path) - 1, "ofd-seals-%d",
+		 getpid());
+	fd = socket(AF_UNIX, SOCK_DGRAM, 0);
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, bind(fd, (struct sockaddr *)&sun,
+			  offsetof(struct sockaddr_un, sun_path) + 1 +
+			  strlen(sun.sun_path + 1)));
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_DGRAM, 0, sv));
+	ASSERT_EQ(0, seal(sv[0], F_OFD_SEAL_ADDR));
+	EXPECT_EQ(-1, sendto(sv[0], "n", 1, 0, (struct sockaddr *)&sun,
+			     offsetof(struct sockaddr_un, sun_path) + 1 +
+			     strlen(sun.sun_path + 1)));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(1, send(sv[0], "p", 1, 0));
+	EXPECT_EQ(1, recv(sv[1], &c, 1, 0));
+	EXPECT_EQ('p', c);
+	close(sv[0]);
+	close(sv[1]);
+	close(fd);
+}
+
+TEST(io_uring)
+{
+	struct sockaddr_in sin, to;
+	struct io_uring_sqe sqe;
+	struct ring ring;
+	int fd, rfd;
+
+	if (ring_init(&ring))
+		SKIP(return, "no io_uring: %s", strerror(errno));
+	rfd = bound_socket(SOCK_DGRAM, &to);
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	ASSERT_LE(0, rfd);
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_ADDR));
+
+	memset(&sqe, 0, sizeof(sqe));
+	sqe.opcode = IORING_OP_CONNECT;
+	sqe.fd = fd;
+	sqe.addr = (unsigned long)&to;
+	sqe.off = sizeof(to);
+	EXPECT_EQ(-EPERM, ring_run_sqe(&ring, &sqe));
+
+	loopback(&sin, 0);
+	memset(&sqe, 0, sizeof(sqe));
+	sqe.opcode = IORING_OP_BIND;
+	sqe.fd = fd;
+	sqe.addr = (unsigned long)&sin;
+	sqe.addr2 = sizeof(sin);
+	EXPECT_EQ(-EPERM, ring_run_sqe(&ring, &sqe));
+
+	memset(&sqe, 0, sizeof(sqe));
+	sqe.opcode = IORING_OP_LISTEN;
+	sqe.fd = fd;
+	sqe.len = 1;
+	EXPECT_EQ(-EPERM, ring_run_sqe(&ring, &sqe));
+
+	/* A send that names an address: addr2 and addr_len carry it. */
+	memset(&sqe, 0, sizeof(sqe));
+	sqe.opcode = IORING_OP_SEND;
+	sqe.fd = fd;
+	sqe.addr = (unsigned long)"s";
+	sqe.len = 1;
+	sqe.addr2 = (unsigned long)&to;
+	sqe.addr_len = sizeof(to);
+	EXPECT_EQ(-EPERM, ring_run_sqe(&ring, &sqe));
+	close(fd);
+	close(rfd);
+	close(ring.fd);
+}
+
+TEST(io_uring_accept)
+{
+	struct sockaddr_in sin;
+	struct io_uring_sqe sqe;
+	struct ring ring;
+	int lfd, cfd, afd;
+
+	if (ring_init(&ring))
+		SKIP(return, "no io_uring: %s", strerror(errno));
+	lfd = bound_socket(SOCK_STREAM, &sin);
+	ASSERT_LE(0, lfd);
+	ASSERT_EQ(0, listen(lfd, 1));
+	ASSERT_EQ(0, seal(lfd, F_OFD_SEAL_ADDR));
+	cfd = socket(AF_INET, SOCK_STREAM, 0);
+	ASSERT_LE(0, cfd);
+	ASSERT_EQ(0, connect(cfd, (struct sockaddr *)&sin, sizeof(sin)));
+	memset(&sqe, 0, sizeof(sqe));
+	sqe.opcode = IORING_OP_ACCEPT;
+	sqe.fd = lfd;
+	afd = ring_run_sqe(&ring, &sqe);
+	ASSERT_LE(0, afd);
+	EXPECT_EQ(F_OFD_SEAL_ADDR | F_OFD_SEAL_REOPEN, seals_of(afd));
+	close(afd);
+	close(cfd);
+	close(lfd);
+	close(ring.fd);
+}
+
+#ifdef __x86_64__
+TEST(compat_entry)
+{
+	struct sockaddr_in *sin = low_page();
+	int fd;
+	long ret;
+
+	ASSERT_NE(NULL, sin);
+	fd = socket(AF_INET, SOCK_STREAM, 0);
+	ASSERT_LE(0, fd);
+	loopback(sin, 0);
+	if (int80_works() != 1)
+		SKIP(return, "no 32-bit system calls on this kernel");
+	ret = int80_5(I386_NR_listen, fd, 1, 0, 0, 0);
+	ASSERT_EQ(0, ret);
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_ADDR));
+	EXPECT_EQ(-EPERM, int80_5(I386_NR_listen, fd, 1, 0, 0, 0));
+	EXPECT_EQ(-EPERM, int80_5(I386_NR_bind, fd, (long)sin, sizeof(*sin), 0, 0));
+	EXPECT_EQ(-EPERM, int80_5(I386_NR_connect, fd, (long)sin, sizeof(*sin), 0, 0));
+	close(fd);
+}
+#endif
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/ofd_seals/sock_util.h b/tools/testing/selftests/ofd_seals/sock_util.h
new file mode 100644
index 0000000000000..3165f6d997a34
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/sock_util.h
@@ -0,0 +1,68 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * What the programs for the two socket seals share beyond ofd_seals_test.h:
+ * sockets on loopback, a call made in a child, and one io_uring request that
+ * was filled in elsewhere. Include it after ofd_seals_test.h.
+ */
+#ifndef OFD_SEALS_SOCK_UTIL_H
+#define OFD_SEALS_SOCK_UTIL_H
+
+#include <arpa/inet.h>
+#include <netinet/in.h>
+#include <netinet/tcp.h>
+#include <sys/un.h>
+
+static inline void loopback(struct sockaddr_in *sin, unsigned short port)
+{
+	memset(sin, 0, sizeof(*sin));
+	sin->sin_family = AF_INET;
+	sin->sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+	sin->sin_port = htons(port);
+}
+
+/* A socket of @type bound to a port of loopback that the kernel picks. */
+static inline int bound_socket(int type, struct sockaddr_in *sin)
+{
+	socklen_t len = sizeof(*sin);
+	int fd = socket(AF_INET, type, 0);
+
+	if (fd < 0)
+		return -1;
+	loopback(sin, 0);
+	if (bind(fd, (struct sockaddr *)sin, sizeof(*sin)) ||
+	    getsockname(fd, (struct sockaddr *)sin, &len)) {
+		close(fd);
+		return -1;
+	}
+	return fd;
+}
+
+/*
+ * Run @fn(@fd) in a child and return what it returned, which is an errno or 0.
+ * The child has its own table of descriptors, and the same open files.
+ */
+static inline int in_child(int (*fn)(int), int fd)
+{
+	int status;
+	pid_t pid = fork();
+
+	if (pid < 0)
+		return -1;
+	if (!pid)
+		_exit(fn(fd));
+	if (waitpid(pid, &status, 0) != pid || !WIFEXITED(status))
+		return -1;
+	return WEXITSTATUS(status);
+}
+
+/* Run the request in @sqe and return its result: what the call would return. */
+static inline int ring_run_sqe(struct ring *r, const struct io_uring_sqe *sqe)
+{
+	int res, err;
+
+	*ring_sqe(r) = *sqe;
+	err = ring_run(r, &res);
+	return err ? err : res;
+}
+
+#endif /* OFD_SEALS_SOCK_UTIL_H */
diff --git a/tools/testing/selftests/ofd_seals/sockopt.c b/tools/testing/selftests/ofd_seals/sockopt.c
new file mode 100644
index 0000000000000..adb67ed44332f
--- /dev/null
+++ b/tools/testing/selftests/ofd_seals/sockopt.c
@@ -0,0 +1,453 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * F_OFD_SEAL_SOCKOPT: a sealed socket is used as it was set up. setsockopt()
+ * fails with EPERM, and so does a sendmsg() whose control data sets an option
+ * for the one message, for everybody who holds the open file. getsockopt()
+ * goes on, and so does control data that carries something to the peer.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <stdint.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/socket.h>
+#include <sys/stat.h>
+#include <linux/filter.h>
+#include <netinet/udp.h>
+#include "../kselftest_harness.h"
+#include "ofd_seals_test.h"
+#include "sock_util.h"
+
+#ifndef SO_DEVMEM_DONTNEED
+#define SO_DEVMEM_DONTNEED	80
+#endif
+#ifndef UDP_SEGMENT
+#define UDP_SEGMENT		103
+#endif
+
+static int try_keepalive(int fd)
+{
+	int one = 1;
+
+	return setsockopt(fd, SOL_SOCKET, SO_KEEPALIVE, &one, sizeof(one)) ?
+	       errno : 0;
+}
+
+TEST(setsockopt_refused)
+{
+	struct sock_filter ret0 = { 0x06, 0, 0, 0 };
+	struct sock_fprog prog = { .len = 1, .filter = &ret0 };
+	int fd = socket(AF_INET, SOCK_STREAM, 0);
+	int one = 1, val = 0, big = 1 << 20;
+	socklen_t len = sizeof(val);
+
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, try_keepalive(fd));
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_SOCKOPT));
+
+	EXPECT_EQ(EPERM, try_keepalive(fd));
+	EXPECT_EQ(-1, setsockopt(fd, IPPROTO_TCP, TCP_NODELAY, &one, sizeof(one)));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, setsockopt(fd, SOL_SOCKET, SO_RCVBUF, &big, sizeof(big)));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, setsockopt(fd, IPPROTO_IP, IP_TOS, &one, sizeof(one)));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, setsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE, "lo", 3));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, setsockopt(fd, SOL_SOCKET, SO_ATTACH_FILTER, &prog,
+				 sizeof(prog)));
+	EXPECT_EQ(EPERM, errno);
+	/* Before anything looks at the value, so a bad one is EPERM too. */
+	EXPECT_EQ(-1, setsockopt(fd, SOL_SOCKET, SO_KEEPALIVE, NULL, 0));
+	EXPECT_EQ(EPERM, errno);
+
+	/* Reading goes on, and what was set stays. */
+	EXPECT_EQ(0, getsockopt(fd, SOL_SOCKET, SO_KEEPALIVE, &val, &len));
+	EXPECT_EQ(1, val);
+	/* This one only gives back what a receive took. Not ours to refuse. */
+	EXPECT_EQ(-1, setsockopt(fd, SOL_SOCKET, SO_DEVMEM_DONTNEED, &one, 1));
+	EXPECT_NE(EPERM, errno);
+	/* The seal says nothing of where the socket leads. */
+	EXPECT_EQ(0, listen(fd, 1));
+	close(fd);
+}
+
+/*
+ * The owner of a socket steers it as an option does: routing rules for a range
+ * of uids and who may share the port go by it. So it stays, also by a way to
+ * the socket that was opened before the seal and has no seals of its own.
+ */
+TEST(owner_stays)
+{
+	int fd = socket(AF_INET, SOCK_DGRAM, 0), path;
+	char link[64], old[64];
+	struct stat st;
+
+	ASSERT_LE(0, fd);
+	if (fchown(fd, 1, 1))
+		SKIP(return, "may not give a socket away: %s", strerror(errno));
+	snprintf(link, sizeof(link), "/proc/self/fd/%d", fd);
+	path = open(link, O_PATH);
+	ASSERT_LE(0, path);
+	snprintf(old, sizeof(old), "/proc/self/fd/%d", path);
+	ASSERT_EQ(0, chown(old, 2, 2));
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_SOCKOPT));
+
+	EXPECT_EQ(-1, fchown(fd, 3, -1));
+	EXPECT_EQ(EPERM, errno);
+	/* Naming the owner that it has is naming an owner. */
+	EXPECT_EQ(-1, fchown(fd, 2, -1));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, chown(link, 3, -1));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, chown(old, 3, -1));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, fchownat(path, "", 3, -1, AT_EMPTY_PATH));
+	EXPECT_EQ(EPERM, errno);
+	ASSERT_EQ(0, fstat(fd, &st));
+	EXPECT_EQ(2, st.st_uid);
+
+	/* The group steers nothing. That one is F_OFD_SEAL_META's. */
+	EXPECT_EQ(0, fchown(fd, -1, 3));
+	ASSERT_EQ(0, fstat(fd, &st));
+	EXPECT_EQ(2, st.st_uid);
+	EXPECT_EQ(3, st.st_gid);
+	close(path);
+	close(fd);
+}
+
+TEST(every_holder)
+{
+	int fd = socket(AF_INET, SOCK_DGRAM, 0), copy;
+
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_SOCKOPT));
+	copy = dup(fd);
+	ASSERT_LE(0, copy);
+	EXPECT_EQ(EPERM, try_keepalive(copy));
+	close(copy);
+	copy = pass_fd(fd);
+	ASSERT_LE(0, copy);
+	EXPECT_EQ(EPERM, try_keepalive(copy));
+	close(copy);
+	EXPECT_EQ(EPERM, in_child(try_keepalive, fd));
+	close(fd);
+}
+
+TEST(accepted_connection_is_free)
+{
+	struct sockaddr_in sin;
+	int lfd, cfd, afd;
+
+	lfd = bound_socket(SOCK_STREAM, &sin);
+	ASSERT_LE(0, lfd);
+	ASSERT_EQ(0, listen(lfd, 1));
+	ASSERT_EQ(0, seal(lfd, F_OFD_SEAL_SOCKOPT));
+	cfd = socket(AF_INET, SOCK_STREAM, 0);
+	ASSERT_LE(0, cfd);
+	ASSERT_EQ(0, connect(cfd, (struct sockaddr *)&sin, sizeof(sin)));
+	afd = accept(lfd, NULL, NULL);
+	ASSERT_LE(0, afd);
+	/* Whoever accepts opens the new file and sets it up. */
+	EXPECT_EQ(0, seals_of(afd));
+	EXPECT_EQ(0, try_keepalive(afd));
+	close(afd);
+	close(cfd);
+	close(lfd);
+}
+
+/* Send one byte on @fd with one piece of control data holding an int. */
+static int send_with_cmsg(int fd, int level, int type, int value,
+			  const struct sockaddr_in *to)
+{
+	union {
+		char buf[CMSG_SPACE(sizeof(int))];
+		struct cmsghdr align;
+	} u;
+	struct iovec iov = { .iov_base = "m", .iov_len = 1 };
+	struct msghdr msg = {
+		.msg_iov = &iov, .msg_iovlen = 1,
+		.msg_control = u.buf, .msg_controllen = sizeof(u.buf),
+		.msg_name = (void *)to, .msg_namelen = to ? sizeof(*to) : 0,
+	};
+	struct cmsghdr *cmsg;
+
+	memset(&u, 0, sizeof(u));
+	cmsg = CMSG_FIRSTHDR(&msg);
+	cmsg->cmsg_level = level;
+	cmsg->cmsg_type = type;
+	cmsg->cmsg_len = CMSG_LEN(sizeof(int));
+	memcpy(CMSG_DATA(cmsg), &value, sizeof(int));
+	return sendmsg(fd, &msg, 0) < 0 ? errno : 0;
+}
+
+TEST(control_data)
+{
+	struct sockaddr_in to;
+	struct in_pktinfo pi = { .ipi_ifindex = 1 };
+	union {
+		char buf[CMSG_SPACE(sizeof(pi))];
+		struct cmsghdr align;
+	} u;
+	struct iovec iov = { .iov_base = "m", .iov_len = 1 };
+	struct msghdr msg = {
+		.msg_iov = &iov, .msg_iovlen = 1,
+		.msg_control = u.buf, .msg_controllen = sizeof(u.buf),
+	};
+	struct cmsghdr *cmsg;
+	int rfd, fd;
+	char c;
+
+	rfd = bound_socket(SOCK_DGRAM, &to);
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	ASSERT_LE(0, rfd);
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, connect(fd, (struct sockaddr *)&to, sizeof(to)));
+	ASSERT_EQ(0, send_with_cmsg(fd, IPPROTO_IP, IP_TOS, 0x10, NULL));
+	ASSERT_EQ(1, recv(rfd, &c, 1, 0));
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_SOCKOPT));
+
+	EXPECT_EQ(EPERM, send_with_cmsg(fd, IPPROTO_IP, IP_TOS, 0x10, NULL));
+	EXPECT_EQ(EPERM, send_with_cmsg(fd, IPPROTO_IP, IP_TTL, 1, NULL));
+	EXPECT_EQ(EPERM, send_with_cmsg(fd, SOL_SOCKET, SO_MARK, 1, NULL));
+	EXPECT_EQ(EPERM, send_with_cmsg(fd, SOL_UDP, UDP_SEGMENT, 1, NULL));
+	/* A kind that nothing knows is refused as well: allowed ones are listed. */
+	EXPECT_EQ(EPERM, send_with_cmsg(fd, 0x7fff, 1, 1, NULL));
+	memset(&u, 0, sizeof(u));
+	cmsg = CMSG_FIRSTHDR(&msg);
+	cmsg->cmsg_level = IPPROTO_IP;
+	cmsg->cmsg_type = IP_PKTINFO;
+	cmsg->cmsg_len = CMSG_LEN(sizeof(pi));
+	memcpy(CMSG_DATA(cmsg), &pi, sizeof(pi));
+	EXPECT_EQ(-1, sendmsg(fd, &msg, 0));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(-1, recv(rfd, &c, 1, MSG_DONTWAIT));
+
+	/* Without control data, and with none of any length, a send goes on. */
+	EXPECT_EQ(1, send(fd, "s", 1, 0));
+	msg.msg_controllen = 0;
+	EXPECT_EQ(1, sendmsg(fd, &msg, 0));
+	EXPECT_EQ(1, recv(rfd, &c, 1, 0));
+	close(fd);
+	close(rfd);
+}
+
+TEST(sendmmsg_same_address)
+{
+	struct sockaddr_in to;
+	union {
+		char buf[CMSG_SPACE(sizeof(int))];
+		struct cmsghdr align;
+	} u;
+	struct iovec iov = { .iov_base = "m", .iov_len = 1 };
+	struct mmsghdr mm[2];
+	struct cmsghdr *cmsg;
+	int rfd, fd, tos = 0x10;
+
+	/*
+	 * sendmmsg() does not ask the security modules again for a message to
+	 * the address of the one before. The seal is asked each time.
+	 */
+	rfd = bound_socket(SOCK_DGRAM, &to);
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	ASSERT_LE(0, rfd);
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_SOCKOPT));
+	memset(mm, 0, sizeof(mm));
+	memset(&u, 0, sizeof(u));
+	mm[0].msg_hdr.msg_iov = &iov;
+	mm[0].msg_hdr.msg_iovlen = 1;
+	mm[0].msg_hdr.msg_name = &to;
+	mm[0].msg_hdr.msg_namelen = sizeof(to);
+	mm[1] = mm[0];
+	mm[1].msg_hdr.msg_control = u.buf;
+	mm[1].msg_hdr.msg_controllen = sizeof(u.buf);
+	cmsg = CMSG_FIRSTHDR(&mm[1].msg_hdr);
+	cmsg->cmsg_level = IPPROTO_IP;
+	cmsg->cmsg_type = IP_TOS;
+	cmsg->cmsg_len = CMSG_LEN(sizeof(int));
+	memcpy(CMSG_DATA(cmsg), &tos, sizeof(int));
+	/* The first goes out, the second is refused, so one was sent. */
+	EXPECT_EQ(1, sendmmsg(fd, mm, 2, 0));
+	close(fd);
+	close(rfd);
+}
+
+TEST(unix_rights_and_credentials)
+{
+	union {
+		char buf[CMSG_SPACE(sizeof(struct ucred))];
+		struct cmsghdr align;
+	} u;
+	struct ucred cred = { .pid = getpid(), .uid = getuid(), .gid = getgid() };
+	struct iovec iov = { .iov_base = "c", .iov_len = 1 };
+	struct msghdr msg = {
+		.msg_iov = &iov, .msg_iovlen = 1,
+		.msg_control = u.buf, .msg_controllen = sizeof(u.buf),
+	};
+	struct cmsghdr *cmsg;
+	int sv[2], copy;
+	char byte = 0;
+
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_DGRAM, 0, sv));
+	ASSERT_EQ(0, seal(sv[0], F_OFD_SEAL_SOCKOPT));
+	ASSERT_EQ(0, seal(sv[1], F_OFD_SEAL_SOCKOPT));
+	memset(&u, 0, sizeof(u));
+	cmsg = CMSG_FIRSTHDR(&msg);
+	cmsg->cmsg_level = SOL_SOCKET;
+	cmsg->cmsg_type = SCM_CREDENTIALS;
+	cmsg->cmsg_len = CMSG_LEN(sizeof(cred));
+	memcpy(CMSG_DATA(cmsg), &cred, sizeof(cred));
+	EXPECT_EQ(1, sendmsg(sv[0], &msg, 0));
+	close(sv[0]);
+	close(sv[1]);
+
+	/* pass_fd() sends a descriptor: do that over a sealed pair by hand. */
+	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_DGRAM, 0, sv));
+	ASSERT_EQ(0, seal(sv[0], F_OFD_SEAL_ALL));
+	memset(&u, 0, sizeof(u));
+	msg.msg_controllen = CMSG_SPACE(sizeof(int));
+	cmsg = CMSG_FIRSTHDR(&msg);
+	cmsg->cmsg_level = SOL_SOCKET;
+	cmsg->cmsg_type = SCM_RIGHTS;
+	cmsg->cmsg_len = CMSG_LEN(sizeof(int));
+	memcpy(CMSG_DATA(cmsg), &sv[1], sizeof(int));
+	EXPECT_EQ(1, sendmsg(sv[0], &msg, 0));
+	memset(&u, 0, sizeof(u));
+	msg.msg_controllen = sizeof(u.buf);
+	iov.iov_base = &byte;
+	EXPECT_EQ(1, recvmsg(sv[1], &msg, 0));
+	EXPECT_EQ('c', byte);
+	cmsg = CMSG_FIRSTHDR(&msg);
+	ASSERT_NE(NULL, cmsg);
+	EXPECT_EQ(SCM_RIGHTS, cmsg->cmsg_type);
+	memcpy(&copy, CMSG_DATA(cmsg), sizeof(int));
+	close(copy);
+	close(sv[0]);
+	close(sv[1]);
+}
+
+TEST(io_uring)
+{
+	struct io_uring_sqe sqe;
+	struct ring ring;
+	int fd, one = 1, res;
+
+	if (ring_init(&ring))
+		SKIP(return, "no io_uring: %s", strerror(errno));
+	fd = socket(AF_INET, SOCK_STREAM, 0);
+	ASSERT_LE(0, fd);
+	memset(&sqe, 0, sizeof(sqe));
+	sqe.opcode = IORING_OP_URING_CMD;
+	sqe.fd = fd;
+	sqe.cmd_op = SOCKET_URING_OP_SETSOCKOPT;
+	sqe.level = SOL_SOCKET;
+	sqe.optname = SO_KEEPALIVE;
+	sqe.optval = (unsigned long)&one;
+	sqe.optlen = sizeof(one);
+	res = ring_run_sqe(&ring, &sqe);
+	if (res == -EOPNOTSUPP || res == -EINVAL)
+		SKIP(return, "no setsockopt by io_uring: %d", res);
+	ASSERT_EQ(0, res);
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_SOCKOPT));
+	EXPECT_EQ(-EPERM, ring_run_sqe(&ring, &sqe));
+	close(fd);
+	close(ring.fd);
+}
+
+/* MSG_DONTROUTE is SO_DONTROUTE for one message. */
+TEST(dontroute_on_a_send)
+{
+	struct sockaddr_in to;
+	int rfd, fd;
+
+	rfd = bound_socket(SOCK_DGRAM, &to);
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	ASSERT_LE(0, rfd);
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, connect(fd, (struct sockaddr *)&to, sizeof(to)));
+	EXPECT_EQ(1, send(fd, "a", 1, MSG_DONTROUTE));
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_SOCKOPT));
+	EXPECT_EQ(-1, send(fd, "b", 1, MSG_DONTROUTE));
+	EXPECT_EQ(EPERM, errno);
+	EXPECT_EQ(1, send(fd, "c", 1, 0));
+	close(fd);
+	close(rfd);
+}
+
+#ifdef __x86_64__
+struct msghdr32 {
+	uint32_t name;
+	int32_t namelen;
+	uint32_t iov;
+	uint32_t iovlen;
+	uint32_t control;
+	uint32_t controllen;
+	uint32_t flags;
+};
+
+struct cmsghdr32 {
+	uint32_t len;
+	int32_t level;
+	int32_t type;
+	int32_t value;
+};
+
+struct iovec32 {
+	uint32_t base;
+	uint32_t len;
+};
+
+TEST(compat_entry)
+{
+	struct sockaddr_in to;
+	struct low {
+		struct msghdr32 msg;
+		struct cmsghdr32 cmsg;
+		struct iovec32 iov;
+		int one;
+		char byte;
+	} *low = low_page();
+	int rfd, fd;
+	long ret;
+
+	ASSERT_NE(NULL, low);
+	rfd = bound_socket(SOCK_DGRAM, &to);
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	ASSERT_LE(0, rfd);
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, connect(fd, (struct sockaddr *)&to, sizeof(to)));
+	low->one = 1;
+	low->byte = 'b';
+	low->iov.base = (unsigned long)&low->byte;
+	low->iov.len = 1;
+	low->cmsg.len = sizeof(low->cmsg);
+	low->cmsg.level = IPPROTO_IP;
+	low->cmsg.type = IP_TOS;
+	low->cmsg.value = 0x10;
+	low->msg.iov = (unsigned long)&low->iov;
+	low->msg.iovlen = 1;
+	low->msg.control = (unsigned long)&low->cmsg;
+	low->msg.controllen = sizeof(low->cmsg);
+
+	if (int80_works() != 1)
+		SKIP(return, "no 32-bit system calls on this kernel");
+	ret = int80_5(I386_NR_setsockopt, fd, SOL_SOCKET, SO_KEEPALIVE,
+		      (long)&low->one, sizeof(low->one));
+	ASSERT_EQ(0, ret);
+	ASSERT_EQ(1, int80_5(I386_NR_sendmsg, fd, (long)&low->msg, 0, 0, 0));
+	ASSERT_EQ(0, seal(fd, F_OFD_SEAL_SOCKOPT));
+	ret = int80_5(I386_NR_setsockopt, fd, SOL_SOCKET, SO_KEEPALIVE,
+		      (long)&low->one, sizeof(low->one));
+	EXPECT_EQ(-EPERM, ret);
+	EXPECT_EQ(-EPERM, int80_5(I386_NR_sendmsg, fd, (long)&low->msg, 0, 0, 0));
+	low->msg.control = 0;
+	low->msg.controllen = 0;
+	EXPECT_EQ(1, int80_5(I386_NR_sendmsg, fd, (long)&low->msg, 0, 0, 0));
+	close(fd);
+	close(rfd);
+}
+#endif
+
+TEST_HARNESS_MAIN
