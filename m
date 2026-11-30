Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067097;
	b=RZF695tMTI08TGA2sL3A/jtRo4K+dStsFXBdx9Y4gHIDqGnYrfjMcdpBbYU4s/oz/Azq
	 Re/voZLiP84z4I4Xawf72xVNJoGstShZdXex0rwC7hIJe8fnb5+jnStRH9it6mLgftMGQ
	 JlmlPNXUxbzbnzAvyLs8bokeeJ3nvmuQzyESimEHZiS+d6M0QKuFQc1HDHzdPBgCUNr2Z
	 ZgNd71o2kUJgganBY6cuI7Q1Rht6L/qRg+4GHzc7jzLuwHKawioVda0KujiiUnYpM5xOX
	 T6f0slPnJj2lGJR8sZViXVOswWAbCoHZ0NpqORVLyczwYfaVnKv9pDvehdcUaJKYkiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
	b=M5bhlo3M6TYB+Fz/UkNvw5BJc6SSEarRtbzpeWkkizO4JZsbzn/ZzEPZm7r5lcu5ohc8
	 fA/H8HCu39lHjJhPUcn6ratVUP4382REk25Y/+WedKosdzuUfxS7dEvzARNTUN7s/c7jj
	 CS/DV/nWh/JBSAVpA8r8glM6NfNtcfNRyUlftYk3WhP8C3CxmBDZHjlWE63hxKJ/o7HU0
	 pv6jG+oQ38dQFeGZ/aLJQjQj6eC6YLVq6zLB8bpIHypX6/3fFoRR8T/7XVpEvklHVJ6US
	 cEjqXX4h2bMwim3QCMmiqynt+H91karghrdRsSYs9zCZ1obgeg/V3t5wNw9EBU0lJLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75653606A32A
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75653606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db3a48dc6so13156842d50.3
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 11:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067096; cv=none;
        d=google.com; s=arc-20260327;
        b=lUbIAbE5jzUBU63ls8LKgCYUkACToS57sU17/ESqs669hPttpOtT3Fe6mxq81rAFZc
         IPd8mx8v+Fzcc6PFGHybd1oiZMMvtysMaYlKvDyUBszdW0azuvRHknVp6MuPr2p+MdKK
         zQpNudfgaYkVNHUYaS54Mtb4u/mBADmGp8WnR6nplDeODMRFqX1itx9Dx6KUj3+NK6Q9
         XOm7m3nnncsawOVLisz4AKEf0AtW1HnrE99d+NjR+MytZjnSaX+DBRHH47+32Oxh7fNS
         ts4qoKNYHqLAwh3jOlRf0MWd4rhrfp/1JiDczH1X8opu6d2a9H7a7Q4B1s/JtJEQCmxS
         c/Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        fh=7tFzoJXk1RU21W7hR0xXGv/whrEkMhE71fUD9byJNlo=;
        b=hemcyJolbQHoHM5I7WmAr6m5ocN1LNC1b7xnahRpoLOl4La6GduEvVi9Fk13vpOIl2
         Jb4a4Rj9PQhHrPoLJguUv04CfZpa6IaQFO4vvgD2b/TOYD4BO3QCCm+3wSJZa69Bcijv
         3MXtEKSLVQSJYfeeciLzs7CMluRqLbQdg7lfmDtGTlOEa+GCPzOvddN2hppJ6Sn9335S
         JG6DUpuvDRiPCK2M+4TFoS4ePeu9EXBdE2cy+Os4urH2syiIUQ9MICZCPR35uZhdgdsS
         KfTaBpMcaKVEIJLs+QEk5+D3eDcrjh9VsLpmqS0QWhm7XYXG3vVJ3jY7aXD6L4/AYWqc
         E2Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796067096; x=1796671896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=PEuEelGyXhdRAar8PDfzmPiPpttUiLyIHdESDupTaUaL5FSCegYgYm2BXuecJnMctm
         19aIV3rP4VzftmgFgClKDsH4WZUzlmNdQgdj4xR8ehwuNNAhdIoEBES162etW3e8+N8f
         X75z/JYcBT6QlRW+LcSjPkKatHc+u8TYj7dqjZ9A/1llGxLN/9jzDbxb2ttnvIpDQxc3
         DyAnJKlxFjB4tk+NtX+j8ayDn+nSSjLA1SDTRfcUA0Pqz8NdjKrvBxKeCtsp4S0YXcKF
         D4q3rkRrj8mLH2ph3PSjS++d0ANH8jzgBRxF5+Tj5uNGlMZUiXOBHxHxRI7yR9MfunPG
         KRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067096; x=1796671896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=XdyrFLW3PB0i3PW0Q6jZt5sQn21dZPQ6CDkt/cFwLZAa99EYt5sbApn2ypO4THb95t
         RAXI2o6GplJjF4rOMao48clsEOsHz7uNy6AK4LqvufuzDX0jHbqSN03/39kuX+fUowe7
         5HZ7VKp+QKz/QraL4oftPar7TMmA1ETj5UhqzT25Y3KlTVL+qeB9I/oWqYNehdB9XRym
         cbkLflitoDw4K4mwiwZZ2t9QMHHblRwQOY7vXJOvGE9rc8dO8/9yPOd6inpA0uJ8VQob
         wxm0VBEsqy6VyowWuwBatoRSnUK8jKUMABawsnNuzO6NvFMFpS9oCdfczBx6yBC4dW0m
         czog==
X-Forwarded-Encrypted: i=1; AL+hErFvQWq7Oj4PESTtIiIKzS/yRGBQHCrvVizpAE15DN0Qup2A7rFF3T/67t+FMclhW8IeDriW1jcJYKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9T9UrMh3eV2++C3XH/0wf5X9Ryi0yBfKr72IJvPobjAF5uJtKV
	CHQ6sq5CMP04ldpOQO5Ose/9yUKFBq+lqi2KcLsSa0c/2pfbyE6xdn/ll5aWjWj/e/C/gxQDLJA
	9SciAOOCeMeqFakxb1IHlt2/BILOCeDIPfgEZKNjx
X-Gm-Gg: AZFdTZf6anv0/yBj9mF83hBTlGiO6/uVMz/pAeHsDk4KKFfhWktPHZsFptqTEmL276M
	VXZQfDipI9EUhats/01WrqJLFOEoh5gFbWreCp5WSfGSYj9LqIIssejp6+U2DXI9CrOw9Wb2TQO
	RCE+TaAH6jmum88JonXgoTF2F9kJkU1OQ4GG3FaTQ0759bMyVmVBCca4xfm0NRWPVWTxIru0oJH
	mMfcecsWDKjvwJB8xbr1A9UqvGPKkBE7kGcTfY/HyxLK+iAT9FQ3V0ZOfPLzWxy4roLSXg+Pkng
	0q/FrrnRDmSP0zj6PZyrph5EFiH0vR28D3N056u8jjBp1qJdQ+eyiF5LbKcSxplqHAJN6qVVNS2
	pslVqqbm5kaVsa6BbJwB0YGDfBwIwSOot3WUd
X-Received: by 2002:a05:690e:1444:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-67df43f279cmr12117246d50.30.1796067096469; Mon, 30 Nov 2026
 11:31:36 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 11:31:23 -0800
X-Gm-Features: Aa3M54rj6RGojO49SgiXSP_2-zkb2g5ubFsZHJUbtaW9Pa2HF2zEsbJU30zucG0
Message-ID: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
Subject: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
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

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> But I really really want to merge CLONE_NO_NNP. But please call it
> CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
> it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
> going to be confusing.

I agree on the name.

I looked at the code.  I think that the core functionality would be
quite straightforward (like ten minutes total writing the patch and
some more to test it a bit).  But there are two messes:

- apparmor has this thing:

commit 9fcf78cca198600b27c44b4e50f00f8af3927f17
Author: John Johansen <john.johansen@canonical.com>
Date:   Sun Oct 8 18:26:19 2017 -0700

    apparmor: update domain transitions that are subsets of confinement at =
nnp

    Domain transition so far have been largely blocked by no new privs,
    unless the transition has been provably a subset of the previous
    confinement. There was a couple problems with the previous
    implementations,

I'm concerned that the whole mechanism is unsound with CLONE_CLEAR_NNP:

1. ctx->nnp is a single label, but in a CLONE_CLEAR_NNP world it's
possible for a task to set nnp more than once and to have labels that
are not logically subsets of each other at the times of both
enablements.

2. As noted by the comments in the code, it fails to actually capture
the enablement of nnp -- it captures the first exec after enabling
nnp.  But one could set nnp, then set a malicious seccomp policy, then
CLONE_CLEAR_NNP, and then exec and change labels, thus compromising
the new label (but only scoped to a new userns).

I'm honestly not convinced that #1 is an actual problem.  #2 is,
although it's arguably a fixable bug in the code.

One solution to both would be to disallow CLONE_CLEAR_NNP by an
apparmor-confined task.  Maybe this is a good enough solution to make
CLONE_CLEAR_NNP useful.


selinux: The logic seems to all be in check_nnp_nosuid and its call
sites in selinux_bprm_creds_for_exec.  This has a similar issue to
apparmor's but without the exec complication.  A malicious confined
task can set nnp, set a malicious seccomp policy, unshare and clear
nnp, and then compromise a label where the policy did not intend to
grant permission to transition to that label under nnp conditions.


The problem is that my proposed apparmor solution doesn't apply
cleanly to selinux, as there is no kernel-level concept of an
"unconfined" domain as far as I know.  There is a "permissive" domain,
but I don't think existing policies use it for the unconfined domain.


Anyway, here's a concrete proposal:

We add a new LSM hook clear_nnp.  The logic that one may only use it
when unsharing userns goes outside LSM (because there is nothing in
the hook that indicates that userns is being unshared, so it can't go
in commoncap).  Apparmor implements it by only allowing unconfined
tasks to do it (and apparmor devs are welcome to change this policy if
it becomes useful).  selinux adds an actual new policy
PROCESS2__CLEAR_NNP.

Open question for selinux experts: does this need a policycap at all
or is the handle_unknown mechanism adequate? Should the existing
selinux_policycap_nnp_nosuid_transition be checked?

--Andy
