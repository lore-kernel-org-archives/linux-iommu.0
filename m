Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378373;
	b=ZcbA0JQzAVoIY396T7fY0mxk4CiTqVu24TyWnzmzhrf1wHiGmU6xqms4SRptp7WawpVZ
	 GcYD2dYq+r9djPWHKyaG6ckJCYINYLj7KDWq0srH9eN4E3zOLa9uD8GRo6rNsX58kdK0o
	 V0AbVUTc6nJbBT+bdtVq6YR1V37eSioK8NhTrj6ARD2NErX0+IsOxPb9y1Db3xK4ZeGX8
	 bsSyV3ntcOqh/ajjPa0D2VaX1WzQjocv75CyjMwrP5SbKx7jE6aEYWyiPlxHy9w/kWTiS
	 Nf+9XsxGkBMD8FwbC+o+Pj1S59WMI0JEkBsyAj+pUB0/2V/SFj16xY1x1HbKmQL9E1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378373;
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
	bh=SjBe6ON2Q7LRrZDA8y4G3jRQgV/abOoxn+NCsZgbMyM=;
	b=xyAS8jmHkPaZ9Ml5qrgDIB/UT+0h6JAT79QyRjKa03vS3Kg2VFMfsABnYqhXB7zGbu/p
	 OW67yNxFkOQxfogcZxE19GJn4KovMSTAMj6JNd1pOnHSVjIneWtRiSccGMs5ZFjmwrkrB
	 +iAusZz8IyFRtHrYwRmJNj91Lmj6Hr3qHZFcL+fpLyuR3z10RVMFBBDnzigzZdGD9M78W
	 1r/bF3vuwrQLcYlEQBRsmKA6YXooZiDuydpLU+IPK5hkim2ICpyXISpVq2UMPzqK82Jfw
	 F71Jzq/MANFT+W1YeZ+8DslstCrpz+O1w5o9sXm/m1U6AvvZlcUuzAsuThXh2MVNyrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZJwxf843;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.47
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010047.outbound.protection.outlook.com [52.101.85.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2361606A32F
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2361606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZJwxf843
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OriUJpr2eE7LEVev0iuQUf5fJePOYT+pW12RCHhHApgB14YZPbaBZ5YcZHGT2/lP9auWiytMMNmYH7hbsGhL2EmJzGysHp124YsmZdtMT//LopxqavhoivM3CPKaqXmtvu+iJSOOBUTznu7jQBAwBDJx44g/GvAx7GQZuroOt58lwGyt/yNJu9zk0TIoREoL0jnNQRPIJM7QcE1Cj/XK7bEYDf/2Xv4afupzhexvUrxiCrpeprswIHlR2jhIWnxR+eHYR5+V2HfvkFAR8IBYQdK/a+pMnFaMRdYxUTEhv52LvjBBFPaNIrKhTcMVPPs9HLsNNiXvkZ3glC/1MvIHJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SjBe6ON2Q7LRrZDA8y4G3jRQgV/abOoxn+NCsZgbMyM=;
 b=iS3VIGxgPJyjwkOzCjhdoulTavM/FzBKfPRn0LhV4iUjL7vV56hxnw/8De51zZge8H8kwFEzOjlwrySuAf2g7zU/4Cy2YSfT6jBu3gwlKgMAsjkhLvrVdv/hrgJdZmpn1h2Mcm9zpljtmcKli/cI8A4wjD3bPzH1Cex8Rh1U29crcgblSEvAUcQqIctrtR2F9QOGY2+h3iffwnBaZlNLKxRYi/WAM1GuIl+ECjUQnDi30BlDIVkLNT3hFXV22EFm0PAbLpYrg4NZxjs0YhejhiKVBn6s8/U6vq0u8sud+h6K5vajLPtupvzR+8MOVQb5x+hH1MxdD97cMbGIu+rDtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SjBe6ON2Q7LRrZDA8y4G3jRQgV/abOoxn+NCsZgbMyM=;
 b=ZJwxf843UAxOZb7F+mAIxVo2+Bd1BfWah8boceKbYncR/lVV7OZJpx8tajXXt/3UPvdRslPvwmWF7PJsjgJVJm2TRKOfUyj7+E7rqmllxP6bzCDo7vW5SxOc9/pWtGFL+YcWQ6mXnbRoK1wc+Aqupp7J53ukI60C9s/ZwW9oKJM=
Received: from CH0P223CA0001.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::32)
 by DS0PR12MB7679.namprd12.prod.outlook.com (2603:10b6:8:134::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:59:28 +0000
Received: from CH2PEPF00016D48.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::e) by CH0P223CA0001.outlook.office365.com
 (2603:10b6:610:116::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:59:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D48.mail.protection.outlook.com (10.167.244.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 09:59:28 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 03:59:27 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 11/38] iommu/amd: Log error message when IOMMU interrupt setup failed
Date: Fri, 4 Dec 2026 09:56:09 +0000
Message-ID: <20261204095636.335222-12-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D48:EE_|DS0PR12MB7679:EE_
X-MS-Office365-Filtering-Correlation-Id: 65170ecd-8ffb-4e4c-101a-08df51ed491c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261028144727099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ILP7aeL8sSD90nYtVTa4IxERCMdOMSTVfeT2Zq3m0H1dAno2KCN+gE+j9uyGXaMonxKv8+A95naKzaiN0oouTgWgsutMMcor+7Fbuj2s4aE2L1xMlO88/DH73Xp2r+16P6ZdrywetPMnvyALB4ybvcpKutuyB2xYY1+bUG3itgJTtmrzKsRTlL5WFYwBvCSU43KbPpaZhjYKZBlP25i+la14IXpIhRbUYyyfFCE73VnJnXuRWkwa/lM47yT7R8HWzVaVIf4QqNerwt3JLkidU56hqNSVuPWLoDxr6HsdfIbilBYXZGrCN6ZT05TUPE6JUIxEE5l9xVasPKdGrVhiiV5X/ibZXcG32Om+VPf2mUwmV3JYoVtsSKs3iGd2PbYLE/dj5J3nhv4hag2nWKbSLfBJMm6LP7spJ5OAAr5A/feMysPvbXR/FIahanc+szvmNo6EvTrjK/t6IGHaC6lNYtSzhvPP54+ttdqg72N0QRPrLxDOnoPIXF0sioAszSIKV5uwthhW94RFnAD6gYtoNqAvP37JQN3gTnKn19bgZgTiI/TcqOsEi8TS2ZqBq8hzNBsvaP7nEHARLv0n2oHdhmCdNZgb41e+29CkFOcfKXlxtsIew6meetsC6YZ7Ehl/HlrXhJtuu9gOPzOIU7HfBmDwzRfjOdu1+VppiOWJRXUfktSz/r7afvYL14JKs4ZudntOW00+e2qXLM/Mu/ly0g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mzcsAN2fGTh2ALc1yGX2aZYuT1zyn7Eu3YAHNqZ0EkSIvERPxzWtqXAIXg4bv/o4x3k+01Lo9I7zHJY/CqWojdpVyx84Gpmep5eMD25gm0Q/xLPkWQjWC7MWr4XLZ6TI3r1H3aIkfmfkTxyQ0l5AJAgGlgJjvSjfc9TXuCgKZsHee4TIFv8S8s5yuSpNiGpC+CiD9FMCsrkZFthIvWurMIttxBWVezVWTxHlq6hIjpDOgqr8+wznn9iQMnYjWpEn0ro5UM0WvK3AAwpVSFAJfIXTbgHgK7xRX5RSFRGf37zHxenaDU982Gg/CtvqQ1cWn27wca5wIPWYONXKeEQoIfyLWZrUccVhShVARNO5IjcA8owGfF/oiSgEBIOeSyL/YAB3eVWhFcEi11rWX/xNYxGoe0nPGvILjGct1m548JgIw+vhS2zYyeI8TK1f797p
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:59:28.5021
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65170ecd-8ffb-4e4c-101a-08df51ed491c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D48.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7679

iommu_init_irq() returns -ENODEV when XT mode was not selected and the
IOMMU has no MSI capability. MSI and INTCAPXT failures return their own
errno. The caller records the error and tears the IOMMU down without
saying which step failed.

Log the missing capability, and log the errno when interrupt allocation
fails.

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/init.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 1ab254391365..0660604cf579 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -2703,15 +2703,21 @@ static int iommu_init_irq(struct amd_iommu *iommu)
 	if (iommu->int_enabled)
 		goto enable_faults;
 
-	if (amd_iommu_xt_mode == IRQ_REMAP_X2APIC_MODE)
+	if (amd_iommu_xt_mode == IRQ_REMAP_X2APIC_MODE) {
 		ret = iommu_setup_intcapxt(iommu);
-	else if (iommu->dev->msi_cap)
+	} else if (iommu->dev->msi_cap) {
 		ret = iommu_setup_msi(iommu);
-	else
-		ret = -ENODEV;
+	} else {
+		pr_err("IOMMU%d: x2APIC is unavailable and the IOMMU has no MSI capability\n",
+		       iommu->index);
+		return -ENODEV;
+	}
 
-	if (ret)
+	if (ret) {
+		pr_err("IOMMU%d: failed to enable interrupts (%d)\n",
+		       iommu->index, ret);
 		return ret;
+	}
 
 	iommu->int_enabled = true;
 enable_faults:
-- 
2.31.1

