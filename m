Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930462;
	b=ELIJMlUxh4gYaoDZq7wREGIcL1k71lY48lSdbgsENWH8oBUaUTHoFRLO77X5FK/1/CD6
	 jjswh5tWRVe+IUXiECc9g1iDWPuLH/5Ao0Hjk64zkWKxLD6rAI7DGUqvSvamZ6A1E0xw2
	 OxEJYp2tw1FYW6GeECkyr1Q+80TPszcgg8WJvQTtUsaad/90Pf8TOYIR+l6Ne7Y5itEJ/
	 i49gABjiS0fqg13UXfIl0DUrct7pYz6/qpL3pUJZvDKUnAVeW+utYQivc2PIaV/IEvnLc
	 2HE9hH4vro4OPRjZInRjphOZG+dTcR44M78WRG/zdceTeInry2P5S9MFpLHPPHlwJtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
	b=BXyes9sdT2NP0gj3jfkBHTD512GG6rKqxAwrII6Z7L0O9kWm89IVtsbDK66ZN70xA92S
	 uroccpZGNYGECHPJe6z2to6YEJ4E7mqoF0zbwpfhtNgj2r/719om56I1ONlbLurpFsGb3
	 63BWanVssL4+PmRKs/mmRiNV2YW1Gb10pWRzM0e7H+g044yFK2h9C1DklgeS3yCme0i3+
	 x/5K4Q60bV6HhbLpW9dNQ1NcQm55EjdrmLR+37xocOd5/4EiFwEku+8HQfo7KLF4LUEO1
	 vd8Z2kHTOKjYDaSmWPuBHJzCdaMYysL3FUDzAMxdGwIc+B28NH7KEjLZOm5CNnSyFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQkrA3Ep;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DD5606A31D
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 19:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQkrA3Ep
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f146d5607aso7815ad.0
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 11:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796930461; x=1797535261; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
        b=JQkrA3Ep/bctCzeL+o7HxCOF41UMKRqmNym2gc3d0s4o2ZuTFIKVBRNq2JenN07+Qm
         IZieYY+9zICkN6bQNGaG1zm+IgV+mx1P765ZE1QWNpMhC/S3A6BVm3Oop4PvxK3T2l6L
         DF73x0EZuXMXgyu+mUYGF9BXu2DEvTJke96lbTXv+jzN7JL+W00BevwfhBlf6VUHh/zj
         Zn+MdUsMg2DySd9rT0jedVCIbo00awTPgR2Tpef3NivFdoihqUhZUwFl+D81NbIb8ikE
         oMwXw/Y8Wupf8vHIlymAfP3ehY5RM6srNGuR2e+3Te2ZCY8EonFhHD8rMyofXleRFiU5
         7RJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930461; x=1797535261;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
        b=lcGoKCftQmU1bGe/r7Zg9Ou00p44K0a4t2d4oExY0ock+lAtZxmuzVSsN5YhDZ9Zav
         lrjjvNLXDHhCqERhNavZUeqoyTpRsalsR7YMhvNT2XJb7p+vfqCoehMP2jfiUpU3D2zl
         l51/R8H71NXH3rcVEZAJr0ghQZvBmsTu0M60Jthry3ocUFy9qXrj9vwHtKxDv7GIkvUl
         bqdR/WAclvKFGLhDEcl24Ujm0PsDJqwSBgeZz9Ed2ZsKAAb9EUae7Pseh9IQ57eCe3lW
         d5/UUaAtRT3/9iwLRgoV3j3Q52VO/34YuCMd55AeUl/cTfB2C5eei9RD7eFON8S6iZ6C
         a95Q==
X-Forwarded-Encrypted: i=1; AL+hErHlsM2OnG5AopakSMF4n+Ct4baTAsa6SP1lN0VWcUOIjoayRto9tStNhVfiTRVBidpBisek1zDY8q8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvJfCEqu/41hTNA9tCrL4qD1JifCeBVKzoXGb5XfLxJIvWfTAe
	zY6Wn5OhLAV1y6O7hOxnmqFWRsy0TLmRhW85R5F0dVVe9Hpma9cN7yN7W2d2VS1h8Q==
X-Gm-Gg: AZFdTZdU2jk++HwZ+Xjqkkx2n5VSQ+ik8uswkFIoUgBVcw5/6wZfcQd41kgvCKNfe2t
	1lVejNqFTEGaq1u3zis8wtRcM8jvhyqTQF0RmEHDVrh9r5DmZLF5I3ApIbUyjGYZ+gMkDfR+sWw
	kiXGsOdoy7Zspby1roI+IHXGS+li/A4Dj3e3JToC0eVDGY1iZfk5acDmwGYgHqt4wSMefPfGW19
	ZfgV+nQcjhaglnxzHn3ShGp+oPUSQGXQ+vLXvsiQLtgd/UX1lQBDa1mvzsZXGuyWldfHQ2QgWvz
	ZrWeqo7TmxFJzgaTjFINNVgqqOcWvCEIpVbC+5nAHzjrdJT3qnuzGrxCb63wA04vmcxXVnpUlAV
	f2ednrhGZZs3UNE2jrSmdYt8ZzHpJM9vJJVSAovhuJcEMSZYukRF8ROVbTTA33XdCLW9ov02GBh
	rkniBeQmaSSFb7o74AqKV0N2oW0NciEV7Qm/xOwE3e00bmwuhEjy3GhL9BA8ajSmB73Yqcw+mRW
	SMxqq3viKq41vTlIjTgx38ODYNvpKUoZFLJDcpNFuJxDsZ8DFwDM2u6bHyGrBV2X79b01gvIQxR
	yWgYATW7qndcyRYE1jwQtk3QaeQN+3p+FZfD4G0UeXrmPyRNzBmXgJyCAn69s1x55tCqCJPtEOf
	LCMNt4pMSBpe8aI2ccxOZ+VB+jqLUfUDwMp0ltHPZcmb6Bw6CLvmYOwhKK/Q+yZOKnlazWOO0Kh
	XIW2tkojGQxyMdYDZQt4f6Im4T2QGyvwkda56lek3uKipSWaOJcH/lw25ogGQ4BV+xZUkSYZdwS
	mNxi+uloPoRlZHf51pm7fWwkHX3wfJ6uproBmw=
X-Received: by 2002:a17:903:22cb:b0:2e6:12af:5b04 with SMTP id d9443c01a7336-2f47c4e7f37mr365285ad.0.1796930460487;
        Thu, 10 Dec 2026 11:21:00 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1b8d635sm34959b3a.18.2026.12.10.11.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:20:59 -0800 (PST)
Date: Thu, 10 Dec 2026 19:20:55 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Nicholas Giunta <grahalt@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-api@vger.kernel.org
Subject: Re: [PATCH 2/4] rust_binder: add support for thread timeout
Message-ID: <axr7l6InUwufr8o6@google.com>
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
 <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>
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
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>

On Fri, Dec 04, 2026 at 12:32:47AM +0000, Nicholas Giunta wrote:
> +++ b/include/uapi/linux/android/binder.h
> @@ -259,6 +259,14 @@ struct binder_extended_error {
>  
>  enum {
>  	BINDER_WRITE_READ		= _IOWR('b', 1, struct binder_write_read),
> +	/*
> +	 * Configure the per-process idle timeout in milliseconds for registered
> +	 * looper threads (BC_REGISTER_LOOPER). A value of 0 disables spin-down
> +	 * (default); negative values return -EINVAL. Very large values saturate
> +	 * to the kernel's maximum timeout. Non-zero updates apply to subsequent
> +	 * waits; resetting to 0 also cancels pending spin-down for waiting and
> +	 * deferred threads.
> +	 */

nit: if you want to document this UAPI, could you please make it more
consice and hide the implementation details? e.g. "deferred threads"
concept.

>  	BINDER_SET_IDLE_TIMEOUT		= _IOW('b', 3, __s64),
>  	BINDER_SET_MAX_THREADS		= _IOW('b', 5, __u32),
>  	BINDER_SET_IDLE_PRIORITY	= _IOW('b', 6, __s32),
> @@ -438,8 +446,10 @@ enum binder_driver_return_protocol {
>  
>  	BR_FINISHED = _IO('r', 14),
>  	/*
> -	 * not currently supported
> -	 * stop threadpool thread
> +	 * No parameters.  The driver has determined that a registered looper
> +	 * thread has been idle past the timeout configured via
> +	 * BINDER_SET_IDLE_TIMEOUT and should exit its looper loop via
> +	 * BC_EXIT_LOOPER and BINDER_THREAD_EXIT.
>  	 */

ditto, please keep it consice. Look at the current explanation "stop
threadpool thread".

>  
>  	BR_DEAD_BINDER = _IOR('r', 15, binder_uintptr_t),
> 
> -- 
> 2.56.1.915.g69d5ec7298-goog
> 
