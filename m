Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702389;
	b=Rk55C13IPkBPNTPVnpMKMBcx6YJiPnwcZVX5/X21gIyhytBvxHQRkIKvzBd4ZHHYz4S1
	 ZmXi/REg1oGOuY0WdKY04HwIEq7w2K6rN6Hta2upjyRMw4z7QbHXhl4dB5QCqA+LxI4gZ
	 bKz+gd/RfV7VXTK/1VKI73hwB9772Vs8WhcsahIYUzQHqzZDE1J0SfHHeMaWHrDWZQZLT
	 K3MDX9M99QwIBg/cXTHt+fB1KOOAfKP3T+sDwDKFRdU8U9qNdDOllmc1U495xjXnOkFKk
	 0BTYT5jCWrZbV6Ac8KigbNeaN+ZXfbbJhQMtclwAdSODz6HoOH/dOYGIXP5u+l/u3kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=/07JfgN/ZKfz2BwVP72JO8Uk0nBCCc+BmN0GYzLX2z8=;
	b=hat+JUCSgfI4gJCSn2Rrjh7Nt1XPE3Ngv5zfJCashCSi4wKgTkZ4Stnoi8CCTcz/O6HQ
	 PprJWzuJPFBa0jyIiqYAe/zeLp1hgEUY+XBeDSSGmEr6llMZMUVvXyo6PRSAK1UbvEoBX
	 6bTznvfxHYQI5c9DLL9iZK3e2O5H9clS+6ukg0YaazUpPfJpkmqg2SafnB5yb8430/FYT
	 qnOCkokU0Qp61P+abg73TIAVGPot8VyJYp5DBWJmpU8D2QSFRthBSyhDAx0jGWT8lUnzx
	 gD/yRF5M8SC0+tXT680S+a8lYbstQXGMwGxgmumK4vGkJ/zdzPx0v6iVGnvU4LZCiVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRwA6XwR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DE5606A334;
	Sat, 19 Dec 2026 17:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRwA6XwR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D56D1F000DA;
	Sat, 19 Dec 2026 17:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702389;
	bh=/07JfgN/ZKfz2BwVP72JO8Uk0nBCCc+BmN0GYzLX2z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lRwA6XwRskON3JH7D7IGr/xveFQ5g04Uh+9sZ6XBZO75ZXHVHUJmdLTJnlRKhHeY1
	 xq/a9a4nIHRfajX9C4OORq28/jTXssb7dPq4N59+g//ZS8xU2mL5nC0mY1tPCPwYw6
	 Hh+9G4WBRDfv8wzTzGpqoPcCr9+YXSISHjMVFzA3/uIcJ/Cm0B9BIlekTivYJJ8QLe
	 hetw0kNgl7lLFYsPC6VsHPfo/NDycFQlI6TaADSqypY86PdgfzBWlY47g1PcIsqL8s
	 xmloBwo7xQgN9b+dVsKe8J0BsezwEWAiUAOAb4fbSrgOF0y+ti6FPuDWMCplc5S5aK
	 sVtpne7rIILPA==
From: Christian Brauner <brauner@kernel.org>
To: Kees Cook <kees@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>
Cc: Christian Brauner <brauner@kernel.org>,
	Andy Lutomirski <luto@kernel.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	"Hallgrimur H. Gunnarsson" <halg@google.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Jonathan Calmels <jcalmels@3xx0.net>,
	Jann Horn <jannh@google.com>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Singh KP <kpsingh@kernel.org>,
	Casey Schaufler <casey@schaufler-ca.com>,
	Linux FS Devel <linux-fsdevel@vger.kernel.org>,
	LSM List <linux-security-module@vger.kernel.org>,
	Linux API <linux-api@vger.kernel.org>,
	containers@lists.linux.dev,
	keyrings@vger.kernel.org,
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
	linux-kselftest@vger.kernel.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces)
Date: Sat, 19 Dec 2026 18:46:16 +0100
Message-ID: <20261219-eindimensional-ergoss-ruppig-027f4f06050e@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1797613639.94342a57146408d7@kernel.org>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner> <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner> <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com> <1797613639.94342a57146408d7@kernel.org>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4224; i=brauner@kernel.org; h=from:subject:message-id; bh=sqNZLdtsfj7wNhYyuIws423ruQA2SLkStYyVnEVh2K8=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJsLpmt3oeealRkxOwaG1As01icaWc7xBrn4dv oQOjWWVJnGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaybC6QAKCRCOsFbVPuyx LYBpD/9RwG0M0Nf47nmiaoKQZa24UXgwKWDla6rNXX0IR7/6KIkqseL54TzKGAaSa2CN4N7HCke g6pDWGjh4KMCx0Y4J46IE8iEZ+HTAwgiLxrm/2/dGX6sJmj+6/5rqGMRGSusQVhlkF5IxdK8AIH XdBxRQ0/b+vSlPTbFobwURUI6XF6euljj9Vo7yKfYq0WGzyYWIVKOuXEem0wAaVEm4XTNlI6Gkt pVYwMm2GYsk+eY6bJFLzLtBrABi/vr502BxQhTVBpmyrEUVjlGPRCDH3kNUVX8Jsd4xa146J9I6 t2O7rrPg7E6C5y81wzoTbwsnWjZooor8czxuVb+/MAPJwVXZYtP+FYqfX9QtLmfiu3eT5wTCKVe Grjovxzm96CuSoeNewuYLVpE9BUDvcn2uUCddJ+uIgf1q2flgV8d0H/TfUiFnlLNNZKXnhDdXjy hJXAWlR/6tD6eHGCNJDZGjQQ7HVjA88a/JaJ+YpEZeEnJh5B8XKGJwkJer1Sv6IIZiF+B8tC/rs w48GdINA6sIyd1f8NW1cQAgDG/BBkhwQ70F+pIv2uZm4Hk/PnBYohjLzO9fvDkUfMxDKUKm8zbQ 7rEEzv63D8dMuKsylKZaBC/Ofvl0PCqC9De1iWaGjcvjsfGOLp9tO4moDiPei/VineN3CsTOMLi a4kugIU5/B
 amWmQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 09:26:24AM -0800, Kees Cook wrote:
> I'd really like to do this without an escape hatch.
>
> I think we can avoid it because NNP doesn't have to be set on the entire
> host. PID 1 and the container manager are root with all capabilities
> anyway, so there's nothing they could gain by exec. It's enough if
> everything else gets it when it's started, which is what CLONE_NNP does:

Opting out PID 1 from NNP makes no sense whatsoever. NNP on PID 1 isn't
about what PID 1 could gain by exec. The whole point is that everything
PID 1 starts inherits it. So nothing it starts can ever gain privileges
by exec in the initial user namespace. And that doesn't depend on every
unit and every drop-in getting it right.

I went into this at length in the other thread. openSUSE is working on
making _everything_ NNP by setting NoNewPrivileges= for PID 1, including
MicroOS as a container host. I gave Andy a summary of where that effort
is at in [1] and [2].

[1]: https://lore.kernel.org/r/20261118-stapeln-eckpunkte-lesbar-ee73537f474d@brauner
[2]: https://lore.kernel.org/r/20261118-zufahrt-baubeginn-gutsbetrieb-c09004227e8f@brauner

> systemd can do that today. The problem is only that NoNewPrivileges= in
> system.conf sets NNP on PID 1 itself, so "Individual units cannot disable
> this option".

That's not a problem. That's exactly what we want.

> As a default for all services, it can be turned off for the
> one that needs it:
>
>   /etc/systemd/system/containerd.service.d/50-nnp.conf:
>     [Service]
>     NoNewPrivileges=no

That's an escape hatch as well. And it's a lot wider than
CLONE_CLEAR_NNP. Every container that containerd starts without a user
namespace can then exec setuid binaries. And a setuid-root binary in
there runs as root on the host. Andy said that this is worse than his
patches and I agree.

>                                 NNP on PID 1,      NNP on each service
>                                 CLONE_CLEAR_NNP    but the manager
>   container without a userns    no                 yes
>   joining one, by setns()       no                 yes
>
> So CLONE_CLEAR_NNP isn't even enough here. Docker and Kubernetes don't
> use user namespaces unless they're asked to, and "docker exec" would need
> a way to clear NNP in setns(), too.

That's intended. The goal is to never honor setuid bits apart from user
namespaces. So with NNP on PID 1 Docker and Kubernetes have to use user
namespaces. And user namespace support after my idmapped mount work is
now part of k8s by default. in For "docker exec" into such a container
setns() could clear NNP as well. It already needs CAP_SYS_ADMIN in the
target user namespace (see userns_install()).

> If it turns out that we must have the flag, then Smack is
> still missing.

Yes, Smack needs the hook as well.

> Is there a case that I've missed, and that only works with the flag? I
> really really do not want to break the "never gets unset" contract.

Yes, any container that needs setuid binaries on a system where PID 1
has NNP. That's what's still missing on openSUSE (see [3]). E.g., sudo
in toolbox and distrobox containers.

I had the same worry when Andy suggested this (see [4]). But whoever
creates a user namespace already has all capabilities in it. So a
setuid binary in there can't grant anything new. bprm_fill_uid()
ignores the s*id bits if the owner isn't mapped and an unprivileged
caller can't map host root. And fscaps only grant capabilities in the
caller's user namespace.

Note that seccomp, Landlock and io_uring already accept CAP_SYS_ADMIN in
the caller's user namespace instead of NNP. And LSMs can refuse to clear
NNP through the new hook.

[3]: https://www.thkukuk.de/blog/no_new_privs/
[4]: https://lore.kernel.org/r/20261118-professionell-kondition-kerzen-5dd23c1ee490@brauner

Any variant we come to agree must fundamentally honor the goal:
NNP for _everything_ and non-NNP in user namespaces off.

Oh, and I also want user mode helpers to honor global NNP. Right now they don't
and I have reworked them just recently. Next is to make them honor NNP so they
can't be used in attacks to circumvent it.
