Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826247;
	b=3btuvkCvngImYpV8Gvo+UnLVdkK95psajFUK8MPMTeYfHHt5tYFF9gpW981H4eOgK7iq
	 REETmmBxGNevXDxP2IemLk+3LEzmaRJpib+aSzsoNGqLj4HtL0HCkCLO5SLNS+NUTn+H2
	 xng+EKSbNzR4oyxm8461HRwHMNaAcCcVIe7aQ+AtOmoe5lla9Ax0Hx6ApkHRQQ9U5Lcrg
	 s7VHG7rPe3GjA+xEJUYiX/muaH0onC7m6nRMipnne+NxHhR9KNNaSvntCNPrOHpuomI5o
	 ORWPraAPGlhZkmFPASl/gi7j3n9N7aHCoAaY+iMzOuILI1CY90pRMn93haGsv+82JCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826247;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XK/uU1QSwoPomxmgrGZ/A5uRnIUAaXp79U50VEWMXy4=;
	b=mfyFr9t+9py+LVdoqC0rhF6i5Ku/iOjsrYhtRVzvqJIC5hBOWYzGcC/TJbWBRnUazYLK
	 l+z23DS24okthcNv6+tM34OJuYeFlfYTRSFM8M8EZP3Axhnh3iDZDkroYvE8t8BGoKYb7
	 aS0YObdT271K9iSJMQQ8ksSg2IVgmpwfDXk2KJzH121CDKgzfUWFzTqv8mwt+95YXqJXK
	 qEKObIS1gXK4Rj4cRQMnzqQNu3lf10j/v8gAeb3sQe7iVIXelXOAUFfC4/yxI08KbWy2d
	 7r3oyOlfe8S9vqMg2me3SWNg4bVluY6XvrWoFnOm130Po4frrSN73QL028Rc3fyJ5mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrLlB7kV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D6CFE606A330;
	Wed,  9 Dec 2026 14:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrLlB7kV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C89AC1F00936;
	Wed,  9 Dec 2026 14:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826247;
	bh=XK/uU1QSwoPomxmgrGZ/A5uRnIUAaXp79U50VEWMXy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DrLlB7kV1lTtm7eZDrnfE4Js5ED9aFFaOhiRwTfuTUwku0dCW8gZUuNsZRynwFm1G
	 qfGMTE5sAmWiaX6RZqzTQFRDZQujJEnWATskyX/17c8X95PT2Q3Cd5OtiVEPalNEbD
	 zc3C1uLn+xFMD77778d3/Wjqq+KOuW869ig6XQZkdy89lIjVTIf6ggyBRR1AAN8Agu
	 nXPpiKy+iLt/B73IwR5mIkRUNTHK+sbhxxRhKYgTKLt75Y2pQV+i7oUV1EXMASIabT
	 WUfggHS59G7VqLXdAAk7hiaZXvQqvEyARu/OiAF/vCiTV2xlvGw5znTLaiOEPOmXs/
	 2UveXyfFaZChA==
Date: Wed, 9 Dec 2026 16:24:03 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiri Pirko <jiri@resnulli.us>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org,
	linux-doc@vger.kernel.org, jgg@ziepe.ca, david.quigley@intel.com,
	lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com,
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com,
	James.Bottomley@hansenpartnership.com, aik@amd.com,
	jpiotrowski@nvidia.com, qinkun@google.com, pgonda@google.com,
	jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com,
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com,
	elena.reshetova@intel.com, dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, dave.jiang@intel.com,
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <axlkg64Cb-F3f8Ow@kernel.org>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
 <axlgcvMTqd0ozw0H@FV6GYCPJ69>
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
In-Reply-To: <axlgcvMTqd0ozw0H@FV6GYCPJ69>

On Wed, Dec 09, 2026 at 03:07:00PM +0100, Jiri Pirko wrote:
> Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
> >Jiri Pirko <jiri@resnulli.us> writes:
> >
> >> From: Jiri Pirko <jiri@nvidia.com>
> >
> > [ ... 1027 lines skipped ... ] 
> >
> >> +/**
> >> + * ctlv_ext_fill - Delegate an extension-point output record.
> >> + * @ctx: operation context
> >> + * @request: validated request root
> >> + * @record: output record selected by the generated helper
> >> + *
> >> + * Return: filling callback result, or 0 for an unfilled point.
> >> + */
> >> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
> >> +		  struct ctlv_cursor *record)
> >> +{
> >> +	const struct ctlv_schema_tree *tree;
> >> +	u32 index;

nit: just bothered why this is not just "unsigned int", or "int"?


> >> +
> >> +	if (WARN_ON_ONCE(!record->tree))
> >> +		return -EINVAL;
> >> +	tree = record->tree;
> >> +
> >> +	for (index = 0; index < tree->ext_schemas_count; index++) {

Also, giving a proper name for index looks weird but cannot complain
about it ;-)

> >> +		const struct ctlv_ext_schema *ext_schema = &tree->ext_schemas[index];
> >> +		const struct ctlv_cursor *filled_request = request;
> >> +		const struct ctlv_ext_fill_schema *fill_schema;
> >> +		const struct ctlv_ext_ops *ext_ops;
> >> +		struct ctlv_cursor filled;
> >> +		int ret;
> >> +
> >> +		if (ext_schema->node != record->node)
> >> +			continue;
> >> +		ext_ops = ctlv_ext_ops_find(ctx->ctlv, ext_schema);
> >> +		if (!ext_ops || !ext_ops->fill)
> >> +			continue;
> >> +
> >> +		if (request) {
> >> +			fill_schema = ctlv_schema_fill(ctx->family, ext_schema->family_id,
> >> +						       ext_schema->ext_id);
> >> +			if (WARN_ON_ONCE(!fill_schema))
> >> +				return -EINVAL;
> >> +			filled = *request;
> >> +			if (ctlv_message_input_rebind(&filled, &fill_schema->members, 0))
> >> +				filled_request = &filled;
> >> +			else
> >> +				filled_request = NULL;
> >> +		}
> >> +
> >> +		ret = ext_ops->fill(ctx->ctlv, ctx, filled_request, record);
> >> +		if (ret)
> >> +			return ret;
> >> +	}
> >> +	return 0;
> >> +}
> >> +EXPORT_SYMBOL_NS_GPL(ctlv_ext_fill, "CTLV");
> >> +
> >
> >Could we also add a helper here to select the child family's schema when
> >decoding a request extension record?
> >
> >I am using this for the SPDM changes, which extend the common
> >evidence-get request with device-session-id fields.
> >
> >  evidence-get:
> >    type: action
> >    request:
> >    .....
> >      # Optional family-specific collection parameters.
> >      parameters?: extension evidence-parameters
> >    reply:
> >      # Optional family-specific evidence result metadata.
> >      details?: extension evidence-details
> >
> >and in ctlv-attestation-spdm.yaml
> >
> >  evidence-parameters:
> >    # Connection or lock device session ID this collection belongs to.
> >    device-session-id: uint
> >    # Identity slot; captured host evidence requires the selected identity.
> >    slot?: uint(..7)
> >
> >  # Fills the common evidence-details reply extension after bundle delivery.
> >  evidence-details:
> >    # Connection or lock device session ID of the delivered bundle.
> >    device-session-id: uint
> >
> >When evidence-get selects the parameters record, its cursor still uses
> >the common attestation schema. That schema does not define the SPDM
> >fields inside the record.
> >
> >Reading those fields therefore triggers WARN_ON_ONCE() in
> >ctlv_message_input_slot()
> 
> Ugh, will fix. Thanks!

Br, Jarkko
