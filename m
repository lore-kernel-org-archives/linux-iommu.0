Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796909419;
	b=IvGQSnPZXddBwSmv7LvByslxHIPKos/oUb7Fl4XrFqbGC925Ta1fExhGFJpuAcdrNpQx
	 f8gJtRU0rPHSMZrlDajxyQNgb1q2pEyexdO6m0AcT02+l1JLiIGCkqH6/uyELVlBCoIPh
	 M/db7jtkCw91GjN9n4chGo3kwFByAC7Zwn4cIe5DvaMMTGNA0Kt/IftzK3fOzxs38dFcf
	 ynKxLB0GFXG09PeaC1WBxRi9s3SidTYFk+VjZF1aOmg8zhDqUh6bq646X9WseGUby5Aum
	 yosy+kqaWVZWKeGpp/C+n62bct2Y400g9mrgvODiTTQKZWpnvWN7e4mn89v3/idGw8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909419;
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
	bh=MR7413ngSdvLKJ1YSGfWu0ibBunL1PP15bHF7e0XOaM=;
	b=EdmzPFGAx4sVSUHXlNOJuOFcAXMktuPL7zgfSk45tU3ny4ksf2H4+Ci6MFgmYe4Jo+JG
	 7erLgug/UyknNWsY067dYNKbG/bY5XnpAtxtKO/GO43SoLrtCg9GDx+IC7QCYLJjmmGzL
	 gSgPpAo8VHE74s5nOPEBp9NrEsoaGh1gOv7bAU9Fh8Jb7J6fVtwL6oz5/TClfulAe41Rr
	 NB5OIz1dH6tbwAGswkrHF6o7rCyqQsfvSr5zH7a9Uzw4U1Sa6LKTjrCFZ+iARfJ2mn4OE
	 6oAPR4Oxv+ekbLosX50UTYeegAoeonEacy3PYQ3eQykGtnMJLU8SwgyPYq3DGlrjUgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qvMtwHng;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.12
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013012.outbound.protection.outlook.com [40.93.196.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510B0606A32F;
	Thu, 10 Dec 2026 13:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qvMtwHng
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jVpnRiWWg32hX0D1jgtJFlBNLSjIEWCWqrKW9ptJlzpjwJVKrDRe9BDJG/fjkOMmuuttyznqUwSlou/ZWAEywhRM1XY6oefyDZFrMfpYYVMwgNRRd9PCMwHg1r1wpWHTNmN66cHpqQcmPLn1kxeNEMGvnOz+PJgN+rvtWJrbDqSV/azC9p2hHiau274A6Cmv/eSvB0zq9/eTDX8dDyC8B0kabh6ngvmDShXZiPZiTrYxx9RoWMn1AigaKLdHKfsP9abVDZ32FdfnONLtfQWcKKtIxrEGxyNSxaxwJCXswZWOuH5kh2Dirz4ji4E+tHL9rv5iW5zqFi+dIDFFU8iiYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MR7413ngSdvLKJ1YSGfWu0ibBunL1PP15bHF7e0XOaM=;
 b=IpeVamcoTEvFAQbGT2KUyCec9BtYzU3CQPmiqXBSstSabuI0cd4Dkw9zmSjGBFzR1F52ywwgoebtERaOhdC3Uw7mUGqJ97RnnfiEm5RuXjIMRNUYtykZc39KITafBIrgbCLLi46A/67QqEm7NM8jer2PiVOpur9Rq5ufCxnAdiqGQ9zNa5BdEYM5V1Wl1PByOy1nAhdSEJk8fUkPJ5UUYFHDwY4QIsqgtU1OmuSEwakVEwMfR9eMJ0rDyS7Xhw8+L4jMHJj50unvtpPz0fskVnPgIeRTsfKm6x2Wm6gsbMFQeT9r/88itBJIKaI2tRsMqeDjnWdo8KGdjRs2EumLLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MR7413ngSdvLKJ1YSGfWu0ibBunL1PP15bHF7e0XOaM=;
 b=qvMtwHngH3Cr7FGYgMCQKtKbXBBT/L3q/1qAUbTqjZ97P5RxJNGiLqsWRIQURuoIzpmC/sFZD1ICqmfKdcuwhX1MvyeNSRtlllA+Wy+T5Xowv/uEXdtlU2VmoMAHtJQqTsrpem+9/Ks+TKHuNM2UD5jRXkxZ1oLcVQMGUgBYj/hjGLYkja+KT1etsF40/WXJ527OV0GtziCmEy+1hrX6S8CK79oyT8VvzVdoopQQgZyBBxYx1Tnu/xC9UWZ0UfBmoK0CARuzrBH4hLeiqDHEJWB3uP0DTp03ej18RZQE14dTCmFn+FP/eK71kq5g7tb5RIwCSPjrHMv9ns/8++8Pzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LY0PR12MB325698.namprd12.prod.outlook.com
 (2603:10b6:408:3bb::14) by SA3PR12MB9199.namprd12.prod.outlook.com
 (2603:10b6:806:398::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 13:30:12 +0000
Received: from LY0PR12MB325698.namprd12.prod.outlook.com
 ([fe80::b65f:1548:5b35:e2b5]) by LY0PR12MB325698.namprd12.prod.outlook.com
 ([fe80::b65f:1548:5b35:e2b5%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 13:30:11 +0000
Date: Thu, 10 Dec 2026 09:30:10 -0400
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
Message-ID: <20261210133010.GE1712763@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
 <yq5awlpisa1x.fsf@kernel.org>
 <20261209162338.GA1712763@nvidia.com>
 <yq5atsklsfem.fsf@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5atsklsfem.fsf@kernel.org>
X-ClientProxiedBy: YT4P288CA0096.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::25) To LY0PR12MB325698.namprd12.prod.outlook.com
 (2603:10b6:408:3bb::14)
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
X-MS-TrafficTypeDiagnostic: LY0PR12MB325698:EE_|SA3PR12MB9199:EE_
X-MS-Office365-Filtering-Correlation-Id: f4b42feb-0007-4cda-7611-08df56c1b77b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|11063799006|4143699003|56012099006|3023799007|22082099003|18002099003|261026121527099003|10067099003|261028144727099003|261026140227099003|261021135927099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	sNIT02V2GZ9wuY7u0bSYPfs2A6XRE5HU4vNP5/tOwFXoufyc1aap+zv2DdajciX4D/tQs9jscJvj5VmMglhq8vAiLWcHqf4f0+CADcB7dt/pKsT6Yf+d4jw4UY52I+W6fB4vvE0ohDZcRsl5a2rIQZ7h20KAB6Pj+fM/TCPuzMXa6wKeNsizFHN0otHBzBeBetOGYNvNOUa4iRv/ClPQatbJiX9b7vcUPMPZc2wSrXTIb8XfmBa92QAZYCLqtJL6ux9OqGqux7vc2kWc3yED4yPD33AbbvjPQac1D8WDXLVrqmFlGvhMC8xLPsaP4Sg6cqV/IF3h0jwXRqQ7AOgVeFTIhk4MkGs0ZbYmfF2JLVuNVOkSM/2jgb+nEIHinR/IYklAknDyLwfAwUB++A194a2IcD3b8zB+8X7tK1qYNMWJD4ffPtsdbOH1/j6R8CJso7iJduaFdfGM9PvO4o0dS/e5hdsoQx4Vu211AQ/ootq5RwrGbNrMbzDhdxaK3Aj5Cz8zcRC2l+d+gZbcSNCWphaGS1o5TpfzsCP6+e0fxz2tpkcSSRE1DnXObYE5toplolINe/ThqvSp8eAXjQQf5/Ar0uAGcSKLeHztK2CzmKgOVhGIMNNKNAjw15Nq6MTBJ/YkkH9504SpdaZZnhsn3w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB325698.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(11063799006)(4143699003)(56012099006)(3023799007)(22082099003)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261026140227099003)(261021135927099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aalb0CzmkQRCeQWg85UYACFGEWszwbAYJKDm5EjwBDnxL1va6C4p4IcWFgaH?=
 =?us-ascii?Q?VS8lLpxEemMUAfBw7tnjEgEjRQ22V5+3NKAzpU65S9qYzf1DV5p1bYZTwpHw?=
 =?us-ascii?Q?2cfo8pNsoAfjVSll3F0kKHVnaSm7TgS5vBsR6YTkqT3RBoWBIaHz/Jjx2rSc?=
 =?us-ascii?Q?aor5oetBW2WyNlY7KPsgQtWn/EbiDS/ygWvMTbuCW1mUKIExnb9q8SDkeFEx?=
 =?us-ascii?Q?c+BgN3LKke5moulNVTku6FWtcC4ToS6Gsmq+poHuZzd4N9tpmWo/6StqmU+d?=
 =?us-ascii?Q?GF7YAZgc+iKuUUGmkDMedS4AoK3M23DBRyNCBrxWLNGE+LFM/g9rNJOg4Iv2?=
 =?us-ascii?Q?PoZTf+oM30oAIqyoalELkqI+3D94InDFCHT4P8AExM8Bhhp8zy5Yh/QEFy5x?=
 =?us-ascii?Q?2S4FpZL4IJxFud8b950VffPQe/iZIzRzJki5u2r4JYrcS7SAKP8fgcNGlj9y?=
 =?us-ascii?Q?acTHrFISSHm0LLqM1s3STK6t7wZ84Dyzb3MzGp2UmMHzsYLaA3gwoCzGhUK6?=
 =?us-ascii?Q?PqszWe68EOASgOSmLksSeWuSp/Js9teAhJhDCfelye3olKp44hcVSDhR0zZ0?=
 =?us-ascii?Q?UR7usCrR0nI0MI9KgNKE6TLs7vbXFf5rV/n6VcJJyeVjD1OiK1U84QsqcwAJ?=
 =?us-ascii?Q?N5YkmcAEQecQBOI47Yh+wPUcJV6NTJ1BIYQhj1btlcARzlHVFTxWENbi600R?=
 =?us-ascii?Q?kQUXv2f8j8tyTCta869NyaW6j+ciDiYq+HOm/ObaEu6s2wiGCRi2beXGG6/N?=
 =?us-ascii?Q?dp1hZOAedtzlRPkhJPwHYBVFPJHB/4aS7j+RM74y0ou4TSNgb1KfTMGGOasz?=
 =?us-ascii?Q?HH//tUDg31XWYfGWY+HsrFqudPp87ZxKec4A7ZusbGrFOAusS1g9x55TVPXj?=
 =?us-ascii?Q?ohyEiYvBdyOlF2ADeDffgsSVjkNCchFyZ5sN8TJd1PGZWvgmq2OpQib8MluO?=
 =?us-ascii?Q?K9mAyK0RS3jvj1C6ygIlDG2VdmkzJLcQyFvMq2oBigK9OwqqONpaN3RL+CuW?=
 =?us-ascii?Q?gFM0LrLJRk5McZ24VGzSLb+T29QR4pNWYJ/y/mLJKZopRsIaCif+dUj2vO3T?=
 =?us-ascii?Q?YCQLN3RTEMkgm3bWvEH77Nf2s1qjsuKVim0jbLh7bTqH+96iI720/5EHPuRS?=
 =?us-ascii?Q?BxilIUZCf5P2nhtozEVRlFJkJHtZyytfk3nmLBfRdlw72ltF0qh+yFhbFqwU?=
 =?us-ascii?Q?r1B93wdSAjpdWZX7RLVl43fNY0pYo4Au1o4zsmj2mo3myfzKbAjts3NRW+RW?=
 =?us-ascii?Q?Ofz4bu5qzFTisKVFpHTClBiZBhLc1HzVE/IFNBtPIPugJ7n8pZiOaYFntaAi?=
 =?us-ascii?Q?I9lkeYIt874FowVqb3yp5HnN5/mK/YlGc/eZrPhptOUhSnUIMmnaCNiIIIjD?=
 =?us-ascii?Q?7FUoLy4L8mCWk12+mENQavdxNzc3wDirAvE5/BGRFvFkXR+4eFFOlQxnAe1z?=
 =?us-ascii?Q?Z/y6a9WaEuOcRJRBCIJIu9o0uATT8ATVw0jZsapGDBzpEpx4OsJJtXIWT0L9?=
 =?us-ascii?Q?xnx1IEhx3gQM+LSDgob9GJYrPo2Mof3GyT+8omlGCqEj4MNn2/L3llnLOYY0?=
 =?us-ascii?Q?GJDabhXHT+M16ZBKeh6nCn8tMO71l3CLiZapqEMEj2+Yfwmq+hrCX4zQ57dD?=
 =?us-ascii?Q?0oeoZVQxTCu02CvBBERM3pyYQ3MNablyN2F6tNhVE4+E3H4Qi9f+NENcdYy1?=
 =?us-ascii?Q?R4VaEoW8yMTGSlPt/p7B78tKsSZcYx2wFPrtCl+imlrg2oUN?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4b42feb-0007-4cda-7611-08df56c1b77b
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB325698.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 13:30:11.8091
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AMlgc6/3MZQ+5Gx+qMAghW8R8NfGVIAxnDTpZhRMPpdgGLUzlGiweGHJj4hijerT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9199

On Thu, Dec 10, 2026 at 02:04:09PM +0530, Aneesh Kumar K.V wrote:
> Jason Gunthorpe <jgg@nvidia.com> writes:
> 
> > On Wed, Dec 09, 2026 at 09:47:30PM +0530, Aneesh Kumar K.V wrote:
> >> Nicolin Chen <nicolinc@nvidia.com> writes:
> >> 
> 
>  [ ... 22 lines skipped ... ] 
> 
> >> bool force_dma_unencrypted(struct device *dev)
> >> {
> >>         if (dev_dma_cc_private(dev))
> >> 		return false;
> >> 
> >> 	return is_realm_world() || is_protected_kvm_guest();
> >> }
> >
> > force_dma_unencrypted is badly named, it is an arch hook, it should be
> > arch_(). Arch hooks are to implement arch overrides, not common
> > code. We should not open code the same thing into every arch hook.
> >
> 
> Should we then rename force_dma_unencrypted() to
> arch_dma_requires_unencrypted(dev)?

Probably we should eventually change things around so that the bit in
the struct device indicates that unusual partial access mode is active
and we should query the arch code when the device's DMA is setup to
default the bit. Then we don't have the DMA API calling into arch
hooks here at all.

But given how things are night now that might be a bit of stretch to
do in this series..

Jason

