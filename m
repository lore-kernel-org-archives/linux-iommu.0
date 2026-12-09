Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824923;
	b=aTp/Bm4D/8xKr5bwYOXLwSxGjN4cYmOmPw7bWwKv9AWMBfnQg8RMnXlgpR+RpaWcHzAO
	 a/xtMootxz1ukPo08iNoO962rTrqsHZRMMe7iDLHyJ8P/PB/Z5Wk1AdoWqSNq0gdRT4Ns
	 zUQqoG/wgFPx+6nmcawLbjbrjcaaPy362nWailr2W30FbjAHzIfZz96CqN1FgKwDqW9jc
	 JnyN3WrTTctM7XJG8G+bxVv3y7IQAbrasJSHbvXQqiVOV1HitMLEL8pyrFVGnAaWdkO4J
	 1JcswyhYEuXxnWNNXaqw2o5rBU/kHapHgSrtD5ZZT4nPwacHhWqftFv1xjWa01JuuoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824923;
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
	bh=iNPsrHNkFVgSDVzwqfX+XkqX6VSDiuQH0c+uaiXS568=;
	b=NdeJC7fCxuK3bE8wzcdiaqGRV4aekWXf9q6vehAJ8pHD0w32sGVFtGBtNlBlXiperYjR
	 /AY9dBm+lPxoVjT2MN2Gqz+W1pTyFDVSFdlSJNm98Pfo8Li9mPhYTbcK9t7hBsqscxaQi
	 itEIrfSFdnuxFC8vio0rAU0cx4r+KCNzrP1Pk4pdWa6X5sAxhwzetdzfbz6wn6X+nttmE
	 +4Stxkd2nVk0/fD7CV16bo2PAl1ufbMUA29C8DZHlfxYk58Hmd6cld9rSbN639608v9s6
	 ZB3Bk8yPCS4TsamTYjHpqP5pfogEJdw8do4gclAl6jBeH4J9DECOB8CeKA6X+ttZM8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HfUhfaZv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.61
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012061.outbound.protection.outlook.com [52.101.53.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A84F606A32D;
	Wed,  9 Dec 2026 14:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A84F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HfUhfaZv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LO7j3/1XMd5R8V5BcZMo/DIjTvvaXlNczqkfmd7dHJP055Tym8uKRQpdcqkK0d/P6sLe7sw/nc5/CMBqy7SLwlGqzbu2mJrF719eSmi+fJ26V3hauTyVXZlZUXkN8ryPuH1wumYmBd84ueAoV/qMzohSIf2oNQ1lOVqRfC+7aPdMjwqoNeUItWMCk2YYY72M7Rg9rHLW97VVpnWHxWbOu02AH4L64IXnI7Y4WlaSu4eY03gmz+LSc7tlb9v5og7u0B2jBjq9HFuuHLykSk22BKoiaAGkJVh3YyS0ELNf6YHbTsdmbbhjxs68y57wYTCDODXPHa7sTY9NwCcA71kQzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iNPsrHNkFVgSDVzwqfX+XkqX6VSDiuQH0c+uaiXS568=;
 b=wXQz8/kKrhgAym1eKkmWUBgEYWz1DOiRkhcWlnkReQIZNe9/qCNNLCo+o2T6+FG8eb2XBW56h0lPKEzRrdv8glYCnwvY7uKNVi1gAQT7RtYLLDB5z7WIBmSFptD1+BrX2lLOSFkgujDF1QqqitaRQziZCiV7iByTqMhCMTzatwg+ZgVDvMX2kJxzEtB08d5y3SgfpGXcRPibzF0b9kKwvJtVi6W0tAAjOgYCPYnuZlBQJMyPQsiLUQJHg7VOQJ9c3H2SqVZVdnDihsY1MJoPuTfEq1UaWdOdGDUniAz5qvPjsb+tx2gqrHYyJhcjGgZ/6gu8sAEhSxSc1pAL7TkiXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iNPsrHNkFVgSDVzwqfX+XkqX6VSDiuQH0c+uaiXS568=;
 b=HfUhfaZvjj8igJN8MtoJv3xNX6+3wQWed55oblUZgfeQqeHjCNBp/p2kZuyaJIviUySV6/5bjBLYFup5QskOjzSjifzIGtc1raF4y2Hhc1HBIPY4tBuKnrzH3nmCD6E2n7cojrY61woH1RWd5QzdMdy3udjs3Inbm3R6KZ1wgdB/ZkCowODjaGlWmNQIYTVlenkPNSxsTuN45nRgWP0l7lpVVzLE/4KAp3moWP0rMBqGjAZYMSSTteYD08lffJWEyMIXj79+JNByrfGFOJAjwxkXmFvOrfDpkTNzIckuk/yh/l9JIFge1JEs2RuD1OYZgJSHHymBT6pMb58DPjfU/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB8273.namprd12.prod.outlook.com
 (2603:10b6:8:ed::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:01:14 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:01:14 +0000
Date: Wed, 9 Dec 2026 10:01:13 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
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
Message-ID: <20261209140113.GO139675@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-ClientProxiedBy: YT4PR01CA0298.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10e::17) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB8273:EE_
X-MS-Office365-Filtering-Correlation-Id: 87802a17-a4a7-4d2d-952c-08df55fce322
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|20052099010|261028144727099003|10067099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	U24ZJAgBnGxp/8fj+JWlZrU0eWer5lNI1XeANcRUwgNSIW3Vov6dtMgBZEEXpGmq9rWY1uEZhSnKWF/bDyjr0ZYfECKq71ALa9BkV/fAARMz54dVpF4V9iQIZKXobrV1H4Vxhb2ZXtOe5lU4sf3EJMD+X280RjOgB0hZhJiZBDBX30E8JacT89xEeJ9503MKWfimHw9zMlQP/o+oyz8wBcx9e/nhtsoPs8FU2UQg8qLssDBrdEIxiOL+ENTLwN7IyCjh9CK3HV7vkVrc5bj9Nst1xnsesBr8+yPR43th4YTy0eloLyADVTbLZzaTemXYKfl1Apqrr/GBSAlEqAH7ywH3ZfKq5WGvfl4q6mUdNAVBFJfFfWsn3b7iZOYfsVSjUvFXYsgrVJtSG7cds3p5rS7u591V3ggVCaBAaFc161Kqkzs5u/POZJfDNdGpaJwSoxS9jTmpe8f1F3r4DXMMgi3rrigx2lNYL9GSUweZHGE4oobzv9ldI9yxDTKC58OoT9sWChyh2UAa38MpRNXem4Fc5q8I0XGfpFVU4sVrhkNU+PKyI1GBfOX8O6nLax4tkqliAyMliCa24kNgqac1dXbGFX1f/53H30W/MtlAF2HYqL1WQderfXkryewKWM2uYIfUh2VwhYSA2/NBbr3YwYM/eqAuXhhMWM4DZvhTstQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(20052099010)(261028144727099003)(10067099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HakQCPRxmM3Yh941a7FX//+GoMB7eFM1QAY6bz7dDuWPHCTVuHMPrZpaZJec?=
 =?us-ascii?Q?hm9YV1zEjWTn2O6AxSRD69mu1Kz55oGL5xVUX70hPZ+leLIQt8t4TfAWP4p9?=
 =?us-ascii?Q?clliMIHyEzJB+9OSJjo9cv+ACgYR25d4ak2PS/2rrn/Qs1itCkSRApw2nKvW?=
 =?us-ascii?Q?Sl4XAn30eOgboDP4Weww1nmC5wyLS+AD7F5gNbwd7HTEHyQx6/kZmHBKu0p0?=
 =?us-ascii?Q?wdCW3CWEzPgkgALaB1jivlt9OK3hw4lhhWiOsoe+vRfFxG4aYWkhI3sKe8SS?=
 =?us-ascii?Q?W1CXXefo82LZtRzTYa8pWa2kWXu22ZffLDKiDgeQGVlWayFcEJYN9/cMri//?=
 =?us-ascii?Q?E77wejDafHFY3g8EQB/tkIfDtoP0jlFjOrsGup1iP3KDeFjwXIqCqn2JVPOc?=
 =?us-ascii?Q?Xw2pztH3wLWk3sqswLGQCJGT6Uqu89xdIIBIA59Z8sfZIhAQgjT71k1Op5+X?=
 =?us-ascii?Q?YDsLZWvcX5vSlTmVX5tYLd4RAdd9fAkfi8se/+CIfBeM0sV14wA30tlpfpMk?=
 =?us-ascii?Q?IroJOHC0yZp8LMusUjVGsvdN1vlH9zXRBs+L0d58q8D6JTwi8FMsZDwT4FbS?=
 =?us-ascii?Q?iylrU0kLOkgDxGxpszX2RpAiF9q9GQbFMxvc4Yl5O+AR+iVEgODcVpkX/7VO?=
 =?us-ascii?Q?gWPZFIDxLBifkdL6wB6vMEs0fBKm+vqr9TLhhnN6KHQMu0rd6w9NDIka+yNc?=
 =?us-ascii?Q?E/ikpRmDdP7JbKFqrqIp0fF2y98/Ys+Sr28wG/XqBaPaxFY7dCYldWy6qeZe?=
 =?us-ascii?Q?gZ7hEOmxqv6mh/y1iRsNnP2WnOMh18AjKbt35HeLeP0kBnfsDyWYgg4495au?=
 =?us-ascii?Q?S95aFV93kVRgHyOrbbS8Hm/pyDvEPN11Ubfp6CXG8CN1/Rl+j/d7x1jGz8Kh?=
 =?us-ascii?Q?l7mhcnjO54osbEDgXS/CGJaqHmWt5rJRrJtxGxLl8hQRvRlPdpeDjREgl3r6?=
 =?us-ascii?Q?N25/nsRaSiIypO/usqLHfk1CHNxUbtggw25Y1dZfnyA1nopQfs0J+bNPlHc9?=
 =?us-ascii?Q?Aqaab2oZXUenxcri6xfAuoGs9+NS/9RCz0ePMnzJ1hET/9UCcWcANyEmvQ4q?=
 =?us-ascii?Q?ocRGzNK2OJjGK+4bq7JZ26NwlaS3zW7j2jv09ygmPBNCXPycFb8qhBGsm6no?=
 =?us-ascii?Q?jh+xP6hLDhwSbvDjU4EDX2tUVZVm6ETuYlQzXJU/0WOQqruKap4UmLObqNYe?=
 =?us-ascii?Q?6jtKXXOVqX9kmsyE3rW4G4Q0HP14ze+zMjpMzmSlIC6AQ+DcaGBKlH2iboIb?=
 =?us-ascii?Q?FMKv9hzdyyCMCm2JyPMJuqEcI4WSpvDrmsDkcS93Fr6IIQgsBvais1nytXf5?=
 =?us-ascii?Q?TEg/r/HKw3tfF7yluVW910Tza+eWJH1YXvG3Su6scirQBHCMAjGVgPzEuH6q?=
 =?us-ascii?Q?H9om8JLrWn/CFif4ow9P2QARuogaOLeiDvBKLlHS8Ugh7xP+Ubv3+JMUmAcl?=
 =?us-ascii?Q?bvDlU7WUd4h4yQjiXkSot0dKohZT/yv/fYzCGCD7qL/pJ5RaBs5Zsx6tf4i6?=
 =?us-ascii?Q?LUdlEcALgM+3epVXkyXhIE9IPJpgNcbCdIYKCCeJWggZuTPMKwBocPsMnbQp?=
 =?us-ascii?Q?j55nvY2Pj8zHXWedyqaoka4a8lQPzGEQwwHP89fveaqMIJJ+eVI/jio1Q7iE?=
 =?us-ascii?Q?iceOo0XfbmfEgIs8RrUSCZgBx88qViNdwFQ2p2pSp6oaNYVBE6Vl2dtJaP9a?=
 =?us-ascii?Q?EPzCI3iB2ZzPlsrF0xBcWtp874qpkMsWLpgD9sbyZ8oH94iz?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87802a17-a4a7-4d2d-952c-08df55fce322
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:01:14.1994
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l1zxKNkizvwXWL7fnwjjd7xCXqjcfsdyAgYaDEUiqMYhSCFBoCqqVXkK//54Avlh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8273

On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
> > From: Nicolin Chen <nicolinc@nvidia.com>
> > Sent: Tuesday, December 1, 2026 3:34 PM
> > 
> > This series prepares Realm guest IOMMU and DMA subsystems for devices
> > that
> > are present but not yet inside the Realm trust boundary.
> > 
> > Inside a confidential guest, we expect that all the iommus are going to be
> > T=1 aware; there seems to be no interest in supporting IOMMUs that handle
> > T=0 only. This means they only work on devices that have been put into the
> > run state and issue T=1 transactions.
> 
> there are three possibilities: T=1 only, T=0 only, T=1 and T=0
> 
> "no interest in ... T=0 only". then any interest in handling both T=1/T=0?

AFAICT nobody has an iommu that can handle both T=1 and T=0 through
the same translation tables stored in private memory.

Maybe a reworded description:

PCIe defines a translation architecture for confidential VMs that
creates two independent IOVA spaces called T=1 and T=0. The three
architectures have choosen to implement this by binding the two IOVA
spaces to unique IOMMU instances, and thus they end up with two
translations. Further the two unique instances are unable to walk each
others page tables because the T=0 instance can never read private
memory and for security we don't put the T=1 instance's data on shared
memory.

Due to this vIOMMU presented to a confidential VM controls either the
T=1 or T=0 IOVA space, not both. Controlling both would require two
vIOMMU instances per device in the guest, and two copies of all the
translation tables.

Linux does not support two IOMMU instances per struct device, and we
see no use case for a device to concurrently use both IOVA
spaces. Thus Linux expects the VMM to optionally supply a T=0 vIOMMU
for non-TDISP devices and a T=1 vIOMMU for TDISP devices. Never both.

This design flows out into the DMA API, a struct device is either
operating in the T=0 IOVA space or the T=1 IOVA space, never
both. (ignoring MSI) Changing DMA API IOVA spaces requires rebinding
the driver.

When a vIOMMU is presented it is used when the DMA API is using the
T=x space that it translated for, and it is bypassed when the DMA API
uses the other one.

Like all cases when the IOMMU is absent Linux assumes the translation
under a bypassed T=x state is IDENTITY.

Provide a way to probe a vIOMMU, understand what its T=x translation
is, and then handle cases where the DMA API is not using that same
translation space.

[Nicolin it would be nice to generalize the code along these lines and
make it so a VIOMMU that is T=0 works correctly if the DMA API is in
T=1. This series only handles the reverse..]

> > While T=0, the device remains outside the Realm trust boundary. Its DMA is
> > translated by the host or hypervisor:
> 
> DMA is always translated by pIOMMU. Just about which page table to use...

Logically there are two pIOMMUs. Like Intel has two scalable context
tables, and the secure/host is selected by the T bit. For all intents
and purposes that is behaving like two physical IOMMUs

> > 
> >     [device: T=0] ===> [hypervisor] ===> [memory]
> 
> so a DMA doesn't go to hypervisor

It does, it goes to the hypervisor controlled 'scalable context entry'
> 
> >         |
> >         +-- (guest association) --> [confidential IOMMU: blocking DMA]
> > 
> >          Legend: ===> DMA path; --> guest topology and control
> 
> what is 'guest association'?

The TDX module controlled 'secure scalable context entry'

> > After reaching T=1, the device is inside the Realm trust boundary. Its DMA
> > may use the guest VSMMU after RMM binds the device to its virtual stream:
> > 
> >     [device] ===> [VSMMU: S1] ===> [RMM/PSMMU: S2 + DPT] ===> [memory]
> 
> what is DPT?

ARM's word for the mechanism that protects translated memory
operations, since there is no IOVA. (securing ATS)

> > Then implement SMMUv3 support:
> >  - Let a CPU-integrated IOMMU declare that its DMA can reach private
> >    memory, so coherent allocations and streaming mappings avoid the
> > SWIOTLB
> >    shared pool
> 
> why highlighting "CPU-integrated"?

It is a distinction from a PCIe device that has to discover and change
its T=x mode. Here we know the SMMU is in T=1 mode already because we
asked the RMM.

"CPU integrated devies" means devices that don't go through any
IOMMU. The IOMMU itself, the interrupt controller (someday), and DMA
done by the RMM/TDX/etc would be examples.

Jason
