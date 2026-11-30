Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068831;
	b=NQXN/LStP3gOPxdaLNhfNDmVV72VvtGa7sa6Eegoxr/YHdA0Zx2xj4OP/Z1drqsN0Se7
	 FgjQFZ8FshLSRsN81L30dP9tqK7jB4/GrhnHWHhdK0hF5yU+E33x0gWv1Tf3OE6sWxzNF
	 lIFDnnxDf5ZrKZO1uLsDsdIvjbSGnSVAwjVT2Wc7BSrBR04WxEXOc5qKEpl+BT02tnxsu
	 nWPtcHOEWj8MLq6Mm7+AQXU6IpgfEqcsUA6800cCynIEKoeoaJ/sO0JPdQUbDw3LcuNp0
	 MPSA/cUT5ARTJevUZnHwUHtbAzUigGGy2C4UOLIAJorUbfdWH4oV05t2AE/Kg6b4erg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068831;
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
	bh=hXTQgqDns7jifSHgUulnMayudkBhuXbJHvTESTYO4KI=;
	b=HZtI6dqSKJ0OrnjszExACWlAGjq4QvQG0voInSm6knuOsGR5gw2k5IEcwMKTf/V1QWYh
	 h3Zyt8RT5BQjCIFqIRpH6c3SjDvo1d5eiLHU3/XwSvDmlbgOdmAVPmJR5ItxtLpBVbwEX
	 ftZHXh0f0gGFiq2Ev3qcpfKWCnq/DCUZEG6oF/GblJzBG1ukYUb0CV+b0jYAT2lAcss3T
	 oDqyA2k2Z6NM5yq2xK7uo5YtdYP4Tl/O6M7sGd2e0hyTqTuos7H3ywCnmKS0bmPWo/r0E
	 HQB+Gtx6Sal2tnoa/o2ZZSQWkfOK54yN2sW0Tln/H5lYpiQt8H2B8TBeXN/wp0MxEEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="OywEWQr/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.10
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012010.outbound.protection.outlook.com [52.101.53.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA01606A327
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 20:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA01606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OywEWQr/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g/tjEYRWiORuoU4l+k1wjIBQV7yij4XVow+UKMvRY73UPgzUNXYSu9VFIfo+8nWvOlevndHBFhgj9QywcdBtB0TQH2Fcsi2hK65xwaX851BMokrxxwthRv53urZ4rOeIgqCXJqRfaKhIq2lY4RUOsO/BdbecstvxavQVZ6yB5oLmSDQZ4Ke3QMcnGfNK3Xsgjf1Cull76e0igrhtC+vyaT7kdLYvs0w1CIl28r9Vkymi1pfZp1v0g3ZusMpV26KYtiUYcellXeoacMGc6cMnISX4jkgqqXSOIuXajMO+C97JiCC1YnngsnxGFfHyMYyzzxlwyddsfqGSWmnlp4xj4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hXTQgqDns7jifSHgUulnMayudkBhuXbJHvTESTYO4KI=;
 b=L4ugIz8V87TIoEyzztaus2U6KvYPzywoYR0Jh1eIF3d2vHOVNJ6FhD+pzbejsuujQqhsfmc4GAXBDmVbx7vXrws918ol7dPi5cRnj/dXAU3Lx1gMlfzlrJat6KA3/D/oWEyXhSWEts7gZINtdmTgarUhcNuca3ytnIvlfx3F16GbwQgkSSr2TLP1cV2vsUawMsH1+dUwiCXKt2r+smSkmpmrP2/ch3LegN7RIXtZnxR67pHkgpg3bVLIdjiLlpfT2Tvw5KUzg7rkI+A5jV0Ykv5XTzdH4Bqe03UOMlDdlakXAj/xMRGyE0EfKTPXXNVMbYD1bM/I37hDhNl64/Wqrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hXTQgqDns7jifSHgUulnMayudkBhuXbJHvTESTYO4KI=;
 b=OywEWQr/QgPIVVlG45MjI1+AgGaSwQhT5lIoJmvXkyl2Hi2Xh0FbNr3dusicFk2aUVrKHBxL1qsMFCI1PFlTNlhYubJ9yAAomw8iXfWiRycxzjifCJKDnNNF5i1DJb9G9xtF6pXprmBu4t7/siF4oMBGTTAEjHElNa8SOAYelzV09vyLYqdwJJGNxw3yJWbN0e76rQAUoqDD1SWdYbgDMQoNZRIwV7bTFJEmWP/CRZqt2kCRBeyAydJbYX48w/qIRsKzk/CAc6nMc9v30PCIQDRqoJhE0pmfw/QmysCVZDAZKBgNNtqBCFuvC+nZCTAydfj+8h+T7Wb3WMdQ/Kkr1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS4PR12MB9636.namprd12.prod.outlook.com
 (2603:10b6:8:27f::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 20:00:24 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:00:23 +0000
Date: Mon, 30 Nov 2026 16:00:22 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Pranjal Shrivastava <praan@google.com>
Cc: Danny Gonzalez <digonzal@google.com>,
	Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Kevin Tian <kevin.tian@intel.com>, decot@google.com,
	sheenamo@google.com, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, skhawaja@google.com,
	dmatlack@google.com
Subject: Re: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
Message-ID: <20261130200022.GX114472@nvidia.com>
References: <20261120002311.394649-1-digonzal@google.com>
 <aw2I5deMbjmUbs2G@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2I5deMbjmUbs2G@google.com>
X-ClientProxiedBy: YT3PR01CA0023.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:86::28) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS4PR12MB9636:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b8b6418-edd4-4b6f-ed7b-08df4f1c9205
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|5023799004|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261021135927099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	VaY/55ZQYm7jMqiOrVVCgQWz3/yKCEmeW0K23FoziRPQp7CdgioPuXNBvWXVJlmYhJWb1qAmEltHf7o2uYqdUFtFhDFSh4FdqZe+Lgm5RGNsyxx2lzMdb8WD5Y2hni7GBbSQM4V8hk5pvpQt1XZqyKLBdy+Zwto2pyoIcWDGV5l8M8/dn72J+JGNh0WptywnWubdhdLAMUu/xUs6oA0esOYScFIDpLfldLsFWrdw3GDZICQZCQU/EQzWJYbf9Q2HjksF3BQLHkDv3SFAD/PeP95VShsZ1sOSUXr1LaRDAnjMN8it5Z7q7qMOlmitEK7BdGUlNPBXdIK9kR5ZKnN9XR/6a61ljHQoxT1NEC6MA6xHji5tp+F5ivaN60qgxArn7iIIs+TnC2xhRuxr8xO9xsfevSXOpGEAt4UaJ5t+68EAtQpBzRbSixYNurtahk+xJxARuxY9J0V7nhY9X/C5mZCyBMRu4dTelzfjeMMI6HEq7z6gzHY6Oo6Z/Pho2uaUqlr7ysfIsqKC0rNXQYjHANm59hA2PKnMuyYLL7JBbxogEyQMbLWDegiZxwX8IPBDrigRHpeZ6woGPYFe4htpQMHlbgYA5lfXwI2Z0yAOpXCrE/67T5A7xdgd7usyZ4JMd7/1KFkglI3AtR5bMEPMk+ZoqBRc4eUmA+dk6x+1QOk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021135927099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hYQc3qgugLeGqVKNTt/jjqN8oVXM9sL/n+K0oJlCwd6Z2Ju/pUpbs8MO5t9V?=
 =?us-ascii?Q?4hI5MmnbvP39ipWqnk0qcF9L1jM76/x2dHIO11/mwoaB9TkyRCjnMLVzNCES?=
 =?us-ascii?Q?EZ8IkKYlYLK6vzfySO5spgs8DJn9KE8zEV4FPzZdyDGHI8p9t8AlCjAgwvBI?=
 =?us-ascii?Q?2IbCXu1nnPCkretyC7R3FxNId9ooE0W8gNB0SfwD8XyVLynlOKmKMkZ8Ag80?=
 =?us-ascii?Q?/tMMQd8+WoBge3cb9pLk9c4RLpSqRfgEGZPHxajpRjEB50GBglUyEbEyszro?=
 =?us-ascii?Q?qlRC2pybkxJFgsuGxhvsc5ZPtQf2/ASyxWS7MYe+qzPrWVJiHAiXOb4K4MFp?=
 =?us-ascii?Q?5T3g+W46C1J3U0uVF7Hrr2o35iqIKH4Zk2sKa/x66sRE9zO06Cern/yQf5JL?=
 =?us-ascii?Q?aTRN8kdSQ41Bv5iqvxJatRXm7XVpTDPvQbvXHXICrZMzys59jdkQth6QdVvU?=
 =?us-ascii?Q?hdriPgzUqszup4kQmuRcnP+5jhOTTxYFrb9M8MJqAmQ5PrrG/rJvLf13Z4mh?=
 =?us-ascii?Q?xU81aswlRF0YYch48/6sIw7nT7B2hmYpCHt0jR4+0W7XGzdn8Dq9gI6CNmlO?=
 =?us-ascii?Q?su78eIbrStR1Dprt33CqEt8rqj98L5t7LA2U7m/45GVzWK9cqGKy6Yc1mdG7?=
 =?us-ascii?Q?/aPxI1FCVIY+jopuBZTgLKD1dgdQ11kLJCmOqMauEhXu5gnyyFUz3XUIZ8MR?=
 =?us-ascii?Q?KlblxfZIe/8QJJdC01KKWrYHqZUA0W+1nlUeKmM/8Vs4Y/y3E6drYNaBV+6w?=
 =?us-ascii?Q?sRzDE46yXOIfzC0WN/+w02xfZkvjxX+DDz9feKLsl1qkpfMW/0IUwJMDwMaA?=
 =?us-ascii?Q?VXaR2KJrCPQlxJK5Qz1UQYW75NQKviTBZCrx52AfFD3cQYW/RXSkJw7LDQgb?=
 =?us-ascii?Q?6EuIXPtP3g2HgXsAXIFzIAQf7IiJU3f2L8TnI0FGOML6raNsvvwhkwLl8kCX?=
 =?us-ascii?Q?mtFU8tVBf0z4Vum5YTd1jQl6Lsfse/vBtHlU8boPGfmZ1+vtBkLUjbncBovk?=
 =?us-ascii?Q?gOmwQuzX3JJ4VgTMVLDLpw3NAXs4HPz7WUdrtdKzzQUXG+xz66Dt4t6JOMkt?=
 =?us-ascii?Q?CPFA2smgbqdp3ECepRYxDoRHSKUX4MhIOby85gpYWsQ0kR/XEsB1o9hjdc0z?=
 =?us-ascii?Q?K9vW0qBuEcY2cqnd3zazHOxR5RYr5MpMcU4tLgQe/ocNZhgFbRsu0+0onxat?=
 =?us-ascii?Q?FOQ7tpIXXGLau3FpiRYve5IkEGdazRcfYx4syj77S4/vUWLwohBElduUgcEy?=
 =?us-ascii?Q?3j68lv3g35MpqRbYZsuAMgbBs4+cD+5EXXEfz+/vbN0d0DrRnZpg5h0GnDcQ?=
 =?us-ascii?Q?tyWpc2SnUmL7TZZdsXbrdTC6MDpWRIbIfm5iarnJCShK3RdBnWGFs4hKkoP2?=
 =?us-ascii?Q?hmH2A6S4JgpE6hNwpDTwPoyYNSmouP0898d5KWbN15dx6C80oABkijMUrqns?=
 =?us-ascii?Q?VJARjbF+hZWe8mVMsDyIcVGsxKkQ4K3aBSSxrLRjKUx48OzJACrxVGuzhf96?=
 =?us-ascii?Q?BHM4xJU0IjbKzPCIJic/rTbrDCOB1EhG+/pPbkIxlAFAFqop/YSw09V1lMYj?=
 =?us-ascii?Q?Hz1wbXSaupwmINOfTKWkjY1+CPhla0sJsaTSWP2VdVLSECWiXi9QPOKvRJXD?=
 =?us-ascii?Q?TY2bUpZdLUQRp51J7JGH7nZhGVb5pLv7jmJgO50fSg7nsBsLvLgRRW+JR4i0?=
 =?us-ascii?Q?e5DMNzqUktQkPrfw+aOXOInKfx7gwmnBl8H7Znu8yPfniKbd?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b8b6418-edd4-4b6f-ed7b-08df4f1c9205
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:00:23.8388
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H3CpZ3pCxDSPHmZ6o77V8kdLN5eElwRb3074Ql7IUn07F4Kptilyh3xmTNGCmG8Z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9636

On Mon, Nov 30, 2026 at 02:32:05PM +0000, Pranjal Shrivastava wrote:
> On Fri, Nov 20, 2026 at 12:23:09AM +0000, Danny Gonzalez wrote:
> 
> Hi Danny,
> 
> > This series disables ATS on endpoints when an upstream bridge has ACS
> > Translation Blocking (PCI_ACS_TB) enabled, preventing ACS Violations on
> > translated DMA requests.
> > 
> 
> +David, Sami
> 
> I'd like to discuss a tangential problem here.
> 
> AFAIU, today nothing checks the upstream ports' TB before enabling ATS,
> so once TB is set, every Translation Request and Translated TLP from the
> endpoint is blocked as an ACS Violation. TB can legitimately be set by
> firmware or by "pci=config_acs=" in the current kernel, hence ATS
> enablement has to respect it regardless, and I agree with checking it.
> 
> However, a case where we kexec (not Live Update) into a new kernel looks
> like a separate problem though: the previous kernel set TB (e.g. it 
> booted with pci=noats, which makes pci_std_enable_acs() set it), 
> and since pci_enable_acs() keeps existing bits, the next kernel inherits
> it and can't tell it apart from a firmware setting. I don't think a 
> plain (non Live Update) kexec should hand its ACS policy to the next 
> kernel. 
> 
> I'm wondering it the outgoing kernel should restore the ACS control it
> found at boot when shutting down for kexec? That might need
> pci_enable_acs() to remember the value it found, but then the next
> kernel would start from the firmware's settings, as on a cold boot.

I think kexec without live update is fine to consider the predecessor
kernel "firwmare" and inherent the ACS settings.. This seems so niche
I wouldn't invest any code in trying to do anything about it at least.

Jason
