Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120697;
	b=waqNmAX85sX/w66/ZZuzj2CfQIUcxbflYX50MTRapFjhqim9UrKLj7pV49rh/B8nuICA
	 Lp6FXIpeiW0BnBJvVlWPtbXzt7VN7ysthN6haVwTXLBQvhN1gfQyOe6NLLNJpknRZbtx1
	 MU+istAN0bjM6mSGsM2SN15V8iqZC8qX9G8gTXDDwaJKFxUcWY81n1X7g0FFuZnW1rlvY
	 E6bWD20UcpmU2ZacsgpR0f6g42GI+U7EZnzcf8qik+js422o1yFuDVJLDR97LgCWu8lxo
	 sbWb11xHOApQA01+zh1qzba7lwyqPZdcGQSRfiHcKCKZctZSoBvMeTqK4ojhrDb4XiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120697;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=s8QsGxFfp+y5Y3fVnXFzJahE2zMf1QIx1JRy71l8RYY=;
	b=0q3jh6cAuc5ljgAzaEV2tFYrDOzVm0ka0VvFjzqNIFielEGjH1CiPze9mpzK4JimObS9
	 Rsg2vYAF1Jxsv8lQq07gkQDNTSFegizf6oI9LpEq+UY6l1PfCxVVRavTxo5vIgdreul+R
	 lvVhSidaZTBTqamGLPG4wpZUoMJ83K8BLUlhtvEbHs5DxlPALGLNA0wpLkajopzpl0wMe
	 TnDbqC29Za4JeJlSFAoW0cWRSVgjEylOkTEXOaZyLuWcgv70R/dzUjgAdUu0JkGedCGq0
	 g0i2Y6Rc8zRVTFFKrfX6XuOmdAL2cqoXGOBQEeTn/2dz98z1/6PQE+ywQ1k3VKuz8gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=DftYSGHe;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F93606A31A;
	Thu, 24 Dec 2026 13:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=DftYSGHe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798120692; bh=YhOm1XxVIBPcw+WtHxY+F2MpuPiXkWJXd3kusLWyMnc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=DftYSGHejwZLTn9+giCLkdSONV6CI0gnJ6ofKpobJW3w+4o7K/2OnZBG3hBBv3sgp
	 OReM2LmW5JoCYzwx3nAqlpTDkrGDO1OUAzTAlXWxjV7ecXJBRJhvOsSZggDLPjACma
	 gycZiUvwS+Z9sUvhnDKZlyLYmDPFJ6hyMmQdRRtFxJWkukU5PEGmbxG/S0FBSc8JpO
	 I3aY6xoPegJ9OWaLkCORmk2FbW+sAUpXBErLUZsy8NQ3hkWCXgFRhup3tiGRh1U3Gt
	 B9ge86abnRHWxVpflF9bytUka22cr2ahYgje3wXM9NgNWmJ0BX5JRjZ+ORmxUIkCJb
	 pzqr0nD7+cIGw==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id EBB613FE; Thu, 24 Dec 2026 07:58:12 -0600 (CST)
Date: Thu, 24 Dec 2026 07:58:12 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Ron Harel <rharel@drivenets.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Niv Bromberg <nbromberg@drivenets.com>,
	Eyal Kazula <ekazula@drivenets.com>,
	Gal Raifen <graifen@drivenets.com>, linux-fsdevel@vger.kernel.org,
	netdev@vger.kernel.org, linux-api@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: Re: [RFC] Delegating network namespace entry without CAP_SYS_ADMIN
Message-ID: <ay0k9NjCSGxRWagQ@hallyn.com>
References: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>

On Thu, Dec 10, 2026 at 10:14:07AM +0000, Ron Harel wrote:
> Hi,
> 
> As part of DriveNets' ongoing security and hardening work, our team has
> been working to reduce the privileges our NOS runs with. One obstacle we
> keep running into is network namespace entry. I'd like to discuss
> allowing an administrator to delegate entry into specific network
> namespaces, without requiring CAP_SYS_ADMIN for it.
> 
> CAP_SYS_ADMIN is a catch-all, and for software that switches between
> administrator-provisioned network namespaces, it grants much broader
> authority than is necessary. CAP_PERFMON, CAP_BPF, and
> CAP_CHECKPOINT_RESTORE were split out of it for similar reasons, and we
> think network namespace entry is another operation worth making
> independently delegable. Concretely, the goal is for an administrator to
> be able to authorize an ordinary process to enter selected network
> namespaces while it remains in its existing user namespace.
> 
> We're limiting this proposal to network namespaces because this
> delegation model may be unsuitable for more sensitive namespace types,
> such as mount namespaces. A type-specific rule would be consistent with
> how setns() already authorizes other namespace types (e.g. PID
> namespaces).
> 
> The approach we have in mind is to express this delegation through
> ownership and permission bits on the network namespace's nsfs object. An
> administrator would call chown/chgrp and chmod on the namespace handle,
> such as one created by iproute2 under /run/netns, to grant entry to a
> user or group. Either the write bits or the execute bits could authorize
> setns(), whichever is considered more appropriate.

As an alternative to chown/chgrp, this would seem like a good candidate
for extension to 20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io .

My concern with re-using file permission bits on existing nsfs fd
is that existing software won't know to carefully audit those bits.

> A dedicated capability, like those earlier splits, would be a simpler
> alternative, but it would still be all-or-nothing, allowing entry into
> every network namespace within its scope. Delegating through the nsfs
> object instead lets an administrator granularly choose both which
> namespaces may be entered and by whom.
> 
> Delegation would be disabled by default, with network namespace inodes
> retaining today's root:root ownership in the initial user namespace and
> read-only mode 0444. Since nsfs inodes are currently immutable, enabling
> it would require network namespace inodes to accept changes to ownership
> and the selected delegation bits while still rejecting unrelated
> attribute changes; other namespace types would remain immutable.
> Changing the ownership or the delegation bits would require
> CAP_SYS_ADMIN in the network namespace's owning user namespace. Managing
> delegation would therefore require more authority than ordinary file
> metadata changes, so file ownership, CAP_CHOWN, or CAP_FOWNER alone
> would not suffice.
> 
> At setns() time, the existing capability-based authorization would
> remain available for backward compatibility, and this delegation would
> provide an additional path. This path's permission check would use the
> caller's kernel-mapped credentials and standard owner/group/other
> selection, including supplementary groups, without allowing
> CAP_DAC_OVERRIDE to bypass it, so file-access privilege cannot
> implicitly grant network namespace entry. It would go through
> inode_permission() to retain VFS and LSM mediation, and would live in
> netns_install(), which covers both namespace-FD and pidfd-based setns().
> 
> Permission via this delegation alone would not be sufficient, so a
> caller relying on this mechanism would also need the target's owning
> user namespace to be the same as, or an ancestor of, the caller's
> resulting user namespace. Without this, an unprivileged user could
> create a child user namespace, gain CAP_SYS_ADMIN within it, and then
> create a network namespace owned by that child user namespace, delegate
> entry back to their host UID, and then execute host setuid programs in
> an attacker-controlled network environment. The ancestry restriction
> prevents this on the delegated path, since only parties already
> privileged over the caller's user namespace could configure an eligible
> namespace; the existing CAP_SYS_ADMIN path remains unchanged.
> 
> Under this rule, a host administrator could still delegate entry into a
> network namespace owned by the initial user namespace to an ordinary
> host process, and that process could subsequently execute setuid or
> file-capability programs as usual. What this delegation path would not
> permit is a process in the initial user namespace entering a network
> namespace owned by a descendant user namespace, even if the namespace's
> permission bits would otherwise allow it.
> 
> The delegation policy would belong to the namespace object, so procfs
> paths, bind-mounted handles, and transferred FDs would all use the same
> policy. That policy should persist for the network namespace's lifetime,
> including across inode-cache eviction and recreation of its nsfs inode.
> Authorization would also be checked at each setns() call, including
> calls using already-open FDs, so administrators could change or revoke
> delegation for subsequent calls.
> 
> We would be happy to send patches, but wanted to get feedback on the
> security model and interface first. Does this seem like a reasonable
> model for delegating network namespace entry? In particular, is the
> user-namespace ancestry restriction sufficient to preserve the relevant
> security boundary, including subsequent privileged execution? Are nsfs
> ownership and permission bits an appropriate interface, and if so,
> should the write or the execute bit carry the delegation?
> 
> If I missed anyone who should be included, please CC them.
> 
> Thanks and happy holidays,
> Ron
