Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774205;
	b=TNM7lK3Gni4h94SdpuGfR5+5xQohv9R0bS5p+Fqn5GZ5ghBXxkkkIxwJDgim/uEh6Uvf
	 oc6I83HCVOQiW6xsUWKplM/EAqGni+/6Eam3cAyYvCzlV2GCY9P03Q84KQ3rWokgE4Nsz
	 fIyGN5LoronrRGNrWYJZK1IjMfMtuHI2so2fa4OVyBJIZGpaltLFdLxhIclBWgx8Kc9vy
	 LDKfO7qwr48GAAYFFQLZaB/Yof1F3RtsSo2l5mPAlOeEM9KqUzqeBi6pGuYJZQyJyWB2U
	 Jey90NbLLNOSryreJxVcPA4DZgidFS5TvVZhHTfOlj01by7DS7N/Y4nQh2T/rXfkxBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774205;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=rIDX0D7SExF3HMJ1O/72eT/4Ygf5gpcEWRkkCPoN5Jw=;
	b=Hh7uY/pXlkwrAI0Gq9xqIkFATEM4YtSANBKaZOdazUijRx4EMMsKQawjmvvr5GUdnBn/
	 EypL0PxntoNkMBSK3SNhD+6WqEnNmzKcTITXE16AIx2VMks6HHsip5zpZdikDjHzfanHo
	 E9YYBy7Ll8G7T2Wk1xMFK0woqt+EcOjdk8qTSnpo+GRLROHM0OC/jDxUBMyikSfuDfj77
	 pH7oOACvF8aN3b5DkJPcyUjJpdCGSQfYi4XkH/9fS4xnpG75+5Ccd/vX5owcLVGMiOHac
	 NetD03OUIZ4TwBimMNvfeX9tP0RdsFUivf0xwsmA3UpZJ4RbpYE6AGMArb5jDq4Pscw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GrbOTxqw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.38
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013038.outbound.protection.outlook.com [40.93.196.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B9E606A32D;
	Tue,  8 Dec 2026 23:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GrbOTxqw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ArmEIEMt3V0M6ZN0oI5bmddKT163BcopAaUVZa3U4SpCJr49Em/Bpp9ZAdC8VuPMGAo4yC2izULb+ZYXhpUcn355tHV2Fo8hgnBiudEh7WOMKzW/h7JpazASh/QV5R1IZMMJd9xvujSjZ3Yq1sPHhIXy4XgGU1M0qtYEhaQsdGifPVbFz5oGyQJ0Tv2aUlersPSoyuDDY8a7R+Ac/qS+j959qc/qjIwXqCzEneYTXO5ZIoq3ax6lQc7B44rPk+vQBa/SIS2v88NUdxkKifk3UkMiiJ1y/QUuUdtbY8orRHFmEjx6rp7UyrWHJZZOJn9VNDgTbtkxrZmC1iBy2S0C5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rIDX0D7SExF3HMJ1O/72eT/4Ygf5gpcEWRkkCPoN5Jw=;
 b=GJuta+OKZB/MYLRdfx6he1zvEkzYNVuC5PCHtI7ZeZGVxv/TQhq5YCzQ78dQN5+fuUyH8vyJN0DxfuxBY39DBYjrMCougImQ37g9nP+m96LjR9FDxvwZvHpfw3MUsSuUjF0JrILro34QW6C5pSEQeJFa6mgQhj1+Ks0G/aAY1c23GAmVahjBl1zF4IMtwuQsnDaNT6xjbZ4n3TYnuiS50rVJ3aIJ7Tjp/uU6utzHx8jtgFB+Ov5S0CR/Wy9PFLoKQr2Wf26feDpzegCQHwTXSSkmkM0xFgK67G/co6cmd3jvXJ+UmO+NBu0lRVh4KEjBZp5crC8fA6umLz4BOyl/pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rIDX0D7SExF3HMJ1O/72eT/4Ygf5gpcEWRkkCPoN5Jw=;
 b=GrbOTxqwKff/Rr7/Wsmjxvo7ugnutWi6u1emrvPVewb40zXEyRrBMS3S/ohdvZBCtrSdfd+fEx7f3oGZUdse6jpM6BFc9jw1oZP4dBOM6s2PCV+y9X6EtTaYvBYMmzY/9EWKr1LeZGQk5Nq8OeA9xWfrXfA48nr/cpSSAw+eGbzD1SrM8EPpuxGOnw8nFq88kKFqZjCrPXYX0iGMuztYwWRE7MdEEBBgGFNyw3iHfWoE35RUDfHhzfTiYFJfjJUBuEEvLp2TDNrCs/n0iRKYrEDdAtpVTHNK1PycZnA1maR37OAndlJE/x8l8tNoCw8gAxPzcm/7aw6B5nIBLxPLEg==
Received: from CH2PR12CA0024.namprd12.prod.outlook.com (2603:10b6:610:57::34)
 by SA1PR12MB8141.namprd12.prod.outlook.com (2603:10b6:806:339::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 23:56:33 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::5) by CH2PR12CA0024.outlook.office365.com
 (2603:10b6:610:57::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Tue, 8
 Dec 2026 23:56:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 23:56:30 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 15:56:10 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 15:56:09 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.181)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 15:56:08 -0800
Date: Tue, 8 Dec 2026 15:56:05 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, <aneesh.kumar@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>, <linux-kernel@vger.kernel.org>,
	<iommu@lists.linux.dev>, <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	<shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 1/6] firmware: arm_rmm: Add VSMMU commands and fields
Message-ID: <axiZFX26U73Qxjyj@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b108c19c8c144eb5e52846f9d4c623f9a53ea85b.1796069375.git.nicolinc@nvidia.com>
 <179675319894.947151.2068731332367634426.b4-review@b4>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <179675319894.947151.2068731332367634426.b4-review@b4>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|SA1PR12MB8141:EE_
X-MS-Office365-Filtering-Correlation-Id: 6794bf4b-7dfa-4195-7ee4-08df5586e199
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|7416014|1800799024|36860700016|11063799006|4143699003|261009223027099003|261021121427099003|261021135927099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nIJBFiw1pI6sMIScDYsF2Wce3HkPlvSqjTGq84r0vV45uviksbihKjxY13ULlWqY3xRSsV8h9DvNDkhU88odlRHd/w2sSAaIvLkE8SNutFgSq5WwM847a95f6Y26lo/CR0KaH1ixv2Jfko7QvxU62f6sUSKJa9WGFcEZLxwkahPR01CMDb9Dk6uWILRidr7cVzvYocwFnyoRN2JnXcCbF/CPwm9cNQ0s5GLW38YA1vqPDcQ8GDxwuX4o/xyKwb0DV9BfJ84j4YVr47/UIbZ6Xbx8EFyLDHtqs5PG05nJInzZ+kyBU7aa7DI/VNwKapesLlpn+w8P9AOShQP5U6V7bMjymV4tFN7YxUeofprskKGPBbNMgQ18pvqsdidZvMK9CBDxmtk5gSu5MGBkd9w7ZJfk5P7A8xZRKTSqrDxCh5QQz30wl2cCYijnngfbZOICbWbu4GPwucMiwF0LAxKaWGSpflOyFGPLw6m80V6mgu0a75PGOoI6j9kV7ZSned8XILibG82/a/ebjDfrirZr1xf2ZtC1fOdmfdurH+ywIEe8kT3piJ6bE8OkypsNoTF2nYpiawRBjh2wtkqCOq0VKOpkDLiG+zuS0evhDvopqZ5qnW18pW0UgOn8q2AP7be0Fqtx9LUhSjuTFREC/Vjgqa8xF7dIz8vAWIXscZocB3arTcxDjGXYbBd+3Bqa4Vaeo+OBpBsSAso5IAjW543ZYw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(7416014)(1800799024)(36860700016)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(261021135927099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LDv2GIByjDkRCnNTN7FyskpeNLafKPUhR5hT+b4FeDDkE2Ix9oFp0qHJiGA5WPB6CihR0fV1Q8JW3FC9HJJeDPaBEWKr+GSLJLDxgzFUzyMIrJf6oAs2fqkbHUucBSI1J8a4K10ftQ2v+D1LIYeUsXC7WJcMmHra8FXLMEYeKcBA7BIaHjEPp8yI1OHxrK+XT5wd1RnY11r4HAGTA0XEb44S4B+krX3qnqsIlrvCWlMR/ImI0t/jOIVmwhxQIQpovK0UAD+PFIR9ISQDARfkXBzkD6GmbhR6tXgNjp3DG6umAheI7ZhjRPpvibYisXW06Bn+bfugi+qgindnNWoxHgRrYzuNiLpvwtzp8xJip1a/RbtUv6zgF2z044DHrrhZL7Xtr6zf8b/rPhra/+/oeG5LUVtlckvJakxaernG8OMb3Bi+2S/4fwaH1xTJlTx2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:56:30.7425
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6794bf4b-7dfa-4195-7ee4-08df5586e199
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8141

On Tue, Dec 08, 2026 at 02:06:38PM -0400, Jason Gunthorpe wrote:
> > [ ... 78 lines skipped ... ]
> > +/*
> > + * Activate an architectural device.
> > + *
> > + * arg1 == Base IPA of the architectural device
> > + * arg2 == Architectural device type
> > + * ret0 == Status / error
> > + */
> > +#define SMC_RSI_ARCH_DEV_ACTIVATE		SMC_RSI_FID(0x19B)
> 
>  sashiko.dev <sashiko@sashiko.dev>:
> 
>  [Severity: High]
>  Should SMC_RSI_VSMMU_GET_INFO and SMC_RSI_ARCH_DEV_ACTIVATE use function
>  IDs 0x1B4 and 0x1B5 instead of 0x19A and 0x19B?
> 
>  In DEN0137 2.0-bet3, 0x19A through 0x1B3 were assigned to RDEV/VDEV,
>  plane, S2AP, memory cookie, and the retired RSI_VSMMU_ACTIVATE commands,
>  putting RSI_VSMMU_GET_INFO at 0xC40001B4 and RSI_ARCH_DEV_ACTIVATE at
>  0xC40001B5.  Because 0xC400019A and 0xC400019B are reserved in 2.0-bet3,
>  a compliant RMM rejects rsi_vsmmu_get_info() and rsi_arch_dev_activate()
>  with SMCCC_RET_NOT_SUPPORTED.
> 
> I don't know what sashiko is smoking here, my PDF for bet3 says:
> 
>    fid  X0  63:0  UInt64   FID, value 0xC400019B
> 
> The code is right

Yea, it's happened for a couple of times. We can ignore.

Nicolin
