Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711012;
	b=zdNsTsc11AEN2iBb/+3NV0eWDIpVf6Y7Enrg1OrIjwItM8xuDTTGsVlK+yYAHADdZ70O
	 oX16t2aQ396DkflJR4MoaAtXMXnr5h7Tx5FhNrx+eA/GYfKIhukt0FP1xiSrQYByoVn7L
	 zfxqFtXTZK8/JhvfJj1vBBOFSERJyj/NcUujp57TKJdEU6pLZEvGwEhnbvBDlz0pDitaj
	 B+wEEVQnDYOABxgGZ0c8v3zTeKgwdgBdRsE0G2zSldtMchoyJIlY7v7eNfRc+J/NEkIVV
	 rOxYOjXAJGT1sYBJmo6R6WF3c1Y3jJZFHXbtPqiBdFmsi1ukgeDrMKm54pD/Ulaj2eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
	b=B9jlsydUZAwUAN/pnaqOv/OlSqJAX7hVeOo3d33JWpFPqFDRyYycsTvNbx9wVQ6Gs1MC
	 +C2iVRYMH0lvpKCVAVxe6oV7n5thh1hs43EqRqq+eyKpaFmrOMs+goED1jL9VVvo5h6HS
	 E5GmyMptkMQHyS6WhpSxssMSGz94moCwNnG4Lg0OJLttoi75svIe+PX5pn6ysFTOPYNw0
	 rNCPiP38ZojrpMH2TOGvfC5z1fxbxgARm/uAnuI0ZyWFs0M9gyu9UnjAG0SupkUvFFM5B
	 s6DnWXDAF8l0dzYr4QJVx+DWCeCtUIBLNSiFYnFx5cgU77JFz8OlcQDspNt9UJk4V9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="Rm71K4F/";
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B889606A333
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 06:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B889606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Rm71K4F/
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b502b9b702so42093027b3.3
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 22:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711011; x=1797315811; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
        b=Rm71K4F/CGyhdfGwiLQxif0dakzYCyEmoIFX5IE/xRPnNVq7pX3fekAclWBGC21ErT
         6VsaiKVby1KUkh40se7/Nx9Qvcqed/U0mU1IR6QQ/KJa2G9thmhdq0fknMHU4FpxUpsG
         54KPLlu4iUM3/ugfY8Gkm2fqwqNj7mllr+KO4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711011; x=1797315811;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
        b=Sfz6eMmPBCamVq948cQ4T9xQDNpxRVoCoUmJAy0AQaR16ALWaa+ar2Bhw3koLDs5nh
         fiKB5hSxA4pFUBd0yo4m3HJrBQvjviGVQD3X40iUqXshU7+JrgMjmPBBdoAXUpOK5VdW
         c1pUPd4Ai7KEsHhlu5eglOLnfsoQWN5jr5LlBpyOMGSHU5BHFAllseFapMGKL1sCKt76
         2zrxmJfneIA7C2qmYq6K9ZgSheEudw8xlHJuGoyayu88FpV+m5hdG4bpuHe2j+PD4uC7
         lAh8IBtHPv4R2cegEfVbeebMlezfL9yssk8Q51qVdRctrgt5v6BTTv454eC4BuFFilPQ
         h6cA==
X-Forwarded-Encrypted: i=1; AL+hErGSiN0yfbfMjyKRuv23EURH4fjRlJC6wYKbuxAYZRo4rUmU8hYAe0PxnrTgpwodcINGTBh8j4Gx1xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgD7/NEtnPDR6gJ6SGoYi+atYGk2JMf9Okj6Yq5w4AUr3QJf3D
	qn5wy4oTwtFMvS01HKzaqmU2B3GdsK0vr4NDuQ/c7nppIuMnWCMHCQrtVVp6d7FF7Pc=
X-Gm-Gg: AZFdTZdCku79Cn0dwmfpGKdUJBnD6X/dgXURJnuDUXeosdn1c7Qh+S8jljPuQoB0Bqr
	nw8r2Bj6jwTFHST9bKozDzygmIcEU9eCSQOLq71CajsuKCoupoz9LVnP6CD2iyMsrX0zXxRut8M
	eZyVZv/EIjEZ8i9VlqYJXIV3aFBCbe5iwjSgS+eA3wKSQ4iMhstBip4aCsh+NtVzOmkOuWDEPlG
	18+nREgX/RhloXpi9M8OlqnscCShBjh5yINyByuA+fVMssT08g2WCb0jbJhZSA8rhvlPI2GNfjD
	xqTgtCI+8Rq8ygTNleV/zT81Av7ukiCqSboMVEsI0VQ0EscDfLKW3M04WBaFVnS5GR29OdVyM4j
	rza/7YQv9whyLEWq1I/FtvpUWlzOH+jllk3i5q559JfiXBulvl76jxozGL2AEp5ICwxE6n2IcPe
	YheilY1XcVDHKw3p/rW8z8zq0KnD0clmzvj80UOp1Ann4ryUrllrkLhTC5cr0VBV5J7Y9QiCmGx
	M3vzDdJ2SSTF6+L7WXdDMuY/B7+os0pYr9/piMjLwEqbtBwvfHYEpWJbLrUQIPTU4z/1eQ4zYbb
	sKQu5ydn7P7Ri38D18D0TPD86m7q4ZcpaoX/BZhnSenuIdAuozQcWmxZMqjNTKr5XCxAPqrY3qt
	7MsbbyLySyiPhavjdMjWRUdUzWIYEmJuTy1Jl7A8NtrOevtTcXgO+y9LvUQIwkmCZ+KEP1DG0nJ
	RK6eHMQeLCB0G7YTTKzz9ccHJf/KcQ1+F6jxEoOsnQ+d30HWTAThCtmK+55ucbSH5qjc32+Rrz3
	Xb5yEEKcSuoCg2EKtpJxLU=
X-Received: by 2002:a05:690e:c81:b0:67d:c37d:331e with SMTP id 956f58d0204a3-67f724cb681mr4753405d50.119.1796711011511;
        Mon, 07 Dec 2026 22:23:31 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1bbc4sm5789124d50.17.2026.12.07.22.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:30 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:27 -0800
Message-ID: <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] liveupdate: Check the ioctl number before reading the
 user size
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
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

luo_ioctl() and luo_session_ioctl() read the size from the first u32 of
the argument before they check that the command matches the op in its
table slot. So a command from another driver whose _IOC_NR() happens to
fall inside the table gets EFAULT when its argument is NULL or otherwise
unreadable, but according to liveupdate.h, this should be ENOTTY. For
example, with a NULL argument, TCGETS on /dev/liveupdate and _IO('T',
0x40) on a session fd both fail with EFAULT.

To fix this, let's look up the op and compare its ioctl_num before
calling get_user(), as fwctl_fops_ioctl() already does.

Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/luo_core.c    | 7 ++++---
 kernel/liveupdate/luo_session.c | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..0dc6c1c81c10 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -396,14 +396,15 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
 		return -ENOIOCTLCMD;
 
+	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
+	if (op->ioctl_num != cmd)
+		return -ENOIOCTLCMD;
+
 	ucmd.ubuffer = (void __user *)arg;
 	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
 	if (err)
 		return err;
 
-	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
-	if (op->ioctl_num != cmd)
-		return -ENOIOCTLCMD;
 	if (ucmd.user_size < op->min_size)
 		return -EINVAL;
 
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..42b70953ff92 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -416,14 +416,15 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
 	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
 		return -ENOIOCTLCMD;
 
+	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
+	if (op->ioctl_num != cmd)
+		return -ENOIOCTLCMD;
+
 	ucmd.ubuffer = (void __user *)arg;
 	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
 	if (ret)
 		return ret;
 
-	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
-	if (op->ioctl_num != cmd)
-		return -ENOIOCTLCMD;
 	if (!luo_ioctl_type_valid(session, op))
 		return -EINVAL;
 	if (ucmd.user_size < op->min_size)
-- 
2.56.1

