Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923269;
	b=qrh4HtWCEV/nyNVKoU4qwbycYTC7QR4LYDsXX2DbmwJvKuMf8uJ90LAtt6b+JMmsfKrg
	 VwAAJMctzzrX/YJdmqBwuUHk6HYozmUtVJx0FAj2k3cYdlOd4ngCT9rHL5FI2ozO+Kt2a
	 FAcTvLwnyBLNXUUTlHQq19RTg0KT6QjybMenixtVw9vZGiDXymbSXdUhuSnI/Q6mtKmY7
	 H85cM3ErzEsJBe0Rh90vNafBU7mD6ZZ+ebrbK7+FuxK/kGa/KCKI798STtvAxTdqD1N8v
	 Axr3RlHAu2TIr3pMdvMm4bMvj5TkfYGCCNyoP88fFao6k3H1eOKLrbYOEDaYHYQxYOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
	b=IeQA/mS9nKz5iruL72Cp9nQPcqSDM/TEwsM2VRhqqAEVNm+W8b8wI5xXuc37sdVHBb9z
	 D9gzWH+z7roOdHH4FVGit1wnKJtLZQf8Yo2AVrFntzCLQK798JZb67Xf2MVclcfVYyhl7
	 eCywJGeSX2sf+ktA6hWolPt52ZuXNMj27jFD4qYaUnYaUmR2E6ZDs20q0YuPwS7t+EK9F
	 5bwfHgXGzEV32xVsXYV6kIw7B2+RsRczr5kE96bZC7UwzysnGckuVzbILC5bwX2Ttumj7
	 zobdQyN1/gZzXXrPsdXILQ/1x6aqbFS4EfRe3dk3vdo03MulN3PUAfb+xaq2zVk5+FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCQNA0Ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57BD606A31D
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 17:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCQNA0Ac
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1734856e87.3
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 09:21:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923267; cv=none;
        d=google.com; s=arc-20260327;
        b=XRhiZadUnZOOvAFje/LEQ3kBDV8ouMLROEo2sWotA9GtwWZ/mFrnY97L0p/vFylVQ1
         NuawtvHM7k8/DbVU1L5QIfWm0RikwYBu8HVz40QqVfPAjXonDvc2mdZ0Jm96ACx1XcKX
         6xoCbJpi3AgQQ7ATdTUP5onygsl2DA8phg2sb/oLxgvqeB/lSAquQRCF0mOV145kgFQs
         aIXbZjLuZaixnhmjExcQqUMi/7TA58xrIh+aUnzBGSQw1UcTU2n9nnTqHdLWoE9jRD3E
         5wJbz3QoLZ/I+xSj9FYTvTM9zTZDBJqvPJb67BBBEpFIgBQ2TPRw6KhRdpMnFphTGxrs
         +mYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        fh=fnniqLRcXkOomMRtidFlvauEmUZYPDc3IjIyvtFtYJU=;
        b=a6AzRruDGGzq537QLHKKiHAsThEd4pl+LPA62/MR4o4BuoGrWQxWe5EZcNoIArcqtS
         ZBeGuKE90TymYOLyPQFHz5MzvCw941c4z4dxZ1Gwnh9Rh9/nhtXzU+pdqIbnLwKH6QKV
         s5cRE7TmJus8UIVXPYWNseLNSnonRRdgzSkAKK/LQMxlRuHRgBxa1ir5XA2mqAKkPtZf
         eyuA3+nv7FWgPV9pKMh1CmchEp//Jd3AosqExYFmvPWF/nsHWLi33Cmal8tbap+R6SJX
         4bxx3BiJbekO6THIw3bG1LQUnv/s6yG9CMBQVpjWVI1rq/6lvYy1QZscndGxmvYpqKfI
         xWYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796923267; x=1797528067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        b=QCQNA0AcVQZR7GCtnz9jug3BHYmaM7advfcc0J4DeTBMOcbXTMdw5gt3mtaX2QuIGQ
         l7zIR4aE+lI97yJo0PXN/lc2GZnBbhwBTop67jGkmZQPur8lTRZO2HtzZ96exd0z4PfB
         s4vTVDpXznelk2/JIom6SmyMLd+8AKaRNlgpLPrKrcQKT6WW3X+O5H10NAMz+0dMkiJu
         994AGlFUR3/KNQ5RFnG3QnkeFZRYf3GxJbJB1vqWrZkexUzAsGFuBHW2MCruDYvV08n2
         HXFb8UvwIIrxVjvIoPk4cKogJvOlHmOrF8/9stqcSvw3RztDfReau6SFH3yV/rcaRDL8
         yjxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923267; x=1797528067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        b=ycZECNVFL+40Ov4y2z3xNv9JSTpcwFvjHYW1DRCBiv7Hb0qQfD1VlpKmWbsvRa2Vbz
         du2L+LD2WcK5w8ZWnYUEOCkDEY585WKfVw2s1ACyeHdtkg2i4TBrSlloVbBqgp4vOXAv
         zYdUb79kOOh9Q0UeIEGcGoXG8c55rovAEimIWJQREBayNIQb+obakjNVJzaSxhuOYmvs
         UgBlj0MAmpPYGjVL9eIq42Al1sT/e0HRqrokoWCmdNCXgvEuyUpJryMe/EKgKK5laUAL
         By7QRroVQ+w8zo6hJzULxuCKKTpZElAsHKjIx/ty2gmw+EPm7lBa71HA0fzGawGqBNAH
         yDDw==
X-Forwarded-Encrypted: i=1; AL+hErGt0IHgO+gyAeb3YlWG+uQDr4OS6ydhgghM+n+HtekYmbZwpbnTvL3+9+DH3H3go5GP5nOCsMX01vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdq7UUO7S/6tbQ0kHY7LhxqtBQv/McAHPYw5Drzsm1WyZX+Wk5
	151TmFVh02Iq2EXs21Dm7dCLtgplQJ7H9uZ21qtCWvs65QnpfRmYXzzxp5D+87bVh3SDRMAxX1r
	X4ksNeFgw+0dFpeMSepNra9SlXSL9O4o18S8IHshM
X-Gm-Gg: AZFdTZey4ZeLyncsf/ys472azCf592mpx63GgpyPdzmy1mAjOFIGwlcaSDWHuCvWEWJ
	vCvZfx+PB+KJHFevfJQHvwrxJDmzS1fFgjGwaxUZha2/yYlQnYB6TqXQ3AxsmxwkFN7LVjDLLYD
	s9BbkhIL33Xe5hUgGPMjBWOkfUbuYI97OuAC9wbw/kQGuBuZM7sAKYUU5MoUyWT+OAOLRuOmLb5
	H//2ztInOaauGE2yncmiqLWZN6gqGNmKe204n4FTJdCE4p8O3oaeUpQwZ1GnwgM4rnknGIf/oo8
	MRAjbN9fYviICDGZpWs3dEafUkOFsZaZOcV1CSOs+7iIssZalZRY88A0TUXcAgORLz6YkD8hI2y
	6GAMD2V8/b5uX37En9iA2NUZ27LkaYOm0nQ==
X-Received: by 2002:a05:6512:a8e:b0:5c3:a0af:b1cd with SMTP id
 2adb3069b0e04-5c3b4c6c36emr1859540e87.44.1796923266894; Thu, 10 Dec 2026
 09:21:06 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
In-Reply-To: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
From: Andy Lutomirski <luto@amacapital.net>
Date: Thu, 10 Dec 2026 09:20:53 -0800
X-Gm-Features: Aa3M54q6kmsOpNy2_lVlo28TQOC2EqZzNql7nP2YJpJyBHcdMhjOpYiEp6QafLg
Message-ID: <CALCETrVFad+fNQ6_tfjdxDU8Un=Xp8YJmi4B0Ut-AqUa7KLa3Q@mail.gmail.com>
Subject: Re: [RFC] Delegating network namespace entry without CAP_SYS_ADMIN
To: Ron Harel <rharel@drivenets.com>
Cc: Christian Brauner <brauner@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Serge Hallyn <serge@hallyn.com>, 
	Niv Bromberg <nbromberg@drivenets.com>, Eyal Kazula <ekazula@drivenets.com>, 
	Gal Raifen <graifen@drivenets.com>, linux-fsdevel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:14=E2=80=AFAM Ron Harel <rharel@drivenets.com> wr=
ote:
>
> Hi,
>
> As part of DriveNets' ongoing security and hardening work, our team has
> been working to reduce the privileges our NOS runs with. One obstacle we
> keep running into is network namespace entry. I'd like to discuss
> allowing an administrator to delegate entry into specific network
> namespaces, without requiring CAP_SYS_ADMIN for it.

What you're describing is an "object capability" (where the object is
the network namespace) along with a capability to do something *to
yourself* that is inherited across execve.  They need separate
treatment.

For the former, I generally find that real capabilities in this sense
map very awkwardly to permission bits on existing objects.  They map
very cleanly to plain OFDs (open file descriptions, aka struct file,
aka what an fd refers to).  You could have an nscapfd that represents
certain capabilities in this style on a network namespace, and you
could easily sidestep all the DAC issues by using SCM_RIGHTS and a
little daemon to manage them.  This is also *far* more flexible than
sticking them in a filesystem will ever be.  If needed, there could be
a new way to stick them in an fs, but I don't think it's worthwhile to
try to make them be the *same inode* as nsfs.

For the latter, you can require either CAP_SYS_ADMIN on current's
userns or new_new_privs.  I think your namespace hierarchy check
proposal is both overcomplicated and probably also unsound.

--Andy
