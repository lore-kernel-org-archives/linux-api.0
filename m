Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735596;
	b=ZpVZCLkjoQPsr2BhwxfTLC2+ZzMshPpG5baqMD3ZRrcyIa+6xEh9h2DB3pfqdo+5KZJJ
	 8feaMzWKG85oMR1tO5xQ0cEsG/SuNjzSvI7EKd1S3vzWApMt2QH+G1SgLk0WPrPwbWDwa
	 14b8nWwdn/AQeBoGL819ywCbduzAVWaO5I4yS1WCGrOzVjNZRUv4nzqqutaB/h+6jkdE8
	 GC5esaWq4w4AE+UCDyuNGmQTdpopy3dhF7C2hz5DWq/SL3r5BJGRRqe/0p6odMcjZXMnW
	 OP4b08hmadKVP6RVf/BnEmYbFM+UlM+DCpj2TOvtus7NmbwsW8y5ALIkVBuTcMguItQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
	b=Ifz2p/FrG/ArL3K/0s46FKx01kFWxulAIGxwjzezTF/X6IYOGjGugHranPSIfR/FUgER
	 Id+8i9vVOaKk+v3kkz/6Rrz23QuLFTQdhnDOGXLNP20K+RR73ZuFL79IkMxuVvyGmsY/H
	 zsDpZY7gUkQsK2yiU7t1sgiz8tbMF6dcjazWOLx/BnsUjccoWnrPdNOYotnwVLlNN7evo
	 nWT2uV2+PKidJbRgDOEa0gHV+w8ZnkxeMWGJoUfQxaiOjl9KYAf1XYaAIiENUTY08jYuN
	 xqHII9SIcB7opRqtFDN6aD0A8iQGVNUZgQ4hDsm2Iin3QZWysa5XPAx74zPKRYAGflA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="ki9EJrr/";
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40594606A333
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 13:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40594606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ki9EJrr/
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so5393283e87.1
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 05:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796735589; x=1797340389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
        b=ki9EJrr/TzV3JTbbS+QQELYYTCjcIwiYeQuucdd5tIvzF8GPY5SnpqpqpDy1PY0KeU
         Ks6D+jwk+a9WLytlnJQMEUBhyDLHLzsJrK4hcOnRFrabO8KkH/s+GiAwcQVXE6nrqe6w
         qe++CCW86/XuFS76k+E9hq2tP+Pj+II0aq5KFVnsmGzaqpQb582WlUs57G7RwMsk4eTt
         s0NbkiWxZWDZPEDBgCKN+aEWw/34ubzPF8roZI+33oaAiZgQrRnynQCEVviQKKyiM/U2
         V7d/uJsCLp7qWtSagcm5QSeXl9Bbil+VX4p6QMJ0pIwIYEWNvf/292JUTy/mTZhF6NKJ
         YWTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735589; x=1797340389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
        b=eEQrlqtGMahD6jD9l78GN0SHZo/S38aC0jSie4QLZbEspPqMgocffKQmUokBW/xt76
         935LEBjqGrh8qEfyLkhbasNgYrM/vUTu0FQGL04AueJpNOijHTlrzh57MS5ea7CtH82j
         TYHwOT+nqdeOaTj0EfoBd1xDTXnnWCVYPM8r+Br7SJszAFg8CH6wVc412DRvN5N2Ahh1
         q8oFjUiKegDc+9jz0DMInbLRHWUb7Lt2Yuc1u6UBx9ZT9GcNRusYd7yAdqdBxh14b7+k
         POUkbNuXdhNUO9GyjNvC0VK/2Bxes4xF/e6htJBsWylT5I4USzYnWyMbYPbp/sBFedSn
         xbCA==
X-Forwarded-Encrypted: i=1; AL+hErGwzQdCj0JDtuSW//ySnqBfu1v1wnfXEx0gpxRUQkOZ3m6UWk1F7Oxku1vIjrnufRsRTmF4DCd/3dQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMz5D4AuDwV0lWUsWNmvwKJU4IkEltV0QoUlhGztqXmacScTO2
	d0jB7aNnEREsqjPocf7eAwIE5r80Ut83xNcTrXuHBLNWvoZDkB9wtbnv/LGmiN7hZL8=
X-Gm-Gg: AZFdTZellhOAqXZ5q4InGHis/9VrpvDr6+Jc+cWcWl+6UMd/4wu6r18flqugysVe+tv
	4+3dt+S97bDsSov9a2dyR7T1n8iEiIyTHQ9ZZK+tuPZHIZfEsf90LZLZ1Tyay8tnSpv1ZU01sNc
	E/caMno8W6gzpWSTpZmqIB/cOaF5YHwunMrLsuenvcnTvCGqdt/b/Byi4pPOk/LrckdS7RaRUVe
	++PQ+tWLW5S3uyH/kts4UoAqT7+ROAH8YHAeYXlWlLWRi13Qcy23q1OexLRCucj0sKE1G4R+hVB
	vN+yAaLaSD9rh/1DFLU9fLlHrPPhVN4PSHkIHjznx9KYhW5o2N4d9pH6XOirA0Tr9i3Fsof4Yio
	gG67gB17mxpCgXTYOY1PNMjHPk6x2lRZgJsAqaDxQ/IsjuxBBEW7+CpHBEXqeURhgyOclywWUj4
	1OnnrfWoNh/H06MzmLwXio9FZMx4itrLtWF4nQEavMTYC4p4y3ecSdP8WxKSC3HgQHnsrdtu0ZO
	Q2vwb/SPQbR9t0Z/S/Uvk5qA6Ax6e73GPSuygMqciH1HbXuSZ+x+c5hgMd86hdVKLXMrLy2O1UY
	vdtHa2iPMR/Mo0ZCq+mKv6/BrJUC9GNOKBgz1Hs=
X-Received: by 2002:a05:6512:3a86:b0:5c3:a845:c32c with SMTP id 2adb3069b0e04-5c3a845c502mr710922e87.65.1796735589043;
        Tue, 08 Dec 2026 05:13:09 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c38fa28752sm2573430e87.76.2026.12.08.05.13.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:08 -0800 (PST)
Date: Tue, 8 Dec 2026 14:13:03 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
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
Message-ID: <axfclvint6AYbKTb@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
 <20261207161507.GP1074888@ziepe.ca>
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
In-Reply-To: <20261207161507.GP1074888@ziepe.ca>

Mon, Dec 07, 2026 at 05:15:07PM +0100, jgg@ziepe.ca wrote:
>On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
>> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> >> From: Jiri Pirko <jiri@nvidia.com>
>> 
>> [..]
>> 
>> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
>> >  name rather than 'ccel').
>> 
>> I renamed "ccel" format to "tcg-event-log"
>
>I'm not sure this is fully best, tcg-event-log is a data format
>
>but ccel/acpi/dtrm are who created the log, and userspace does need to
>know that, I think.
>
>Maybe tcg-event-logs is a new class and the format is the ccel ?

Does not sound good to me to have it as class. It is a format of data.
CCEL/DTRM/etc is then kind of a "profile". Describes what is encoded
within. I did asked Claude to do a little reasearch in this area, this
is the result:

+---------------------+------------------------+-------------------+-----------+
| Device              | Object                 | Format            | Profile   |
+=====================+========================+===================+===========+
| TDX guest           | firmware log, found    | tcg-event-log     | uefi-cc   |
|                     | through ACPI CCEL      |                   |           |
+---------------------+------------------------+-------------------+-----------+
| Arm CCA realm       | firmware log, found    | tcg-event-log     | uefi-cc   |
|                     | through ACPI CCEL      |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, UEFI       | firmware log, from     | tcg-event-log     | pc-client |
| machine             | ACPI TPM2 or EFI       |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, Power      | firmware log, from     | tcg-event-log     | pc-client |
| guest               | linux,sml-log          |                   |           |
+---------------------+------------------------+-------------------+-----------+
| SVSM vTPM, SEV-SNP  | firmware log           | tcg-event-log     | pc-client |
| guest               |                        |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 1.2             | firmware log, SHA-1    | tcg-event-log-1.2 | pc-client |
|                     | only                   |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, after an   | DRTM log, from the TXT | tcg-event-log     | intel-txt |
| Intel TXT launch    | heap                   |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, after an   | DRTM log               | tcg-event-log     | arm-drtm  |
| Arm dynamic launch  |                        |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, TCG D-RTM  | DRTM log, from the     | tcg-event-log     | tcg-drtm  |
| platform            | ACPI DRTM table        |                   |           |
+---------------------+------------------------+-------------------+-----------+

In future, there may be more formats to come, like tcg-cel-tlv,
tcg-cel-json and others.

Note that one profile may be allicable to multiple formats.

Makes some sense?
