Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409981;
	b=QumbgrBE8KHci7DpHK0HQHMpXvJpPMh+rqH1hQfuN8Eo1XxT9C0nrxr+awEnHsYQAxpx
	 ze60XLwHjYYaP55nXV/2xQ65kX9H1gyxFcLXFWdajti9zB35spmz1qvfZ0by5kVATvAJU
	 Sjg4iRRe0wDyL4Vk44Kl0vBDND4q6ff0rP7Jj/gsr63d7lm7Pn3eaye0evWEnYJEN8mwP
	 q1QVw4znIGNHSEHU+DqNzgpGJ0lThF7fsdw0GJz+2f0LQrmroNBkbV80vFSABXgkN3VKZ
	 jLucRkFJv4RzFl3VaE6qEqEDthZTCeAca/KGXm29uAcyOFyCQMfmWbQbVlJ1YXGfWmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409981;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=gWbFSRL2HJktdEIp+IGrmVFEDtOpLaMy/h88Xrh924M=;
	b=fgaXf55EnWKZoIsFr/dLTdKQ+StLY1h2D9VnXkqoyav5RNMdP/Xb87ln9E8ci/dCAYVW
	 8dCgoPIt5DMype5JdFjZfe/kagasTmDB8EFx0kpXUNO4mS/e2+Yqg7R2VFwJVxjjq0rDO
	 zwZwdr5GujVpxcmai4nEYdujkfZ0Kh+J7AiBMAgjKYr5V0POF+jxq3BUcqxhmwNtFPt50
	 807MLegnV8LuJ1MWk7JrpMg0tFPYBTEEcO4d5f6PMMWXgd2qTM+YUCvEv/AJACgQZ9kQP
	 PE+vhG6oAFke45dCQx5fWsx9jXne/sO8G74KTa+s4UyHCi0TxFKvkbvxpSGrVJ2opkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=MopGztHU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.8
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012008.outbound.protection.outlook.com [52.101.53.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E61606A32F;
	Wed, 16 Dec 2026 08:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E61606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=MopGztHU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r6TRkLkN5bvy72QCaR56MGx6h5jm/VA2HGTu/dWx3OHHmHGDSKKPBRqLcAK8gu5dZ80yQIRhYdlTHUtBQCAvc/VjnB9b0K42hdKu06sAoeNd2I04pzE2IqwQh6GPzyqnlau4R9LqrAsfbXt3K3tSzEkveOy1Xj4+IqS4SEBN4x1ZWTv+J31pHmTOk7lG9H4tmFGOkvQnE0hYh0R5YtQVYBPtxVfRwCcMTP0bNbwYuILywBbUDLfqMeXJde0tFEomihpOtm+heGcpu4OWKti4WZtIM2MYbYUTlOkcD78SPOSx4LgTJHJ/ID9XZ03CIryQJpxqkwGJS563+JP+00EvYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gWbFSRL2HJktdEIp+IGrmVFEDtOpLaMy/h88Xrh924M=;
 b=PIqzBBOBCaN/DxYK1CJmIJR/i2/vID06JHyIgTPO4llS0F4EB/2akrZpDTMm30iu2xVoipf7RYqFqQY1nSyvBDw+M3nU3dh49H19VW9ONVBufCRrBgnW8YF5KNQmqpuPsdcIhwMI2tMGakN8V9KqDKmQdK3Nf6gtN62GI1GgSqd/OXOevyssyJ+Ih9vHSuKQpE1t7ufh+cDv6xeHCgO21XuZm5YZlsX6ztYe2HzIy3aYcoi2l+gDAu9lw4cNE0Ifz6mcBejn+XXzn8gT+b/Mix04gNLMfHXWCWapCoLVxdAwMBeicp5w6Hz6mAdnzSPd9XLEqx44fW1qAnTX5w3dJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gWbFSRL2HJktdEIp+IGrmVFEDtOpLaMy/h88Xrh924M=;
 b=MopGztHUQTekDdFLosaSBjkZdDW7HWW23GtfdGK4YmJTKv+gMRtKqRGFYooZF6b/iiw8VWjdXIVwnHP975E09U8hXITS1CIggsfO8I2OI5RJo87wplDy/+yFh/aZ1lO8DYDLDYvtIwc2vC2Bo9nnBAFqo5jCe4WrNyVhNOfojsgCJwIy2Vm1bsR/t2OFu3abQA/q49HBWjuwqoMdZzw8K/TBckMIFGRHf35k8gbOYDrU6zS+AfqkeJmyROuOxlBw5/U2SA6+D9RHTejVmndPh6xrTEZMEWUjboMj8Sf/eTzDQPRcF3QKvkH03QTFxFnUudrXGgdkOQFWRBZME4ypfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by CH3PR03MB724106.namprd03.prod.outlook.com (2603:10b6:610:346::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 08:32:59 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 08:32:59 +0000
From: hang.suan.wang@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sean Rhodes <sean@starlabs.systems>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Steven Price <steven.price@arm.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	linux-doc@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Olivia Mackall <olivia@selenic.com>,
	linux-crypto@vger.kernel.org,
	linux-api@vger.kernel.org,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	tze.yee.ng@altera.com,
	chee.nouk.phoon@altera.com,
	genevieve.chan@altera.com,
	adrian.ho.yin.ng@altera.com
Subject: [PATCH v4 1/2] firmware: stratix10-svc: add FCS random-number command for Agilex 5
Date: Wed, 16 Dec 2026 00:32:53 -0800
Message-Id: <20261216083254.417890-2-hang.suan.wang@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261216083254.417890-1-hang.suan.wang@altera.com>
References: <20261216083254.417890-1-hang.suan.wang@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR04CA0329.namprd04.prod.outlook.com
 (2603:10b6:303:82::34) To DS3PR03MB097838.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|CH3PR03MB724106:EE_
X-MS-Office365-Filtering-Correlation-Id: 105e34ac-d5f6-47e1-4c45-08df5b4f30e6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|56012099006|11063799006|261009223027099003|6133799003|3023799007|55112099003|921020|22082099003|18002099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+HMFLnUR0gdMkd7nWCtvtFdjgz2WYABLZZvea8Rp3qv4nmZsDdyRl5jeWxo0TsiFMUEd0aMw1ns+qa6zXHkRuHUqztpjXyqg3WmJMRqTyi0vK2RMsqC+jcLHU6V3l7GwfffQeIuFNMyvb8vd5BNLky6wcD+yvg9CcfkqMiA9lXdgKqI7CG1oflHK3yD45xrTBkDQSLfLj739r7NuX3lN5YHVwooZHIEfY7VvQcysD7t/gaOpRg6tPKRspJ0c1Nf3H3Fe6Wnukym8/OV4aVnGbaper/4WfIK1g9WjYgnoqRejCoetLFT+1B05K8xuU6w5Vr60iwsSg5eC6AOr+aeGEh9cUKgITVVijKXnfzG0LbFI53ORoi6Dkeia/+LKp6FUY/A1cecL3uvV9PJdO0Vgb/XD8bIUhY394j/zrKnYqO4sMjhq9f1W/NaqnfPk9ZpCre3KgJsjJhCnIENOxx2g1w544o9lULaUoxuvO2ZtOCj/z6zoYnUzsratRg8o52ZimfDoYrsBcvdkrud/+cLZYB0rDDAZTK/GPp7rf5Clr7TdBZQWWt4aDvoZTZMZ3MtoGn0G7ybCLN8+8NRl4i9L9Uk+a9xd0A3DO05CJcCacdnxyCb83hnTsxg5VXr7Fv/1REmhlqn9ZAanfqPTXNb+SIgBDiTgbDIRc2JfRPxR6tlppXqTvVaV49q0w+mh3DQrqvxxb8WE0bQ6O8oMNpoVOQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(55112099003)(921020)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DTps5SIHf1TvfzdpmKvso2H5szHzbpr0s0Ex/Sk0eTN88nv7LmFQI8hIcfzl?=
 =?us-ascii?Q?X9Ntf+LEk4WJ0sUa0VUfwldhbPqkzEIsWJ5Kq4Rv2nrNIk56DWZrCgd9dqr6?=
 =?us-ascii?Q?3dKUceayRlXWCZkC97UYiJzNnt4ZX1dZwpNxn4B2pP1cqadAYy9vAW3ZsF8v?=
 =?us-ascii?Q?aLKfb6kfnhmnsdfJZV37Qi/TYuazL0Yz3QuwSxq5QvPRXzTtUHj3mwqdPsrp?=
 =?us-ascii?Q?3jNDqi+2jdNX2gkHzrRYGUnisyw/aSl8Am3XPQ8DY0Byzy3cKUNDd+YyCCxa?=
 =?us-ascii?Q?2kD798Oc40WZstWhk4fb/tCPLdwQN4Atwg2Fn3Vb2weouVsnKuloWFd7ZghP?=
 =?us-ascii?Q?CgSwy6cPvKTdiwCw/cRlY3omuAqREJlXszgCRc0L/Sy1pTVD76f9XL/pAZ09?=
 =?us-ascii?Q?+0S937meZtqbTViqI42lUgPXbGgdObPBV/EY59Jao76arHfMFF/9sWzmMYdb?=
 =?us-ascii?Q?/+uXejHyhV9ilTgn0qc+4Xe/iNs8aXNR1pUtE91e1L++GgVHW3fxd4B72+vl?=
 =?us-ascii?Q?l14Pc0ak4MwWEFf7BoBJKffCSOT5TlUErWAOtrvDi0nYsC7nb4RAdCqVGVEJ?=
 =?us-ascii?Q?2gm4pF9YAS4UdG/atZRTVCUzPmS72CTyPSEQ9iOh4kEerBSXm4uTBRoXozds?=
 =?us-ascii?Q?cPs4005LgoZmuE1hHJ/ZDy5dZ4kzVIbriRP9xfOu3+0RAxVDj86bzSowO3QZ?=
 =?us-ascii?Q?pPL6z6JU8ta7VZP2NgBDXmdGay1xYCnrBvvyzZwuO2aALbK3m0eCU2tzhDdK?=
 =?us-ascii?Q?crBOvrfWV9sXqXjx7jQC9o/OLzSWevHLgpSXlvMoCHr88BBjrUr5TWrs8kXd?=
 =?us-ascii?Q?4pEQK2akRNH6nMVUiU6Slv7AIPDVcf+FeE+b1QR1mOKxfFFJ9XNEr0w9hFYq?=
 =?us-ascii?Q?zJv8ASh3n8bsMXogo6FjZn1eFcf/FSn5IhZ6D3gpGOGExe0hzGvZUuyJzhri?=
 =?us-ascii?Q?UJBf1uBqPrJdFSQZDIcWqVJW1DFh9L6vrHJbcEFyMQfNfvYF5n2l7wkCgjFv?=
 =?us-ascii?Q?qQXKi6/Ut8kYZUoNDCqVQC/AiKQSdiNaiZa3TMKo5qQfBTml0626hh3ZyXQG?=
 =?us-ascii?Q?0jeliUhts/kIcPoCPoQGnQ7PPt4623QW18w6JtRvTqTwh3QFQM+DOB9JPndd?=
 =?us-ascii?Q?Rz4Fd/5M4j+wQ+0B/4uj4BL5AdY9XGHQDS3ZaFPPVKKv7h5D6t2eW1CaLTUO?=
 =?us-ascii?Q?Ipcz5+dty1sB0sdVB2A0fjUR2z1ZOTTaKMAyIap71Y3pZtGgH+il2zF1HR54?=
 =?us-ascii?Q?H0wnN7lf8g52pn+aJdL2L/sHuST7uX7fDh52dNhrwbIj3DzsOruM8jTt3dpZ?=
 =?us-ascii?Q?zlByeUBRZ6pxTHotc6EBu/KRWY4Cz4O5vNaNYazUH/ZB2R4C6fiXaK/5EL8W?=
 =?us-ascii?Q?pa4uwqkH5AFKJNRuN4PTad0YnyRzyDu+uU3eW9RiylgET1lBJYCVjGddJrmx?=
 =?us-ascii?Q?vm8DU6YS57o2HQ4kPDPCG2DeRNC4onw5gO2ETyCEtbnWZyEkLaiEIXJRqOHH?=
 =?us-ascii?Q?RWExqDHioz2TswfH9K5vhEX7Ocjex0RN68S+vtry2c62jZOnnyv/BHEZPA3J?=
 =?us-ascii?Q?92rdVVE4iBgjh1j5awNU45xXRIM7oMYGjP2pWWd+JsDjmIOtWwWGYMMGOGCy?=
 =?us-ascii?Q?mwWgZIiyUep3tMMpRgSQ9mRI8Kman5nMMcpULRT7k9xkZhHVPpbLfRK9hHgb?=
 =?us-ascii?Q?P2fvRlFR5SV1hyy1iy8rN/CUtjdCsux3q/KPaNLD6lsCQB34OaHXVz+jVa0X?=
 =?us-ascii?Q?rJQHWeZ6MXDMqqTh+nP4Xw8s3uD3Fdg=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 105e34ac-d5f6-47e1-4c45-08df5b4f30e6
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:32:59.1818
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GRHddwEbJ1grCPfdbXAeILFSkw+vZY9dvZSTI6uA49lTaLTnmccj2ZZhTax8Z91urcwshjiPqgYiBJ9GFIPggyHkuC9XrZrNksmJbOxGD2Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR03MB724106

From: Hang Suan Wang <hang.suan.wang@altera.com>

The Agilex 5 Secure Device Manager (SDM 1.5) exposes an FPGA Crypto
Service (FCS) random-number primitive over the existing SIP SMC
mailbox: a session-based interface, alongside SDOS encrypt/decrypt.
The service layer has no command to drive it yet.

Configure stratix10-svc about this interface so an in-kernel FCS client
can use it:

  - add the asynchronous client command code
    COMMAND_FCS_RANDOM_NUMBER_GEN_EXT

  - add the matching SIP SMC function IDs
    INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT, with their register-usage
    documentation

The transport is unchanged: Agilex 5 reuses the SIP SMC calling
convention and async mailbox ABI the driver already implements, so no
new transport mechanism is required.

COMMAND_FCS_RANDOM_NUMBER_GEN_EXT is dispatched as
INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT. The session ID and context
ID are taken from the client message. The destination buffer is the
physical address of the service-layer payload, and the payload length is
the number of random bytes requested (4080 bytes at most). On completion
the value returned in a2 is passed back to the client, as for the other
asynchronous FCS commands.

This is a prerequisite for the FCS_IOC_RANDOM ioctl driver, the in-tree
consumer of this command.

Signed-off-by: Hang Suan Wang <hang.suan.wang@altera.com>
---
 drivers/firmware/stratix10-svc.c              |  8 +++++++
 include/linux/firmware/intel/stratix10-smc.h  | 24 +++++++++++++++++++
 .../firmware/intel/stratix10-svc-client.h     |  4 ++++
 3 files changed, 36 insertions(+)

diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix10-svc.c
index 74127cd9384b..966f0e81eb1f 100644
--- a/drivers/firmware/stratix10-svc.c
+++ b/drivers/firmware/stratix10-svc.c
@@ -1661,6 +1661,13 @@ int stratix10_svc_async_send(struct stratix10_svc_chan *chan, void *msg,
 		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CLOSE_CS_SESSION;
 		args.a2 = p_msg->arg[0];
 		break;
+	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
+		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT;
+		args.a2 = p_msg->arg[0];
+		args.a3 = p_msg->arg[1];
+		args.a4 = svc_va_to_pa(ctrl, p_msg->payload);
+		args.a5 = p_msg->payload_length;
+		break;
 	case COMMAND_FCS_SDOS_DATA_EXT:
 		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT;
 		args.a2 = p_msg->arg[0];
@@ -1775,6 +1782,7 @@ static int stratix10_svc_async_prepare_response(struct stratix10_svc_chan *chan,
 	case COMMAND_RSU_NOTIFY:
 		break;
 	case COMMAND_FCS_CRYPTO_OPEN_SESSION:
+	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
 	case COMMAND_FCS_SDOS_DATA_EXT:
 		data->kaddr1 = (void *)&handle->res.a2;
 		break;
diff --git a/include/linux/firmware/intel/stratix10-smc.h b/include/linux/firmware/intel/stratix10-smc.h
index fb01116c1cb9..2ed5036fed27 100644
--- a/include/linux/firmware/intel/stratix10-smc.h
+++ b/include/linux/firmware/intel/stratix10-smc.h
@@ -669,6 +669,30 @@ INTEL_SIP_SMC_FAST_CALL_VAL(INTEL_SIP_SMC_FUNCID_FPGA_CONFIG_COMPLETED_WRITE)
 #define INTEL_SIP_SMC_FCS_GET_PROVISION_DATA \
 	INTEL_SIP_SMC_STD_CALL_VAL(INTEL_SIP_SMC_FUNCID_FCS_GET_PROVISION_DATA)
 
+/**
+ * Request INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT
+ *
+ * Async call used to query the random number generated by the firmware.
+ * The maximum random number is 4080 bytes.
+ *
+ * Call register usage:
+ * a0 INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT
+ * a1 transaction job id
+ * a2 session ID
+ * a3 context ID
+ * a4 buffer pointer for random data
+ * a5 size of the requested random data
+ * a6-a17 not used
+ *
+ * Return status:
+ * a0 INTEL_SIP_SMC_STATUS_OK ,INTEL_SIP_SMC_STATUS_REJECTED
+ * or INTEL_SIP_SMC_STATUS_BUSY
+ * a1-a17 not used
+ */
+#define INTEL_SIP_SMC_ASYNC_FUNC_ID_FCS_RANDOM_NUMBER_EXT (0x12D)
+#define INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT \
+	INTEL_SIP_SMC_ASYNC_VAL(INTEL_SIP_SMC_ASYNC_FUNC_ID_FCS_RANDOM_NUMBER_EXT)
+
 /**
  * Request INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT
  * Async call to perform encryption/decryption
diff --git a/include/linux/firmware/intel/stratix10-svc-client.h b/include/linux/firmware/intel/stratix10-svc-client.h
index edd7953d5d08..8dacd1fb239b 100644
--- a/include/linux/firmware/intel/stratix10-svc-client.h
+++ b/include/linux/firmware/intel/stratix10-svc-client.h
@@ -128,6 +128,9 @@ struct stratix10_svc_chan;
  * @COMMAND_FCS_CRYPTO_CLOSE_SESSION: close the crypto service session(s),
  * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
  *
+ * @COMMAND_FCS_RANDOM_NUMBER_GEN_EXT: extend random number generation,
+ * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
+ *
  * @COMMAND_FCS_SDOS_DATA_EXT: extend SDOS data encryption & decryption,
  * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
  *
@@ -202,6 +205,7 @@ enum stratix10_svc_command_code {
 	/* for crypto service */
 	COMMAND_FCS_CRYPTO_OPEN_SESSION = 50,
 	COMMAND_FCS_CRYPTO_CLOSE_SESSION,
+	COMMAND_FCS_RANDOM_NUMBER_GEN_EXT = 81,
 	/* for extended SDOS encrypt/decrypt */
 	COMMAND_FCS_SDOS_DATA_EXT = 82,
 	/* for generic mailbox send command */
-- 
2.47.3

