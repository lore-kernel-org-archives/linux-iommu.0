Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004016;
	b=2TJcZqO3kfHZNgywywXfgbtowjalBrslLsTXW2pp3gS51/GflZKr50ssHMMYzRxLKC6M
	 w6V+/7hb44bO2AhvbvGTzEQD0pLVP3kSa08C0dVeabGXtMVWvWQ61jpsVRhS6MVRrXE7F
	 tFjaePahuPuyH0+U7pO440/+yDuIX/7X4jb4zmrZoF5u1h1lt1kRgLXkLRl0LIJKnPLR6
	 gm4KzNdmfQQbeCsCHw1HZxpCeYCTggKLNJL+CnmubMxNDuecgr3bn1nWyYIkh7ZtGRLF5
	 tbRnTS2c6e428I1zWrPpqfWG9pVYEMWFoBMnZb1MKwhuJr/cEr/VTB4/ZVolKG1GaCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004016;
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
	bh=Wv8C5K+1rN3wgKEO+GaECOSG2DwbWAH7VkuqAkw1Irc=;
	b=34z3EFCfa5PN3rg+7vx9RRfsCpsG96QMkoJ3mYIz2n8pvx665AwUNQ67cD+9tBrJYR5u
	 7WSE95O7LDM5zGbdsKhMRiAiZFSiz5mS6CBAVsfBa3YDmt42Nn2cIP+55vQVxNNeATyTk
	 PfXQt/tvcdNWtVOrCs32gjqh4hoUik3SMdGjfTG0n/o8O2cSXMpAE8t3+VlhxeXJNQR7r
	 pRwioWAzvPzIMIfMG625J9gZfdsUtVqNbxpZi3HF4j7AvYz9NWNFAX5nC2ayOJHU+kL1c
	 FJg03dCXLvJqb0xEMtW5TOswc7lgIpjNNUtCFlvqHpmmn+K7qyR8iJhsY6J0Bc2/gQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DdIjjW4H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.28
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013028.outbound.protection.outlook.com [40.93.201.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD7D606A682;
	Fri, 11 Dec 2026 15:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD7D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DdIjjW4H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s0pUpjCvEYUgaVDB+w41rDE0QhyKpvBzbxyw51YwJPAg9LsUc3k7kar7o1kmlRHcQo28b2zmC2L5QOrNKMV/RRj2LnEcfLasweL44iAhdx5/bLJsxrcwV0hvbWc7gegW4wa+x1xm4X7rbP6wAb0Zkmwr9hsu6w+EZ1Z4J/1tHijeX9PGQ8fGePrtr4rsgt5SR9P3DPBYhu/YOTnc1CLVSXLCgccGKzVASinB/vpN5oH1RxJodJxpS3RG7hFEr6jJ3K6qrwx5UIBXV6JOZzIC3QrUs5heop6xDYkAHSdeSHsDxkC4ugWbPvdKm8xe9+eosiUDCJRkDILSQsPYfBvEkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wv8C5K+1rN3wgKEO+GaECOSG2DwbWAH7VkuqAkw1Irc=;
 b=JwGJIJM2VKeAmQOAJgQkAGH/T+q8aQfFGiX5PEHlICoP0sWkA7FjujW4yV49cHqJsotOgBAGZR0utd/H04VSoF7zo98dk3L7ru/Bab+DpOSkXlqMXZCYAKE2dPCvPjr2Fm+X/p4Tm+Qa44/sDb3Jt1NGe7oNzRRxgSNWZURjeLwAWErTR/OWh6u/TxUHNsfQTtZ2Ky73YNTTFR/coCaSA/l6A+I+N2fygxZMxvmcpjW/voJ6WTv9NcCkzTjXuV5amnNX13b8l1vUwn7wUMGxTaFcDOE0jZVqw4VPO1YZ++93Gly0co0aZXD3Cu1/siEFDkZKcay6TFp0YWXCDfZdtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wv8C5K+1rN3wgKEO+GaECOSG2DwbWAH7VkuqAkw1Irc=;
 b=DdIjjW4HfR+8AK3G1UVhNsbY0VRHs9Ctbs3kHi4/8Fwq4QrFGnbZI/dferadX8mrxbGU1rYjiYvm5oR3UsQ0lHlLNC+E/uVyMqgqoYHHL+OtBEWfTkW7Lvw/FjGZOoH9BgsOjLiiD+B5B7p68u/Ga45gDm1ZJs5u3RbcDpZ7Pafg1qh/79S+G6hy8qtoHpwpVCkhez85gbGy4ybpFCUsuXKyLW2SbeznXLMvqDr3RQJbotFPtMoOfMYUB0OUMkRCP7P3Hxo66FO3pIMfUeyP/7LK1y89+tRmIHkVhxXlCK1gfMbOXWYsaDjXGXcgg0CsEdje6mO1FSjOgnZQnWzLgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DM4PR12MB7552.namprd12.prod.outlook.com
 (2603:10b6:8:10c::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:46:47 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.015; Fri, 11 Dec 2026
 15:46:47 +0000
Date: Fri, 11 Dec 2026 11:46:46 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"rafael@kernel.org" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable
 devices
Message-ID: <20261211154646.GD3036521@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB483569F52FA5BF2896719B028C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140427.GQ139675@nvidia.com>
 <CO1PR11MB4835AAFBE959CFD2458ED4B38C532@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB4835AAFBE959CFD2458ED4B38C532@CO1PR11MB4835.namprd11.prod.outlook.com>
X-ClientProxiedBy: YT4P288CA0002.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d4::6) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DM4PR12MB7552:EE_
X-MS-Office365-Filtering-Correlation-Id: cfe5c95b-b9c2-4540-9c54-08df579df6bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	GqL9RiY1R5hZzfH+ECoyu1dWRpfyfmj8k7SG+fR1NvsYPCOhENmy4mRQqXRfEY/LKQGY0kTdekZa7J5jGZU6UYX5ty4cBA2F+8dQsnDrib3kvC27ViYRhwOGuieQxXNZrlDyMwi5ID+o+4ewFJhMpoW/MMBHXy0bgpyCrkTxxH5HY4/o4jkJ1kscHcyQvpSXILHmJOQ1p506qhKukMkIXeAVNPNp+sIZ8enWyeHxpjZhK/tf0UQnWiY8CJygSQdI32Xuv/1oG96q2yGVCRRmENlYnEcznmx/9JdeHsRQSnaDH50MyRpJQIzcH98xP5TJJ4bmupgTlWANCGvjEX2UOILRhMgbOqlP128yQtpjN/JkP1bROOqsdvTbZ/tL3KB30nAhQaIRKXy7kJGR3+lRF3wxED2wwHJHUJVbMgAAJAbInRrc8QanQjUgpReg6deAo0BrIPqNCSI5KDf/9hWvvgBrv5wB9bZ94s/6KbtznvpkuN40d8Von53hDiN1g7FHwyDxYdvToCW6ofaa12DdcIujNMqbN7Dx8eTDih6qQwZbGmFjpUSUnImro3QD4h5RY7r7ABdSrtuVBC4ng9xm6vbkzFB5I9RpXZ2vsJc4kklKK/d3p9uDyPCgIujtn+pkKwE3c2ttlxop/l4he3SYagNsYXWPlm5KAegvK7FwgLg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SXX71ADT6q4N0yjr0pO1+1gMdrOjrLD0cuez7bnkma/1fLCrJexq5JO63uMf?=
 =?us-ascii?Q?XyRluSqeDl8Ox4VPaz9ytT7X+JMMApdXIzxMMjDtLIhcKTG18y6zjlbQ9ERh?=
 =?us-ascii?Q?Is7Qi0ayOtiXaXj08WHbkJyMwpJhptNoL7505Gn3eAzY4bZL3h2rIop8J+SS?=
 =?us-ascii?Q?XMrPYd6mbAMLcj5pFFh3akkx6rqF1Z2lElnBwv7cl+uKu6EcEvLoQugiXuF/?=
 =?us-ascii?Q?J4xlJh6wYJ6PT60jOtZNNPY0ElA3Mrx1xjiqFQEqhohyeW1+LIoovkUtzCXD?=
 =?us-ascii?Q?9QBKasyKdGHDAqElo3ChS14EyCtxPoLglaM57J/4LH1627nrOhWc/tsOZUN6?=
 =?us-ascii?Q?KFCBMQaYO+bYTA+QYucw0BqDXEenqdbA64hn+Vy/hKBRQBzugSRfBLfZC9vE?=
 =?us-ascii?Q?DLJDcnyO9I6xb+lyRNYCT/l56Pc3VDVGtPfggZyi8myC1+pqTAb2ugpPn3ZC?=
 =?us-ascii?Q?gQHj5VRfcEGUKORGjEJ9FVFqupCnrubM4QqltqDTfDwE5uR6pbBG2WznrQF1?=
 =?us-ascii?Q?T6G9Fl0Na8Q4o93p/QR+FL4RCGGFmBD0/j9Ae6a3ZK+Bp0YVQRemdKNQk6B8?=
 =?us-ascii?Q?8rSiqOUXyNlvPcGyGpaCWsFfbHmiA7Pf+uOWlvJWlHK1rJiQ16mVbXT5VUIF?=
 =?us-ascii?Q?OrsOtytHUAL0Ko+06Xe4g/nev033a6OY0DOfZmSTxysrDh7POJWcjQr7sm6T?=
 =?us-ascii?Q?QTseua1RzVU8iEGdUfb74T3Gs+Evc6Dye6v4QqZ0DwyR6LRdLB0FoEOTuPKu?=
 =?us-ascii?Q?hZy7rZYgQoUyvURvIYLFUja6mYNWQBZ9U0a7e5YEyPGojP880d/j3t482O4B?=
 =?us-ascii?Q?pvNdwxIrXSrJvEdJns3sAeHTeWqlwQpxKClKKvjW4Sm8deivyb6pIErD0H/3?=
 =?us-ascii?Q?s8d5IpODXsNJkqBO50TF8yH0QoPfTpOBu+5Ja3/VMH7Rbfxgknk9EyzoUtso?=
 =?us-ascii?Q?M8HBWO8VajKVa+shC3clPX4W6GEp440cPNcs5tjW/NaG8BzSKMhtHxrv7YJa?=
 =?us-ascii?Q?1yKMLucFGbux2vxz7kh/zrGONTkFBArfp/hoLLgfAf25epnrGewOy5Smko94?=
 =?us-ascii?Q?/+JzH9qyVz9v79Ws44nrOzqOogmKuTSVDg75l5+Iqj6v+833v6daTnActubU?=
 =?us-ascii?Q?bwAWLKJpRff8lmRQrpZzDuwrwpntBQ1XpzLrYOhMR/3eNE5F1FuW+zi79moz?=
 =?us-ascii?Q?SpB7MnxSNm39GPQLjSMPuVCTe6LzkOtKSBT7ZLIRFwC1T48WArsk4DacreNa?=
 =?us-ascii?Q?rfGw3W7cTxxa/aypjaxQ7gwHafq2rxiGWESL86Fy6ANgcyUu2t142Wa+y0IJ?=
 =?us-ascii?Q?Z+tsG825oprOzMWQz0vtY6Hx+tJ/ljhdi2nU2Nkx4LY8htSI3QmqLK0bQjTH?=
 =?us-ascii?Q?1XZB0zW2St3+FJhjVq+YsPfgBtXg04wBdk6/5k0Z2c37U2/phv1RQkWcRRA+?=
 =?us-ascii?Q?L2BBTIzbzAoWD2U2h1d++j1Cr7jb7iQZ97rmBHKfXgBWUe6sArQYOjBVLf/p?=
 =?us-ascii?Q?2fM+L0NYfSc3qbMJWPRjYvJL2BRFYhgq2/KjzLHOSsXGEqc89bJB4LmwE3qW?=
 =?us-ascii?Q?R65eRRd2AClifYt4FqAVPnnHDvBX9dY3tSJISZTNXTOQfnwBSVlk97HUjP8o?=
 =?us-ascii?Q?fFUJt+g1wMe7OcAmpt/bu7WMlH/oPqwhvXmX5f9QOe/wI7BEfUc7ymx0LxZi?=
 =?us-ascii?Q?ePkOa7vczKO1ko6Lv5PD6EOFBlypL/2eF7S7e5VJgizXcRGT?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfe5c95b-b9c2-4540-9c54-08df579df6bc
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:46:47.1943
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3X1LQB4MRFzEVh8jK0vpMwBM5SCXLf9a0MiRQR1cZEEeKqdzNCsYR+yp9VvIOmP1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7552

On Fri, Dec 11, 2026 at 06:56:27AM +0000, Tian, Kevin wrote:
> I see, as also echoed by Aneesh in another reply.
> 
> btw I'm not aware that smmu driver needs to allocate its own data
> structure via DMA API. for intel-iommu it just uses plain memory
> allocators which naturally fits in the private memory.

Yes, but SMMU uses the DMA API because it has to work with ARM
non-coherent systems and that is the only API to do that. Look at how
it allocates the stream table, command queues and context descriptor
tables.

Rather than try to make that conditional on CC inside the driver it is
easier to just move forward the bit of work to make the DMA API
support T=1 devices.

> so I guess for future intel viommu we'll leverage the cc_private
> flag in struct iommu_device to handle T=0 bypass but not necessarily
> require setting cc_private on the hwdev of the viommu (though it
> also doesn't hurt to have it set in iommu_device_set_cc_private()
> as a common logic), correct?

Yes most likely.

Jason
