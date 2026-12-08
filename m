Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828092;
	b=A1An0hmAX3padCEbq1ojSRfAYPrrQBrSAxrAx+wqBueh29hBhaneNC5EJQQJdSmaI4K2
	 c2zp209ENGekjBD38aPrFelztA73jUxGC1CpCvaFISPsfAEoTfFxwmr9/ZlXaHdw3MnAI
	 OuBvvr2CqEkG7Hr01hvpGS5xJuZTDhVb4PMi7WSTfqZf/yBBNrqm2RNclS4UOB0WKmjBc
	 TLF8uAxajGjUo6J0orPI5xGAzBylavJH1UduQAK7yyI5DUK0JCPlcMLPYX2znrHbM4Xg4
	 LtTD6SD0BGwFAvJ6eevLMSeFOElqM+ayF8K+I8rEPNDS5DkIF8kCU93lERDNjrG52jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828092;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=P7X24bOfI3/qy1hpslmU5a3OjeTaZMbXT0LDo5VeCFQ=;
	b=NBCGa3nYXQaVaHBxpJF3iTm5G8uokWWXkLda48Xpa5TaUqAEPkNXsCCZTr7Zgz1fhpXT
	 IeAKsDOI3/DuEOE1yr8f0y89QX2iQSSucmFJHeVGM5R09Vh2gzmiZACbEEXF0OrFwHJBB
	 DNkl8OaUy7JOiOFtGvZHFYjeoa8kxM+Z1srgvnW8J30zGEJWmdcWlxrFhNRKFWbBmJz4I
	 zQqIVA16VIodsdiuDbT8J+sMEC5HHW9N2fQrTFD+BKBIQ+TdH9A+8kI7hI0eC0H6dmw/8
	 U6eJZmvrXW1Ay8RCD7TbULUirpEGNOWPdRgbc4U7PwYSxWCxeEhwtaST3hScBuP6/Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sUSTWpGX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB48606A6B4
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB48606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sUSTWpGX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CQGUPQo8IamOcqQuzIfCrOBa1k3a7cyqqrMYtZHdLE575wcXsZql4ZsPaGj5nVdSl4J8HLjQW598uyAnUzHzLN1tDhxUTZFkA9bx4n1HgBuDlqJDFUV/YLT/KbpW4r9GLkt1NAYa0wtnleG0KuUeJzYfq58SJa7IQfk+l0dQcQ1w794r4mEF5gSAtgqb8GiLOGkrhd/F3tiRRPlts8Y9lUbowJQFkXp+AOABfWLKqucf3zHfTyBRykM8An3PDr10dPrBm0W28BVpoCb6nIVDFGJ5621KyYk/6rNAXgYGJJhUdAAYpzhzacifQNRball14JysPziLLRDkBji4cqtiHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P7X24bOfI3/qy1hpslmU5a3OjeTaZMbXT0LDo5VeCFQ=;
 b=QtvCMmfTYicLKT0YVEUaX0BLqw6OZAimhbLBoWPequsS8tao+9yR7dbR6mSKMzqv4dO5KCgub91EfUdb1XX2uRJiG/4ElpoOHj1FcEA0kFXyxcnzId2lsPZ6A0cgL9J1HSOMdGaz52j3OsgPFNNNjVFn6saLQ+4TcOsS24WlC37/Pfu5R92X0MmHXspp2VBcE+/uRqkCrzBvwDxJO56e+JCthmOFZKU14lE8I2NFVA4ARKE0w76pgGDn19gXRO6a3gtUI+BckNIb+FyO9DWAhoi5tCdt2ZMzaFf6RPbfIMjhto088uGG4zwlZBU+pqI7BpFZaWX3N9c1fQtnaoPvUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P7X24bOfI3/qy1hpslmU5a3OjeTaZMbXT0LDo5VeCFQ=;
 b=sUSTWpGXy0VOwCRaJy4NhpIFsElXplPLdxIdAYanH7xr6wWL9wYxbL5pWoT9Lau2ihzgzBzlW8MoVrhPDTRKViiPjiK6kooi4nU3qM8gWYNShMhTIivx/xVHIA0Ql0RecHj7nCBKL521gjFvy5IDb6YwHuADynLdkUmpalBnOx3XBb/BCFI+ha9neisA7ydqWdSSYo6tDcZhiXL3fOa2b17lK9ZYVbMIJRHQdRc6fcxAMqQinAOqoym8vRMxKyellxAI45OkzxesRtT05V6qNXDKv1sjUplP3OOpWlYUWHyEEbKjrV5sde4M3QbpsSzxPtWlruwxsUtyqD5uuw24UA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7657.namprd12.prod.outlook.com
 (2603:10b6:930:9d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:53:35 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:53:35 +0000
From: Jason Gunthorpe <jgg@nvidia.com>
To: jgg@ziepe.ca, kevin.tian@intel.com, Peng Hao <flyingpenghao@gmail.com>
Cc: iommu@lists.linux.dev
In-Reply-To: <20261130113232.10091-1-flyingpeng@tencent.com>
References: <20261130113232.10091-1-flyingpeng@tencent.com>
Subject: Re: [PATCH 1/2] iommufd: Move pinned_vm with the pages in
 IOMMU_IOAS_CHANGE_PROCESS
Message-Id: <179674128545.849735.10538841189071231741.b4-ty@b4>
Date: Tue, 08 Dec 2026 10:48:05 -0400
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4PR01CA0054.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:111::11) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7657:EE_
X-MS-Office365-Filtering-Correlation-Id: ec8404c1-371b-404a-85be-08df56043338
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|10067099003|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Isqa/Kxc0TpZx05E3jJiU+SsmsG1JehhecNPWTK70oyzp9nR/IoyIi591UIWws5PRPCF/ztqppxG8jVUwZA3fyy44vUJRrv9h2ZWnyhmfBhyywFcsBkMFnXDU2XepHl5VFSlBxqWmc+XC0ZLTFa+0Nt/89chi3DYoqWbf4296XkM2VFy6i44JaOZj64xJ9cp4llFveGlQsxlJS5FVY57cbKv6GW6DgJJFvpdfGMweMqMSQlXkpQfk/P62g3RCP811AkUuBID9mCRRzQ/3HPoDLbouMLUqQsOmv2iKZYGObjk8Q7SM3CokC9rCdXXWDh2BXYpZllXZQyKjxt0CE1LCAz1dbL/EcimzCK5mhQ93/+smfwYcq6R0V3JK6dHJqZcxBAKf0sfnwKCEcsy5IaTtWEmh8WiJPBj607085fTaXCMTKJIN5+iQlFBKXYhO+rAZJxo8I3Bus+Wkm3txz4zDZK/RnH0jEU6OsLPbxB9HzfaXDqL81I+3RQliG6okZYGnRlLbWuEQtnKEbWLUG8BM4o4Dnk6cKETCWykB/+qBxTFqeCI4YcK1v9zAY8/sDpml6poGlWKC9nlCop9XECz85ufF2EG6TOlaPGWKBJsUPk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S1pFdzhEenZHU2hnRkYxZDY3dC83Z2cvak90R09DalJBU3VDSUxFTTdUZUNr?=
 =?utf-8?B?bDZ3MGtzQ2l3ZU83dUNiYWRIeTFpVERMdzdIV2hNZ0QydFRxVDZpQ2N3d2hB?=
 =?utf-8?B?UUJldWlKN3NhWDhIWEZVVGhmWC84OTE3Y0x3TGNYejNWMGk5T09sdEZDTloy?=
 =?utf-8?B?bGNEQ2RyUlczbldLMEd5L1JGZVR0Ui9ML0cyQXp1QVZjS1VQbE9ZVmJ5V1pr?=
 =?utf-8?B?WkllQnlINFdwTGlpd2lBTGlXSUJKZkliNGNkTDJCQUQzOWMvcnR1N2tVQ2c0?=
 =?utf-8?B?d3R6cHRWZDJjY2ZIU2czOGFTV1R4LytMZ2VCQWtiRTBrd2FhLzkzL2IyRXdm?=
 =?utf-8?B?cTk4VG1TbUFyd2d3Tm5NYmJ5NTFmTVZtOXRPZThFdHgxMHpmSVo1VW1CL2U5?=
 =?utf-8?B?NVV2bnZlTTJKZEdKYUN0aEd2ZGZZbitOMFozWmd0eFZIeVVlOTB0SE9wb2Js?=
 =?utf-8?B?RGcxL25EaXVMby9zUWVKYU9UWWFxUFFuZ1l1Mm0xNzQ4TnRSbmdLYWRJd0Vq?=
 =?utf-8?B?VVRpMFdTUE1Gdm51dy93SGdabG9oTERNcldzaDlYR0xLbWY1emxMMlc2ZjFF?=
 =?utf-8?B?MXkvZ3UycEhZY2ZEaXRlNHFqS3RpU2tzV2hTNGVBZmtNeTJRTlRITXhsaGRS?=
 =?utf-8?B?a0lpUkpTWjhJMDYvT1Jzb29heE90NkVKcE5rQ3BJc1dMbEJTRnV1Uy8zUExy?=
 =?utf-8?B?QXlFdUdQU0FpMDJBSGpWRWhJUzZ4dHk0OGNPMjJuSFFJYU1SUytSWUFWV2JC?=
 =?utf-8?B?SVFLbFE1ZFBJUzVtU3JrTTZEc2NHNm5XVmhKbzhuT1c1VXdGUUppS0xPQzJs?=
 =?utf-8?B?cnpDMDlpaHJkelFKeXI4aW04Wm1odWdpSHZ3M01IR0MvbjVIM2xnd3EzRkUx?=
 =?utf-8?B?QUdHWEZqZXVZWTI4b3pyY0wwZE9YOWRVTlo3alZKNVJHSnM5NThxaDMzbUs0?=
 =?utf-8?B?d29sZ3RXMVU3MkxKYjBpbXpCTS8xeHdwR2hIR3hyL3FDRDRxMFRJamxQV0o4?=
 =?utf-8?B?Wk9iRG9GQXhuMnQ0T0FrNE9LMjJidExPUWpLMy82cS9vMzBnWEFTcGluQ3kz?=
 =?utf-8?B?Z2oxTTAwRWpYdnZOdHFVMFZqbU1GRUgwTUxZcVhnMmVWOHM2ZnMrQmlLWGRz?=
 =?utf-8?B?OFcxc2dOdWsrT2dieWNJWTRJVDRoWnBIVW1RNTUzeW5kUWNVMjdoaWxleGhv?=
 =?utf-8?B?Mm5sOUtvYlQ1eU5oa3phbUNudW1kNE1IMnZFdXFNMHJZeStaZW9EUHlSYS9Z?=
 =?utf-8?B?UDY4Y1JyN1RLTnQzMjRzMnBYY2JXTC9NakN2dmx4eWZzWno3S1lDbTZWVWNU?=
 =?utf-8?B?dEZTQjZoOVF3UTJsS09zS2EyUEptTnRFK0lyY0FoZDNMNUIzZk1UR0c0K0pL?=
 =?utf-8?B?SkphaFRXUkNBZzZCTllQbXAwRUd1WWJZYzNWRVkvZ0dzZ1JtSmtzMWpBTnpn?=
 =?utf-8?B?YkNiOFhZWnVVckpaTWRkbjNYSXhzYlhjeG5CdHMzbGxpT1p0bzlGSVlYcm94?=
 =?utf-8?B?eWVvOEpyRUVNS3R0ZHhjOTlmdDlxUXhwbmFpOUZqT2Mzeis3WjZsQkIxUk9v?=
 =?utf-8?B?VGVTVjV2M3NiVklmMHIzTEM5YkpxMDNEU1N6ckZQS2hqS3lSaGFGUzNCZWVX?=
 =?utf-8?B?NHJvdkdaa09HdWZyZEM3azE1V0xjaEpyUzBxR1VNKzRndHpaTXF0UU8xVWdY?=
 =?utf-8?B?Zi9TZE1ibjNrYlFBUVN5M1NadU5aTmtKcTZxYm5xVHMxc0c0WTZKZW1kYVFU?=
 =?utf-8?B?YzlldVNOREd1VnRrZ3dOczI2OGl1OHVweTIyTzQyTnFrcVArUU4ybEJiRC8w?=
 =?utf-8?B?L25SdE1tcHJMTytIQThoZGpaanYwZ2JHSGg3MnlOQXE3dTdWdVVkS2svcmVF?=
 =?utf-8?B?MXFZZzhuRk5tVGRUWkVycUdnbHhtV0pKUDlheVZDbzZvaDFmSEVvdEZDNEND?=
 =?utf-8?B?aHdoRFowMy9WVHJUNXk4RXB1WWpoa0FLTDVtSHRxR3NsRTBhalhIeWZ3QnB2?=
 =?utf-8?B?c2xOOWhiaHVEUGVOZkFjSlBiRlZpNklQZFVoQVRZOFpGd3VSc1Jha1J5SUdW?=
 =?utf-8?B?a3lNNGpDSG1YTG9TejFrQkQwRkwyU3lLS3h3TVB2TklpMEtHdEZPNTJEVldD?=
 =?utf-8?B?SnF4QTJPeTQwbGdJQS9kNVlpUDJuMGlLR3dqM0I0akxXcTFGNmtRcnhKK0RF?=
 =?utf-8?B?UWluRDdvenI4YUw5MVM5ZUYrRWk1aEN0YUpOdHBEWkFhNEoxNS8wTFZMK1lO?=
 =?utf-8?B?eFJ3NWhwbFhWS295YlBwSEpPbVU0VFZ1Z1ZPSWdoVHI1ekZBOFB3c2RiM0FE?=
 =?utf-8?Q?tH3DNj56AxHpKgkFyE?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec8404c1-371b-404a-85be-08df56043338
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:53:35.0068
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0ZbgGHnLYoHxy9/Xn6CjwjTSItAXdDj/wCU84WcNbFXI1wX7GY+gqlJ2H/81bmVm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7657


On Mon, 30 Nov 2026 19:32:31 +0800, Peng Hao wrote:
> iommufd: Move pinned_vm with the pages in IOMMU_IOAS_CHANGE_PROCESS

Applied, thanks!

[1/2] iommufd: Move pinned_vm with the pages in IOMMU_IOAS_CHANGE_PROCESS
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=63c236e96481159c0651c9581f245854a0311fce
[2/2] iommufd/selftest: Select IOMMU_IOPF
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=be0ad1877df95aab108e7a833b8ad23033932a26

I edited the switch statement away since it no longer makes sense:

+       /* iopt_pages_update_pinned() always adjusts pinned_vm */
+       if (pages->source_mm != current->mm)
+               return true;
+       /* and for USER mode it adjusts user->locked_vm */
+       if (pages->account_mode == IOPT_PAGES_ACCOUNT_USER)
+               return pages->source_user != current_user();
+       return false;

Best regards,
-- 
Jason

