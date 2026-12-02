Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251487;
	b=Nfg8irPNLJg06fFElhw5DGYEGe5WsrabeXH3gvvYhqhTJiRi6x7cm6sOKmTdQrdvnHpz
	 83x45Ju/PWGnFeGE6fcnRB/vvm8fHkKsooA8lkqp5CfDgqIRLW7BWKqfAUxVmZ1EycDYJ
	 g55l/LWYVzw+ehQWuOb/cQ7hLXJm0K2Q77MCfqpmQn/rl0nPhaXrRUn0uLeA+JYnlDUeM
	 I+mBiPn+GBsR8o+vKpw7i46L/9ct+MpbAwJ+tOwpu0AZvyVSwYmxmp9UWY45ef3hxr6Q/
	 MtK+pgUxrFKVFz2q2leEA825rmDdgTeoODE+e9uM3az48tvNDn3lyQotYWoaHjs25pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
	b=ese5R0B74GX7rM5G6W19PSPhziYwl7rCgQKECxwaifCxEdsLigDesBD6DyNoYvpB5Pv+
	 W83kmJf03Lc5EfF84Pwv/rMrBmwbOCSzkERiaUR+dLkDqO/Cb7UqPBbr4l1RmxtTGL6/f
	 mBL38PcrVx9K2lXJDRnfswb9r2LWDm5EGziVwHKqfGFLDwqhqQzAJ2+4bcGlIfyZ9St4w
	 L9HKb3RkUTJRRfoKiveWpXC8ALo/ap5o8p6sgf33GEN0L14OEufePtqogyrsxD+5Y2Oj+
	 DOjtJYDM5J5vPBwjHLTHSlUQj4NLxmpsC79XjmwvNtaYzEZOzvCXbupky2xmW5dLLmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j5aA1nHn;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50848606A681
	for <linux-api@vger.kernel.org>; Wed,  2 Dec 2026 22:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50848606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j5aA1nHn
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67da62357acso4358321d50.0
        for <linux-api@vger.kernel.org>; Wed, 02 Dec 2026 14:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251485; x=1796856285; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
        b=j5aA1nHnhpzF9ka/ls8mKngoGkstVIL4YJqbVBF5y4zlshqHwN1Y/NEvyvM460fNNm
         Ql8XMJy+7NyNNHMbgCgyiky+j7VmJuc240MV2ObNhy0X7ufPs5coWZuTeiiOnBrYzor2
         M85bFOrirmI9++ps47eui8cCzNDRbHEQEl9Ns=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251485; x=1796856285;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
        b=0vXqkt5VIsN/0PSx6aPBspQ9D6ZBUIkBFreKlC7WK3/sQMtLoO6yL91cJs7BrJ+NND
         cyWbBYayjmN4I7RlqGXkgIkaOEhPoNOP3neTrqb+Ba3q6zwwBGXTRZd+pP34G0kTEWRp
         2vlPT29QvSyWmZbKsepCAAM+MKdlWYSLUENXZamu9Clsbnh5Ln+Z8c3LGMV4LP2gqNc1
         Twubh35QAiDXZ/KiJhs7yXepw+tnxCuLoJ1G4F3A1AWYI4NgwaPeOrXQtJ2+p62sgogd
         JknDxvQuN87q6xPTP3+gzxGMo+8RTilCmI2J2RstAtGaOWIDJO0sUqtWBxY2IZaenrd5
         mr1w==
X-Forwarded-Encrypted: i=1; AL+hErELu/gxBvMgfssw/ZsH9KCawzM//ThiuVg/g1dgFJ5ky66g1y5IANp8kmW3H75yxhuCPi81DmEtui4=@vger.kernel.org
X-Gm-Message-State: APuU4Z96Cw/9i27v2+aPqoB/IamGZqnxmGDMsCFr7mTzTUNRcovwKVvW
	sGVa1+psyrIz/TLiQkAfdOIS3Su7uuosWFse9ZY6HTgXYIaQxwZ4LM0CBdlAlYRLWEk=
X-Gm-Gg: AZFdTZd9w3OUGo6M+adyL6aGnMM/B9JWaodD99WaRwnzNCXcgXoxnUN42Xko4Ohr6p3
	Go720+fanJEdiTY2/4CqJJy7dGc0mN4DfA70ailkmBsy+8jjiR90YTIOWaZzPDEpkoYb9zLrM1s
	eJecy6H86897Yf0vwJXOS0xejgPx/5RiawVYdxbO1OeuVuyl78Z6VvWw10zMbVE65yP9TVW/tr8
	Jn4b5WCiSRf2zXZNAlFBXiCCyaerl+sCm1oxogP1gZ+uh0NsXJuRQLrNqpi8ZrrKKSI+80EcNaB
	BV+DI0KXlxMCYFGb9vBOFLv7AzJ0wXYRDcBrpURb0IlneJ0alCT/W46hFx2XN9+5nNzPN5xwzm6
	TefeLV4hXZbCvgW5nOPzsVsYiJnBDZCLDxsrUuzODOgoV5tiJ6jCGjuADgcNXhfNyp6q9TS4VlV
	vLWvzkRVlJ9wg3Y8WtohyQFO5pVFvJHL0AjbHWhY74uRKFgpVnjWu7ruuxt5423nI33KNGaAgTo
	gwHP5QcNuROa4urceoABq8X11Jhedhym3n4V+YPynStyrpwtisQsS5EfI4FwOYS1OI+ukcfn9Xo
	dg1JyJ5mMoMcR3BZVs3XHICMFWmDBNofSGszY6M6ojXs8eVqrRIpyEwUGEH2u4Rfw4AC0s6s9h+
	91pvxGf9uoCSW9CIMz9U3QvrMsHXWeIJLqxMIiXtd7H2GaUZapIwtnv5BF9UlW0t7fUYGGgWmAV
	XxCdVAGkLJ4t11umJvs7HsOaPFhoYNdQobPY/lWTX2qY+eyhTxI9wpvOVqMyM5Sb6DurkUhEb3W
	y+jIITe0rIjjRpCNqqPWRccDHqZXpbBS6Fb4oLcetzx
X-Received: by 2002:a05:690e:4881:20b0:67d:c1e5:90a0 with SMTP id 956f58d0204a3-67df42c30cdmr13540399d50.11.1796251485458;
        Wed, 02 Dec 2026 14:44:45 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm18678643d50.5.2026.12.02.14.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:44 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:42 -0800
Message-ID: <af0418a555337f9f016f8bf5d4853ad2e132396e.1796251200.git.chris@chrisdown.name>
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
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

Check that command numbers outside the ioctl tables of /dev/liveupdate
and of a session fd fail with ENOTTY, not EINVAL.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../testing/selftests/liveupdate/liveupdate.c | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..e6ed7a4142ff 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -530,4 +530,43 @@ TEST_F(liveupdate_device, preserve_many_files)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+#define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
+#define LUO_NR_MAX			_IOC_NRMASK
+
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
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, LUO_NR_MAX),
+			buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE,
+					LUO_NR_BELOW_SESSION_BASE), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, LUO_NR_MAX),
+			buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	ASSERT_EQ(close(session_fd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

