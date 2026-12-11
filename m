Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961674;
	b=dpGzTXhg6kfO/DTTDLmetGvafLxl+QP3hAlG/6Sw+aU5bZGUSbK7QrkSY/STWW0Z/NYr
	 GQVDXWrfqQ6ifPkD0kMugqsH/oubemkBRudDE2fOFZXNOnRpcoSzw3V85JXH2//G94XXA
	 CEQ/ozYar1wrfqL+UHowyO+gHqcRdJAzmOrJs7g8xzOE9vE9LlXw9BG82zVba9w9IaRrD
	 lUgjswtigyfjw5wvCfY+7cnqBsqU0tHozKYDpLC0yHdYUmvfdmZ24muxwXTGMQre1zGef
	 sUS0vTS0u0CN7mLbfLJ9GH1P9OpMJmshaqeCixTk948dJZ0oANiDPeu7Fz2tq+mP/Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961674;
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
	bh=Etms8y6xaOEbtwFCK4eGt90vSWNVSE7QHMnzwbwwfn4=;
	b=vU/HCr1KYVHyzf423F5sZKS4EcbTc7znwTUptM4lckLK2zV3tDhsWiimR56sKkHid0ey
	 KJ2apKJ/PuN2y7s3F0ik1eDWP+CkmuVbIf3mYCB388Txhqimhx7doc4CngcghIgR6hlQ1
	 MhiG7mIistJqGmA/xtaLONtnvg89Ag/6RMOG7+gYvgwEqXesj7FMLORIkVaksjGGePBMX
	 BjF38jMaeeVzd+Jcp8W/K9NxYb2nQvypKzznfEVPbl7inmLaBUeAA3lUZXpdVSLqZWY1I
	 Ydqu2VBm79NsTfhGi/GkNYR4KQmucAI+gOWwxFfTsHEKaVYkpml6wwef2elE5TOLj+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Fvwf40/K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.5
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010005.outbound.protection.outlook.com [52.101.201.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4582C606A31A;
	Fri, 11 Dec 2026 04:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4582C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Fvwf40/K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OA2kD8nyPXXxpVhVzhoqJtgRg7G1BpZVOzQJqOyRFOtdwJ+hLlO58QcHpq+SustPIorujDlg3RfIHTFlz+1c80oW5cIMV1S57MX8936+w/+Cx73tWPFZiSu3HSwscLAtvqipAYSHzKO1iv1iDJeHe5C/L9GJ96YXp30knGsRtVR20mSsPJ/E/r3uXnu8ZuC2bo/S0gEVgClcxJ9UtpNzbLLJje3pemzcJatTW9Hx96g6znB/ySe4o81EKa0yWEB+BoU2ZqV/ovI1/I8fUyQ2Tpr+LQMdcSP5jtqwV/lT6fBEO5Ei1WTf42TbLYyqrfYMtvCyLWk2smiLjnR/jVtKkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Etms8y6xaOEbtwFCK4eGt90vSWNVSE7QHMnzwbwwfn4=;
 b=eqsG9IEMdWdOgEqW0b/SFFkYLlY7wa3pHZdQ+348YT+SCEbKI4GJ0iBLnmVvuMZfkkFZCLHUfj1jZvbaYjbraBTgvlsLJX5I+lSDlYbikbr0WdTxzUVgiBb+gcGzrDIFaAvN/nb60QEW+X9oM5cEuZPeHivzcH4nKfhX3QbQopm5Z1n5SJgV6jEcx13LIG8uNqADKU1SsetLxjaoZqFs3Ci+cCQjPHS9e9if1HmK8Gi195e3I4/5TD3gRersYkOz5GjTp0dTZJx24ymrkN+81795KGLONQK9VGI/90+8I+Jon4DvNPC9pn+y+xBaYRbP7qNKy7uCdgMUUV87kW2UKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Etms8y6xaOEbtwFCK4eGt90vSWNVSE7QHMnzwbwwfn4=;
 b=Fvwf40/KT361Zhooi73f9ke3tIolqVeSv2s8Oz+JGTIwz2c6/xBjfs3LOMJWdI2PFI6/r8qT2cDnMM8gtteQcD3ALYbxSY9tM0XLH3lKBTVQ4YFlhbgsT5TGWjItyxUlLswtU2bY2BqI9n2yeZO+MnaetT+Lr2hoqhLCV3Gw6he1dsCA5kbWeyjTtFLLTsqHYYtf3PfZNpPP6Qua4/yJX2RoUAKHXRqDpr+lOAFxk6kBS4kFLUbPdYaqbRlnmINRINQQw8g7WuCB3Evt6wR/C/6I9CuCKDkw/woj3+TBwFE/RkAIUmIfT/kqG3wN4KEUDAc/8nBnmQiQQYtk6rmM1g==
Received: from CH0PR04CA0078.namprd04.prod.outlook.com (2603:10b6:610:74::23)
 by MW3PR12MB4364.namprd12.prod.outlook.com (2603:10b6:303:5c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 04:01:08 +0000
Received: from CH3PEPF0002457E.namprd04.prod.outlook.com
 (2603:10b6:610:74:cafe::23) by CH0PR04CA0078.outlook.office365.com
 (2603:10b6:610:74::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 04:01:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF0002457E.mail.protection.outlook.com (10.167.252.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 04:01:07 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 10 Dec
 2026 20:00:49 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 20:00:48 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 20:00:47 -0800
Date: Thu, 10 Dec 2026 20:00:45 -0800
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
Message-ID: <axt1bUcE+dkOlnoq@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <axmpUpcg4rJB+oKJ@nvidia.com>
 <CO1PR11MB48353156D0F827ACE240F21F8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axtrAC+uHLtTNZHy@nvidia.com>
 <CO1PR11MB48359B1C1CBF3D70031D46F88C532@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB48359B1C1CBF3D70031D46F88C532@CO1PR11MB4835.namprd11.prod.outlook.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457E:EE_|MW3PR12MB4364:EE_
X-MS-Office365-Filtering-Correlation-Id: 485e1a6a-b9a2-4a4b-0cbc-08df573b62a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|7416014|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021135927099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	xKXsa2hecXyMlrSJvSrQcsL/l2fII5ScHHWb6aYB9CfhdqEtsUsik70X1BhmJwYarqcTJuu/X9g9iWt7+cjGhDqgeAA9Liy0eu9dKMVtu52NSZNkNPFzX6dE21+E4YmsFDI3bcmB747b7W2j9zWLfnj4iBuxjDogaoCv+a9XPqQNWkxrBcCD4RfK3pGwB2oJvUqeuSwuMynke/b7R1WRBDQ3xQR3WfoUtrJTc5a2OwU27aw4ofq+ek6j6aUgYElj/t/C0bNgECc8uRwFCEko/uSDeduwCcATcOVsuaU2Iz79KdrXdXZDb9dMdE2iICkwl4110L35mJ4+prXC/CtiLBAxhT+rDEaWBCSaADbfz8rR4eDyQvnWungd10PAW5j5o4yCMf2DUXK0Yg5u41RTgrReJozRti/dw9IOrzXxlairrtRjNzKq6S4gLH8vI0uyIpIKGlQsIXtXSj/DiJ2AoLpkmygq2Rb0Gj3TwmjgWZGLbwudeL1j/kxPtDUfDuc77Wk5+Dff0Tll67XX0rli99u8CveS5hoRo7FqmvadZb1lOAXDarRfrvYuqtjYnHrY90zMBoPimQxb/rWO5+EU+URb73/D004r8sHtpoMBLsJP7g5qalPS7GAPTPt2VKeX5Sya74qLXSfBHmLe/jTLhJ4ycduFTNc6/P3uFdEv/5z6y6BQ/UBj6+8D7OMU5MiwHr+AFnOcWdvcTgu3pZQYHQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(7416014)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021135927099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	u/ux2826OBGtwDgwik+G6Rs/tqF64TfOfiJSmbU1oqpGMZR1mMJPnG63lm9ljYf7lVZh+LDxf+n49ie9ZV8oFOnZ3C7qDNJ/gj31DuO4F3Ya62PazpDPYYY0LarqHSD8X6NKzCCUzu81J3ECbULSrLSQbNLNlwQ+9vaD1RQvpWYSg/shW8SMfNvGAY0YH7aKdjjAyZfWS6TqBdHb3H/m7TH4LW3v2EkpXfSHh2CImM7TAY0au50IoEH1/j67F/vXvw0Zndc2buODjeUbjJ6A0lWDd5qce4uE+CVqVrqNpom/fH6wi7LbSQ4XKdcXv2vv0btPH6sKXmK/r0bUvFpo0kKGMv1PBKX71Vu9mu0Fo+4TzITKUKwQIxMiqRvgF66hoii/R0pABfa5z2qmBmghshKG2TPZgoxHa0ZBJgShW4dU6EaTGwxfV+rr4hSVriaq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 04:01:07.8257
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 485e1a6a-b9a2-4a4b-0cbc-08df573b62a7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4364

On Fri, Dec 11, 2026 at 03:20:29AM +0000, Tian, Kevin wrote:
> > From: Nicolin Chen <nicolinc@nvidia.com>
> > Sent: Friday, December 11, 2026 11:16 AM
> > 
> > On Fri, Dec 11, 2026 at 03:12:44AM +0000, Tian, Kevin wrote:
> > > > From: Nicolin Chen <nicolinc@nvidia.com>
> > > > Sent: Thursday, December 10, 2026 3:18 AM
> > > >
> > > > On Wed, Dec 09, 2026 at 10:01:13AM -0400, Jason Gunthorpe wrote:
> > > > > On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
> > > > [...]
> > > > > Provide a way to probe a vIOMMU, understand what its T=x translation
> > > > > is, and then handle cases where the DMA API is not using that same
> > > > > translation space.
> > > >
> > > > I took the entire writing. Thanks!
> > > >
> > > > > [Nicolin it would be nice to generalize the code along these lines and
> > > > > make it so a VIOMMU that is T=0 works correctly if the DMA API is in
> > > > > T=1. This series only handles the reverse..]
> > > >
> > > > I somehow recall that we didn't plan to support a non-confidential
> > > > vIOMMU in a realm VM. But it seems that we changed the direction?
> > > >
> > > > Anyway. I think this would be a part-2 work. I'll add to the cover
> > > > letter in the "Future work" session:
> > > >
> > > > Part 2 will also generalize the bypass, so that a T=0 vIOMMU is bypassed
> > > > when the DMA API of a device is in T=1.
> > > >
> > >
> > > what about preventing transition to T=1 when the device is behind a
> > > T=0 vIOMMU?
> > 
> > We finalized the logic to cover any mismatch like that one.
> > 
> > static inline bool iommu_cc_viommu_bypassed(struct device *dev)
> > {
> >         return dev->iommu->iommu_dev->cc_private !=
> > dev_dma_cc_private(dev);
> > }
> > 
> 
> I meant if T=1 transition behind a T=0 vIOMMU is prohibited then the
> T=0 vIOMMU will never see a T=1 device then all existing logic just
> keeps. No need to handle bypass and any other corner cases.

Well, the line that you commented on actually didn't make it to
the latest cover letter, as we finalized the helper above.

I can still edit the writing here:
"
Part 2 will add the T=1 transition after validation through:

  - TSM, whose guest-side interface remains under discussion
  - RMM, using the Arm-specific RSI VDEV command

Part 2 will also reject the T=1 transition of a device behind a T=0 vIOMMU.

For a multi-device IOMMU group, the first device accepted into T=1 claims
the group. Part 2 will reject T=1 for every other member.

The current RSI binding validation returns one VSID, so part 2 must reject
a firmware specification containing multiple SIDs upon the T=1 transition.
"

I plan to send the v5 once we finalize all the wordings here.

Thanks!
Nicolin
