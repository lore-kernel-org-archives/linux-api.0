Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081162;
	b=u6GnWUa9uR/eqI2cHKmUQ1CJmMvL4fdVfKnXl7arUWuhzominGl8n6UgzVJqcNOwUxsD
	 BIzpxGZG0kGWUY9W7GcsUP2TcICL/nLwDPScY3iqOCirbw3CereBpz1IW2bI9KtdiHA9f
	 dX2/RlU8UI1zpGgVx7AnQxDnzQ+bV7w4aI0FKx2cVFGN/sWpihLCgKaMxC+oJTV7+3Oj3
	 /vLi905aW9xF3GRw4wyJwSwQjEgUqBvIaZf9F03EYMx/kkzkEMXKy0pPMyq23EvC9HlGf
	 NMFP5/KjG5UBdTK8fP4kEuQVsbYGvXNfxf0MaxS3xlrnDW6qe3t+2P/SthyGH1S6FaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
	b=eKLPT7fDi9VFeX68mYnf5fdDoUBAR6Y4dc3kmvT2Y09RIlDB56CHhAcyjVrRA+HQWL33
	 aM6rQ3z0Hf/tzZi55QFdPtDwJYm9L0V9bfyiBpl2lzqt7s0QQtRiFWihgnYkZAI7VqcSt
	 58krxoRZgvMiYVMXKmCed9Mc3vpkN7ou/JQDD3LdJThqU1qLPTlRhQKUvaPlzZgmBAkNb
	 fn/AM0BC49kQvXqxKPAP7meAFi0bWIO/rrh255b3xLDbPCliB6/ddU6ouosGwPRgq3lRk
	 eHwpvPiefTxadDMpx+fUy9xsA9LP8U/6r5v1vQMEnD9+M76SkP0sVfH62lLElGB+geg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=aNWWHD18;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57631606A327
	for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 13:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57631606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=aNWWHD18
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so2398458e87.1
        for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 05:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081159; x=1797685959; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=aNWWHD18KByeoGvPWLDwoWjZVq4FAyJLvKoa0ZbuIDJd9QXs0xoiHZaZkUVsAeVrCk
         baPt54fjjdJMcGxgpD5upZASXmZczDPeBAC+zcWvakfvFXIt2cO8JN1zJLvxqCatAqx8
         ojvSSUyizdpf5mtCjiCW+sFMWvWq13H6DhSwPlZaU2N2TgSREOWU5O8GVzXWKqbUHUWm
         zPPV+YrDPenZT7k1RUNRi6HxhKGMtOYCmLHKSpS69bKgD14fAZwVI3o/iDcXCMDFrq9C
         eIWOQ2zBnR1x1/9nZkStB8D9tkd31X1UaE2TFpxqFizOYHcVCyTpQ2DWMv71KXu9voML
         LiVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081159; x=1797685959;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=uTRw0D+tsmkTS1cKLF4P7eL3Z60aI6uxKSWEHVVSp1SN4+1I/1Yz+jFLvtKVS5Ec6N
         /PaSO/+ODa3yFvJvFVjH6+rBzCZ8hp4pipY4TrgWuY2BOjV2EbMOqA4SHCGLh+ukt2XX
         rB9/jS+FPP7JxjELM/vF6Ni9rTo3Z5ZMKzeFY7xb6j5TI6EV7GxBK8+tLRzF4anDxfY3
         uYXanjo6dJcox4X+ZI6M18OYhRQ2i8rBgyd13cXgQkf7sOTlhsr8uIyl2pnnpIjOy6zh
         a4KMqjBLtfulp74rLBec6GxyxMEIEd4qEK9D8OCsQqI8rNgYWyDtGALyTSxjIg8TWO6L
         PDMg==
X-Forwarded-Encrypted: i=1; AL+hErFcF4Y3YOH2VPm8QdCiE94G2n+N44uj0Qg+ATgQgXULzeHzV2TxdU2Oz2F/fEeAH1bfI8CmeASC3dI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyTlq1kg5nxHcH6lFQrkz7FbPpycq2L4eZuY4b4lm37vhFxTGp
	OmLrjthfBfDHUQVP5u5bu9Al1SplUmUXC7hHq8SxGaucR4NNy4vdtRZgmEDbdbbBNT0=
X-Gm-Gg: AZFdTZfvMXEkNFVVWM5FZs5kgrHCZeoCGY+zlhzOaFVcgyDPEJFB0csJBC0BA/cPD3p
	oIlqT4/jdP+ypq6Kon26RP3bC5Zg3/BjaC2y56nK2EHs8DzNTyEiaLffOrnkRyjlzP8P4t3t+jW
	EnK7iUUrqSQf+uja84qOq8V0629zZJT5TtQpQLNh+QswiL/zZ1yfjiDBOLf3UvdZogSYKSpoUD1
	I+fZ0kIljJR8U8cOCU5s3fvjgB95Z56qlepeTrOKKiTWMRbuB11BykagAg0L6REzX9VovkTC37h
	mUxw8LbNmowZy8lS9k7e716yeOAPdiA/NCaIFcCp4K6mzRzEb7PJLIJpYVCyQdheYzO5zSGHLXc
	bO91RIkuOPZ1OMc+TnXm5L8GB21kRm12PQhW32kXYCaB5TtFmqREZtJ7Xkh5Zt05u+cV8GFfJaj
	MnO5X/wml/xSdMaEpz/ZhN/hSemxSpQ7BpiBDm9azR61plwEuVR2hn/j88kZ6NUhBOxRl9ucfIj
	OD7wUwfUrQAexaRixSEvC/zxje3aYC1CyE4utTZkOl8vI/yJM32i5GwbjKM4nbRCt/WqU5wheXf
	ktinFibGBroM+VyHeCe6T53WFNyUm9yXUpCHYnjNqHhJtVoyYJxcXLm0kWk=
X-Received: by 2002:a05:6512:2c90:b0:5c3:9bb4:a30e with SMTP id 2adb3069b0e04-5c51897fae4mr254251e87.56.1797081159190;
        Sat, 12 Dec 2026 05:12:39 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fc1sm85925e87.22.2026.12.12.05.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:12:38 -0800 (PST)
Date: Sat, 12 Dec 2026 14:12:34 +0100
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
Message-ID: <ax1HvTr0trz-nl5X@FV6GYCPJ69>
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

[..]

>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?

[..]

>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

I checked this a bit more, the posted series only has the reply side.
The request side is in the branch the cover letter links, in a patch
that comes after both series:

  ctlv: Add request-side extension reads
  https://github.com/jpirko/linux_mlxsw/commit/73fc6f5754fbac15a5f782da5798ddbc5dfbdd5a

It adds ctlv_ext_read(). The family that declares the point passes it
the record it selected from the request, and each family that fills
the point gets a generated _read() callback, next to _fill(), with the
cursor rebound to its own fields. That is the schema selection you ask
for.

The test family in that branch has both ends. ctlv-test declares the
point, and in drivers/ctlv/tests/ctlv_test.c does:

    ctlv_test_echo_values_extension_get(&extension, request);
    ctlv_ext_read(ctx, &extension);

ctlv-test-child fills it, and reads its field in
ctlv_test_child_extension_point_read() in ctlv_test_child.c:

    if (!ctlv_test_child_extension_point_extra_present(record))
        return;
    [..] ctlv_test_child_extension_point_extra_get(record) [..]

So for you, evidence-get calls ctlv_ext_read() on the parameters
record, and the SPDM family reads device-session-id and slot in its
evidence-parameters _read() callback.

Both callbacks are generated for every point a family fills, so the
one a point does not need is an empty function, as the TDX family's
_read() is in that branch.
