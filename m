Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378344;
	b=H/5EzThFsmP7wucSXpXMi9RNCIKELTEZp2SSIOjv5/W/7MeF9+JaBPcTe2KJtuXKhSU8
	 qXu1OsMCyuGe8fJZyP/v0mvvV0GZzWBnn2W6jTcclfQwe301y2ILD/MfLbWZmGwKWor4I
	 RtG3SOOTTla8rY0+zWNE71JjkwdWKAxrPSnm2VK8THiGrffPgl4mc2/Fi3P3XmtahNNPr
	 ehfIKDBc5XyhNSfv47JD2p9mfP+4ndR7A7uSeFG2tvHJEB0Q3gNOIM7iVPgZleOxTCP1P
	 djSFnqM4F8nArqaHC/I0Xu/phkOZtvjVDd7uVX3eEOHFivwT6sAAJ7aRtnaRRwoC05w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378344;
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
	bh=T7bDrgd3CWQ/FX73wxsmKdPLWjfbgsMUs8btX3VTQsA=;
	b=kwsXq+F3twbxYpD0+wi2LNTCZAPuAqov8PsJeXPKcGPH3wtxUI3woTC3hZrn7x7LbLJf
	 dg2/6Vj3Al0uqwc+3V3kR5+M6SpDDd31gZJHs0tNblXASCx8SSh2m0xxBEBUypHXc7qVf
	 H3qncV0kg+0oVvzWeFBBioRnEYwKxYcf8vYXWcF/mveU3Hj8aJXy+0mVpaT9iAstK6CI5
	 6lEJ+qn8vaBVhnUBg7MLPW7igfOanGjKJ27oHwK4fNofQFp7HWhRw27XlVpqrjLpYiAOY
	 GK3H+kBnr7YHCnU6b5pwGBgkIoT+i+hyPWULH5w9TcTcco5Qqsn+7kJiKurItd0crzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LhQpsLON;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.61
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012061.outbound.protection.outlook.com [40.107.209.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5848C606A332
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5848C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LhQpsLON
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xPv+vUIi0EHTG3Uqp2a2+CFZAsoOQNHENPt63eleyGDpBG41Ec6ziSGGtSz07Borf4vyp//9Dm0RTQ3E/ovvvYe3/CSXfHQ1odVBlEjh2cyhEHj3ps08Ovjcga7fRLqUn9DO6PM64lYA8y1SdWbSLDcCm04U6hYalV2Aoy/rPlHEYSgMRJBgWR0KHZcgnFdAA7dUUtSt8CbV4uEgTWSS6saTyqzgW2NorpZcMK4wwsJUb/uE+O/npXt/eI+y4kjex93c1c1XSb882i48s3PA+kJjUvfHBm+z3IwmSsLy9uFjvaimfeJjU5vqXseGwNhf01+PkLsPbxgL9Wy9Gesnlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T7bDrgd3CWQ/FX73wxsmKdPLWjfbgsMUs8btX3VTQsA=;
 b=qIBjOpx67KNtG+Gb/h+V0UDNvUcL9+tgj6sP3mTKnq6RGNci2d7cti8hzuv3YF0vYnPb1mXq7QqTfdPHA8W7cN0QfyJ25oV0extpTrxhXl6M90+QczL/ayBOd8Luag7ETCmf6zHsUXWhRKenmAblAzg5xHwDORCNlfNn5JKWAg7cxOb50EYkIQoU2ZuoThbiqnW8DIQXHVS2CWfnf3qRvnboU6ju+M0Gl7z9ObTZbioIr9vXbirQlkG+DfNNaRlwXywhAnktefX43ZGNzqieTkifbkyX7ZDOwR6vgTK2mPqnws+t9Hcvl0mP0HZEkqQ7OKUVk/pZQ2yHnlQEqqp4JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T7bDrgd3CWQ/FX73wxsmKdPLWjfbgsMUs8btX3VTQsA=;
 b=LhQpsLON6ZTgpAQPB2eSECS7FUhH9l8UAEr3fdOamDwH/0t3KOnxdOYTHvOOZq3JmgrXT+499nA7J8tMdjtHDqwi9o9A2AAVHCQqOi/X1yZRw6HzYgWizRG0zmRpwT0kWLrt6o6rMiSJ7Jw4AQG+C41bqjsXCiqF3B7BCRQWreM=
Received: from CH0PR07CA0012.namprd07.prod.outlook.com (2603:10b6:610:32::17)
 by PH8PR12MB7232.namprd12.prod.outlook.com (2603:10b6:510:224::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:59:00 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:32:cafe::66) by CH0PR07CA0012.outlook.office365.com
 (2603:10b6:610:32::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:59:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 09:59:00 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 03:58:58 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 09/38] iommu/amd: Destroy protection domain IDs after the domains are freed
Date: Fri, 4 Dec 2026 09:56:07 +0000
Message-ID: <20261204095636.335222-10-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|PH8PR12MB7232:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a1c6020-bacb-4a89-6122-08df51ed384f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	VdTt70/HguOuosn1EJ5kQuEceAg+TIU2+UiYt2cJ4ZmjmqqLS39+dZwSFoztls7yDPojaYHr+aUGDBLkH8Wi5IkzxSpK+/x8zOMCJ/hQhIwsgCQ1SZX56Qw1ykFwfHKjQuWQys6wdgQGFy2Pm70j3UoFPRVeW9vaMaeNLaF62iMU15u9d6++IQOHr6e4gbszaBNQk7xjVqQavtJ1LmYonVTWfMAgtIEPjtnKcOqh0b8a7XMbMP+kw3FfdwVWG+qlOWGKOasRUzykMDpa4CUTn2ak/RlsfHj+hNfnQ2p46lNhd9njgeTP8ad0NIdvY5JpiiUDir6ZjGOwwCKryVfnLkCRSRv6kpeyWQcODqDwVwFu8QUMkDwPeZsuRThy0D9ZHIcdG3rKfo13BTMdsD1aLiBiqyx8AYkeytSGMoPYEEcqUXtSJKDXOArQ/TyBYwQVb9KSSrvCXa0J4Gdl5Z7HryVDvJhq6Yy9aUOLG8pI6vA8NJz/Ys6Qwy1cRZ1HMDnn8lB6wGgDww0XawMfbbb0b44HCDPBcDSicPmBZb1VVx6bdSCJICw9JNC2799MECqN1JRJRQEg1E2B+i7wBrU1ahqrTR8zmR7SUbKqSIbGn8Lhos8kHL2mtpFsBgBFk/eaSckWM7UhtUC9wgY/go8rGgbx0u2gr69bDxSzEVuReS2e8AB4w+cNRRxdCFR+yjb87tj6OvOlYiZbeR+BaREbzw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+ML/GGUqNa9EnYgclAAdkX3zsD7MHPkyAJ5Nah9FtSdy6Op0BaqeQ+s+jKfBYaPKIDbzgXy9ElcGmMpdqF+AN6k2a7GfwBZeBtfELytwDddD8lOmnpK743lFs+U000RCUCrz9ImApe2r+zodvaRGKYFoP3zsQkFMYjOpscvJnj/eM8yzukOmhWvZYtODUNY0u9CWhs66iAiQX10nFwIqqhH2r3dLOdhpzC0xro5km4OZv2bxHnNMdUKydLMjVTKnFPD172b0FUxEOYFJADmpL1Y//cZ6+WDW2cQ0vulCgU0Jj+p2ComH05myti8/3WAyFRC9Ah8YTkRM0o+FHusX1311HteglvVGaBGUl13RykwPitY0WwDlLI0F5h4/wnknLclJ6eQt0vTCY+erTH2Z3rQ29Hlnaneivqnt8jO0J6QlTWdPwzelCslaRAMIu+cE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:59:00.3157
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a1c6020-bacb-4a89-6122-08df51ed384f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7232

free_dma_resources() destroyed the protection-domain IDA before
free_iommu_resources() unregistered the IOMMU. Unregister frees the
group default domains, and amd_iommu_domain_free() then calls ida_free()
on an IDA that has already been destroyed. That warns for every domain
ID released during init failure.

Move the destroy into free_iommu_resources(), after free_iommu_all()
has unregistered the devices and the domains have released their IDs.

Reviewed-by: Dheeraj Kumar Srivastava <dheerajkumar.srivastava@amd.com>
Tested-by: Dheeraj Kumar Srivastava <dheerajkumar.srivastava@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 482d8b6a631a..e92bd59ca2a5 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -3216,6 +3216,7 @@ static struct syscore amd_iommu_syscore = {
 static void __init free_iommu_resources(void)
 {
 	free_iommu_all();
+	amd_iommu_pdom_id_destroy();
 	free_pci_segments();
 }
 
@@ -3318,7 +3319,6 @@ static bool __init check_ioapic_information(void)
 
 static void __init free_dma_resources(void)
 {
-	amd_iommu_pdom_id_destroy();
 	free_unity_maps();
 }
 
-- 
2.31.1

