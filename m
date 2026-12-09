Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848000;
	b=2tmBt0NiRFAOL1WnU94iuPBqudSj4M+2eapLc+hkHrsu6s1gWtArtkSm95zHgv1CVe1j
	 4+jFztLSoSkD9rJImAHRkBicdajcR78NCYKjmfYXIQnRKtUWJjvDX6/s0cIseT9/LRky3
	 tyPTFL1CRpGVoaMb/dVxg8t+qwfBTpUbfR0X5SRgXCYEwPqGw0gaPuLKk3/XHBPvKNGrE
	 Pb97Y0P5GcMhkM/8dlMNnBHgzo+UY0y9T+Gw9R7Zrga6GeIa/yOgTVwZHIrNE9FiSVlFt
	 Y+zvWp+SiD1C2LrtaZ2weR9OFxhGQNrHG3wIOR423NVlKZ1iJZiZjkRvNty1rAmVpFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848000;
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
	bh=2AuuUb45aeanTHPYBmfEwKWEZCFSGG0PZHTIV26In18=;
	b=QvxiO2RCuhCXSMhWTLmK5bq8s3KSzvUg9BqeSpnbyTKihuJyyNEPpRkCnj5nfrayQSPR
	 E7h3/f72lSfmZXNlP7f3Tw11AU3Z7HM63xh3BspVPFgr9wKU2edqyfu5P/+ahS6hGP4gZ
	 UaVemsS+VdFHUpbx04UQX1mVW1/JSuBZiEcFqeeYXKiV3R1XEGPX9iPinH0Z08a+whZHt
	 7/dezQ92+0lw/5+/j0WwmA345MLbUnas3JelBhuD2AqC5DQ/ycK664+7p3L4FHL3KEuMx
	 IEf4oJrEjDVGW82Pk5IEhqqfgejJiWTDcHdiV53B9X8hhj5wU8uXscdbk6gbPWA8nMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pGelmyn+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.9
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012009.outbound.protection.outlook.com [52.101.43.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB16606A31D;
	Wed,  9 Dec 2026 20:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pGelmyn+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oGSwMwcHroHWHRN7f2uWvR+DtaaQpknl1aWvNesdj5OhwN3o8rPrk4NRhljzAmeAPqTKbvEI/d7cY771oDoGJZb1U35Xmc3LFp715IanJdFAe3VlzgdvkIs8t9YU9cjN1YylE4vwcAizBzBaePt7+fDvxOgHomobwvJjH13JdbmjEJIFHQVeheLw51FLcRNZHvXNd/1nsF0JkNW1AO2LkdynaF4xXoo9khN5sUGXhVkDpHJrIkKgjXiprQaC9w55c5siMdT3rxFL7Mn5zUUtdxhT7C/SfqRF8A68E8qUfVy2VMND7sY0Cf8EJq8H/tXzSymB6zvTY0h6dJqfJYEhhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2AuuUb45aeanTHPYBmfEwKWEZCFSGG0PZHTIV26In18=;
 b=ANcEeEZHBB/ZM0rxPsQVgWjcF7ubF2cIxa9gh7rBZtAd9sSyEx94mSEX5KmZGed/Z47DmKlJ5N0Se8vfHsnt5jqZ8hrRgE1ROM3YCPcpsLJxB3e5/NOwze+/nohhvkt4S3/czqJONPpz+0FQlM72D9Zxn5nAuJpukjOwEKfWz0qFJJ+gRa9QQLaN9YiACwCNI2b5UnM2ZpOX7ffBAha1b1qPpQ5gXB/zAPDg8wXCsleyPinrYCAjuGEIPXH2DRZAsD2a8JbxBLD47XHP1PSgMg6y/359TcRY5ORu9fhTpNufaWOkuEsL0CoxziHNSQyK2R4/dFZTetwI9FoP/aJ1rQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2AuuUb45aeanTHPYBmfEwKWEZCFSGG0PZHTIV26In18=;
 b=pGelmyn+YH+ZhznQziOAdeKyhwpD542JyIPFT/4/IJNJbj0nrDA76TG8ivsH795uOuGu6w1u23UtGJqjq4lqSZTcgxAqMqY2q2qBKrjU5osQyXbNa6GF6j9M/DdYln+ggNOWod6/2DdU26ZRReDJxi1p3n7aiPxFzfmJxMf+6Bjbaj/tXgZgyPzpZ604ZSlOSxgqvnbEL09nzxK0SG1el+ZXLQXvUGwknPmBY1GTM5lzg0yFIvusF+92w9UuhcSum4af8/b4NHp2kxzcgsOMBD8/MVfeztIwakzRpFZWGK/ixFdfmxco22YdW+cvMzprdNbW1Oz/S+5veR3b1UPBUA==
Received: from MN2PR14CA0018.namprd14.prod.outlook.com (2603:10b6:208:23e::23)
 by SJ1PR12MB6123.namprd12.prod.outlook.com (2603:10b6:a03:45a::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 20:26:33 +0000
Received: from IA0PEPF0000003F.namprd04.prod.outlook.com
 (2603:10b6:208:23e:cafe::8) by MN2PR14CA0018.outlook.office365.com
 (2603:10b6:208:23e::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 20:26:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF0000003F.mail.protection.outlook.com (10.167.249.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:26:32 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 12:26:02 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 12:26:02 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 12:26:00 -0800
Date: Wed, 9 Dec 2026 12:25:58 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, "rafael@kernel.org" <rafael@kernel.org>,
	"Danilo Krummrich" <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "aneesh.kumar@kernel.org"
	<aneesh.kumar@kernel.org>, Mark Rutland <mark.rutland@arm.com>, "Pranjal
 Shrivastava" <praan@google.com>, Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 4/6] iommu: Let a driver mark an IOMMU as confidential
Message-ID: <axm5VkUlqxL4VL6i@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <5a0ed39115c254c657f1dce68fcdf1c7d07df402.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB4835E61A1C2FF25F0FCD45398C552@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835E61A1C2FF25F0FCD45398C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003F:EE_|SJ1PR12MB6123:EE_
X-MS-Office365-Filtering-Correlation-Id: 399ee61a-ae8f-48d1-bab5-08df5632b6f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261021135927099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ApNH+FF+y/pIMs7t6pc5mazMdrxrPBa7BB7bQoNV80vlvoWZAieiK6lhxFRhS0B4taEvLoV84quOByXnarnyGHAUiwBNeeQT+76VcDENW8Ymi0pz+Xs9oMyEWXiI14BTCI+aL+nBAw3LNH2KlG6vFjiOkZNyRbA86rfa6iG1hKty1uCCvdUHxwadcZXd7Cd+mRmQOwUpUMIoVZuUuxiAYPct2BV4KCXhI5w52VpjN9ytryRpixDowa/A/XH639wlkH93TSTgl3bPq7uz/A3GkE/Q2F7m+2x0NjyMtUei0V3/ByLmwrGvagOQn9CK9OVBFaFKKW9GWH2rHPwfz6A569hsHce+HXjUP5wbhAX+Rs8ZAWIIVKS+bhbkEPOKtv16vRxvvJ811iBAXicbcKkBZRK/tZoSxwawBKa8Jy/raE9jXMJR81Bx8ZGPwMYd4HIj+p857R/0uuLTJfD0SpSgv+1QpM9RIjUw+okaV7TGlCb0OR33L53xJkv/2WIMyVTpvCnHtHw845SWp8s8NJ5Q/FTSifRWW2EjanGWzuOfQ9CQlMIz6St/P+l7zz++96EavWoi1wTcm/Fok+nYju+jylcaFiu1GSxLZBcWSgJCIHhMnRi4pEvxRB7sGp1HY2YJ/tHTtqI0wkMUh2D4jOtojlgpmmAgXkYd2/CVxTymP4Uni1dx0/VcKcHS3jIN5Q7sSWtgPrOPlfbrJp02qU3qgg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7BWW6KTyEwknM3NoLF7l5+0DvFSExxOUMJvauEB0pTN96lEtHr4Y2JvtcOX6X88Kaww9h0TK3yRnDXmELAa+kymo4btFuOHggZrnMRZ47oIK1jSwq6NZf2TOVKV9eaoR7+56nccdk5Cj7U95pqCgYX3HlF81IcIQ2fmExNX4srGisxSBz1pqx++9cWQeqitm7ot4oqtvgLBMZ+k4EFFisN2c7llhBihm3eKITTQJOEP8iw1b2LVChA7WoRI7hVK1eKcgr+2GFuRe9S2nHYJ8QieJU88UKJLKXK2QnJa9Ue8Awqm8cNaeeY1MDPVmiqlln3w5EndAEIJ09lcbHXS4xX2y0VFbhOddgOhA3Sdp3l44CJkN+MllRx+UQ/1z3JZ8Q/zi12GQ19hFcTVcRN+EpBFA2hAZ8m8CGESUVUd9vs9yBCmawQ4FChBiKcFcmRiE
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:26:32.6586
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 399ee61a-ae8f-48d1-bab5-08df5632b6f6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF0000003F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6123

On Wed, Dec 09, 2026 at 06:41:43AM +0000, Tian, Kevin wrote:
> > From: Nicolin Chen <nicolinc@nvidia.com>
> > Sent: Tuesday, December 1, 2026 3:34 PM
> > 
> > An IOMMU inside a confidential VM needs private memory for its queues
> > and
> > tables. Later changes also need to identify it when handling TDISP devices.
> > 
> > Add a cc_private marker and a helper that IOMMU drivers use to set it. The
> > helper also marks the IOMMU device as able to reach private memory
> > through
> > DMA. Drivers must call it before iommu_device_register().
> 
> it's inconsistent to the function comment:
> 
>  + * Call this before @iommu makes any DMA allocation of its own, and not
>  merely
>  + * before iommu_device_register().

Updated:

Add a cc_private marker and a helper that IOMMU drivers use to set it. The
helper also marks the IOMMU device as able to reach private memory through
DMA. Drivers must call it before the IOMMU makes any DMA allocation of its
own, which is even earlier than iommu_device_register(). If a driver calls
it after the registration, the helper warns and leaves the IOMMU unchanged.

> > +/**
> > + * iommu_device_set_cc_private - Mark an IOMMU instance as confidential
> > + * @iommu: the IOMMU instance
> > + * @hwdev: the struct device of @iommu, whose own DMA reaches private
> > memory
> > + *
> > + * Declare that @iommu runs inside a confidential VM
> 
> same as first line

Dropping it.

> > + *
> > + * Call this before @iommu makes any DMA allocation of its own, and not
> > merely
> > + * before iommu_device_register(). Queues and tables allocated any earlier
> > land
> > + * in shared memory that the hypervisor can read.
> 
> not sure what the last sentence tries to say. is it a valid scenario?

I changed it to:

 * Call this before @iommu makes any DMA allocation of its own, which is earlier
 * than iommu_device_register(). Otherwise, the DMA API would put the queues and
 * tables of @iommu in shared memory, where a confidential IOMMU cannot use them.

Thanks
Nicolin
