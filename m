Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841689;
	b=x8iuB/wGJb2d6zrGS2S1VZ7lcnFg5RxPvltquhinbyE+yArHRKcJwrHdxkxhiSSpd4My
	 pbV7xwTfNNhHci2M6/ERaxTXuZx81DPg4cP72V866ozKSVEFtHToRXpqcn+TafSiI5zwf
	 yJFGv1ojLYhUArdox6OsuNX0DFRlH0dYDDU0QhcPqO/j6pSpABMzn9Vj5TZ95erM//jE4
	 05I9dw/n6Nm798FcTTxcSiZlRK6F5PIhr61RSKkjJYm7UQ+XqxBNTxmmLKljPYCRBSM/r
	 FISxyyJzHujXEhxINyOHlMO1IEy9DHIvIG+5EcUMQGms2gjbkUGNYkKLzgUa+WlXM7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841689;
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
	bh=b6+sjpp1bkFNQcs5A6qIsMpzOx+1iloSkY7KywcNMB8=;
	b=TNEv2QJBykCySCOEd7LH45bmCRZkdz91ISzXqpv8FATYfULvQ3WT2y+Hwd48UOHFCoLp
	 FdOK2Dct+j/0DUlToJKQLMzzkU2Z8pAE/dtEwL5vhYf0466AcazgMlJwsHyTSrWyxNwLM
	 JMu5vvF4l1AYJyjrjgO2Pj1PvU+LfHnZC4h9bxiYwKliDdnnhrhcPge/HbCl8TQ2egycb
	 Wq7M3jyIKrS6dtee2Dp+qN/qs0ZamJcOLKFeGm7QS+mtNm3ZVa5GF+1eduAdWe4eobCQM
	 EhKKiYfIlZh4RAhBICQ1Y8gnZVrmlAwdIvKqLMTeMdJ6fEY01zic6Xeulozb+byikog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gqseamt9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012043.outbound.protection.outlook.com [40.93.195.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337D4606A32D;
	Wed,  9 Dec 2026 18:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gqseamt9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ad07hBAZK8jzj2fJaPFy736qdxJKD4YXNu81cWr4dDBCkRaokttQV5679a9TLK3zOVr6/GlQn0uJWFZ2D933UahkBNYRuRgcZHwSP47K5WjFqu6JX31wIR2nLRKxMZBjF5xog9EDPfy530D9aRp+KejSBMMQ2gBWy/stwvsBHj+DOq8SgI7KoLICA8usbom3z5fxtIc07rgzVscs3Xh+6TyMZm8Vpu/HdFb7U+oqhcW5+PfofDjHJOKrvN3MSvDcU3AQ7twgrlb2MiP7IfZ10MHv6bW/eBWbEbhE401XTqdBHYvSyDny0RsraiBPS3k1wywldqEAq4cV3bk1y3T5jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b6+sjpp1bkFNQcs5A6qIsMpzOx+1iloSkY7KywcNMB8=;
 b=SgvzmZX7NwciynNT8Lh3UoJzfnyoxLt48Pfaqu7ZWEDyOgE5sMtYjmJ2N5WlsnYExbl0vFqQu26VFHQeOg+/fGADGPMf9NfXrU6lbewkZ8XbilwnZYPwKhTr4aP2qGUuJXzEYG6xEhssmXENsBLhswaotKgfjpWIZNAIRp6h+0EdJa3SPNgvhd9q/ouNRJKNtuKNAnQBXEkTL0d95I9mRzXYvYU4LukpTtfL3mKIqhojxPbdGImK7m1azvnA8V3WDdkgjjG5DGbVH2u3CLWzZkT+2pMEgLPXsg8E/TDM7Txc6OtPOUXlxzDRpnM3pqQln1izYdzyaHiSiebSKKbrYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b6+sjpp1bkFNQcs5A6qIsMpzOx+1iloSkY7KywcNMB8=;
 b=gqseamt9mFwLzTRUew01gwevk8XQu48FPr408fYKIXXSkGKtAHsuFNJXx+kHLqdskrr6b4CoIqGaaV08JX/8TlnqxDZaGeH90ny4PGt1jnvVDyOouI5D9gj+BBjXYnCVfZHrGkfA6goJ/vawXdmBGEKfF1SwJLxIRSUSjl34vcK9hzPyhfNtra/astmlVrcdk+yf6SCoo0XHAfzgdNiMB0yEWG4HgybkWSwzUeB3SgTo8RR30MtoQ/2iNZlkIynaEsnBWhQSTKP6Ui5LjdEF728Cf1Tvp4G/rCMg2CM2g81CmsPeFt6mO5W7YAWTrabbP3EWwQ0/knHc+4dU9+LT7w==
Received: from CY5PR04CA0029.namprd04.prod.outlook.com (2603:10b6:930:1e::20)
 by DS7PR12MB6213.namprd12.prod.outlook.com (2603:10b6:8:97::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 18:41:14 +0000
Received: from CY8PEPF00000057.namprd21.prod.outlook.com
 (2603:10b6:930:1e:cafe::aa) by CY5PR04CA0029.outlook.office365.com
 (2603:10b6:930:1e::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 18:41:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CY8PEPF00000057.mail.protection.outlook.com (10.167.247.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Wed, 9 Dec 2026 18:41:13 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 10:40:43 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 10:40:43 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 10:40:41 -0800
Date: Wed, 9 Dec 2026 10:40:39 -0800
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
Message-ID: <axmgpw2mGQTuc8ER@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <53daeafc85d0476b3add7cbaf897db1e935b658a.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB483500FCCBAA5A8C6EA103F48C552@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB483500FCCBAA5A8C6EA103F48C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000057:EE_|DS7PR12MB6213:EE_
X-MS-Office365-Filtering-Correlation-Id: eb6cc6eb-523f-454d-52bb-08df562400a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|7416014|23010399003|4143699003|11063799006|6133799003|22082099003|18002099003|3023799007|261026140227099003|56012099006|261028144727099003|261021121427099003|261102123227099003|10067099003|261021135927099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	WU1nLPswtaqBLy3cY1WSd0tdotbNLA5IjRB4p1qvBa6XoZJAuHYeXK1IbZ5tZv0Wd2lhl0MOdkpY+Ne6V7hAGZDaoKPZCNsJcNqv8PvRIo7nGvYSZsFAamMXCJaiZb8JoGGZHOyPDtC5apE2NPn40O2hjUct1J99nPao95aXzIEgIYRoVo4irj0JPakHj5eN1x5VMURYNohQtazb8I8Bu4yUb2UesuvcTeVeXOAlXc5UpZPB3v0eF2ukTbZnwGXOIQv4oczOgyUYaihGy1qXFOdMR+esOZeuL/+0tXsKV+z34rDIWdTO8hdKMsTd9iXW7mobW9WYrFVd7Q0OjBgEHHagVS8ExC5S/xX/MjfSR78VCuD9qpajL4y0xjqqISRxRxAVp5Hy8WNU9TTCrCDIPlTe1HhkhynOuGHXA0OZaUFSI6V5msWUYagf68G4LxVPc9woVMxCfB983n7S1XFHP5k33HxBz/ZJEHvx5jSyMrK6yY1SUzvON+OQkl2t46swWAa89FN337dF3pm/xsxjAsKqn3kbfdB7GQvU4hpV2/JeoEBVPhtw6JySV4gexXyeFfd4JGV61y/Ayr3i7ad8KQ74Q4AGzHLLv6i9dnywJ73WimQlshOrs3d8dcOIG2W8bctXJPKBH7kD6To73MkC6S1VH/aeCP7gKhSOMRHsbwbDsV2olg7QkFjxS/kVLdoCM5mVc+wpH0sEb6QdF9FoUg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(7416014)(23010399003)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(261026140227099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003)(261021135927099003)(261026121527099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tj+AcaEmGju9z4ZiI3jKv1UzIeMr6BJEO+YtpnqEfSERkETM8YlPEJIlAYOxd2w3P3uqDItBLKaxp9S0xXyvz3JHQOXWA+kqjFY58lDYN5UUZXfrW0k8VA64mlYktzm4HZzESA10WP5iOf7y18WlZ3ggiSwLivoK8WFCvjbigbdap4USTezoSDOq4NKDMWjVp0eFYFdBRJUTlBRfXrN68hKmi1H+R80u5T4Ywx+/uTKJIlC7QpLcRKbIyERkqTUzSX36w4fyvX4Csaztd1lTokPpWuXzBzVkWnDgtXwqvQiHZRX2e9YiyoBI4YFdwmw3CBllWkjNkJU+6DEr7PUVsSqZQE38NeBVQjcZHChMoTXfO0t0egt94kATV9iFVlhTJgqpRoLzCv6/YN3jkl4L9eStUJiq3Rzk3Rfm/UmL+d5CGZqTxKP9zpv6VVi+QcZT
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:41:13.8474
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb6cc6eb-523f-454d-52bb-08df562400a3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000057.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6213

On Wed, Dec 09, 2026 at 06:00:21AM +0000, Tian, Kevin wrote:
> > From: Nicolin Chen <nicolinc@nvidia.com>
> > Sent: Tuesday, December 1, 2026 3:34 PM
> > 
> > Inside a confidential VM the HW controls how the DMA translation works. It
> 
> which HW?

Hmm, it's just the confidential HW. I think it's quite clear by
reading through the entire paragraph?

 "The state of this HW control varies ..."
 "It reflects the current HW configuration ..."
 "True, if the HW allows the device to DMA ..."

> > boils down to a single bit, either the vIOMMU is ignored and only a bit of
> > shared/decrypted address space is reachable or the vIOMMU is used and all
> > address space is reachable. The state of this HW control varies per device
> > and is an input to the DMA API just like all the other DMA parameters, and
> > defines the rules for how the DMA API builds dma_addr_t.
> > 
> > Only one bit is needed, so add a DEV_FLAG_DMA_CC_PRIVATE. The bit only
> > has
> > meaning inside a confidential VM and is to only be consumed by the DMA
> > API.
> > 
> > It reflects the current HW configuration:
> >   - True, if the HW allows the device to DMA to the full address space
> >   - False, to keep the current confidential VM behavior of the DMA API
> >     unchanged
[...]

> > Like other DMA API parameters it must not change once the DMA API is used.
> > Basically it should not change while a driver is bound.
> 
> 'should not' is weaker than 'must not'. Not sure about the point of the
> last sentence.

OK. I'll drop it.

> > diff --git a/kernel/dma/mapping.c b/kernel/dma/mapping.c
> > index 82e701648d604..ded585b39fb92 100644
> > --- a/kernel/dma/mapping.c
> > +++ b/kernel/dma/mapping.c
> > @@ -501,6 +501,27 @@ static void dma_setup_need_sync(struct device
> > *dev)
> >  static inline void dma_setup_need_sync(struct device *dev) { }
> >  #endif /* !CONFIG_DMA_NEED_SYNC */
> > 
> > +/**
> > + * dma_set_cc_private - Set whether @dev can DMA to private memory
> > + * @dev: device whose confidential-computing DMA access is being
> > updated
> 
> not sure what 'confidential-computing DMA access' actually means here.

Maybe:
@dev: device whose DMA access to private memory is being updated

> > + * @private: whether the device can DMA to private memory
> > + *
> > + * Called when a device is known to be able to DMA to private memory.
> > + * For architected CPU integrated devices their kernel drivers will
> 
> still no idea what 'architected' implies here and why CPU integrated
> devices are special here.
> 
> > + * self-accept using a driver specific validation. Other devices will
> > + * have a userspace managed process.
> 
> 'userspace managed process' is vague.
> 
> > + *
> > + * DMA mapping must not be active when this flag is changed. For CPU
> > + * integrated devices the driver should self accept early during probe
> > + * after validation. Other devices have this flag set automatically
> > + * before probing.
> 
> does 'other' include *non-architected* CPU integrated devices?

I reworded to:

 * Called when a device is known to be able to DMA to the private memory. A CPU
 * integrated device, such as the IOMMU itself, does not go through an IOMMU for
 * its own DMA. Its kernel driver will self-accept with a driver specific check.
 * Every other device, like a TDISP PCIe device, must be accepted into T=1.
 *
 * DMA mapping must not be active when this flag is changed. So the driver of a
 * CPU integrated device should self-accept early during probe, after the check.
 * The driver of any other device never sets it. Once such a device is accepted
 * into T=1, the core sets this flag for it before its driver probes.

Thanks
Nicolin
