Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537852;
	b=VQdZq18cb+PWOY4R32DxfaXuLRuyT78Tp2ey8syk1hXth+owIvKXkci11Ru4naEjjb+1
	 S2ILyNo/isRdcggEOeqUS5T0XdBVUod3fl3HwAjz+QbOyFvD6OUul8StGHo2APoYtQlrg
	 1F0jg7wzoO8UiQDkU4bz/l07epx0+vJJnhOSB9dITqq8/YthRxLgDIpM/cETw843+oBLt
	 oUurPMvXDpyGjFVRblwNymXqGSpmz0G2RM3p/XxLYxvVkV+mKbT2Dw/fCu6jF03ZFm5fS
	 CL4M43KNR/F8CKRecSfA/b+0M1d0rDHYWAboS0BPX4QlIA7hgIvFEqHH0rufuuab7+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537852;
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
	bh=k88qw+hvdm8fPDfJzeVBd9yizkG3igORpEf5ctu96Ak=;
	b=Hay9LcNXTcf3ps1MXQYd2HcFbvfqkxafCnD5lUFEKKwIQ3aqm5VMDJVpV1c0qd9bQS9U
	 56CEKZiUpBnBZJ/o6n7Ad51ootFxRSxhuIP6fH8RBqvjowiAcjSszJg0yw0g6tOxa5Ndl
	 ZpCpzuofim/bzvu910r1d96pmcLf80aDAZoyP9BvzThseSYyUU5Tqgul+kin+lG6aWrXt
	 5uyF/cno+9/nSt+CLngcd1UftEHzatW9FVbqQZIOioVzDv4p8mhU6fj42Fj8xV2HnH6MY
	 am5mpekYSAfzdCwV9Z8GowEZbwyI0VxdiBYVb1Io5ApFaFev03VhA+BH30/rfinWt2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="qvd/KnEe";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.46
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013046.outbound.protection.outlook.com [40.107.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2690606A323;
	Thu, 17 Dec 2026 20:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2690606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qvd/KnEe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KD4wrU+egeKptn2yZR37OrIt6HVeqmnuSNaIJmMS/AG8oHqEF2ncYiz/TF+Rm/ojx2M9gaIf+Lgwt6BCzgbBrh7/vfLuOuxi1RbeZlgYKhgfa/vkoEx+f9SdlyZ9ilI/jXbZoeUASv+vWbGAbxNSpjvF63m+HgwgLO5k4w0O9qo9+rkXWc9K+GcNLcErZLXJI7TCcBxcJLx6TomUyXm5/THUlCXWCbYCk45NKsVVLSi0W8YeOTQQt92KBl9WyQ5a1kaDrPYeUdI89g3XpDi3Td6zNbV3Ui8NjLsqjiNZU/iqvHphKCXWt8iZr82g5rn2MAGuQu43d8YUwZtXyfUmxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k88qw+hvdm8fPDfJzeVBd9yizkG3igORpEf5ctu96Ak=;
 b=tnLsSo5bEijcbZoJWOCPXFXLUXV2PZiObemsG5evhN51GVTslV9kVxTyNQOxfpOn6pEReBWQ2DQ4iJFQWvO0NScgkcar0Jr39Rv6tnXd0P5aUOUn/kF4MqZq1AEutmAfUFHDxpi9S02F62/dmp8a71FmupVCxHWuHYknNtqKYEvxtiRtn9omKR1yw4SolAubwfxH+38sNbbVjkVkCglxOMkh0hFfuTTf0sJEhuuXsZjzhGObjMycpXT6tqbVU2bZ5qtpOqUGxJyb1QJovOOdBMZGW+0n35MzM8mQHF2hCvONIxfHo+334eXUswMYprj0tgVc9CaQkKkd4LwDDXxOsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=google.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k88qw+hvdm8fPDfJzeVBd9yizkG3igORpEf5ctu96Ak=;
 b=qvd/KnEeH9oE1fz/prjhDltNtCzBTM3R13fOYCPO2UufY3ce2ZjvRsEde88xvntUuwctQD84yLVTbYWbohmt0YfXDWLJZ7KLlRcDEjirugkJ3b1YnIgjZpAJZ5ua0OkJPaYKF4pIFglDfRaWJPL2UXhjo85zdux6LHdl4oT8P/2Vy9bQR19a0q0AKOGeP83oPCyysDD3ErgEiFKtPI2Yd0gp8lH/L2azgRrz4wzFdVUaBbACOsWWXaQK9U9cn1k7pnIcaepVc7AitI9M/lSsGqAyfIY4ZbAhm0Z4Lcjy/LDZ7wTi0OOd/W2hUdYxC274VbIZFGfF6ttjm0lFvSoNKw==
Received: from SJ0PR13CA0117.namprd13.prod.outlook.com (2603:10b6:a03:2c5::32)
 by SA1PR12MB6679.namprd12.prod.outlook.com (2603:10b6:806:252::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:03:50 +0000
Received: from PH7PEPF0000000A.namprd04.prod.outlook.com
 (2603:10b6:a03:2c5:cafe::f) by SJ0PR13CA0117.outlook.office365.com
 (2603:10b6:a03:2c5::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 20:03:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH7PEPF0000000A.mail.protection.outlook.com (10.167.243.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 20:03:50 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 12:03:27 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 12:03:27 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 17 Dec 2026 12:03:25 -0800
Date: Thu, 17 Dec 2026 12:03:23 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Mostafa Saleh <smostafa@google.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, <joro@8bytes.org>, Will Deacon
	<will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	<rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold
	<johan@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
	<aneesh.kumar@kernel.org>, Mark Rutland <mark.rutland@arm.com>, "Pranjal
 Shrivastava" <praan@google.com>, <linux-kernel@vger.kernel.org>,
	<iommu@lists.linux.dev>, <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	<shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayRACzgxSzcBSYUi@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
 <ayPIwqfWpLVZYClX@google.com>
 <ayQbBpmBdgxUoymV@nvidia.com>
 <ayQyZGV5zezIJVAy@google.com>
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
In-Reply-To: <ayQyZGV5zezIJVAy@google.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000A:EE_|SA1PR12MB6679:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c04d8b9-c4ab-480f-88f9-08df5c78de5f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|7416014|376014|18002099003|22082099003|10067099003|261021135927099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|6133799003|56012099006|11063799006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	LcJacAzLYu9NoEjjBw12vLMxaSnHHHtaupc1kilhZwQ4s8TrCTdd+lzTWRUw0FiDoxMUq83fB/RA7to0XBrF7IyvAb5JN3KY+8TcLYtvPM3U5f4YK+WrEQj214LmeTQ4Tzp85YFsIPsqx9vkhzNxGinPcKxt8fIRy63aqMg4JDBZGiC6/eOYX4YcMGoiOudHFB/u70Ocl0iapg7Klpi6xIorBX8/rgv4srpDqp+sKJrOLEV/8kGX1KTAms6MB/Wgee2R5oXSB0ibcUlK4n0JFRxpx29D1HyCPos3iKST4L35ZDHemRZ1wqMKE93KMUrQ7Uzn3k0xdgqSqHKwkehWa9yggB9NrgBYHrOQJre0kSbsZRhYrd54w5MJYl8/puPfRPW/TrRZ4DOLfUWExSPQbYwOT4FMsmFf+DbYljoBVOicEHFiDO3zkBs2NOnngfMjrdCAnfIEeGoQw0bNaJuSWN64sAhDSBXw7ArIzchlRpIdEvbftgQ8Nx2Bw4ManvHvqPmUXOyBXAnD9kqUTHQH+UzR6OUzXikuuf/9PFu2A1P5VGTXrYa7KsEblSRdod9ZOvRClMs5tUX+5JdgYOQ7PlrtaTp8eonWB7L2AINNWEAsquBMUsuOV+Cu9Je6DhUmmHFHeFLX85+pjPueCT77P8sIssIN13nllXgmpDuwzOJfNnhMwc9OxmQd8t1TGlHgE4xC1C/vtXx9fghbJHH/jg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021135927099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IoV9PcrESq2VRkcCK+LcmNRa48Hm+ET/cq6ek0FZEZChKizqaZhj0J+yIODiUSv44NZghbOOXcSsPzJ/d1OrKTV0TWjPOkbLBGEmvli8D3ebbKM5h5kB7pcCWhbBOvCRKyfdn0YylUcIxtkdE70ms1tKf1WiFlDnN664LhsXL7+OIoRBcNWWkktIcGjEICjB4shSEl+vK8bu4mJvgmrRdpvYbueSwoxYY3atF+fCMFe9/S4VFWS6YcMrwRRpY0oZmOZ6qEhLNQZTsQomRCL3d3adQcihc32UFWb3yJ452ffB9k22tq1tzRwTGdE/6MWrbWs/6BzVu24WJYnLzYWliovqXtVN7Bqw2UbaExTc2m6K7om7FMojsEHBLWlicCekj+eewjfnlw0lU4JLfWxLaoWJ9CRc6MStbvYC33VB41zV02unrwyMR/PSWGdxrXr/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:03:50.6105
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c04d8b9-c4ab-480f-88f9-08df5c78de5f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6679

On Thu, Dec 17, 2026 at 07:05:08PM +0000, Mostafa Saleh wrote:
> On Thu, Dec 17, 2026 at 09:25:26AM -0800, Nicolin Chen wrote:
> > But one can argue that FW (e.g. DTB) is supposed to describe the
> > HW accurately, as it's not a "config" to turn on and off certain
> > features. And the realm SMMU on NVIDIA chip does support CMDQV.
> > So, such a FW describing CMDQV is accurate.
> 
> No, this is not about config vs HW, this is virtualization. The
> hypervisor provides a virtual platform (with device passthrough in
> some cases) and the HW description presented must match it, that
> includes IPA, virtual SID, GSIs and interrupt controller, supported
> features, CPU topology, etc... and many of those have nothing to do
> with the real HW.

Again. The "HW description" is written by VMM. Neither kernel nor
RMM could control. Letting it probe in the guest kernel does not
sound safe per CC standard. So, kernel must do something about it.

> For example, KVM hides many CPU features from the VM, or vfio-pci
> will trap and emulate the config space (vfio_pci_config.c) for the
> guest and it hides many capabilities (/* not yet */) as PASID, instead
> of the guest figuring out it is being virtualized and ignoring it
> from the PCI driver code.

Both of the examples hide a feature in the device's own registers,
not in a firmware table. On the other hand, CMDQV isn't detectable
via any VSMMU register.

> > "arm,instdata-override" would end up in the STE in the IPA space
> > where RMM has the full access so RMM can validate it.
> 
> But how would the RMM deal with that, would it ignore the guest or
> throw an error?

RMM can and should abort the STE in such case.

> Anyway, this was just an example, there is still
> dma-coherent or in the future other bindings can be added that alter
> driver HW config, and in that case the RMM might not be aware of it.

And we should be careful with those. Otherwise, how can we ensure
the CC VM is safe?

> > CMDQV's MMIO range would not be attested by the RMM since we are
> > missing the corresponding RSI. And it would be wrong that kernel
> > carries on with it staying in the shared space. And RMM wouldn't
> > validate either after that.
> > 
> > > We have to assume the firmware description is trusted, otherwise,
> > 
> > Robin's remarks on rejecting RMR in realm suggests differently.
> > 
> 
> Robin says that the RMR is a firmware bug and should be rejected
> loudly which is different from assuming what features the RMM have
> based on is_realm_world().

It's not an assumption. But I think you made a good point: maybe
we should put a rejection instead of a silent skip.

Thanks
Nicolin
