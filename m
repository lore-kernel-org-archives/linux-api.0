Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711016;
	b=fL2v6oGnu9Sl/Z/7goP9quWBLE9TU20HLKOP7rQQekrhfzU3cmHIClBEd1rXDWJ7Xsoy
	 t+SAS+aCZB3ijp1T2SPMoFMVsH/yRNBpCQ0QI1Tmn2RIJhh+1S0n7IziqtlZU2zJ+TUfh
	 xUid6YiVYPeI7TH4fYQ0CEQBbVrJ/JJ7B6aJdveKF2+p17SJNHyoPTdidsCXRYpYIwXXO
	 gWqF62BflGsoOBZNTXRzGuFCLjwo7jCkp4jIaofTgljqUcW9nLaOdIIcNS8Pepa1EbUky
	 BBD1/3a35Yuuk03TnONCuIz7DU9CPVS9zRKX8EITRuknYoxVGbDmdP8M3WiPi5OkN7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
	b=rdmYigd1Ud+QD6R4uvxKiEeWpWxkXO7Q5ziyyfHK0nvto+Oo9YcIMDXaWDLYmHxIuqlz
	 WckOYR5NzQHr1/kBBJm6/W6kucpBnEByLYbvxMer5mjTRapD4/NYqMuc4bDiNMw9baOfZ
	 moAogTB9QFo3Emne/1RIIK1lzJesH2DG8zeN+vxv86H46koMQZZuWRfEVtPsxEopPAJKv
	 Hn5l1xu5Dr3O8p/VjfYAyN1soKCmR4Wm8UzqLu7c7daAjcljLJpjpSQEBLvL9j5ajtl0U
	 g6p8TmfuwBb1bVXq/oBIfwTufx6LS6/9ABbrGcIjoZEg9I6HnXO92vH3lgU4JGu0LYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KzLhLd5A;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8C3606A333
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 06:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8C3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KzLhLd5A
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67be1e468a8so2628645d50.0
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 22:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711015; x=1797315815; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
        b=KzLhLd5AsSv1JJ9e29CH9arVti3dvq48NfMLl9vBr3aG6gNf44f5oyERGxgN3eUQQC
         8YR1MuYFHHsZOlozY7Yp+mMFyDfYRFjxhKtOTHZygSsqfBa0XOOfOfwvomLJpwQb+kWR
         tv8Gm3O6FYdp2EsnPxo1rXjRxs7ZJMIjs/+3A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711015; x=1797315815;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
        b=Y6k/C8etY2KuABmvvprvS6HcuFjLnnn1xO5X7QndKcGkc+FuOh1vlhZoFTEQAt6QEQ
         0Mf7A9hNkLsYEIOQD9ULHsP7KNLY1O6YBXrSbAs9l5OyQxkJJ1sJGEXtl4abhGtHHtoU
         CnCpzBGQM35bhlZvzend11vw4RO5HWG9qixQGETTc/+Ietfhba0j2NCQl7jG9oo6H8uF
         muWJoG/IcG2MUJPpZwz+t9JtHPd+wa53YehMMavPzeXWwPg6O4IfPi6BvntkEw0fVaqR
         OR2R0VhmqJRDBB0oc8yZjsBdr4nWBJQOEscBjSpGxa2frdcVDLJcBU2Mq3TBPg4E6XrC
         cAIw==
X-Forwarded-Encrypted: i=1; AL+hErEdeiFbOHiJB2lBNysOCoMphWaZK25eE9ZFzDInyBdF1B4u9LIdZzwqmBwsyYcecbl/3y4ly000tIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwxyzZ6a8NtzwhfzQ7ASxH9YRH2X571a/Uxpf7jMVLg8jRCGi4
	i/ccPZyN9OI793lssff3/1cDFFrwVBzvrNtIur/42KJICxUs3wCQBCjmskNlaCFmJDk=
X-Gm-Gg: AZFdTZfmbQ82nC9Bp1pJuWV1YLVCatbxfba+QThbgJrJKLTQZnI/kbwlKRmfwBtOxMU
	7U0MuAklrpJ6Em0rtxqwhN/LsiGxGiN76mJctb/WVmHPeA0dwFcvdDhK1xsz8/5UKgwVtSZxl60
	i8+2mninBxMu+4kUqcjnoacav5A1bPhAo+9eDww7zLLFSWIwlSzsYfqwKZOdBj2OofiVaU9Tcy8
	TE6FejNlkQXgAwBaJtfn+W4/6ri2oj4zas6MpUnzdDVhwVmV45psrd7XhyX0lh+LW9txjrkZCk4
	qYEv2M7UeOmyJyLL0fEwS1iBiEzc+6t0GjuB4RQwma09NO9jkduuz62Y/8sAuI2FYcB4qBugPW8
	jb2eedyYQmAxsKfJrd+sziQj5oJbgnxUBCGZrtdoqzrBWn3WD1lxxGPLXKa8QxBK2CLqi1I5WIY
	I747FxguwaPv9gkPUcdtJNVuYHeEHHG06xxYboy3AtIutMniKEinz4fE/+F3ujFY7D/NUGwSIzk
	dKunbkyGR0bRevxMZ3uw13iFLiot+31FS4f9CvgUxT6UbDi+5MDaxAwydsl6b1DO72asV9NW6z8
	TVg51TdRk+slXWMJ6JhPYpv3q20AJ9Qq/PRuOcfNoORVfQ9LNsi3G9T4lEKHLJFMkUOC+sJ7lDq
	aPfw6zz1kTnHcbJ9MUEYSe37vz9dP8t7z71D7x1CtBuZYwzTzFSxWEar9NMH0laTkuNqRKjR+NV
	z4KlIfjDimkw0PbIP84bX5iu+rvazq8itDElBGQv8wy/vHMsWn3g8+wgucLGSAsq+dkbwHC/pHk
	fUpV9nJsPFi8+cAxwGJdgkcQ2y+6bgyZ7qvVHar2k2F
X-Received: by 2002:a05:690e:4882:10b0:67b:fe86:5d5e with SMTP id 956f58d0204a3-67f72441eb1mr3917000d50.89.1796711014509;
        Mon, 07 Dec 2026 22:23:34 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1b54fsm5835604d50.15.2026.12.07.22.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:33 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:29 -0800
Message-ID: <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for foreign ioctls with
 a NULL argument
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

Check that another driver's command whose number falls inside the ioctl
table of /dev/liveupdate or of a session fd fails with ENOTTY when its
argument is NULL, and that a known command with a NULL argument still
fails with EFAULT.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 3e5a29b070f5..f3d4589d3915 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -534,12 +534,18 @@ TEST_F(liveupdate_device, preserve_many_files)
 #define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
 #define LUO_NR_MAX			_IOC_NRMASK
 
+/* Hmm, it's another driver's command, but with a familiar number! */
+#define LUO_FOREIGN_CMD(nr)		_IO('T', (nr))
+
 /*
  * Test Case: Unknown IOCTL Numbers
  *
  * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
  * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
- * known command with a bad argument.
+ * known command with a bad argument. Also verifies that a command whose
+ * number is in the table, but whose type is not LUO's, fails with ENOTTY
+ * even when its argument cannot be read, while a known command with the
+ * same argument still fails with EFAULT.
  */
 TEST_F(liveupdate_device, unknown_ioctl_number)
 {
@@ -567,6 +573,15 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
 			buf), 0);
 	EXPECT_EQ(errno, ENOTTY);
 
+	EXPECT_LT(ioctl(self->fd1,
+			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_CREATE_SESSION), NULL), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd,
+			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_SESSION_PRESERVE_FD), NULL), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, LIVEUPDATE_SESSION_GET_NAME, NULL), 0);
+	EXPECT_EQ(errno, EFAULT);
+
 	ASSERT_EQ(close(session_fd), 0);
 }
 
-- 
2.56.1

