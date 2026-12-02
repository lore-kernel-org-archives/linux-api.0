Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194426;
	b=M/OjcVqRT48IcIrMQHV4So30wJdF7lhB8V4hUXZohyDznvKZuBAm8MpJRtyfL12KsWbL
	 gPSi1cjiJuku0O3myZiQmQTw+NFeDsUdWkmKd0ng7F+jAyJ19Fz2xFrBY7ITLBqE0cw/l
	 lM1Vf4NxFhNv6M13uFmCsrLrob88FZpHYMEartV4j6qNPt7Au31AsZtyf+1dKJIJgIzzW
	 sBZDN/afcb+sFPi9myz519wBLuyi5at+JyGsQNZgOj81nVXSguVT4yib20iqlLjM2UTaX
	 vM4zwZzzbFJQxjfges5Ud0d9ZJxnWX9mvKFJTBFiDAeFwTPFO0LGzI84kaA6g4Dy6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
	b=R+nL/oF0di4d5m0CCNZbSMoRKWpsfQPgC89iQF1vKSf2GJuTjV0uVOVYmVRRFguYy4Jf
	 wpfiNMxOgtaWEZXtBLHmfulQotQoc6x5E7zR+ALHmNeEqG9sJvr06VhwWsgiSPmkOYJ6D
	 azSIds1PF+S6HncV1J2ez3t5/2vLA3vWQU9r7rttQWuZr/B6IbUHbBsnNe2nOTy+OpJYq
	 X7luKT1w181C+OQOWe544xZmEWeBmtKEYmiKUJoI+BveNpqmpg9+izK9/9EJSMPPVoDcy
	 PHrTDQTGxBtAQ+YT14IVH07BL50bYXi2lpg9Y4EpSajMSlMMca4H0N+CjfrTQnAklDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Fn5xEW2X;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA15606A331
	for <linux-api@vger.kernel.org>; Wed,  2 Dec 2026 06:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA15606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Fn5xEW2X
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d26094beso108933197b3.1
        for <linux-api@vger.kernel.org>; Tue, 01 Dec 2026 22:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194425; x=1796799225; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
        b=Fn5xEW2XQ18SX+6azb6zjeA3O/Bq1/TGF3kkfnAIXNcxXYYKpALpFmBcGZrCEcEVPK
         kxH0vkTPwZI4LoXVWA/iGwIP1alPKi4YUkQMnT3tHi+R17qmjmkrrOyAo6KRT4uAnD41
         b0T0BmDkQbM4ts+DOqFDQoAeBgTiuM0XmHpYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194425; x=1796799225;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
        b=hkyRf+beCnLYbQv/rNdipq0dzcDTMhebi7Qd8IPikIkD2R/ASF8bB0JErgZ42W+3lx
         3DfE6kwsm1vUniUzaOIUz5FEoOS8v+ik5/zZi/AudJV+OwVa+d5+T363lAB8mDSIcqDS
         sUwAURg0NHd/Nb1ALXiK/kJRW2/g2yg28AllYzJgpU1ojFX5/mbIsrEe9J3SONnVDru1
         QpLW/DbB3j3YpAN4+RQXGYGOpsQEsGKOp98vwXNQ3+tbo1mcj6cMHCPm2N96EMC1xnqP
         D0S15m5Qhzce1vXON+3JrEqBic8o71mYJcSRy9ecO3MlydPKifFqUkoboISNirTv9X4m
         q6WA==
X-Forwarded-Encrypted: i=1; AL+hErElEyZeRPVAIwplba4LznV6ZlGaCh1uAh3dAFQuxhYukSEY3Ir7LA3iT4tTw9ligKyckvCg7iJcKr8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8i/WkbGjGLPFRIG+1VSAZ44Kpaz4mfh5BJJBcVDELMyixNiwz2
	s+3zB7V+WWMnedg8i6qzh/jrX00aXjkgiGMyvJqXbsEUvrfCG6euS1WW4OHqjEP/H5U=
X-Gm-Gg: AZFdTZciUv4K+DqYSrZNNvAXDu/vDVjCRDfoO0APyHWG2W5CS8VlHa4YasCjb/SMdi2
	TERqT9vxEoerrjeNCviuCjsb20ZRv1hcXzYthCU8KY3qD4zLfjWlDH4vJkWhBgPA2eMQxXdm9SK
	w43mcJriPqQ4FXp5thOwPlLCBLdS/rE8/b8Jw5Ws0V28ROUpG633/SGkSpCRa7R2Kr7ZrSc0z6O
	gEKJAkcI5tHQmA25UOD/tN+crlctXCBaqg4x4n6uz6hS7srcZt5XZWtOT22xCswaD1wVr9uagZ1
	i4xTZVzH1XJa9XoWMlDF3igkaKL3YEBUiw77eEv8N4DoPiHXpQdaqOjxm4srtGUw7sQZpv7XBPf
	Kxw+NEnNX4FvR7lcnE/HhBDUHCs7/LNDz8SxtpXHWM5ifvjVK6F4RMxofgMuOx6fWIs/AuHinyr
	33FjMzPsLCPEK9OEeeI+DSdDlNFYG594USXntNyD/58v7YXcQepxF+zOR+1ZJLWUvPLS5mNblCF
	i2xXgcrKrYOtIP9JgGGUmPWTkrX2rCQj6CDn+QlVvXWxrUnzpErEUWGo9a8L9hgX9+P7M054L3B
	2yaY+X/h537WxatJJG0WBLwda0umWjf+0vLTc6U3vOk+Ai5+Lrwx84UK8NVwJ65dsGeIi+rPY1T
	rtF6JDVkK89ji1I1ISPZ3prMtuDeIB2VU/WatrW3JI9SAGDgcthWmFSyb8K6pINrx0vNKHjfBhE
	HHyBrj4SwFMopUz+VYVaKydHxy+YLquYliCS3qPeNmSAOZvCrdcNwtHRv+l9+IFgHHUevrCEsuQ
	83GvXxwgltYYUHQ75q0G2OJFK67a+a3PzEjfwv35Wbz
X-Received: by 2002:a05:690c:6182:b0:8a0:76e8:c738 with SMTP id 00721157ae682-8b5201f370cmr174075037b3.0.1796194424885;
        Tue, 01 Dec 2026 22:53:44 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d160sm155862887b3.10.2026.12.01.22.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:44 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:41 -0800
Message-ID: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org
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

luo_ioctl() and luo_session_ioctl() return -EINVAL for a command number
outside their ops table, but ENOTTY for an in-table number whose full
command does not match. That contradicts the errno contract in
include/uapi/linux/liveupdate.h, and it means a program cannot tell an
ioctl the kernel does not have from a known ioctl with a bad argument.
It also makes isatty() on a LUO fd fail with EINVAL instead of ENOTTY.

Patch 1 returns -ENOIOCTLCMD for out-of-range numbers too. Patch 2 adds
a selftest for it.

Chris Down (2):
  liveupdate: Return -ENOTTY for unknown ioctl numbers
  selftests/liveupdate: Test ENOTTY for unknown ioctl numbers

 kernel/liveupdate/luo_core.c                  |  2 +-
 kernel/liveupdate/luo_session.c               |  2 +-
 .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
 3 files changed, 37 insertions(+), 2 deletions(-)


base-commit: ec459d99ed222228b3d601818fd1e24822a450d6
-- 
2.56.1

