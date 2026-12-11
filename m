Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796960715;
	b=x/4wW831U1Z8Mt5fc8EoxKIPc+N/EgGwRD/zqz7bMYw1s3fxE7p/fxBshrS+9ZEiPB3z
	 RYMd3REqNJWnzaDUsh30ScI0oGaNQ0egZp1hh8QPjM1zxPc2nH0LcG8IpkP5UFQcTaT+A
	 hJDOQEEPH+f1W+zadyMVIt1uKhFr3leTulhF3ATvyNwZGD/ehlN3/Bau8V+Rxo7moq8Gz
	 6AjrEP9IcEUhNBze+7ZBAF+JvfTe7KOFJzpYF90E0bb1NZeWKNPQXI8PS8/MwRiF5c7We
	 5Q4wbI7n2ARBO8J0piDLUN7PeQAEaEC17gOk0l8/Clkh5wKvrjZbp8PgsOyZqLDRs0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960715;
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
	bh=NDW2PiA+gQYWJF9zcgP+ZufewpKqyvCAE02YTTuWT4Q=;
	b=HnnacicysTVe4h8AUTmtUo+G1JUp+x/8xBPDwp5G5F5pbSNTFaMss7u52Zu/kTwNRBlW
	 0Luihb2sbV6+/WDs9oaA192MXkxQBMSFG245mTOK245b+cMN1P2F66Vfo98xlsz2twRKO
	 47mBZden2lsY7IU/YtTvTaFo7tko0XxSPnQ9oiz7iRedeiU2y3bwr68RSkzPfuk8jw3za
	 IrLDAkx9Yoe+uehgmFjbG/Q/5l1ZAfFf/9E0g1dBtQaXObzCDQYWl8m7zJw4IwQy9PYzv
	 A6folVhmj3iYE4bz6UnNe6w7h6m2/0DmUiRDJ0cn/kvyAjH43OMeZMOeSs876tpCMTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=alUrjxVt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.18
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010018.outbound.protection.outlook.com [52.101.85.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FB9606A329;
	Fri, 11 Dec 2026 03:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FB9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=alUrjxVt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mrvdfMJnvoHcCXoH7lty+c0ZDF1w+xHxAd2ieG5qse9H+4/XXxR8db4QzXRork590XxGuJDDjIvhsEKZZcrC8dDRQfel7XNOuFlZ+DuEBliUQ7eIgnHqpstaC5SOdbNMbugt1OuQ96mcbPmXM6SboYzemPNY+7kX4Ju9KGyzsFTnvtAp5YmVP31ldup2p3A1N+xgiXtDWIcYICMA/T4DM/jixezoZj01XF27e40p1IXdwKAlGrW3t/evYkrTKGyX+t2AuxiSgCqlnRpp/bI4n24Z3huJ3zkX6Qo8QLz04RtPx8w14IsgzRkDHx+7LfcqAj1m9Vj/9/o/VQdgsrD1pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NDW2PiA+gQYWJF9zcgP+ZufewpKqyvCAE02YTTuWT4Q=;
 b=kracbsQqsXaSoG0YnVLIXBT2fjfzInoT/LT773o2MBNGbeGpQXS9H+gqFlJJxcvwF7CcbKYwScli4VUBUJNw/r0Jo+EHqe9wZCAb9DDOcdG6/IGPL6w/WKDKnu9BFyrZmc6tkVD9vU6z/iq0HoOKNV2wHPWOPijr0RMOfQR+ItRHMlT3ZMvqgA+u4rZ628JR801l90Rekg1DvQbRJvZQEEXc2y02QDaeD1V5FL5HcDd5svWD8+eZ2XMIdTsDTQbO9aKY2yjDsnt8PYY7bhGKmQ1kOIgcAT4VchGOSR3UkKFa0qdskVJp9Epqm6jJN3frk0+UN+jRGathrvJp3TGhRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NDW2PiA+gQYWJF9zcgP+ZufewpKqyvCAE02YTTuWT4Q=;
 b=alUrjxVtB/Mp73aRtvLSHjftNVNBZQYA22loekJmmsmDV/sy6XfsUYlf5tX6Q5FOVCFH3X5RjOr5C6k2HLn6JJCqgdWTPVUp1Q20HmYfDPGTt1OuxjXyxOlUhGJ7JZLE0OznurNXzgFjyj87YUcy3If9bRjuMrZTJwU7h3dFgcRgzTzwNNxBzCZwm0KlDXw0/DWcMuiK+XXQ7xptxh2bWn9HIuwqMHQO7vcouX/TXeZoCEKHArLbKt7u4z+v1PMt6IXo2F+g+69tIY0YpdfVlP/g7pHhnCV2CMogsDshusUPQcyGn0aymnbI+qzMajFoX5QnHMe0M4afAhqSXT4+7A==
Received: from DS1P222CA0019.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:44b::7) by
 MN2PR12MB4045.namprd12.prod.outlook.com (2603:10b6:208:1d6::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 03:45:10 +0000
Received: from DSM2EPF00000011.namprd02.prod.outlook.com
 (2603:10b6:8:44b:cafe::a1) by DS1P222CA0019.outlook.office365.com
 (2603:10b6:8:44b::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 03:45:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DSM2EPF00000011.mail.protection.outlook.com (10.167.23.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 03:45:10 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 10 Dec
 2026 19:44:57 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 19:44:57 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 19:44:55 -0800
Date: Thu, 10 Dec 2026 19:44:53 -0800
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
Subject: Re: [PATCH v4 2/6] dma-mapping: Let a device declare that it reaches
 private memory
Message-ID: <axtxtaRzSeC5YzjR@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <53daeafc85d0476b3add7cbaf897db1e935b658a.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB483500FCCBAA5A8C6EA103F48C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axmgpw2mGQTuc8ER@nvidia.com>
 <CO1PR11MB4835093106EDF101482167D28C532@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835093106EDF101482167D28C532@CO1PR11MB4835.namprd11.prod.outlook.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF00000011:EE_|MN2PR12MB4045:EE_
X-MS-Office365-Filtering-Correlation-Id: 2dd4d746-532d-4e6b-37b6-08df573927e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|22082099003|18002099003|10067099003|56012099006|261021135927099003|261102123227099003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	QmNvlnW3m4IFgE65pR+Mi/BVQFV0VQ9qiTGRqc9MIHffZDC69tVDkgxwe6pcANUy9170tll+US6qoEkyIp/VQc0NAjtci8Wy62Ppx93gl+sefaf4vICXnnYvIWXnr0uOaC7fbanMCdSX1BdBsl1FGCX+ozfr1MvgsnC8LsMxcXcV7Gtd0rcn4r/xrRmUyB7/iHl0tGB3nv8E++bYgV4cvJc8EUuOXv7VElWYrkMSFcvmRFZjtFZ4jgW1gMOJoeVOVqf1NrjRl77IA/ay5k0x6E5JZVEQW9Xfg53dGum/LrTQtFwVpluT5wEEkYTkcuGey4ClB6zBS574Jfe7B4GbHw4d4Bx3khl4Joia4TAI07w9U/D6WQeJbNJ7mejdP9oq1rFVSGM2iNczaSg4D+jdnEoUyugmqdKNEdE+kIeyey6lnC4uwTjgvlHJoguqr4FknbsdesxtG3DVtHYHLwPppYRdqpCRECGSzlH/nYU85igZEF3nyOpcA85YaIb/xKhQCaAdNOqOC5dB19MNp2am8eswEsKSALtny4pBEbMHidNgBIWNsDmKnfOYyLht6YGcCxNEECsS5aDQjNG4TJRLq40E1PfvX8UuLj/4R5kdpJln/aHV4s7AwI15xohMaLzBktcJORUXtPriWLBzkN1iHHsl/Xr+59X83ae4Insh7O5GoMiyzynVXHjzASwQ3V1jFX77cS2lFuI91YY0NOFPjw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021135927099003)(261102123227099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JdXFkUTguU3KafsfGlA6BmsMB3YQTJ4NASUKPiMNz0UFd3vSDv83tVfKCm8pHC5SOovFpEzHwknvrNyA1A7Q/p++9d/1g6TajJ58oKf6QFiaXMlcz5nFxuTzCxb8WRJBZ/Z+DH+GE4v7dHqbsK+IE7UZTALd/CfLKkb+abBPTAuB44aAKqGfvfIMLC7O1qaeBlOaZVFCiyGrmq+XlwwfUBantAZOvp9OwFtEQHwgzmSfOh+H7u4JOBzXwbtD9ddJOTZYQCPB5ITw3jQ4cvpQM1A6GMgNLEbPz/65qQ+6RPCxjjbQvUf1V/YkljUMAhtr/76i8b6uPo/1b9Xc6RVQQVtyVFWcUpfLClVyKO7savHZTBJzJJF6jDIjJQz0IkkdEfV70yCBY3GSAnKLIgYjh39k5Z9S8gaWQJR7ZIb7m8R3cVD6IJESnTh+svEdwWVt
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:45:10.2690
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2dd4d746-532d-4e6b-37b6-08df573927e8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF00000011.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4045

On Fri, Dec 11, 2026 at 03:18:44AM +0000, Tian, Kevin wrote:
> > From: Nicolin Chen <nicolinc@nvidia.com>
> > Sent: Thursday, December 10, 2026 2:41 AM
> > 
> > On Wed, Dec 09, 2026 at 06:00:21AM +0000, Tian, Kevin wrote:
> > > > From: Nicolin Chen <nicolinc@nvidia.com>
> > > > Sent: Tuesday, December 1, 2026 3:34 PM
> > > >
> > > > Inside a confidential VM the HW controls how the DMA translation works.
> > It
> > >
> > > which HW?
> > 
> > Hmm, it's just the confidential HW. I think it's quite clear by
> > reading through the entire paragraph?
> > 
> >  "The state of this HW control varies ..."
> >  "It reflects the current HW configuration ..."
> >  "True, if the HW allows the device to DMA ..."
> 
> HW is too broad. Can we just use pIOMMU (though there may be more HW
> pieces involved in root port) given the latter part is about DMA translation?

OK. I'll update it to:

Inside a confidential VM the physical IOMMU (pIOMMU) controls how the DMA
translation works. It all boils down to a single bit, so either the vIOMMU
is bypassed and only a bit of shared/decrypted address space is reachable
or the vIOMMU is used and all address space is reachable. The state of this
HW control varies per device and is an input to the DMA API just like all
the other DMA parameters, and defines the rules for how the DMA API builds
dma_addr_t.

> > > > + * @private: whether the device can DMA to private memory
> > > > + *
> > > > + * Called when a device is known to be able to DMA to private memory.
> > > > + * For architected CPU integrated devices their kernel drivers will
> > >
> > > still no idea what 'architected' implies here and why CPU integrated
> > > devices are special here.
> > >
> > > > + * self-accept using a driver specific validation. Other devices will
> > > > + * have a userspace managed process.
> > >
> > > 'userspace managed process' is vague.
> > >
> > > > + *
> > > > + * DMA mapping must not be active when this flag is changed. For CPU
> > > > + * integrated devices the driver should self accept early during probe
> > > > + * after validation. Other devices have this flag set automatically
> > > > + * before probing.
> > >
> > > does 'other' include *non-architected* CPU integrated devices?
> > 
> > I reworded to:
> > 
> >  * Called when a device is known to be able to DMA to the private memory. A
> > CPU
> >  * integrated device, such as the IOMMU itself, does not go through an
> > IOMMU for
> >  * its own DMA. Its kernel driver will self-accept with a driver specific check.
> >  * Every other device, like a TDISP PCIe device, must be accepted into T=1.
> >  *
> >  * DMA mapping must not be active when this flag is changed. So the driver
> > of a
> >  * CPU integrated device should self-accept early during probe, after the
> > check.
> >  * The driver of any other device never sets it. Once such a device is accepted
> >  * into T=1, the core sets this flag for it before its driver probes.
> > 
> 
> I think we really need to find a better name for CPU integrated device. There
> are many devices integrated in CPU going through IOMMU.

Perhaps we could just drop the label, e.g.

/**
 * dma_set_cc_private - Set whether @dev can DMA to private memory
 * @dev: device whose DMA access to private memory is being updated
 * @private: whether the device can DMA to private memory
 *
 * Called when a device is known to be able to DMA to the private memory. Some
 * devices, like the IOMMU itself, do not use any IOMMU for their own DMA. Their
 * kernel drivers will self-accept them with a driver specific check. Any other
 * device, like a TDISP PCIe device, must be accepted into T=1.
 *
 * DMA mapping must not be active when this flag is changed. So a self-accepting
 * driver should do that early during probe, after its check. The driver of any
 * other device never sets it. Once such a device is accepted into T=1, the core
 * sets this flag for it before its driver probes.
 */

Thanks
Nicolin
