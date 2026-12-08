Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746249;
	b=FFVIGAwjIudTzwY8tesX4FFoBSH7QC1sRqnaJ0CtkQ7WVXW5GsSnPDgPXhsN1X76s581
	 d5BRGf3Qehxvxznq3Mu/jZ6dbl3MwAHNIcRXf24N94omXnH7BMiFput9pxwnp2n+uP10s
	 HxWeX9Os8ntQ+mhnC4TL1qJ0CWnK2t4Po24gOezG/+fyN7bF+g5OM4IuW/k2SFhA6zLTY
	 SUUzf0Cq9SuHDAd3P/TkFN5Nnt4lahI4eeyItyr0BWV/0t65gTDJR0RcMpsTfssnM7cZQ
	 FrIPt0k5GVtExBpVst6mMrKmfcmLHxRTEB2GZoD1BKZ9KhBZCFutWhTGhU5107lBFCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746249;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=JQnvWR5/tbBaiJx9K9ND59/WqP1JJaECYT4+sXb6Dz4=;
	b=Euifd5r7QcS9U4JcgU2LB90TWaZZ5SjBaDiAeHWuyTLOoC2aqqVdXvqpiFPo91T4jZEs
	 5EouxQlDackA+dHAqkaCTebzokBy1OiS8EOVC3X4UEOfHoV1pW4tgiqTj94+n/3AY3SZk
	 KGCu+jh+ePNhdjFW2p+dutOGhJ/lSMJV2Gbo53CvdryUqUTT5LmVonpJUpgRT1Vi0pEpm
	 +PkIx6xv9h674/10fJzOwASnBQsKqZvYuYMLqZk7iaB7+AT8oftD7v68pc6LGxjf3h+6x
	 Cva695N7WkcZG+oJz1oYNrRjgiXj4pB8lJPQlkW6hiC3oMfwpXR0U0ob0MhlcMNAqkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Pa6Cm+MQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.30
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013030.outbound.protection.outlook.com [40.107.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33D7606A32D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 16:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Pa6Cm+MQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e0emPdGURjSYZ9Qm5P2cuc2X/CwfX2Cd8r2p+xwsctGHPJfXVgkgZhUT1+fcHLIxe1x+VD49ROKhuU00ItiSr5WNEfGlx6S71aEtQNSXOtLcdnAW7d3nphd0IDzzuuqsat1RheanItSKPfno8yATkdqPo9rhDHjRKQJtNltGc1+41IkqXD8WjpLDAK9fMicMwpnBw6Op3uOQxY4PqZqfDs54Zea0qapiRG/faqsx5ecN48vp8G87KwYx/O26AMAR1BHRc+8HjMQu9unoFVsQcoIwug2cnxBctl7GR8Kv/jqfY2VN43W/3rHvt4a0pD5IOOpKpJQ/h5p6MG/+xGYL3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JQnvWR5/tbBaiJx9K9ND59/WqP1JJaECYT4+sXb6Dz4=;
 b=Tw1PxiA2KeRQIaM0WpGoH+FdB6iPuxYbf9MnbHsLTpFTM9ilhJxfsQph/D3cQuAylgVfzp5vZKCkScg4Fi/LTwHPMnWhcpmP5qHg9nrn6QFsmTr8qQNk/1QxsMWpCWQi9ssngLdeeN6/DQ9XMczMTVCOXHxBvEaKrqqh+u7vRuJJ4P26JWHuGgoyV1ew8n+Zjw697dEVV7jPk/Z4IHssAE/PMY8jediS0EfKkOoYLQ+whZ4X0wH8h5mbRX83wzZvpYxpVT+dKh8sUvpiIzUVHM7Bi5u8lPQCs9gp1H9GJZOmh/7ybYyCYwzdUtmOsjk0uenu49qIBVFEQbrLgS265g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JQnvWR5/tbBaiJx9K9ND59/WqP1JJaECYT4+sXb6Dz4=;
 b=Pa6Cm+MQz8DOW2uPi2jbCHXRddBhibaWjN15eaGZM3aG0tei8fRqi3zLl4X2ptAfpb99qmNkTuvj81ZBto5SMG3MG6fcRk3EUsT/2pqVS21DeEjNsg1DJXpYrP4xhNQc3Toxms4dYzKNvC2lpxwaWly7pS2pRnUM4PkPI94SSRlGolrNhaf91FDeKYZ9t6i5JsYUdsSnNq0W7zZSNNbqYNIySTA9aR2bRHF5x0gDMDAHJGoamerPWYxVNvww6BD+UvbDaN7RNQs0pprq0qK81l0FbmzH4i+RdY0u3qDF4JWH1uH4CCkaQzG6OVndU5d143osHorX8pq/unzLcnIT/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV1PR12MB999280.namprd12.prod.outlook.com
 (2603:10b6:408:3f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:10:45 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:10:45 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/2] iommupt: fix zero-length unmap causing a full
 IOTLB flush
From: Jason Gunthorpe <jgg@nvidia.com>
To: YeeLi <seven.yi.lee@gmail.com>
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, jgg@ziepe.ca, 
 iommu@lists.linux.dev, Jason Gunthorpe <jgg@nvidia.com>
In-Reply-To: <20261105121227.622631-1-seven.yi.lee@gmail.com>
References: <20261105121227.622631-1-seven.yi.lee@gmail.com>
Date: Tue, 08 Dec 2026 12:10:42 -0400
Message-Id: <179674624266.947151.6615012829405232689.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT3PR01CA0136.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:83::21) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV1PR12MB999280:EE_
X-MS-Office365-Filtering-Correlation-Id: acb0ed38-80d0-4ca4-bf3a-08df5545d0d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|5023799004|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gDbMU0h4gB/oeMMbc2iTU2xkh/eQRwzaUWvGlH4YSVS/J8LPLguilS9uQpRzR11Ds5EW4qdpZeg0wv54leYn1cC/UAx0JUrCzWweFFgG8ygwIZXIpqTKDZq5nuW+W2mnSIRlIdNK9brzymKxNjnGWIE6lBYEWgCHUQXGxY+j2D83SEuJFV1KlRzBWAmCuo0KNDnoBA9qqhaXiRUCOkOpwO24Cgx0r0iaXcqrDCnfkAErw6/TlJMtnN9hyQYmGmHL/hGD4VzOXXsSrKOuPHegNE9KeUbqlcA1/LRO4wM38BxzPsDQ6hUVDf6FdrnwY9Pb/0r5bL3SGXMnd1YrnV0KF4rIFSfdC8ABB12qYg2yzg0oam+kZMpnY7mxxHAim/t9zeMtP5B51YlqPype/9KEMMqWYaBYWap3jxVrOF7ForXRnkVNLsoEHgaqMyHdLumq4EFLW8AKMAaPhxFSWe7z45ZHaR1wF+CS+F3svIQEx1gQrX4bNqOklO4cwvrfZdz31eXt/cpa/AzdubJDgLeisavTevp79xaLrTetqBJFNn12yaQhZAsxDTbmPimlQODTVjyDyL/ey0oBt34KIu8OT6MSY0604ikByvMdmPzt9xCLOAVOpYPM124tNXyJSKJvpBG2nOuq1YTwnBSXZjgU45CFcMLgpNRak1pkMdCAaUA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SkxpMk1rcjcxRmZwNU9sSGZBdnc2Mi9YTGljOVA4dFRsVHZCM1NiT3RTa0Fv?=
 =?utf-8?B?aThrMHhoR3d4ZlVHcjRsdlB4SlRpREsxNlVCcFBxZ0hTbVE2OFJSTE5MeTZn?=
 =?utf-8?B?ck9rVzNRcDg5Ni9EWFBDc0g4aFNiL0trbHpCUlM2NU9aN2ZKVmxlVHgwbzNh?=
 =?utf-8?B?SWtYeWJMdzBwK2xGYVBNNnk2ZDAzR0M0UVZJNUxwY0c3SGpVNGh3aTd0eERT?=
 =?utf-8?B?Q0lhbFFNRmtlR2Z3TS9Tckg0b2cyTWswd2RCakN4NGFod2R3RUtjRXNvQmhw?=
 =?utf-8?B?c3lXaDJFdi9hQWJyV1RoUy9GZURkRnNzaHU3dWVZdjh4Z1hYZWpad1kvQVpl?=
 =?utf-8?B?UWZtQklLc0tDYXNoNHBudDkxbEFaV1FsRmhpcTdRWVdIaVpOd1g0UnNoKzFj?=
 =?utf-8?B?WExHaFpSeDVNMXNqTEtzSzExNWs5andSR3VPWjRTOVp3TENDWUxWUGRWSkVE?=
 =?utf-8?B?c0ZKako5NUZSVHFhU0F2OTBWTGlWMEh1dmlMYWlHdHBra2x1eW81ck44ZzJ6?=
 =?utf-8?B?T0FqaGRPVWxxMVR2SmZzazRhWEZ3bzFFNVp4TGcyMVgrOCtkL3lOWDFyZWhP?=
 =?utf-8?B?dHdkZkdFL2xCQTRmZlllZGduVVZseFBpdk1hTjhOeUNqdUtYK3VUd1pTTnVm?=
 =?utf-8?B?TEE0aGtLcEc5dnhpQ1puSUlOYmsvUDJzLzhvWWs2VlhGREdncmhDRi8vQnlQ?=
 =?utf-8?B?MmRJSnI1RC9odTJ2TEJ2aWFkbFFSNktmeUtqSmRURnkvdTNDbzVielRtNlFs?=
 =?utf-8?B?UEw1V2dVbDFCaEt5TFByZkR0NitPaXZBOUNQeWxpblpYNWhVbmE4d3JkZ0hp?=
 =?utf-8?B?UGY0NHp5TkJDcWJNMDRnZExmTC96WEFIcnM1d0liTkRpNnFjV1JjMktxSzk5?=
 =?utf-8?B?NDV2NWRYUm9CcVQ4cEtVWTI1R3BiNTZkY3dtUkZqRGpJdXgxd2grNC9mL0JQ?=
 =?utf-8?B?b1V2cXB4RTVpd1VUeUpDSEppVGJYSDhvL0VBVndzTWhkTXVrOUlWaHhSSE9E?=
 =?utf-8?B?Y2UxK1cyeFkwcVkzQ2NIbHg5eFkxbEE4cVhPVlovZTNybnh3eHc1UjZleW1r?=
 =?utf-8?B?TnFDSEFhVEs1dnp0d1lkMWlKVS9nVkxnQzdmMmlXd1hlYUdzM0xSWnVOc2pE?=
 =?utf-8?B?NjkrV1YvM2liR0V5T2Z4aVoyajJMU2F0VWRuZWFVVE5GaXBncGoza1RXYzhz?=
 =?utf-8?B?L0pXTjV6VUZQNzVxN0JVQVgzYlNvTk4yTStTNkJUNGlwTUNpaU0wOC9ZYUdM?=
 =?utf-8?B?Y0YxMXl5cVkrQzFIZHFHbjdHZVFDaDNjSnJaalZteXZNa3dhU3BvVmNCQWto?=
 =?utf-8?B?NHk1K1FZTk5acFFZdmViYmh4ejJrVG1NNXpsMHBLY0h0WGxQekRmT08reEhw?=
 =?utf-8?B?ZXp2MTdWVkNqclBVNlhtd3FaUitqR05mdVNZcHZZVGpzTVdBeUhrQ1QydDNy?=
 =?utf-8?B?Q1FkQ1UxZ2VsYXVuM1Jsd2F3V21TUU1hWmxjSy9zZ2lUOWM5MTNYSlVFNXV4?=
 =?utf-8?B?R0ZHK1I0Ylp5WEZJVVpuU1BWWXJzVTNvZE16TzZBV2J6Uy9TZWxUakxjaVVk?=
 =?utf-8?B?UUdkNDZRUjNQdnB0Yjg3WERIRXJjLytiNXpzTko2QXdEVEVzcmtLV3NGMHhE?=
 =?utf-8?B?UkN5cnFBdElaNXNQTk9Ua043c3ZyMmhLVTJuZGovWmFiVmZzbzdGVythKzJS?=
 =?utf-8?B?S2p3YmJoRzQzTDJieFVlOTZwb25ETFpicVp3aGUxY2RteE5TdmtNOC9UejIr?=
 =?utf-8?B?eEVKVjdMTmgvTU01OFlPY3FzWXNLdm9ZM0E3OTdMcGFZUXVlTGhmYjJJQ2pY?=
 =?utf-8?B?RmhIdUw3ck5xYmtSSDlOR05obGJGaTZMVlBnTDdJcUF2NXJyTjE0VmZRT1RS?=
 =?utf-8?B?QjUzNDE2SjN5WjdtcndJM2syUGZhdnhNamdLWHJNREIzN2x5M01qaWpPS1hy?=
 =?utf-8?B?ZldhUThManROSHZqZFVsRTNYUDk4eWYrOWdsYU9NNjlxemhaZHkxejg1M3My?=
 =?utf-8?B?NjhONXdTeFRERlh3TWNaeTZVYkROamxUVFV5S3V1RjNsQWlIbU5DRk81djlJ?=
 =?utf-8?B?S2Q5UGloWS9CNjFUQVdsSXRlMlIxbSs1Snh2cnd3NnNxdHVqVWRVankrZnJw?=
 =?utf-8?B?czk1TmRXMWJUbUpzSmlsVWh5WWtNTThrY2VmZkNJTmhuZW1FMlpHamJrNnFy?=
 =?utf-8?B?cjdkS3hiNmtFMlZtMVNYV3hiNzhKamR3d1BXNkVwa3NkcFJhL1FtUXh6NVhB?=
 =?utf-8?B?eWxHNnFCL3psNkYyVzluMTlURFlGaXRnQjRVVHlMWHFGbGNqM0MxNUZ4NEtZ?=
 =?utf-8?Q?fyAFGj/x/nehuO46J8?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: acb0ed38-80d0-4ca4-bf3a-08df5545d0d1
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:10:45.6532
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6Z7KleEoPtFK3xJ/sBTc62v1nWdcrAto5mt1kI7CX6iUPAu+pS9xQ0ChtUP8ecDF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999280

On Thu, 05 Nov 2026 20:12:25 +0800, YeeLi <seven.yi.lee@gmail.com> wrote:
> iommupt: fix zero-length unmap causing a full IOTLB flush
> 
> From: yeeli <seven.yi.lee@gmail.com>
> 
> This series fixes an unmap that removes nothing from being turned into a
> full-domain IOTLB flush, and adds a KUnit test for it.
> 
> [...]

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

-- 
Jason
