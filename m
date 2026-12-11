Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797014610;
	b=MYoajwGPMJ6XSO6VvEIzZsuM+9CMRhps9iblCW7mbF2xpQKQiOpgRH6a/RM/hy7a9Tq0
	 0dSRPPsRkv/jj+xfw05zBlMG3VUuCBF1AqhSZ1ctf8ddsiemJ43NIW/EjAkGvemhU4fCc
	 venDCPPI8Mms9R7uPTbs0l2Qlq+WNKXHICb6D9e9oAfNxUKE5L+cHgBZ1FJpTLx6LmE7Z
	 CBzG8z9lvstxGoNK7MoGD36AhtP8Vsaant4t9hThZQj2rvOMXpqGOmBuY/tmrmBnf1LMc
	 GfWvMNYF/ZJKMF8oVZmhMypPiPbDmHXTjpDUQEGL64nK+DVvAO9BPeDvWfGH8jKod8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014610;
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
	bh=eHwrD7SNCY0AmmuPXE/iObu4Mt4Ye/bwhqUN7fTwqDc=;
	b=g09Ii5hdWhvi9FoQd4fFYBXNwQwNIDd0tzs+fXLODkFHmrlPEl8NVDFIPOf+Rk4bVm14
	 c+p5dOEsp/bpAEu4tY9OgsQq8ggp8Zs+h8k0LvLzS2ABdRrXwd7eKyTxyP7GXyIke3aCc
	 CFWe7u9ARnAogcFEohKb1BHii9o8e5Z2BpG+h0Vf97+dCVnSVSiwikJrtsAtDV+AO5JJf
	 thIME+XByLzudHH7kAIQ1fV6rXkeenCGbOWqeRneJexLXIVerMlp2cPAfsgPN5K+euamG
	 oOQQojFSIPSwcXb7P/7IFd5oKDtyNtT29mfmsjjuO/vmLy6OJDOJ5snr0ZaLjQT2LDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dlLJTB0W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.53
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013053.outbound.protection.outlook.com [40.93.196.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97654606A330;
	Fri, 11 Dec 2026 18:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97654606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dlLJTB0W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c92BesVl0G9/fICLxQByVe5dBPeK5RksPku0rJuxp+XYZ42hJdr8KvpW5qR6AcW2C0w+47ozZau+1eWYP7A0+BOZ75Y9RJhqucX/0Twj/GjqPV2MV/uZGcR9k6sYSBLoPeaOvt9lIElVRSAgHMOEpg4nEwN2398sYo4qn4hRmuplnAg72Oi/HXoe8Rdqef7OJ2bmJEcq9cJlleZjwbGe3GVkIQohfaCYOsfy/C+ERZzNTmRdW3m3A050muxR39MOfKr+IuXBPtwv6gKeXFabpKvWOpXQ+Cdf5tL2iCxjGybE4cXvNgwb/VkLa9F5CRUP3mQ9i05IM+8xvE0HfBPZYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eHwrD7SNCY0AmmuPXE/iObu4Mt4Ye/bwhqUN7fTwqDc=;
 b=jNMrtFEjHvJI+i2wB6D0Ey3Lnkb6Fx2BnQAYDGZ/rZtKj2u4GzNJwk3l3BCdrBHUz+Py/KTUsXeMWWoeWRb59qOkS1a3jLtw7w3V/GnAsnbzcH0z8ZBl+7vQ8VokbbBa1huLhEsttys96km1XFKOVTlJp4QZgh5JNWF9oLhKAoS3h4mTMSLkGz0TzrdUC/3JJ/DJKnVlbrYnvuuhtiSdRmGeUBejHENgCHYWzIfYXLa1bZRNKEJEE2UKpSTkxzhLzvPu1c36CFRQwMqhxSR5kzJ+fL7O5YLMIHqdAS5hjwEzuIkCPJBS8YHioyyhT9YZO7smcwrMkkFmyc3auZAitQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eHwrD7SNCY0AmmuPXE/iObu4Mt4Ye/bwhqUN7fTwqDc=;
 b=dlLJTB0WMXn3xbZhHwggoUlnL82UA5OlZYXv5z8c6KdYkFXFmdbxlwbALuxNFZW4uQ+1Hj+sL4kcKIYddI+rECaG/WsrSNEb44Ua6V5KXNEYKjuecIE+T1zZD+9eqvI+wh/OYm26fKfzj36me97B2qEs4fgw+V+9Dbze/fX0fj/LPdsaJfDBQcINYUH5rXFcVXgOT2MZ7xE3Gk2gbeYBEQNdnCrF0uNPdBfjDF1dXgpqrr7UHuoK7qusP+Kud9UYuvPeXWlTmYnpAAlymZoLRPnB/HVh7H1kNUcux5BoAtm+a88ig4xB9WO9Xe8FZk9G7UfbGt+kF9Mq4osaYE2Afw==
Received: from PH7P223CA0013.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:338::13)
 by CY5PR12MB6321.namprd12.prod.outlook.com (2603:10b6:930:22::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 18:43:22 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:510:338:cafe::79) by PH7P223CA0013.outlook.office365.com
 (2603:10b6:510:338::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 18:43:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 18:43:21 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 10:43:00 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 10:42:59 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 10:42:58 -0800
Date: Fri, 11 Dec 2026 10:42:56 -0800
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
Message-ID: <axxEMJHNYQEUSaKE@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <axmpUpcg4rJB+oKJ@nvidia.com>
 <CO1PR11MB48353156D0F827ACE240F21F8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axtrAC+uHLtTNZHy@nvidia.com>
 <CO1PR11MB48359B1C1CBF3D70031D46F88C532@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axt1bUcE+dkOlnoq@nvidia.com>
 <20261211154402.GC3036521@nvidia.com>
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
In-Reply-To: <20261211154402.GC3036521@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|CY5PR12MB6321:EE_
X-MS-Office365-Filtering-Correlation-Id: c6d5d572-b006-447c-d572-08df57b6a16a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|11063799006|4143699003|18002099003|22082099003|56012099006|261026121527099003|261021135927099003|261009223027099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	eAu/oySAr4GTF76NtE+hvcX3FyvipEk3K8tonS/QwG18nkI1Whr9NNbM3bErF3V8JyQDB2vJ3HeN2zYFLRZDbX3WP3kXbIlA2kSpfHh3giz+i/bbM25RT+Hpik3v5sDkC7af/hrc+Nr/ymATgfvFjbIbNqTJcQiyCYyiN28rWfsgbRuCPYQ32vZBNl/BHXQXLG1WTGJOSnLKQYxT+ChypPN722Yt0eWfjAlMS+HIwDcpRud5GZiso9KgkZjeC0/IZQxdhQcqZ7DjbskWdE494BfqkGOCtPWpGsdRDbevJ1S4joGyB/1EfmIDuqPFsDZrq+Y30AFo8jIm7hVk2IKHQU2AYA1AefwQh6dyBd6q8mUlEmvno3dlrNGlNLcx7xUWHm11Wv0+/hsQ/AGhvIGd3qM1Ta1gD7KvcelBhhEvOEvK1zGFS47v8NsnUuztv7alS8hVwbI5Shg/iTxzj4E313mlDXIG8YUAyCS4l1872D222kqgUr9Ec4tTPk1uxJbvrU7rbXrgF476I0YLwiBKk83fbk477Res2/d9iDXsXDXEbI6z771ZywhPvKT2GEbY5K84MLq2kOXJSOJE5ki0gc5hzBy5yhaBEQ5PFKOmhiEDZRxLA9qGSZw9JtUwPOUB2VCx0ONCKNb+XLGqDehAX1paCPp9Pgu5YZjqr01bHzpr8f10T0liXfVWR9DiVPutlK3ENcxDm55U8YYvGZY7/A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261021135927099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	j+Ps5M8X6UnIGmdTrXGVA2457g5R0gtsZDhRmu9Au2JdWeuErHbMiNzfnO7kSzki3TXKai/PjP9YiTh2U6YkpaBuh959lNmJA7/DL/HQXggfG8amFkmbUKC71Xzr+n6YqDjPMj0x5H88PK3RJjz0aWhgQxDFVQE9JSzFPdsa2prdvS5sgWvIvjoLuVu52jEWcYOxGc7JWux06EHevD7WVlHAXvtylat5dJrL9RSLS5MGk0O5kqwcKlyPduxVTEL8tOKTAETq6epdYHq33YT/RL8HDNLqVIh5rsemQrss+bgxz/nCevp8dD/iBhGZHeKh+ZkXXpMCmVvxpTm5+IT+4dz2qFF8GAdqhJ+LCgRzZoWkKAU0IMQd5WYRXwI0Xx5p8mf60lZ1ha3NeIazvFZQeMD02F8fKFlXZw1riqt0uJIGVSO4hnaevpHrB61DlS6F
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:43:21.2746
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c6d5d572-b006-447c-d572-08df57b6a16a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6321

On Fri, Dec 11, 2026 at 11:44:02AM -0400, Jason Gunthorpe wrote:
> On Thu, Dec 10, 2026 at 08:00:45PM -0800, Nicolin Chen wrote:
> > > > We finalized the logic to cover any mismatch like that one.
> > > > 
> > > > static inline bool iommu_cc_viommu_bypassed(struct device *dev)
> > > > {
> > > >         return dev->iommu->iommu_dev->cc_private !=
> > > > dev_dma_cc_private(dev);
> > > > }
> > > > 
> > > 
> > > I meant if T=1 transition behind a T=0 vIOMMU is prohibited then the
> > > T=0 vIOMMU will never see a T=1 device then all existing logic just
> > > keeps. No need to handle bypass and any other corner cases.
> > 
> > Well, the line that you commented on actually didn't make it to
> > the latest cover letter, as we finalized the helper above.
> 
> I was hoping the corner case is something that falls out easially if
> we make the logic properly general
> 
> If not we should block it

Yea, device will rebind the driver calling use_default_domain().
And we can use the helper so it sees the mismatch and blocks it.

Nicolin
