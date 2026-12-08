Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828021;
	b=jN77nf4BL/P44KOA1LapWAlyMee6W3vqdAmSpgbUvwy0CmLD/DLY8BN/O2xKRlnXPrg0
	 BYAXNWPM2WP2TB0GmxzXPgUw3hedeyQ9yX/NP0RAvjGJeiWAMWTC3GIXbmxdSqR/67bqj
	 kEI64cR+ytZp7Bkc29zVeKcn+A8JN0Mx+Qu8jg3uq7o5jLoMbIaSosPjOJ+ruG6PJNbBM
	 wgmGitMYhoUIkF7iQXIhiszT4MqTTKv3Ml2oSWXMjvsoBo1Rm2jQmuMCj7aO9h0U2WXOj
	 3HVenw0j86UBb9mRGb7Xu6KnSy8jOaQzc/tYVcGrWoHYf6LfmjdZdbm/WNE7YxBwhRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828021;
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
	bh=ACdo8P7nIvmxB4lmZi0sGCTAkbZuzOIUpbVhO5q66jk=;
	b=tHBIqR3p2HRf58kwZTrxtgazWfbJ+CMk9rv4cteNInakFl6K+QHhv7jrHOxL0IYhKg2u
	 kRVfGIwDWRwnahUAkyRMW9cpiteA0prZWKdDY6Bymkl/9+Pp+l5GnzR2oe6f1zVFknVup
	 ykHXfzMKcFHzPqSxJKu/St1bhttYOhshREbPUiPxkvvGnrzlGe5NQWuUD6DyDTTDwAPDe
	 fIBSva3+VhlLivxT7oRc6Rp4Di2HhkRDpAQw+mVHLL63UYm+zn/XgEwKjwj8peXhMzTk7
	 RSvyKMT/su1YUo0FBkGef4S6YOI/WzEnsMFlRM31IMUc/HdB7okM0EVCTegsPNlnsMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RgsWI2cP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.50
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012050.outbound.protection.outlook.com [40.93.195.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB1D60A5BC0
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB1D60A5BC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RgsWI2cP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TqrMVkDfevL/fN3EqlA+FRvd9IAUwNMNKuPfGFhqypgmYBcWK2kQKlyVLenDnpW/1hu4r2u2k30RdApgX0eZeZi5M8KlJ4DyuCJkXaGXCCB8GTUDRTtnr+VwgFyZCLBtH5b4L1Zcd63HN7JRls+RBH4CjXT2fyGULNrieJOFIR34TZ+jAaS4Wu7JiWwCgUG0G15hJLgmsWHSKMwhkenTHHerOKuG8RuaOcV2LnMmduQ+c63RhZ44iUlhanu4RVBJIoH2skmVs7RlRRatE45qeHz0JdzeX2p1Gaq9odgCo8mPLyDi5ZreZP8H7epd+4JRVOusHiObaTWpI0aRE6MQfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ACdo8P7nIvmxB4lmZi0sGCTAkbZuzOIUpbVhO5q66jk=;
 b=UwasyXewfmedx5/wfsgxCt/4UJtFV7FTsnFMFfMKKkgQtPSrJ+RAjcOs2pR6oTJFnZGwWKIbQ0Rps0Ry0Zyh2l1HogOZZ+cpHvTnme46xVA0LXwHrsVQYug790howyGwxw/9y7XszRKjoUSx/JF/olTxCwbjNVkY/dENBxs8UmkWkvrE4TkNHvkJ3T3epcN4OIK+VuCpVMwOMKdiKCc4ClT2UQrXMNHZszorSYPHEmsfDcqMi82FJ9WIS/ZUIMddsCt31E7osvIc5+Y4FOLpwx7hnO9ito4cob04r+x+rocMjWAsnnwtjCXQvs/eAfkdwtZm97/UZPPWob4pezxJtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ACdo8P7nIvmxB4lmZi0sGCTAkbZuzOIUpbVhO5q66jk=;
 b=RgsWI2cPJXhLHAvFthpeTvN6jx4HIrczD+wZXFICbFw29d0wB8SvsOP+63/RLJgpdPFBABorFLG9HkjI6AhRKYiVWA+9IVsjJecr6/A00fFP0YCs9Yk4PlqeIP+sanFAVDIX1wxNmypDKmPmPjGSU1+Wx9c+WFtIhjZJPvdTM5iisfQjziBQOnoV3edjodItWMVjCqWlVa/1kmvw1iyLJ2yvcsHiK8oV4TAcd4VxwfqZCm4bJ8FKBk2UN4ytMhgNdQllFjB2YMDtYnuuTrowsKmYfR9uIo2s+iuJi2d/8XFitvx4XKyQO1GUlpMyKd94rFuB+822n5/Qqvyh0A8DCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH0PR12MB5631.namprd12.prod.outlook.com
 (2603:10b6:510:144::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:53:37 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:53:37 +0000
From: Jason Gunthorpe <jgg@nvidia.com>
To: jgg@ziepe.ca, kevin.tian@intel.com, 
 Peiyang He <peiyang_he@smail.nju.edu.cn>
Cc: robin.murphy@arm.com, will@kernel.org, stable@vger.kernel.org, 
 joro@8bytes.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <F41D7341E306F6F5+20261202084740.2071261-1-peiyang_he@smail.nju.edu.cn>
References: <F41D7341E306F6F5+20261202084740.2071261-1-peiyang_he@smail.nju.edu.cn>
Subject: Re: [PATCH] iommufd/selftest: Fix UAF in
 iommufd_test_pasid_check_hwpt
Message-Id: <179674181081.849735.13229535512551016465.b4-ty@b4>
Date: Tue, 08 Dec 2026 10:56:50 -0400
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4P288CA0008.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d4::13) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH0PR12MB5631:EE_
X-MS-Office365-Filtering-Correlation-Id: 60274f25-1c6c-4024-6b1e-08df5604347c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	mWbqyJW8hZ198ZL/FgKBLyG6+Lyi69v5hK5jnCQOKwHUD4qVX7lYMiM3SHI7bUS/KMz5ywVFsNmN5ZQmWZHVQkp9aIaBgyNXRbguDPO2ttdFTgGYoOmOWeuujAMJLlNS7Ug7BDNsp531gqxBT74C4OASOFPACZ/KCetBHQ9FJ714ddqV3CDcBTjUlBNUxm9JR1djiJZbDOz3KSO9l9s/MbRfhX1AlVavuDxsyEI8ftjNx2oLnQp5ng7zLVN7EfHn4K6MyaUbAOBGOBsEGOhWjgEYkB8BgSXe0pkuxgj1v06IpJ2s//5SSaX2M9jK26q5d0XWk+dDULwez4Q4ajGiiq1hV8Rx7W79t4LYZ5eEYyWOsuMkAWh+P0oJR0F620ztCXFqbshkMASvFPcRVahjd3TzC7+DEivuP/iBj7/+DcW8103ddhJCkNVrXqXZr2j3d8203IMwo1jYYj6x6Ejc/6Gu4GKX3ae5Qsn9WBCoO7i1/SNcomCCbMjDOl3SLYqlgCeB4+DCozPy4sIedCVd9SvRVNFcz4vv1xN236tuUtOjBg0bi/FBXEunjVIVY9RvuXJxcwM284X4iNQ1MX+FcMKi5NLo/qozrKrjMgibzKTDQftqVfBSbhltKyPxhr6thI5EzW4yoxYZII8gn/S+LxfOF2JWEFXLhL46bzBgZQg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bmtNb3oyelV4ajM4YUxNT05HWGxIYVptMVI1c1FhR3UyS216UlpEV2dwSk1U?=
 =?utf-8?B?RlZTakVlc21TOEZidUFkcmMxKzJXYXJhSUhLeS9TMkMvVTZLckQzbnVFTWFj?=
 =?utf-8?B?ZHlNV3UzQlk3YlVERmRzckJUUjZrS0xrU0xNUTVhVFhSU0VpelZ3R0JjVDRy?=
 =?utf-8?B?UGJhU3BwdVlYOGp1QWdyL3hpcXFCaWdocDZuQkc5c01jL0t1ckwwZkxZTmJr?=
 =?utf-8?B?dnNFVlN1WE5JYTY3b2NkMld3UW5ILy8vM2tEMzh4bExJWnFKUkJSZytBa3hK?=
 =?utf-8?B?bHZnMlNyZlFoRUdTOWhDY0pIeHpOMTUwTjBjZmhhZExIelVjbzFSVFpjMG83?=
 =?utf-8?B?d0swSG1BOVlsYjRiLy96K09EQ0h6Wmp2aVNwQ0ZFTXlXemMybUdXaEdiWjFr?=
 =?utf-8?B?cC9NUXpFMWNlcTVZbjRtditlWG83SUtiQXFtRVdLbmxyZm1POVJqN2ZSR0Y3?=
 =?utf-8?B?S0srM0dvUUM1ZkVpWXZteXJ1czRxU0hDR0s5bC9SWkpoMUNpK3M4QUxCM2Ra?=
 =?utf-8?B?R1ZGcDlUc0w3SThCM2pmTFdTdTdFcHdqVCtpT3lHMjBDc0xaNU1QazdBMnh4?=
 =?utf-8?B?MW9jVHZ1NzBoVlZFandqWFlwV3JPNmVlQkc5emc5U0xlY1hiaTA2aHRXdHN5?=
 =?utf-8?B?aHNaNWQ1UVUzbHQ5NjVMUzI1SldMbTBYY2xVdSszcUUyYkVHUGhINEErT3B0?=
 =?utf-8?B?OFVqK3R0TFhOTXFnOVdFUjZiT2VhcTVXYjVKNUdRbXBOcTdERXJNS0tVMlo1?=
 =?utf-8?B?OHdTYWRUSExFd2FjNGVWcnZkVnlsZHp2QVRpTGZWUFBjR0llNWZwV3ZnMm9P?=
 =?utf-8?B?UjFNMThCaUg2ZnM3MmsxcXRUNWNES1U1cG12THlsK0ovR0FKRmUzcE9teUhN?=
 =?utf-8?B?ZDBBVEZaZ04zSEdpL1JqOGI2TXhGNnZKRCtRY0NYMzFVUVcyckVUcG9BcWVG?=
 =?utf-8?B?NUVsUjRUaGlERmx0S0ErRGNaWmtHOFJaVTZPQVFzL2VzQ0JYMDIzUXAwbjJq?=
 =?utf-8?B?aEFPK2l4R3YyUnlBOG5XSlMxUGYzcVNjajlyOEZSSnpjMkxRRnRqU25NV0FQ?=
 =?utf-8?B?RjN2OXRmME15VFZzSFJLRHZxVDFmaUZLZjBwZEVIblRmeGhNTHhUeWZyODhN?=
 =?utf-8?B?WThFc25JMzVvRHJCeVVHRWx2Y1ovQ01FNkJZUFVoOG1EamptQ2xZbGFZYmhN?=
 =?utf-8?B?QzNNWmllL296U2FWNXdMWVNCOFJSVXBGeGRNRjUvQkMxMGs3TFlSVExwV3Rp?=
 =?utf-8?B?aGNmUzVOV3J3SGFReCtxRExsMjBwWFh6YUhZclZZMEdTM1dLSWZPN1d1WWtR?=
 =?utf-8?B?aHRVYmtCQjgvZUNiaEtPdXp1MHMremdOODRRazNXcE5WNE8vQ1VjZEk3NjYx?=
 =?utf-8?B?a09wOE5lakloQ1lHV3djY3h5MEY3MHQzZ2RhZHl3MGMwSGtBemplYU84YkVW?=
 =?utf-8?B?MHVNSUlhU3FVU3BIZFJJVUI0NzV4cWpxVjBBWUdXQU5nWlI5Zm5SQTlBb05P?=
 =?utf-8?B?aFN6bkJ0RlJUdFprSTdLb044aU1qQ3NjZm53bk5JTjRQTVFFMmhUK3JwWEFt?=
 =?utf-8?B?dkw1UU9qZnJnM0V0WU5JZWVKbkNhTklENUFTakV6MzV1azZ5RjdaajBvWkJF?=
 =?utf-8?B?VjBlVXd2aGVGbExaOU9pSm11MllpbnM0dEJLVGVFdCtxWEpEc3JvNkJmbTJG?=
 =?utf-8?B?V29ObExRTGZrc3IrMWJ1Y29hVWFtdVFXWUk1SUluUXh5MS8zcHRVemxIa3M5?=
 =?utf-8?B?WDJSVWlQRWV1WVdobmxIaDhzWHpmRkFUb2g2QTdySHlTU3hZVHREZHFzdDF5?=
 =?utf-8?B?djZnWVhNd1JjY0VlK2p0QXdicHorcEp1ZFd1T1NUSnhoTUVvbUFnR2MyVnBk?=
 =?utf-8?B?TU5KaUF6Rk8zOElDRVJVMzMrODNDQWxJUm05cE1GMVloTFFaVlcwclkzQWVi?=
 =?utf-8?B?eFFscHpVYjVQUUNINUdHZ1Vxb2I4WFE4RE52amhNNGo3MUZGRTNWMEtja09v?=
 =?utf-8?B?NzQycVhmRjlNYXYyOVJmcXVKKzc1c2VUMEQvaXlnb2JLSTVQNlNBemFwNXJG?=
 =?utf-8?B?ZXZybVVUWmNFN3BsZExOcnJmaGwra1ZjSHZBbm8yS1l3U3FWUlZNejYxUFhx?=
 =?utf-8?B?YTk5SG1DN0I4R0hDakxRQVYxWGhwaEFlcnVYUmdHZHNlaXZadElybWNCdzB2?=
 =?utf-8?B?c0MvZVpHMHRmRHhVM28xV08xczhxSStZNnIwLzh1SXFNQmNnVTFOazBFS1Nj?=
 =?utf-8?B?OFdHazNTTUhLM2llaERPbW1GeXpSUWY0UkFaSmQvRUdNemRPRVlCQnVVdktu?=
 =?utf-8?Q?Jj/KOO5P3/t3IkxsvC?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60274f25-1c6c-4024-6b1e-08df5604347c
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:53:37.1269
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OlNeRZw6pHxEPTVln2U+rv9dhS2memipYxOyvnEq7StiJFoUgIr6Y532ZtUV04p3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5631


On Wed, 02 Dec 2026 16:47:40 +0800, Peiyang He wrote:
> iommufd/selftest: Fix UAF in iommufd_test_pasid_check_hwpt

Applied, thanks!

[1/1] iommufd/selftest: Fix UAF in iommufd_test_pasid_check_hwpt
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=771b0dbca83dc008125347e4ee7daad5e10fbca6

Best regards,
-- 
Jason

