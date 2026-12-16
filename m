Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797380678;
	b=xjIG+6Q2+R4QEfDaEApgJtl7stwOTZlFTpGFhb9xHcomhxXv7yQ8h5CzfpwMkBHbSNiV
	 eiaiwiCh7dwTclcf619DylnJGIO7yCHE0QUPdZ1KWgR8R11duMWFDJtIAEsP9kuQmXtNa
	 k2gbZQJSXnrLK1dyHPY2E+7NtMCVhvGMghdEp7zTbyTte1YXUE5Mh48Wz2eE6zwBhIQ0c
	 IB+skQ65tglNOKMwOrLYZWVE2JG9ta9RZHI5L/h1V+Dx48FN+JbbWlouSdzfYBVwVeIb3
	 XJHUt3jdhW7zft4ZaF0C4aDmgcyS8mx8CUEct+pYPuAmW1OdtIAVH/gVmJIaiWVcbaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380678;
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
	bh=wIWfhelVox+hzFAkhhoj+1lkCvXWWreudO3rMJhRMu4=;
	b=ofm1D6ynoJb9GnpDj0HfP8kMVgC9WJ0CrkpZVZd3NKyh76RUG0+zoIOJT/QTKLlktZiE
	 OEEf6JeTcW5MgvDn5gGFf44XwT77uqHhwslkUAu46YDw6iShn1mk6wICCsl6IjKadNZ5z
	 VdZhmzMNCZHv7L2T4kELDVevbCkSBO3AqtuL4T1kflEvdveoBTAPWGCLbnd4a3pQm6puc
	 eZ3oPhgcqI83MW9zmsYL2glSitCy/3Y7xzwFoGrIsBouxCZSqkGUs5YIPqq8587KDxK8G
	 h1ymFqcNpD4oDuFVUHLUB5JyperL+cyFCDN/9ec6nH0gK79lkhkKQ+PSeXlwlC3n1rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eIfz7EK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.61
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011061.outbound.protection.outlook.com [40.93.194.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFF2606A31F
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 00:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eIfz7EK8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FO0cGMN/My/gYAZsnSdVo9oCVLWB51dWWTYlye7Im+tts3ojHg/zdXSNF1mbQExwd2ZqKluQwaZX1/1MuQcs+XsnXht7aSaLincf1Q50Zz4DhV/j6rFsxpj3vhfMCl/NwZPqzSz13B2A3dflxvgcts7dIW4rPoYkhL+H8uz5kSG7LjdbB2VxauNcZyFNTgQNeeiPKlPLDDuBHcD6lloP6HwsVrK/R+VwM08SfYUz6qXn2R0vC6gVT3Qboy83/2KdOrJs84XCNBJbjuEiWkwwukuisj+Q+r84yrzQB2NZUUuxzpPZoLM6lyyNuo+CqIgCtK9fkuK9Aiad1f1RgvuOXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wIWfhelVox+hzFAkhhoj+1lkCvXWWreudO3rMJhRMu4=;
 b=L8g0yQqwC1v6HXgBvfPGkuoPwGYAPcHVxiGkU5baFaTAeTYBk/T9u+XG584WrN6p+AXoPGrgOq5ecZWKJgAKhmyb0PAuL94tPNUyy2R7xUTckgwRQdZkDJB6DWVx3x0tRxktWDwHlLLzR7b69XIxpJq4cdb5XLnUqT1gw8iAz4XdffgLTLSU2yM7KCB9jq7bNJHyg56gw0PV14gLM+YadxhQrmENUg3c+1D0RbOWrO2Iu9JnYwaJpkL6Rw0//aq3mr9o/giE5tsn7O+64nZ+8OYZlKrMNDhlOGO7iHxYDK++CKyhagmoZe8I4XF85NCBVVkalgnkZi6dz+fRMkCZFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=8bytes.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wIWfhelVox+hzFAkhhoj+1lkCvXWWreudO3rMJhRMu4=;
 b=eIfz7EK81C8rnvebPzoWfWMA6eJgDhc5cibzxuZnXDBk1l7sbNNsfiXUFXGlkkmzW8WrCZXNkleAuttijG6DG8ACOfMR0VFme6kqLP/k7NCXl1Ee/Koy6G8ijLpe5V00kCSYsF2OG7AlfeyoVzbzb0TWqf+bBfrwDHLVcANmMVh5nQgt7J5OeTke5fOy6zalKXGi4hljuSPtmAr0bAjzRTFnaF+4UX2KIQHPuGF+nzlNKEsKkhxmnk7Shdym5Yw5VgEVBnXyApjP4T2ixecP1yutOGXnmKsex/RjZDaEhc+Azt9cBoB8yCjgpLoK+252VtW4iRNmdrmSDn23TWpWHg==
Received: from PH7PR10CA0019.namprd10.prod.outlook.com (2603:10b6:510:23d::27)
 by CH3PR12MB8934.namprd12.prod.outlook.com (2603:10b6:610:17a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Wed, 16 Dec
 2026 00:24:27 +0000
Received: from PH7PEPF0000000F.namprd21.prod.outlook.com
 (2603:10b6:510:23d:cafe::4f) by PH7PR10CA0019.outlook.office365.com
 (2603:10b6:510:23d::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 00:24:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH7PEPF0000000F.mail.protection.outlook.com (10.167.243.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 00:24:26 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 16:24:05 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 16:24:04 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Tue, 15 Dec 2026 16:24:03 -0800
Date: Tue, 15 Dec 2026 16:24:00 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: <joro@8bytes.org>, Joerg Roedel <joerg.roedel@amd.com>,
	<helgaas@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, Will Deacon <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, <rafael@kernel.org>, Len Brown
	<lenb@kernel.org>, Kevin Tian <kevin.tian@intel.com>, Jonathan Cameron
	<Jonathan.Cameron@huawei.com>, Dave Jiang <dave.jiang@intel.com>, "Dan
 Williams" <djbw@kernel.org>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-acpi@vger.kernel.org>,
	<linux-pci@vger.kernel.org>
Subject: Re: [PATCH v1 0/5] iommu: Keep a device blocked after a failed PCI
 reset
Message-ID: <ayHaIJYIU077aqUJ@nvidia.com>
References: <cover.1793729707.git.nicolinc@nvidia.com>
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
In-Reply-To: <cover.1793729707.git.nicolinc@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000F:EE_|CH3PR12MB8934:EE_
X-MS-Office365-Filtering-Correlation-Id: c404581d-c9d2-4701-34bf-08df5b0af150
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|82310400026|376014|36860700016|7416014|18002099003|22082099003|10067099003|261028144727099003|261021135927099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	6cyC57SynERhtvpxMTTRC8c6ZjDJiuiec6eVI06IkKRbiTJ5JmF1uStJCpfTF0s3aafLP/A+uO1ylK1AHAsK80qM+H5iVvarl8u+lwPPKO7atPu9JgvTbLtJGwfazbyRcLaDSZx8YrEfA3RJRTwyi2dFDuba1P/1yL2pHoqmSepcyT00a5tLLbf3ptHM8gx7aDj+xq6VrHt0qNVmaHjXy+lcWgNPPSQt6sTcMhYy9FpIjUKc3E+hcFEd8IawzMRbHE3L9lOhNNxol9U5H+ieRSxFhVkt9FDZIglqE0v5NKnlBb/RrILqdl8/WUUIj3ZJStwFqI2SvEVqlZGLfKiEGniixC65jHXDzArHMo8WBnNwwcX8lz5gI56feKjmX3kgSUOToiQs838QoQAAE1+Odn+DXkcDRUVqvRE9GSNd4ymcle0WMl6ofd9xAvMW5KAw/5n+CUgBCD5R8sEnIYmRGCf5k5lqg3A+DHr8UOsK50n9bH+moPyV8cYfEEXnRr9qjai7bCD64ZrZvz1eb89tGw0rU73VFabAWYLq5S6PIkATdEyDa/csUgsZXUyEVJE+cnBIjLPUlJg72yU7qHqh0ztuKeBfiyy+oaCz97Fo4km0/cL8dwyDedkuagKMJs+zcGZ74i2jPY52+mTtuZpJOyE0uBCwNYclq+EK2GiAejA=
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(82310400026)(376014)(36860700016)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021135927099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HNoUywGvMxNuniNY6rkWmhEHDsMBViEMxxrxm6aUmkB5aQKpz+izBTWSAOk0BLzUW0bYutkxNj495nIKLGpk6KGnATU/harEIF/LhP7TryMCmbJvfczxgx7XkFeLY9vtzkyegm1uh3+jsgCTnbZ9SA1OBCn8+9a9Vw+tid/V2sji/aKWE4SeoNNPOIamasD4VqdbnTBB4V6LymRsEoUq07eZMnXJAx7iuRTx6nP+qyCah4FTYLev6G3wkqA29DI+MMhpb56/MheT0ERuCc6Oi1OgqqmT71BB1md6tI9LqRKQdsPDITgiAD/vMQZkcWL4XQ0mhUAGd2UTa9gSNQaELUBmyo1PIwq11zEVRY1aDcTHr78fi/QRfhZAKDY7e/+9g15HJBBlQt9xKhQ6CvWonkTuHV1h+1CTsClGu9ZlxeXUmnR7bafXnhZpHUOnewR+
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 00:24:26.5238
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c404581d-c9d2-4701-34bf-08df5b0af150
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8934

On Tue, Nov 03, 2026 at 10:33:41AM -0800, Nicolin Chen wrote:
> This is on Github:
> https://github.com/nicolinc/iommufd/commits/iommu_reset_failure-v1
> 
> Changelog
> v1:
>  * Drop the Assisted-by tags
>  * Split from the SMMUv3 series above
>  * Carry over the Reviewed-by tags from Baolu and Jason

@Joerg

It seems that you aren't planning to take this series this cycle?

If so, maybe we should ask Bjorn to take the first two PCI fixes?

Thanks
Nicolin
