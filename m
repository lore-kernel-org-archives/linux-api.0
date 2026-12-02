Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251485;
	b=DBUEToacBqNydMCF4bV61I1BBbkhTH+WKlJLbvqL+gepdO9ii75GFvcYpjo8IlrkGZWR
	 e48E8wIBQfoO/8a7uAsYES0+Hb+lzAxR0iA624HZ3ATapzdHN8mj2K4LzYU//cWb5/Nka
	 x5EXnUhFjPGnCbjNrX8wcA63UJI89SzAHgfG2uxmEl+nu/0xrsdhwJ5luXcU5SRXe7ggM
	 X9TuSXkXBDh/D5hBsRCk3TCMx35F7NiPAXEwklg1UMu+6UnH2Qcz+U1Oo6J1lmMAxN6eg
	 DtWnOuXPdvT+XU5SRLhoEzHVQlF5ZiyqcXSEdWLVSE1sro3yuP1JcjjwjjF6AthKGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=nzG0CPlwBpHedLYUs20v8fXRMUKwvMXzFXLxHjLqKOw=;
	b=4w8QeybwOq8cUWC2e9RYI0rjgn9eqCP32ZzDpSLXPREPaNptQGOF5QBb7/olcgtND5kT
	 4qpQaMqdWfYz2JjqTLkaFdM3I8gw4wJEq8OO/SILy5W4ZbRGmJ+oNGmnLvQGvlOMuPgO4
	 OZVDE+ryDgV4IxZZCh4YbTMgUXJetQBlYxI+hYXHO7my249EuYbVwO72RERXk8Hv5OjQ1
	 2addehEMZIUrf0btKjHxq6FgDevR2kAA83cYC0gApcRdsFkjBicOnzN8mham/rXE9bJMz
	 3cnZAPdUTheozbg23KW8WPjh/MkgDrTjmXqquXyaOwGMSy6obE+zyLR8J/5ElfzWV7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=V+hbV8Lg;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D95606A334
	for <linux-api@vger.kernel.org>; Wed,  2 Dec 2026 22:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D95606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=V+hbV8Lg
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67bee1f693bso10552950d50.1
        for <linux-api@vger.kernel.org>; Wed, 02 Dec 2026 14:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251484; x=1796856284; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nzG0CPlwBpHedLYUs20v8fXRMUKwvMXzFXLxHjLqKOw=;
        b=V+hbV8LgF39FA86RkJjdS6SYZe6j4y8lxaeNvcwLFEB1BFZxKQhnMlnC0fSoyyzPhS
         tmMujhKF7e+M+rulazW/SZ8HC/hHbJR/wnx0HYogQLfDTS1n8bA1oUyC5YPjJ95o5WB5
         XUVgaC+lbTv0egMYCAtA4Aa129njvYD3I2GQA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251484; x=1796856284;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzG0CPlwBpHedLYUs20v8fXRMUKwvMXzFXLxHjLqKOw=;
        b=hFdEpHFCQyiDChIE2XOfx79K5Beray+OwS9j3SoyP9IdbKrFIuWFoLBIAeXGINNrQx
         gf3sVsjpRPSpbjZE3h1asAFQBHQ0csgejrFUH+mecxHhjelI/FBjQH3C1UfXF64imnF3
         MUmznJb1Wxbw1zs8bckxLNlot6v/HasnSemiVMN3phlNho29UsLIopbtMIn8x1EJr9mn
         z6jxxedO8kQaCoKsOdNcBad9pf4wONjlXJsak0wdWkz9CVnEjodXwSAHiaviErBzfjmA
         I4vqjli7l2lXdgsvec6DYZRi2+yD4Klm8wTJ1PHkf8r/KGXeGxSNySPRBeqqlXEgOZME
         UQ2g==
X-Forwarded-Encrypted: i=1; AL+hErHQfszh9p33MDOJRNpkCH0VELoz2kK4plL3/PVhP8rhYGdhvk0X/24OoKhPSg/9J+QhhuoON5LqXvY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/z+o/HagcvhSCXnBKOXka7PLlUy84YXl0zqc5nCENlO1Tq53TH
	6vMIcLtM2VXPsnCjXDPwI1tJw36hmhnn97o0+c/SFi4XfLf65bMEyQ6V3L6q5OsTetY=
X-Gm-Gg: AZFdTZdo+QMMSJPZOyEbjL7J4vdOQzh4gdcXSamM70BC1tvsUDP7vFdNF7+yo1w+wyY
	3rwUzzTPtxVq3UCXM8UxSZ73nQe+Hf6mEiVAqX5RdAOqT9Riz8TREm5X5SbNiVUMKsm19nweihy
	Z51s9Dr4TLYC0q9aspi/Kn3kC9gPcCrJMMTA5T7X5CX1odhTpjmOfKjfJnv03925A+rEj6G+qSa
	Ate4pUfgnefrx5M3k42ow5PH5fF6XQKdJqQ9nq3mBNSdBGf0LFPPzkeUgOOjNVZurlfJWRy7TW7
	C8mjs0s8YZOTJ3K7x9HzQiPi6nrwAc1gYCQmRzezS7cgGawKM6Q9ztELUk4/2BmmeYfQjHEHk1V
	DZdeTFtFjN1kibnsymoCnwdSMbuQqGlG2L40ILTy/dUkkRIvK6uOj3fjUyX8D3RDfcs2eoCALEj
	OJw3Z3+JsHwlCpRauV65NXijtOxlLz5/lBkr+8hv2CjsQheTbxf1fd3lKoRL6XRdyGPG5pkWpEe
	AYBFbK0EizT21Qok38FQ9ffULeljNsaxXLGQ9ImZXiYyZ8wJ4nmssdom1CVJhiGXY1aBf+ERm4r
	M9RHvCj3XiFxc4Lxtig7724Mv3F38vfrgqtZ9O8voMGROI8WGCUwfhTbdfidUvj/RgmBOTqXt0n
	uH2NEevd0OHcm01lixI5KwD7WeT9reQfh8hLaLVuH7LkXd9EWXiRhPG6FH0c0PImx0gHXb4BdLE
	5Amtoe0qJmy2vKwXnU3ZLIr0mF4ZTaoEZ4nLt6lKyhUvnQO24fJQAPLF7GHg6wCfmxHqMlNJ/0u
	1LAj2cGS8Rt5tmQTVnD4f4=
X-Received: by 2002:a05:690e:bc6:b0:67b:e31d:6eec with SMTP id 956f58d0204a3-67df43f2fe8mr21330084d50.29.1796251483871;
        Wed, 02 Dec 2026 14:44:43 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3394796sm18831967d50.17.2026.12.02.14.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:43 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:40 -0800
Message-ID: <be1e122ea04dc0eef367f448f24995f1710239e3.1796251200.git.chris@chrisdown.name>
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

include/uapi/linux/liveupdate.h documents the errno contract for
/dev/liveupdate and session fds: ENOTTY means "the IOCTL number itself
is not supported at all", and EINVAL means "everything about the IOCTL
was understood, but a field is not correct". luo_ioctl() and
luo_session_ioctl() only keep that promise when the command number
lands inside their ops table. If _IOC_NR(cmd) falls outside it, they
return -EINVAL, but they return -ENOIOCTLCMD (which userspace sees as
ENOTTY) when the number is in the table and the full command does not
match.

This matters most for feature detection. Say a program built against a
newer uAPI calls an ioctl the running kernel does not have yet, such as
LIVEUPDATE_SESSION_GET_NAME on a kernel that predates it. It gets
EINVAL, which is exactly what a known ioctl with a bad argument
returns, so it cannot tell "unsupported" from "I passed something
wrong". A kernel that returns ENOTTY for the same number is
unambiguous.

It also shows up when something probes an fd it did not create, which
session fds allow since they can be passed around (eg. via a service
manager's fd store). Current glibc sends TCGETS2 from isatty() and
tcgetattr(), and its number is outside both tables:

    isatty(luo_fd)                         -> EINVAL
    isatty(session_fd)                     -> EINVAL
    ioctl(session_fd, TCGETS, buf)         -> EINVAL
    ioctl(session_fd, _IO('T', 0x40), buf) -> ENOTTY

Documentation/driver-api/ioctl.rst also says an unknown command should
get -ENOTTY or -ENOIOCTLCMD and that returning -EINVAL there is wrong.

Let's return -ENOIOCTLCMD for out-of-range numbers too, as the in-range
mismatch already does. This does change the errno for a released
interface, but the selftests only expect EINVAL for known commands with
bad arguments, and those still get EINVAL, E2BIG and so on from the
later checks. systemd's fd_get_luo_session_name() already treats ENOTTY
and EINVAL alike when it falls back for a missing GET_NAME, and its
other LUO ioctls only issue commands the kernel knows.

Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
Reviewed-by: Pratyush Yadav <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/luo_core.c    | 2 +-
 kernel/liveupdate/luo_session.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index a9215eca9e7e..34422b81beaf 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -394,7 +394,7 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 
 	nr = _IOC_NR(cmd);
 	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
-		return -EINVAL;
+		return -ENOIOCTLCMD;
 
 	ucmd.ubuffer = (void __user *)arg;
 	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 1ed914db513d..6ea2d3d36f70 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -414,7 +414,7 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
 
 	nr = _IOC_NR(cmd);
 	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
-		return -EINVAL;
+		return -ENOIOCTLCMD;
 
 	ucmd.ubuffer = (void __user *)arg;
 	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
-- 
2.56.1

