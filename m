Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796833440;
	b=UkUpN0PG/AcT9o3tw75CWHx0esviuz2oLC6ytiiPpA+/ki5dje4P7RmfYqGNrHtMsvLs
	 aCy1b9xWxarvQQmyihdfBs2AwuGBCPwwoEkFkrLpCaSsJFTg4gJg/dp3cs9a3tdO3GrQ8
	 FsvxCnCatUHYoHYKumQdlMIZcdPY+oWbRZh4BMjG7QzPtZkSycSMvSQehH11jC4vmVulj
	 ks/OK/8JZcNLZbdTkDoHyrPPRihW6Urf/MdlwcvBne70hUSmzXyC77QE0j5POZLC79vtW
	 6Ucc+wqjT6aawiWM5AqrsBBYuCr1fzt5/oTr7Isg37vNDpiGHdGPHerx8scOJ9xd+0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833440;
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
	bh=lHaD/n/7wpUInYFEsB4slfpZwwKwB2XDsElEPwqdiGU=;
	b=aB/QvtNZHhBxYeO3RrLL3YmI9yL2mOC2k7qrenTopdwuE2yAvzGmFnMsRb70dR9xosNa
	 IvOMBYcxs9gGBLeHJTgetpwcZMSIAHNPaDxwLEJQZAlFDbyQLnTNHoF3/NEzsC7LAVnLn
	 HaI03dJvXajyApNeu2fBi0v/niGqnN3GKMQsN28ck5bHMGAOd5CYMPayIdpLZ5dnYWQ+Z
	 Mp9RFSmE6+35vrh90wtgQbiUV3EQB2k+lTnRzlG4iGGDUr0ldOv+PYMkjbBqLPa0NVfJ5
	 uBKAOAmXHLXMCsgMNrWqtIUYmBnAzUtRpEdXzTMFEFXCd8pNluiRZ7Qpxk7hxCrCflQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=grBIx0HH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.8
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011008.outbound.protection.outlook.com [40.93.194.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A556606A690;
	Wed,  9 Dec 2026 16:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A556606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=grBIx0HH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VYVAC7Gw77bTU8YBDHAt8eQ8tnlzxvSoyOlaKMtAxq3S/zuvtVYikyGpthlh8tQM6INyJRj63JCjD1zVuxOMeWhmb6UljrRNj8GuJM8O866IPwTEwDI43a8xM4w2+WK0+lYzsF0llhlY71YIn8yne5j2gFYhQY8WZEYonB+me8dggdUxm75Zd3ZHvfNdQvJtbcyDrTI2Mfp6J86kUZ8GL3MFjmkqQmC+djc1czYZQuE3oFDjVw8pkG1uyb4IG02PQOZuECuJ3NrivmPYa7odcyJc6b1JRpKcPA6ecAU8lPBu1HSFz+s0vePQtNRPFAloyJLpGnd2MoSN7+GKdHKXbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lHaD/n/7wpUInYFEsB4slfpZwwKwB2XDsElEPwqdiGU=;
 b=hlK0qHaD4NJcCBYjHKlqUZlzEtMDE64Nyw516URhH6RXbHDP5iz1p1W2fkkzq9it55Wma0NrasoptHtE2lrKQSygEAv4mDIw2POA/REkXKi5sM6ubORjGzhu+VVuplO0vPadPc2hOMXAjkT55jDMUqHaWZvotP3tzhSvJV+v5trJkAWDB3/eKwMI4wPee//4IU/szxyaHBkVkLR4aJp4WgZK490jH6v4h/heUpiKrpGoDhJaIRtkum3UNstPyzwJOSlaAWXhabgEi/lUFeUxIad2YkcF1IFYySn5gJGKwDpE91y4gn3ep51GmI0ShoDHLAs4wuSJugm4I9aIqsivHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lHaD/n/7wpUInYFEsB4slfpZwwKwB2XDsElEPwqdiGU=;
 b=grBIx0HHADNr0rjImH0/8Y9yKNc+OXAwcd4ct/ASPz00JfSgKO5TxpJM20T5mvvH7k5L2b1wUUHGDAq2bjMQ+zels+jJctdqflaxymq0B4XigyLVsRAECx+q1ejw2XRK8oIsLqLb42IflWmJebXjtlVa62TXRdqYKPj0+C+bW7wp8GbHjzq17Q3Z8eUN8Er4z1NvCsiSRJZIx9q6+X7Rw0dhSKG3En4mbGOG34zyR7LRRwgaOPBnNiF96YqBFPpP62lSHXYu/lCcvFbpYbxJr2YpB//PqJ5jgtabJZ4L0GQNKwCtlYK2FusxT7diWg766M+LkLPDk4mfM4cgOzSjAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MW4PR12MB7333.namprd12.prod.outlook.com
 (2603:10b6:303:21b::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:23:39 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:23:39 +0000
Date: Wed, 9 Dec 2026 12:23:38 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Nicolin Chen <nicolinc@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>, linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev, driver-core@lists.linux.dev,
	Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable
 devices
Message-ID: <20261209162338.GA1712763@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
 <yq5awlpisa1x.fsf@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5awlpisa1x.fsf@kernel.org>
X-ClientProxiedBy: YT4PR01CA0436.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10d::8) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MW4PR12MB7333:EE_
X-MS-Office365-Filtering-Correlation-Id: 89916364-80d9-4b3c-3aea-08df5610c8a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|11063799006|4143699003|22082099003|18002099003|3023799007|56012099006|261102123227099003|261021135927099003|261022105027099003|261026121527099003|10067099003|261021121427099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	JIn1jXA9ESw2Qkstx+aavfkMong/3AnEvuHfGB1bH5L32k4CpnuG4BOO2WIoWtOQagWanDPYf9baU9RaCjESGLGHL5gMuSNTn/+d9F89oNG+weFWhHXvPe3cjzaOmlwz4O5pKjPnVKf1S95AtEZBrKNNN3q/1ZmQM+vFZ7F6GbTSuScuLJRYM7H7pmIoQp4DKUEcIXzMZ4sXKS4r+9zSc+IOpjJprIsIkn0ZeyslSsIlg4jv5lz4F4anjvDcJOYsajVMVhcHF46aRADPkUb1hGgBSTi1qsPKtBiqCSNZjqxl2+pIHpUVcsW0RbZdYmko6sA+DlNrXARP4u06fmcaFBafEG//T+2N304r/pIt+ZxYsyVYXCbV0XUxTeqbWKzgSocPxE9yixijmaWgyYO21ftudKC+9ePRqoE3kdDCLtReQz7DnlDpiBzSIPEEGzt55PTL8+adL58/EfHXmqJg3WnRZyePYgnAR2aaV/XMotSJy/yQTAWsI2jvJfAcjeZEFTxMocqR5/FOpQR+ai1I5/JY5zfvBZb28JYXtQSYHMeLpYy99XHDv/D0DuB3LwCvXLZnXrs3AK/rPdUcvTKaor/U5AxYzoEifK0N/h8ApjnZMhveJboUvGv5WFvVIACgxISo3SimtaQQh3xV6qga14unhWD2T6Q/kYIyV0Kc/J4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(3023799007)(56012099006)(261102123227099003)(261021135927099003)(261022105027099003)(261026121527099003)(10067099003)(261021121427099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RnQWtxSgd3DdSv5mFH5/l6ZE/HXIlwoSvZOgcuhsdEGp4TmToqmgE29aWT5a?=
 =?us-ascii?Q?RxcBT319jjZfPq9T+NemCe4T+uvb3+c98Tq7ynZ0+Hv0mU2CcSmi6UjQsCri?=
 =?us-ascii?Q?St4Zo800gXwf5EqQIst5UhgOYLtadiDQI6M63yk+rWojo/KhELehWrqZPos5?=
 =?us-ascii?Q?2rapU64rBXst1e+txf6TG01uv7txl2edDjbDu9IwKGEroi0GtMMTe/QmL4dI?=
 =?us-ascii?Q?7z3P+cB96PsZkuoiY2X43ya1B7pruO9ADytZgw7YnvrOljP7bPYkvLuV8I5G?=
 =?us-ascii?Q?wnslp/Me+hl4e3zeF3QJgNIqdQkY4ZCC4oVm53r9J9w6jaCnk78a5NjTBbgJ?=
 =?us-ascii?Q?0IjwqVFA0NkpporD8hrs3zA1EYS2Adfi5MrQ6ahb5QkRtdQHJJD9+S19HU6E?=
 =?us-ascii?Q?tKHyJuJghQFMQlVrUEcxJhnbDOFia7LVnx5dbEeSsmkhX3OaT3X5X9gHZjp6?=
 =?us-ascii?Q?PCaayxcTBdYKBBgvR/a/jggFdwJsoGd/Pb5or6S2632LJl7GeH78u/tMR86t?=
 =?us-ascii?Q?IM7H6rZWzZBI8xcPZx2mtML35M/6OwnBbMNVrzNlLCFXveAUDg0TkuDfC9kV?=
 =?us-ascii?Q?zlW4bYNxN+Gaap0AOIQJGTagIlRN08T8qZfnicSN6gzppVJVaTLOgERWwrlj?=
 =?us-ascii?Q?V7bKvNuLnG30kVgYT50V+RubN+1oYsT6xkrM6XP9Io2cF0108ovPY72jCDLh?=
 =?us-ascii?Q?MTb1gwwFkADcBDR4xR6DfEl8bWv1lFrDJl3zIhjdjczk1fDKLc5F8EkYTJi5?=
 =?us-ascii?Q?/M3wU5qpnfC+3sbH/3984osdgSaDAdOG+7hLFpx5roH9wt8bfI4ps3fT1tWv?=
 =?us-ascii?Q?pncMXu25uDQJ2OIOyj1UtGeVtrmxhNS0ZN3Xb7haz9ZMPA6Cy3ahojIf+55D?=
 =?us-ascii?Q?YgPiIvYxplDMTMLSJ/Z2Ll2JC1SvZiGlTbqfG5rc4E0HvTI8FIrKfT6Qb3Yq?=
 =?us-ascii?Q?KYUft9cNj4WFmc5M6MHgLTi2mCUvK4pFpolg6YMavW8IVKb9vDlBWk6ONG8r?=
 =?us-ascii?Q?8LRRM103yEnYZjx3riMiCZCI3Zas0HDKDA9P4zWCtV4mXVZbEgcCkZrGmU4r?=
 =?us-ascii?Q?xpIp9EYoNeS2MwG+4Mpda3r10HecfCRIqnUupEFZNrpU8A4ombdrgo618kqq?=
 =?us-ascii?Q?3Oe7Qed5URCeQrwTPKMPPhm4oWJ64cuNbMG8t0vdcGLQddtceMiLG50q6KsH?=
 =?us-ascii?Q?RgBZvnd6qhZHiYpvC1HJsXAnmDNweHKQNZ8qhT3qVRocUzJ4/oovZ4P2bd7H?=
 =?us-ascii?Q?1CsGEXSTOxnssUUtDPTJuc15c6FRJZJzx8vrnCZ4/MMr1xBQ/ZKgde47U/pp?=
 =?us-ascii?Q?VfYXNI+k1TG9S/WeKksnyim7E4VSOPYV3VOG57zNZPJpmpUfOrbUBUEQR6pB?=
 =?us-ascii?Q?V50mJsUmhWA0ok8Lo5vSUVHHCZ2wZBANwXh83dWVRbpd0dIVGzJE+PlskUlb?=
 =?us-ascii?Q?CcxSB7bZRu1c4x73/HkF/bmd15noVcl5fNvOwbovGNYSLzUz08GLPyOitmOL?=
 =?us-ascii?Q?dpsEWKJeff4TQtJAIjtnxSt3+RbkXQOCZ/aNR5nac71AdEgdtLu38nFe4pAy?=
 =?us-ascii?Q?BRSFhPjuh27br7Csj2YCZxLTAuZcZHwl1yI2SvcAq+9QC0BdiDVQJ41RqHHl?=
 =?us-ascii?Q?Ba3tHncQsS93lcRc1OY1rsN2cB/gC8L3gVftSmdURDEeuV0mxvVf7ILOT1Jd?=
 =?us-ascii?Q?jzdp0YgEWQYDUbsCKcriNV1LWOZq+ZQ9LQlL3psO1bpKFl20?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89916364-80d9-4b3c-3aea-08df5610c8a8
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:23:39.7417
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I2ik1qyUNu+bd2lP+mkxpO8nVrtv3R0Oh2AY3isqU8EtcUkE2X3BoLKGcmPAW9FQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7333

On Wed, Dec 09, 2026 at 09:47:30PM +0530, Aneesh Kumar K.V wrote:
> Nicolin Chen <nicolinc@nvidia.com> writes:
> 
> > Architecture code can require devices to use unencrypted memory. This makes
> > the DMA API use shared memory for coherent allocations and bounce streaming
> > mappings through SWIOTLB.
> >
> > A device marked with DEV_FLAG_DMA_CC_PRIVATE is able to reach the private
> > memory directly. Add dma_require_unencrypted() that combines the new flag
> > with force_dma_unencrypted(), and use it in the generic DMA code. Also use
> > "unencrypted" in the local variables that hold its result, to avoid mixing
> > the "unencrypted" and "decrypted" terms.
> >
> 
> 
> I'm considering pulling this patch and the previous one into my TDISP
> guest support series.

TDISP guest support is not going to be merged soon, so that doesn't
make much sense. Please just base on Nicolin's series.

> Why not update force_dma_unencrypted() directly
> instead of adding dma_require_unencrypted()? That is, why not do the
> following?
> 
> bool force_dma_unencrypted(struct device *dev)
> {
>         if (dev_dma_cc_private(dev))
> 		return false;
> 
> 	return is_realm_world() || is_protected_kvm_guest();
> }

force_dma_unencrypted is badly named, it is an arch hook, it should be
arch_(). Arch hooks are to implement arch overrides, not common
code. We should not open code the same thing into every arch hook.

Jason
