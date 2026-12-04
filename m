Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378692;
	b=pSkrbzBq0rcZ1eitfamdfpXTOIaXwagUXM2/78XlIgXRvqtrf4Xk0LkicweBkKkhAAzh
	 mVSvXws6w2kc4Jdx03xBobqL2ffaUNyW4xc9nEGEFeeL6Q9tAknwcev/tj4wrat7qac5G
	 zIqjtscn/TXOSGccbcnl1W4zV8FD6rdeJw9CGSkfk5o/gHodeuaMqeo4kebL8mibwtS0I
	 xDjv9b/7uXHd5OtHCbJ83sOepJb3c6b6gkAgqJSTKaY/GVRdyay9DWWa/mNtNHzDXKYuR
	 zg2cD/YytQoVjm7wW61AESkssM+FvR28Nxsl8e1Gra0c2BrQrr50NTwbtd9gFv4rhyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378692;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=o0KhQfWyELb3t2ES6b9/zz1yOCJJJPLtbTTc2yq1nEk=;
	b=nxE0DOIAO9oT2NIRUwIMXvCzOzl3hSDfA8QkCMvOemrXUOzFQWBZavvnvVc/a0GSLoTS
	 a4FXVOJd8O29ZoMnk5CEYvAsGYR1ryx7Wju8LRBsuTHvOruZHW1E7Z2ENPaEXSQfuGmAs
	 mBNtiJCA2pm/1b5baro8+EckZajGj2G4A1npdGW6KuCpVhCc4gWxCmgToyrwT+vODBaEO
	 Xq4xPEw1oN/TKZxhC+DJqc7bejQYZP/rOLfBqUsKxA0IwIS8pL/bWHPFaFMqkMT6qQrY1
	 7SVYEXQCY/XgK8LlaiTZzXUWbs6ZWkZAAKwnrVt3i0dJ8FPDX6irUfH8y23Uf0JPQQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XhZ66YOH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.22
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010022.outbound.protection.outlook.com [52.101.56.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDA7606A32D
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XhZ66YOH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TObdOwFh0nu2iQ91NFu4JEOabxyYhjgVh/w4fsunXsEDz/yJW6AJzjHmRMmQpQozzxn2CTuMLhQqDPkApa8l7DtI0czv9zgFzjr8vr3OAH4v0jLWV4O68QHg5lolLwc+I5hGHUOp4WObsOLzpki+PZSsNIBSSiMaFdVoS0Lf7flRclstk1PUp0mzhyLzCGiEOmj4o7rpdn60cvdn6B2LBMAuDPrOOfKnDLmvKF0HvRo0w/hxR6wLd9t0uOPanLa9J1sdexyJkCg7L1DZdw6v0fvUDmkkoaKKUrQKPGH+zOxqC92an7XdouFAMxjxOkJv7/otbmcIMGIY+2HzG53OFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o0KhQfWyELb3t2ES6b9/zz1yOCJJJPLtbTTc2yq1nEk=;
 b=f4tjb87/MAKlS50G5UmuLviX1N0Cq7GgCA6TsnaMxKHbnJ9WNsxsv3vVnk/km3M7b/YILN3+Nt5i65JoLxIEHzjjxjPHk1pwD/iGDP4ttbXCklHCm6I+04e/1+cFfbCR5I2W9WffOW8EXbN5YH1waBvO5NdIYUYP2q80UHbPOFJ0SmSjEqVGeg2FWOVMU1ID37uc4Y8ZZuQzt9P6gaYfs+aOawlJYaI4ijIq0hZ40ZKyU4jG8zPwJ3mh/8XR5MXKrPi3hRWh8pRIrhp+fnZUZuVbQs8BHJ/Gaxyo9OG7GzdU/PB6uSNYxd8El6AdPaQjNSoMb0oAJvpdkfFi3kaXjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o0KhQfWyELb3t2ES6b9/zz1yOCJJJPLtbTTc2yq1nEk=;
 b=XhZ66YOHNSclo8A1PDqIO4OkKt9Vi9AJiNA/KMB0524oYhhfgVNk5SiLzn4y0+KSUwWyBHs09IxNVxwzkN8Qll9Q4UI+aENkpRMFhKSDfydlHQDKd9kwYC0xtItFbUGUUFo2EhU6JeuXl5p0RxT2gI1VbpkXDY6Hr20n7nhFto8=
Received: from MW4PR03CA0025.namprd03.prod.outlook.com (2603:10b6:303:8f::30)
 by CY3PR12MB9608.namprd12.prod.outlook.com (2603:10b6:930:102::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:04:46 +0000
Received: from SJ5PEPF000001C8.namprd05.prod.outlook.com
 (2603:10b6:303:8f:cafe::5) by MW4PR03CA0025.outlook.office365.com
 (2603:10b6:303:8f::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:04:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001C8.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:04:45 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:04:43 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 29/38] iommu/amd: Restore an SVA PASID after PCI reset
Date: Fri, 4 Dec 2026 09:56:27 +0000
Message-ID: <20261204095636.335222-30-vasant.hegde@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204095636.335222-1-vasant.hegde@amd.com>
References: <20261204095636.335222-1-vasant.hegde@amd.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001C8:EE_|CY3PR12MB9608:EE_
X-MS-Office365-Filtering-Correlation-Id: 6992fdb9-dcbb-4aea-5762-08df51ee0618
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	OduoqH3Cq7hZoQzrgl9q+L+yx0qAzx5eoqdf0PwiIwzjPcCKcpE1gTFN97vINmlo56MU9G0LV5zkocudBrWMzR2iZ8b98f53VHKP8Yfxxf6oMZSLg3LQqQOYKPLQZQN38IBt5xt7AcvksrWwx0RrxXvq//1llfuxD+IWIMCRufb7TNSJlQGo4+AAOhwLGhC4tVbUpuQY11//8E2V5B37KDmo26lA0POiuM8LoucD3h4BEdRJMilKKGc4bFh2rRI5BUaeFs0fFkIA7OLWJRWzkoM5SIDud/OxKaK7tbQC4Rmfqa5WjqTT/rS8RA4qTB7gzGlv4O6wKDBQrsp6gl1CV1BY/SaAAaAEIfj4JRMCmqbWKRLBcWTs0FqiP3IKIndS+LgYE8rKVxea1RTTfWkS8vTByzxgBgJ3w8ZfrUnSyHuBaEKtQt3rh398AMXxYde8Ocmo99enpC8LaXAUsWNnZHREBJIh99kjdekHRDHjj5xCIzt78DOw8Fp0kDY6ClG2Ud5ZKJeSqTELI0DDIEjicxXLXotchnm9tfFO1aeapzI1NZk2/SZ9cxcxNmRzUcTP6Ys3qYA8imwkGJp1FQdb2MvmRS38X3Y9u6SntJ7mT5iFkSZdCXR29NXfhxpDjBtEkU+ArBX4JtSWBnRj16lcfejfN9CEN7x4nOKagqcSn6BFPSfCC+KvhBhFTcd9K3ksAurxhB0vN7CSiKXV2o4RRA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KI9gcdPH3R1qyLBqk8kBDAFH6yrfOA/B6TyYO4nGo3tmUqvA1wJI6mINCoZXeOY3ol2WyvtjUDwlyhe1gwY3CqNWDGjzp26hj7ebw+J3tEZGEfWSa1aQ0UpdLbAkpw2bgtlj0CjfEgXRkY/HctH1MzcM5q6FCmXZYGypOsBqhfQ9G/mM10fxf8/RC7yJqhVhtCQ9gpd5uukESboEAbtivBrNJ/hU01E5ko0Yho9Iizdx4pRqKPlR5Y7oXkZPiKrw2a9kDEGBgsl7LfMS6KdAkfoYePua77KPTbOHYVc6Yd7DYieF9QGhPZHR0mbIJ2B3/iKpGSwya88weHmxy7H7LYbITYQKsI9fNWBphN7w0A8spGt6Ghkqs2zs20egL6c5u7G16Yo3qgGUgOUDYKSHaMN4lOEXXd61ipzdJuIC+4XG0yyvH89EM6VK6VjtJs8e
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:04:45.5231
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6992fdb9-dcbb-4aea-5762-08df51ee0618
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001C8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9608

From: Santosh Shukla <santosh.shukla@amd.com>

pci_dev_reset_iommu_done() re-attaches every PASID with old set to the
group's blocking domain. iommu_sva_set_dev_pasid() rejects any old
domain, so the core warns and the PASID stays unprogrammed until the
device is unbound.

prepare() has already cleared the GCR3 entry and dropped the SVA
tracking record. A blocking old domain is therefore a fresh attach.
Replacing one attached domain with another still returns -EOPNOTSUPP.

Fixes: c279e83953d9 ("iommu: Introduce pci_dev_reset_iommu_prepare/done()")
Signed-off-by: Santosh Shukla <santosh.shukla@amd.com>
Cc: stable@vger.kernel.org
[Updated description - Vasant]
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/pasid.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/amd/pasid.c b/drivers/iommu/amd/pasid.c
index 40be5902087c..87fd2688574c 100644
--- a/drivers/iommu/amd/pasid.c
+++ b/drivers/iommu/amd/pasid.c
@@ -109,7 +109,12 @@ static int iommu_sva_set_dev_pasid(struct iommu_domain *domain,
 	unsigned long flags;
 	int ret = -EINVAL;
 
-	if (old)
+	/*
+	 * pci_dev_reset_iommu_done() passes the blocking domain. prepare()
+	 * has already cleared this PASID, so program it again. Replacing
+	 * one attached domain with another is not supported.
+	 */
+	if (old && old->type != IOMMU_DOMAIN_BLOCKED)
 		return -EOPNOTSUPP;
 
 	/* PASID zero is used for requests from the I/O device without PASID */
-- 
2.31.1

