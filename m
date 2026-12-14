Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238838;
	b=PU1h8/LvQpAb3bzRWPZCG3DC7Tz5TU01qtNMx9iIYXgt2vRsGNwH1gGJ8cvW885TjvT5
	 E4bMQGw/DP6/D5yXe6Cirv42573MNJXauOE8Th5AWEdUaK8PHgfVntgtRCJJnqeKNXi/0
	 JpU8X9xEwGJ7Jqbfz8qVqpuqYc7facgeXM7aLeTU3cDbbvRapnv4e44OJ7aGkMsrEPP+s
	 rZRE5d5X51PihLvWP3m2zAzsEMrPaGa0tLDxd5tJRA9zAnX54/RlDvqvd0tvxUtJaaGWz
	 WmivUMgzbJ01Zrof8yW2JF3glBG3idBedeXiZXe8gdkzUC72C8KRq51tyIhLJR8QIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238838;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
	b=jR8UPQVmxvCrW41SCImFTBCWiDk8sOXTTKYSDbMyoPxXQ+Iq6WFtf6SCD0q3nUhGTRr+
	 M3K3SBlEihBtC3tBS+5LefZxIihHua59tM/Sg69l1g7JP6KFJbyBs9QBbLEqTjB21oJbb
	 xLJo8BfhgQtiMMxrWruERjMncIIdlSOl6t3pO9wkMAzn1uhEokhht854tyAG/reu04iKl
	 iYiIl9jB+6hdTis8Vp3JEaP/DtUhnlXIjOwKaydFrhrP+C0jJawheWq27TvoftRuL25km
	 dvXOWGn9yJQjrZFwNxFQFrAfrnIfUqbJh+UP+GjuNB8h5usc6Afju8/L0mYDyvpqm4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EbTGcN1S;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HUcRvkYv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5220A606A329
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 09:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5220A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EbTGcN1S;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HUcRvkYv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238837;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
	b=EbTGcN1S+oWyNWJXL1nXwa5ezBhiO49vfvfBs6HHgQtRGk/N0iYub8dT6c+jn4ZHAdnBLD
	o+ndsIEL3hQtwvfURL19b3mOHQhPuNFkEW1A7F0sgjGIueYn9YTsH4FwfMulwW+JtD7lCx
	SWrsDIWzZ0/gna3KI6J2TEZ793wp8zo=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-491-mxKvRtL6ODKRLuRrYuM_Hw-1; Mon, 14 Dec 2026 09:00:34 +0000
X-MC-Unique: mxKvRtL6ODKRLuRrYuM_Hw-1
X-Mimecast-MFC-AGG-ID: mxKvRtL6ODKRLuRrYuM_Hw_1797238833
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so1644279a91.2
        for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 01:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797238833; x=1797843633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
        b=HUcRvkYvbYJEiivu96fsPX9iO+yI9TYHCTKUVUKwUBX4XLK5VChCPBHbuxLPOD5Fr2
         KOxfsTC9gMSgMrlOR4hW4kfdSBiGpBYEAP6N5OZYtM2xjWtLA/oukTiTo3SnVe0LsukM
         A366pl3VTFQhMMLwLwZQDc1LaHDwglGWOl2OYiOJt9slsQPaf8RwH13WPif3s6q8yBER
         xbuRfVbfm9IQ2rg/O1qqfrvLbcOsoB5nf4/JmMvc5SqJ5f2gWQ3/DvxL/Q1f1vE3Ns5v
         6Blsl/ejb24JTHVFrYnNbqW+JqobCv6gErDRJBOKyz8z9jGLDrxNyjxCmrNTZS5o7U3n
         q16w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238833; x=1797843633;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
        b=NNXG9D7Rq4IZUBcGyqSxEhxQ0HlZPADpul7RJaNYT1kI+BiUAaHNCdNvVO1a2k0T33
         acHIBB9AKeBRNdO2CLdXw5WIZ8Hf+MVCyZOSerl7ZqreqCeEvAZJj7YowvB17R8Vc3j6
         89WIvkh7B8B+RIyZLb7ETJW7xzqU/23JpVmVv/uEkjRfv1iziNeGN/ndqTH6UmMQN+ro
         3YNVUdPUxv/RUwbdhrpVhGDF6p0EZOi5ebRzbjcSDbAOobbPkJWgpu62hmBsU3A+T+YB
         d4KNlfFIpy+ZFmt3dKQF5M+WzBH8UJ3mgftfY6iGEf8SYxjf16wyWAIn/DxB2Rax2bqy
         hRww==
X-Forwarded-Encrypted: i=1; AL+hErF1tRLB62bmaHAjWGksmBJZ4kEN5Uv9iGyrZHtktdgkbr8uWt95K9HJHAMjP2Z4ePOHlRavymM9L2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbqscBPXbnRWBUgyNBiSDOs202mv/Hmbgnjp+Z0EOl6Mxmd7Rf
	Y5dx8Qx0YxtxvH0IZr7mN97+/zbLaih+Fe2qFVyKpNJfrwfUt9MN2wasZOHQpswyhbNO907avRm
	u/KBf1NfYzK48Vme/UaegvyRErGaLTEOCgg5ipB58Wo9IZU2i6ElCZ6vAAZFC7w==
X-Gm-Gg: AZFdTZdL99RA4oswilCPcnLT3PkqkpEqytDZXs37VtMCXYbecBVuxfQw48TbtB460VV
	8Wd5IQ1+lf/6zGG6DXXuN/aIuZEQz0mqiXyMKAJ5ZKNjjCwjSKXSsFGb3455Xm/AeyDOxrA7uhg
	g+wI8q2glgk5AmuLPjcUTXHDPVbwBIHmq9n37iohqjJqHzWxIseoy+t0ciPLDxbF6qL8G4+Va08
	AsXUD5AEUy2k7m+84lyrXz8gXZjWQy9Yy+PSNrTbQOwWH+jQpiPqVkjAuSgWJHF242FzROmyaoh
	0T2L8feZp27p8cVaFjnvA3JMKPtnVU/Ky63lreRmEel0/d98gwdNyUsgOpbBK9yAjmSb6r7dEwQ
	g2H7OtHmSbAnlY25wjfTawVyM3/hIrFtUVOZ9hW0R42CXHCUlcUFW/h5g97/IJ9LN9gky
X-Received: by 2002:a17:90b:3f0e:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b8e05c038emr4948273a91.17.1797238833018;
        Mon, 14 Dec 2026 01:00:33 -0800 (PST)
X-Received: by 2002:a17:90b:3f0e:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b8e05c038emr4948260a91.17.1797238832545;
        Mon, 14 Dec 2026 01:00:32 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm17128317a91.11.2026.12.14.01.00.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:00:31 -0800 (PST)
Message-ID: <bae7b87d-5fde-41a6-9958-da166f6110e5@redhat.com>
Date: Mon, 14 Dec 2026 14:30:26 +0530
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
Subject: Re: [PATCH 1/2] liveupdate: Check the ioctl number before reading the
 user size
Content-Language: en-US
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <tatashin@kernel.org>, linux-kselftest@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-team@meta.com
References: <cover.1796710977.git.chris@chrisdown.name>
 <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08/12/26 11:53 am, Chris Down wrote:
> luo_ioctl() and luo_session_ioctl() read the size from the first u32 of
> the argument before they check that the command matches the op in its
> table slot. So a command from another driver whose _IOC_NR() happens to
> fall inside the table gets EFAULT when its argument is NULL or otherwise
> unreadable, but according to liveupdate.h, this should be ENOTTY. For
> example, with a NULL argument, TCGETS on /dev/liveupdate and _IO('T',
> 0x40) on a session fd both fail with EFAULT.
> 
> To fix this, let's look up the op and compare its ioctl_num before
> calling get_user(), as fwctl_fops_ioctl() already does.
> 
> Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
> Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  kernel/liveupdate/luo_core.c    | 7 ++++---
>  kernel/liveupdate/luo_session.c | 7 ++++---
>  2 files changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 34422b81beaf..0dc6c1c81c10 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -396,14 +396,15 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
>  	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
>  		return -ENOIOCTLCMD;
>  
> +	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
> +	if (op->ioctl_num != cmd)
> +		return -ENOIOCTLCMD;
> +
>  	ucmd.ubuffer = (void __user *)arg;
>  	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
>  	if (err)
>  		return err;
>  
> -	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
> -	if (op->ioctl_num != cmd)
> -		return -ENOIOCTLCMD;
>  	if (ucmd.user_size < op->min_size)
>  		return -EINVAL;
>  
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index 6ea2d3d36f70..42b70953ff92 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -416,14 +416,15 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
>  	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
>  		return -ENOIOCTLCMD;
>  
> +	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
> +	if (op->ioctl_num != cmd)
> +		return -ENOIOCTLCMD;
> +
>  	ucmd.ubuffer = (void __user *)arg;
>  	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
>  	if (ret)
>  		return ret;
>  
> -	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
> -	if (op->ioctl_num != cmd)
> -		return -ENOIOCTLCMD;
>  	if (!luo_ioctl_type_valid(session, op))
>  		return -EINVAL;
>  	if (ucmd.user_size < op->min_size)

-- 
Regards,
Mukesh Pilaniya

