Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378607;
	b=t5RZrpP4kZoJp5X//4te6f3xfETRHBsgHMrs2o/fSRRLM7S2kE7U0LKH2OSzukofabY6
	 /VGxlvISqFNEEf1SUYv9OPu436gBObLvCgUuIx7goO+7o3lSl+E9pYHZrc2RY0RvcTfOl
	 PJ9i2Y3h+XbMOCmLyNqhP3UvAZBd1J7mSMRL9VBptL9Kqw5I5wc1wruED/o9ssauRZy/8
	 UqqMZTT1+rD8Een1hv2YW3Lao+6om7Nq9nvvyrWePGj9K64/IINjoSmWKWzH8yTEZdImo
	 0koC9dJTMB+V6F8QtVpEg8H/xVBYa35UW+ZfVRUdUxy9PVZ5uUPQOAIHuaAfUKDBdxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378607;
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
	bh=JCbG5LVFFZaVqlGrYstUHe+H5FRcegQrr/i6KYLxLDg=;
	b=c/zBpLsOtAsUy8IST75mDTB0PdJWaPw0xfwMDXBpZvT8gShLpEZv9MoK2rm+IE5ppDN2
	 Bxf5mB76R9Dz2hGZXXeOACnZfhSYJxegrZuz1xb6SSbS5ncgRGnthrwX1B/tCb37fvX82
	 D4bm+RkJW7whEaXHGjhAxDQroJnZyRq+mXmEloyzlmtjjpEiAFaclxGq5OashuYJ6A+2k
	 rV06Gw6lOw4dSGXWSMUpxwvf9MRQt9FA4EBuIsLQ8cIEnc9Eh/5Czq+ES53s/Grj+yk9M
	 v2VJ/xgsfKBazHh1x/Vj8FhyHRE8XOpV07ZIGpKaGArwHeKUoCDudiyYGjherTu+Y2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SbFl7Rsg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.66
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010066.outbound.protection.outlook.com [52.101.85.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D7C606A6A6
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D7C606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SbFl7Rsg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wCK0xqzr2i68Xc2Px3DLLemYg3W7LicrezXKSX4AdWZpNbeENyx22krWulYuIN22MCyEYG/NU4FffJxtwmggsFdQ73VhNEj7xCos/G/arW4ZSEdcndSJDMFiJG74eAOCXgN13+2/R5auyLoP16Qlw97J52JLT7JfX+UiIMAh1WO9rIXAACK5l0qikVNAQ2jIrw3itTiB7gKjtKPT/pRPrgVeaq2bVcajQOnidMh6swoW2h1Tj6+0ML9qxHpDbWS/2vejmV3ZsHYM1Mua9Ty2Kc01ByqDBfke9AAVRroamL0uIwq+eCul6JjwTgrfLs4T2Ia/fGhm2ShgsV7P6i6Dag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JCbG5LVFFZaVqlGrYstUHe+H5FRcegQrr/i6KYLxLDg=;
 b=Ss8kCkH3NBAD0QGlcgVmjFEVZV0BpQG/tiLTUuF6lRe53eU74vGWWvNmXWsovo/1dbSl4Gt8f41K/6v+VkPWEX2Wnq94xPP2jUwV53Q7y71AVD/6yqx4x10Bz3WzjNN83RdDt4xfwyPppnFKqCiCF9v55zaBwrdXMxpqMAqAPtTR7We7sbVrSJxgr6Egf2r6DA63EGo7JNMXZHKnVcrfWISrAh+Dk73/Aks1UziSQaYRm1CjGSoGpdraIII36cby/YTBuremMvn+DReK7vm8N1w1ENNynxKbkQtddkxeEoDbbxjlrmh5+5WEmzKPVNKEYHIvjqEAnC9lnMtHHtIA9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JCbG5LVFFZaVqlGrYstUHe+H5FRcegQrr/i6KYLxLDg=;
 b=SbFl7Rsg1efr1tK5VFY70vVvu4WOkEjfqHfr87zg8Krw2X10DESb02S3QkV5Sr4ABFPz95U3iMddstMIEAGw5PMQ8dwWnzctHnqls+gFSfdHY4jFjtET6cYb5cI2tx4xSanJ5wuCrbUfh+9agoWyXl5oC+mvD6szsKffkWKksCo=
Received: from MW4PR04CA0388.namprd04.prod.outlook.com (2603:10b6:303:81::33)
 by CY8PR12MB7706.namprd12.prod.outlook.com (2603:10b6:930:85::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:03:21 +0000
Received: from SJ5PEPF000001CB.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::4b) by MW4PR04CA0388.outlook.office365.com
 (2603:10b6:303:81::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:03:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CB.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:03:20 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:03:19 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 23/38] iommu/amd: Free the level-1 tables of a two-level GCR3 table
Date: Fri, 4 Dec 2026 09:56:21 +0000
Message-ID: <20261204095636.335222-24-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CB:EE_|CY8PR12MB7706:EE_
X-MS-Office365-Filtering-Correlation-Id: 57143d93-ba3a-4aa3-a01f-08df51edd386
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261021121427099003|261022113327099003|261022075727099003|261009223027099003|261026121527099003|261102123227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	CRmToggOWYEpve37+Fvde5oPqQyWIEZTRkOlt00BxTP/zl/VWqIaQwQf9AU6kiAEP9EfFfBe+8zxw3m90L8WkU78mjvFh1GgTHkbEASRsURUqXJKHhjl8TJ59uv/deRG5U8qNhkhzzwLdElC/3BZNByaXQN/BNSt3VAPd/UtuA6XBVO6L665QpPFDMRAXPqOAby8GX2gchsk94qYQjpHKySUeO7OezukxU6465Vjjc/7yBZ6UkfVacyOmfTLGWY3z88UHveLWznDHc9L1o/eYgsEGGrP8X/Cyd5Ccn/1ZrsjuKDqUiDSAVSfEKFtXvVbVL6Xy9P2AywMzifpaD5ERtVeVCOBD9bBNhf0Id/LHEEvyf/e2O8YizCkXn5myRk1CUd1IFyKK5AU4TUgsjAgHA+bwcsCt75W/5YuHEiE6gukCUtT9xhPyZvnbIn794YyHjt16yoOBWTtg9UHPaPr3kRpWrwsfGJQppFKZDUafKGPbB5Z5Mq4UC76QioaMuTfY380ARisFoAk3JLe8QywJO5xe6N/9m5YvyL9xki6Z9r+wDkHrYGRx7C2KHh4DIK+4ewnSaim1UrfHqe9CYQiXkvYVUu1/cYqXXawE0bpc+c5bzarn3zzAzPhrpPoT7g2HbnFFN75+UHlHgsPdnpkyIvizf4IxHTuoCMQl3wHzoSSoGHmIO5FbX/Dcx5vRaZaUZBothZD9AosRAIpSu/xZg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022113327099003)(261022075727099003)(261009223027099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5Hmy+iyScaoC5U6qRpnKgHAmWoW3r3fhEHSLMuRMBjBWI/MJxxe3razcG3Sr3jXqT2lO2NTjIQ96+xjiT8D0ulnpU7GpUqEHJkNONa7KguNPilJDalYR41tmHDeHSsPDbTrGZds8jzS0OfB9HjreY1mpxizBEcj721wyi7beQF2tUNVcSY0KFZkJ9MEgq5RviIQqMIGESu++RaEuDQ323Zl4UO22AGzZruLWjmMOQVcGHwW/Ipn9cS1DGYcB74QNyb0E1kSvqOripfiYAheHAzaWqZ+Eq9VXmmLPn33tqHqsmGDGUkArGCFViaSlx2+l8zVpVckLq9Yi96olsipy+d6+rW+tm2dQow8MRF+tFI+Tuz59278u42P4Tju28RXcBoVlVoC2NCyqrk38vXFEc+juzew1+7R3xnP05FgaDv1E6lsrQjQDC5Mrve/CJgjD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:03:20.7161
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57143d93-ba3a-4aa3-a01f-08df51edd386
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7706

free_gcr3_tbl_level2() frees the leaf tables under each level-1 table via
free_gcr3_tbl_level1(), but never frees the level-1 tables themselves. So
tearing down a two-level GCR3 table leaks every level-1 table.

This is not reachable today: PASIDs are limited to 16 bits (PASID_MASK),
so setup_gcr3_table() only ever needs a single level above the leaves.
Free the level-1 tables too, so the table can later be grown for 20-bit
PASIDs without leaking.

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index e67f7e2ed39e..ed4661accc97 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1951,6 +1951,7 @@ static void free_gcr3_tbl_level2(u64 *tbl)
 		ptr = iommu_phys_to_virt(tbl[i] & PAGE_MASK);
 
 		free_gcr3_tbl_level1(ptr);
+		iommu_free_pages(ptr);
 	}
 }
 
-- 
2.31.1

