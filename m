Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565007;
	b=n4IPRJTQ1rTgL9Toy0SVbSonf8OUfdpss9PfqTn81meR2dOueB+/irwGP+uFsdHdJ+vo
	 04OJyapZFBwym5maVZVW+cpApr0O24pUuUItcfMOoA9iSAh/wCreuDIu5hrJRVgLjxYY8
	 L0lzx+zp+0NQiOYIs1cK8vlmz2qdng9x3sp8Ta67SvkwITX0sC0K0WXzpkKWieHabMokM
	 d7ulfr9+Mg5EAIQzXWsHbP+fCAvenQWHz4E/SntnQIL7CAQ3cMh8cLwFZ1y2IEmQ+YWU1
	 xqzUk84a0CadCMXN5pIEtSgjiSPi9ln6moqQbHmqKeVRtFpPwzJapVTcOk3tUTNFEqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565007;
	h=DMARC-Filter:X-KPN-MessageId:Received:Received:DKIM-Signature:
	 X-KPN-MID:X-CMASSUN:X-KPN-VerifiedSender:Received:Date:From:To:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Originating-IP;
	bh=WlLPvrYpgouvIlBEYwLZ+Vt9Ou7YenqjrciA/TYZ64I=;
	b=ta0you9Q0VtUAOny53Y+eLYFVA28P5TK4TNmrIfLj8t+u9mo1+sEDv5/Qtdls2BaTpAv
	 7xDMi9P1lDPNQ0ba9rW+AIaxH5/jS8feFqvb7PvoerzXsH5Sc/LGKB3KnLqDYXH/Fj8f3
	 f8seQNTyLt/CxmWzVfS95mG/UXu0fEmOKIh5fzUpZozbnaWIRAUrIurYN3kNyyLXOKSxl
	 heEKptwauk8hYbLFcgdva7tXkWJxy+2xWhndG8E7fLOXPDcDdQvq2cdTMAi9BVxEL21zT
	 EVUqsuPIn1PoDj3v5v2vFX6VXY+3wvqEvPBrEa+BCZyXsE+1Bzxz8CB1krBdF7JoWLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=Xf+TGJhA;
	arc=none smtp.remote-ip=195.121.94.184
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1ECB606A682
	for <linux-api@vger.kernel.org>; Tue, 29 Dec 2026 17:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1ECB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=Xf+TGJhA
X-KPN-MessageId: 88c29857-03ac-11f2-98aa-005056994fde
Received: from mta.kpnmail.nl (unknown [10.31.161.190])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 88c29857-03ac-11f2-98aa-005056994fde;
	Tue, 29 Dec 2026 18:23:16 +0100 (CET)
Received: from mtaoutbound.kpnmail.nl (unknown [10.128.135.189])
	by mta.kpnmail.nl (Halon) with ESMTP
	id 88c0649b-03ac-11f2-92cf-0050569977a2;
	Tue, 29 Dec 2026 18:23:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=content-type:mime-version:subject:message-id:to:from:date;
	bh=WlLPvrYpgouvIlBEYwLZ+Vt9Ou7YenqjrciA/TYZ64I=;
	b=Xf+TGJhAyMZcZegn5d2MGDsl9eIUtBlKdzcu2Sv4Q+dmEr6HJQ1M76Y+fGF4qez8jKTHnNV4KRS3G
	 VPKt5hOCi59YHreRicSSTh4TJCp9VrQnAIDlkunFaC1XI09it1ydoyapVa8JFYCcV/x3sK/WJRhvPr
	 hvHjZOuwf8vvPGC7atKkuIUfF7S8ngOqCfGakPw+iaQ39X1mkHUBYiVE5QPhIJceJ0ZSYmt+BmnhWz
	 fjwKZu+UWXakB2bIWsblEo3ut8XJ0iRV0MiV/PPcOK3q9F76laginY+Lsv7rKL9F2b4OYFbb9Wxy8D
	 zYp0wqIFfMdN1y6ha1oRSQvgiqJA2/g==
X-KPN-MID: 33|e+KvAZffzj0dJxWFY3tIRVqHYJGoVXbNjjzNhps9x4tUqoVlfWSkjjhA1MBPrp1
 dinwzEWCm3d6WOMHuPJiqaXxeFW8v2rwE/kZGW1qfUJI=
X-CMASSUN: 33|hyDJhy729468WSqmaWJxA9Fdj45HEmULnSmScvRRz0/cqGW01Nsw3RVFg9ooC2H
 gSwnX7BF2D89DWFEP9VzHiQ==
X-KPN-VerifiedSender: Yes
Received: from cpxoxapps-mh05 (cpxoxapps-mh05.personalcloud.so.kpn.org [10.128.135.211])
	by mtaoutbound.kpnmail.nl (Halon) with ESMTPSA
	id 88b3de4c-03ac-11f2-acfd-00505699eff2;
	Tue, 29 Dec 2026 18:23:16 +0100 (CET)
Date: Tue, 29 Dec 2026 18:23:16 +0100 (CET)
From: Jori Koolstra <jkoolstra@xs4all.nl>
To: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>,
	Andy Lutomirski <luto@kernel.org>,
	=?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
	Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <sergeh@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Eric Dumazet <eric.dumazet@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>,
	"linux-api@vger.kernel.org" <linux-api@vger.kernel.org>,
	"linux-security-module@vger.kernel.org"
 <linux-security-module@vger.kernel.org>,
	"keyrings@vger.kernel.org" <keyrings@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"io-uring@vger.kernel.org" <io-uring@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>
Message-ID: <420594150.2520986.1798564996462@kpc.webmail.kpnmail.nl>
Subject: Re: [PATCH RFC v3 04/15] fs: add F_OFD_SEAL_REOPEN
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal

On Fri, Dec 18, 2026 at 03:09:37PM +0000, Josef Bacik wrote:
> Whoever has a file can open it again through /proc/self/fd or with an empty
> path, and only the mode of the inode decides how.  So the read end of a
> pipe can become a write end, and a file that was passed read-only can
> become writable.  The new open file doesn't have the seals either.
> 
> Add F_OFD_SEAL_REOPEN, which makes that fail with EPERM.  If a lookup gets
> to an open file without walking a name, nd_lands_on_file() checks for the
> seal.  stat(), readlink() and access() with F_OK still work, because they
> pass LOOKUP_INSPECT.
> 
> move_mount(), FUSE_DEV_IOC_CLONE, SIOCKCMCLONE and PR_SET_MM_EXE_FILE don't
> do a lookup, but can also lead to another open file, so they check for it
> too.
> /proc/pid/map_files still works, it needs CAP_CHECKPOINT_RESTORE and
> tracers use it.

Presumably, when you open a file read-only, you also want to block any
kind of write action on it, not just through a reopen.

This specific case has a long history on the LKML. I gave a talk about
some of it at LPC: https://lpc.events/event/20/contributions/2604/ , if
you are interested. One of the issues is that there are just so many
ways that an fd may be used within the kernel to circumvent the
intention of something like your F_OFD_SEAL_REOPEN restriction.

I only took a quick look at the code so far, but you also have to deal
with truncate(2) and you can do things such as

  char buf[64];
  snprintf(buf, sizeof buf, "/proc/self/fd/%d", fd);
  mount(buf, "target", NULL, MS_BIND, NULL);

or

  int mntfd = open_tree(fd, "", OPEN_TREE_CLONE | AT_EMPTY_PATH);
  move_mount(mntfd, "", AT_FDCWD, "target", MOVE_MOUNT_F_EMPTY_PATH);

where fd was opened as read-only.

And worse, fsconfig(2) takes fds through FSCONFIG_SET_FD, so you'd have
to be sure none of those options suddently break your seal.

This is not saying it can't be done (and LLMs make this easier), but
just to provide some context for other readers.

Please CC me on next iterations, I am very much interested in this work :)

> 
> All the other seals are going to add this one as well, or it would be easy
> to get around them.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

Thanks,
Jori.
