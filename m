Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844626;
	b=SQZXQV4DQQPa8qqun/TszOmfe+LYYdH675ug/LOpTDEH2ndq1Uk4ADGvpwm8TJpQBb6K
	 Bb7AkJs0rgqMqfcmtSygp8T/rCLAhRERuwv7TTHu48Qvs6seoqPFvHtEInRyUzbDexgiQ
	 gd+UZWsGV2w5GX1Jh6QK8sFcd6yGHkMSVLbHhRvmaCj8Gv0zCvRDLHqf5gnqlrcwPIZX+
	 pYbiZ8vS1+gkb+iSjXkpxor9iLl58yk4mh88IHThSAaHRlyh2x7HPGeqDgPEaqW9A+WoQ
	 zsUgdFqPEMJnyxIhlOm05e9qYjnOUZtzqdruqIKJpMQFgEakxLWreb4Q8YXhSDYZvWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844626;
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
	bh=L7QNNRhpEUInJlzpAR1q7OEszRPscpdd9nQfRIWnZRY=;
	b=5JoVwS3cYBLnx+Xd/PJ4/CHZyXIz2CWU7lQf76zzYbnPvV5WnHPvnpNgtELmx3e3fnLH
	 UcydcqLr3rIFannLQELNBnNxqSZdVLRuk7O/7NwDZwLkuUCJR9hEOa906zSxeI1DNhBGe
	 3twG7FbKMQa6Rhys5DY415vVWHMc2QBRhcK74JLl+WlAD15gQab8bTVXhpksOoracHi6M
	 YOaGQo8MzQDhRZdta2dWLY23ywAvZNyC/Y5PS16FHm5kySmHYvglD5XMoAPBJtpL0VUqy
	 wcjIF/DxltIGVk0skZ1XMmJfxrwAc5OcKgAdoCM5ZR4BqEUY3hO/4ZwI/0Hfcw9EkFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nA1HTka6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.69
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010069.outbound.protection.outlook.com [52.101.61.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FA7606A32A;
	Wed,  9 Dec 2026 19:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FA7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nA1HTka6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QzzF6hDGiVrZwtFIyU0c4QVMDSGA+N+qEMRR5cFGOyYJujQiLCjZHfYx4dsCYXmb64cu83/4rIhJebX5kg0xcCdWKsAYHgbdl1emLrpXdMxbm5p4pLWLk4A8Y1J1Dyd3w8QWYR4W0TSkrnFzj/BKucVbpx5hOooEehd+weNey6BuarybY/HSNSJBUhvPcA0z7kbaF10h20YzBecQo1WrBZzwrZP5nHLvTRiOk5PpZVzsglwPw0aUPLKuGgkX/5R4APGNNwq8wLlfx4nLr01JAC7YmLHtEqzldoEZL9PymwUvGAAw17FisgDSOwUgIS/Luy2peRDhwK4U6lbAqHGXaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L7QNNRhpEUInJlzpAR1q7OEszRPscpdd9nQfRIWnZRY=;
 b=VKLjUOJR+x4Y/lJilf5tjgFBTE7oc0ukpOruJvsY2Dak/ci1RRugYrI/UWj2HXXEuw0SSMKgr2Mjv+IHfzSrm1DtIHj2nyCFeDy6fl9QiqCOg0JqJagCskHHme5BdYMv/R4CsrjfiF971eHzhwiCNNB/Z5ROXjBSw/toit6bZ+YuGEK30QRVaPUfl/9hBdHOEN3ZGmtsbTRgbFcMqDpnNlsWDo73BQ/eDpX55epdAJpeEzO9DSfoBUlDyBwJ1oP3CLDSODIFf+EczTXzvR32HDKhKZk6HSpgoSAyE2f8xy0VQm4sfCwANQvgukS3568pw7pX6zwDulZG2lyD7zqZgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L7QNNRhpEUInJlzpAR1q7OEszRPscpdd9nQfRIWnZRY=;
 b=nA1HTka6ZpIDR2M839Uj0OT1U7BxbSm7xKp1v0e8S0YY0V3Yh5Ea+h+hTUt0ICKqyM0sQ/pXAfLZa8WXFmPvxoBvKC4LXfUSoIWip9Y+Tt67uI/9m7hiL6r8YG1saPPzEhPzHP4gGLnSlMaqEtYNup6NPJ3o8P5CJf6AjnrfmJvb6/sf/mnO3QZexcBSzaFyx19QfPjzrAlw39TTlyYG1kW75OE3nS95/Wp+dS5QcG+WfGkStJTNGs93jMH+YvgYCZ8lBvh4PCDeHrpyG3H2uWlI0tcMWFHnw6ZjDX8uv93+qGnU/wIC3NkkLLCFC6GHCSqzU5/lvlIC+7gsbu8Jfw==
Received: from CH0PR03CA0116.namprd03.prod.outlook.com (2603:10b6:610:cd::31)
 by SN7PR12MB7452.namprd12.prod.outlook.com (2603:10b6:806:299::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:30:15 +0000
Received: from BN7PEPF0000009C.namprd04.prod.outlook.com
 (2603:10b6:610:cd:cafe::6c) by CH0PR03CA0116.outlook.office365.com
 (2603:10b6:610:cd::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:30:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 BN7PEPF0000009C.mail.protection.outlook.com (10.167.248.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:30:14 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:29:46 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:29:45 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.182)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 11:29:44 -0800
Date: Wed, 9 Dec 2026 11:29:42 -0800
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
Subject: Re: [PATCH v4 2/6] dma-mapping: Let a device declare that it reaches
 private memory
Message-ID: <axmsJqQ741Wqp71x@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <53daeafc85d0476b3add7cbaf897db1e935b658a.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB483500FCCBAA5A8C6EA103F48C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140328.GP139675@nvidia.com>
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
In-Reply-To: <20261209140328.GP139675@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009C:EE_|SN7PR12MB7452:EE_
X-MS-Office365-Filtering-Correlation-Id: aa108e6e-a193-405a-5af5-08df562ad975
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|36860700016|82310400026|23010399003|4143699003|56012099006|11063799006|18002099003|22082099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|261021135927099003|261028144727099003|261102123227099003|10067099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	W/p/Wqn5FYF6mhdsAwKu9bLICOMSAtE8ukxZozi2gM949ySjfg7V6dseJ7gv8agf3hJXdbjztPNBvahGyvBNDOMCOwVjk8SZSFgaC9G0LqMzR1IutYsFyt3N4+VR/kCgL3EX9dsc5aAAKJIRGudb2UWHWl3utCMOmP3qrk/pCzq7TT5T+4hENVeXXIbR5TMbYKBCpStP0SdaWqjmYfzKs2/MvH3SI6+5dRqXQn5B2z+L2Cz8Tt4JyHW2WpRtjm9q7/9/9J1qLENIutcyND61AsgKrpwqEeSQbby5Ym7SDaij7uPWuqRi6Kb4osfKVBPgE9DKlZf1j0VmwYMvSwEAPO8a6gJV9yxKHMcxkQ3lR9pO04ev/hA47yYcX8uPkj9GQJwqTOZ5CnVHNxz7zVY8En1UlAt5lvjYtZhdp/WYPjMXKch7WQcIcSlMykvKUnuepc7U7ayvVvsCXWHCsgyoLLxePT6nIJCZEZpkNNIOLPRnanHrAfxxARtns1aTa9xzM8ClNWoyeYm/1waI4QetA5rSquUGGzLRRItDlg9sm3anQJwR+DYiGFHohEi/sRNjT2lTZlB0UGxjEvCftZLclLkehm6VGfutUCT+fw77JxxmkA/VzGu+4XY+4y5dAinJGUro1uAR168B0v9+QgSijzVqlhZ3IKOvRambQ6jZ6xkhNdSkqbGfwnn91nP8ueUGBXQjbOviLBCmg/HBiL/spw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(36860700016)(82310400026)(23010399003)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261021135927099003)(261028144727099003)(261102123227099003)(10067099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yKqcRiUT/vod9ykzhmObrzEPlNnitJGE7/H/VZsIb6SgGUXZcYgoYpns5t3uroGm6ReT4JRTaqBLsHqLS/AxeV+1JCmYyM16LU2froawlYVRMyvhQo/Uy5cxvS4NcSA6kP7Fv2D1R1A0gvyBFXPym41tk7qLa9XwCKdxZYcM+Ih4alcIncsIbqLYRRD3ZSbR45G2bfIU68v+2rqtzgknsoD9RVLxc+fY96uS+qKMqgOQYUH1Yahacy+ADrvd9PYhX4M4F4/o2+x0fBs6ed7GxgJ4OlqpgwGnqo32YaL5XIOAE6A0f4AVxojlR1sj7mpxumkiGv4v1ywYrPvOEnYKjrcE1aUts750nV6EF0i7umaLV0S44HF/3BK1kPj2v7Q+QlCeRn6E2A7kLQ0yD68lTUBhD3GZl/gAUAV8Z6v0hgL9bpm4QrV5TT3D4ch/zVk6
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:30:14.5041
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa108e6e-a193-405a-5af5-08df562ad975
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7452

On Wed, Dec 09, 2026 at 10:03:28AM -0400, Jason Gunthorpe wrote:
> On Wed, Dec 09, 2026 at 06:00:21AM +0000, Tian, Kevin wrote:
> 
> > > @@ -604,6 +604,8 @@ struct device_physical_location {
> > >   *		ancestor device.
> > >   * @DEV_FLAG_OFFLINE_DISABLED: If set, the device is permanently online.
> > >   * @DEV_FLAG_OFFLINE: Set after successful invocation of bus
> > > type's .offline().
> > > + * @DEV_FLAG_DMA_CC_PRIVATE: The device is able to access private
> > > (encrypted)
> > > + *		memory, no shared memory bouncing is required from the
> > > DMA API.
> > 
> > is having both CC and private redundant? or just using private may cause
> > confusion on other usages?
> 
> Maybe we can call this DMA_IOVA_CC, DMA_IOVA_CC_FULL, DMA_IOVA_CC_T1
> or something like that to use the language I suggested in the cover
> letter?
> 
> I think CC is helpful to indicate this a CC related feature..

Yea, I tend to keep CC_PRIVATE as-is. It doesn't read redundant:
 - it's a CC related feature
 - it indicates the access to the private memory

Thanks
Nicolin
