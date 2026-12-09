Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825229;
	b=qCvd9mP5wypB4hMetfUBw0b7H61BhMWz1S/g4rS0iJArk8lNWDBSbMRX0eoQJ5fZaa9r
	 1n3Dzc6kIu0XdMoJagF1qFmV1AFcU7eKCs7XEd7jsKIzYpCZtYbBVC5JdV3rPOh71FKHI
	 75zgwefmOv92EqukaZG7ZwTT6ixVxdajFqW9l7gZgGWaoaFCi+KsMD2Z2BIml1xQzg5Mx
	 u28LLCw9MRXLi/KQplbaNQCD6HsKr/FhFxQc1R3NML0EKqnbXJFiwgy31BCJzKRMJ69ov
	 R2pt/DncRcBXG/43O1r69wTzHWAh3HOZ3IqBRQ/s7X1J+A1Qaeb2AP4107qKbdMcf0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
	b=HLZIhAiasSW+O4z+JLKoBG/MP6ruDc14h0LkyRUetzJrGgiBn7SSFu/MtArEZccWCwIg
	 76wDWUv3m5XT9Ei/mekTF6822X9F32RfMCY9ranZlBTnDy6uqnbXE1q6wwLxdEGVwpNmf
	 NBcfK0ZArf1voXeMWxD0MjJdZfDCl7armUKSFVcjZ24dWh8CA1rnbdCqI6Qaylkh1NqDb
	 q5aLEInLqLRZE+frcbyR0rlf9BiiB3l7yyEjO1FODpvNvpbE63Jr6qR97ir+6VLmkVECX
	 CphbE2xMEp0QdzIRG5E0o3D3mCRloE2wOSnQddW8y/KmpvKByimPCBxC/mOSIuQcg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=iYAzy74p;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C951606A31D
	for <linux-api@vger.kernel.org>; Wed,  9 Dec 2026 14:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C951606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=iYAzy74p
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso7081271fa.1
        for <linux-api@vger.kernel.org>; Wed, 09 Dec 2026 06:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796825226; x=1797430026; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=iYAzy74p9IBY+4wm/5EwvxFVRLWdgfuJG3VsMfWxXuDPfSB3i/uT/ri7gdRJX4+C+J
         rrMOhK7Xtd66cbTs1NMWgVt8mTFpZIuJLJejzDg4YUU/N8rkMJtb/UVlx8/OzucVTHfh
         evbUBw9U0dzwIe06xkxbBCMS/vZQgq5hb84HdsPV8uTT6c9yxQze5M/7pxKpTCXSIjoF
         EcJ0EDzL7LJDIWw8zkRtHJsyQ93THJPbunfJi7mPghk8cEPCWjoghmIx3VDr/yYcrDr4
         arqk3v8SS9MnMy9o8Y8e17NFGp6nEPo5ozKfka5WZdk1pBMvpMfqezDKjB4h0V632i1q
         Y7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825226; x=1797430026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=WM+ym6UfYOm+cZeqxQs0YattL1VMD6lNbsrMFjJR//jRZKoJQOD7pc5tgyZgQKHxwK
         /odIqaNc1eHt076hqkLEVrVRi4ZhI/ULKXG2oRjsRHPOQI0/7Y/3nDFyfwYAhJFNgWbU
         X2hQ9GByyg4qocgBUH2S6GT7pQm2eltGMptXn3F+UkAGiv8R8gIxBod3Fq69sKJO5hyR
         e2XI2NKft64zomosYhtmme8RR5O0oE4Wg99HXO93WgTCZgO4vXtKtwn2ymWtNnInUprv
         DrFjmr8wZwfGAZ0j/c3kPzEYIaKgBQm3vLcWXsozUmgNXuf3rQWyVkLT24j0fd0uP8+a
         B+yg==
X-Forwarded-Encrypted: i=1; AL+hErHmiro3ao5JFv8eU3LmkWL1UtcBhsBdr+4QXxbYTaYqWM0Ggbk6bqLV5oz5miR9Y238tUYb0rORabw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoZBOuqITLOEZwIbzJdylHRhxXnIsNQ4FvNY9hDXTWcClRUqWp
	wHe+lSmNet6nHcNMhWmdc0cKd1uU23b96E5MTh4GM7SMt5FgDSwNv2aGV84VSLPbct0=
X-Gm-Gg: AZFdTZc8orNB4qtoCeNSdxRwyYSCVguso6DDHjXROeSDp7ICZC8HX2cTbYu6TL1xh8Z
	2xt0P2GOccaf5SlF2Azxt/83oqLNft0x7+mJTMU0Rrtiff0mBiNzAlLrso8BXOR/UlWzJziVFLW
	wbRTKGRn5TgQYn2Zux8wk9N/mDTKUzCBa/niVejokI9EPKr4hJoAE6cbmkDyIQrzoIqEcG3EPU+
	uLIRmVDobqcVXJfD4VVfN6S0SLc/opA7ozFES0Zq2RtuxniazeTz/9WE2U6sB3G4W5CqPDM0Nld
	bD8FWkIfCrQLcrbnmFAX3LnrtIsQgC0jvfhGqY3P2JFDLaCucFdOkCiABg/TYQ9hfWu53MjNX21
	lhvnkmMSPW/LPEspEJSGp0s8+yZQAXssPgXFZP1fa+a+yfMAzPe/Bdifbmm6ndJgf+LuCzs6JWw
	dSiezjPFvEM94E02jXc/kxDcH8zetKavEoGynpCzmfQoCNZwKw560UY/5LLVc1Ul7aJXgvvUyTD
	SeK/f105eLTyh3xt+ORkj4GmtTFS6Rhhaww5/Po2HivACXRLasWxqhbvlFvB0kjkT3bfOV/fdMA
	SdgITq9Pw9tFTspj38d9Ahj4PNmDNhLzcv4=
X-Received: by 2002:a2e:a9a4:0:b0:3b0:4980:a116 with SMTP id 38308e7fff4ca-3b04980a5c4mr4675041fa.22.1796825225922;
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743980sm4740191fa.4.2026.12.09.06.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Date: Wed, 9 Dec 2026 15:07:00 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <axlgcvMTqd0ozw0H@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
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
In-Reply-To: <yq5azeul19kx.fsf@kernel.org>

Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>
> [ ... 1027 lines skipped ... ] 
>
>> +/**
>> + * ctlv_ext_fill - Delegate an extension-point output record.
>> + * @ctx: operation context
>> + * @request: validated request root
>> + * @record: output record selected by the generated helper
>> + *
>> + * Return: filling callback result, or 0 for an unfilled point.
>> + */
>> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> +		  struct ctlv_cursor *record)
>> +{
>> +	const struct ctlv_schema_tree *tree;
>> +	u32 index;
>> +
>> +	if (WARN_ON_ONCE(!record->tree))
>> +		return -EINVAL;
>> +	tree = record->tree;
>> +
>> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>> +		const struct ctlv_ext_schema *ext_schema = &tree->ext_schemas[index];
>> +		const struct ctlv_cursor *filled_request = request;
>> +		const struct ctlv_ext_fill_schema *fill_schema;
>> +		const struct ctlv_ext_ops *ext_ops;
>> +		struct ctlv_cursor filled;
>> +		int ret;
>> +
>> +		if (ext_schema->node != record->node)
>> +			continue;
>> +		ext_ops = ctlv_ext_ops_find(ctx->ctlv, ext_schema);
>> +		if (!ext_ops || !ext_ops->fill)
>> +			continue;
>> +
>> +		if (request) {
>> +			fill_schema = ctlv_schema_fill(ctx->family, ext_schema->family_id,
>> +						       ext_schema->ext_id);
>> +			if (WARN_ON_ONCE(!fill_schema))
>> +				return -EINVAL;
>> +			filled = *request;
>> +			if (ctlv_message_input_rebind(&filled, &fill_schema->members, 0))
>> +				filled_request = &filled;
>> +			else
>> +				filled_request = NULL;
>> +		}
>> +
>> +		ret = ext_ops->fill(ctx->ctlv, ctx, filled_request, record);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +	return 0;
>> +}
>> +EXPORT_SYMBOL_NS_GPL(ctlv_ext_fill, "CTLV");
>> +
>
>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?
>
>I am using this for the SPDM changes, which extend the common
>evidence-get request with device-session-id fields.
>
>  evidence-get:
>    type: action
>    request:
>    .....
>      # Optional family-specific collection parameters.
>      parameters?: extension evidence-parameters
>    reply:
>      # Optional family-specific evidence result metadata.
>      details?: extension evidence-details
>
>and in ctlv-attestation-spdm.yaml
>
>  evidence-parameters:
>    # Connection or lock device session ID this collection belongs to.
>    device-session-id: uint
>    # Identity slot; captured host evidence requires the selected identity.
>    slot?: uint(..7)
>
>  # Fills the common evidence-details reply extension after bundle delivery.
>  evidence-details:
>    # Connection or lock device session ID of the delivered bundle.
>    device-session-id: uint
>
>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

Ugh, will fix. Thanks!
