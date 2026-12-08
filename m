Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736759;
	b=Bfl4MNihYf4bRnGdBHhZcwZS7NJ7iJhmTwRfSHyvSlgMIe2R982voqNmdn93nJikGJdT
	 3qde4Shcz1HjuxqRPA9YYRCeNEeqqWHjYdjcO6nEPlq1JlN1I9h+YA+LMQX/Y5ni/Gr5g
	 WTpa47Lj4T/Pb8r53eTJf3n2Wi+Zvd200iHs2+Hj6343LRKlNdYa20kmJ6XYBotWi4NWP
	 GjmG+O6j3psBbbcobkticFjWhxheXGkSuzOlbeuW8xn5Jhz//2eZ8swSTzAs32W+jZxL2
	 5aryxPnsuWdXsoYMUPuBdHja1kRCEG/PpRJQwV6dueG6xbUu5Hc59k2xVzBOzAsyZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
	b=F6TR/oPKabNmWKIFJbPg1rBaxwwCMmS5oZNjSmO95KvHkiJjYoddoJTevXJ7KbKQnayE
	 6l+C5p5J6jKyJKZZsA2oUgoDtcBSrhkLnSD9SgFGfCy8cr7J6WdGfypAh2WcHvQQwcCp/
	 JouZo4tRo83OWholGPPDwNLuHbOzGK5hsRSWRq2pult/zLAkYIgqT39lB/hipTyk9EcPM
	 UiT0Sts9GuOug7Yeg1zhcOAmfn+Rd/tT8lWMKmU+8wnLIXPv1hBTS4/AaWe+VZSmotZJg
	 mrtRqRMD08v2y4o+IlMp78N3fKye3JxHH4QF1ptjkBP2MXLaSab/qSx/AkKZ0N9Lctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KbeynZK9;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E21606A335
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 13:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12E21606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KbeynZK9
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94961b68685so402262285a.3
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 05:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796736758; x=1797341558; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
        b=KbeynZK9IG8FNufbfP7M/Hv9xqRIQ3WuRql0vp5q3ucZ3GcRkrGwLw6/pwzwBui0kC
         DyGw75jvEqDhVZiv8Zr4joghpn7Qno+p4EDKaYlOYWaKYX0eIgsjBUaKSXp1eD7Syp/Y
         vjLHFq3nUsZLo6uP5anb0JXvT/e6dPbUfd4+6gJ1+kAz7/fW6YKuA+waZ+QUhpSzjgbU
         TSRNumN2mjga4aWj4wu2TdPoIchLj0u7sQG8HlOsrZKjhKCB4YKIhHReXsCPFgl/ADkN
         ZqiD2/AkF74iHrGUh9+wYJCWley7BRv+8OoJHqmn2MR7m3N1m7o/W68zugvgq1F+A51x
         Z2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736758; x=1797341558;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
        b=pjqv7eHdTtE/2TdMApnsTXx7+leTXH0295XVj21NExLsqev+QYN/t8Q7Fx9AVdnB3c
         dTAXF214qpfgDGs15hBp7uf5aMimEReMOxvw56/wXqZMdj6lNr7VRk6y1f3LXbc8hPz/
         gSsz+1F8acRqc/22DcCjBBVd9000e8joG6wmPhACQBGmGfzNhE1eV6RmYJJ1itsUnJwv
         PntSvkBEmEADJOguj89wKi7gL8pfN8zyokHjJV1VTPk1fUyvPyUbmLTNCFc4SG6spehF
         DoIf3MSC5o0GeC01pXYng43phlCpHLtRtVUMOOLr36e90AQWI3Otzi54GswNQ/7wL6+O
         HWPw==
X-Forwarded-Encrypted: i=1; AL+hErGuFHi1bT+gwHvlXklg0ccx6E/4Jcq4L41nBk6X5BYXNP7rB/lk9Zy+PMwm1/kB3uI0+GedqC3fWcw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tASwqODDVdF6jEDhGyOw0aOLM7082xRoARHgfgoR4IUsyCsX1
	/5tzPGXwBol1XcdHVSu644hKz/V7zW2jXyDNSLjfopqCi0XAM0V3Zr70yMNBn1kdTmI=
X-Gm-Gg: AZFdTZdKhRNA2wgMtLLu8higjbn55T3rrJsZmQQ7KneL1bmJ6T+M3yte2QlfHsnjr3B
	uCZDuj5IGzyMCwLFddxBSlptTVv/IWl2I0oUAzJaOHGgLK0M0o+plsTS57sWcmaBo9mc1N//471
	VCaqlIYixzyfYIgG6Rp4y6GBCdcO1faMObUQA96no9kGkqq1DQpO5f29Bmu7xTLzs4peF/ZFi51
	9IrerbgCxCB4rGI96Z3o4UzYFc0GhlhG2QrxZrYzH5ESBc46yzbM+Qr1NDeafzHB+UuJ4ZfbuT7
	K7vMcNQ2huJ/fe+v2VEnfPRY8Vk7GQWZyAXsamBJfLvkbyiq6Bil+lD0vCpAx66gg2FDfhO92D6
	gLZBCOoUGZ+/ideVZMlrk+HOXVpooPe3hhANGREo8a0Gq0VWsh3vxsQHyGhvKglRfrZfZ/vOpOx
	qHTY5ojFGl04vHt/fPI9LCsTEguvN8x0aVr47rZ9mZCOyW89nvYpKGlQsuZ0yEfLNW2zXHa5fIg
	8qK2E4KcKqNCdv+lOM5kx74lzHavVBWLHeVxe/zL0zRAgolx/Pi/OOOoFnh4Zj+3y84vA1vfBAZ
	eLT7riFZQWm+aUH0VAM3K5b9+M8JQTTrl56XculfIpVItY+RrIhrf3CE8bQpLipt5hdgTTDWrf/
	ggmN+kYWvnsbUpPWeV1NfbXZwkpErsVo=
X-Received: by 2002:a05:620a:6606:b0:949:6775:470c with SMTP id af79cd13be357-94a8267e33amr1899478385a.9.1796736757851;
        Tue, 08 Dec 2026 05:32:37 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5180a5sm1176045285a.38.2026.12.08.05.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:32:37 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavJ6-00000003PUr-1QBI;
	Tue, 08 Dec 2026 09:32:36 -0400
Date: Tue, 8 Dec 2026 09:32:36 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261208133236.GU1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
 <20261207161507.GP1074888@ziepe.ca>
 <axfclvint6AYbKTb@FV6GYCPJ69>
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
In-Reply-To: <axfclvint6AYbKTb@FV6GYCPJ69>

On Tue, Dec 08, 2026 at 02:13:03PM +0100, Jiri Pirko wrote:
> Mon, Dec 07, 2026 at 05:15:07PM +0100, jgg@ziepe.ca wrote:
> >On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
> >> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> >> From: Jiri Pirko <jiri@nvidia.com>
> >> 
> >> [..]
> >> 
> >> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >> >  name rather than 'ccel').
> >> 
> >> I renamed "ccel" format to "tcg-event-log"
> >
> >I'm not sure this is fully best, tcg-event-log is a data format
> >
> >but ccel/acpi/dtrm are who created the log, and userspace does need to
> >know that, I think.
> >
> >Maybe tcg-event-logs is a new class and the format is the ccel ?
> 
> Does not sound good to me to have it as class. It is a format of data.
> CCEL/DTRM/etc is then kind of a "profile". Describes what is encoded
> within. I did asked Claude to do a little reasearch in this area, this
> is the result:
> 
> +---------------------+------------------------+-------------------+-----------+
> | Device              | Object                 | Format            | Profile   |
> +=====================+========================+===================+===========+
> | TDX guest           | firmware log, found    | tcg-event-log     | uefi-cc   |
> |                     | through ACPI CCEL      |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | Arm CCA realm       | firmware log, found    | tcg-event-log     | uefi-cc   |
> |                     | through ACPI CCEL      |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, UEFI       | firmware log, from     | tcg-event-log     | pc-client |
> | machine             | ACPI TPM2 or EFI       |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, Power      | firmware log, from     | tcg-event-log     | pc-client |
> | guest               | linux,sml-log          |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | SVSM vTPM, SEV-SNP  | firmware log           | tcg-event-log     | pc-client |
> | guest               |                        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 1.2             | firmware log, SHA-1    | tcg-event-log-1.2 | pc-client |
> |                     | only                   |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, after an   | DRTM log, from the TXT | tcg-event-log     | intel-txt |
> | Intel TXT launch    | heap                   |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, after an   | DRTM log               | tcg-event-log     | arm-drtm  |
> | Arm dynamic launch  |                        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, TCG D-RTM  | DRTM log, from the     | tcg-event-log     | tcg-drtm  |
> | platform            | ACPI DRTM table        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> 
> In future, there may be more formats to come, like tcg-cel-tlv,
> tcg-cel-json and others.
> 
> Note that one profile may be allicable to multiple formats.
> 
> Makes some sense?

I don't mind a 3rd classification enum, can probably use it elsewhere too

Jason
