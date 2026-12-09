Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796839556;
	b=IMnL9Iu2lKUg2/a99rKvM+UavbveHz/5eTI/WVieabgpHqGYPC+9TxLNQerRavAzNfL5
	 rjHeRB8MtCKhTaVNaEtxGmJ95RNKLuUPCg3wlYNRnpK5E8YhCK9LUFMYbzY6w0O1C82c3
	 nlI8GXANXP4rg4D4JqkQSqY4txS1is5R55ZgIye95R1YBQeidDwWKjr1+WrwVLN0M6dBO
	 t1jd4NKkxQYhDZNV3aEeAiDVsl1IKwpZT0HsxrvOoZIFVEamv6M1JWJwD5VUic/MA11M2
	 hpZoQw/Cxf2nvthS4EyjqtK/TvwtMtzmzyri7cbOrOXtg4wsvqvsy4rt3XDxUDcbTUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839556;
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
	bh=kj7PIaJQUxqQpRxCN67EzLtesjEFnWUZCg/4ISwv1A0=;
	b=cOMvUxRNB38YTYFk2ACK3JOIJnyzaHscmtGS1aDqxNvwqK6fZzmdJrBNnexa5bw4DuM8
	 mgDr7WmtS5UXNh27LmlN0+1LD+ty0Ga35xgDs74UFBzHWQtF2O7rlNymogEKyJVqtTUIY
	 womsoYLKoF5+8hsjY4Q8GWUsOtDW8HQIns7lNxEUtgk7cM22COF0k5e8LZwpsOY8+9Avj
	 JB5bCc/9yOrtySepSYhJvESGjCUG8VKi9qiPFtTgQm1YbOdH0r1IHSck0i6zs2IzRdun+
	 Xfnhduq7zBOqKQIwsCfuqxHp0sYrKiXmMkYon0Ba3wr5pQi/KcRAYrMW0WStYgYXESQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MI0U8iCo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011016.outbound.protection.outlook.com [40.93.194.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D321C606A31D;
	Wed,  9 Dec 2026 18:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D321C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MI0U8iCo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DE0XUq+cY9ShwzPWt76uiB0X0GwcABeV46AGGCUbCDafwwQtUucyKJJmB0XojyYyAG4AzGgPMboXZBuwH/aYWb1bSjRKlbZPgaYFhWOMtJ8rWL64bTy6oE8thZKXxLBHu5GqYVH+t3f+ZwOHm7lU/B0HXYcFVarxomGx8EqKylbPzXPvh1h6XfYuYKnfVnMN1dQehvWmlDUlQjAuGdc2xkvuYwCbOpZuWSDwxp5WnzwDcb6fCJmOm2Bdb1+n7JW/Vaz3sQkY+0bQGx6D5zbZIhMuQRGnTMfO+ejTGj4SHed30QfPQO4pKFk6pwgYL3NLXICIL7QwSvcWvODDIgNw+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kj7PIaJQUxqQpRxCN67EzLtesjEFnWUZCg/4ISwv1A0=;
 b=gEV/yaKcWfiyXiB5IPtfv1lrl96d8ZFOeOfqSOHM2ObF2lIxK5Sj8nreIf0zrvNvqFJZ8gCqOrhz+AvoyhDMJzyFWMlslIlOyH34Up2UAWsJKwMXeszDkaO9b/UNIAEvnreaxKHBJKZMbJaj5oaEVNzXMOA74skMa8tCaSaEf+jE4FoixMDjaCk5CejNUM5GnCmExU/Izc51xs5J8cJ8vqeM5PXiI6B7iXy4gzk6B/e28WzVNsmC/A2HQmplUrDzwufmYGGL9tsGGCUsCOgjToWjCfGwFLAnZaEV+cQvUlL5h435dFQjNZNGohtXekX0CAhAedPlMYtQxkGk4peO1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kj7PIaJQUxqQpRxCN67EzLtesjEFnWUZCg/4ISwv1A0=;
 b=MI0U8iCoYJceh6zEs3qmOXNXl5Xva+qEdb0caFtEFsA8Lop4376jVQ2/IEvKklWa4wO1ThiWlUfn18/ez4AeYEf5Av/ZWB31Z6jU4PCh+0GpCYff9YVxcyP49maSLXJE6F6x3sODcM9C5+orJSRw45NjkQPf6NUF3kREFx6EwMHESh0kKqBiRZE/F6aNd688Li0NyQa9Qfb3vm61TJbPPytYto/booQOxL3GvgLqZbhGl1psmp4ylMs46JFajUOs9Hjx88OW4tfOPSXgzXz9auL/yDbOw7WWU8VxCqTDwg131y0JjyQu5gfBWnTg5pVWE+XMWC0BiLuXhSvbx6HofQ==
Received: from CH0PR03CA0431.namprd03.prod.outlook.com (2603:10b6:610:10e::22)
 by SJ2PR12MB8652.namprd12.prod.outlook.com (2603:10b6:a03:53a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:03:27 +0000
Received: from BN2PEPF0000A803.namprd02.prod.outlook.com
 (2603:10b6:610:10e:cafe::14) by CH0PR03CA0431.outlook.office365.com
 (2603:10b6:610:10e::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 18:03:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN2PEPF0000A803.mail.protection.outlook.com (10.167.245.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 18:03:24 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 10:02:43 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:02:43 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.180)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 10:02:42 -0800
Date: Wed, 9 Dec 2026 10:02:40 -0800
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
Subject: Re: [PATCH v4 1/6] firmware: arm_rmm: Add VSMMU commands and fields
Message-ID: <axmXwJ2QNBVka3mI@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b108c19c8c144eb5e52846f9d4c623f9a53ea85b.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB4835AB309250C071D387DBE38C552@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835AB309250C071D387DBE38C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A803:EE_|SJ2PR12MB8652:EE_
X-MS-Office365-Filtering-Correlation-Id: a3c8ae0b-109e-4b79-f430-08df561eb7ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|22082099003|18002099003|56012099006|261021135927099003|261021121427099003|261102123227099003|10067099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Hb5r1llyM8eRhbH8V+2AhY5d31v7tNf8eWlsHIBcNwgajsLDihrD5VwKIPWTRKanob003HOTUhUkserCgPWS9lBioXCkPug1hnrjWZGfxcnoCpiJh3y4QnsrkD2FRQXeR46+Bdf9PcRo6z1dxjSsSk7mf6E1pkYqyNmNiJ/sNHeUPwaq915jA0Kreac4PGYgzt3IlMGci6ujNTdQtCXWsjS6UPIQpH36oIAKdbp+9n0lX5oeyJfEakc+z0zpAsi80bgpKi686H/9gQLAn2i+qvhdRRkGxNg1vrD3c9GDAvgJCI4YYWhsABJTVqK1uVZokD9MAxa4Z3NJaYn/YDTtNjsA2iKU7fSx0U4LrSz2s6UKxSVV282dcVKgyTOBs66Ly91HX4SL30bEldyikBN9tmeemQtsVd/m3QZpvQu+s5VpvJCxJlGZtnvN253Wcv35EdjqEsd7FeUTGSguDS2IpKJaI+FyL2zE6B3a2lPSX77TXMEEiIUvzAIFbf+PCqVJvxxA9ofPO4B6l/UARsKmtH+dqYNCTusogRxORXNtVR+3HyPG7zweVe4VDkGd1jBqUdfK2yE3mITzVJbv/Kz3n+GN4oB+byj+Qo+zUPGoP8MO9/QvXt91TK0wb5+NrvDUh2u0+qHLGb79d8zmIMhVo4KSAfe1rV3RVqanw1w8B9eWFgQ2Nolh6v/BHb0i72l0j0tvHQRDwkbzXtAWgMoUCw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(56012099006)(261021135927099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hdPY63GJzsUPhAokqjVFN6JGeuNK0kupMKjhz6Mt3d4T06ewlnLmYTSdMjaehVAAbwO94DuFoxd5XvNEfECDB/ljjwonhrMpdwtgiKV/HJoRPaVILiBbQBvKer3SuFsy7cWBuOYYjmCnE8RGiYse9OEz6WipxUkFSNi+3GlAJSZtMO5Il6WJnhFTM/bigKLU5hTTKvedqRD2BlveCIUiz0TkB9z3dP08s/W3RYZrMJYEDpdZsk9zHfWujHAQ/Fh4LIqC3XjpoIp1XWetY6eq/txLiGu6Iwz6vDqWCclAlc39nw5jrzLAqIcG/pqQECstBQZOX6QFP2V/Wg7V6u9piLrj/RMmF5yx5XS5B13QTdq3NT8eBUoR+DRHKQBAG7kIFvtFvc9zTd/Vr5utznqwAzjkDe04p5o6DIITuhV09Z59HrDP9TtpfKZycoIYLAr9
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:03:24.2645
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3c8ae0b-109e-4b79-f430-08df561eb7ea
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A803.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8652

On Wed, Dec 09, 2026 at 05:51:02AM +0000, Tian, Kevin wrote:
> > From: Nicolin Chen <nicolinc@nvidia.com>
> > Sent: Tuesday, December 1, 2026 3:34 PM
> > 
> > DEN0137 2.0-bet3 adds the RSI_VSMMU_GET_INFO command and replaces
> > the old
> > RSI_VSMMU_ACTIVATE command with RSI_ARCH_DEV_ACTIVATE.
> 
> No need to mention the old one which is not referenced in any existing code.

OK. I will reword.

> > +
> > +/*
> > + * Activate an architectural device.
> > + *
> > + * arg1 == Base IPA of the architectural device
> > + * arg2 == Architectural device type
> > + * ret0 == Status / error
> > + */
> > +#define SMC_RSI_ARCH_DEV_ACTIVATE		SMC_RSI_FID(0x19B)
> 
> what is the definition of 'architectural' here? 

This is copied from the spec. I think it's used for device like
IOMMU v.s. PCI TDISP devices.

> btw this better be patch5 to come together with its user in patch6. Other four
> patches are core changes so should go first.

OK.

Nicolin
