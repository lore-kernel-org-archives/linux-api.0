Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.76.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897654;
	b=kl12tuinh8NbZdpOP0yoglNWzzIG37kjNauqBmJ8EPlELptPEQzzAg76TS3NfvltQJ/e
	 inKhU/mJj0SjsmCmLDG25wAI7ljCFY1iGHSykHMfPZHfniEB+aiaTjhu2U7Qd8VA7J+2+
	 bJ+ZL6VZpRRBDWBq/LCi/95a1W7YZSGWaPvcpj79/UyaMIN/BXCg2xUpxBzo2nK48bV8G
	 GyLfDfZ4g2BlAScjUeWw9fMGA6Vqnm/Zyi4qmg79pLirMxEoJcuUBFUku1HQh/cxdUnAJ
	 fX3lcYPxw0Gp/07b8yVKOrS31D3nHZZOMancWrbxdDpY/KkNVr8B4+qXHb7nELfkp+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897654;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=Nxs0N7T+EnfoWHn06F17y0tWKzMjfG8CXNZznV9tcYY=;
	b=h4oRkuyNkUz67SEPkihrizVS0IFyRlMmfYN2n4m5d9CnOAgZm/KsRC9vnjg2bvwbR/jM
	 /wBifVdAEgQ4eMe3PLM4dk04RccgXx22vqFlQvf0zXi9962+heH+hxus4FJCnjOrYZHB0
	 PYeRDKSjq5KuC5TdFA9GLpmS6bQelrkHx8PD6oPYEXr/XXrHM1YCsu3w4+/QZrW5rkGh9
	 XjUWKp/fdprQ5WTBR6hEJdmXixuHN2fpMgOB63JGg3E7ZQ+7QT6K6v7HEAXid0rniwYsp
	 vNBJFhlvSmygz86qi6VkJ1B9uwkOOnJ9waPSt0ZlW2/NrsbQLgPw1p3Z1yn97lWqrgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=drivenets.com;
	spf=pass smtp.mailfrom=notifications.drivenets.com;
	dkim=pass header.d=drivenets.com header.i=@drivenets.com header.a=rsa-sha256 header.s=2ngj7kjimbgwlaksid3duu3caqiyw6cw header.b=op8VvcxT;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=5OBgJyt5;
	arc=none smtp.remote-ip=24.110.76.197
Received: from i76-197.smtp-out.eu-west-1.amazonses.com (i76-197.smtp-out.eu-west-1.amazonses.com [24.110.76.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1A8606A6A6;
	Thu, 10 Dec 2026 10:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1A8606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=drivenets.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=notifications.drivenets.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=drivenets.com header.i=@drivenets.com header.a=rsa-sha256 header.s=2ngj7kjimbgwlaksid3duu3caqiyw6cw header.b=op8VvcxT;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=5OBgJyt5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=2ngj7kjimbgwlaksid3duu3caqiyw6cw; d=drivenets.com; t=1796897648;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=Nxs0N7T+EnfoWHn06F17y0tWKzMjfG8CXNZznV9tcYY=;
	b=op8VvcxT/o6VWmYtdkmWYYsQFLKMexAzAqLPgSmEX9ukMskTx0ZeB3+4Fa/urqZo
	FbfjSMdpgf8AFyEHIlvE/ksbueXthAGTmiUHfT1jM/bJCNe0vFpPp7PFvFTvU1Xugnp
	PmU1646m4mP6O2OlHIJr1lkuvEskRZT0WuHNyjlaMOrTU27QkB/x27tNIHUt4H+IDjH
	1NvMVEmF/Su+SxuEjNre2FZ8fMdf51LynrcuZDprEcQznPAfKBZPgPexX5M2osyvYNh
	5q7nTlBgjG12v+Yb5ktoVWea9O6JfafiBuE2gTHpGMTUasXylsZiXbsVFUOJ/Y3qvsl
	sD1NnZcJVA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796897648;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=Nxs0N7T+EnfoWHn06F17y0tWKzMjfG8CXNZznV9tcYY=;
	b=5OBgJyt5HoX5BMgbB/izPJl69mXtZm7yr0jxCb7a45iKQXN8TuqyBTLJtkgJRiOG
	HEQoy5N79Ibe+Pdg3BK1JvMkgacef1hl0vdRsz9MCHfisZxVxaOd2t793mDAgCPXI8y
	4og3zKspcvfmECeqGyvn039mETET8lXOuaDDalI0=
From: Ron Harel <rharel@drivenets.com>
To: Christian Brauner <brauner@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Serge Hallyn <serge@hallyn.com>, Niv Bromberg <nbromberg@drivenets.com>, 
	Eyal Kazula <ekazula@drivenets.com>, 
	Gal Raifen <graifen@drivenets.com>, linux-fsdevel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Subject: [RFC] Delegating network namespace entry without CAP_SYS_ADMIN
Date: Thu, 10 Dec 2026 10:14:07 +0000
Message-ID: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
X-Mailer: git-send-email 2.56.1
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
Feedback-ID: ::1.eu-west-1.3U9o3KJ/2kQvj+TvM/rG99/IlgDcztBDpzkiTUryktE=:AmazonSES
X-SES-Outgoing: 2026.12.10-24.110.76.197

Hi,

As part of DriveNets' ongoing security and hardening work, our team has
been working to reduce the privileges our NOS runs with. One obstacle we
keep running into is network namespace entry. I'd like to discuss
allowing an administrator to delegate entry into specific network
namespaces, without requiring CAP_SYS_ADMIN for it.

CAP_SYS_ADMIN is a catch-all, and for software that switches between
administrator-provisioned network namespaces, it grants much broader
authority than is necessary. CAP_PERFMON, CAP_BPF, and
CAP_CHECKPOINT_RESTORE were split out of it for similar reasons, and we
think network namespace entry is another operation worth making
independently delegable. Concretely, the goal is for an administrator to
be able to authorize an ordinary process to enter selected network
namespaces while it remains in its existing user namespace.

We're limiting this proposal to network namespaces because this
delegation model may be unsuitable for more sensitive namespace types,
such as mount namespaces. A type-specific rule would be consistent with
how setns() already authorizes other namespace types (e.g. PID
namespaces).

The approach we have in mind is to express this delegation through
ownership and permission bits on the network namespace's nsfs object. An
administrator would call chown/chgrp and chmod on the namespace handle,
such as one created by iproute2 under /run/netns, to grant entry to a
user or group. Either the write bits or the execute bits could authorize
setns(), whichever is considered more appropriate.

A dedicated capability, like those earlier splits, would be a simpler
alternative, but it would still be all-or-nothing, allowing entry into
every network namespace within its scope. Delegating through the nsfs
object instead lets an administrator granularly choose both which
namespaces may be entered and by whom.

Delegation would be disabled by default, with network namespace inodes
retaining today's root:root ownership in the initial user namespace and
read-only mode 0444. Since nsfs inodes are currently immutable, enabling
it would require network namespace inodes to accept changes to ownership
and the selected delegation bits while still rejecting unrelated
attribute changes; other namespace types would remain immutable.
Changing the ownership or the delegation bits would require
CAP_SYS_ADMIN in the network namespace's owning user namespace. Managing
delegation would therefore require more authority than ordinary file
metadata changes, so file ownership, CAP_CHOWN, or CAP_FOWNER alone
would not suffice.

At setns() time, the existing capability-based authorization would
remain available for backward compatibility, and this delegation would
provide an additional path. This path's permission check would use the
caller's kernel-mapped credentials and standard owner/group/other
selection, including supplementary groups, without allowing
CAP_DAC_OVERRIDE to bypass it, so file-access privilege cannot
implicitly grant network namespace entry. It would go through
inode_permission() to retain VFS and LSM mediation, and would live in
netns_install(), which covers both namespace-FD and pidfd-based setns().

Permission via this delegation alone would not be sufficient, so a
caller relying on this mechanism would also need the target's owning
user namespace to be the same as, or an ancestor of, the caller's
resulting user namespace. Without this, an unprivileged user could
create a child user namespace, gain CAP_SYS_ADMIN within it, and then
create a network namespace owned by that child user namespace, delegate
entry back to their host UID, and then execute host setuid programs in
an attacker-controlled network environment. The ancestry restriction
prevents this on the delegated path, since only parties already
privileged over the caller's user namespace could configure an eligible
namespace; the existing CAP_SYS_ADMIN path remains unchanged.

Under this rule, a host administrator could still delegate entry into a
network namespace owned by the initial user namespace to an ordinary
host process, and that process could subsequently execute setuid or
file-capability programs as usual. What this delegation path would not
permit is a process in the initial user namespace entering a network
namespace owned by a descendant user namespace, even if the namespace's
permission bits would otherwise allow it.

The delegation policy would belong to the namespace object, so procfs
paths, bind-mounted handles, and transferred FDs would all use the same
policy. That policy should persist for the network namespace's lifetime,
including across inode-cache eviction and recreation of its nsfs inode.
Authorization would also be checked at each setns() call, including
calls using already-open FDs, so administrators could change or revoke
delegation for subsequent calls.

We would be happy to send patches, but wanted to get feedback on the
security model and interface first. Does this seem like a reasonable
model for delegating network namespace entry? In particular, is the
user-namespace ancestry restriction sufficient to preserve the relevant
security boundary, including subsequent privileged execution? Are nsfs
ownership and permission bits an appropriate interface, and if so,
should the write or the execute bit carry the delegation?

If I missed anyone who should be included, please CC them.

Thanks and happy holidays,
Ron
