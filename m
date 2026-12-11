Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796959001;
	b=n+8tYMNOFcNRfD5Joth66+VVyYD9dMgNIbteoGhc5wqnh9bB/NJAzlvVU7o9VAHSda2z
	 Lbc8oz1D47eVZWD3TURZuFy6+2HxG0ge7I5+LiltKg2UTYtaTXyeBsuXaJB6p1+Wgo/xx
	 PaTzlpnbJFpVZrFoHc91a6uWLpn9E0IFB6xxsim5HFdCzdfETeFQmEz+YMG8dPugs5z/f
	 20RwJxI4iv+zHmFMIjeOu1N9N0AHueHk5m0CvJ24EO8KAZ21LazDP72muddVoP90Aqp3U
	 IPGFgXJsuedvSWWqGdVxc5/qKy7wy6pfXI5m3vioG3PenHsW71vxRimRlY+mtWoltPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959001;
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
	bh=XtgB3yFygteJAb9wNkC23rglI0ZfN0NmAKZzb6HJgk4=;
	b=GYT9s2q1c+DIJ6B8eTeF2r+kMsLbFjgQ8ArymYWIvX1i5vAO2g5e89yvMjOdpxXw8YDj
	 vBtMh4ktkWXve2PUL+1TXQXIb2uSkV6pguwjNmKbaFGXA9aNHAcz2/39Fbwuz+Z3SFzxK
	 GFMYEsXZgzCHZK+lMtkjjGuWUzFNfoA4XSyg+D1N93NarhyB2d1i2QpEpJIdI/qZqbwU/
	 vaWNbFEKsLNK6escMjth6+HPJ59IT9Qe0/N1RExldm+N3qe4fL+BUJC1Bk0UuLpJkejBq
	 DJAc0Dm66j/cCUDJw64lsZDyhhI2B+9khCsCpw2qMgZp80L48aawUdAxCgSHp+Jo9TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RltZqoAY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.0
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010000.outbound.protection.outlook.com [52.101.46.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB44606A32D;
	Fri, 11 Dec 2026 03:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RltZqoAY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gPmweO5G44r4a/P97FK2GOBwxM8D9HrLuWckkPc8eUUFFEGS6/cfDyNqmTgVXxYyTAPiBHzOEyVlEvTIHoxIUseDVK+tw93XsHzFr4L7fclcd3RA5OGmAJuuQ5Vf7vu8S3dkCVB/aATAHz3vSvK4lXXwyfHFIA2dxy7Pu/YvpMsEGPPhAiIeLWl13aIIjvGoI6mnW5zUYF2uvmBbHZMKa8EXz41EtzNDf12F5PJG4at1zTlLj3jfLaERJLnPPDvVcLTHuSyVmcLhX7jTYWIWYIM4UmzJ8zmOv1N5J1rDrnZiz0z1Bx2a3wJ+Cqxpqn50X56tCTEDF6WogdAndNkWdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XtgB3yFygteJAb9wNkC23rglI0ZfN0NmAKZzb6HJgk4=;
 b=D8aNscvAG8ewUw9V4wIsNEAgW1YZ7GgHz/1IE/hhTZOFHdxeXWOzn9J1giABvVUdB+0IMvbobcc7TG02p7xIRF/f0qGFdVSc/pjaXVYRnPjjs4qOpQfDA6lqj2awRHHgFnRbEsb6dLAg86476d4iJaS5D0GUkSU4JMOSLsQZivPAKCFgnm94jmoe1Rpz+c7nQf2OHTuNsy/pEITp2Ae2cQ3uWjmjXRwWj5aXoakxoGjr3FVJhmSKePj3KUpiMtDRpwj3o4xF9+dWEPynAakysHmIWp+rfbautPLBqhxl66OeDJzOU5l/2xWHi3iyWPqGENn/y9hHgPSnATJ3VsmX2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XtgB3yFygteJAb9wNkC23rglI0ZfN0NmAKZzb6HJgk4=;
 b=RltZqoAYkFkOpzD7oXPIwVfQxLTrTaBODiB+wnht0T0Ij3cP4g0Iy8SA5coa0J77scc+T9CsDU/bb5KkqRbQrMuqlBV7g6svSihlo46+iHCRH9ipeSZSet/oievy0TRmNJ5GA8P62V1y9NVyJb67tsfOJ/xP2mrr9JuW2Z06DIepucjiASPSK5ySAbosMSXQ0EhIBioou7g7LWLF+3hYA9lHeQgE4mR5rDq24yuAOG/nmHtQKn12WTY/Jh+YFBHcMLZ5IPgMKWsTzGjbuuaDL9mH8tSb4rjKlyk/5r0EfmJ3TGFYrG/axV5aJ9ltvZRj0+DODS59i3hK5DJbK/cYLg==
Received: from DS7P220CA0110.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:25d::12) by
 MN0PR12MB6175.namprd12.prod.outlook.com (2603:10b6:208:3c4::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 03:16:34 +0000
Received: from DM3PEPF000265BC.namprd04.prod.outlook.com
 (2603:10b6:8:25d:cafe::93) by DS7P220CA0110.outlook.office365.com
 (2603:10b6:8:25d::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 03:16:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DM3PEPF000265BC.mail.protection.outlook.com (10.167.23.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 03:16:34 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 19:16:20 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 19:16:19 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 19:16:17 -0800
Date: Thu, 10 Dec 2026 19:16:16 -0800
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
Subject: Re: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Message-ID: <axtrAC+uHLtTNZHy@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <axmpUpcg4rJB+oKJ@nvidia.com>
 <CO1PR11MB48353156D0F827ACE240F21F8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB48353156D0F827ACE240F21F8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BC:EE_|MN0PR12MB6175:EE_
X-MS-Office365-Filtering-Correlation-Id: c44e1c81-83aa-4c47-9f9d-08df5735291f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	65QEgZcYj2aroQwkfyJ0r7L+fz2Ur6nydIm63DvBpi5IHyf1fD+HPlhGdfs8fSFQ5QbUWO7rZAyXQTKK3fg41OjzPteZNWH95+D4rgum9KOlzpuYSWRTWOU1+1cOqekNkkPoGcgiMZCz/7GywJ3x+Ey3agwHrOz6EzvbmSXtzwNXnzZgI0cByp9Nt7KiPcSCYY9kSs1MeveZA1C6hUgiNKfVd7EKSA5nZdZjBeIjdkdYYmOX3eac5H2OnipN0Yr93COcunmYhtznOrAcvGbHuyPEmmtdUnaLcJUhSMqp34Qx68QO68AX6Sd3FQ4H6I1XDK7i2MyZkKux89rftnKNaSetoOViLX5HLhqXwbwlhvGkemsiBCqeBNf3fgNDDCmyDD7W0gXPmQpDgbywvXY0NZqvTXc8XgcPQlTzUsxbBakIfWDfNfU0hMOzNrCdbdO5skD+r5/f4XWBdCTnj7svyHeZEKI1NcNoe/5eI9kFIXLeRZEDUH8FoNv/bCbcYei38bg6M8CJPLFBuJQepxrM2w5YyYxRWRlX41KNRol2hRJNwvHgP/sXTp+sNYLiQ70q+fCIDEFjcII00yF7Q3n5Pm03aLkF/6PK8Tti3YOJdgasNoIiSsg42Qm/LCnVT9+Sdcd7iz/oDx+L5awCp0RhLcNnEaL5MEjoblYBKw4MDKjIy2pCa/KUti6C3+8ozEiHo8norQ8KmRHhxBB+ktgzJw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qe79LKS3PsdlqbyDYHuLDSqLyTnSbbcvW3Gf/10DlrJlKWGJLDDEgHThfOPoDv6F5RDBv5PGGiR+bZ1B1oL4wClcEi8HUH0xUFU74VI4opVU5i3waSxdtEmVKjwfvHIUVwB7zoTxKnSKTBIlAURrT0xxSJaXNg0rioCzdYGNUMbBsyaoCTU5okgvpGuOgpYwFrMrvWKyqQsA5ga4udkURIlHBcXwtVIOcgM70BJGTP+Wd/D+4YeEVGvJGFw9tInb7OYRvPmi7rhFCBTKid0rgBk0oEj+nRIrj+H2gxmSgBd2+UOQfvSI/XC/dB/QlCdQADa9cOOMVSCRNbanSFgGMEAnE92yJ1wSejQKIKojOEoUMnVbZEDsu4fLa5EFq9qs8ounPCqicRxsyeyxftAGyFwDuB6QIhZPrc2KpXMYleA/xF9mL+6Amgfi3+x0V59o
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:16:34.3423
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c44e1c81-83aa-4c47-9f9d-08df5735291f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6175

On Fri, Dec 11, 2026 at 03:12:44AM +0000, Tian, Kevin wrote:
> > From: Nicolin Chen <nicolinc@nvidia.com>
> > Sent: Thursday, December 10, 2026 3:18 AM
> > 
> > On Wed, Dec 09, 2026 at 10:01:13AM -0400, Jason Gunthorpe wrote:
> > > On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
> > [...]
> > > Provide a way to probe a vIOMMU, understand what its T=x translation
> > > is, and then handle cases where the DMA API is not using that same
> > > translation space.
> > 
> > I took the entire writing. Thanks!
> > 
> > > [Nicolin it would be nice to generalize the code along these lines and
> > > make it so a VIOMMU that is T=0 works correctly if the DMA API is in
> > > T=1. This series only handles the reverse..]
> > 
> > I somehow recall that we didn't plan to support a non-confidential
> > vIOMMU in a realm VM. But it seems that we changed the direction?
> > 
> > Anyway. I think this would be a part-2 work. I'll add to the cover
> > letter in the "Future work" session:
> > 
> > Part 2 will also generalize the bypass, so that a T=0 vIOMMU is bypassed
> > when the DMA API of a device is in T=1.
> > 
> 
> what about preventing transition to T=1 when the device is behind a
> T=0 vIOMMU?

We finalized the logic to cover any mismatch like that one.

static inline bool iommu_cc_viommu_bypassed(struct device *dev)
{
        return dev->iommu->iommu_dev->cc_private != dev_dma_cc_private(dev);
}

Thanks
Nicolin
