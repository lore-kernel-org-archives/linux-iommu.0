Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866707;
	b=uN6DndEy+7ZyeizYLkoZhhmOunDewtZkL5AXvuIYtghmxW1GH8mVlU85Hx5K1H1ZPYEA
	 4XlpDgwUvkK+fLbHovpXKIAuVuRMrNuTVyGSzHrn5M/DAWvwkffXe59dQA4j6KdvJycEx
	 RPipG+1p37Z+jyzIv+DULxUKqe3eXSQDttA8ER2Aa8SWc7RMpJS42/7z6SbYFu4a3K0Dz
	 cJ5FDrUmhlftU5N48QrRd64BsNqRwgbktzXyybql1PvSyS/wruZJf1sUIJbr1duBX+Ru2
	 Yop2sgl+uSk76Sn0+P+kYhu9EWftZO4urb/q5yXzV41c6VUcuVxnJ3fya5tKyFwKjgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866707;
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
	bh=pPGZGsn7oTfMmsKha+tLoRuTuxkc30M6nagrmZDtTSo=;
	b=uP7z8nqIcMec48SRqBNMCfV+KLaq4Wmh3Et5nyMIvo6nNHiqFl6gQKS1MC7povqWmEKu
	 vFwlFHBRVPEVtvrEKlHsK+ZYfMQ4oEcFDe0vYBJ5uYNto4/LPo3FqGi7Skgqrzx7haU5w
	 5KHywdGRDY8jUJYYZUC69TlI1lz27dimMSKURroiK7Irymw93eBo8I4Zwb01PmdVvzAXB
	 xt4DefXccb9bDbGOH40Tksa0RiJkGuZBkqABGtgKHmiCO4yZcyjknVa/YLXSAJ4Mnqzd2
	 3bM2hyzr+v4X+9B6CMJ9Ep+jqnbf/n3QSNyZ/sXfE1lQM5EFV4PXC8JVaxlZHuWOewA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="dh/aRdsu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010063.outbound.protection.outlook.com [52.101.85.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46568606A336;
	Mon, 21 Dec 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46568606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dh/aRdsu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vfqZOqSHZzlI65duSnEQ8ShDdEimKu9bnKsUxxHD2nW4/FTlmPzpHiNomXI9j7fgHY4GZC8eCSfMF6WWo1Hb+uHzmr3bXS8j+LMBVIV62O4mUe0Fb6q7Mty007/JryiIDD4ZwB54iw1DPGNE/M9ldxnuPrMpunpv5GsfhjlrJnehfo+fcK/NUMhXlqkbFAxKraGrYChC100y9HtqsztkZ+pO7zxT1Ref1CnasBAGNoBVu1r66T01gW1mIZZwqMvMkOLQmx16SbKLEt+M/qVCAHa3jRJ31LlO4ZK+gAe4GCXjc0HQyS4Cla8M+VzIWX07Ek/Yd4om7gi3UitKvFa5dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pPGZGsn7oTfMmsKha+tLoRuTuxkc30M6nagrmZDtTSo=;
 b=PyZCLp49JTNtweM1DkdDvZW29SC37wsViEPnL5FLtyIlZdROrSO5+r89e9WDGfUJbvBAVDwLkkJevshLedhqWdq59rdWu8GDx6wq/XuBlq5F61C0YAGya5Dbf7tBDcKU/VHjW5NxijMMEHV32dG5q6tN/zhCF5iEMmSPN47m5uuqRkLHQaFfTVrhLQE+cBK0wBBUgbFpDDn5wfrxPkeboRf8uF0N7jXH3ybbxCba9HjCbl7tlD0mnB3i+RRQw2NoFukges5t43F8UF3LkUmK/9lJu/nr905W5U1aVp/JjY5IC5hiRL1ZDQqBZ+3zIwgGHa9oqy/R+6wV6LCt/crHgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pPGZGsn7oTfMmsKha+tLoRuTuxkc30M6nagrmZDtTSo=;
 b=dh/aRdsuimaGcCzDojtKZsLqYW/nQPZwCRV0HwxSC0ZvfALDAl2PBk7aXGdiqKBy99rzgIUDY2WgNQRrcmxO9opTzTRAQ8kU8QtgxeUIgAc0DgWBVEXHtyo5RrIcEaSLi7ha/cih80wv5D7i5Mcij+H/AVF9LNNzb8uNJFfTV+purdxXfYt8r5UpJLLJMxKmx9HIEbAuPFUiClhDzY6frB9FiHkRmA0gXveB2qlgpDF3iCGTqYeDmkxHXpJ84oNA4hY2dVhbX9W1P0d5QsQKzYxB7SgbHFwhHmG8IKlDMgIJ8U1s+wwh1hZFChTKaw5kPNEiG/DjhO5MxY1FE191rQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA0PR12MB8205.namprd12.prod.outlook.com
 (2603:10b6:208:400::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 15:24:59 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:24:59 +0000
Date: Mon, 21 Dec 2026 11:24:58 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Alexey Kardashevskiy <aik@amd.com>, Vasant Hegde <vasant.hegde@amd.com>
Cc: "Tian, Kevin" <kevin.tian@intel.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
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
Message-ID: <20261221152458.GE130723@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <2426e736-bdaa-4658-afa3-cd906521967b@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2426e736-bdaa-4658-afa3-cd906521967b@amd.com>
X-ClientProxiedBy: YT4PR01CA0383.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fd::29) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA0PR12MB8205:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bbaeaa0-cb0d-4eb8-68f3-08df5f76934e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021135927099003|261021121427099003|10067099003|4143699003|11063799006|56012099006|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	B/1FYAh4gz+piug5bTnIo/uWMbuRDgTC1gH32sIZ/PSEcruDm3nkqMGe52/qjxd2APJtPEY2/qhR/yokw3aVngu60JjwrJRRpup5vtaBSK+mWsX5YgFBoDbuPYS2oAohBRO7OF16dl9EuGUOwjR42eA0rZXHCgDAB5YLYepvSJ/X+HFqDEGP6fVyjcEQpkSmWSA9E38qJwikI9PcP9Rit5ZYcLVXxEi+tM3N65+okRMv2ZvIRvKfH+4W3weK1PJGjcgTFBc/AKhiMZe6Vmze6Sf88khAahetN81uOSk5YrUwpTTf5pxyQ5P/4ZgCemzFzsHk9vvd4JTpdjrV9bC5ijbVo6/Dy2NX0XDDywYEp9ddeSUfvC4Ngk0oJkmEb7uSsao9IO04ca0kAgutqD30rSE7S+jqIh12cFqC2HugRic862jsabO1bd0AwP2CHMrPQpVvbApfTFNEtU3q6cuN5yvvNmgRzdRXwMGac29S3i08k3Zip7IhCIx9PmeJxz6iC3CZo5trsoOpCBr35shgYqQlSYrsrVNZF7CK7/+DwEy1bv1HSfkZrZQu2mWfHVjAC1/RPc0KDqccO+OWMzadkMuwbwJVJ5CQnh+oOcYGDfOv38tIAyEQa012M+I5LnB8+0cchQttnWArlwuKovITsZq4RgGBeKehaBLVNBdOK6c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021121427099003)(10067099003)(4143699003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Jrex/pj0BB9AAapoum39uxrUPkWK4S9dolju8YewphD2jwlhdkv6gW/CrPnt?=
 =?us-ascii?Q?lXoOu4WNkd06mQXZah0WxWiZ12iYkb4McAeb9vjxWrP05jEd0d3oD4MR/4FS?=
 =?us-ascii?Q?nZBC7JTAPFD1E4n8U/0dgWT7istYhOK1mCzpNNhWg4pNpKat+nuVAPEQhlkh?=
 =?us-ascii?Q?vDRgAbkdER9Z7Nb61A+oJgCb4DGcy4ihX/y3M7dC7pxY3bfLjDYR3orV+uGD?=
 =?us-ascii?Q?mWArZE+0nhv5H8HKk6v/4gjZ1DwgaEd0r4LiP6+EOTwh7Lwu6Ow5N9C1bkqd?=
 =?us-ascii?Q?wppZnciJfQRTfsJAo0ZIib0Z6+HLu9gTfXSNWWYDshpHtkB94x9JEg41N6mB?=
 =?us-ascii?Q?iqIygRhzmIBhJKwPsHuwhgFen67uzcWmwjSi7DuwB3Dyt9a626w6MXtkQ4ND?=
 =?us-ascii?Q?FNfG6GT59SLGh9C6GTGiuwtygwEJug4Ig0y6MU0BTGtpmKd/4xzLTKjvRzH8?=
 =?us-ascii?Q?RZyuMbAQh5JExSei3mO2Hg5CMvJgYBdhpJ1OoCyV43z7ieUGwTMyhlfIOMAR?=
 =?us-ascii?Q?9/KXenOgny7pD1WIQopAmIrIq1O3NlDwV8K57cvdQ401t7IZf+KMiAU3wZUq?=
 =?us-ascii?Q?TC+Tep9YnWdaayP9qa/lA8jt2NG4oupeg16C6mU0JHteaHeR3+vLBE5XQYal?=
 =?us-ascii?Q?8+225df1qc1pyl8xal1c21yyhDam/J+R6+eklUk1ts+bd6yCpjOu16w+qwhR?=
 =?us-ascii?Q?xXKPJCNxSCZta509mm6pawRSZKaZmoNRLpnPmT2tWa8zDbWFsw1V3pJthwqu?=
 =?us-ascii?Q?dqhRuUSNUjHCwD4F11+z8gTIVLjeMnHXmRtRI0taYYjmOTygXukhUoItJnN1?=
 =?us-ascii?Q?KsuMtdDhyx2IRCoC0yfOjqR1mggdeoxxsNfuQDUs9tLthu92FBvYXAqdN63g?=
 =?us-ascii?Q?Ge+9z+Z/NtuxnBCGlnznusxHJN/L0DdZTwblb/l17C/9hE1icliyX3p4QnDf?=
 =?us-ascii?Q?y3zJWWct326jZcKEnGUo5dqidMEBzHu8Tf3gxenmYDLOLtg5aU0g6ZSNjQgw?=
 =?us-ascii?Q?lnZpVtuwJobh0dd+R3DMh4O86pjdyMQEtp15cCEeZbFkWx1JvjZN9g6tLiQ4?=
 =?us-ascii?Q?W90xffwCwFqkjqaGobHyFlcgSBGMeEOOW1d41+t+nsRMm383F5o/26LZE/g2?=
 =?us-ascii?Q?z8oiTZaNGqblSIupXwd5eplblKhSjKqK2DGfiIggnGhazbutFOBDNMHQpnvq?=
 =?us-ascii?Q?LIGhWjsIGYB2VChwtMCtECYPmqA0WgeloB4FwfDO6NsUZADl5h7wfpxIXoxT?=
 =?us-ascii?Q?lHfXeGi7oTavSeqEfXIeyGmiyCATCfV9H6uME80IzAqLTMR+zcrdtlMfLam4?=
 =?us-ascii?Q?GWDff/2h9uQp4Ja+kESG8H6DFOOpkJVBwG+Et7EQ+Cn6z8TTNdKefoYN2Buh?=
 =?us-ascii?Q?QMBhP0u9vBv4gmZ5lNaxFuHI+B6mV5QFDVqbTL6h5uBfAbBju9pYmT2urcA6?=
 =?us-ascii?Q?U8sB8RbApzc1c+aXvquuQdHOKJmYfMjgmWrGLAgOlpLviJh1oaqLCTThFuqf?=
 =?us-ascii?Q?32KTSuPAlhMDTxo+/mHuiL5qWWTuipagZo9HXEkj2YNT/6x5fiv3MlKgXx7F?=
 =?us-ascii?Q?KcFbwAfJGdPQL4IXsAjQegjOrR2RiH/WNxY349EZB1TyoQhjEtvUjfNcsH0/?=
 =?us-ascii?Q?kT6flMc3OD1jsnEFq4Qq5toY0NteFO/PMeU31MFoKh2hq4+g08cCOozo+v36?=
 =?us-ascii?Q?2xfLNPmic+l7D+hP5SEWwVW3BX7U7F/xkW5FFQjhU38zhJG/?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bbaeaa0-cb0d-4eb8-68f3-08df5f76934e
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:24:59.3309
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SRMaK6/WuC1rBDyRDwzHI99f6T+tYFY+VJczRuZibRS3wzgvb7EGT2d/w+tsjkz5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8205

On Wed, Dec 16, 2026 at 10:42:38PM +1100, Alexey Kardashevskiy wrote:
> On 10/12/26 01:01, Jason Gunthorpe wrote:
> > On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
> > > > From: Nicolin Chen <nicolinc@nvidia.com>
> > > > Sent: Tuesday, December 1, 2026 3:34 PM
> > > > 
> > > > This series prepares Realm guest IOMMU and DMA subsystems for devices
> > > > that
> > > > are present but not yet inside the Realm trust boundary.
> > > > 
> > > > Inside a confidential guest, we expect that all the iommus are going to be
> > > > T=1 aware; there seems to be no interest in supporting IOMMUs that handle
> > > > T=0 only. This means they only work on devices that have been put into the
> > > > run state and issue T=1 transactions.
> > > 
> > > there are three possibilities: T=1 only, T=0 only, T=1 and T=0
> > > 
> > > "no interest in ... T=0 only". then any interest in handling both T=1/T=0?
> > 
> > AFAICT nobody has an iommu that can handle both T=1 and T=0 through
> > the same translation tables stored in private memory.
> 
> I am pretty sure that (Vasant, help) AMD vIOMMU uses a guest table
> (encrypted) and a host table and these two can handle both T=0 and
> T=1 at the same time (as there is RMP to assist) so AMD it is not
> one of "the three arches" from below, or is it? Thanks,

I would say AMD has a security bug if the host controlled IOMMU can
point the non-secure DTE at GCR3 stored in private guest memory.

Because then you can point a non-secure controlled HW block at *any*
guest memory, and with dirty tracking now you can write to any guest
private memory from the VMM. That's bad.

Only a secure DTE should be able to walk GCR3 in private guest memory,
and AFAIK, the secure DTE only handles T=1 ? Otherwise when does the
non-secure DTE ever get used?

Vasant?

Jason
