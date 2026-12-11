Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003851;
	b=z2FhL2W6D01MppwiIDD4JvQgO6YJ2gX7OGE0nye0RtAaT1Zu0yuNpW5rLKZ3j/u2uYHU
	 ZhovFBSisT5pFcvmBpfJl0lUSHJ5S1GlUdm5ISy2UsgF2kPPjQDyEmSCI333VlnhMQc4Y
	 uHo+8mZj7EcRoi4+fJ/96v0OgvN4A54MYt0xRnzWc+qVYF7LSETtWwVwmZ0UtvO41YHau
	 +Ikf59U45Pv99BP84sdDGXLxEl4c1b9N2s7uA3lnYTNbtiRKzgI/ypAusa661fciUjEdT
	 YAw2Cfayv46YLVXsgOsBLW+7Ej/OWp6NRVrzv1XIiJDgyI0gxTTerK/UKnD6B6X9J7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003851;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=KnX3aLtXHGB0IqSmFyc+HLZA67P4SZsDXuTrpIAVCCk=;
	b=gIgSh2On0Ety536UV/sEzK/F124+Yu2pP+r2I8YcoEbDDO3k79zIsHm/WTQXJXXjPO9J
	 CBXIu/XKv8zQ0rZ8XBwEyNl5uLhhRxQ3MSVbMWpq8U3yW3LCZ8a+MmmiXaWVAWCPoQyXc
	 EcqudnQ01Y2IDQX1jdsazmRGMh8PKwVC2HGdDP8s0Xu4aYmiV5JNVY/ZM5A0nf0Y3j7bY
	 1egzakHTJe684sczb2B1YH1TaF3AZOb7xFOIBTcBns1muAkVD99jkwQAhde7UKO4UZ74N
	 flRK8oQOqzQylAuG2psZuq3WzLaFzVvgmI4Hvrzru0ag5EFUL0+CrivrAf2atxcShlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fpwPz7DY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.52
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012052.outbound.protection.outlook.com [40.107.209.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092A2606A325;
	Fri, 11 Dec 2026 15:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 092A2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fpwPz7DY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aTnb7rf9W4itYrE4eehB91xXE9zPO5tYsGP3GVxrR9UL54Pe1nJT0qk8s2FFpmeRX31Ck7xnvsNIo94oiLab95/OCH/ZqMqZMUubSLYWfonF9idt3o2xM/wwZZcW/YKRSHv6Pn9tnefqaHKEZyZs+szhNncB+6CdQ95gdcfrT4SKU10GeYxD/bitmv3UTAykC+3315dq7Jeygd8TT4LdzjcvUwDx1P7556gyd78pVTtZKvmiwSf034Jx8nF99Td7g3GTKFXMv8T2VRuZE4iGwhwQcivMyRtbNfmzy3+Vwpmg35e7urWx13e27rLWsqX/bC5w1vZxNg+1PJZIBbVw2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KnX3aLtXHGB0IqSmFyc+HLZA67P4SZsDXuTrpIAVCCk=;
 b=BWTlG28sXmg9+qhIQ59bCn9voRmt1mJU69seJiFeBx5bQxLTyVkPS31pzya96GLbwsWbM88PpBrRiB8SsYGTcuA+3gudX+2z6St7Yu+hSGSQ/mdOPYDLMdhWd1eijCW3iSeSFi1nmdMjrELjtMubRD4CbTHLHCfLHct/eJW+CwzhpL5vSt9mznrRu930idRBmFsEr/mde1kZvl6JTaYNfa4fgm1Y7NEglKjINJuofeospJGU5yU5P0CAlYrwuPN45I0QTNz30siJK+73ilAOjRTF7rTcG/2zI6i5nxOzc/8lbpb1vdALEwUEAYcs7mRJFscQBThEm2CZPIthQEih9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KnX3aLtXHGB0IqSmFyc+HLZA67P4SZsDXuTrpIAVCCk=;
 b=fpwPz7DYIYaVZ1Io6qbgP0NeQ4cBuHKEVHSs3RgPgslIAldZ7arxrYxBmTDQ+7nAfQwMaaMhDoqcjCGp4s3gb3YK0fjs/dZnqKBVhKmWiCtthF+HBuySttXlue5lOc0IPlFhCvC0DL2AAOAqp3V4ZDxMW2z/qu6EeoAmyIpwuen+psLQUsmzvBYW7RCuC5Z4zCAxn+iZHCjIa3339K32c498tNw8C3QYmLfREhOa/CiS49os2RpurkFNbyvuaEFyqOVmh7J6ZRr5IcY36V22/pKG+xEz+ha7QxhKxH+9c2w01lRB+XFyPtt9eUKVxPtoKlyZLqGuBZ17DldYjxYclw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SA3PR12MB8762.namprd12.prod.outlook.com
 (2603:10b6:806:31f::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:44:03 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.015; Fri, 11 Dec 2026
 15:44:03 +0000
Date: Fri, 11 Dec 2026 11:44:02 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: "Tian, Kevin" <kevin.tian@intel.com>,
	"joro@8bytes.org" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"rafael@kernel.org" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Message-ID: <20261211154402.GC3036521@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <axmpUpcg4rJB+oKJ@nvidia.com>
 <CO1PR11MB48353156D0F827ACE240F21F8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axtrAC+uHLtTNZHy@nvidia.com>
 <CO1PR11MB48359B1C1CBF3D70031D46F88C532@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axt1bUcE+dkOlnoq@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axt1bUcE+dkOlnoq@nvidia.com>
X-ClientProxiedBy: YT4PR01CA0227.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::20) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SA3PR12MB8762:EE_
X-MS-Office365-Filtering-Correlation-Id: f004a2e8-5a38-484f-1ea5-08df579d9534
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|7416014|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261009223027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	WKNbsEYRFNh7ssvfsmuZNpECGJaMlKr9lf9fYwwAQfaWz/nUHHawOkE1bPY1FPN27XPL1oTVzXMK+Di4m8vmCMPn4GvQ/7980GnvXOenm4EdqYZgnXVxMEs5EMAmOs6Bva8lK99kzqN+eTLNwk7AoPO9LOTaByPZ9sC+DXkrbU+DpA3wVMSt9ZT7vA00NkYWC0eGgrbyGY4rDA44GEIupsaPyVgghWwuAMHE8zgg0OZtvjVN6YheFpP6tw6LjvuIu5e+7TM7fuWw3W/Fjwz9SSyHohLc4QTGShAD8hWJpICP1wajUzp9lAoX2tT7SGvDsP1K4jOPG/tKRdXQ7YTCANiYbnFvCwBxrm4LyBz6ovQ74ryw5l+Men99FeYwxgDPTk7HB9DQiQGbceQBBGbqtced75bTRYBdYvOVjOpC5YdxGn0AZDSY4XxjcF34A+A6ih4ACWS0vQq6MvVvEau9wUZQ+zHxo6oX/k2L+ySq0T5uAsVk5GF3T3Olei+9qGz3zSKFJqMfU7x7Qc3aFwL3y4zBXbp9XwLMaL8vyGZzMAaGWp6OvMnG3m+gK16fgL1fUQoNILEO8FyuDBE1RSYN/fWjpYk1X88EDk9KF07g0pjx5x8mwM9/iWkd/Pw42LsIOgpSYKPMJ9U0oGUHH2ZefcP0YoA+mcUvJoIS2xumWnI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(7416014)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261009223027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jWNa2WiLOjMZkpa4wHAfb5ZNGwd9ecD8dMWS6scEhXfd12sFrYJxC5DH1hYz?=
 =?us-ascii?Q?1EUH72rFWATsubiXkj+w15Q3IErAexiIZo4qqILPseIuSJ/pePcZd9dN4js5?=
 =?us-ascii?Q?j8e/OH6YSRcvs59S+0klboMbAlyP2GTZFfEUFCbWXtQGBmBxMOafh7RWerkH?=
 =?us-ascii?Q?DFDvzOE7zuy+e4tG0X1hnZEpjLw3B9bc9lFVhi9ZgWm5AHZqj9FDDMTQpkIP?=
 =?us-ascii?Q?q9U9/XilB+3pLhpDD4titGqXLSHgMKpXPuzi3RjLtdSTvyqYuCYTNNC4ExZS?=
 =?us-ascii?Q?lVSb4T5kPSQvbhN1QcSiRKmh1rzAPzjnCtbGguezOL6osItIS4ukz71At7bk?=
 =?us-ascii?Q?YiU7xcTQw7KTOtWkG4HQD0KIzIKiPmlNJCgVCtOY1cJMcJq6I+QUHjTkrhcb?=
 =?us-ascii?Q?9lwu41ZBfvNyrlLVXbqdAEnmy2sdvXVMFDjMtE5LbAWZlYuiKBFe32kACet+?=
 =?us-ascii?Q?qIGgfsXgSB/4nhRQiGBJ2Y1CXbqbOp+mqTafjN1t0MUHY4awJkTshXxa0vbG?=
 =?us-ascii?Q?8Qo2xL5QcbaDQ8iPkOpt8Q+qOwydmthPQF/UPY7xhsXW/MDQAQd6AwR35//M?=
 =?us-ascii?Q?sETZX83tFCZMXBTHyn5lzZ08rtyAtXQ6dnUqMX60UlYSVZ0IrEe46KvNtW20?=
 =?us-ascii?Q?ypoKpf5GU9VISGkVAYQkpQkcilLGTEeZ5P48Ja1iCW5D0XjjHiU+G+aI2Mon?=
 =?us-ascii?Q?7TwC6n20VutoiE7F6O7db/FcilqeqDmNsVxJp8dJmWLvif1v0cLxXK4k7n6N?=
 =?us-ascii?Q?KmZ71SRhmbTOvkinupqCEVbuCBwAGy9YiA+7Q+4L02D7SSUefoXwucg9kCUp?=
 =?us-ascii?Q?KpH0qfnwfKxu7GvuPPn0t0ixy42KS3kVMpJRNrmW/SE+4ZfUhnx3VsJcsNu/?=
 =?us-ascii?Q?MXjS91LEHX++EXgHLsbz+d1wo0tmD+GJlAhZteByJvjd+gfoyUnWwKgyl3L5?=
 =?us-ascii?Q?4x+5hCwZsaLrGVdOpvDpH80l+ePb1hLUDBBlonytwLRtSWDKlycm6d/jnZFL?=
 =?us-ascii?Q?hSKBwf4OhRJ0cjU9y/uIR/mhChemT8PXwYbf8ebS+yW2DCKtCyez+dPdAZgg?=
 =?us-ascii?Q?VXiVEIr1D4z5+/J5mAO8P7hqeknFQjksB2Rp1n1R+bDv/YEd1R+Smw0CmhQE?=
 =?us-ascii?Q?uewez+OEMliRjXC/Bf0qUHIuLEdAS9GJ2VBhQsA6QrHdQTxzHHxMMu3SvU1P?=
 =?us-ascii?Q?uzcxPklJKBVoK5G2skiYAuaSXk9ToAo1tUoVhnxo8Mw7akz1n3dxRj2uicg3?=
 =?us-ascii?Q?jqAFTW89XN8f/x6vQA2wySOYKFdRHqolxMBmZ7LTTJukzguZNeo4qeH6kSSS?=
 =?us-ascii?Q?pX2wJvzq2yVCXZ+ku9Ue2Ys/VYKoi8w0C/XRyvxPjwsuANlnoRkSEwzZuwzq?=
 =?us-ascii?Q?2PEXnCj3YiQQ/HRy5H1QKhdcV2g/G8aXcNvtM/T/eMKIX+57/zM9J+Y2voyd?=
 =?us-ascii?Q?Thm046IWGLyWCK69QefeTcOPyg5YqhpbQyKWYI3+AAouurKGfVXzvhN6XcyB?=
 =?us-ascii?Q?SG3nMiQ0Gk1b2TIpcbTRnKTIWJMtsc2pdZymlJhWq+OsYNUQ+spFZJqyNLQB?=
 =?us-ascii?Q?i1qSafaRyfNU16njrAm7gG3NNSYa0xJwtUGCBYoQhYBTaaoRekdzvoZUGKVw?=
 =?us-ascii?Q?0mQmyaTXRdFNhir57ZBfvDW0TXzkiEd3IDnYXrBaEd1a+r82H/0S2SuC59lN?=
 =?us-ascii?Q?MYVreDcNpXBf+B9njIIjcA19yCRYyi3MloRcMwNFAxLy11lK?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f004a2e8-5a38-484f-1ea5-08df579d9534
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:44:03.5686
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1hItlp7fGi/MI1WL4TZIqYy97mfgevX3LROOmkINfbnm3rXXa46ntDsGhan1DJev
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8762

On Thu, Dec 10, 2026 at 08:00:45PM -0800, Nicolin Chen wrote:
> > > We finalized the logic to cover any mismatch like that one.
> > > 
> > > static inline bool iommu_cc_viommu_bypassed(struct device *dev)
> > > {
> > >         return dev->iommu->iommu_dev->cc_private !=
> > > dev_dma_cc_private(dev);
> > > }
> > > 
> > 
> > I meant if T=1 transition behind a T=0 vIOMMU is prohibited then the
> > T=0 vIOMMU will never see a T=1 device then all existing logic just
> > keeps. No need to handle bypass and any other corner cases.
> 
> Well, the line that you commented on actually didn't make it to
> the latest cover letter, as we finalized the helper above.

I was hoping the corner case is something that falls out easially if
we make the logic properly general

If not we should block it

Jason
