Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595720;
	b=b4UBb1qwherQ8gww9w5VLcbAifaqYBAGglRGgqI84Sz9Abrtn6fCuldCWMJoALUUmqkW
	 P7IC5FfgwZtpQpVIMd7D/UqcxNxYTwJe8FCfDkEjtCtobdZoAeZIUn+CJgS8dE7SRAQLT
	 a/ZjNm3+j6GVkCZvP7Vn2DxPS///LPn0HFUJD+oKwf3CH+bdjAVYFfIj2jfNDBS6c7UKe
	 dpmu1uj9wH2g4K9G/sWwH/mUH3TvJNfKQFDXYkONadPX+QseTzYXz18dFI1jeHT3cdPUN
	 te0EZidmvzJn8a0a3uMDP7YSZ0VzZJcxlvmm61lqKbJlBFvgOK1oHRhXLuIgSA6FVpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zi3SImSPrApNJjUph+iIQpph3ButR8KyYRjtd7Bp1PE=;
	b=didi/m+R0f9wCTWMcpgP53NES3UxhnfzlikHNkiipNb6hNhYA3LM8eRBOTDGEugbuLtY
	 pE/Y0y5bptr3zaKm+tOKZmK+KI83N/jtBY69kxu6x6+x1Y/2+1jo1LVh0rcJnecZb4bUn
	 FTsEGghnYJuqD2RLXsV57jO00nRjcEzIBpHPrPeqHCzaxIcfsrenlGyiAAhZaD7NI1cPN
	 /D3Pwumg4hIj2g7Lnoryn4yYWrOJytJFQAosUJ8doluEk0KQw7VqVjs+Nzol0zB2DHuvD
	 Tfl8kKxw0BULF0qix4Do02aSwYHAeFpwhf4dhaTos0UFgAxnnjV51dSmCm0PIbx66AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=p2ETvxzV;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F7E606A32D
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 12:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=p2ETvxzV
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso3193750eec.0
        for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 04:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797595718; x=1798200518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zi3SImSPrApNJjUph+iIQpph3ButR8KyYRjtd7Bp1PE=;
        b=p2ETvxzV+UO4eCHlAD3KSgex6dVMxTloOTxOcryT2l8w7VNvUL9tHYqt1Y78yTMGli
         moXsgYPpIrcsydmfcqjGZA5n2pE2F3Wdyf6bd2mD+K1Kqlepsyo4DuinI+7Kb9yMhjXw
         Q2ezkVCFiaxUeOvIbsAh8B8xN8rXzsPBKCWcbPCBP3pm3KDIu6OBwJ35BWNs6FXSipNC
         Xb1aeUCGQLCj78HPgX6Z9cTlp5xkuyGFKhGjZC/6kaIFa8BnMRHUyM235c/yDJg4/hIQ
         t2wUm8V5fGYxkMC9pLJXSTbQzDjubTxIioGg21EZE33yw+6gwSfDDKbvNjGhdE0afeKa
         KyQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595718; x=1798200518;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zi3SImSPrApNJjUph+iIQpph3ButR8KyYRjtd7Bp1PE=;
        b=Q+mhlLleiO0kiuBeVpHpN2jdl7ziC0MKHUV913hxkztjEyRiXlBCKEyIhBrBR0lkzq
         NEa0s7rCwWQxn0S+R5LKHobXGdfUmz8nh/IlZYq8EMmoFIJvwotwPcADXLK0CYX8Q4+b
         NMF9Q3WMJehXU3+kbgU89rdeE+30LK6Edh1UdOCzl5Vva+lP4Btxw1sPU9Mno43aFZar
         9N/uIIgC5OWfOTlWlumMYWK1E0Xv6gasYSAC1gc3BkbgECbwyT/Iyl/W5m8QnZVHvrNY
         +LcXpD/YZJLhpUJwC6uPk3MvNRyGdZjtUa4CJrY5WoIelBdl+nCJZ+Yh8IMxlM/TcUSL
         LnRA==
X-Forwarded-Encrypted: i=1; AL+hErFcTz+APmtRou9OcEgLuXtEOoYtLlzwdHG99driY61+w5cZV5JlekBtjMvclQfa4NRIPyjLWYR3Sb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNXTCYtRwfj+1cbRN2yIdMnCbCPJVAwK4Kv6RyHZcoFuUDQD8Q
	KXtB1A+EOVDYNJlrI/ax+Mm1gjleG5lMdnrZiE4iXYwZ6jCf83agIMwCtwy8kjIYKBw=
X-Gm-Gg: AZFdTZdvil+xjsnOIfdBh8Mgw9ObxeyncVDh4KqgXThjJgD+XVDCnIaz4qI7mUKYqSN
	PmsoYyDJrlAGHY62vnnBzrv2957ncSJ4KO2Bj8F4maJXYio3z4CVuYfRKeDl6PqMWY88Ua+WMmy
	soF/WIIyc9pXn6Wp+Xqg5r7Xi9iv8ISConFapMDHsdJW/hJ8/YvfL3CJ9ACtOLuGfE1ZnzeG9ev
	wB8e1JoVugK04iBl6Oc2jgH2mHJI+Xta2uaIS6SI1esGi8Cu0nh8vm4YtE9Gx09IEf8f47TS6L7
	xj3CmNOIHN1pQ5zeRhU6w/jTCiCcoiJacDG/ZTlqo9PCMb1jKpU9M5nh/iaYSpxMybxyH37ahHA
	crfFjY7rRwUqKpZc3YUjmgeiCTzWDAYNKM3ejJBTEl1Jf8paL/Evhwz4xuZZdFufrqigAWtsrFW
	URSGatYNLIOHCWiQfD8ZFddwODihkMEKqtSmj+v9UFGRr9wPi9OJZDhEDLIVDzk9xojgPyDgKv2
	jvc5U+gp08aLikGfmI3M+L5VR3O+yNOUMcbup4vmYIKFxg92Qzsm+2NRDZBFVGLaIJmPmbsOrn8
	QbJMyabYPwSMe7Uk6t/eD+oVQhzL3aQ4w0k1tv20txWQ+k9XVxEDfz5wAHBOWpM7QsgDaTAWv+n
	GGY8XoPCF0fNfx0r8CAAeFnXOLrpsWSYzs/DuqMcQ6jCC6i1onJLMtEw4/e1Y5XJXoWleGHIiQj
	WGox7aPCbi+1ZtDGw=
X-Received: by 2002:a05:7300:7306:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a84d4024fmr2683614eec.10.1797595718347;
        Fri, 18 Dec 2026 04:08:38 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm11598405c88.15.2026.12.18.04.08.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:08:37 -0800 (PST)
Message-ID: <2f8f99ee-18d8-45d1-8dc7-bdc65e31f779@kernel.dk>
Date: Fri, 18 Dec 2026 05:08:37 -0700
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
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Christian Brauner <brauner@kernel.org>
Cc: Mateusz Guzik <mjguzik@gmail.com>,
 Bradley Morgan <bradley.morgan@linux.dev>, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
 <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk>
 <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
 <20261218-zunahm-golfclub-plauschen-a44f939a5e30@brauner>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-zunahm-golfclub-plauschen-a44f939a5e30@brauner>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 4:15 AM, Christian Brauner wrote:
>> This series has two parts. The first part removes tasklist_lock from
>> the wait path. The second part lets io_uring reap many children at a
>> time.
> 
> The whole prep-work around ptrace, exec, signal, exit, and pid should
> please go out separately. I'd take that for v7.6 only.

Certainly, it's really 3 separate patchsets in there, just stashed
in a single branch for testing purposes.

-- 
Jens Axboe

