Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194431;
	b=AZx//j/Iol53PYwkVpUJIM5cd02NazEXrCV5BhnF29jAhbdey4U8OvEPZPrDB4hZHkfP
	 VukzXFSaEvEe9t1vRTbpTT9zbZzliCa0eigozxglb9T8l6T8v4JJ8wcGDl2Ca3/nTIPio
	 ItpEetdWGjlK7Ulgh7SW4c5T8JxtGyinA1Hlv676mftXgA9RjGaou/FTdpaoNVAYwP8xi
	 KYDzAnfADAKol57edZ58jVqercbgCOD4GyxWV24zm2KyXhiPsEbq04q/PSN36oyiQjHNh
	 1Pudw534hGubjwArzh3P6AMv12RJTiEuuoasnMGQvpfdcDOBfhVLHxJvN52JWwvVdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
	b=Bv++nFnsKK/0Vm/DWa7rbnNZif5kYDoFlRS6YImUfUJWxT7YEv3IC5ICaDsLe/sGqcp+
	 Tv/YKsi/uzOh9g5av1OSb4ZDNaPzFmZ33Fvisf0KYAMBwV9xAwJOSOG2hjy1tm5webCe1
	 TsR6tkBf7WsiIc0UvneyNWLzofr7u/flxut6Fs8hTX27wJbASjTQnxJ+WpgFojQr+7s3o
	 hmTErR/VL2oEIxyuSCOIQA4LMoKbkzAr4gsZ1cMUpZGzG8qIFA4EvZom+OCu9F1ROEA1k
	 lFlI04k6S40pYeu8G8/zpyAm1tj3YRr3dlTnmhtTE8MxfkcAn/YLpHe23FZNQ3goRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qbokJr+w;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769B0606A690
	for <linux-api@vger.kernel.org>; Wed,  2 Dec 2026 06:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 769B0606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qbokJr+w
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b0dba37a7fso108255877b3.0
        for <linux-api@vger.kernel.org>; Tue, 01 Dec 2026 22:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194429; x=1796799229; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
        b=qbokJr+w2Rs5CxcJbWuSLlpMDi/dt68fdjL/3qKYWq+MAdOGsJvJg/cvrbQxy40AJy
         ijT5+Cz+XijgPXB9/ZjViS+ZuR11H082DmnM28KSuM95cVlkv/sDCdic+xu8qTJU+kUO
         mZllIcsOm1SfNwdcpcJ6cNu6/M5bq+zqCiv1M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194429; x=1796799229;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
        b=tH4oUM8XMsfuZ1LTDyW6zfzv7YjAbrsnp3q1CZQIAPGoEYal8oEgUaLFOyg4AgwBo+
         t6shX8rn3gUazQCAdMGEUCCdjHhuylJnlSCSUZiDWB5pBPKVSxC2uCHhJ5fucU5xCqes
         4RgujWebq7VOdOpNn3sY9Oh2322e3nj6cZKM5JjGYwTIN/DXj4/VmqID6VycjmS1+AxT
         MhCfXPGfCQ6JsO/OGMezCPTqt3iy+uzlC4Ks+1IEdRh8TCpWKzK3lGHxMAHHJBpnjCBX
         RbCL97xvMSEIcUf12jjy0lCnqPNhDp+TY6PgCsc8v3S+7k9IQuENdnoKkg3hY4AWm98d
         AGRw==
X-Forwarded-Encrypted: i=1; AL+hErGbgH5A9LSLutDahFXDThXRFGKkwfH1aB/i93/Sz8snXIIJNni73jpSEuiMD853mI3Iq/1JnI1qGCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z80TX1bqxPFuRklOlzECkgIENyIwHFOXcrYL/enE3DZVpMTq8FG
	nbkBnjvDkDM6w+JR8KZc6dqhaOpy4VRtORukKsxQvBfjmkLSYyJsilMKUaJH9736E/g=
X-Gm-Gg: AZFdTZfti6WlyHBxXSmpUGnV9fZPQeYcoUE5Tp6G9/7kfS806rHZxWPV2yQRp03EC1z
	FdMrjW9PjtF4jN+td4SzqcEVr2/txUBP+0RZIanZPiLxJcXlmS2kJRT663MPKHtvEcmriBfanAt
	5hjOINiWIg4Iv5GBq0Wl9d82+5jiSpfMi8OuqXCLjkSD9tzFC0gc9cPi99qnnk4Qo4OCe02cgsD
	M9ZIQI1O0eARs/kND8y4UnKkRFT4Yjz+jeeTdrUz3TTjVzjjCFd2u3wZIMFYzslE3QLJDrJyPUh
	2WSNYj9HvFfYTqeh7519yK9IDF+4gptE7i2WptR3KOJAXtxGWDVxKVFe0RMRP9pelNhalGKRsd/
	hECt3ssG0mFBTtK1dg9zSNgpTdCR/f5JJBoAejh5ruUx+JhaPi8xZBqNnE+wpR+lTYo12vn1nch
	nFx0Vu+upQgownZSKBUsENz1gvk6WWlZ+L0mH9zVxM9liCHIGj0dTMG3+JSiErtjU/rDglmIu/X
	sUrQiSif5sTh7naCJ1dBZl3xNkhsdCyLeGYd20Eiw6xwBp+/ykqQ3tjGks3S0JM/eADpl/7PCWX
	ERILTzd8jz1taV7KQaiktStkE/XAcetqoCzX/L70tLF3WFqn6+XNy2RBaRnzieaCopwbTqjd0za
	0Vrb2bROz3KiBq+zIiWZ488/cdEiWaoJtK7m55g+VEIJKy5IOAp+SGseWO5XUKdpMsDveBewB1G
	DnIuw+ngckNF8fy2jc0qKkjFHKsw58EQYP5QGEmoYSsMVP/hiuAYocFZX9UNRNLMwKZf+UENcsG
	eymmI2cJiipLU/MBtG7e5A=
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr17396897d50.125.1796194429497;
        Tue, 01 Dec 2026 22:53:49 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm17683780d50.10.2026.12.01.22.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:48 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:46 -0800
Message-ID: <77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
In-Reply-To: <cover.1796194107.git.chris@chrisdown.name>
References: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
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

Check that command numbers outside the ioctl tables of /dev/liveupdate
and of a session fd fail with ENOTTY, not EINVAL.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..8df62fda4710 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -530,4 +530,39 @@ TEST_F(liveupdate_device, preserve_many_files)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+/*
+ * Test Case: Unknown IOCTL Numbers
+ *
+ * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
+ * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
+ * known command with a bad argument.
+ */
+TEST_F(liveupdate_device, unknown_ioctl_number)
+{
+	char buf[64] = {};
+	int session_fd;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "unknown-ioctl-test");
+	ASSERT_GE(session_fd, 0);
+
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	ASSERT_EQ(close(session_fd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

