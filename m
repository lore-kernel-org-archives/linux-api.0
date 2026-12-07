Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659357;
	b=q57kmAn9rxBXxdPXtWetpyaaYuyRfMTw9oH6swi9UmcnhBKK9pPJxmpO4W03OyjcFpDN
	 p8dVXG5xpnTrVGHCZjMTcu6iSIxDakwkq+PvQcMId7vPrDVdte7zEhux/xvEMjuAEJYkG
	 bAbwo7MMFlFnQYmg8NbkhAoAbjrOU8ACsCruScL/Iiv9w54+uSqye6J+E/INzZ0I9FgjH
	 HU52esVCfiN0C0KmL9V4yJkH3okktIA7ELuIs+j/GDssPURFkGgmreJVYp18SqMvw9nKe
	 nOVPbqWatfO+iYrhWYDFuf87xqbpTEoo5HOclQCTaFVkPQpnYcGfkQjD8aW6WPWP9cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
	b=ZTUTBFR05tWzx3xHa/NMvA1mYZSj4thURQIv4Ej0Ep4GgbM+unIW1CGa+xNTKkERvH6n
	 PdajSVB9VdmS8osFsmrCLvvzEeOaZAW3sibpSxc3kr7bObbtWrUor11JflodExWUgODAb
	 YNnnI1Wy3xorjWrpHSfi0crQ4yaXnsAVxQA6+2t/Fxy1ZzMw6+Rkm7KtLiK9TFWbJUN98
	 XHF/uOznHMUuyZTO/zPMRaxj9ZEjlv0QEBmkC7upH5deEIzgfRAy91JF5gor1YXX9kZb8
	 /kBzsISs3ov5uWJkqkxMXyz5d0oHdPxuifzS7hOtzjHdLeihgzoxNZzle6eIkYmsgYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=e7qZjTi+;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68BE606A324
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 16:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68BE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=e7qZjTi+
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso27763911fa.0
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 08:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659355; x=1797264155; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=e7qZjTi+2Iuigu53mLPXiQoHoU27/5LqwsPLE1iQNGHIJ8SgrMFsY3KW7LI2Gyp3ee
         CcVt+7vMTYJCrQ1RKkAVIBxMcZwVLRk3FV67W76leCKMlGLHYKUi4sviC4Zs5LXhsH4M
         HsFn1JY7PWuixDxdO8vFbTTyCODiklwbVanouaVYTQ/Sh4PYuNoc4NGCsrWWQHFWbTkp
         JEqPFCZQmlBG9xDK6RnURChRZnIsPuOmMlStk/WoiOTu0rPi6RyQ+tqaAi4ZMO1owv5m
         x8btoDgSV1OGHs7Dr6I9+RYnW0X0Tg+ANhHL59e74fcOnRI5m8XYjTQTiXseuNRUb2iQ
         LWbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659355; x=1797264155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=wBL5jvF/jR7nFhrShslBYqTGt/zPmRqzeWeA9MEjT2gSoXXX1M4nwIMO+axodqKkNc
         l/GUTIfxrXUFEiDXXLRnTRYEuyAfV5f6OgJV6UXX6JEqpOYjZBKR2h1B1IO6Dt2aAabX
         2gIuVR/DV9t3iZ1wRvv3R7I9uTcSxa3r/Bd2dePjR80eiKj48hPORdqxIdt8JOZBNBDw
         i/1icIAZYa+Vwh9KhMCqUDVU/Lt6HD+fnsK15orsPHG0hfy0wr32oLYP4AuqJ8AqiTDw
         ZapWEv6rziMfaigNRLFEcW6X9hlWe5NzMi9Jr74KwIjAcN4udfNq9Z0p3ohTyhn7OJAI
         TK5A==
X-Forwarded-Encrypted: i=1; AL+hErHkt1HdbKVgXltIAaW7e9QuMVVi7+WpjCtxoeXRGE9DDYVwURXSjwhb6IDyORRZXjGCmV6QohPXoEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhGCLGT9J2stsGZr53SecwdYXOcZ0nIiUjWgVyaUconwJGivWH
	fwdjPBr27JOODLYwkVsbYQxaNC6VNdi4mriHPEj+TDTfh9/eHbEFZVZt6b+S9PkkUzU=
X-Gm-Gg: AZFdTZcajRMYpEM4LjS/ImnWetSs9R7q2TYF6eOCaTxjO3Kca9uidW6thzZe+s+3GUg
	95V+SO5AzsSfEDyjZpIBetyfqbQqp0D8y0Wf4GD4txsI+nzwxb7fJHzpyf1kBx3q39ac+n/plFq
	YZ5/8xL+w94PFHleC1SL5gNboL2yvsFtxiCqVooqh8XCSGBO2smQjc/E6uDcmsGJfGMfgCMBXgv
	C+R6eGhngCnm0pwUNWR+fDUuoRGnEy7joS5/iU8MgggaCRuoVwmcQmQ4AWGq/KZdUkZGowbY/JL
	FIiuiKDaobwSQ8OHig6x7n8GRwNgtDiJwYBq40/LGc+t7XkCz2WbyPE7ApnoEfofChngKA7wprl
	lOnbK982vrgbCkm2BI57f3sD1UqobMY9ooVLdjtDmDNUs1T9uU016cpgNYv/+PF4Il2FrQfkO1N
	OxkvqCTYQPkHKgJrihKzRN+hODZtVu8ezc1irJuC1cBjRQnILgDbwb9chveu2qybIW2cjoNAfWc
	9PmguODuHVcMmlOvdHUP0cKsSG9x/tWHdU+nJbs5fZKV3/9ci79aB5oNubcKWLE4nEV/POnB2DT
	I4FDBsaBjRop2ttbCmRyS4V5IHwrsaI2RNkl
X-Received: by 2002:a05:6512:308e:b0:5c3:a100:52f7 with SMTP id 2adb3069b0e04-5c3a100538bmr730786e87.48.1796659354908;
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm1757398e87.77.2026.12.07.08.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Date: Mon, 7 Dec 2026 17:02:30 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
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
In-Reply-To: <axXPfQwlEwKsXy0-@kernel.org>

Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>

[..]

>- event-log: firmware TCG2 log (base spec should use a generic TCG2
>  name rather than 'ccel').

I renamed "ccel" format to "tcg-event-log"

[..]

