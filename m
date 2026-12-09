Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843899;
	b=NjjyFJ75fk2PqCP6MlBTQPXDLNP/oxCx2ofrr0MNQgrS1X7kaVZr/JuvHHW/iD6jV0tz
	 xMINaE7vqZDq1F3pxTscdg6PrJ9kQ0whbMnVXG+3Z4xH/8sgfDW5dZefFdhfIwNlB0VZN
	 NSHFXuFTl5qxkHLqH/36h7nSLk+WjfCPceSJCG3dQop79huJ4mi/kuE/Wc6SNIemaxw2H
	 VOLbaJE09VjCloerXcU3M0+qHRomi5Kwom+YSt8a7mz/65IflCF0J3R0U+/NNlc9GLWMT
	 MAP1bR8zcEBdUy8H18tg45NMV7X5pqEVKacMp1H5HFXElFq/1yrCHQkvHL/3ftZ2D4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843899;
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
	bh=N4MxvOLEboWewsGVOy7p1/8hz+Ks4NH5C1lXo09Uehk=;
	b=ifnkjDKGzJfkZZFrEFn6vwVLx/fZuXFbA+V7YX4ZpQSndXy1SKLPE9SALumhDlu8SHxR
	 FyZ6IiysUHBqISn259q5NDYt4zrzRVDyrpC9d326x1amXnKwY0pK/mV/BEXNGnvfJ57s+
	 7IIg6XvAZtufKdCp/JWe2NUYGrUf6u29GBP/65ikBWawL2y0MLcPcwU5OAVplHLLWE+vS
	 2YVEHQnaDWCmqqLBZFa3qifKeixhW8fTutNkJ35mqaqjt96E+WzLXon2NSDX2Fp86R1HO
	 wI9XOCMYXuAdaAajqLx+1iLmmqarrHWpXH2L/0/qTsBwVCYefIqCQv4QP6fyCFSxZ3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O+EAoseV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.71
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012071.outbound.protection.outlook.com [40.107.200.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755FE606A32A;
	Wed,  9 Dec 2026 19:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755FE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O+EAoseV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bzkToHaBiDvJnINDqIoqCFJyXjyuy7/FUvNdMcUIlK+hrOr/4lpP6ylCsDziOYFKujDUdLspcFwUTt0Yy/zCsAnWmkzydFsKMwGe2oxxGOITw5drxkII9+W6ZkBeLI50xZ3rzp8/8RgH044uC21rKuv3/LTe8/m9XRXwnsYiOzX6QXDreBTIXkUAUdGlPZErkFqsZj+IPs7voFCSxgCkT12MtPcRBM0as2Ugc+Biyl+RRqrffxkUzZz7zsduk2T263aV7JIERZjpAxW7lgOSaA25iWdwHm/b9uuLgQGbN3oesiz8HfklXELoOHn4rqXJDEQQf7lOlKvLHIWFB264wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N4MxvOLEboWewsGVOy7p1/8hz+Ks4NH5C1lXo09Uehk=;
 b=iw1ec5OxYu+6lmAIbRiBp5pWx4AHHN2bApCv5vTohZR6Bs6FzVXadTxc+j6k4i3bD2z8LbT47Gfe1wTBCxZQRmiGKH6iZSFKOv810446xd0FOQlq0CKpP+b9dfFJ+4IJdatKn2Dcj3+VTl8uqGhWcVa/XMAQfd85W2bAElPl4WySbZ6XKAcOyyUeqEEv/njHTzSAGTLZ6rU+QqLiixypvEp0nXED2O/YQSqAWNTDipCk6apoFwKlsX40DxBM0RA9NivbEmpd0MG7UkkjVRJKE+wowx2qY5jd1VfY00/2Z2Z/6BRm8xJhQ/y8DXC9OegaUpHYvvvrieAWspRJPGfYsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N4MxvOLEboWewsGVOy7p1/8hz+Ks4NH5C1lXo09Uehk=;
 b=O+EAoseVqgv24zRiUvCx6BJFqk2KyT0SAIDx+WkHiikJZbzjBnYHiKlhB8ltzEd4/rQNFyjnIziUbKmnX5uviutMYTeQ03SXHYIg6iVP97qbsup0K4fIOYtU1Nq9ih285AvWQhxcyZFQb64CR3sEgMIAZ75YZRGKop9zl5zW8M5xPcFzaLPwTlr2aBVoM6qgyFXPwqoygPyIN0CBKSz3R8vZafesN/BVQMuqILDK5kqM0cn9tLzIJd81wQSGByScDFkjYff2585qjJfrxQxz9kz6ITm9awsD66D6IiNOHmjsy3SmfFj590NtCmu7ixmqy3+biVv7L+Ph6eOtSkihmA==
Received: from SJ0PR03CA0274.namprd03.prod.outlook.com (2603:10b6:a03:39e::9)
 by DS6PR12MB600903.namprd12.prod.outlook.com (2603:10b6:8:4d2::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:18:12 +0000
Received: from SJ1PEPF000026C6.namprd04.prod.outlook.com
 (2603:10b6:a03:39e:cafe::67) by SJ0PR03CA0274.outlook.office365.com
 (2603:10b6:a03:39e::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:18:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000026C6.mail.protection.outlook.com (10.167.244.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:18:11 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:17:43 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:17:42 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 11:17:41 -0800
Date: Wed, 9 Dec 2026 11:17:38 -0800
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
Message-ID: <axmpUpcg4rJB+oKJ@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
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
In-Reply-To: <20261209140113.GO139675@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C6:EE_|DS6PR12MB600903:EE_
X-MS-Office365-Filtering-Correlation-Id: 2dcead7b-04c6-455c-397e-08df56292a8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|7416014|1800799024|36860700016|11063799006|4143699003|6133799003|261021121427099003|261021135927099003|18002099003|20052099010|22082099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rN0XEO5svhnK2gqFi7qYRKX0KSfp1chId/mqjRbZkPwUh8PjAtwYwP3iI3Y6gISV6vPPmuL2GmWK023Spj0VSdmY8bFs2oT8R6qbwP4/ffGMkdn4aKUinN3EgociYrIOn5LNhoHNvCxtEnmBeZophEaiQ2obWbfaxaZBr4wLLf9pW3EcPcu+lgS9RlntrLw95zhseZSnpcp2uvA1aXVcit0nPTpSOwh/m7aFOiBeT2597Vdc+/OS3YyaMoDKn8EJgXPnpS3CghCB2UjdEs3NYAHTCUZ4WaWkdiIsr1nLMX5VChNFkmV33LlTJSGcXySEvVv2wEZUCFf/k3zBMIy/bX6ljM6/gCI4NVlqcjhQ/vWipmXYnCd8rnGl+E0nhp0ykzbRI6PA8aituDDxVgysTpSexnZCiV9Gntep/VFHwRJbH1NXFbTYK6cfTCwJ5KT0uXVJ4Pfx3vzjkg3sIzzp4CEFXO5GtYy7VhEGrjM7g8N2h7qnKv9GSZ6HuNJawALOVH1VA53XmlpAa0/9Z+dgmKMl6wSBU9N9drQW6a/MtAnoPd6I1DQawwJLqwqWEGGmXjaVfYMTL1kpM2TMNqMLBQVYFUeUUDhdgzF+JOm9JTqqRgPGSWPZP6v1kDR0Q3E38JfqSkhnWURWOrzEx/46CmI3NmlFXq0DlfSv2c0p2rCZUUVpzQyxRzDVT/PIbwJkRK6Kx60N+rGVeWTHTebJPQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(1800799024)(36860700016)(11063799006)(4143699003)(6133799003)(261021121427099003)(261021135927099003)(18002099003)(20052099010)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZhG+jNZJE/I6DP5DSfjfQvo2VF5n6hQAJrbNo1vHCXYYUvyMy8se5BnDCdJE9l6UNgAuusA6unqrBFp3LpozyjsuZ8X7aeSHb8MsLgru6wG99RjdCv5qyBNMW+CX9J7BffdWJ1uYOS4wCopLIkiWOBXyTNRcaMgG2OuStipI3Qc0viTLC37Y5yNUVacUHAspXJbqjQ4SRiNhw7uLdaMTUk+4uIq5MH2jghPu6xx5kb9c3e1Lju5NynlmnPVkeLmFKD6WC73yyNEUg5Nna+V6JaVXJZtKwT4ovGIg12tNqCq/ghaX2xoPb5s5U999ugZNsBVISKuVZ2sCNzjeHWnPqZezRyT3HGNZKQE+cA6c7QsYxLKRT2L8YRY4OX15XoBtKpUgcobFwhBsh/DcycqLigEIDrUJI4U4FY6qQa/wdH3AoOS+kQnFEOtzJmmgfoXa
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:18:11.7223
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2dcead7b-04c6-455c-397e-08df56292a8e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C6.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB600903

On Wed, Dec 09, 2026 at 10:01:13AM -0400, Jason Gunthorpe wrote:
> On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
[...]
> Provide a way to probe a vIOMMU, understand what its T=x translation
> is, and then handle cases where the DMA API is not using that same
> translation space.

I took the entire writing. Thanks!

> [Nicolin it would be nice to generalize the code along these lines and
> make it so a VIOMMU that is T=0 works correctly if the DMA API is in
> T=1. This series only handles the reverse..]

I somehow recall that we didn't plan to support a non-confidential
vIOMMU in a realm VM. But it seems that we changed the direction?

Anyway. I think this would be a part-2 work. I'll add to the cover
letter in the "Future work" session:

Part 2 will also generalize the bypass, so that a T=0 vIOMMU is bypassed
when the DMA API of a device is in T=1.

> > > While T=0, the device remains outside the Realm trust boundary. Its DMA is
> > > translated by the host or hypervisor:
> > 
> > DMA is always translated by pIOMMU. Just about which page table to use...
> 
> Logically there are two pIOMMUs. Like Intel has two scalable context
> tables, and the secure/host is selected by the T bit. For all intents
> and purposes that is behaving like two physical IOMMUs
> 
> > > 
> > >     [device: T=0] ===> [hypervisor] ===> [memory]
> > 
> > so a DMA doesn't go to hypervisor
> 
> It does, it goes to the hypervisor controlled 'scalable context entry'

I changed it to:

      [device: T=0] ===> [host IOMMU: hypervisor tables] ===> [memory]

> > > After reaching T=1, the device is inside the Realm trust boundary. Its DMA
> > > may use the guest VSMMU after RMM binds the device to its virtual stream:
> > > 
> > >     [device] ===> [VSMMU: S1] ===> [RMM/PSMMU: S2 + DPT] ===> [memory]
> > 
> > what is DPT?
> 
> ARM's word for the mechanism that protects translated memory
> operations, since there is no IOVA. (securing ATS)

I dropped DPT. It's not that meaningful in this diagram anyway.

Thanks
Nicolin
