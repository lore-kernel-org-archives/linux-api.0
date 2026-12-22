Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926247;
	b=qbnyMzuezg09cNhHrWugb89wFGRBRb6Ym6RD1x4cd7mU9rtnDZyO4ZxfNXLaNJk4LzzA
	 kgeDBN9eJYCSC1quB7337MpeMc8ujkGfCTOP4XynlS8tuXvqgp5nrq8kgdktEv5yj9Ej9
	 SyQ7+Ga55VE+Ipwce/hqKUDbA+LHcM4UcJf4xYB6WbA+OpsAQGrox613lSJR056aRzgAI
	 kgP0FeB02nyE2ePKptwdl51rGc8cnfAJg3anpt+v31VhAO75373O39zO4pNoK50JFUJOI
	 jx0ULucvbKPc3umeFdVgqKVESyY/GJDtCavyJybTvnLVcByRerxUCYqXf/+sRZb4joA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926247;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dUx9dfePjhQZN7FRJRHzpaRH4ofBz7y7YPTsGGkuvCo=;
	b=N+aImh/qcJQJUoLL9R6yo2r/f3rZ1/ma4GQb8og6n6+7x+cMmDQsx9vG0iBzBeoYcKAv
	 XzcY1Eu4uIpl/8x8bhBQmXd6D9h1UasqFDMNjX2Nhx+ZJjJpUO46WNvL8eJXit2/hdQMc
	 jt/T0shEJA4UNng4VRE1W1U8MmBeRp4oIzRlBKmheNuSRY3QKo3MB+aWE50AzRy9zNhsv
	 aXKYiFH1NGNy0fsERsO+CsNkNKNz3QeQPnRv/brRRYjewJnRk065/gBy12hlQHKvGdSOd
	 g4IZJOuJzS8MaoveCDVZ/jQ8jEAebAU+914bcrX5RP+/XgQr7kwLaRPEBLREWpV3Sig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=JohnEricson.me;
	spf=pass smtp.mailfrom=JohnEricson.me;
	dkim=pass header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=ai81MKyc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Vdelj88i;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D61606A339
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 07:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D61606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=ai81MKyc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Vdelj88i
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A6AC47A018E
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 02:57:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Tue, 22 Dec 2026 02:57:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=johnericson.me;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1797926245; x=1798012645; bh=dUx9dfePjhQZN7FRJRHzpaRH4ofBz7y7
	YPTsGGkuvCo=; b=ai81MKycw47hEa5ZyRJOMH6+pL6qdnRZYxJIgAi0nQpSDbTR
	F5d+5mbSzhVlVQA7HIxcxCvfT+QW3PTRzS9VW4cCrYjRV5WljdXFPGLYE7BN5Ich
	LYmUYwOLOFd6OodddGRTRBkOkvCmmeKlwXcHA6ql7MasQFVA1nmJBj2Q0TUiqfZr
	9jDDwz+qVpaCbycmtTaQqGFAiECBzVIPrY6UTOzMvhDmnn6hsfS48XVnDVdtfbVg
	0Gp9AYMAclKd2/NBJ0FJn7V1G9RtiaRbHOO+6tkolqrHNNRwZJGRguUA1K+ii6Wp
	+P981Ol3ntmxnnxcvLMPzvEWXCKML5mzuIcdLw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797926245; x=
	1798012645; bh=dUx9dfePjhQZN7FRJRHzpaRH4ofBz7y7YPTsGGkuvCo=; b=V
	delj88i6BDLRDAGKsKJ1vblNzLbx/XzZUD5LKWlih6jom+ecHf+9ggpoIchQb0Wi
	U+CPxdgaih2rBlrgkCkRUpy/Um3lfDnTPx2XRE27fQgK/gn7zCMJdzFgWrU46eUa
	1OoM/Y7imGaAzaIBi8qJXmY1YeV/yoA7PKe/zOJuVB2Se1bmD4Htydu26q0dtdzJ
	MTHtor29Mj7wT7W0qCIkbm8rK7YfkSaWKqmeE+Dh3YHV3kcEhWzyXNXsQaeXR81d
	6G2qpxdeWDyoGq1D+KzqmO3/mDZ+6vuT4tvL7I9X08XfZHUHTbYiAzzuElFZ4IC9
	E9WoTDl1gxX+gWFTZsVWw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=johnericson.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797926245; d=johnericson.me;
	mf=PG1haWxASm9obkVyaWNzb24ubWU+;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UMzVHVkVMM0DVpX2ZJN3ocbrPAkpyCIt1drdOgJv9G6MlQ0
	HSdtQ5NS8WilUv5pXM8e4bqfQUIytjbaA2UK0BoMQEZYZYJor7INTxXyHvNZ0bmY
	v9+Hql6cT50e87I1o7IGOSOJhYvTxTuHWBtVvr0FW6N2eVHPKeBle5pw0WBPnhnb
	KV/qWXOiEDsfMp7OMXuqNRom/wtIv5KaA4Ak3MD35ZcJS9+kGUXKDW4IMpM0aVXa
	qT3dhkL3lb6atlsc1H8do1JdkYkSPFYR097MWMrALZMPz74CycDcm6kvr5CRhPem
	p0fCYB3t3HQM50sGaDLGimOZr625dkTq/LF2yyQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zq5WiOl/M1geBGx8Xd7lNOKDE1d3VbFWtRqMwEtQsig=:KOXq43gdDY5hg6paXXXobKROZ7qzIeHJ1Cr7hvRb85k=;
X-ME-Sender: <xms:ZS0qa-nFCUJsN33BK97Oq4aKIJcdhVNQjBooeK0XH9nVOTHB0WpQZg>
    <xme:ZS0qa8r_5Aq9HJMjaEWveOtBAj6v9DqDE0ZXMIZRc0lq6beORMCMdg0jxKxEtNYAw
    -IT1A5UeCOLm4xsOKUXYHEggWF_y5hJE9ISlGMYgpFndiQn0rxZNIc>
X-ME-Received: <xmr:ZS0qa1n7FTk9rG71hSN9idkYmk3fWpdoNePrqONtRPfpfrdlUiRXnXMb4GjQ>
X-ME-Proxy-Cause: dmFkZTEeu5H9pBYaEOZPKQBV08e9a3sCpfoDYFzsIPB1daeBA3LUPa/Lzi0aPLWgiLcFUN
    lLpNnx1ipQMITdMiYCpIDLTzbvPdf2vNltJMIUMwJ0BOhlEqJjbWy0s0vYFKSEdAEvYrBm
    tw10IXbkyvhtq1C/G6HiMHqssvQDGLyzeOtc6NeoaahmQA4wQZHjPkHcrj6xyfy0wwSB5D
    yqvlXqBmJAGq2QZ9j4ZIsuYsfR1tp9JGRjXrkzpTvKEdvtH8TJJ41GUkseThjnLfLtwlWM
    EN2RiCnuaz4FB6UPR/liXH32NUuJ/1wZlNjA9avbDeNjMWTaWwQ+xn30jbD/8dmRM2R9AA
    UQWde2vAfQIwyYG2C8fcMWi02efPfNZDhKh7yBD1KVKTSH0H4Of+bPxZ7wP0XzKauA5h/I
    zoMdsbBGH8wZhxWPFK87HF5ep0QUgi4Mz+MHoIMECP3P+SEUviSL7UGuvXt5CC24lFZ2/i
    teRfag2Y9iHvE863s+5b/aXyl+rbOH6rXcx9ogPtL1GCtzRZwWOL8x04h7dQU91TJqSx4+
    zqEabVQFKMx6elwhDNW1mfZG7fBopAcgnalPBCiW8GEYv9vHjEu0It4AmGualLcsAvKuG6
    gnEBvdBYxO4lrlEbjzZ6PL0AuR5ICFVQLM31Jna8S9le4f6g7Rzjful6MMhg
X-ME-Proxy: <xmx:ZS0qa1bGOwrp-6UjSeyvf2lhCIIJYGRsw1yxueYaeP1VWs-2P_Oe4Q>
    <xmx:ZS0qaxE6nZpQWclc2Rz27BE639g-qIFS5YsyxCwV39wT4QG0inveBw>
    <xmx:ZS0qa4Nnt796ndWuSO-95lz8bPdrJatWk7wsga_Rz-5yVPxFUvP-Vw>
    <xmx:ZS0qa3wBm3kfqHQAOpyMo0fnjfcRZhwVxxeTbLmH0r_Af1A0oEAa3Q>
    <xmx:ZS0qa0tg_rptUFQcMoxSyCUlsfGW42lzrChQumQ3SwIiI7M0wkR3j2Ek>
Feedback-ID: ieb4144f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 02:57:24 -0500 (EST)
From: John Ericson <mail@JohnEricson.me>
Date: Tue, 22 Dec 2026 02:56:50 -0500
Subject: [PATCH RFC 2/4] lsm,landlock: add a hook for leaving a namespace
 without joining another
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-null-mount-namespace-v1-2-72d42cfeb1f9@Obsidian.Systems>
References: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
In-Reply-To: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
To: Ian Kent <raven@themaw.net>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Paul Moore <paul@paul-moore.com>, 
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
 Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Alexander Aring <alex.aring@gmail.com>
Cc: autofs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Andy Lutomirski <luto@kernel.org>, Jann Horn <jannh@google.com>, 
 "H. Peter Anvin" <hpa@zytor.com>, 
 David Laight <david.laight.linux@gmail.com>, Li Chen <me@linux.beauty>, 
 Farid Zakaria <farid.m.zakaria@gmail.com>, 
 Sergei Zimmerman <sergei@zimmerman.foo>, Alejandro Colomar <alx@kernel.org>, 
 linux-api@vger.kernel.org, linux-man@vger.kernel.org, 
 John Ericson <mail@JohnEricson.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1797926228; l=9508;
 i=mail@JohnEricson.me; h=from:subject:message-id;
 bh=KOXq43gdDY5hg6paXXXobKROZ7qzIeHJ1Cr7hvRb85k=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAghiSsK0HJNL8ArLkD8hZpDncaYj5ig
 cCfQK5OKb7cUQEAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QP5Id9PIbGVv9ILYG0xeItlLvVS7o2GNlRmCnZx8pGmKMgHfzAF7ibwAO5DL9gTecLqr+X4oCBs
 zd1WT6QeVPAs=
X-Developer-Key: i=mail@JohnEricson.me; a=openssh;
 fpr=SHA256:WOrtYhAGdLAWP8AigfIoVlLxWFnjbXf85XbhR8MKtZM

In the next commit, setns() will learn to leave the caller without any
mount namespace. security_namespace_install() mediates setns(), but it
takes the namespace to install, and here there is none.

Passing NULL to the existing hook is a risky option: existing BPF LSM
programs attached to it may dereference the namespace without checking
it, since until now that was fine. Instead, add a separate
namespace_install_null hook that gets the type of the namespace being
left.

Implement it in Landlock. A domain that handles
LANDLOCK_PERMISSION_NAMESPACE_USE and doesn't allow a namespace type
denies every setns() of that type, and this one should be no exception.
Denials are logged like those for joining a namespace, but with 0 for
the namespace id.

Leaving a namespace only drops access, so one could argue that Landlock
should allow it regardless. For now, deny it, though. This is the
conservative choice, and it can be relaxed later, whereas tightening it
could not be done later without breaking users.

Signed-off-by: John Ericson <mail@JohnEricson.me>
---
 Documentation/admin-guide/LSM/landlock.rst |  3 ++-
 Documentation/userspace-api/landlock.rst   |  3 ++-
 include/linux/lsm_hook_defs.h              |  1 +
 include/linux/security.h                   |  7 ++++++
 security/landlock/ns.c                     | 34 ++++++++++++++++++++----------
 security/security.c                        | 16 ++++++++++++++
 6 files changed, 51 insertions(+), 13 deletions(-)

diff --git a/Documentation/admin-guide/LSM/landlock.rst b/Documentation/admin-guide/LSM/landlock.rst
index a79912e8a684..bf12d5405300 100644
--- a/Documentation/admin-guide/LSM/landlock.rst
+++ b/Documentation/admin-guide/LSM/landlock.rst
@@ -78,7 +78,8 @@ AUDIT_LANDLOCK_ACCESS
           ``CLONE_NEW*`` bitmask), and ``namespace_id`` identifies the namespace
           object.  For a denied creation, the new namespace never becomes
           reachable, so its ID is not directly visible from user space.  For a
-          denied entry, this is the exact existing target ID.
+          denied entry, this is the exact existing target ID, or 0 if the
+          caller tried to leave its namespace without joining another one.
 
     **capability.*** - Capability restrictions (ABI 12+):
         - capability.use - Capability use was denied;
diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 7cc5fde48262..a93ab611d5a4 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -589,7 +589,8 @@ that references it.  The covered syscall paths are:
 * :manpage:`clone(2)` (or :manpage:`clone3(2)`) with ``CLONE_NEW*``: the
   child becomes a member of a newly-created namespace.
 * :manpage:`setns(2)`: the caller becomes a member of an existing namespace
-  referenced by file descriptor.
+  referenced by file descriptor, or leaves its namespace of a controlled type
+  without joining another one.
 * :manpage:`open_tree(2)` with ``OPEN_TREE_NAMESPACE``: the caller obtains a
   file descriptor referring to a newly-created mount namespace.
 * :manpage:`open_tree(2)` with ``OPEN_TREE_CLONE``: the caller obtains a file
diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 87d9d06710cb..fef742fbc884 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -269,6 +269,7 @@ LSM_HOOK(int, 0, userns_create, const struct cred *cred)
 LSM_HOOK(int, 0, namespace_init, struct ns_common *ns)
 LSM_HOOK(void, LSM_RET_VOID, namespace_free, struct ns_common *ns)
 LSM_HOOK(int, 0, namespace_install, const struct nsset *nsset, struct ns_common *ns)
+LSM_HOOK(int, 0, namespace_install_null, const struct nsset *nsset, u32 ns_type)
 LSM_HOOK(int, 0, ipc_permission, struct kern_ipc_perm *ipcp, short flag)
 LSM_HOOK(void, LSM_RET_VOID, ipc_getlsmprop, struct kern_ipc_perm *ipcp,
 	 struct lsm_prop *prop)
diff --git a/include/linux/security.h b/include/linux/security.h
index 0f6ef39e2074..845397ad45c9 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -551,6 +551,7 @@ int security_create_user_ns(const struct cred *cred);
 int security_namespace_init(struct ns_common *ns);
 void security_namespace_free(struct ns_common *ns);
 int security_namespace_install(const struct nsset *nsset, struct ns_common *ns);
+int security_namespace_install_null(const struct nsset *nsset, u32 ns_type);
 int security_ipc_permission(struct kern_ipc_perm *ipcp, short flag);
 void security_ipc_getlsmprop(struct kern_ipc_perm *ipcp, struct lsm_prop *prop);
 int security_msg_msg_alloc(struct msg_msg *msg);
@@ -1463,6 +1464,12 @@ static inline int security_namespace_install(const struct nsset *nsset,
 	return 0;
 }
 
+static inline int security_namespace_install_null(const struct nsset *nsset,
+						  u32 ns_type)
+{
+	return 0;
+}
+
 static inline int security_ipc_permission(struct kern_ipc_perm *ipcp,
 					  short flag)
 {
diff --git a/security/landlock/ns.c b/security/landlock/ns.c
index 3d443599b16f..aaf3408ed5ca 100644
--- a/security/landlock/ns.c
+++ b/security/landlock/ns.c
@@ -89,18 +89,21 @@ static const struct access_masks ns_permission = {
 /**
  * check_ns_type - Check namespace use permission
  *
- * @ns: The namespace being allocated or installed.
+ * @ns_type: Type of the namespace being allocated, installed, or left
+ *           (``CLONE_NEW*``).
+ * @ns_id: ID of that namespace, or 0 if there is none.
  * @request_type: Namespace operation reported on denial.
  *
  * Shared check for namespace_init (creation via clone(2), unshare(2),
- * open_tree(2), or fsmount(2)) and namespace_install (use via setns(2)): denies
- * when the namespace type is not in the domain's allowed set.  At allocation
- * time @ns->ns_id is already set even though the namespace is not reachable
- * from user space yet.
+ * open_tree(2), or fsmount(2)), namespace_install (use via setns(2)), and
+ * namespace_install_null (setns(2) to no namespace at all): denies when the
+ * namespace type is not in the domain's allowed set.  At allocation time the
+ * namespace ID is already set even though the namespace is not reachable from
+ * user space yet.
  *
  * Return: 0 if allowed, -EPERM if denied.
  */
-static int check_ns_type(struct ns_common *const ns,
+static int check_ns_type(const u32 ns_type, const u64 ns_id,
 			 const enum landlock_request_type request_type)
 {
 	const struct landlock_cred_security *subject;
@@ -113,7 +116,7 @@ static int check_ns_type(struct ns_common *const ns,
 
 	denied_layer = landlock_permission_is_denied(
 		subject->domain, LANDLOCK_PERMISSION_NAMESPACE_USE,
-		landlock_ns_type_to_bit(ns->ns_type));
+		landlock_ns_type_to_bit(ns_type));
 	if (!denied_layer)
 		return 0;
 
@@ -123,8 +126,8 @@ static int check_ns_type(struct ns_common *const ns,
 				    .audit.type = LSM_AUDIT_DATA_NS,
 				    .permission =
 					    LANDLOCK_PERMISSION_NAMESPACE_USE,
-				    .audit.u.ns.ns_type = ns->ns_type,
-				    .audit.u.ns.ns_id = ns->ns_id,
+				    .audit.u.ns.ns_type = ns_type,
+				    .audit.u.ns.ns_id = ns_id,
 				    .layer_plus_one = denied_layer,
 			    });
 	return -EPERM;
@@ -132,18 +135,27 @@ static int check_ns_type(struct ns_common *const ns,
 
 static int hook_namespace_init(struct ns_common *const ns)
 {
-	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_CREATE);
+	return check_ns_type(ns->ns_type, ns->ns_id,
+			     LANDLOCK_REQUEST_NAMESPACE_CREATE);
 }
 
 static int hook_namespace_install(const struct nsset *const nsset,
 				  struct ns_common *const ns)
 {
-	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
+	return check_ns_type(ns->ns_type, ns->ns_id,
+			     LANDLOCK_REQUEST_NAMESPACE_ENTER);
+}
+
+static int hook_namespace_install_null(const struct nsset *const nsset,
+				       const u32 ns_type)
+{
+	return check_ns_type(ns_type, 0, LANDLOCK_REQUEST_NAMESPACE_ENTER);
 }
 
 static struct security_hook_list landlock_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(namespace_init, hook_namespace_init),
 	LSM_HOOK_INIT(namespace_install, hook_namespace_install),
+	LSM_HOOK_INIT(namespace_install_null, hook_namespace_install_null),
 };
 
 __init void landlock_add_ns_hooks(void)
diff --git a/security/security.c b/security/security.c
index c50f833d55a6..3776adaf713a 100644
--- a/security/security.c
+++ b/security/security.c
@@ -3445,6 +3445,22 @@ int security_namespace_install(const struct nsset *nsset, struct ns_common *ns)
 	return call_int_hook(namespace_install, nsset, ns);
 }
 
+/**
+ * security_namespace_install_null() - Check permission to leave a namespace
+ * @nsset: the target nsset being configured
+ * @ns_type: the type of the namespace being left (CLONE_NEW*)
+ *
+ * Check permission before allowing setns(2) to leave the process without any
+ * namespace of type @ns_type. This is the counterpart of
+ * security_namespace_install() for when there is no namespace to install.
+ *
+ * Return: Returns 0 if permission is granted, otherwise < 0 error code.
+ */
+int security_namespace_install_null(const struct nsset *nsset, u32 ns_type)
+{
+	return call_int_hook(namespace_install_null, nsset, ns_type);
+}
+
 /**
  * security_ipc_permission() - Check if sysv ipc access is allowed
  * @ipcp: ipc permission structure

-- 
2.56.1

