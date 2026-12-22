Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926501;
	b=Pkfh/ik5QLtNUdI5aovmjsilZVOKtCB6+LSIrtCJiGABSnofRkcxaw7D/sQ0saco88RP
	 E8vzGksOEZ7DZE40uJ22FKVJ5hZuOpVb+mBNgikaZNAPr8wk0ORQDEdAhfssNWLYWs+Eu
	 Aodl31XppnDTxDXRBpOVfKc5LakqZDvLAYrzy8vaoxU57yN8hiaOyf/Fc0Fm+YmB7VJZk
	 7XPKc2fwwHWshP71usDTIRPXItn02kTfANx85SJ63zSr8MgulR8KQaEpf3fs4RJzRHjje
	 Bpi88hXKXbvPcfi5tta4VdSlVENhkhUhvab8ow9xUppLAuCIKxKrs/1SEXV8ZvEdwVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926501;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=lfdcg38uZmLeOM8rwBp3ZVQOBXWh/qUlKSUastnIFD0=;
	b=rt5tljbzZTeNkxTRbLGS9jWEGNpr3sZJa3zOZ8lsd0Kz5WJnmU8MP69iSdQTqdX/dd8K
	 RyiRWStsMLgoqh+xJKOps+BA7+RuXhwJ9fLDely2FYCiw/PbgyKzPNtdHjW/LMNV06YkO
	 voyd/l+HbtIUzdTG1Tu5P4KqiI9plPMjbPd3fI4bcoAW0WgN3K7a/0eru5+rAH/MfqhOF
	 Uwak3dlON6XPKnftbv83olJWBQ7uyosgigvLof5GWl3k0SkTwqWfNaqgu1S7K0RzCn+EC
	 H8W2ahWJ0Tl1je34Lq/klejzO6oiWLZX4qrIPmioNXzYCuto5QC1UwNh/8MLD2Z44gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=JohnEricson.me;
	spf=pass smtp.mailfrom=JohnEricson.me;
	dkim=pass header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=KBhxdCFm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DGLg8Yhb;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A314E606A68C
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 08:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A314E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=KBhxdCFm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DGLg8Yhb
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 121D61D00083
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 03:01:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 03:01:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=johnericson.me;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797926494; x=
	1798012894; bh=lfdcg38uZmLeOM8rwBp3ZVQOBXWh/qUlKSUastnIFD0=; b=K
	BhxdCFmUY6oUqQxxcMbdmgwoqD8s50dZSRQ7wT7BrMOJxRW47QbJv6DW1iawS5+a
	pnFNnGWGCoBwYZ4csfAmzsHZdckijWEa3WQobYV4xadCnsYqOjCWS2+4QdnJrT7R
	Qk7slz4/KobnOh8EMNoMXl4u8PEo6HbR6TTFujoRzFaNPusdcM9Dvm+pbUpSnRQD
	MHopeA/5Ync/6j95ZIa9JyIYcslSU64unnugbRJ76pytWYE9GzmecO0zQeT66lk9
	NgmYYNx0dOTVfr1dUZR07BC4INrLxsK64KorCqKVqow6Edgze6pSdEGxKQK9Fa31
	pwirnSz72xLLCYJXx3Skw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797926494; x=1798012894; bh=l
	fdcg38uZmLeOM8rwBp3ZVQOBXWh/qUlKSUastnIFD0=; b=DGLg8YhbRZiTDaNtb
	TkhV2cX/jzSTDUrOHE2Qs56IbeyuYSfoUEeGrKIJFvVIulgtoRgrDmwkCz/EFR/f
	JKH0mPuDGOL6PFN0KwEm3/O3+W96f/psYAEPkQS/xYT10Mm8ExpgVqCj4E9RjL4r
	RWUokfWne9Ar+B5QSgbRm17SJoktYt/99WiIbsTtircwSBEW/OSVA6Oerrqqx2wB
	tlMsmTbJc+pFtu3wlrqdSGK3CQMLa+0VJ1nHGTtYlwZQXSps3J4hWEto1Ujdy+Rk
	RJbMFeI64WlMQAEaUYFhdC413ORgXHTDrMpErNdXpsOxRR2VmmQ+NaY35e7+REaV
	twU2g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=johnericson.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797926494; d=johnericson.me;
	mf=PG1haWxASm9obkVyaWNzb24ubWU+;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Rlq/QU03eahYAJ2VGxpJiY+IMw/eL+zC/DKKFSNQrCkPfjM
	cRJFO9LggFeGUAh82/50xPeOxgSxXZryUZFqHXDvITkoj8EA7JZY+An6oEMZgv1G
	70qkYwWK3Rmg1JZOB6nfcp9GWliCLhBmpj4bgAvxNwFGwZHIOjy7ZAi0p9VPAK7W
	Nt+GJjOZcBn8yEaTbef+yJhBp1tn4HZ8Kqr9Vhz4DiFgBk7a1mz7zifanAwpdj7q
	R1u5Z6PJZjDfnTlJwb/zIXvXELEkxm2zLRUAUutwNTfNq9g9gjkE5izocZFZFc0t
	vIaSp3l12XWcGNxmipKgPWeW0W1v6IWFgs6eYhQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bTR4MbwTJfduLHnl2rMtTh/0K5JylEFKzrQslbweqC8=:BTnX/p7n2cuiddHTFOZikVReWqysGG0z7PNMALeku8Q=;
X-ME-Sender: <xms:Xi4qawtigt-QikeO6Qi7UYJhFsZD5B4HUNTzVAiVXlL9HKNGKez5qw>
    <xme:Xi4qa0QG3t4LRx9fNi6bGCazaPLXvpeNQNFnBF4DS1cdOvcv8FJVjHALnS-bQqtLT
    ItfaLuApbyh9zRl7nd7Ye-iLm2MeXCtVqCO6Bo-C7JHrkxrcNgbdM-_>
X-ME-Received: <xmr:Xi4qa0tZZ_pJIN74-i9zUZcDbzUWvBoRfGj6d-dFO7GCwOwtkIL0dtU7X87j1OetW6qyGPRicNyyBQbe7XS9LNwLqu1_6siXlqX5gg>
X-ME-Proxy-Cause: dmFkZTFD1qY1If6p/6aCI8IIDx33ObVUXCiU5FWw/MySnElomqGixKUeQzfQSGyq0UkEbH
    Vqncgfx2BSHvrxeqRi+h8SifkKxhbfon7TaIMSns8Zv/bne5hD8zRLLQKlhFJA9vteqixB
    7VHeyYqgZSxkT15b4Ay8bLZAUX4D+5fhexFENlw2o/JIeF4N5BkNPjvjXKHgjhZBRNzU4e
    M+K6R0na36ExM6rDoigHVIKtzlKkfTRJ6UDUMIq6BxgVJKO0vPkk0gzORvktzW8CDD5Ddf
    PdXsgpeBt7D44jpvk6HohlYNOjSWCF/jcuP7wPyh5pE6x3ozfZni+w78sdj9aoCVRNUnLD
    zcgy68Kw/ahm3LNQgS6GBXBzrtrEUI8M72nUHG3QBcnX+he9lYWHSWxrg/B/s5AP37tZst
    kbxSq1azQxNJFb8+IIpVldwFaKxg7/ZVPwaAk4om/26vaJ1Ygk6iW50GiVQLk5dvfRrL/Y
    Gm2lDFZyntnZX1IUDye7ZVZ5UhVTn1X6xy70E+CRAKRjfZt5jNuY66TTabodb7pvxxDBq9
    iIA1+ZPT3CYBleIBzq48VN+BH2IMrakN9VL2nWtAI4Dqv1P3xjdn5QwgwDCGr2Ycl2Cm15
    bgsyM/NEAJ44v76MjiyAyU63GaxfeKlrYdWXVIVUV12kyvy5svOfCWReJ5dA
X-ME-Proxy: <xmx:Xi4qa2AyYOvEaWKrk1hZe25x3fLpBJnAAcH7FOZLI2lQSzaKOsKUqg>
    <xmx:Xi4qa1M2aHWscuAztmov-FtHEmT3C1ZqJB0ijM9jS196G_I4G5467A>
    <xmx:Xi4qa50boA8mVaCloRALBpy7AOU829cUS2YC1hmAKap_PCo1LEm4wQ>
    <xmx:Xi4qa44MdyV5pDZrOCJyG2BurytCjd5XrdXuH_AFn38oMkv0HnkeQg>
    <xmx:Xi4qaw3CGBwtaILW2ZovmeDmMCWYcUe6QrBy88TvWlXk4cfIy3hxZEKa>
Feedback-ID: ieb4144f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 03:01:33 -0500 (EST)
From: John Ericson <mail@JohnEricson.me>
To: Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Cc: Ian Kent <raven@themaw.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Alexander Aring <alex.aring@gmail.com>,
	autofs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Andy Lutomirski <luto@kernel.org>,
	Jann Horn <jannh@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	David Laight <david.laight.linux@gmail.com>,
	Li Chen <me@linux.beauty>,
	Farid Zakaria <farid.m.zakaria@gmail.com>,
	Sergei Zimmerman <sergei@zimmerman.foo>,
	linux-api@vger.kernel.org,
	John Ericson <mail@JohnEricson.me>
Subject: [RFC PATCH] man/man2/setns.2: Document FD_NULL_NS
Date: Tue, 22 Dec 2026 03:00:27 -0500
Message-ID: <20261222080027.3214231-1-mail@JohnEricson.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
References: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

setns(FD_NULL_NS, CLONE_NEWNS) moves the caller into the null mount
namespace, with root and cwd on failfs. This exact command, and the
concept of "not being in a mount namespace" are both described within.

The intent is that there will be more types of namespaces for which a
process doesn't need to be in a namespace of that type, in the future. The
docs are structured with this intent in mind.

Signed-off-by: John Ericson <mail@JohnEricson.me>
---
 man/man2/setns.2 | 181 ++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 180 insertions(+), 1 deletion(-)

diff --git a/man/man2/setns.2 b/man/man2/setns.2
index 9e9315b38..81162217d 100644
--- a/man/man2/setns.2
+++ b/man/man2/setns.2
@@ -34,6 +34,10 @@ directory (or a bind mount to such a link);
 .IP \[bu]
 a PID file descriptor (see
 .BR pidfd_open (2)).
+.IP \[bu]
+the special value
+.B FD_NULL_NS
+(since Linux 7.6).
 .P
 The
 .I nstype
@@ -149,6 +153,72 @@ setns(fd, CLONE_NEWUSER | CLONE_NEWNET | CLONE_NEWUTS);
 .EE
 .in
 .\"
+.SS fd is FD_NULL_NS
+Since Linux 7.6,
+.\" commit: nsproxy: let setns() enter the null mount namespace
+.I fd
+may be the special value
+.BR FD_NULL_NS ,
+which refers to the absence of a namespace.
+In this usage,
+.BR setns ()
+.I unsets
+the calling thread's
+.I nstype
+namespace,
+removing the thread from the namespace of that type it was in before,
+if it was in one.
+Threads not in any namespace of a given type
+are as isolated from each other
+as they are from threads in some namespace of that type.
+For such a thread,
+the corresponding
+.B CLONE_NEW*
+flag of
+.BR clone (2)
+and
+.BR unshare (2)
+has its usual requirements and side effects, but no main effect.
+It leaves the thread (or the new child)
+not in any namespace of that type,
+because there is no namespace to either clone or share in that case.
+.P
+.B FD_NULL_NS
+must be paired with an
+.I nstype
+that explicitly names the type of namespace to be unset.
+An argument of 0 is rejected,
+because
+.B FD_NULL_NS
+does not refer to any type of namespace in particular,
+so there is no type to infer.
+Currently, only
+.B CLONE_NEWNS
+is supported,
+but the intent is to support more types in the future.
+.P
+As an example of
+.B FD_NULL_NS
+usage,
+the following unsets the mount namespace of the calling thread,
+without needing
+.B CAP_SYS_CHROOT
+(see
+.I "Not in any mount namespace"
+below):
+.P
+.in +4n
+.EX
+prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
+setns(FD_NULL_NS, CLONE_NEWNS);
+.EE
+.in
+.P
+The meaning of not being in any namespace varies per type.
+It is therefore described under
+.I "Details for specific namespace types"
+below for each namespace type that supports it.
+.\"
 .SS Details for specific namespace types
 Note the following details and restrictions when reassociating with
 specific namespace types:
@@ -195,18 +265,99 @@ and
 capabilities in its own user namespace and
 .B CAP_SYS_ADMIN
 in the user namespace that owns the target mount namespace.
+If the caller also joins a user namespace in the same call
+(by specifying both
+.B CLONE_NEWUSER
+and
+.B CLONE_NEWNS
+with a PID file descriptor),
+.\" See kernel/nsproxy.c:validate_nsset()
+the caller's own user namespace
+(and not the one that owns the target mount namespace)
+is the one joined.
 .IP
-A process can't join a new mount namespace if it is sharing
+A process can't join a new mount namespace,
+or leave its mount namespace,
+if it is sharing
 filesystem-related attributes
 (the attributes whose sharing is controlled by the
 .BR clone (2)
 .B CLONE_FS
 flag) with another process.
 .\" Above check is in fs/namespace.c:mntns_install() [3.8 source]
+.\" and, for leaving it, fs/namespace.c:mntns_install_null()
+.IP
+.\" See fs/namespace.c:mntns_install()
+Joining a mount namespace resets the caller's root directory
+and current working directory to the root of that namespace.
+This is only where they start:
+as usual, they may later be changed with
+.BR chroot (2)
+or
+.BR fchroot (),
+and
+.BR chdir (2)
+or
+.BR fchdir (2).
 .IP
 See
 .BR user_namespaces (7)
 for details on the interaction of user namespaces and mount namespaces.
+.RS
+.TP
+Not in any mount namespace
+A thread not in any mount namespace has no mount tree
+and can never change mount state, regardless of its capabilities.
+.IP
+When a thread leaves its mount namespace,
+its root directory and current working directory are reset
+to the root of
+.IR failfs ,
+on which every lookup fails,
+even if the thread was already not in any mount namespace.
+Without
+.BR CAP_SYS_CHROOT ,
+this is allowed under
+.I no_new_privs
+(see
+.BR PR_SET_NO_NEW_PRIVS (2const))
+when not in a
+.BR chroot (2).
+A root directory that is already
+.I failfs
+does not count as being in a
+.BR chroot (2)
+for this purpose.
+.IP
+.\" See fs/namespace.c:mntns_install_null()
+.B CAP_SYS_CHROOT
+is checked in the same user namespace
+as when joining a mount namespace.
+.IP
+When a thread not in any mount namespace calls
+.BR execve (2),
+set-user-ID and set-group-ID mode bits and file capabilities are ignored.
+This is actually not a special case,
+but follows from the general rule that they are ignored
+for any file on a mount
+outside the mount namespace of the caller.
+.IP
+.\" See fs/namespace.c:copy_mnt_ns()
+Such a thread can't create an empty mount namespace either,
+since that contains a copy of the root mount
+of the current mount namespace
+(an empty, immutable directory),
+and there is no current root mount in this case.
+Concretely,
+.B CLONE_EMPTY_MNTNS
+and
+.B UNSHARE_EMPTY_MNTNS
+fail with the error
+.BR EPERM .
+.IP
+Joining, via a PID file descriptor, the mount namespace of a thread
+not in any instead removes the caller from its own to match.
+.RE
 .TP
 PID namespaces
 In order to reassociate itself with a new PID namespace,
@@ -305,6 +456,23 @@ is a PID file descriptor and
 .I nstype
 is invalid (e.g., it is 0).
 .TP
+.B EINVAL
+.I fd
+is
+.B FD_NULL_NS
+and
+.I nstype
+is not
+.BR CLONE_NEWNS .
+.TP
+.B EINVAL
+.I fd
+is
+.B FD_NULL_NS
+and the caller shares filesystem
+.RB ( CLONE_FS )
+state with other processes.
+.TP
 .B ENOMEM
 Cannot allocate sufficient memory to change the specified namespace.
 .TP
@@ -312,6 +480,17 @@ Cannot allocate sufficient memory to change the specified namespace.
 The calling thread did not have the required capability
 for this operation.
 .TP
+.B EPERM
+.I fd
+is
+.BR FD_NULL_NS ,
+the caller lacks
+.BR CAP_SYS_CHROOT ,
+and either it has not set
+.I no_new_privs
+or its root directory is neither the root of its mount namespace nor on
+.IR failfs .
+.TP
 .B ESRCH
 .I fd
 is a PID file descriptor but the process it refers to no longer exists
-- 
2.56.1

