Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242300;
	b=10+MIzZ7Zn/jeGLqe4T6uCsKg1PXwMgTl8ntCM5bbs2vM6TfCMwjsI7UJpyEoCubdyGX
	 pdGZM5mMibiZ19HZuILJOy+RMATJ/Ri0S5qFfOwOGEubFHetyzDEW7pYIaip8mQICHuUD
	 g2vsQWgVBcMSAa8BtEZX7JGRlbk55OF57DGU6D7Ksg1YteQoR8ubMNaOBwtFramzfLLE8
	 ZRi5RMEVEB8tzLxfIuV1oZ+fxplK0Vu0eKNMPm9bJ8/30ZqhCTLm4fvyyWpCdgAMLnSXD
	 qoU+fW6J9pIsw6KmPkddHLsPVyymoepb5sd2WU389A2jUFIlbUkKrwGl96q530DRTTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242300;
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
	bh=EaJacoL51OIvfxYY155MM5ZZWMT3WtqsDCHL8ifiFgY=;
	b=kpBnvJAzrwZLytaSP2618vpAgBHNj069B/ZbSsTXU+IlKIVMbzfxf1d3AlPPAqQY70qJ
	 fmFePNSTx1Ch4VaJUIrzqdkXkqdficd6MoE+qxVsfgn++wrWLp9TtHkuE6db4FjshFgAh
	 Jmz2GjSv/oMVQ78qPNNxZ7UpsSr929mKHvBPiuXEQmMHENQncr9ouchRbUqXvyU39JGoX
	 tW/alnTop1fVgbyxDsSc26Kj9NtcCw0TE9ZsVsr3MpJytw2BlUjqZ2aMHJyk/JrlMXAfz
	 ap95inQbeF9eOrezdULj9bx6bve3Q3xWY19YH0t8tlRsFX6mWz8zY/tyUHuAQZ3YcHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ofaYY5z5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.66
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012066.outbound.protection.outlook.com [52.101.48.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BFF606A32C;
	Wed,  2 Dec 2026 20:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BFF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ofaYY5z5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TWcPWm11PfL/HSNhXFj1dXO2/42Sx4OmZI9PqWXpVKVEDPJOdpcp4rbTgDOPlai3a/3b0FToAcvOJE7lljnjsLljGAM7Ku11Y6DaWhDYErY6bAjn6n5sLSb7oibHqGFuWHjqhIPJff+gaU5Pfp9o01u+2725H8aLNAa5lJQfqoabF0FccitWIZtmudFVF/IMC9IoFeYOk9bBITvtBOWG/k2RanCWR1l5CH8M8S6fH+uU6RP2vewMWzLWR9Gj1//xk/bHePiGZYaH4ma12nsJQG7m1fzCepozuKsY/aoRwFFU10Tq4VSZPqUXDqfoGMHaWmPOiCrb2YGcMTp8+l6Jag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EaJacoL51OIvfxYY155MM5ZZWMT3WtqsDCHL8ifiFgY=;
 b=xGbPiCP4fXp/ZeM5aSTmtak8ws4JgSk3TO2QcARVUWXDhQDU+YvIlNQuabZIsqynjeGQ0SxB3rnRhCZTLQqnNBXl0mV7d2cAP7xW7M4qq39rrG2uv4tcXbd71JDnQwkioo2q/t4FxWV/+LqyeXGh/Uj7O+/LTC6McEwCTUQoxZtucrfwIvVDoaMGc6azoZ7/0E22mHLgMvCarTGZ7ki3yMj87mTNWDc98C6IT7Vf4D7utrmDCjqTENIP1PQt5XxcLxGA+XIPfb8tdgQj+fw6/rCzZ4g+7xuOY604xzzp0YC+qIhm6tljPfonTHqShKDobktZlkzk23c8rYhOJ5uf1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EaJacoL51OIvfxYY155MM5ZZWMT3WtqsDCHL8ifiFgY=;
 b=ofaYY5z5D/lvmymXGxQEb8m/HNy2WRvBYLJ3iQoyheBKkzJKGPDZXxpkjTwPq2+mQP02ZrSPrq6uPraeO0WDh8Yr3gizFhy+/mStrxqjv8DPbA2IO/OYzQvR5d+rioJ4pVpLkdzZK8TBrkg7XoZ3Z8z0M0LvNJmhza4/K1+2IP/5+Wuu0Drwb0KWyi6afMzzqDoR5IyYr17yLxSd511HAklK7SQQuay0ABGu9w5DpfweGXrPFdTLb+rwso4xmxSTCFhNr/hgFPGtMlGIKU29CA0P70ABVGoCo5RvqcOeifdOF8agIJBDCWlKGXGg9l0736rj0t0hiQ9JAW+dB18dzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA1PR12MB6459.namprd12.prod.outlook.com
 (2603:10b6:208:3a9::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 20:11:32 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:11:32 +0000
Date: Wed, 2 Dec 2026 16:11:30 -0400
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
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <20261202201130.GA1083313@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261113160838.2512652-9-jiri@resnulli.us>
X-ClientProxiedBy: MN2PR05CA0038.namprd05.prod.outlook.com
 (2603:10b6:208:236::7) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA1PR12MB6459:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f61200f-8568-4e38-4820-08df50b07504
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261026121527099003|261102124527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	pBBjKjFGjBHlEZXhTCt4jM4XL0scJg0VhGZySwhgJHeCVFnBmk5BcIsGG7otwGsw8bdVS0tchRVB4GQEuhxxRrMqWgTO33JNRM7Y5JipOgQozFfTs/pIX3X+6H70QeShFO6UXwm87hKO7fx0BEfOeCPnfVpXJ5ZirKH7y4NTwooOWaTfX+uMLJJbK+SEYexapLIBsMZL2jrfBQ/RtEeSZ4RqBjNPKTSVFxgq1tsY0CwHBLD0mwAFCgGgzH6U8FmP33dN/uAlJSWRi2Exik1ziyN7JEAzP8n21TztBKBkMH/bxUh1NYPKymv3DWqW7sP7Y0BEzfy9xFCSVWWzg0ZS0rCeJ0zIh3gE5YeMzJcuccRAOSgH8aqQgeivHZ0jZDewTk2SBurkqKQICzAn7+WWJMcPsCUQnErrVcmWc+JYjC9V4gYXQuankCkZYJqbDq252zSr57UcVBK4H3jhqrainZDFFjTQfba29sFj54qF1aGlqsZW8D7WSv2UyEMef9I0VE7ldk/WzWYdG9QmEq70tEiechN5Kn2TMSJ60yRmk0Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261102124527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FmtqeQ8eAvKXq/dUO0izaVx04PUcrzxVdZ9H9QksGlY5dNBMEQnR/OF7akYr?=
 =?us-ascii?Q?OkrD89U//fas9wi+/fB5WQ8h5BIGDyRZt8jZCtUSeQDkP55cSszfgkjxoBHQ?=
 =?us-ascii?Q?ZUoUOeWOEsTE/gGLEAaE8NdNQ0tBO4OPVzxXj1wtWJZKZmTF9nEKWtA6NrWH?=
 =?us-ascii?Q?GPLCq/4EyBtDfbe5dNnOzdcB3nGLq5bIlqHG7MRJUVippK+Qd7RNHltNpyf8?=
 =?us-ascii?Q?sM2LWMdL+Qzi1VNpc1cw6pRrqmzNEF0v2sQqnOE5N+S8l09/zUnEmTRMFzOe?=
 =?us-ascii?Q?+kllRob/AxV3IZ1eDefJRpKu4yenr1z4c0x3uLEOeJjFemFMOo5jW6pjwr9b?=
 =?us-ascii?Q?xyAtutgpOuhLBVsTL93STCfZK9nUyp/jBvIHJZActl0DEKFUAQ6pm9B9vOQf?=
 =?us-ascii?Q?+OphzGteB15UrKLGZxdMeU9G7vz4K7NH0do6cXpQl7n683YuHhVoIVNzv+0S?=
 =?us-ascii?Q?f2tFesubzex4kW/sCdoJe6+pkspnfL2vYZ+68uGdZZ6oDP389w3/ztGPez6S?=
 =?us-ascii?Q?wrh0AicPgMfQZRxo5TKR1SM2XBtMvSpzWqMDwVSdrupWSKDlk91L4AktNbQd?=
 =?us-ascii?Q?uqpS72IxDWddYni9HtTvQu4nmIEex7o6+n9d/FASZiHCmOibz0De0Dho541n?=
 =?us-ascii?Q?1XKeQCEgtliBerUNNl27stbL9oHkaDQ6EqtJFTf9wfGfk6Ug2cfmGyjAI5qs?=
 =?us-ascii?Q?LAlHZMEHrx7QH5pR1zFehAZjLa5BZnws/PGxOFhioEWLDRWGTKt5BYOagPCL?=
 =?us-ascii?Q?9hJpNdKodGUJ0VA+x78p/3gCJiWRc57XchiAyMgUuTOTL1iLMWf0nmDOTVur?=
 =?us-ascii?Q?X9WZNMZFUZEOJc98FR+AfXK+1rXx6lPpFi5YNXdk961upUAyUqhPwP1WHRSc?=
 =?us-ascii?Q?zcvUsQhOeX3hpoAU0U5zre9B2dkNwq+zv7jmbjHxKSriVRXUuDMQUsNX2Na4?=
 =?us-ascii?Q?vOVLdg5HQk8/2OcC6/H1Mim2N7ynC4mzg+/Eim68DyfwFPGtcbgWutaHp/vS?=
 =?us-ascii?Q?uk0DvjVyIz/tS/4fbNsGt/gCItEg0rkBqjthBO36/RropVhKpcJmXZNV0267?=
 =?us-ascii?Q?wKR+lraxS9BtvJv3AGm+l5NmafzHmXeFWPoI7kOzYvTBB+/IxbThii9VCf/w?=
 =?us-ascii?Q?ko/5AD/azkm5zFneGiQEV3qsG/dsv37JJn/mdcaYRF94uxk/l3Vr2KA33all?=
 =?us-ascii?Q?BTgEdEYC/ZT4OhupEnixGX9eObQfgHr4ot24SvQKbDK1DCBnFrULW7BlTAZd?=
 =?us-ascii?Q?mOGlQcln+LVqVJtbVbzCnIDWnYGzx7mKkh9lyyx4kpC4Fq+JSYZ6ytxBxEAx?=
 =?us-ascii?Q?kSUxrEGvkbCLaWQMSsCBa3wZUlHqcK0jUN0zea+jSC+2cKomrFd3ZwZMu/Oq?=
 =?us-ascii?Q?CcwVf4gV9krw9wUM0ejbBOHYXnxD3SbGMXrNWjXb7+0OiPEwwEm+JsK3mw6J?=
 =?us-ascii?Q?yBmIkdzeds8jkRTl7d4QkjZA+cyhbmrAYN+vPjoIZT19zLaUvPck1KVKz1Lh?=
 =?us-ascii?Q?imTgLa8Yh4koZSj34XDIKOZJOeYRezCMxzo6Ec+KNh0mhHAWzNjK9RnuNv1b?=
 =?us-ascii?Q?sWezOecAbEgiJNqOEjI4ThNQZdbowwBThVNQg5knDqyuVl1GR7PdQ86qT7G8?=
 =?us-ascii?Q?hDDNvrZChoSvAG15Y07KTQdQlbU+dSNOGTv+JrnQac1iOVrvne67jbX3iNPK?=
 =?us-ascii?Q?542/rzmVEIpRRhA2DDB1dG1HxMnBsmT4dA7PAo5r+zPSlHkn?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f61200f-8568-4e38-4820-08df50b07504
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:11:32.1565
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CuCf79VUYZzy+t4AAAXLjC01OtpFl7i+pVMQc0XsYCGj6eDSzRjXh3vj1/eG25y+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6459

On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:

> +records:
> +  # Fills ctlv-attestation's device-info.
> +  device-info:

I feel like this should have some more syntax around it, this is not
introducing a new record, but it is hooking an extension point set
somewhere else. Without knowing about that there is no way to
understand what is happening just from this text.

Maybe it should be in an 'extensions' section for more clarity?

I'm also wondering about the symbol namespaces, how does that work?

Like this is in the tdx yaml, so how does it know to look in the
attestation yaml for this? Are the names system wide global or just
global to all inheriting yamls?

It seems like this could be regreful down the road, maybe names should
be fully qualified for extensions:

extensions:
   attestation.device-info:
        mrconfigid: binary(48)

?

Jason
