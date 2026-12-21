Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797894676;
	b=RLveKGt/ueUHab9uGSNSBCU16tX6/wssdDLOf1mVM4+cMGe2XNct/KRkwvjNLQXFVZ8I
	 rqQqrvFdtw89qMQ6I49vrKXuqFvdiD3VZBTcfqu1P31Hq8Xqn8YX3Sua/nU6tDuU0dcog
	 WPTedLtOnxevSq2y+AB9L6iftvpH/RjfW4IVryYknbqxUfuvOEdD4vdqOj7UarN368yNl
	 PsHgTbRnICLcGpL6BsKVkd5eiyuBrdIj/bSvhNpq3WMTMPeutYLr5hCV9VBiCTK/+efzX
	 9q1w7VwnTuluYNt5ayGQ27WFwNackRlGcLbwmStLlR3Bscg2ZECirt8480M4imRpJKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894676;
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
	bh=08j/2kd8Wt/ltajAluVATIsTANAIwqu8fw/B3BC/Ej0=;
	b=CwsQfzOospsKmtC+VgPNpNgBczRX2q8UDxWDCSpINzvKp8qDr+1He5k4J61Xc0h2xc9P
	 axIEQTCMej8jiu8jLU7JCGb7A3P4u+HFaVJdYzwxlJkNswhZDutvpjExP8byXFgXUv5ih
	 Txkt8NVR+iafraCvCdAJtppk9LjZR5punonCNClMYijlBAgdnE2zGER8WywL5faTCUKQ0
	 QUsAaOUPRZAEG+Z7DaLYNqr3dv7ndBrZvyTlNiq2FXKJky+d9g1vPHhqtdk5lbl+yeO5+
	 iDpFkNc3NtLpn/YCGHYymap3Cad6BJvYmOOg9P/OpNSf6v/oF3jgxL7tTasjXVYh9gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RrlI7dqm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.1
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012001.outbound.protection.outlook.com [40.107.200.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1106E606A333;
	Mon, 21 Dec 2026 23:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1106E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RrlI7dqm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CrUBl8tFr6CHkD2CS5yzqtbBc2ExBJHqIGZ1BX/ybh1zH9jlAjtNvrTQ04F3PIPIm6hTDhM9qRp7HhXrE8ijb6dIJ3llOc75Vuy7lx/IO2VBZ5zepAGEBzrb25m3jybLUOxvz/ULezA4U4QUmEbLpptG97LSnQAZl4z7UMaSwul46qi9NQw89XvEqU1BgRiahx0l5tfN3k10FbV0DNT5mu+exGD2BHTS5eYZrZ886W5R4gglqFsLrsXImthHLMjzMFcaoc34mT8hW0cpjFyXb5UjKV+BZmPVJf33Rqe4Lq5ZdC1hV1omRjMyR2MEBk6FvxyHGRMNIesWRvVxIYcEwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=08j/2kd8Wt/ltajAluVATIsTANAIwqu8fw/B3BC/Ej0=;
 b=qCwnN6aBCbiaGJ8rIKBbGjo2On9vMYRbCMRA3Uzi16RpNmhmoY9+k83NTfDzJomUnw/nP4pCzUA1e1PlknIc6BxwJhoq3Vyt5lwOZ7qD4dbawngwh4c+e3oYlroKHnRwIYPRh6xiO2z2c70AdYgDSOZjCqiDlvBXkGWgotGSUIcHUwupYmD08u3jzshHwtiQLz7LfdxtSJCNwQ1QQJfKJHtPpZsV6rJKyl/MwLa4FKIxR9sGB4RMlvyG8pJa6C+6WgI6Cr8fxMZ6xTserm6WCMKO7b5Vn2xeIBtIxes3Vhl616Wph5GnUIWhXhb87YPa49olEYX2Nl7GE+CXd6xxaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=08j/2kd8Wt/ltajAluVATIsTANAIwqu8fw/B3BC/Ej0=;
 b=RrlI7dqmZXq/bb8nd/gTtpTjnEGZkDeXnPpJ0J17X7Dkxpa0ziyo7UsTYCPYjyfSjjgm3/DQ3cm4LUvZIyefyeYd54k2yd8kcCKHVkHrpf/sxeSBUp8AvBqlJSTj6A9zj/Pn3+Y7C6HCDjiI6dZh9MuPt/XtSNZAZFmDgbD8k/7DcIdvmr+MpEBvHQirUP98uIVtetEhvMBZ6/e5ztfaXf2p77Y0boMpCpX7lwSAC04ialTgRumYp5kAGGiiBeuhLayFSUrkKPVXn3GQISUvGKdIjtwWvv0ApMHxuUb1/J0TwxtJrtuux8ZqikrFRZ1+xdLZviRoGChbf5nq1T1WFg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:11:07 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:11:06 +0000
Date: Mon, 21 Dec 2026 19:11:05 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>, linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev, driver-core@lists.linux.dev,
	Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Message-ID: <20261221231105.GB357007@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <179675319894.947151.6138163221081549696.b4-review@b4>
 <13fb5b58-1945-4c4d-9b68-0dd6d048405e@arm.com>
 <20261211203448.GA3108195@nvidia.com>
 <axx1rksrpuHf7Yg8@nvidia.com>
 <e68352b9-7f0e-406f-80c2-680a239a9839@arm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e68352b9-7f0e-406f-80c2-680a239a9839@arm.com>
X-ClientProxiedBy: YT3PR01CA0086.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::34) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB8371:EE_
X-MS-Office365-Filtering-Correlation-Id: b533bd46-c1e5-4186-93f5-08df5fb7b113
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	/FgXkxuAqBajJcP8OMMsgu9trYIbEpcan6l8i/5g3h1d/54xojHcWmuo1MTWxqql9zS/58tfEG4D5Phm67aOtjlO4DODiA+QrPfwzBlo5Kkv9qtt21s9hb2juK9pCrztQk8ZeI5+q+4fNtPWVl2c77jge9oQilfz7WkSKhILLvzK/ZkN4FWO22bSbn4cBQI+fFi0PRJPUwJxFFR0UoED4L9b7HTxwqL21qtpt5Y7mDnpawv5N4pGeCj/kWWOWV9Qen3MEayiSsDKSlR0WsZGdDrMmDaNaLbtDyN4VKfyFrZFCxjzgI4y8I4SLjyUDU02ZgqUkfTiWX1A52mRzlIHE371l8AwYv7x1dMmEgswQmfoKd74Ncq+Xk0WftN7L29rxNdeYlLEFPrCHB1esRAR1vUAbzy81Avd8B5qdsgLK+xxdjs6GjrYTuMtU+j9/TyNmw3G02XOe51h3TSSxVLyJLlHg8cHbZQ3RUKjrJ14M3aUwGP87259WUNnlRDUon2P2QMnyj7gQUz2bziuLBAK/ro9X0fSpcMp4UR/D4sh3V5WhAuWHPkYJjTZGaxJlT0NRMOM/NBST0Y1ZpDZyQyXuv6bMf7A9A+7zFzMo4CeDHp3sD2Em8nMdGSwHgOUtIEbd1OHNhmsxGFbvw2Q0EcKc8mLlVAAW9wotYVsMLzNWqk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ptjmYXa04ppb27ZexWgrJGbnkc9L78y5/KdjKs+yO27dxZvNTvOqGWP7Z2kZ?=
 =?us-ascii?Q?FegNJMg78KetoVeDP8EDYSRlNoHeFLO940sYzob48jIRTLqeqvCjg3rV/+ZA?=
 =?us-ascii?Q?dzXOTjNDFSL3cmomLhADi9BBV9//em/anIVSGvjp78fA+tyWjUceBbohTJ+K?=
 =?us-ascii?Q?ihkWcuHlY7FZVG9HahGtooBQu0Rz7wfAcsOv3XxLOW69O56QYth76iGrghB2?=
 =?us-ascii?Q?2/qcsEXmHrD4P/zRQo+JW/gd8/QwzWJtzcBhx1ZJPEimgPD04ZDXkTZ+kJnz?=
 =?us-ascii?Q?LMNITrQW1GrzdTrVTXVMZCVATtjUWYX/TGZtWOj/qYJTvO51qE3L93thPCHz?=
 =?us-ascii?Q?S6ukBlMtI0TuVSvv7V+gZFn4E2zcU8sKqYp8q7o/kVG6O/C+dCpBC+27JLj0?=
 =?us-ascii?Q?zBPqLIz88RCWqwy/AzIO+w3RS7sqXz3Bvj3xC2ZJAwybUfxwnR7F4hK4bIvD?=
 =?us-ascii?Q?Y7Gr1k+p2Kd5EmZyV0bpYezGqChs24yG9XE0hwRO/1ZqOdYbUGOquiu2AOD9?=
 =?us-ascii?Q?S/fllEAzmmHyd42UFZeWqTYJw1n432eycKqJwPrqH33yaWKY5OGJ6Dz95ycs?=
 =?us-ascii?Q?QK7uEQHbaKZf9P0/RVVj6ICSX4kTC22IyPVQsVAb19/qWw69K9Pzgthuw9Vn?=
 =?us-ascii?Q?nm0kq2Z1XchEaj1R9gchbPjOZgJm/KkA31utKpA9cjEoVWOGwKvjDP7lI5K8?=
 =?us-ascii?Q?403q4aR37p3/YeTeDIcJZEgJAYO2dVzsotdC+lm9Zac+2U6uP82WqcEflggU?=
 =?us-ascii?Q?KEsQArB2oXAnt/N0Wnn7s01hhYZts7gtEj+Rinj7gI6xYdqYd75w2KEddzcp?=
 =?us-ascii?Q?/P7O2GqQMkIVVCGNnW6s0wKteuEK86zfy+dCujqBm3Pqki0HEdJhhla/g3QV?=
 =?us-ascii?Q?OiFxQ7ZwNnwF2r504YmoT0Ed7UBwlUZ1hX+myQMADn72HiM4dtzIOFrL84VD?=
 =?us-ascii?Q?a4k1HCwhcxXUqCcuB/X1Gh99o0jPZFx73AfSU8maTBcpJpWxaVRaTUozDZDH?=
 =?us-ascii?Q?d9YdWP6UY245my+vqZ9CsI/MaJJnIfBSFnBMjAEgE3rzAHuY/dcaEukUAYSD?=
 =?us-ascii?Q?fDeS4GgzB/FEwNwahL1nE9RpoF5rMXjVLmyyYBLW4bBt3uE5quinGN21BIGF?=
 =?us-ascii?Q?Le6r/JbQyI9VUMUaNrSG952P8ono5Ho+QwRdixj4y7q8mb671IKpElQFanmz?=
 =?us-ascii?Q?7gI4RydOECuX+I1kc2qMV7gdC2MQKi38fMjGAMpnuLafVOxBNySgytTSfLAl?=
 =?us-ascii?Q?sJ4PBJR9v7A31fn9iCcjN/4YmiLTyB+BUn3hjWL9qv2RalRrcXHpvhW6YZY3?=
 =?us-ascii?Q?p+ATe8j1N3lu024sQE+FSTTO6mOtMJK5TFFL6JwiE0ApIku+8akkXwRbnICS?=
 =?us-ascii?Q?rLSvfWvCXkUNVKWPwbF3/DdZIxjaEYTFs+DjXSHl4GZAXzei01nv8SjPXwRL?=
 =?us-ascii?Q?xB5F7yKVQ1QwdJVhiIsuaS87IUOTilNBdRoMJhYbQXBVfc7iBGWAn85iSEbi?=
 =?us-ascii?Q?AMjN9vLU6hK6GOyUjTsMcegi0DvED4F2BTle3FGvZPo4otjDMuPwggLyocBp?=
 =?us-ascii?Q?nd9XYbgn4oahUOIMzmJSrUULm7tMcM7sfx9M2m/RdthivGevCRmpwHwJ/+fT?=
 =?us-ascii?Q?qd8yEIMiMlywy2DpOpK0ouE49Dt9ZdMqf52Z7f0Zl6iNkyMNvsT6+lep7xQN?=
 =?us-ascii?Q?ewA846fn/iD0Oz8fQPpE0snTAGuHsodbQ586umywl9+2U2Dh?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b533bd46-c1e5-4186-93f5-08df5fb7b113
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:11:06.5764
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fUSJK3JUL0j80Wzt1lY+S9WITK7Twb9lQKmdksTVEej5E9zoN2/6Pozc/W5A2Rsh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8371

On Wed, Dec 16, 2026 at 04:06:12PM +0000, Robin Murphy wrote:

> > In that case, maybe arm_smmu_rmr_install_bypass_ste() should error
> > out for T=1 vSMMU, instead of silently skipping?
> 
> Yes, that is where I believe we should start from, at least. If we're
> booting up our confidential environment and find we're being told "oh hey
> here's this unidentified device you didn't necessarily ask for and by the
> way you must give it uninterrupted access to all your private memory at all
> times", does it really seem like a good idea to blindly accept that?

Well, in the full solution the ACPI tables will be measured and in
theory someone is checking that those measurements don't include
things like RMR attacks.. There are many bad things ACPI can do, so we
end up with this model where we measure it then just trust it.
 
> > > I would love that, unfortunately we still rely on RMR to setup the MSI
> > > mappings for the guest due to the unresolved issues over there..
> > > 
> > > Ah, but maybe we just shouldn't do that anymore?? If there is no T=0
> > > vIOMMU then we don't need the RMR!
> 
> Right. the VMM still needs to do all the host-side S2 IOMMUFD stuff to
> marshal T=0 traffic same as any regular Non-Secure assignment, accordingly
> with however it's doing any kind of interception and rewriting of MSI
> address/payload data, but all of that is invisible to the Realm itself,
> since the Non-Secure (T=0) address space is entirely separate from even the
> Realm (T=1) view of shared pages from NS PAS.
> 
> Also remember that IORT RMRs can't specifically express "MSI" regions
> anyway, so it would take some pretty grotty hacks in the IORT code to
> attempt to guess what might mean what beyond the existing hard-coded
> HiSilicon quirk.

The guest doesn't know the RMR is for MSI. The RMR is used to setup
the ITS page at a known IOVA offset that happens to match the ITS page
the kernel uses. The MSI intercept replaces the guest MSI S1 mapped
ITS page (which points at garbage) with the address fixed into the
kernel.

> > > Though I heard rumors we might see T=1 MSI down the road, so we'd have
> > > to really fix the MSI troubles before we get there.
> 
> As I've said before, T=1 should actually be much less of a concern, because
> the fact that the MSI-X capability is locked means that VFIO-style
> interception is then impossible from the host side anyway.

I don't know if T=1 MSI will come with locked MSI-X too? If so that
would be easier for sure as the RMM would have to entirely handle the
interrupt routing somehow and we don't need to worry about Linux.

> The VMM just has to make sure that whatever the Realm might program
> into the endpoint will work, which means the only real option is
> presenting a vITS topology which can just be statically mapped to
> the underlying Realm ITS(es) at S2 (and the main issue is getting
> the Realm ITS driver to agree with the RMM/host about EventIDs).

This eventid mirroring has been the sticking point in Linux, AFAICT...

I also thought I heard a future GIC could walk guest memory to solve
the EventID issue so maybe that will be how T=1 mode works.

Jason
