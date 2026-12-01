Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796163479;
	b=2dPfEKTlQA0MHmIErnoHL+8360sqrueDlg1FejqyV0JAAUmkFcuG5RcA63yp/+TAK6ET
	 9kNrg/1+BfY5sZu66/3NCN1JhvForQL0tU3wGQ3M8+TioMg0EduD9C8SLqKUGMGUbxTZY
	 FgBIRJBMHDYUX5Rm07rCl49p8AqHilB3XH1+kcEYROLHZaRSMP6dAh7wviuWDeMQgZgRm
	 nddbBHS5g6p1HJiT6uoR1EEWkRpyVSAKsO191/AePLYWqAjg471dtyjI/ezACDkiZ23sZ
	 OgOGJ5mqRSFElOY4IGNgjn6zvbBzzMO4XTUodP/nGlO4tOUewTz2SohnQOeDIFS3c+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
	b=x1oaat6ZuBYjVpduvKzda1yMXZr23L70ytGGEcXUXU2g4Rz25QVzXaqwvVvDq/6QzsT5
	 Ts2FGpWxiA5blhpAYvOV0fSVb2aeDvjyx1vdKSl8kCNzWBDxlcw+qJzdp5nDJ2X/a6lom
	 uTTg4srHzC92g20B5Hyrs5xf9BrMxfzXXjMPvgaNWqv/wcpKyIU6943pBiI6suqYtX0zA
	 hryqI/VDe9ZPPwaHBnMaLQqfewNx+4CY1fAlZ1536W/L7uca8+jILcZaXcAn51eLKBsic
	 tVo0D9f5uwarpR6NTToosejkGhg3fPfqppAxG6NCUsuRcNOk1LuUC/ZILEfkj3Nkngg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK;
	arc=fail smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFEE606A320
	for <linux-api@vger.kernel.org>; Tue,  1 Dec 2026 22:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFEE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae1fd4252fso123259431fa.0
        for <linux-api@vger.kernel.org>; Tue, 01 Dec 2026 14:17:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163477; cv=none;
        d=google.com; s=arc-20260327;
        b=L97nMyz0fNANqKyPS93QgXluWFylvMDaCqi2CBJA4iBXr+p2sYnN7aKcCRmFT3Q9NW
         T4UC+RhNJ2pYTWhM5atfdsH+LqmhAWqmm+2kK9yr5lbegZPp8yzzgMLD47XUJgXCLona
         GT3iRqg9/Jp8sZxbnEPY16nPkVgJVtf7wtEG1NkxgMqzJC90f1f3rVDfqxlsuuBVX6/F
         4Ypw5cwqnRfhBaJgEk/x+tHHV5wP10wI+Kjr2W50hLMFnjA5uwRHY1xMEgtzi7kofIG6
         Cm0qIAKml6atbbeayt4PLYew871mCRj+NC713I2RBLreWrwY226nilugC3n76zWetxxN
         2wIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        fh=G6xdS0DZyQvdMz8a6/uD8xskB3nF3VOpAUQomAzCr/4=;
        b=HChkUGjmbXoS0ZE6ZtrBkPuYwuzBf/DbPWRcvt6gJurcRyl8Ld2D43qpwRAp6crCbt
         6CDITyiMFdLXmQBsUJkusBomeQhRE/R/VtKnRTbZnNT7VAsDEO2i11/Ippry95v/1sCY
         za7jf1voTuMiM25LobGPExyNl8NQvznarEiWCMbHS0OP0FbDkgjMm5WvKdhDTNT/2XSE
         wLHRgoDwcSAo+thkGVocF+TwMiH7sRoDljwbVTLmrIcMGX7nqtN8cimvok2J9Tw06C9k
         aiDfTMc71g7x4draEomZg7pkWbxHJSdbxJH6oiv+B2xTLng5iKc+0LT/LVd2s7C0z1bi
         stkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796163477; x=1796768277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=K9BFnPDKGjZK0Y6i8iZXxMvtRBcumVRnYNPOkmZKNsYgXssNteIQPNXksdjUzSFTkp
         QGMkyCALqUyRbOLTFImHFSFytZzRl7cX+VLV609lfbN8HNB1p83Wu6V5o1gU1B0e38GJ
         3r1tuH8K7W6bkPOLhGFeabYI9wm+fRq/wCnq/cyRZ9Sad+rRUjYgOFTwr84PlK4VdKAs
         X+CH1B+khviEE6EfkDfkj2MGWzhMg0n6SnzDIIGYdRX9Jk5vaI6kHYXknkPrQwNYTd68
         6/N7AR5wXol0wjb9gTpOu74XB40pPfXxtn0fTl8Cd+p2i3nYcBaJfcVD3GdmejXN8a/e
         kRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163477; x=1796768277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=gLGr/hLPTsGep8TT+lrYrzFHysMC0ABbJEELhY5Ge4SwAzhzaXCgivGI1uJrZEwV2p
         ejH2Qj2rtMIE7ed0wI9dXQghY4bUZxTzsZmYORHdiZt9Bbj0tQtLLgzPiEF9s1RsAOoq
         ytURpjVTC1f18jxb48ox5X0BUT/CL+rKrBgcJI74hJOyDcgrS+sM4A1NZWrQzRXhVBtI
         UfNNeGvKJWIRCT4htQ+oHh4LQl4B+nNS2ximuBtI2rC5bx6pns+ZhhcMSqgm5xhs9R8d
         c3ME+OLfrx/aSDRnXU7ojtWyue0rT4XeJtQ/kTZF1MTrVu3bJ7xjy/r70ifVpXgjqK1P
         5r+w==
X-Forwarded-Encrypted: i=1; AL+hErFB06fThq2VFIOEuEeoBf5zROw5IAaItqHHdYCxB8K+NsLyEio8teSpOGbBypWUvJvfJdP3y9pAG3s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bPZrXIDGLYCvow6WfWLIsJ77lS77CH879oTXZqkmelEnrvHnB
	uOuuYmEWnD4PiBk1q5cBhM2hDDEp8eUM6VRc76oxGx1+L+/loeQhpsNJwBTl4vQQcAQ6nwuEjTt
	AUXNZH+o9RIFEwJYs82fHfhy7n8n8XIIscYbc7JWP
X-Gm-Gg: AZFdTZfSCsvD9VipCoyAsUhO5SNt8StuaxAUhFVC1TsUk+z9yum0sVnkpIlmep9jf0b
	E0v25U295qD/DqCxk99pKvIUsyD6/47YOpYDW57vbNXaJOaxwiqXQqld4XZU/dAbTkQ30W9O7Vl
	dEvzjN62pVcUvs3dNqegfTVQRwY7RnLD5nwrdrQnUN3O20EE/DuIQxPwtZeBq9qI/7G/Q7JALmf
	Wzkx90wpDYcuR+p+anS6wM81Q7ub1h+SC1V92df7qXHTZe1vm0A2VRXkv5fvIQ+kUfrbKRZaoPm
	hFYJSfepkTX5L5ZTl1REeGw9TPgEkBwCEAQKqNExtt8IZheVOcPCUVnDRlJLiwn9Jwucg1gc/B0
	VEGTP6mB/rdFvW3B46SlrMXcms+su/VXtkA==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11593576e87.11.1796163476409; Tue, 01 Dec 2026
 14:17:56 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
In-Reply-To: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Tue, 1 Dec 2026 14:17:43 -0800
X-Gm-Features: Aa3M54rwqWNHHomGED6PL9OOiKf3mzRzZcduQj7JRPZu_gNsgdysdvmxFfv5SCg
Message-ID: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > when unsharing userns goes outside LSM (because there is nothing in
> > the hook that indicates that userns is being unshared, so it can't go
> > in commoncap).  Apparmor implements it by only allowing unconfined
> > tasks to do it (and apparmor devs are welcome to change this policy if
> > it becomes useful).  selinux adds an actual new policy
> > PROCESS2__CLEAR_NNP.
>
> Sounds decent. It's fine to add the hooks later.
> Send that soon if you can. That doesn't need to hold up the other stuff.

It's sitting here, with apparmor and selinux hooks and a test case
(AI-written) that passes:

https://github.com/amluto/linux/tree/clone_nnp

(The code is drafted partially by AI and substantially cleaned up by me.)

I'll send it out later today or tomorrow, but you're welcome to
comment even before I manage to send it.
