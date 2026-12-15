Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350208;
	b=v+y256zS9I+aarmaKjFerY1xavcCLCyroYsVHDFF4wIvAZ/LwzG4VNYNVnzH4PZF1UAg
	 Enp9046edQIk4aTQpp16g+vzGTHATGB1SKf2aPc0L+qV50gZMOwF0/gserNgRUsj/3pH/
	 +wSGmTC8Ac27V532Rvq6F3vcKenGk4nY8BVtn7JctUbPkmvn+TVVMtZ2TDnIF3uzugnBY
	 z4hJTvDV/39UTH4aqYkPASxKRPNBzFVE4x2+hZbdbCEfHZOMQK2m+4M6MxiRMMTMzUh3W
	 QPsknGgCwKwuD4SQEO1uKNB9YzZatVJG9PcdsHfK+nrlGZ8ZZJotMuQXmgPqTbdpQbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350208;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=3zi6CbQnnATN9rGC87D9KnIg0kA2TXtOMZ1IErdvoS4=;
	b=mPCQi0WhCyYFmhGCbAaFIbmgctFmjLwV/4bT9Z9JYpmvcnVmF+flc8KPeuhrakkAB3rT
	 FV00+acoJ4gp/3pl5/J2UyWtnwJ7fIUlP+xbZ39FJrvsqlWLvo0KlD4MAicFVpIQVBNE5
	 k49nGe6+JGTPeJHnxlJFRvdxuYCWrJdqZdsWJfCe0kAvJFhEaYF52mQ4gXVQBlhrC9wM3
	 cy+WaKXOj0fVBP89ivXrG3DgJLbtNGZBUlAIiy0quk8eV4d/lauyXcRYedMMEQPiwgme2
	 Isi3HTJu80XXrkOnNT7ol+yF6fOHKq5LlgLdN0kgrlkP4uAFFpKtwz9xQNPU1by9/1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=FHZZbEnZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Br5OHpGZ;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E921606A329
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 15:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E921606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=FHZZbEnZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Br5OHpGZ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 8F2F0138024C
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 10:56:41 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 10:56:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797350201;
	 x=1797353801; bh=3zi6CbQnnATN9rGC87D9KnIg0kA2TXtOMZ1IErdvoS4=; b=
	FHZZbEnZnN3pVFcc5wlTOMTy6xfk3vzkDGmsmvN6x5cmYL4NyyGKge1uUSWh2S/y
	cPFHovNBXSALezuQsQAtH09jrfiLT5lc+J4EO/unfK/l9ToBlHDIBRgYFmtKXwbx
	2b2Jqr7oAaJ8sVb9kWT5FNEYJKBeHttwwkexTjqSVNwaWvWOljHhfEpof3k+j7rz
	lRFlMCJn+Rr3vVF+Pm/jb6rH8c99jpPjt1HS/InPLAhFq/LVBuhK+yl7ze9BKZ8T
	UzaFEB70PRSrI7qM5bYW4oz2JHJ1DYCAtW8JsgxqyOCmALCJlWuXdlFPpKgnMPQ1
	GYnOheq9JRfhaUxBEZDzoA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797350201; x=
	1797353801; bh=3zi6CbQnnATN9rGC87D9KnIg0kA2TXtOMZ1IErdvoS4=; b=B
	r5OHpGZSgf+TzZT1L9ZZnfmWE8/OP2Y2FcfY4oPgXIYkDF+MxcIyjlS9oLycRQ4E
	i8mi2QiA2M1yFioSAd6inwYm0bL39rOuKCWMDo8k6G1/DgOZHTExNiSqNQKUIASy
	FJAKKPFiTMhPY2rZLLDsUaBcM2qSgjjyL687l2FFZf9IlgqSLLhgYD2nZxXhJ6Wd
	yjJ/aANvFjsssQ7p/y6jQroftlLahnBlCtWobi8ihUk1RAU9zl9XstuZPclDohnK
	E6sinAtaujgb2Qw5XJttlbR489aSbWsWIJm79HC5EfWTU+SbQZWQCuehfQg3Qi+V
	M60hKk49FyaI6pf6yZmUg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797350201; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jq6W8D0n8midOv290Isd+6he8qX24NdDcEEz07yNZke4odb
	pCutppFineDwUj2vAMP20ly0MFYWpuRsVEW80f64Ba4MldMcOoQCbol3gBQ+BeQn
	1A/bX4lLrBI6u1Kb3xmeJT4VYnWABKpclnlpFoMCOzhux1naHcODEFkuKI76nAKZ
	TzCJ7rCfNBvNoSukNYxr+g8u3uC06nhQd4SS9FzIIZBoGyXwVw1Bin2TrYtNd6Vw
	zFRzteF3xFMdP3JQMOidPHxhc3el/hWcvZ55LyzRiyC7IVuOnGCaLotfiFqrFcEA
	Z7GPje58FkLJAEb83WhxMn6ktwELl2Uny7wKtPg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SOQyWOxZRGqyIJUwD9ewsjHbDv8DOdstSlomOSrA9Og=:pJWN6zk9RphwT+KfCPhoa7uJzcOfEfxoc5Vk2ivyPt0=;
X-ME-Sender: <xms:N2Mha961hiWyyDupFg922qULUe7n490X30xEwKC8d2l8nvaJMglHbw>
    <xme:N2Mha1u39wlS5xPWbFMvJDsrVfjWyjXTiuFo9wn4GA9hE2YWo0L5xIUdeYvcS4X7R
    Ai1ccoWF8ixSGXcoF4RHfJFnBgDfhNUxkUbTJZEjl2UuvWTcZjQ9UM>
X-ME-Proxy-Cause: dmFkZTFL8fUGbtp7iE6k2v0sOzCRe4cXmrK0oCRvagtncv+bGx4Kjuzb5pQqARm39dvVak
    ArJRBaY2QWIj0VT6ZTIfrpPBIcmbGnzqveGFeNxaC6vfmBEJjkAOgTpBk4z58Y5CQrohvp
    qm/2R3pBI3wiF1bczQyvQ0MXWB/MIjhq5AMHXjjeAxMmU39V1MOw2wJUaGlB5TDW7gVt7+
    RZ5pLzgGXNz9AWEM+HVDJh78M59MSMb4R333MLtmWcdZNleMHhwXwlih3fQq9/0Vc6b+UL
    t50YmNmJ+1W7NzbB+2dmfepEYbDFsowk2KCFCNa+Nmovffp8f2YAaHFiBI9XAYN15vD3tT
    ngairn7cUZEvWrwfVlzsgRBfcoscZ7TwwLXOt2X9oeyEwbgLiIfR103NRkE21Vcov0GF+B
    5tGX8EwP4hRCehtsXjxU7qR8ZuUQe82FjWG1+By6qJJl4PK9O2jRGznOP0jIwKfrzWFicq
    5eX0XUJ2y6SzS1hHxI4ckkZberFTcjs6uhZfnrbUIBJiSvNUE30/7kUnm5aeDqNVq5S7n2
    jBkRwh7oXCQYbCCS+KEVDmlhlo5VaHCTq8jQnTIjPeYuWzrwn81eNy2z/l40ceXPuUtKcV
    KW3EJT1BdSZPSsky9OmLj4t1l5BBOLDpR03zowNRhOOu4AwgxtYo5klkI37Q
X-ME-Proxy: <xmx:N2Mha5dgEiPrwzUGI3QDMjdUl2RQSh61kqHog2sQsSn_wsHOkz4j5w>
    <xmx:N2Mha8j_QTnwdtM0XlBVogoktaPO1v-TmUpOhQJpxfBN6DupNvaCSA>
    <xmx:N2Mha-mPFUbxcSIWnUkHTJGpV7BlPoToPJUWD6timmpkgQHx6cnb1Q>
    <xmx:N2Mha_h-0sydN_6bjB8NlcOrHaLWXV1bVV7yHzbtLe9XShyVUbKqNg>
    <xmx:OWMha-4ZKMmgTo-YwK5cCwO9DVpWpvVYtVzpwl0fvcKmrdFtUl5pYbCS>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 71361B6006E; Tue, 15 Dec 2026 10:56:39 -0500 (EST)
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
Date: Tue, 15 Dec 2026 10:56:19 -0500
From: "Josef Bacik" <josef@bacik.io>
To: =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>
Cc: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Jeff Layton" <jlayton@kernel.org>, "Chuck Lever" <cel@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi" <miklos@szeredi.hu>,
 "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 "Jens Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <1797349608.06d0fd44ccfeebdf@bacik.io>
In-Reply-To: <ayFabYutgXp3UohF@google.com>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <ayFabYutgXp3UohF@google.com>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 04:19:09PM +0100, G=C3=BCnther Noack wrote:
> I assume that "mode" is considered part of flags here?  (Might be worth
> mentioning)

You can only change that by opening the file again, and that's what
F_OFD_SEAL_REOPEN is for.

> (a) Aspirationally, I wish it was possible for the child to seal the f=
ile even
>     further for its own use case, without that affecting the parent's =
use.
>     (Dropping the things that you can do yourself feels generally like=
 a good
>     thing for sandboxing.)
>
> (b) How about programs that already do file descriptor sharing across =
processes
>     today?  Does that mean that they would now have a spooky sealing i=
nteraction
>     that they would need to fix by adding SEAL_SEAL?

Yeah, good point.  How about only letting the process that opened the fi=
le
seal it, instead of everybody with the same uid?  Then a child can't bre=
ak its
parent's files anymore, and I can drop F_OFD_SEAL_SEAL.  For (a), it can=
 open
the file again and seal that, unless it's a socket.

I'd put an id for the process into struct cred, so f_cred says who opene=
d the
file, and struct file doesn't have to grow again.

> The other alternative that would address it is presumbably to attach i=
t to the
> FD like FreeBSD did with FD_RESOLVE_BENEATH, so that the flag does not=
 affect
> other processes?  That feels a bit cleaner and then presumably wouldn'=
t require
> SEAL_SEAL?  On the other hand, it requires more care for propagating it
> correctly (e.g., https://nvd.nist.gov/vuln/detail/cve-2026-101306).

Right, SCM_RIGHTS, io_uring and so on would all have to pass the seals o=
n,
and if we miss one, they're gone.

> FYI: Landlock does track a small subset of Landlock access rights atta=
ched to
> the opened file (TRUNCATE and IOCTL_DEV, and probably the one about me=
tadata
> editing in the future) - these are in the LSM blob in struct file.

Ok, I'll fix that in the cover letter.  Thanks for going through all thi=
s,

Josef
