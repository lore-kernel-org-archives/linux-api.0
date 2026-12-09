Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808826;
	b=gjxmI6Kyn4Ttggt1cUeMc94Me8YkASeSl0ZaGaxChBmJwA23Qbpat0T12R7ZAEQ/AdEl
	 66canJ6Pnf9p76z7v+fGq3gtPllfBLWkLlSRoosUct2w0JumfWsSP/FZDHVvkdgq8VPBL
	 XpokbDR59mydYU084eB2rGwin0INOPdRAJ/ouk2gzCnoihP7CBYTHQItG23Y2LqWVI+Ow
	 +LPCY56i15zti6EvnedFZjcdKX7fMSXwy23VqPGzRKjbBCZqv11za3aoAcWNMN0LMIb4M
	 QabCUZa4NyJrq0kB5JF39qB/Y4yGrT6ZQPPLIHVY7pNo9POspR2GBBmtaMsKIpgBp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
	b=NEiQZiWHFqOFUpFn4emZ/f1PB18ZqjspDBvZDjJvq8b+8qEHUXLmFa2EPdu8dYHVVjQC
	 GWR4tPDOFhaRmeWFz8hAI03mJRxSrW+wVqGyFXkx1rZaDZjN0RwXn0u5yuisq5Qhx44iA
	 CE8MYkZ0HBuFb6J1XfwtEw4yKPrkxEQ/5eMHUfJfUvQIpdIhVqmNDM2tvanzGN1YqTlWD
	 bdwM+BGc1q9yQaDF5t3JhH+xjkV1K1AGdmhQZOilsoSc/Ph4KOkrh0qMq/bI9U7M307jN
	 qO1bkQdGAPxZUQzqCX3XL51y0G8N2SjIOH0PgCEBPKu4zZRdvcNFWpOxOhGlzhhX4kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=DVU73Z1d;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DD8606A33C
	for <linux-api@vger.kernel.org>; Wed,  9 Dec 2026 09:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DD8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=DVU73Z1d
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so730402e87.1
        for <linux-api@vger.kernel.org>; Wed, 09 Dec 2026 01:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796808823; x=1797413623; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=DVU73Z1dfZ1Sa7MaWKrPnZMN63uPgQk03wbkFVvOKI9TE5QAZ0811mPK5ubXatMv0S
         Zuo8C87EebiLJiaJN7GqqPBKaMptfmBD5To180M3S61SLF+PcK8+8C+eyMExC4n2DYGC
         hwkw+uToU3ws/mvNYD0/2Jx70tqNa3JYFinsbsWh5f4IsUQ1GPCp/vmzwP2oNiyO+LGM
         Gn6jwZKmDwdcWStxroB7EQkz1uXZBm6dS1aat5JUjMt9qslHFmQYCdXbj5T28a6Ae2HU
         uHMtgkfL1vSOVGi12JgTVu4ktr6RX/YzSW/7vqqbI2YtwbRisg5Q/i+FUc08zh8dqOd7
         UyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808823; x=1797413623;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=i3smKyEA9FRpRLfz1dcUv6WwWCg8sy2DGdGfJuwdZuEHcd3P+KUeP6Gx0dcIDIcAjr
         zL4i1D3YmDTJST4FCRsKAYMU/1wdBrYFIlgiO7Oa5siAVJu5yX32Pe9HfaxNHj9LsU2P
         MvaLGyyPVSf+/hzA03QiF6Ci+6wTbAjNsgHcwxnifg7RtWQrxg3J6iHKvKhg2rtR/Kry
         e/Xr9bUKVB2NR69L9Cahey7QRJh/m2keG4H4UZHMSY4wLQIgYAtVNbjgdTzF26T9UrZu
         TVmoxTqsKXmxD1u3o1Tc4IZRuboHlxqwaO21x7lEtNP5T/oE4uTbTy0qdS0/ppf+Ow80
         GpYA==
X-Forwarded-Encrypted: i=1; AL+hErFzOMxwQ//GRkbxJQRtVI2YWFQq0+g54iUkhaBTWO9DdUTFNVSlSefwbcio2rqfpmsvPsJI3ou3sw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5TjiFS1BIlD6fjaqrMEqRZI8jJtQl4eoqs63jOZp/jEqVUtMd
	3MRzKFgt8ITXumdoUiBkQsUnZjCdsiwvTodMgzzaTW0BoI+A7oIMkvQV22aMmX1s8ac=
X-Gm-Gg: AZFdTZdm9lBQKqmPyNcSqzJ4cLswxT0GUCxXrEku+U9r2y9lc+wTzCuaQGSjuzdQL0d
	lhhslWXTBE+fwXytu3SBtbkoJoSniueg4rvtvjmPhneCTWkJ/HOnUav7BgKuoUfZy4wcev1RQ+V
	74twyMyWCcR2lB+MPYWLzsZSWTUcrkM9o6JLGRyE/ATVP0eUmcLaPbKciEPj5Xp0EL85Kimx1mr
	0FsZPYcX5lB60K08RqAIwSiLZySArge8igYFfUaWeHKjHHtLtEYfzzkATIoFYci70AXoU7JhpHj
	qklL5Nb66XnMR8tn59IC88nuMRFqPPkaXfRxZ5bcp8+XkM8Pw4EVxZihuiXmmuClpPAeCRImzYV
	shrBfCAoQhZtZXxBXuc+ppp/96/MpigZ5SSdPc9Z6M3/mvute5835qeLxDApwqnqDyLCwO9qB1f
	P5iIp4zRpIU2/04kpy2w5XsKxiXuu5nw/0NfDCf6FJrNMHjvx44zyaRbJ/B0xoLpiwA15nFTdOJ
	uYaKD7Q4isAhVKGNGuCdGxYTHLiP9Pt3wSmip3YbgAFTRYYNmviDFn+9E4kSsgGdYqt1nHi3FmY
	WgpoGfXI4gFyQ9b7Zs6zUtBIlIyDMKmprIGYEw==
X-Received: by 2002:a05:6512:2528:b0:5c1:4e18:39d7 with SMTP id 2adb3069b0e04-5c3b4bc648emr581619e87.12.1796808823355;
        Wed, 09 Dec 2026 01:33:43 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462d1d5sm418736e87.84.2026.12.09.01.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:33:42 -0800 (PST)
Date: Wed, 9 Dec 2026 10:33:38 +0100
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
Message-ID: <axkgGDTgQJ40Y-BH@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axat0UH0kEm5JNpL@FV6GYCPJ69>
 <axkDeGQRmONSOvmj@kernel.org>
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
In-Reply-To: <axkDeGQRmONSOvmj@kernel.org>

Wed, Dec 09, 2026 at 08:30:00AM +0100, jarkko@kernel.org wrote:
>On Mon, Dec 07, 2026 at 02:16:09PM +0100, Jiri Pirko wrote:
>> >Measurement registers
>> >=====================
>> >
>> >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
>> >when the current locality is not allowed to extend a register.
>> 
>> Did you think about NV indexes measurements (TPM2_NV_Extend and
>> TPM2_NV_Read)?
>
>I thought about this. Yes, but they are an expensive resource.
>
>Side-effects are numerous such as the loss atomicity for doing quotes,
>evidence bloat and slow as hell roundtrip time ;-)

mr-selection field is used during query by userspace to explicitly
obtain atomic result for selected mr. TPM2 provider could check-refuse
that for NV-index-based mrs.


>
>If they are used, I'd have a some kind safety explanation "why this
>ought to work" somehwere, and write all down.
>
>Br, Jarkko
