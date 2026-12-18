Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603521;
	b=nPgL5BbrjSQOk2fgcQASCeQyRp83peBXT4R7QtpMYmsPf4IkjXaq7iO/xtxirqViw9eI
	 lzCMhqqPyCRXQ6zqKrdHXdSocEwgW0tgEL63aYJn4dmnvXOdt6ZtSHtvx/bgDTiEnzrOE
	 ll9m65xMK06RbuzvJ2WSFo1HvqXQRQLIh0SXq9IE8qn0sFx/8PYQ1p92bAX8NACsVAsXV
	 pVqEDoMjirZxvWdhuUx4cD/GSeTlXJ2m9i86YqfN9HQyDDm29+0wRz30p4X/Z+J5CRxDE
	 47ExwrqO8pYaEjAIJh9ALPkNjGGhxGWalwQLnHwxIhLEVzxl4g2Pn33MqG8VcGUjjqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603521;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=s/vzgqOhREWYks5A1pX1RdccrgQpAJGV7/IdzctV6UQ=;
	b=r23/YM2LmaQfIc+m1P1G4Q4ITiITAlYKgAav1VIWPJO/SQDfrYVmvqR1G5SWjpRYn+1N
	 L9R0l4NrLLOE+Ged2h2J2rBvKV91kBEdcf/ES8DGlfjY+xiA2nsKB0gKVOLR73vUfNBbm
	 SokXd3T08ck6hfhX465e147Ou4ohLDXr508Wklr4eBuHEOU6VW74hu71fwfOQggmnDF6U
	 8MmXho9mlE7LEPqMIZmptPOzAM+WnZ8YsYLc4oZPCM4JiGISRGk1ebiHxDOpAQOAln6Ml
	 r2DHgmeiJJynFeTSauGkBEt61fzefYARhHjSsxhz/T9VLP6s5jdih89gUHuTcYvUZ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOqwaZ8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 172D7606A32D;
	Fri, 18 Dec 2026 14:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOqwaZ8T
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id ED79B1F000DB;
	Fri, 18 Dec 2026 14:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603520;
	bh=s/vzgqOhREWYks5A1pX1RdccrgQpAJGV7/IdzctV6UQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YOqwaZ8Tkj+ga1AspXASQDSDt5iWkT5ilq1B5CCP39kQJPPkv6Ejd/cHAj/LFDz+F
	 ECIJzI5FTr/HIj2/9W8q2bvzR41rOxmJ8wdS4rY+MDXuianwpI9dijqCwGJZnYuC32
	 AtQ0snaOFFtKxk8gJJ77E5kuvVHddXjBAhCE1XuDPu6uDYmHrUSy4mhfWK8fF/pZMl
	 0R9TeXHEgIM+fSG8BproVSAZuJidTwxPMGZZHEwGhwP/bi9yVBpCii92Xc3A+dPi7p
	 uH5B7wF55VUy4KxSfULffidpyX7HPWPrXZgkCmq8+FmbziKG2hd0qE3yTIcjj/aMzs
	 U1RX8yWgvfgTQ==
Date: Fri, 18 Dec 2026 16:18:36 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de,
	ksinyuk@kernel.org, rodrigo.vivi@intel.com, cedric.xing@intel.com,
	sameo@meta.com, drdeeglaze@gmail.com,
	James.Bottomley@hansenpartnership.com, aik@amd.com,
	jpiotrowski@nvidia.com, qinkun@google.com, pgonda@google.com,
	jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com,
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com,
	elena.reshetova@intel.com, dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com, linux-integrity@vger.kernel.org,
	GONG Ruiqi <gongruiqi1@huawei.com>
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <ayVAvKzixIoeHG9s@kernel.org>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <4a90aeaab09ff623384a55d81d9f156d9f9b25e2.camel@huaweicloud.com>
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
In-Reply-To: <4a90aeaab09ff623384a55d81d9f156d9f9b25e2.camel@huaweicloud.com>

On Fri, Dec 18, 2026 at 03:05:09PM +0100, Roberto Sassu wrote:
> Unmapped TPM algorithms (those without an enum hash_algo) must be
> handled as well: currently, the core accepts only enum hash_algo
> values, so such banks cannot be described.

Side-note about mapped algorithms.

I sliced a subsystem, see patches 17-19:

	https://patchwork.kernel.org/project/keyrings/list/?series=1247312

For TCG registry, this is really just a sync up job, so:

1. Subsystem makes sense so that everybody is aware when the updates
   happen.
2. It makes sense that I just pick them together with rest of the TPM
   patches when everybody is happy.

Br, Jarkko
