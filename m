Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847137;
	b=zdRvsJ00OlOrs9JcCeSWr4dtuUzW/7iyaAB1Zi7lK8H1M6mZCl7RcFbQblDDINDGyRLg
	 TWH4trqtuaC1iN9SIb4QBMKmFaS9ukfFEBVnQ+yxmpF0XEVTFk/aI396yJDP8py4a8SiK
	 zaUT/aYJGTgK72RyknmLMIAE52NouLxupOt2o8Gal2SyAm0yJwgZRlaE4Yx01d3yLrsL+
	 mzFmKjzAjpy8aB46MxP3MhA8RV8fjLFXiTIfvlv4ogQ5X/UqE2ugzLxOrzZXqsLiPvGYP
	 Dd49WpMcEi9qS8Uc9JIBfd5y0FyX+fL+XsFjxfDemb4inf4OCae/eiY+bL8Zx4jKlXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847137;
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
	bh=Nnw3QRVu2KQOaNdR7oPd397hQ0nRlK94HF/LK1tjM38=;
	b=YiIuB8iDesWfXgOuyTg/gcEwDijzDyZIvTPxP4XFhY9u93CetIK2R3IzYknEtvP+QSEi
	 BGT99NUe59Lh27Np9w7DlilvF2rm+UYfoSCNGx5YlYGG1/62mwsjWY7/wtf/rs70Tr3bI
	 iBKWEMngwjjxdIzsKb6qFGnzh4ztpR9hC5pRYopNjCDo4Hr7n114ijWP2RL0lBmpgLv6U
	 lXg9Kp6+/ge46Ii8zWsLa6nMYqDxX8OFs1T/n4tF9VWaGoMaJ7m9/d234Lxq1QlCmkGDC
	 P5qCU1n1N1pOO7d2IWMcKYBT36Gp72f613q+4CILxTWb8pGJ+yZDIm4VxXMkex5NqXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CRTChfyZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.13
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010013.outbound.protection.outlook.com [52.101.85.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47C1606A325;
	Wed,  9 Dec 2026 20:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E47C1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CRTChfyZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xHkQP4rE+CSL9AGDFi8JwLUMArPAeZkzRO5hQNmDqK58gmMhxQcUeQLczNtvRBzpjK8EPy00ptsX3HKGUAh87DYbB8A1lOmleq49un6Am1z6pV4qotDi8Uz8ZX8X3f+V6ze9UqHU9ZctHBG+dTPTL5x6i9QyMAbQBxR1u5bk9znGyrBMw7dlCaPj5Y7WtQzyuka45+MEsEktro0SmBBc2fW2BZqdhKHAObhXMcI5tlr9Q2jMHUNPmDVJbYP0pSV+M6tOJIfuoWBYAHGbdWLeNON/aBFrx6VJ8IPnbSBiO1WJpJbP+2mCzcyf7WSF5N4TrmiYCx+zc3Zdma0yyh3ZPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nnw3QRVu2KQOaNdR7oPd397hQ0nRlK94HF/LK1tjM38=;
 b=KJYXXhv/+ouaompgElAT3iFwCJpmp4KeUo/b0IZwmNcuCzZ1H/qsSC5K/5tlcl+XYBS4K9hfn0H5K+crJ7mxVfG32YI2zc31ENHWw0E8L7t9ozlXLCfFVyeKm5wsEUisZbL1ITPpgSh3dUkOtmy/c2IVWMXsgz8D6bFfDumRHPPoKgq/CRs6AlKwKuQ5sFfOV4LE74He7n/mCRhis9EWmt3X3Cpt4UXIKwNrqh9mIVH5A+zz+citqLh8XuVNYrQKPYgRTtmMy8t1r8MHXAPZqTqmcQ7Pbz5a6AQ8f8O5HPRWpDQBV5Pwg2FGldDyvE344Cxiffvwf4VhgAKrlCdyRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nnw3QRVu2KQOaNdR7oPd397hQ0nRlK94HF/LK1tjM38=;
 b=CRTChfyZ22GmEObVxxs85Wpaen6f3BwKoFSKhfogGQ9oaePPfzBKL3MQWW/DfPIccrgd25UCMYmqnmXU0FO7TLSj45OnYPjpxeNsu5V/xoS80Ti8exRDCfmUAZm5dzIIfTZ0TGSXCDyYYLDbx0Ds5jM9E/ZZYNqzVTuBlFpUTxoB9wVTJy4eFC8avxniW9tQDFBFwoGGU9Ew2euxIICzq1VuWP3QNdZYxtAeb0Pa0aINM0sdjWD5Br4nbDimxJj+YcZdhlFYIG8QGl7xFp3SL3DlHgh3kyDHcA8VEO0X81Yd7RmFNt9iEeRxjRZWKWNCTz78TOZ4FBS4SvQxS+nljw==
Received: from PH0P220CA0024.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:d3::29)
 by CH1PR12MB9574.namprd12.prod.outlook.com (2603:10b6:610:2ae::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 20:12:04 +0000
Received: from PH7PEPF00000009.namprd04.prod.outlook.com
 (2603:10b6:510:d3:cafe::77) by PH0P220CA0024.outlook.office365.com
 (2603:10b6:510:d3::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 20:12:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH7PEPF00000009.mail.protection.outlook.com (10.167.243.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:12:01 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 12:11:35 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 12:11:34 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 12:11:33 -0800
Date: Wed, 9 Dec 2026 12:11:30 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: "Tian, Kevin" <kevin.tian@intel.com>, "joro@8bytes.org" <joro@8bytes.org>,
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
Message-ID: <axm18tinevsK2w0f@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <axmpUpcg4rJB+oKJ@nvidia.com>
 <20261209192305.GB1712763@nvidia.com>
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
In-Reply-To: <20261209192305.GB1712763@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000009:EE_|CH1PR12MB9574:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c313909-32ac-4c4a-891f-08df5630aff3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|82310400026|22082099003|10067099003|261022075727099003|261009223027099003|261021135927099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|18002099003|56012099006|11063799006|4143699003|13003099007;
X-Microsoft-Antispam-Message-Info:
	rEhPcZQ0njcCdM+sBQRIc+qedc80WRqmC9r36xhOi5Rb3y1xdJMV+dT8tt5Ex3JwOiQeGmAkq0yxCD8kFoYIRAsFb6P5TIVi3frqlK46QeBLpBXJ3Y/JlwKaLXl1a9AvAfU1zC5bX1JWi+sNioPUwbd5V4wIIHBx7indL1qhaa1D080QaVQZIQ2Gaz5bubwSd6M5ZWUXey1VUteWCKGddxdUV5ZrJw9jf+9avQW49YovBrzAHQ3Z2xBoFrERcovDSvnCpCkQHWppi6euf9RXKj4/tNbHw32owWCXK1WmlKt0j6qd6GbZtxoYbpaWLZMT8mcilJcxgnn1p9BF54rxP4SYRFCRO/9xL+DNHPo2wgWb/4vrerCG+iZgPlBRVxFizKUPeQWH1RPyA/+d51gkCKFg2n1DecZHtwuHuKmaZeKswY2uV71ZJwiz63LjGhTsId5vya+rq03LY/upVlUZC0dHKy0czbg0NKAcYaT6aSOvqhqCKH04fdZ6NYZxgnR1kzDu6dautdvMO2v3hFaJmMgKwcxJw9R7PNPpbyfYplZ7ouRCLbj/IRt405ZKdWEqllPEMUPs0u6Cw6RzN1XCmlT7DCUYpi1f3IGWJ6TGKLbC/qogyQ2BTRVRNg8X/23pUwudsVNRvMCg5/lgz5gJfboX55e04Xeq1mzEINpGG9erT0LHx5lBBmOu1eJNL2d1PuM80rOCEIyTIPZ1OTO1VA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(82310400026)(22082099003)(10067099003)(261022075727099003)(261009223027099003)(261021135927099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(11063799006)(4143699003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bnGixzspunLemc60lx8CsFVVDZKQsvqGLVe0afikJhtv1CbboFLMLfUhRSSGxlBBR2FtMLlrHWumF4YAalHkyJBoN3ciM4rFs5HsWhUdmYz6FV5OMZfHruFFjkhVhvIoSHuyfAyIco/QrLItlgfbEAEOvuEONwz2OiHqYJEmqpgdnWGV1kG2VgtprSO77bBBxAD3BkuZBumISZXi81qPjztZsLE7CdWdWBXToyjB4qfiTTGpLY2oaSge48gwVty9pwoE9NH1VxmNY7gAl9pOzzsEGvZ2ChyOEcYf+yzRGlIVS4AQZokws6Oz98dxmCWJwBjUqS0jIQLlZrmzBdv728ytkp7XMQCECMYI1SPmpyNFiBIPNaSh4enzFMKumSA8VBfO9eTa0GF7mFvBvW0Wa/TXi4tNOHw42flMgzSNhNUiXOCxTrzm8Vz+dG5DrQ72
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:12:01.9380
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c313909-32ac-4c4a-891f-08df5630aff3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000009.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9574

On Wed, Dec 09, 2026 at 03:23:05PM -0400, Jason Gunthorpe wrote:
> On Wed, Dec 09, 2026 at 11:17:38AM -0800, Nicolin Chen wrote:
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
> 
> I don't expect to ever see it. I was hoping it would be a tiny
> generalization to the logic and make things clearer. Instead of
> checking if you have a private iommu you would check if the iommu's
> iova space matches the state of the active struct device flag.

Sure. I can change it helper to:

/*
 * A vIOMMU translates either the T=0 or the T=1 IOVA space. The DMA API of the
 * device uses the T=1 space only when DEV_FLAG_DMA_CC_PRIVATE is set. When the
 * two spaces differ, the vIOMMU does not translate the DMA of the device. The
 * translation is then identity, as if no IOMMU is present.
 */
static inline bool iommu_cc_viommu_bypassed(struct device *dev)
{
        return dev->iommu->iommu_dev->cc_private != dev_dma_cc_private(dev);
}

> Then there are only two tests, if the iommu is confidential so certain
> things like RMR don't apply to the T=1 stream and then if the iommu is
> actually in effect for the struct device based on how the DMA API is
> being told to operate it.

I see. I am splitting those two tests into two patches.

> Maybe some of it simplifies further, like maybe it is the blocked
> domain stuff that is pushed to the next part as a general leave the
> device blocked until a driver is bound feature.

I somehow made such a change before:
https://github.com/nicolinc/iommufd/commit/60f9f9bfd3a7bf8c0b7534f98ef8c3b2e2c1c3e7

It was a part of the discussion for ats_always_on bit, but got
dropped as it wasn't the hard requirement at that point.

Also, the change was breaking some use case. So, I later had a
followup WIP:
--------------------------------------------------------------
@@ -599,6 +599,7 @@ DEFINE_MUTEX(iommu_probe_device_lock);

 static int __iommu_probe_device(struct device *dev, struct list_head *group_list)
 {
+       bool is_pci_bridge = dev_is_pci(dev) && pci_is_bridge(to_pci_dev(dev));
        struct iommu_domain *old_domain;
        struct iommu_group *group;
        struct group_device *gdev;
@@ -641,12 +642,16 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
        old_domain = group->domain;

        /*
-        * Block translation requests from a device not bound to a driver yet.
-        *
-        * IOMMU_RESV_DIRECT (require_direct) is an exception here, because it
-        * guarantees that the device always has access to reserved region(s).
+        * Block translation requests from a device not bound to a driver yet,
+        * with two exceptions:
+        *  1. IOMMU_RESV_DIRECT (require_direct) must guarantee that the
+        *     device always has access to reserved region(s)
+        *  2. PCI bridges (pcieport, CXL) skip default domain setup in its
+        *     dma_configure callback function due to !driver_managed_dma.
+        *     On the other hand, they require the default domain for MSIs.
         */
-       if (!dev->driver && !group->domain && !dev->iommu->require_direct) {
+       if (!dev->driver && !group->domain && !dev->iommu->require_direct &&
+           !is_pci_bridge) {
                ret = __iommu_group_alloc_blocking_domain(group);
                if (ret)
                        goto err_remove_gdev;
--------------------------------------------------------------

So, this generalization would need a bit more care. If we decide
to do this, I'd try with a separate prep series, before part-2.

Thanks
Nicolin
