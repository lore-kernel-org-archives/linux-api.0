Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797525905;
	b=ebqg7Z6CTBYRbPsx7DIMhb+ky9dqn1YPl3F69Gg/Q6c+7zrii0hmxb9A2WdhCkfaHqof
	 oTSDWyN5j5/l2RqJlutuwbM2FmMZYwU2FLg7tuNHQOGlJ//D7VEqz9m3e5DgAWNe2tLud
	 DWpBbm6bdpzcNH5WJk1d2MPomXBoyXsIUBoxEXttvdAx/Up0N5OQWI2YgXzvbul9IngY/
	 vfe8G1D9LxFtJT9TVT5Wp+/VN77LBvtPNL7CwKBA7/kQEAyNJXVLUDLvX3q4y/a9f6KLE
	 HnugoRwEs4na+53aTtgqNyeimVzgxJ509CQq4TvAjf/oSVnJKx0vOuMK1cHwh7qjoJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525905;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Bd+SPdZZAJE+8v/mN9rqM2plGIeuN1thXIev3vvuOi0=;
	b=UVTJs1ca/gDPvKx17k2/xngRqKhgkHSyeRSkfVkT8RTBbllsUM5lME7vj5Ob+tiUDXMw
	 e/ZfZJ/mHNr1eZQG0UnvR+TwOdw3AkTeXsn/iwIX4tJjcph0Iiz7j766Q80CKVYicFeSY
	 CHD6vaCjvOJibS6bb2MwBGyDa3lOxUwNAKSZwY2cUA39lNOPhgoAjEKDePyeye1UTcVe/
	 +TiK2oqUtsMjp/otF3R+oSRwV75ln1JXoJSHTCWoRWf5z5z74/nj2Pm/s6ox3wv7i+psu
	 8L/DJJY7YvlbXiUtSugrwUgfzLtSGBsdvB1JYaFQLYxAK396AplkAEwYSwMLHCjPOvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Bd9G37IT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.36
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011036.outbound.protection.outlook.com [40.93.194.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D32606A329;
	Thu, 17 Dec 2026 16:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D32606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Bd9G37IT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CVkBcFp0bWCF2i2fAxZgCudGstdGbgdcadXZoAPDZbKj4bvIYoJT8qV6C8dMfZaIav88h/sLszg8dYXzXeYgTn7RalBg+Wo8zxyV9nArnCxjRwlfuZRgqoxqOnEMjJrN5EFOYIQGfe7nVFr+fFLtW+WrOYHTYOqvslRLzNJJE6ROdsW1kIKHMDGNGmI5ejYGMlXVMQiy8K2w9T6gPNqRaTWagg8PXJfQxWWS6CFg2R6skrmOrcPmB0Jp1t8zza8YNODMI4W3zZrufRn6vaV/K9RH7P8bbH2LVivGNkzbcTCdMAeuxXmj+APJFY1yNeotmDtZGMAeU2FoRYdXxsmEEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bd+SPdZZAJE+8v/mN9rqM2plGIeuN1thXIev3vvuOi0=;
 b=SN42Hk+1NdubpXdGCXN9JRUNMpEY3F+h1v7i4U834Co33NOg+EIA08NZY6F4nTs0ZwUTnvICBvNeOIwaJgBSjdXv0bjCGvCR1TCpiluI4zUY1NA53i6D8VMgQ/dbB/JW/qM9pGEBaqKfOXb1VhO34W0zUz0c1TrCu0xTupr5sEH5s8YFQfwL4n4UAktaXAa+L5ZRfTH4u8XXuxKLu6UtSXJj/2ENxAzCzpTaZYqFgdUriSe97JPNkNxnUAkuUbWPuAqOAtNhZk3sfPZVU3vuxLHnen/mFvFazo4BwEe905nJWMmUKVhsYaQJ4Fd+kSdN3hTlZzlmOiMtf1y/6CCLxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bd+SPdZZAJE+8v/mN9rqM2plGIeuN1thXIev3vvuOi0=;
 b=Bd9G37ITugs/ld7dVco2/WLbzmsgN6/xnn+MIdQjCTbI4czzQnvobKLaz4uVvvRvHCnyjcESWu5rLzkSC3SzjeOX8US/S3ceL6rg4R7mVbwHP5vZQpeN4t7CyWo22ysn24KCjQtG8jolYms3VzltQrqdL+pvhDuWh0XjiUDOygMG0dVqDIpxHAW40bMO0LY2wMcuN7v2G1WUsWh0V3f1sJ+mdUDejbem7VCQ1D2dDDsY+zgr19LFACbbEZ7bv6dbz+QMzQYpOBLnE3wgoeWQuQOjc7ftjSNOxugmbRkH0xSZdnimEW4anBAwWCoZKoYD/8Km0yn3joNRKkq4K0bcug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by DS4PR03MB670511.namprd03.prod.outlook.com (2603:10b6:8:506::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 16:45:00 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 16:45:00 +0000
Message-ID: <b43d216a-3925-48d1-82e3-4524848ff46c@altera.com>
Date: Fri, 18 Dec 2026 00:44:45 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] firmware: socfpga-fcs: add FCS random number
 ioctl.
To: Eric Biggers <ebiggers@kernel.org>
Cc: Dinh Nguyen <dinguyen@kernel.org>, linux-kernel@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Sean Rhodes <sean@starlabs.systems>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Tzung-Bi Shih
 <tzungbi@kernel.org>, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 Steven Price <steven.price@arm.com>, Kiryl Shutsemau <kas@kernel.org>,
 "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, linux-doc@vger.kernel.org,
 Herbert Xu <herbert@gondor.apana.org.au>, Olivia Mackall
 <olivia@selenic.com>, linux-crypto@vger.kernel.org,
 linux-api@vger.kernel.org, muhammad.nazim.amirul.nazle.asmade@altera.com,
 tze.yee.ng@altera.com, chee.nouk.phoon@altera.com,
 genevieve.chan@altera.com, adrian.ho.yin.ng@altera.com
References: <20261216083254.417890-1-hang.suan.wang@altera.com>
 <20261216211546.GB11875@quark>
Content-Language: en-US
From: "Wang, Hang Suan" <hang.suan.wang@altera.com>
In-Reply-To: <20261216211546.GB11875@quark>
Content-Type: text/plain; charset=UTF-8
X-ClientProxiedBy: SJ0PR03CA0089.namprd03.prod.outlook.com
 (2603:10b6:a03:331::34) To DS3PR03MB097838.namprd03.prod.outlook.com
 (2603:10b6:8:546::7)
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
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|DS4PR03MB670511:EE_
X-MS-Office365-Filtering-Correlation-Id: cf0b6075-9ba8-47ee-f102-08df5c5d1731
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|11063799006|4143699003|56012099006|6133799003|4133799003|3023799007|261009223027099003|18002099003|22082099003|55112099003|261022075727099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|261102123227099003|261021121427099003|261022115727099003|261021130227099003|261021123027099003|261026135527099003|261021135927099003|261026121527099003|261026130827099003|261021133027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qvEvz08hlSsbq/Y64HVMXDALnCVCo6aVRk6zPGdzHmz+fzRUsAACwItL/qCu+3UtZkfE85+/6hin/zbkcwRm4oq7OXq8RWn305Mv1b/KDCesLkientsOsybmNEpvp3Bj0cSpWpLUZJYzeI7rLMQ07UXybaqXRaEH2KVb270o3Rzy6SgGPqNiBAylOB9zYWrxS7nxkOJNpQ29o1rDbf9tcjKs0bOr7Gv31UGh/smXqoGUobiBaJoM9v5zLEAMGPDkqFFU0q8Bj4L2wqiFN75SBFkrkZ4/YltVkLl39Mbg5IDLGX/dQrAcL4x8ZAZ12N9AYoU8GqbPIY/qmEWP11U62RXOcy4WX5OFxqLxty+oQhhS25dNUXRAwBcxJg/7AJVfcgrmqH7PjaGJscRJa29RwKYHWV7Tcj+VjJ9JDvzxmbH44nm8nhUeY94rdeLFvCl7ceWlG3mRRA6E85qsMnYrB8wa/lwF3LP3ZZp5woBIzaolRIm8DshUGo2RrEpQvcbLjvb64bucj2U8IRtuUcPM5kB1ND2PFLGtX2XVmqkxA0MOHWDEgO4qEzCWEN2DfF1qw2LVAIwaeSIRi+/otKteSTG9m0cfCR3idKadqCXRG71SsRH554GJlWNFjeqXEr6h
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(11063799006)(4143699003)(56012099006)(6133799003)(4133799003)(3023799007)(261009223027099003)(18002099003)(22082099003)(55112099003)(261022075727099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022115727099003)(261021130227099003)(261021123027099003)(261026135527099003)(261021135927099003)(261026121527099003)(261026130827099003)(261021133027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MC92Nmg3UVN5TG16eU9FdjBQeTJjUnp6WHlUMkZROEl2aTZrSDVPbmNUQ3Ey?=
 =?utf-8?B?em5kbzdLYy9Gc003S0xYSWljRWZ4ZlVtejdJQVdseUF1ME9kd2t5WHVRNUVi?=
 =?utf-8?B?d0E3SUdDaVoxK21teVNkYytDMjcxUVY4K1lnSzBQOU90MDZPRm5xaytJcDFw?=
 =?utf-8?B?T0ZNb2xYV0dDQk5MMjYzdWkwU2xXQWg3V3huSzNBY0xBWGI4elA0dEgzekZF?=
 =?utf-8?B?Q3BwVGZKdSsvWjBpV3l6d2FaUFFweFhjWlBETFJoZFZSTHBGcXplSklucitV?=
 =?utf-8?B?MjNXTXNEd2s5cE82TmUzRG5acnhhdFhaandxUVk2NVFuaHJ5NDFUMU9HQWRt?=
 =?utf-8?B?akEyMmZja1NpZkY3enJqTVdtR2RiaDJMYXcxSXlZMUZBbjcxU01RenNoMVBm?=
 =?utf-8?B?R1ZsL09xS281UVNFdE15ay9hRmg0STBCVjVHT2FabUp6TGJkZnpyWUIralV5?=
 =?utf-8?B?YS9WS01VZVdrYStUTDViWjVhZVJUSnpYSGMyOUdIVllCTE9IT1FjSnA0YkZU?=
 =?utf-8?B?QlNuMHQ3Y3ZNMVNLRWplZldsV2k3bno2YTI2Z3BQbkF2OE45QlM5bXdKelNa?=
 =?utf-8?B?dVY3SjFGUFdjd3pBOUp0a3ZCTWNvUW5qckNIUDJaRXlOelJ0MnJvcWwxNWpB?=
 =?utf-8?B?T3FNbzZOSUNrMG1EaHEwWEtiWlljL0RWdnU4SkloL2k5amlTNnI4RUFiZjdu?=
 =?utf-8?B?bFVyUTVTN0pyNlhMOUNDVEFwbExYZEFVR25DSHhLY2RDZlVOMHIzei9nd3pV?=
 =?utf-8?B?Tk43SzVMc1h4b2w2dnBVcndkSDNvRnE4czZ1dVFJZlBLaUR0NmhZNG1TRWJv?=
 =?utf-8?B?a0hQekpEdXZoT0VmMW5jTGRNaFJkb2NiYXQvUjRiQmNuWmNLeWhPb3c4THRk?=
 =?utf-8?B?VWU1VU1SMk1YaEk4TjZ3UjJhdlNHa1FiOFUxOE12bTQ5ZFFxc3hzWk15eTJS?=
 =?utf-8?B?Y0tQOENETnpiSUVTclhLcXJyR1FqVUNoeTAzenNRdHpuZ0E2WFZzSUVRa3ht?=
 =?utf-8?B?emV0NzVsVHc1VHNFTkhEMVI2OEVEOU5xYUlVYlpCUm9VVm9LZlVGMjkzVU9U?=
 =?utf-8?B?dGhkWlJJZk9udlZEN253ZnRuUFp3Z3AvdDlKd05yamV3a2FHcG96VGV2WHRX?=
 =?utf-8?B?ZmFBczBHMjNlNFBwM3A5czh5WFhJcHl1Q1cyWStoWXE2WktQYzlNenVPbU1a?=
 =?utf-8?B?L3JLOW0zWXN4ZjIzMVRiQitucXpac0VZSnNRRys4MjM5ck9hOXNrVi9uNmxF?=
 =?utf-8?B?VnRyVjNhMzQyRE14bmkxL0dOM0tOOHVHOGRNTEtLcmV3WWNjaFFjdkhmYnFG?=
 =?utf-8?B?YWZKdkM3Vjk5MWo5RVRVOUZQT2tyT2VWRzZ4NG1OeW5NRnRrRnpjdlRFNU9F?=
 =?utf-8?B?TTZhcXZtQmxiOVZycHZXOWovYUo5WHNPT3FBWU4yZEdCdGxINWF5ZDRzSGdi?=
 =?utf-8?B?UmhUMnFnU3JOY0U1eStDUWNYQXMvQS9oMG0vVWFXQW1DYmVCeEFKUVd3WnVi?=
 =?utf-8?B?NHRUSDkwUzZhOXMvZTFMMmZSMDVrMSt6ZXVHc2tFOEZIQ2U1bTZub3piRUFE?=
 =?utf-8?B?ZkJUK1hPNmtQeDE1V0IyUDJCSlZ3OFBQL0g3a016WENuMUI1UEFmZjY3VTg1?=
 =?utf-8?B?NlRjdUdrdGtxN2RQd3ZjNE40d1FpMXMvZTRLM05iOEN1Yzl6c0pTQ01maG5O?=
 =?utf-8?B?QXJwNlZneERZWUR1SUJJT0ZweU9CNGNLdk9wZ05wL0VlYzVtQzVPVHI0TWhW?=
 =?utf-8?B?cFNBNS9YV1FEaVZaMUU3VVh6bWphaEpvVU54SUtPdEtGYU9ESUg1Q3kvTmpH?=
 =?utf-8?B?em54U2dPQnpjZ291RUlxdXpEWHBGTEdVSEI2R3VCSVhhUk1VYUJ0NFpYcHU1?=
 =?utf-8?B?ZWxUN0VGLzlESk02NmFUTjR0eEhxaWxTYk96cVZrY1RsRGxRbnhUaFNISWRs?=
 =?utf-8?B?RHlvZFNYTkNJaTZYa2p6RE1jR25vOVJjbCs1NkdzOWtON0tLWFF1YUdHblFS?=
 =?utf-8?B?REJGSUJWTVpqcUJscnpkOU1XbmtsUkpmV0dibmllRmcrU1ZQMGpqeXBGb09E?=
 =?utf-8?B?WDJYTmlMLzY3clNCY2J4NnhDWDNvRTU2T2VxSnN1eDVqKzZKS0VsSHNLQ1hn?=
 =?utf-8?B?cFM3R0F2WlNINU5mb2FhVStFdHhnQzZnbEpKdTl4dVRTdmovemxtTVhTTzg5?=
 =?utf-8?B?d1A1MXRtdjQzRXgrMHVzTzVtY1JMcDQ4bFgzU1lRVjJ2alFmNk1JMit4Tzgw?=
 =?utf-8?B?WTYvODc4VkNMK2J0UlZsZDZRTGZXRkpSc3M0VmY4UXlVTmc2bFNtTFFuVHJt?=
 =?utf-8?B?UVJibW4wSWQyb0RvOTYwc3FUcytET2ZUU2pkN2NQVG5wdGNNa0pBQT09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf0b6075-9ba8-47ee-f102-08df5c5d1731
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:45:00.2118
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HPnF8BLN1vvrGXtps7AL9hbj0WRxbm1ycGEPOC9U3Qr6Twh1ZlgpYcg/d0CI5vv1t9uClSEOoaIFiHLAWneP+EZMCuE+W/6SoyviXlmZ9N4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR03MB670511

Thanks for the feedback.

You are right on both points, so I will drop FCS_IOC_RANDOM and go back
to the hwrng approach in v5.
There is no userspace need for a vendor RNG ioctl beyond what
getrandom() already provides.

On the session problem from v3, a helper in the FCS core will hold the
FCS lock throughout:

1) if a session is already open, it issues the RNG request on that
session and leaves it open (closing it would erase other crypto keys and
parameters)

2) if none is open, it opens a temporary kernel session, generates, and
closes it before releasing the lock.

On the circular dependency: the context ID will no longer come from
get_random_u32_above().
It is only a transaction tag sent to the SDM, so a monotonic counter
(atomic_inc_return(), skipping 0) is sufficient.


Let me know if you are not agree, thanks.


On 17-Dec-26 5:15 AM, Eric Biggers wrote:
> [Some people who received this message don't often get email from ebiggers@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> On Wed, Dec 16, 2026 at 12:32:52AM -0800, hang.suan.wang@altera.com wrote:
>> From: Hang Suan Wang <hang.suan.wang@altera.com>
>>
>> In v3 of this series, the RNG was a hw_random driver ("Add FCS Random
>> Number Generator (RNG) driver"). Following the v3 review, v4 drops that
>> driver and exposes the random number service as an ioctl on
>> /dev/socfpga-fcs instead. The SDM RNG works only while a crypto session
>> is open, and that session belongs to the file that opened it, which
>> does not fit the hw_random subsystem.
>>
>> The SDM is the hardware security controller in Altera SoCFPGA devices. Host
>> software reaches it through the existing stratix10-svc mailbox, which uses
>> Arm Trusted Firmware SIP SMC calls.
>>
>> The Agilex FPGA series generator is an SP 800-90A compliant DRNG hardware
>> block in the SDM, in particular, Agilex 7 is SP 800-90A compliant DRBG
>> generation flow and is seeded with the TRNG hardware block.
>>
>> FCS_IOC_RANDOM runs on that session, next to FCS_IOC_SDOS. The same file
>> must have opened it with FCS_IOC_OPEN_SESSION: the call fails with
>> ENOTCONN if no session is open and EPERM if another file owns it. The
>> open and close session ioctls were added in the previous series:
>> https://lore.kernel.org/all/179492434088.3111216.6016447945055810112.b4-ty@kernel.org/
>>
>> The ATF accepts only a non-zero, 4-byte-aligned length, from 4 bytes up
>> to 4080 bytes per request. The SDM writes a 12-byte header in front of
>> the random data, inside that length. The kernel checks it and returns
>> only the bytes after it.
> 
> This is missing any mention of a use case.
> 
> Linux userspace uses getrandom(), /dev/urandom, /dev/random, etc.
> 
> Userspace is unlikely to be updated to use a vendor ioctl
> FCS_IOC_RANDOM.  It doesn't make sense for userspace to pull bytes from
> a closed-source firmware RNG using a vendor-specific ioctl instead of
> just pulling bytes from Linux's RNG using the standard APIs.
> 
> If you cannot find a way to correctly implement hwrng which would make
> this act as an entropy source to Linux's RNG (without circularly
> depending on Linux's RNG as your current code does!), then it seems
> quite unlikely that there is a use case for this.
> 
> - Eric

