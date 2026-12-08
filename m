Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774117;
	b=J5GBas8lgO67BVSVaH3veGR1F1sBWQyWbP72vprYNGm3otcEe3Mgrs94+vlLPeICK5CP
	 ATSSr94mfYwGWzowKIkkCzRWVuhemIBOkCwUtGahXIpqmLcig54pcGOQIRkWhN/HmezlI
	 Z2P6ii2hLSznWE2W9AZ/jjhwjo2V7PNIgTMUA+35nVWWr7MtP0NvFEd4yCNqF1emkatSA
	 +9x74NHuTN78sc0v9fONIVl5icb50m3dTbkPVHgjxz4ICNaIz0KXeHXJBcLLYUIoWjk1D
	 VAZ5xydS34t3BtYXwxbB91IAhQpSHJmqUrYnOLI05IAiYRUEN5Mb4/+CER8KMsdy2mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774117;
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
	bh=ENV4dBouOytOZGpqHDtx6HThSG6nAvwRmATcAB5hfV4=;
	b=JT60eEgJ5GLEoZqv5bR/k6wLOYXvlBVUSE+re8lixQ0arGN1ymkPIVMMxhtMQlqL9KAI
	 tthbfebx1dswc7JS3IWUc9izujHMa6zV95zOtrmOK/RVyD691j1nZbG3xSaba78TOk9by
	 inmSWjm7TAMaGWwhU6G0fG9MvC/PmjP3IBufTFaWDwNj1LbUD3ayBfj+E0DknlbUn0EFX
	 1fRog7HRbK0evHwvOaz/DVTkMSPHKq7h1tm6jWd6MFaM3OfYZB9MIFbnOWUEZatLfm8wL
	 Hj5hbS+97kKGglqHg1dBlFuGW79rKbFck9il0hd4w36fY8cx8Q3HsA4ZUmX5jDyjrwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fYBSyBXF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.20
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012020.outbound.protection.outlook.com [40.107.209.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B9F606A330;
	Tue,  8 Dec 2026 23:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B9F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fYBSyBXF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CzWOvPumZ3LRVmoLZX1BTmcTrYsvGEXy/oZkjNnNGr1+7oq6Fxg3BUuGK0yqxntGD4C7Y4iFsMTUM8Zu1c134wZ1a4UQtw7B1xSntO5fXulhJtM4+QVWEFq9uha50bTk9E7ulrDuX5j1EkSwUvFUguf23Q/KxfTPrmNlSRY65191pGWqlXsLyHJYV8iLq9/T1BtJAm8akn+n+f+/3/TDUtCCN9WsZeUVh7hauwPPqcpIwCBR766d09zcT7Iqm39L7Ew0hx4Cv86e/uUKuFPylS/pevipkcrDKFTfno6HtWZW53noiyWqjZO+x2in7nuh75kHgaPs4KAVPzhhspLB9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ENV4dBouOytOZGpqHDtx6HThSG6nAvwRmATcAB5hfV4=;
 b=QIyCYmXk2fnHZPPLgpC+l1ee4KFPMooWT0CNY1dmxWOzKKtZAD94RryezDKMWSi7jGzydETuTWtW+kZkn++Ek1iFNZvbI0W+niT1XoPlg8acg0L3A2PMP2eso0wSI/8CbHbzrdr5NEwmejHHLk86xECou/LvaTzsAKDkSBQkQscT+mCSHgHRWfCViOYUsIxgp4gKgKBxTLNuwf5r79gTgllhNhc/A+74QWaYSZ5BEYn40d0XRm1K+EpEuDcFUddjK9uqx6IRnuXtz9VW0cfssHFRWM/tMhGiSvOHIieYy1Ofk2nC3RLA7BGXXz1f8IT13HfV8nTqRdoVpYsYtFQu+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ENV4dBouOytOZGpqHDtx6HThSG6nAvwRmATcAB5hfV4=;
 b=fYBSyBXFKdwED46hsAl7gmhm9vaOv95weBbSyvGn9cyr8Q0xZB6kOu9KbSg+PbVPanyWtMYQ4OFhA537NAP/G5L7vs/ypw7/r2AqGABSKaCduv+4ajhySPacXiET7JGKEMcrlKexBidhsxP8h8qUZCZSMWYkbw08SXTYX7f2jpylnfpKKg8hhcRYIp4osNyEont1LLbFM3/UAEfCVap++ualaT6HyECTHdkW6lAqllKNUYpgD5KHFuzxm+TKYQNekmC6TFQLl7obf3qOeh00FhNsDU00GR8OOL71gR/8QV6+mce7JS27wGNRp3MEhmfgkVVhLK7SvVwHraKg9YcH0g==
Received: from DS7P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:1ca::15) by
 IA1PR12MB7520.namprd12.prod.outlook.com (2603:10b6:208:42f::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Tue, 8 Dec 2026 23:55:09 +0000
Received: from CY5PEPF00000E75.namprd02.prod.outlook.com
 (2603:10b6:8:1ca:cafe::75) by DS7P220CA0008.outlook.office365.com
 (2603:10b6:8:1ca::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 23:55:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY5PEPF00000E75.mail.protection.outlook.com (10.167.247.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 23:55:08 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 15:54:55 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 15:54:55 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 15:54:53 -0800
Date: Tue, 8 Dec 2026 15:54:51 -0800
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
Subject: Re: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Message-ID: <axiYy+Vpp2ZoCe2T@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <179675319894.947151.6138163221081549696.b4-review@b4>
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
In-Reply-To: <179675319894.947151.6138163221081549696.b4-review@b4>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E75:EE_|IA1PR12MB7520:EE_
X-MS-Office365-Filtering-Correlation-Id: b098df14-7fb4-4c07-6143-08df5586b0cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|36860700016|376014|82310400026|23010399003|56012099006|10067099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261021135927099003|261026121527099003|18002099003|4143699003|11063799006|22082099003;
X-Microsoft-Antispam-Message-Info:
	FA4nPccKqYa18TgjpjASrk+0wRen0TU7dexAo4fsTGW0ZyJGSQtplZm851Owh3Qo4hL9g33RXkOhMOjmri4NfJ4d89m0YXKHBZuS/e8EoMbS4nuUV/jH3EehMlGgFdWj8Ypc7zUn5d/bANq1z6WsK5yf/TFlKroFGs5t+Am/oZv9OMrJvUZ9yM5MZTCFg3j/kCtMK9maNyUT/bQqIRvCWP/c4kRS0FbsLptA7kjD6Glxu38/SMu6oiPlutiJQ3rm2CPLiHkgc6dwwiYVm5kazez96baLxMIWE1roTqXOI1iwekkNraS1/SZMnd7dscCub3YKMxXuSOrjAUTHs8q3oBTfPkn+jO+4VXYuUnO6COqTPS7mM7dbBNLr3YU6TS+dUveX0fpyRL3GYJdM8+SO6KrNxlyG9ayX3gV4FBBgspQcbOUhZLg5X+rbqyik/oGoco0IQtuc9VJ58qGtUZSSq4k+E/6/V0fOyy3FmCPn2IpUlmtbSx7fUyYqXeuz2aok/d5tyo2u28hesjQJlTWCzIq6lW23c3iAxJMDHdV77IP7UG0h2WiFpR6dCUHjp5G6i1hUtMPBNliuK+4Fep58B3RpKOltXK1/TuvdeY3atOcLkhZZoB/blInJL82d2kaFd3sDp+CW28huIawqdkK3aP+16jpfxMr19q7U63MnwA1+jqnAcmyL0GnidB/h2v4Sigqx8PrPwgu6npRYmmhaDA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(36860700016)(376014)(82310400026)(23010399003)(56012099006)(10067099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021135927099003)(261026121527099003)(18002099003)(4143699003)(11063799006)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iUCVzvV/JT5Z7NjO6UEGrZ4ccXvPWZ1UdxqLEKSlDh3H3//IlNi3P0/BXqYUlykp4yJ1cQBs+4uw5oV3BF8DKo/c2Jpf/x5hrKel7QRK9kHgn8V6F7WNyw1AlGlZ1utCjC3zGV9AM9BhunfLTXAuVv3DjVpCdCfPThdIAoh3ZICLItt137Y4Sm4hLGyHoogr3dfJ4VIWLqEbATDQn4JquctzX2GFZWY40bRoow2JfgN62BUUg8l+7J9TXH4mnIsGJ9dWLNDSNMjo6zeATonQvBs39KBGVyFkfbBamGHN9cp3sur+AGImS2skmxZnkeVHrVnJPRA/Rm3M14xc/sC6Y7+MjuYgqmGTTAxrGFvQ3RfOiCvFbiWZ5UA0aeI9R8sSWW27EbhSHMB9c8+JrdO1ouUqXRI4k87Q1inXROx/XgTnmjcdFalcXQxchhdg2/TP
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:55:08.9286
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b098df14-7fb4-4c07-6143-08df5586b0cf
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E75.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7520

On Tue, Dec 08, 2026 at 02:06:38PM -0400, Jason Gunthorpe wrote:
> > [ ... 14 lines skipped ... ]
> > Linux's model requires a device to either use T=0 or T=1. Aside from MSI,
> > it cannot use T=0 for normal DMA once moved into T=1 mode, since the device
> > will have IOVA's that are not valid in T=0.
> > 
> > A strict IOMMU_RESV_DIRECT region sets require_direct for the device. One
> > such region is the MSI doorbell RMR that the VMM creates for an accelerated
> > vSMMU. The core then refuses the blocking domain for that device, and the
> > IOMMU fails to register. At release, the core also moves such a device to
> > an identity domain. Skip both for a device behind a bypassed vIOMMU. This
> > vIOMMU is not in the DMA path of the device, so it needs no 1:1 mappings.
> > Keep require_direct as reported by firmware, for a future paging domain.
> 
> This argument gets a bit lost.
> 
> We need to decide what RMR even means for a CC device. IMHO RMR is
> supposed to mean a translation that is continuously in effect from
> boot and into the OS. The only translations that could possibly meet
> that have to be T=0, so implicitly a RMR must be describing a T=0 DMA
> as well.
> 
> It has to be this way because the T=1 translation MUST be blocked
> during the period of LOCKED -> RUN, so it is nonsense to ask for a RMR
> on the T=1 space.
> 
> Thus if RMR only applies to T=0 traffic, by our definition, then we
> should ignore it in the vIOMMU driver that handles only T=1 traffic.
> 
> With that explanation your prior approach to just fully ignore it
> (don't read it, don't set require_direct) looks better. When I looked
> at the last version I was thinking we'd want to set the RMR back up on
> the T=1 flow.. But I can't defend anyone doing that..

Ack. I can revert to v3's, with a better reasoning.

> > Reject sysfs domain changes, driver-managed group attachment, and any PASID
> > attachments that would install a translating domain. The state is uniform
> > across each group, since all devices on a confidential IOMMU bypass it now.
> 
> I think this will not last, we need a way to set the target domain
> policy before we set the trust level and bind a driver. That should be
> done through this sysfs.
> 
> But, I think that can wait for another series which should more
> broadly make it so the iommu domain is left at blocking until a driver
> is bound. The default domain would still be allocated and can still be
> manipulated.

Noted. I'll see if it can just be done in part-2.

> > [ ... 155 lines skipped ... ]
> > @@ -4268,8 +4315,9 @@ int iommu_dma_prepare_msi(struct msi_desc *desc, phys_addr_t msi_addr)
> >  		return ret;
> >  
> >  	mutex_lock(&group->mutex);
> > -	/* An IDENTITY domain must pass through */
> > -	if (group->domain && group->domain->type != IOMMU_DOMAIN_IDENTITY) {
> > +	/* An IDENTITY domain or a confidential vIOMMU passes MSI through */
> > +	if (group->domain && group->domain->type != IOMMU_DOMAIN_IDENTITY &&
> > +	    !dev->iommu->iommu_dev->cc_private) {
> 
> I would reword this comment
> 
> An IDENTITY domain must pass through. A device in a CC VM must always
> use T=0 for MSI, and T=0 is always identity if a private IOMMU is
> present.

Sure. I'll change it in v5.

Thanks
Nicolin
