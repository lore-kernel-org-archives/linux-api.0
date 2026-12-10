Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915701;
	b=WrW7Wg5KBAMjCXIS8/UM1nWEngNYZ/vlx5qphL5OS1M55Hp3BXSqhq6hP/l8wUbhtVny
	 sGRecnGPiJTIvEWiIA7c1MK1SnN2DwUvGv/WWP7kwE9f6yPV4iTGPugFVbJRukTcgGoWq
	 SHwJWMZwpXALZohY2blGfKP/a757XJvwzjmjH6MN+bYRLiGUYQAfeGm5XItoyHaFl1WBO
	 /Vz42KN8HhVhwroMl1Iq1a1dJbGp3tracoWPms4fSRoQYWhuERHl970/pRXm56IgOvM9r
	 HYbrXP+CJs93O3kL8eK8WHugKYZpAVY9q8Z9eIQDEyx/GsFDMZ11diXhMZaWF5EZBZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
	b=wr0sCmeMAFBUne542xzz8kfIYcWt6JDzVBpPNLMkvbN8B2DWRkmAyD2uAnVK0fqDzgek
	 3CZVqqoBt735iwMkysPTB8TyIdN4axeTV0zLVGADazE9sTXhwCfAKH3RATJOZMeaI58j+
	 baJR89PTsJY/Un8eW9mVEm+4V+Hpfn25ZPRGL2zqlxZxTR/jpGcAxrkTrIZPIF6W+gpRu
	 Afi7xTgWqPaECuoi6pcQjbL9+LFiC8H8QCTqi7c0BzRrogFb/d0wx1s8QRl+igTk1uX5Q
	 EJ9jnSUTveTon/MtQMDKDqGP1nyB5rwS/szKdDZZ9Ik1Zg2Tq1n6cNzS3/DsdcyMQFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="FPS/IHv7";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9147606A335
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 15:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9147606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FPS/IHv7
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1844472c88.0
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 07:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796915700; x=1797520500; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=FPS/IHv7I5SGbolSCzUWlMeTIeSnwDWagZSO7Ib0MLzwCcUGLQf4MgQ1vsY7n3Ch5Z
         Qtdjfn0ey8XuiVgOBFuUibJsGrtWNzp17V4a0FSgu9H+EGz5fyXoZlXQZV/MVB9o0OQ0
         BGjWjTPHKwVMN5yg7n7WfGAzpeFeEwhAIQFTEHCETgOMpHYZEafPlwAm2QslobszE9AE
         ZfcIJnDRchSA3IG3SI5zvvlIxyWFgZ6FTnxINdHOyOXuiUmtMF7EFrDs+NYLHZUsbgHQ
         qdiuFauipl6nDDnYBT3pL0HWOk0xq4H6I0dg8H82zuXpX5yDKC3ZcoM3aooirAAyeFnw
         V3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915700; x=1797520500;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=eQDmvjnGC+4LnMSbPOrUuU2FcXPrC6XZssPH0RjyAx3IREkGYV1dxG+XcHcZOaWovV
         qlMrHm5QjuFRPaLMP1WBTAmaHH6/ygK+PiYcisSWDU4X02+xr3Ycgxr8NVP6SFygoS1c
         Xy/CfTWNEvQV5CcMNDqNocdncUWnW+4fJtKKbVmLGpm8niPCQvkgkFLb/2+CXYBqkSr4
         pK6tjRDdodgfKLky7uG/2OdVzUKDzf1f59Lc4xfWckV3W2Xxk0dsH59bPLS4q+GEU/+S
         nzds7DpX4sM0zvjCInFOPU2adPTCf3lqI7k+wXz/8plRXeJO6ltos7auKQlCwcGiE9+H
         gYtg==
X-Forwarded-Encrypted: i=1; AL+hErF796a/hL0rbN7rl5wMgj2oNowWN55mRj45N/QZdiMSTecSWH3aNgl6684iO4MAEdNvkct/C7kcvyo=@vger.kernel.org
X-Gm-Message-State: APuU4Z84nqK0Ji3I4Nnfy3Tbv8JDL5dtWGaYhO+3rhE7Xsr85zaQltZo
	NQnNUbKvHAivRafX9+5UFo43SKNQSD2cLwa/iR+oqS59JVnDq/zERcmA2D15RV3sbg==
X-Gm-Gg: AZFdTZdhQ9ERYFqYawDkc0RrbfYrVI/DftYzP79DwzNynuu2E3/dKFXWlnWjy6b8WRu
	fXeOg5+gxHlFGjY6Ya2tRwVW5hCe01VIYtjsH1XEKZpVLDDTNTY3JWnNaLXB0NvGzHn1ecb2Oo5
	XZJqOaarxy7KWGBsvuIBxGbptFb8uiAKUxhXrqa2eQWntm7IEqG/bRMFhMDabHCSCRAYvhBYG4s
	sk00zAwxbO975IliUhmwDhY8sQ6ajKdcksSXpFKsd1LsOYJ8M4HvCS+Q4KexbrcqFLofAXMj62I
	gwWm42YUIh/d8FLGk9krPHPboZA7npE5rG8OTKrL0XbNjp/Ga2X0PsqUOoH3cqUBa5JadmRlDBv
	MfnqxDBCnstb1obRqC12tOXD7X0QtT0vUcBXt6g5VxKmyaezUKaPqyh4zuPs0gFyRSIIYiTt/nO
	h59gxTs+4Jr/L8JhdivKeMx1ruYm23yeKlflFkKjab4tDgN+YrY6EfjPTR39d1Jct9DILcOJ57v
	8mTtFi2Rk7KyIqgG3gnzFqZJGqwi6xUUNsQ73J5Wj+DL+6LgfPjJFRzPNJ2n1EE5gQTvoiDqFxo
	ZAXEyYVUuU3nJ5vRjvASo9tGzZkninWSM2W7hIDriC/dEq/mIop1kSEasNfSel0P9v9DLQ==
X-Received: by 2002:a05:701b:4246:20b0:15d:fb47:4268 with SMTP id a92af1059eb24-1b5fe8a361emr5260446c88.21.1796915699610;
        Thu, 10 Dec 2026 07:14:59 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm18680157c88.6.2026.12.10.07.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:14:58 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces)
Date: Thu, 10 Dec 2026 07:14:46 -0800
Message-Id: <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
Cc: Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 linux-kselftest@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
To: Christian Brauner <brauner@kernel.org>
X-Mailer: iPhone Mail (24B156)



> On Dec 10, 2026, at 6:27=E2=80=AFAM, Christian Brauner <brauner@kernel.org=
> wrote:
>=20
> =EF=BB=BFOn Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wrote:
>> I'm thinking that this isn't a problem (except with LSMs, and I have
>> that covered).  So I actually suggest relaxing the rule so that
>> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
>> allowed, mostly for consistency.  (I'm less comfortable with it
>> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
>> least the way I've structured it.)
>>=20
>> What do you think?
>=20
> Yeah, that sounds totally fine. The caller owns the new user namespace.
> Which means they have CAP_KILL over everything. So they can already
> kill(2) whatever autokill would kill.

I feel silly :)  I came up with a far more elaborate argument that the calle=
r could still kill the target, but yours is much more straightforward.  I=E2=
=80=99ll update the comments and such and send it out.

