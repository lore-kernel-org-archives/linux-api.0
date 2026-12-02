Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796226448;
	b=gNaqOkiBsQ8tUleB9tuwk6XSImGKmpVIdHMvm9E1hLfmAuzrRYZrV3CcgjgXloQRzw78
	 j1BS6EiXli+18QXRUbs2DIOLioT/rarbrEnG8CM8fjFCW6CUmMo8rnreYt3Gp9f9vg3qM
	 I+6sq9FhygFcu7xASSOTrvvRLHTGhqth9iEQCcc87OWUcsPuOcJVtHpy6k+CO0ZlA86BR
	 HLmOw0YgHFbN+gaYxrj5O4sJP386SJB8v7mDpGuC//6C+L7HnRXCQI6S/Q1SDls/IiH7I
	 hWMbeZzMrpg5hQtmTI+VrJAQeTyggU4NDdh/0DlqPEuvHmnN4Pp81pXYYUR29DAcX8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226448;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cawlklGJJUG8Zsy+g6X+3857MdpWAoyYfGgGUHuvu9c=;
	b=rEria1BmJv4D8/Oj0xwtciI2R8B19coQqLKTng7QVPn7eElymw0+PZE6UrFzUu4EejQf
	 9yU948FtqyD/+l/dVoN+agpiVRicVCCq4kB+jMcNYcLq26nwZLdfunCWKrJ6eYlKrSFVf
	 rGiYyX3VKLzPF7MDh/HbzNtJNX8XP9HNE4ilIyMHo0Tp4AXLAmwiJTYohkStGMJBF2xdB
	 F6A7mJdmMn1qd355EQ2hMYW8VdoytHRooeUNUCoXslwJrnZ+ZQ93zf+u1ATzUR2Q+YdkQ
	 guT07q5ncX/0yySdKQzWQnXw9GSiftgeJWUpaY+0N/Ci90gp/vN18Jj4ryhaS5oKxPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L3NgOBep;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.59
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010059.outbound.protection.outlook.com [52.101.85.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC8D606A325;
	Wed,  2 Dec 2026 15:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC8D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L3NgOBep
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CfbhGJd5v75UswTSifEFrvOhX58H9K7ddlf9Po1wwGXASSywS0j7IRkfpiOFCi7pfz7JRkkKbNz29aVrK3s6IlgpBijWlCiX9nY+Nr1T14zul/lMccR7fyKZBwK/eTPoce4IpLkAbicGTqRwkdFDzqI8WbJqS7wJoXz/hxosIABi/WVgW/3ADUeV50fCxI1SLTgb5m4cz2Pey8MXJcXWg8ZhRW4MImbk9ZB3RQYs02QakT9ax+317biMSq1nzULMxCdkf60iiWn4+YmVUGYow76+KQUDIZB41k9AFs+2SHv9NoTrdAibC5dP8agQVI7ZfsA/P0SB6GORjFwuNYNawA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cawlklGJJUG8Zsy+g6X+3857MdpWAoyYfGgGUHuvu9c=;
 b=GSxd/kZyhwkpvjG15a7TwXvS6Hbw9QkQGPOkXenBDVUHKZaGIK9aTzZ9NufAUfPChDCNPsxLP4HbEKCFSj/8ppIQNOL9iI0ZSupzeC0AmVDpyWFmqXdHu97QWAIL2Z0Hgz2decv5I5x4euIVnNQhtskA2gt5JvnRH5lGM993IT3VYvQHYBolwdRPqiwo6PUpueZfJ01MHb4xykvlqPrq6I9Lp7Fl+1xKIUpsViW/GTv4t1eEut98dtUpR4IHqXDeBF5CXDUEpd12mBC8nJIuy6YcVclrFdF1G29VM+Br0OLYC/dMU+rXjND/NNNM/9mUP8EbGCCAq6tu1zFgpAPkrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cawlklGJJUG8Zsy+g6X+3857MdpWAoyYfGgGUHuvu9c=;
 b=L3NgOBepmzMuiMtDm6Z6iuaWjJIDyKAAOCiVi61Qn7/QlOFbCBFCiKyeix+r4uAr9teM+28i8Da6KmLg942vY9+Ekmj6xSJzOduypo0cZozt8MlWyeUo7nXSpxMPUntWHIKDQOehUSBc7SkEi6p+QXm3wiXeGnS6x70WlNcOl3bWtx26GI4F5i2vp8SL0O8tH1HTlS2Hjz6/YvFflDBL++o2s4QystHcfsTuFL+5vhd5o1AJukrlbsUT99DpgySuwbNAR7cePHN5D+rs0KiKb6BnNFymekclqbbCrO/Ir5/MhLYv+8suoEYIOp5ontPJF4GGDvreb6bE05pzvGfgjQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS0PR12MB999266.namprd12.prod.outlook.com
 (2603:10b6:8:426::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:47:17 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:47:17 +0000
Date: Wed, 2 Dec 2026 11:47:16 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <20261202154716.GE868208@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axA7fTsB1rH6V9WC@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axA7fTsB1rH6V9WC@kernel.org>
X-ClientProxiedBy: YT3PR01CA0149.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:83::35) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS0PR12MB999266:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f62fadb-db72-4bf7-c549-08df508b8aef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	L4jSfRbJlHJzidD/D8nWk8/sFjGSl29MMAT4MYDL6iOgTi2HCSKojH1SGBZj/WOuHReKlsgwh1M36+IHo66BaPfDdgjAyRYn7TD9fB+E/1U025Uiea4ZfVbKz+nQQ5/RuU70IWHknPSms92PTVeLAh1E9iCs8OlQCWDL/WMH5bg+d5Q77ldVBtTko2pNgwXRdr3itrPtU8eoBYLkhT2tG7wGNEsbXXsiljjdBUeCrJL5FQPS6Hc4e56wVn7gE1cskIgTgdIy/pXcWPQs9+ILvGc2JPCdBBo/FIVeS08CYCHShzg+tLEKlWhnATOPBgqugqh6K4K0VDaSkXtUQywxMwerl4Dt6Tzsu/Tz9cEu2OmeSYJpmPQ/E1x+Qdw39A4me6vXut5k2LUyoU6wrzxuKlEbSxPfn3vmGOwgn0azbOWHvt22RRIAVeYb+CvBwPh/SX3WQNDCA3QR5j2m8ltIhuUhuCK3ulJVvYo/0HNXsR+9KwUvGGe4I2Kbo8ejza86Nx8B0+OGtF7eORa+aE+HI+QzHSuqClZMfOqFA5VENKM1QWrrIsF+hmSouiXibi83qH4YuWbqC7/L6cKl8hu6mTHFZfed+kUytyq+9uoCF99pQhLZ/Dx0Fduk6NtaigJ9Y02KfjotlHAPXjyb4fRJAaqfIbNVy+LP5pOYyXuKiZM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?e02pIvcEQLQCqN+BZWrmt443jVIideoI71No/D/d/CLpYefn581n9VzXQa0r?=
 =?us-ascii?Q?tbYRYzg/Wn5cv9mA2osodvInKBlwDwbR3TBL9s7B/jLZzPKZXHCsydqKABks?=
 =?us-ascii?Q?9P9IedVLnH2UD6n3ItboQ+81q8t0JUgXoXvHfYc5phwSboHduZzDOjP/TqlY?=
 =?us-ascii?Q?4j3dcqoZpeus2tfChNkHl2zbSy/V4BMV4A3EIfhJ1flNK9HocbaehL+QdjCP?=
 =?us-ascii?Q?TC8i3/pbSurkiDmZaGc6/n8zG0JaN+yYm9NxxWFoCIX6wCs2CnBHtw5/nyYm?=
 =?us-ascii?Q?8F9Iz+eHfOnlizKk8Ap/QJb5/kTjc1vrbGIF7lvUNIqrWIuqtFYHa21qV0Vl?=
 =?us-ascii?Q?CoJiQe0QFjP+Bt6Ro8gdxZRDl4wzJgTgc8g2A6/QuJvyMF/sFbErAnvon/7m?=
 =?us-ascii?Q?SGvImgxIZIIzVEdGDdKlm1qr2poIlcRvsKXAf1rpFzEtgKyRzu2F8iMNLomc?=
 =?us-ascii?Q?czvQEw7581Iii/nY6aHTlN3K7MqmFvl8OVDXQE4xvN82xTNDAdnzHKbBYIi1?=
 =?us-ascii?Q?Vu6nWGtR/djVuiU9oQaqK44clLupvyALDcB8u5oGoxYB+8YQtHwbC2yMY3YS?=
 =?us-ascii?Q?j5BD1AVlJNlIcPBi6dfqh+aXD86lSv7RTbi3DrzSN7njqgrPo2Ty2h6oKfeH?=
 =?us-ascii?Q?4tvHDLWwe051uY2zeEKwUdHmHWHfts94MhUYcZknPTBGhmDHGTyyYGGVPSTi?=
 =?us-ascii?Q?Ft74Ge77uAXXjRMWOqkG/hjIYRQMqkEq3wh8ks+P47qEWx0SGM701AuI3F7x?=
 =?us-ascii?Q?agQaWF9q5lnmsi5vb3YOyxltlBMH3WhNc6bSEujcitDuuBmY+QoDNai8IwBb?=
 =?us-ascii?Q?f7AJiY04+yKE5cfH10MXgAWsRgiSoS9VBwG1oZ20l5PatNxut9GQs3UYEXJu?=
 =?us-ascii?Q?k9yhKJ2thqXeuM7lnUDGErSCUtDv9SHKejgmugpd/KEhyvUvYAlvgI2rCNao?=
 =?us-ascii?Q?0X8ixk0biXk8TSLrr+vAuDSZiN+V9cx87UJN4USRgvjB5N5TxgvMlfzW3ouu?=
 =?us-ascii?Q?GueZb354H5UN2FlpEvNJI9D67X/mwYz4miAo6EI/itixsyEbJn7G5I6/6GC9?=
 =?us-ascii?Q?LAHs/CXceYA/6KEjDF+3++PXzEuRAwA1ZAmfua+K/McAqh0pFu4/L3cwrzCs?=
 =?us-ascii?Q?0g9O34Lh/uh2B1tNnIzgFXUMNLzQR5TecP7Q3CJDE2WufssxDwUPfu3TF3Aj?=
 =?us-ascii?Q?JCytUJ7BQywJudV+K7etbyObFBm+1V6KrxmStp9BSSlPdSVboqtOOPlP8Cge?=
 =?us-ascii?Q?iT3uRthCl9pR0m4gqrhjI+Qu6WlXomo1S8tEygS1sUfc7a1dNt++7aFnfIwS?=
 =?us-ascii?Q?VcNKu+4o7DZM7KsnAereuYs4Rr+D6yXTRF9R4kdogMgWnf0aIUz2DgkbxsAf?=
 =?us-ascii?Q?otqqwjrXlPArlRwfntQT7jLoWsszzA0qhzzRaNrzL/rGOELlmSTFU/QOwLT9?=
 =?us-ascii?Q?js2Aei5OYH/9sr/jqf7FS9xuK2MWyr1acImLNWkui6gVZ4ulX31O+8+gk9vk?=
 =?us-ascii?Q?cQ2H2ISlTIbtm0iykz0T1zoBAOi9pMsGpADYwBDj+FogDoBERlK7oDL97d1Q?=
 =?us-ascii?Q?rcwiMA+mZC9bEDGJury7dbxcKdBGCQzj/9/6RUtUxn3oaM3E9IbMBObjW61F?=
 =?us-ascii?Q?u0tuAx5BBq/MsCORjQmA7QS2ZHgmBigBLFhOTnnkLALGG5jeRT5+5QCOSYLx?=
 =?us-ascii?Q?C5fxXg/yMNqE4FHDxnSjrEtirBExJuOfwh0RNnkoIwwJ/0+8?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f62fadb-db72-4bf7-c549-08df508b8aef
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:47:17.2878
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x7pmLwwi419liRQ0kWVOea/V+NMC8CokZJGvmkl6nS6SLv3oG1Oom8GJwYf6Kfix
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999266

On Wed, Dec 02, 2026 at 05:38:37PM +0200, Jarkko Sakkinen wrote:
> What does provider need to provide dissected into pieces at
> apples/oranges abstraction level? ;-) Assets could be e.g., machine
> certificates, event logs (signed probably?), attestation keys,
> endorsement certificates, encrypted credentials (e.g.,
> TPM2_ActivateCredential).

This is a question we need to answer..

One of my big use cases is that a collection agent like systemd-report
can have a hope of working agnostically without knowing details of the
ROT.

It should be able to list all the unsigned evidence, dump it with the
kernel's labels, pick a signed evidence and use that to sign the
entire collected data report it sends to the verifier.

So, check what systemd-report needs to collect to give to a verifier
to evaluate a TPM quote and that is a very good starting point.

From there we would want to see some well established cross-ROT
topics, like maybe sealing?

For TPM it might be interesting to explore passing the raw TPM
commands like tpmrm does in a structured way to give a one stop shop
for the interface.

Then locality perhaps, IDK what we need to do there in userspace, but
with DRTM we need to be able to use locality 2..

> Unless you got TPM2 covered I could probably write a provider within
> hours when I sit down and do it (even without AI) as long as I
> know what it needs to output. It's not a big stretch  and then
> it is easier to review the patch set overall.

Yeah, exactly, it does not seem like a stretch.

At this point I think it is helpful to draft some YAML files that we
can look at. The main goal at this moment is to be confident in the
uAPI design

I'd like to see a draft YAML for AMD also since it is so complicated

And I'm hoping to work on SPDM today.

Jason
