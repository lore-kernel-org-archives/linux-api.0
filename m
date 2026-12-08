Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750198;
	b=sk83cOu+hpcNcNhX4JQKl0B1kYVDFDaJg87w1eraAT1YG/73WwZMTPf+THV/7It5RTlg
	 92XN6pMutsQV8SPQKRoGW/1T55YKzWMSo+goMsic4WEbFbtTq3G/egcOTo9XUcWuG6NDB
	 /ZfBw4Aq6oJOcctRnT9cabXNXScjO8fZ6ck2DMjtepX/CZazLtKaNfar01GRWzlZlWezi
	 21P+QpBfoXYwlqjFQQphttsADrWPw1cUiERyUhwFK2oTjG7Jmca2CUuRJyEH6nhQxzzRv
	 pFByM2uMtxmmUGeh4MidDXa6onw+Nm6U5hb+MD7L3qGg1etfIa7teaEUzbHyHeQa1rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750198;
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
	bh=+8t3dKui7WogdvLp6sDsVt5grhRO4VnGrXq/4dL8qkQ=;
	b=UBQfoJAzAV58AZQZiNhW8uWnx2L0mzuMmhs0GUjGBMwVVWQnlRlPc8xSRnQ5nzTC0m9N
	 C6FgSh4jPAAR5qnqeeykHlECZOadGNOJpicivASpx+YMkr3GKpl0OpeZCkJ40u8lzptt6
	 UswlG6uudTBjogJn5uePLRsqkCKbgmzgfORcrRPwnmD8dshJnYNxaUxfXhGcDQ3h6wt6a
	 +V4zl7IpXUqiaSgJ9H7TjSc0dDHAq+hErT4y7e3r9PZFWHVmuYzRNgkuxRpGl4H38e9lF
	 ucnPS+N46cBJhUDoQZALAyEp8omnCE1LSt7dq0vK545fBKhNERP10rs7iZrO48roRdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EzPC0ts6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.32
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011032.outbound.protection.outlook.com [40.93.194.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDC4606A31D;
	Tue,  8 Dec 2026 17:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EzPC0ts6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GoEvOoY+Qd3qqgxB2fr1HPACL/oQ5MSjDtCp5eyyHMxkzAp4maj2RS7/FyVP3AVeqr5G6bgivUU5/bpeDA6AcO35iewhvtup3K7PKCKo6b3toOxI8YePX9VsNBRvBeVweJxZI8LiblnuquaNB4a9ux7hJmO84I8SZ84wzOFiPs4lwBQ8Qxs2vpXVyY6QJSWsDHfhEsp/RQ1vXBEujKLguVoiGPPPNwLljih+0eK0WAtIicItGERpzitvOz1dFk66VcrEvy56sI9o63eawaCE9oW+Crj1/m2WCBRQ/PiuiHyxbLVmQ/72BM5rZMPfKpHY9AJcPeqsreDdSq669VGM8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+8t3dKui7WogdvLp6sDsVt5grhRO4VnGrXq/4dL8qkQ=;
 b=Ab63Wt8xWB+KxjGHy9DFhcoFj8EvEPBBWVgzHQADr7B0G5XjN0ArU4yMy9iwU7Z1pBfwk2fvXGIzrcRaN7YfFukwDDvRKZp0DODJfyC8JwsL9NUCLpzlfrJtkg6dywUDJ6BofQcG410vkEcHv+2lKIAJiCkI6q7qoF4+EiZPZD2X62/4spIWKUfe8asmQ3s41nha9dNR6WgZfEvGUowax22fH076WCAWBEQgGRuCdpJCB1CllkPEPnbi+4Nwy2gekTJd66n0db3hk/OilMMMwcIDWrUXbhiHMCbWcy0yidhnvyI9appEOpYttJ8XbGiwuRkiwmihoFUAqOUIlKqHGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+8t3dKui7WogdvLp6sDsVt5grhRO4VnGrXq/4dL8qkQ=;
 b=EzPC0ts62w6pakf3LNpyl6x8qBKiPnCYYe1dEVxNUAZIKAU2/mct9L0eNiN/NjDYykUIEed6/wo/a56z6NbaNjsLtEa9nozwvP5MAEbKNx4Opv1FWc915y2Jmm+DOC7Jn8rFpsQlEvsaIUKNO565wq674kgHPrJhvAibRBrGpi8ew+WsgOWhXDCWvFmmQ77N9qu1Ln4Iq9Mj84+Jds3byOLUYeDQQ+TP+2NTe3XWb60bbtjeOIbGa9GwudTFBRu34WVaWT4QeJoS9N/Q+9hNZGGVrIB8WJULfOPw6wtHN1//fNAy1cARMhkL4J7eBMNSYGGNcn1isZMe1bTcLrIbBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SA3PR12MB7860.namprd12.prod.outlook.com
 (2603:10b6:806:307::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 8 Dec
 2026 17:16:30 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:16:30 +0000
Date: Tue, 8 Dec 2026 13:16:29 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jiri Pirko <jiri@resnulli.us>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org,
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de,
	ksinyuk@kernel.org, rodrigo.vivi@intel.com, cedric.xing@intel.com,
	sameo@meta.com, drdeeglaze@gmail.com,
	James.Bottomley@hansenpartnership.com, aik@amd.com,
	jpiotrowski@nvidia.com, qinkun@google.com, pgonda@google.com,
	jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com,
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com,
	elena.reshetova@intel.com, dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <20261208171629.GC139675@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <aw16t1hwXcT89wRd@FV6GYCPJ69>
 <20261130203538.GB114472@nvidia.com>
 <axAlm15gTqRk45XI@FV6GYCPJ69>
 <20261202150802.GC868208@nvidia.com>
 <axErfyEaDkjcK5ri@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axErfyEaDkjcK5ri@FV6GYCPJ69>
X-ClientProxiedBy: YT4PR01CA0486.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10c::9) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SA3PR12MB7860:EE_
X-MS-Office365-Filtering-Correlation-Id: 7680cb9c-2fe6-4a26-ec3a-08df554f0005
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|11063799006|4143699003|18002099003|22082099003|3023799007|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	spN24xVyaFVtKjELF6arXkW0N0pw8NaI+VwMkqO/584AyibION1Vxv32NqyHphd96SkyqfPH6H+LgyRd6Unq5L7WIj6Fc0lQHYMNMPs+atcSEjYf+98ZKOpEXPd7VtmBBkkvyi92v37JUjIBvwC08Ylt8az647QkvFXACqeGXYvn4CX+eU6XQSEdMb2/WxwjkIM0vQphdiq3f2L7tzl+gV9syJIV/EWYjBTNtxtLHyPjhZ3CyxUP9jXol5IIkZqMrFbEFbgJkCMiK5GjfTKZT/QA71XgrrBIbdzdojbw/YWs7sUcG+arj2hLkk9kECGnmo4GZq4NxiBVmxIQU1HooXoQqZCVJp78Uzh6TsskZGZwOawLfjzi++eDurGkhI8kA3cUZgh/b4R9jpQRJ0mxkqAFZuidix81Cv3G6ALnPfken7ThjxzezhFh3HpuTWJPkNRf1ucf/YqdBEh+V6ZTLDHDMnsiB9pi6mOeIU9UlYpSRcRvMuYSsX2EIkNQVENR1sVsM2BHeqlgEwvXQvN1bzkaUZOblvTkr+cXv48tBOLMSeAgpfSCYj22Eia14lkk6Hru7nLgEn6TqhWK47/MQxcM5vRglaqg8pEO3sbayDPUJxqJdgZtvCZEJjS6iW2JBU0mttIn+rsS0BANTAqtZuna+8O4KPIxS29SztieS2E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(18002099003)(22082099003)(3023799007)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yMpGTZjRhc+VYcYV8lNFMpBV9HmAySZT8XxRvsZ0PU3fC21UHGiI2nfYRORY?=
 =?us-ascii?Q?FBFrTSriNVSYoePbJ2nDNmNaCHswbBfE/+DER48q+VxB4bPE8UVMoImHZwav?=
 =?us-ascii?Q?88Ab65LxGp5/LduuCeksMIctpghyBD1KThB7ljW5iDSGzjbWWE0OqkeLdD0y?=
 =?us-ascii?Q?goefQINcajV0CXQFP1sTYhBqfz8Nd7tuYc11M158ATdE88/qY1tFFxPif5fJ?=
 =?us-ascii?Q?G5VYfcv4LX0pQlyDvK+ATYofwsEdmHslsT8D8zumsaRVUgSc86OkFLiL1cxJ?=
 =?us-ascii?Q?0T0vpE4eR5vXpkNhQ/zejWK8/H6prXccadYWOq1BJ1H1kxA28lY4rTGDpbdg?=
 =?us-ascii?Q?RUc6sQsumyuLVmTb469iRcx90PQunT+xr2FWsKqpZGS4BTS6avdoXKb5urhM?=
 =?us-ascii?Q?K8pX9q+Zdbc6c8grOYszYW1axAwQPOVz3mI9Wd78YIvIaoqqEQQfLsUGDlA+?=
 =?us-ascii?Q?1f0605GogTLu5EVkNwkGK3aOchjXrBUgCku/+janEHs2EsMmNu1gel4Y6pl0?=
 =?us-ascii?Q?bgpg9H+pjPja9+mpm3sHYtX2/you2b+MMrW7GFvYJZYaVvPGgaUhB4ZJ2935?=
 =?us-ascii?Q?My7bTfyskDZr9wlGKnzF5sqTrjY+rbd4396IiGaH+jKZxvOz7L8Bc9MMfFIa?=
 =?us-ascii?Q?+QaRZXmqcrskRLd/gDPIiN7PeZX1rq8WKiZdab5TKerpOV8wZBRLBuaOfvAV?=
 =?us-ascii?Q?/iX7fii86qEh+De/+ftt1SK1RSlkRfCFAviG7Ab49CwMGPUnheVAfL8oK6iT?=
 =?us-ascii?Q?E7yb2Wq3Xm8yF9jXd/xSRg/0oZuG+6Bqx7Typvs0hsIOK/meRf9lPBxjG8eQ?=
 =?us-ascii?Q?DrOZWAGyGS1QsA0oC0dYj/HaTnS7HjNuVgahV6Nl1ZZnFFq6aWNicNCO65Rd?=
 =?us-ascii?Q?Hz/j2loLl9jHkkM+BJtwy+F79g7kqSHw8dhtTuf5HdYnH8uddg7uMIewSBcg?=
 =?us-ascii?Q?DPg87SSw/ZwR+P9Tu3VG+AtHkqGsL/6lO493XJdqslNkDEnmKiE0i3SLNj9k?=
 =?us-ascii?Q?a2x85LWOTlobk9ImyNrh+Hc6AQmUwJozXhSJilrPM7KFpkdBB7cbhQzaBv3R?=
 =?us-ascii?Q?5EAjQX6j3Es5GhScnkNg9gcSOO6D6OzUbWLhuxXkWjn/3rPxk0e7srsTv4j0?=
 =?us-ascii?Q?tSg+nM5wZv/rw+2hyMWVnGIbvlhOdqck+oFeJsh4S740QWoMY0/BNCSL53ch?=
 =?us-ascii?Q?bZy+zKWPi0zbc3gnnZWHcfKmJm7XWalso6KCGt3kVWbc5amMVUV9fu3KznQi?=
 =?us-ascii?Q?YrpHVg4gNwVE5VGKMdqGIh/6K1EKp0at89C04nzWkg3HgbGzpZpjpkMj9wSZ?=
 =?us-ascii?Q?iAWHNJkyLHpo6OuNEzUQh57mjF1qj6ixrdXO+d/JZ3vCCMJupGvLgLmZqJhJ?=
 =?us-ascii?Q?OXWAmUySTXdm1p5hECkFJUjCFPR7H0I/eEhe3Osq5Zs9SvVvKMuf2m4o0dBb?=
 =?us-ascii?Q?jFTW+DRMkSVOehsIjQoInf9Fi8AsTuaMmx/x69oRiHW2+ug6OfDnuU4+3BAh?=
 =?us-ascii?Q?BxkVw+Yk8WXNa/5QNgyqGnBDTwLcbjmG6rBCcFnbdoix5S2DmYMhsLPejKCI?=
 =?us-ascii?Q?uxJoblvJlW1XF5b2JOAueHf1TulPA3ymQj/ulk4OIjb5g2ybZLA2njYXQ16E?=
 =?us-ascii?Q?UsDu4kXbHhSYh2lvMLP2aKEA5Eyf4BZDtSkPycwIFuTLPnTJ/LgqYFHw2yNv?=
 =?us-ascii?Q?f0cvS3ywsfjArRUwpTcYfYr+lIAHKXUwe42QnEWIIjAnuSYL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7680cb9c-2fe6-4a26-ec3a-08df554f0005
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:16:30.2122
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TmmMeaSxHQRtzQ5373CQmJCcuWWR34QOUHa9WWNekdtHasFKHHAVyiTUnpfVIHe/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7860

On Thu, Dec 03, 2026 at 10:14:32AM +0100, Jiri Pirko wrote:
> >If the tpm-ek isn't signed I wonder why it should come out here?
> 
> It is what the report signs, one step removed. REPORT_DATA of the
> SVSM's report is SHA-512(challenge || manifest), and for the vTPM
> service the manifest is the EK's public area. The verifier cannot
> recompute REPORT_DATA without those bytes, so the report does not
> verify without them. They are also the point of that report: it
> tells the verifier which EK the attested SVSM stands behind.
> configfs-tsm hands them out as manifestblob for the same reason.

manifestblob is terribly misnamed, manifest should be a *list* of
things.

Just cramming a raw ek public in TPM format in there is weird.

We will have to make a yaml schema for AMD to see how all of this
looks..

It is tricky because the ROT is issuing several kinds of signed
evidence and then the additional data helps to understand different
kinds..

There will be a signed pTPM EK as well..

Jason
