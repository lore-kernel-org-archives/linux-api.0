Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602738;
	b=j+wLttF47yx+1CXmW39zFH3yyD4VDGKcI79B6dB359mvOEmX5lkPoKvm+jOOrNPsLKhT
	 r7Flc6VqF2VIZarpABXVvxiGxv1w/KkxLOpIrWAp1jzWIAR60+yDB7BRo6620GWrlukg5
	 T6nBB1Dcuh0r3sw7MPJqMRRdQ6tubZiTySAzoab/cXxlH3oexokqSLg3kl8xWJwAS0rL4
	 egCu8g4hDxrM5HR2FpIyDNPMBIMXP/Qq3gvRuhwwXyMLj3d/XkDheOtXeYKtclvfvv0Ac
	 SuKkXLFa/uat3JJahes60IKH9yTaVYfO9kWVYiTzSn8NRleBXFJpvoVcteN1WS5sMEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602738;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Subject:From:To:
	 Cc:Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sKILHskUcf0wBnvy5vaK1ekBLmjxcyq0xIz0bw2xdZ4=;
	b=17KEHBNVsUBA6TPA3vmLW6i/x3LjX2M3Bq6+U6/ImVkpUJcKM5Eeu964wYaCfDBmk8iL
	 QEKCG29ajDroIJaSXeOaQ6wT6+IGFmcWGyJJTxRzsSTeiL/cscewqFMkjY0KdvXHBq0QT
	 pR0USUGskVlnjCVx5PdHvldDzpq8bhfem/nyF6NG5LAbH537Ri8/83yS+8BtdWIl401kL
	 fBH3rAmaYzYUBSIk9pj9t41OgVumzTe5MlkvM2B+LlW/WUiMtoxFZR8828D6rGYMeoM3d
	 TdRCdp4rUM4YnrpcyCsZDnM7LxGQ2Ut55X5ecVYHrnqjaRZMKPAzCkbUo19tgffA+7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C15606A6A2;
	Fri, 18 Dec 2026 14:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C15606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jrTt03GxhzsTxm;
	Fri, 18 Dec 2026 22:04:24 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.157])
	by mail.maildlp.com (Postfix) with ESMTP id 2759840562;
	Fri, 18 Dec 2026 22:05:33 +0800 (CST)
Received: from [10.204.63.22] (unknown [10.204.63.22])
	by dep2_app1 (Coremail) with UTF8SMTPA id nRC2B0DmlOCYPSVruSsbAA--.22175S2;
	Fri, 18 Dec 2026 15:05:32 +0100 (CET)
Message-ID: <4a90aeaab09ff623384a55d81d9f156d9f9b25e2.camel@huaweicloud.com>
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
To: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org,
  kvm@vger.kernel.org, linux-doc@vger.kernel.org, jgg@ziepe.ca, 
 david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
 rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, 
 drdeeglaze@gmail.com, James.Bottomley@HansenPartnership.com, aik@amd.com, 
 jpiotrowski@nvidia.com, qinkun@google.com, pgonda@google.com,
 jic23@kernel.org,  alistair.francis@wdc.com, ankita@nvidia.com,
 suzuki.poulose@arm.com,  kas@kernel.org, rick.p.edgecombe@intel.com,
 elena.reshetova@intel.com,  dave.hansen@linux.intel.com,
 sathyanarayanan.kuppuswamy@linux.intel.com,  peter.fang@intel.com,
 jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
 aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
 sergii.dmytruk@3mdeb.com, linux-integrity@vger.kernel.org, GONG Ruiqi
 <gongruiqi1@huawei.com>
Date: Fri, 18 Dec 2026 15:05:09 +0100
In-Reply-To: <20261113160838.2512652-1-jiri@resnulli.us>
References: <20261113160838.2512652-1-jiri@resnulli.us>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1 
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:nRC2B0DmlOCYPSVruSsbAA--.22175S2
X-Coremail-Antispam: 1UD129KBjvAXoW3ZFy7tw4UZFW5GF48ZF4kCrg_yoW8WF48uo
	Z7Aw43u3929r17Ar4DCF1DAF15XFWDCFs7Jw4jqrn8Ga4aqFy5tayUXw1rZw12kF45KrWk
	Ja48Jw4UGws7Xas5n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUY27kC6x804xWl14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK
	8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4
	AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26r4j6r4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS
	14v26rWY6Fy7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWrXVW8
	Jr1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
	j6a0PUUUUU=
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQARDWskqn1V-AAAss

On Fri, 2026-11-13 at 17:08 +0100, Jiri Pirko wrote:
> From: Jiri Pirko <jiri@nvidia.com>
>=20
> Linux has several attestation interfaces, each tied to one technology.
> Extending a measurement takes device-specific flows for TPM, CCA, TDX
> and SEV, none of them discoverable, and requesting a signed quote takes
> another set, SPDM included. A new root of trust has no logical home
> short of squeezing it into tsm_report and tsm_mr: tsm_report covers
> reports alone, the MRs went to tsm_mr, and SPDM fits neither.

+ linux-integrity, Ruiqi

My first impression is that, while it is definitely nice to try to
generalize different mechanisms in one model, this process adds a lot
of complexity and makes the review more difficult.

I had a look at your full patch set, where you added a lot of logic
in IMA. It is really hard to separate what is needed from what is not
strictly necessary, like selecting the RoT in the IMA policy. Also,
the IMA measurement list, its securityfs interface and the kexec
carry-over move into the attestation journal, which is a significant
change for IMA that deserves a separate discussion. For example,
staging the measurements to user space is not supported with the
attestation journal, so the measurement list can only grow.

I also understand your final goal of allowing users to get the
evidence for attestation without having them understand the details
of each RoT. However, I'm not convinced that all that code needs to be
in the kernel.

First, a RoT needs to be registered very early, before IMA starts or
in general before the first measurement arrives. Requiring the core
to be built-in is not enough: the providers must be guaranteed to be
registered before IMA initializes too (tdx-guest can still be a
module). Currently, if the selected RoT is not registered yet, IMA
initialization fails.

I agree with the general idea that the RoT selection should be outside
IMA, but the framework should be really minimal: it should encompass
only the real RoTs, allow enumerating the PCRs and their banks, and
offer the PCR read/extend primitives. For now, it is fine that IMA
uses all the available RoTs without any selection, with the PCR
mapped to each RoT's register (like the UEFI CC PCR to MR mapping,
e.g. PCR 10 to RTMR2 on TDX). The ability of IMA to use all of them
indistinctly should be the precondition to move on to the rest.

IMA also requires PCR extends to stay fully synchronous and lean.
They must never be queued (that would violate the measure before load
paradigm), and nothing heavy should run in the measurement path: in
your series, every measurement allocates and copies an event per
subscriber while holding ima_extend_list_mutex.

Unmapped TPM algorithms (those without an enum hash_algo) must be
handled as well: currently, the core accepts only enum hash_algo
values, so such banks cannot be described.

The next step is the unified log. I understand the need to coordinate
PCR extends on shared PCRs, so that the log can be verified. But
coordination requires everyone to use the same interface, agree on the
log format, etc. That removes a lot of the current flexibility, and
every attestation solution probably already has its own mechanism to
achieve the same goal.

At first, I would aim instead at the much easier goal of maintaining
an ordered list of the RoT/PCR #/digests extended. A way to do that
without any change in user space could be to monitor PCR extends
through /dev/tpm and record the arguments in a linked list (just a
hint, we can discuss the method). This is feasible since the digests
of TPM2_PCR_Extend cannot be encrypted, and TPM2_PCR_Event returns the
per-bank digests in the response. For the other RoTs, PCR extends can
be intercepted in a similar way, at their native interface.

Each application can then still maintain its own event log, and a
user space collector gathers the logs from the various sources and
presents them in the right order to the requestor.

I think only maintaining the ordered list of RoT/PCR #/digests extended
should be in the kernel (along with an option to stage it to user
space, like IMA does now), and the rest should be moved to user space.

Thanks

Roberto

> This series adds a common attestation subsystem. Its goal is to support
> platform, TEE and device roots of trust through one model, including
> TPM2, TDX, SEV-SNP, Arm CCA, FIRME, Caliptra and PCI/TSM-backed
> devices, so that a program extends a register or asks for evidence
> without knowing the hardware behind it. This first series implements
> the common subsystem and a TDX provider. The native TDX interfaces,
> /dev/tdx_guest, tsm_report and tsm_mr, stay as they are.
>=20
> RFC v1 [1] posted this and CTLV as one patchset. For convenience, v2
> splits it in two, and this series applies on top of the CTLV series,
> posted alongside as
>=20
>   [PATCH RFC v2 00/15] ctlv: Add a schema-driven TLV uAPI for character d=
evices
>=20
> Each attestation device has a node, /dev/attestation/attestationN,
> that speaks CTLV: a request is checked against the family's schema and
> executed at once, rather than assembled through several files. The
> base family, ctlv-attestation, has what every provider shares, so a
> tool written against it works with any provider. TDX's family,
> ctlv-attestation-tdx, inherits it and adds no ops. It fills the base
> family's extension points: device-get's info with the TD's MRCONFIGID,
> MROWNER and MROWNERCONFIG, and evidence-vendor-format with the two TDX
> Quote formats.
>=20
> The base family's ops, as ctlvgen --signatures prints them, with the
> purpose of each:
>=20
>   # What the device supports, fixed for its life, and its family's fields=
.
>   device-get() ->
>       { caps: { evidence?: { objects[16]: { id, class, formats[4]?,
>                                             vendor-formats[4]?, max-lengt=
h,
>                                             challenge-lengths[8]?: { leng=
th?,
>                                                                      min-=
length?,
>                                                                      max-=
length? } } },
>                 mr?: { flags } }, info: device-info }
>=20
>   # Evidence: each object named, written to a blob the caller supplies,
>   # a signed one made by the call over the challenge.
>   evidence-get(challenge?, objects[16]: { id, data: out blob }) ->
>       { results[16]: { format?, vendor-format?, length }, mr-generation? =
}
>=20
>   # Describe every MR, or the one an ID names.
>   mr-get(id?) -> { items[]: { id, mr-desc } }
>=20
>   # One MR's values, a digest per bank, and the MR generation they
>   # reflect.
>   mr-read(id) -> { mr-generation, mr-values[hash-algo]: mr-value }
>=20
>   # Extend banks of one MR by the caller's digests.
>   mr-extend(id, mr-values[hash-algo]: mr-value) -> { mr-generation }
>=20
> An mr-desc is an MR's name, its banks, what it allows and its register
> index, and an mr-value one bank's hash algorithm and digest. The
> userspace ABI gives each op's request, reply, errors and access.
>=20
> On TDX, evidence-get returns the Quote over a 64-byte challenge,
> labelled a legacy or a DICE one, and, where ACPI describes it, the
> CCEL event log. The MRs are MRTD, which cannot be extended, and RTMR0
> to RTMR3, all SHA-384. With ctlvctl from the CTLV series and
> CTLV_SPEC_DIR pointing at Documentation/ctlv/specs, the simulator's
> output, rewritten for a TD, its lengths left out:
>=20
>   # The device and its family chain.
>   $ ctlvctl list
>   attestation/attestation0        ctlv/ctlv-attestation/ctlv-attestation-=
tdx
>=20
>   # What it supports.
>   $ ctlvctl exec attestation/attestation0 device-get
>   # device-get, 1 fragment, generation 0
>     device-get caps
>       device-get caps.evidence
>         device-get caps.evidence.objects
>           device-get caps.evidence.objects.id 0
>           device-get caps.evidence.objects.class signed
>           device-get caps.evidence.objects.vendor-formats quote
>           device-get caps.evidence.objects.vendor-formats quote-dice
>           device-get caps.evidence.objects.max-length 131048
>           device-get caps.evidence.objects.challenge-lengths
>             device-get caps.evidence.objects.challenge-lengths.length 64
>         device-get caps.evidence.objects
>           device-get caps.evidence.objects.id 1
>           device-get caps.evidence.objects.class event-log
>           device-get caps.evidence.objects.formats ccel
>           device-get caps.evidence.objects.max-length ...
>       device-get caps.mr
>         device-get caps.mr.flags extend
>     device-get info
>       device-info.mrconfigid hex:0000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000
>       device-info.mrowner hex:0000000000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000
>       device-info.mrownerconfig hex:0000000000000000000000000000000000000=
00000000000000000000000000000000000000000000000000000000000
>=20
>   # A Quote over a 64-byte nonce, written to quote.bin.
>   $ nonce=3D$(openssl rand -hex 64)
>   $ ctlvctl exec attestation/attestation0 evidence-get --json \
>           '{"challenge":"hex:'"$nonce"'",
>             "objects":[{"id":0,"data":{"file":"quote.bin"}}]}'
>   # evidence-get, 1 fragment, generation 0
>     mr-generation 0
>     evidence-get results
>       evidence-get results.vendor-format quote
>       evidence-get results.length ...
>=20
>   # Every MR.
>   $ ctlvctl exec attestation/attestation0 mr-get
>   # mr-get, 1 fragment, generation 0
>     mr-get items
>       mr-get items.id 0
>       mr-desc.name mrtd
>       mr-desc.supported-hash-algorithms HASH_ALGO_SHA384
>       mr-desc.caps 0
>     mr-get items
>       mr-get items.id 1
>       mr-desc.name rtmr0
>       mr-desc.supported-hash-algorithms HASH_ALGO_SHA384
>       mr-desc.register-index 0
>       mr-desc.caps extend
>     ...
>=20
>   # The value of RTMR0, MR 1.
>   $ ctlvctl exec attestation/attestation0 mr-read id=3D1
>   # mr-read, 1 fragment, generation 0
>     mr-generation 0
>     mr-values
>       mr-value.hash-algo HASH_ALGO_SHA384
>       mr-value.data hex:b57a300eac0c9b8593bafbadee812f8915456913c28010dab=
20d700446169bdd56e1af87ce94d66c8fd2d456b3e42826
>=20
>   # Extend RTMR3, MR 4, by a file's SHA-384 digest.
>   $ digest=3D$(sha384sum app.img | cut -d' ' -f1)
>   $ ctlvctl exec attestation/attestation0 mr-extend --json \
>           '{"id":4,"mr-values":[{"hash-algo":"HASH_ALGO_SHA384",
>                                  "data":"hex:'"$digest"'"}]}'
>   # mr-extend, 1 fragment, generation 0
>     mr-generation 1
>=20
> This series is the first part. The branch [2] has the whole work,
> building on it: CTLV's events, the MR journal with IMA as its first
> user, memfd and dma-buf evidence blobs, an mr-extend that hashes the
> caller's data, evidence acceptance and device security, a simulation
> provider, KUnit tests and selftests.
>=20
> The series adds 3480 lines:
>=20
>   attestation core, C               1340
>   generated files                    770
>   TDX provider, C                    470
>   docs                               462
>   family specifications              206
>   ABI snapshots                      170
>   registry, build                     62
>=20
> Changes since RFC v1, each patch listing its own:
>=20
> - Each evidence object has an ID, a class, signed or event-log, and
>   the formats it may have: from evidence-format for a layout a
>   standard defines, from evidence-vendor-format, whose values the
>   device's family gives, for a vendor's. A signed object lists the
>   challenge lengths it takes.
> - evidence-get names objects by ID, may omit the challenge, and takes
>   output blobs of any length, failing with the length one needs.
> - TDX labels each Quote, returns the CCEL log, and leaves the
>   TDREPORT to /dev/tdx_guest.
> - The MR journal and its notifications are left out, until IMA uses
>   the subsystem.
> - mr-extend may extend some of an MR's banks, and every MR can be
>   read.
> - mr-get, a query, describes every MR or the one its optional id
>   names, and mr-dump is gone.
> - Attestation has its own class and /dev/attestation/ nodes, and the
>   TDX provider is part of tdx-guest instead of a module of its own.
> - The specs are written as op trees and records, with a comment on
>   every item, and a userspace ABI document describes the family.
>=20
> The patches:
>=20
>   1      the base family's specification and generated files
>   2      the userspace ABI
>   3-5    the provider and instance core, the MRs, and the CTLV ops
>   6      how to write a provider
>   7      tdx-guest's native attestation service, for the provider
>   8-9    the TDX family's specification and implementation
>=20
> Note to reviewers: the uAPI, in 1 and 2, and the provider API, in 3
> and 6, matter most at this stage.
>=20
> [1] https://lore.kernel.org/all/20261015145053.3664509-1-jiri@resnulli.us=
/
> [2] https://github.com/jpirko/linux_mlxsw/commits/wip_attestation_all_2
>=20
> Jiri Pirko (9):
>   attestation: Add the base family specification and generated files
>   Documentation: attestation: Add userspace ABI
>   attestation: Prepare provider and instance core
>   attestation: Prepare measurement registers
>   attestation: Add CTLV operation handling
>   Documentation: attestation: Describe how to write a provider
>   tdx-guest: Expose the native attestation service API
>   attestation: Add the TDX family specification and generated files
>   attestation: Add the TDX family implementation
>=20
>  .../ctlv/abi/ctlv-attestation-tdx.yaml        |  21 +
>  Documentation/ctlv/abi/ctlv-attestation.yaml  | 147 +++++
>  Documentation/ctlv/abi/families.registry.yaml |   2 +
>  Documentation/ctlv/families.yaml              |   2 +
>  Documentation/ctlv/generated-files.yaml       |  14 +
>  .../ctlv/specs/ctlv-attestation-tdx.yaml      |  25 +
>  .../ctlv/specs/ctlv-attestation.yaml          | 181 +++++++
>  Documentation/driver-api/attestation.rst      |  99 ++++
>  Documentation/driver-api/index.rst            |   1 +
>  .../userspace-api/attestation-tdx.rst         |  59 +++
>  Documentation/userspace-api/attestation.rst   | 294 ++++++++++
>  Documentation/userspace-api/index.rst         |   1 +
>  Documentation/virt/coco/tdx-guest.rst         |   8 +
>  MAINTAINERS                                   |  13 +
>  drivers/Kconfig                               |   2 +
>  drivers/Makefile                              |   1 +
>  drivers/attestation/Kconfig                   |  16 +
>  drivers/attestation/Makefile                  |   5 +
>  drivers/attestation/core/core.c               | 500 ++++++++++++++++++
>  drivers/attestation/core/ctlv.c               | 499 +++++++++++++++++
>  drivers/attestation/core/internal.h           |  34 ++
>  drivers/attestation/core/mr.c                 |  64 +++
>  .../generated/ctlv_attestation_gen.c          | 179 +++++++
>  .../generated/ctlv_attestation_gen.h          | 204 +++++++
>  drivers/virt/coco/tdx-guest/Kconfig           |   4 +-
>  drivers/virt/coco/tdx-guest/Makefile          |   6 +
>  drivers/virt/coco/tdx-guest/attestation.c     | 313 +++++++++++
>  .../coco/tdx-guest/ctlv_attestation_tdx_gen.c |  65 +++
>  .../coco/tdx-guest/ctlv_attestation_tdx_gen.h |  44 ++
>  drivers/virt/coco/tdx-guest/internal.h        |  48 ++
>  .../coco/tdx-guest/{tdx-guest.c =3D> main.c}    | 137 ++++-
>  include/linux/attestation.h                   | 243 +++++++++
>  include/uapi/ctlv/ctlv_attestation_gen.h      | 234 ++++++++
>  include/uapi/ctlv/ctlv_attestation_tdx_gen.h  |  42 ++
>  include/uapi/ctlv/ctlv_families_gen.h         |   2 +
>  35 files changed, 3480 insertions(+), 29 deletions(-)
>  create mode 100644 Documentation/ctlv/abi/ctlv-attestation-tdx.yaml
>  create mode 100644 Documentation/ctlv/abi/ctlv-attestation.yaml
>  create mode 100644 Documentation/ctlv/specs/ctlv-attestation-tdx.yaml
>  create mode 100644 Documentation/ctlv/specs/ctlv-attestation.yaml
>  create mode 100644 Documentation/driver-api/attestation.rst
>  create mode 100644 Documentation/userspace-api/attestation-tdx.rst
>  create mode 100644 Documentation/userspace-api/attestation.rst
>  create mode 100644 drivers/attestation/Kconfig
>  create mode 100644 drivers/attestation/Makefile
>  create mode 100644 drivers/attestation/core/core.c
>  create mode 100644 drivers/attestation/core/ctlv.c
>  create mode 100644 drivers/attestation/core/internal.h
>  create mode 100644 drivers/attestation/core/mr.c
>  create mode 100644 drivers/attestation/generated/ctlv_attestation_gen.c
>  create mode 100644 drivers/attestation/generated/ctlv_attestation_gen.h
>  create mode 100644 drivers/virt/coco/tdx-guest/attestation.c
>  create mode 100644 drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.=
c
>  create mode 100644 drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.=
h
>  create mode 100644 drivers/virt/coco/tdx-guest/internal.h
>  rename drivers/virt/coco/tdx-guest/{tdx-guest.c =3D> main.c} (79%)
>  create mode 100644 include/linux/attestation.h
>  create mode 100644 include/uapi/ctlv/ctlv_attestation_gen.h
>  create mode 100644 include/uapi/ctlv/ctlv_attestation_tdx_gen.h
>=20

