Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667686;
	b=ONunqrKKWp1rbCHduFO/NJOKC7oXWyY4oyWbYMAkGERI4j914asXvDdCcyyBL8W8NCf+
	 Pl3UuPtGtX7KcvHSgnhqDIAOaIGWLJqsKyLP02HMo6024mZvosJAfcMZY/RBNoMVeE4h7
	 0jTX7Nke71fALJgEavczJJt5n7JQ3cbMymUFwcdvrmkz+34el5jITiH1t4XSDfuSqmwaZ
	 b8hac10fZnHnHNV9Nc2E3LTF3VnQWGWPngbYCkk53GCjsoiHcQFepOj2i3yS+3tt2QxVI
	 NYyAx+K4eCdXTMkhKP/tGOLVlKtRIbXGjfHNKlrZozUpHPYIUEZ2tueoapy1nudOWNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667686;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SIDkq7Vik3kIbTZrPtRxSot957lDRrKrs9dgVRAerz0=;
	b=IswHt2TtO9KlkCM2Ez/4ZSC1w4fEvvdBRI5TiLDcwx6SDPXggtQZoMnwcHIk+Y9LKPSw
	 a/TApZK8QK1qQufFVk8gSeKEtVSnt8pO117Yh1JdcHDAV+iC4YDpOpDjhyG7MiOZzks66
	 31UAY8zGvHaRrNSUGZGDhIUzeCkL2fAru9ZQAKyn6g9bbC1rEGS1vJXPAb4UjHOcqhMU6
	 XPAVLav8KF9zySRQAXkCsB86+f5cDfgIjq0eF52T5nNLrOhyOu617u/xn+c4r4uAWVRDM
	 kJZdaCQ6X78rR1+tt+TEKG2g6GYNUR3oVG0hmKVwoypMDJ8BI6LWDILYDHrp4f7Ap4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TfAz3gnR;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F052606A32D;
	Mon,  7 Dec 2026 18:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F052606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TfAz3gnR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=SIDkq7Vik3kIbTZrPtRxSot957lDRrKrs9dgVRAerz0=; b=TfAz3gnRs1cbQKlH6C063C6PbT
	uS8InOMd8qVPa5si5+xT2hn9RFbyjm02Pa5jpFcLDs3lqNLxwFPknRqpE3Vctv47BX9p3RtDD/c8E
	tkSYg7t5xCRdXcuX58zJTsL/bhhBkZWPljpEW0TPjhJkZfgFSTdFkl7su9zb4SkJ55VTBRwSUtM0E
	wpujhU+1RMzNfzusFVLZjSe2GGfiK6wNFrSsS6YCPGpHjCnvYl7eflXQUDBuvX6jBiBfw9lG+RKQX
	V+HlTBtn7R3yic5unRXmIOtu05YUK6XPjTjyp0Edjg8W7VQ9XH7IBTmGoGjl+Bfa0/IId3aODF0zT
	zDHXaghg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadKm-00000006sAi-1Rkk;
	Mon, 07 Dec 2026 18:21:09 +0000
Message-ID: <a20d85d3-5e8f-450e-9418-8c6d8d13c486@infradead.org>
Date: Mon, 7 Dec 2026 10:21:06 -0800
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
Subject: Re: [PATCH v7 03/20] fs: Introduce the Integrity Digest Cache
To: Roberto Sassu <roberto.sassu@huaweicloud.com>, corbet@lwn.net,
 skhan@linuxfoundation.org, viro@zeniv.linux.org.uk, brauner@kernel.org,
 jack@suse.cz, mcgrof@kernel.org, petr.pavlu@suse.com, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, akpm@linux-foundation.org,
 wufan@kernel.org, paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com,
 stephen.smalley.work@gmail.com, omosnacek@gmail.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-api@vger.kernel.org,
 linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org,
 selinux@vger.kernel.org, linux-kselftest@vger.kernel.org,
 bpf@vger.kernel.org, zohar@linux.ibm.com, dmitry.kasatkin@gmail.com,
 eric.snowberg@oracle.com, linux-integrity@vger.kernel.org,
 pbrobinson@gmail.com, zbyszek@in.waw.pl, hch@lst.de, mjg59@srcf.ucam.org,
 pmatilai@redhat.com, jannh@google.com, dhowells@redhat.com,
 jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com,
 lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net,
 Roberto Sassu <roberto.sassu@huawei.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:53 AM, Roberto Sassu wrote:
> diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
> new file mode 100644
> index 000000000000..6748cab485d6
> --- /dev/null
> +++ b/fs/digest_cache/Kconfig
> @@ -0,0 +1,13 @@
> +# SPDX-License-Identifier: GPL-2.0 OR MIT
> +config INTEGRITY_DIGEST_CACHE
> +	bool "Integrity Digest Cache"
> +	select FSNOTIFY
> +	help
> +	  This option enables a new component able to maintain a per inode cache

Might as well remove "new"      ^^^
or do you plan to submit a patch to remove it after 6 months?

> +	  of reference digests extracted from digest list files. It allows its
> +	  users to query a digest for a given inode and to make a decision upon
> +	  the query result.
> +
> +	  Digests can be extracted from supported data formats (e.g. a
> +	  TLV-based format). Support for more formats can be added through
> +	  third-party kernel modules.

-- 
~Randy

