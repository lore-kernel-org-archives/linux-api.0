Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238868;
	b=U0p+Kruxp3MarRRdPZhktZcLu7RIOmW0PiFtqy4NAZ5/FYTno7WjN2UFjA1OeQdj6yD3
	 ezY8lG3RVgHxRULUyw0K5d0qVsHUhpG4bn5Hzt5Qm15BhmE1feIWzBMeLSONqEv80ReLa
	 ebjA40FAqOLpwtL2G8R38Rt1cBbhymxM2nInqq7N3m5dYCdtXXhDMUJMBWFsT0gmFLPBE
	 lJRYkT2d0kaRJZe8IMgXtFS5I1zEouraiTpKM77zCvRryh9vjZipLSIcbYCMlPAeraN+X
	 k3uKv2buTe9q5kbQxD0M2ov+w2+FdLeAdSKM8Zu8X46id3R+7NMC3SS1pFYYD85g8SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238868;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
	b=VmBMHzACTuOB7tj5gdjkSi9WB+kuUWxnX8nOVrFHPTiGxr73r7OQdy/Oeu4lq9PnWd3P
	 qiKZeLRGqjGCVSI2BSPZ5VOncnu/gdJYDcuFmiu+MQICH0TugTcdaqEvGhpzyGzoF9Zyk
	 kZqpyl2LL7XXl4nKYlyiG6M+U+eBPGyH9WIwcNJCkY0ONvzTfrwJbOZFB21v0V4Ua67cr
	 KNBCHuDSENaz7kLgznST47NihR6lhUJMeYZ23yJ5tRcThg0H/kgFAEe1jTKDrUHD/7vfm
	 +8mAw4ZfOLeHNEn4i7TyXDcHsuqnRt8UCZCKyXH4NhuO5xcr5aXlkn8mr/uGA4uEBAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="hB/G1UBE";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XysgLDoW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E350606A327
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 09:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E350606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hB/G1UBE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XysgLDoW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238866;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
	b=hB/G1UBEDX6oTelNJybokeR0pF64XP0euTKaJcywkUjNx8EGmWnP/mkUhnbr2pTZ9bPijq
	qyJZE5P4vr+ZiUv4gR+Kc6SQgrM7cY991vMl2Sj6E2FhCZq+KhoOQeRjwCrdcX2/Fw2ndU
	xWe4i6cuYjQjzKGWvf6tXm9zDI9IlBg=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-584-bsfx86tBOWmfNDlFbpCvsg-1; Mon, 14 Dec 2026 09:01:05 +0000
X-MC-Unique: bsfx86tBOWmfNDlFbpCvsg-1
X-Mimecast-MFC-AGG-ID: bsfx86tBOWmfNDlFbpCvsg_1797238864
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e93df2e267so718551b3a.0
        for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 01:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797238864; x=1797843664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
        b=XysgLDoWVzxbABnF3BQ2xxK6V0/0m6uKPDwTTjdbF3kt0V0TclKnB/mTUgSjWl+L6Q
         kCW3VcKD7UpZPclcIhHmQgrwt9GfSFX8VqdZLQ+8M8Z4VSqccmKYcqGpzpXEyd9X1e5S
         fFQDGOpwMbSb4OPEXJW0HLkqr8OyjJ0XlXKcGCvC3ut3jX0m8rueKOGedhR8Kq9Mqe/Y
         3u1+RQTeeu4erpQdLqSlc8seHX+ndTTG1BdFym82sjIF+cpRz0nC5NM2wv3yvNW9e0mY
         XS9DM4wLuU2OKQhPanA5bCyUpDHUp8tibcMqcGSL/Q2ouA4tf5HcVMTPUBMIyTsycChn
         7OOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238864; x=1797843664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
        b=ykULuMgcjSa45EwQdV/MxjHxFl6gr7t+cmethD2B9IyrqgCPzFMfEjPFe4jIMUL80C
         bocoA755b5pRjPBmU+tkec1bz5Ob3dDupDBP9YbafvGVoNU8zvqCn7sOpPDqNwLBKEVJ
         OQGLdtt/ku6zt3TAAwA0VmLDtIblDPVh0MmuM1H3nfjgy+m7b4jHnkXs/yuEFQVjc7MH
         nzlIsNPxGsX8l4fR6/B7OZ1bnn5q2kyNU15KwRmiILABt7kyR7eC2weZqrKPeZCSnipc
         4v6mdLkM87EqfU1VrwlWPc+8Xs/YNGnk9U6ymNNP5e7jlLTRbVbM+VlXdADZx6YHYdJe
         1F0w==
X-Forwarded-Encrypted: i=1; AL+hErFRJSYwoC1ZycPyueROAxYDsxIhCRXg+IFujKgxxjY/skoxbJ1uScU3v+qcHmaErWX/KOeZoVuYuhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH08UvAA4bHJXIoJ2XYXIv88P70zIZu61b5rsAQ1Lgz/wctoI1L
	xCZ8SithBXx+R6Yf9vqkO2ZdhUkXsR0RoqjPEpcpF/VVxas/q4UkNu0mUbNKHPg89SevjolB+Ry
	GprX5ThrIRc9++dp37EF+Pt36ya9DYTjkwf96RrwuEacUKwkcJ26za7lto72YB6NxlKrBVg==
X-Gm-Gg: AZFdTZcw+2DVlykcNjTknwmlIQbOwpbOZECjPOemig35+HRKs4gwA1nW4nxFQuRx4mr
	4PlkIRF1J2sUrgduPYlXYV54axRsCsDjcNpxEzAMlAy4l8OOpG9oPJq5GkOabXxXwI6+85b+NX7
	PFSY1ZGxApwNBC5t7pauTwjZxfQ/NpB8TRR0B0kNS+1d44RlRHmQmvjx2uS31y7cB7cCnmp22SF
	Fff2SypjsmbMuc/pt/4q+lEyuiDoowOk8ZhmrnbwZTpy+fBFeB/F1TPzom76vb1NZDfG6oIP/0N
	vpOfMu88gViO5pfvF7B6HPd7YMfiC6l1Zlmvd0OAHIX/wuwGP55bO+xFZ1ccuBr5mWNjugD+ywP
	RRp+O1DSMyMdADdVLOD3ps7y03p9LS1QghGEp1wqjY8OoyMF+u0Je8huFGKPQAz6L4dcp
X-Received: by 2002:a05:6a00:194b:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e983e3919bmr4818380b3a.33.1797238863718;
        Mon, 14 Dec 2026 01:01:03 -0800 (PST)
X-Received: by 2002:a05:6a00:194b:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e983e3919bmr4818343b3a.33.1797238863260;
        Mon, 14 Dec 2026 01:01:03 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d937bbsm3090430b3a.30.2026.12.14.01.00.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:01:02 -0800 (PST)
Message-ID: <22329986-0c34-4a90-889b-850e5227fbc9@redhat.com>
Date: Mon, 14 Dec 2026 14:30:57 +0530
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for foreign ioctls
 with a NULL argument
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <tatashin@kernel.org>, linux-kselftest@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-team@meta.com
References: <cover.1796710977.git.chris@chrisdown.name>
 <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08/12/26 11:53 am, Chris Down wrote:
> Check that another driver's command whose number falls inside the ioctl
> table of /dev/liveupdate or of a session fd fails with ENOTTY when its
> argument is NULL, and that a known command with a NULL argument still
> fails with EFAULT.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
> index 3e5a29b070f5..f3d4589d3915 100644
> --- a/tools/testing/selftests/liveupdate/liveupdate.c
> +++ b/tools/testing/selftests/liveupdate/liveupdate.c
> @@ -534,12 +534,18 @@ TEST_F(liveupdate_device, preserve_many_files)
>  #define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
>  #define LUO_NR_MAX			_IOC_NRMASK
>  
> +/* Hmm, it's another driver's command, but with a familiar number! */
> +#define LUO_FOREIGN_CMD(nr)		_IO('T', (nr))
> +
>  /*
>   * Test Case: Unknown IOCTL Numbers
>   *
>   * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
>   * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
> - * known command with a bad argument.
> + * known command with a bad argument. Also verifies that a command whose
> + * number is in the table, but whose type is not LUO's, fails with ENOTTY
> + * even when its argument cannot be read, while a known command with the
> + * same argument still fails with EFAULT.
>   */
>  TEST_F(liveupdate_device, unknown_ioctl_number)
>  {
> @@ -567,6 +573,15 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
>  			buf), 0);
>  	EXPECT_EQ(errno, ENOTTY);
>  
> +	EXPECT_LT(ioctl(self->fd1,
> +			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_CREATE_SESSION), NULL), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd,
> +			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_SESSION_PRESERVE_FD), NULL), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd, LIVEUPDATE_SESSION_GET_NAME, NULL), 0);
> +	EXPECT_EQ(errno, EFAULT);
> +
>  	ASSERT_EQ(close(session_fd), 0);
>  }
>  

-- 
Regards,
Mukesh Pilaniya

