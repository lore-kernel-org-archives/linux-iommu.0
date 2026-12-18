Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599432;
	b=DLXUnr5Uf2rBRb4dz0hn8ZVX5K9mFO+4iVBUaKZruYiB44v4ISlMkn1LaHpALxmS3/6X
	 hE53rT3QIY7GvRYoSXJYkpX2w44LtH+EX0zoIe/cHOBVNv4YDNBFqtZ7mGo2nHJOEnrqu
	 Z9Yuwii369kwC7jEOi3h4eAen/lI9sVkzN6bvQGPlbsQ8tZUF2oXeEV87ZPLnqelWy6WL
	 dkC04yXwuxOlCCknnJEIVcvtPwdlaRqpi99XxQNY7YErsxFTIhdhe9cHUEtssOIEUfYPM
	 3T7tYrtTYFwnxBTv/Tps/PpV+DAiRLQnZFUKr9tbrfDz26+Ck/A8db/r40hbQGtiFfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599432;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=QzTqstM+ZG1M5aJf0o2MCZUuy5vD2jxDH2vZ55+zts0=;
	b=pdCtcY0dBszQrWa4rG20Mx6nQsGr8mH9CpjQquwP62wmtSQj1KiBex41SxCysBgXyJl1
	 3ux8EIdiBjrj8oNrOyHx6zQbZA5wv+u62N+oCrqefDakdthkxRW9f6kqltqBp8FrPczFf
	 4NvyojXNhe074fxuH+rdSJkQuYHklkzmZR5gWa27R1s/FZ7wzdUNp9253bAp8XIcQvrpm
	 kqvh75yqVoa794UCGQt26+tPHlx+Kg+SAxAyPNeAAeACFPfbSLhsAHf3rRrEI/jsklAn/
	 Q+5P9S3avQOBdNdAxSESupuA3c/MiB4AevdwtfZXGFY+3ELdtCgEEUsJ6iZJfFwkaNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gym7ODRu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.14
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011014.outbound.protection.outlook.com [40.93.194.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34726606A697
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 13:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34726606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gym7ODRu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Anjf2QIi2qKVxCr1iAe0uu5q1+bqqGNv0jCBNIEf3m0clnvAemupSqsQ7+YtqxHqajBrXG9kDCUo4XD1i81iIE46WW/a0uuq8zHgy1leDrmqHLhN5Vou8uhZfe2549qfspLMGzrLV1QxoGiDJAwMDP1sz8VJPnjPw2Q+cSAazStSkHuDKRKDPRU9eYvSpEN/9KvmOGiBKFsgROoI+zSG7I8jrvYUxWbqPbi17uTn3lT2fexBn2Zqyb9kvlopRyGP9RmgWTNkTiunXsInlMZeptG6Y6hQIAboDSHf0GTWA01Njj4M3mLhSg9xfPcGxLhIx+1wLTdzvL7qopzGJ7LeZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QzTqstM+ZG1M5aJf0o2MCZUuy5vD2jxDH2vZ55+zts0=;
 b=PX84P+xcIhpnqhGYHGMM1hcY2b6h06W6TfbAuWRw9hi7lMWtvqlIcnDPJ9+Kcf9QnQrRF76oGIpCUfuyAF1M1smlIFHLZWj4xRuMDJNJI3FJ4onvYy6gK1aZCA3VpussUFaUTA+garHQiUfccJNurDaKBtOiAwROB7OBBtsRpqFwAM3LZbIKdw0i86/nPMpN1zv0v4EIdgrvNfq6hVGTFZr5Oz/Xqhud5c6MQOsp42kmPk34TrE5ehV7AgOoNY4RhSQ9q55+aic0eX4joB6j0Rbj6iag1ZltW0iASLVfrQgCFV5rgEEtUC+xOtBqNoYlRQ1n82dAs8DwKPAw2cjnqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QzTqstM+ZG1M5aJf0o2MCZUuy5vD2jxDH2vZ55+zts0=;
 b=Gym7ODRuIoso3fNR+rxQ1djZKg+SifwbQsfQSxBjtOs7V6GUwtG6dHEVvB4BljaOPvTucOQhhDnJGz/aSSzeUVww99KF27MQx2+8FbyQfNR0wap6RjrrFElP5/WpnvkO3cZhQuyTAQeMHd8dlLw3JHKTuy4tkrsWaO7eQxYpHHU=
Received: from PH0PR07CA0118.namprd07.prod.outlook.com (2603:10b6:510:4::33)
 by CY3PR12MB9701.namprd12.prod.outlook.com (2603:10b6:930:103::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 13:10:22 +0000
Received: from PH1PEPF00062F25.namprd02.prod.outlook.com
 (2603:10b6:510:4:cafe::41) by PH0PR07CA0118.outlook.office365.com
 (2603:10b6:510:4::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 13:10:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH1PEPF00062F25.mail.protection.outlook.com (10.167.243.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 13:10:21 +0000
Received: from BLRANKISONI.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 07:10:18 -0600
From: Ankit Soni <Ankit.Soni@amd.com>
To: <iommu@lists.linux.dev>
CC: "Joerg Roedel (AMD)" <joro@8bytes.org>, Vasant Hegde
	<vasant.hegde@amd.com>, Suravee Suthikulpanit
	<suravee.suthikulpanit@amd.com>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Joerg Roedel <jroedel@suse.de>, Jason Gunthorpe
	<jgg@ziepe.ca>, Jerry Snitselaar <jsnitsel@redhat.com>, Ankit Soni
	<Ankit.Soni@amd.com>
Subject: [PATCH] iommu/amd: Fill the per-IOMMU EFR from MMIO when it is not set
Date: Fri, 18 Dec 2026 13:09:35 +0000
Message-ID: <4c563fded1e069f83c4140d81a8ca561a538bf03.1797598619.git.Ankit.Soni@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F25:EE_|CY3PR12MB9701:EE_
X-MS-Office365-Filtering-Correlation-Id: af7d8751-36ee-45e2-64e1-08df5d0845a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|18002099003|10067099003|261026121527099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	1GQUMoojv6XQ5TeRiFR5JZnvfye/HtIZ3Wjt0xiS/TjW6HFCTbbVoOu1O7H1Dcneoh4Vw3R/OPjVTFS8A2Lyh3JPtGL1yee+LPcCZMJWV68qET9LF4jbLAXOKffNw7dnojeUPiqtS8XhORsTgav4r2fUdTfPn1lajRsP28is4olWVaw+rFl1PEhY+lB5aEYMeuDudErxsMRX8OY1YZs5rs52NUZ8HncyaaJHu0wdKsGw2v1Wkl1bF0lH+44bexz8fKe0aKFkPOrhwIdHIokeEvLcGuab8Bk1ywfI9RIZvtCFDDsmwZA+0qtY5TbBWkdvGsSMShsivnsEg6cMGfVRKRJi8U+69ZUTY9C9mXpIOm3tiXG/cFj4xMc7MwBAm2DVxMcKQASW3b2J+xRbKYPYtTg8Ey4pWZP8RFBEhZUyUklCjsp1aY+ZxUikltdotWdmQG0iRJPnUSMu65esoNNtLYaLbOkR27l94SCjBfwag2bv2B4pZSmDzEZQlREc/Szb7c6asywPi6NGqy89Wezp5uK+PoXdDDNEuzjOBBX0wUXH6DUfUgV87Y+TJAD4DezCXcrAQPmu6ZBW3y5084+ElmAsoGQsZsRdSQq1P/lfgMvqGP78Ix8xZAsS1D7hYTtRQiNso7BUJ8JkCWAO/NRXzsXcrmb51feE2+SGgAfE0JF+/7NTyLBQLvJ+Nh/EtxKiGK8aIbFU1jobqZR0NmZ3QA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/OkIg0ygE+oY0hWzQQakhNExjW7cjpGkV/Wgvih6TcFInWuHi+9PpZQEsI23QIwF5oE+ags8Oix6abxuOgoOtZ68sqG9QintJLNMSR7Lz2qI+VNPSXEUKZr6c5+olY+oPjS5iQnwzyOE+jqO/FIwKy5CkJFwx6K6KUsmf5J0wKV6S9HJDUyyWULyRNcHVHs3k4JvCRk5eaTr5dHU6CsW5CvTOwgoLZ7XyvjN0Ddj1/9/FpHGsCuknf3pP9d4m72K5At9Mdiya/DMZHskeZqRp7RIFm8YbpLJbjnBIpupg10ecUE06BsvIeFuTbXAdcNLH+++6sVn1pkKUxaiiTfj9Dee+MVrn9cp5iBVxf55s/B5mzNZ7hGaXsfXtbmV9HWHjNGRtxpO78BIaVRnq2w+UtPgREq4Est4qN780M+4s3Ho7ThNv0/7TC2VRNWpihaM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:10:21.8840
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af7d8751-36ee-45e2-64e1-08df5d0845a5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F25.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9701

iommu->features and iommu->features2 are filled only by
early_iommu_features_init(). That runs for IVHD types 0x11 and 0x40,
only when IVinfo EFRSup is set, and not when the IVHD clears GASup. On
IVHD type 0x10, or with IVinfo EFRSup or IVHD GASup clear, they stay
zero for the life of the system.
late_iommu_features_init() reads the MMIO copy of EFR later, but
stores it only in the globals.

Two paths read the per-IOMMU copy and so see zero there:

  - amd_iommu_hd_support() reports no HDSup, so dirty tracking is
    never offered, even on hardware that has it.
  - The integrated-GPU PerfOpt quirk in amd_iommu_def_domain_type()
    never sees FEATURE_PERF_OPT, so PerfOpt is never turned on.

Store this IOMMU's own MMIO value when no IVHD copy was stored. When
the IVHD clears GASup, it does carry an EFR, but init_iommu_one()
never stores it. Take the MMIO value there too, the same as the global
EFR already does.

Take the value from this IOMMU's register, not from the global. In
these cases the global is the first EFR-capable IOMMU's value, and
copying it would claim HDSup on an IOMMU that lacks it, with dirty
bits that are never set.

Fixes: 7b7563a93437 ("iommu/amd: Consolidate feature detection and reporting logic")
Co-developed-by: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Signed-off-by: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Signed-off-by: Ankit Soni <Ankit.Soni@amd.com>
---
 drivers/iommu/amd/init.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index c59566ff6037..087a0f3ddaa5 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -2250,6 +2250,12 @@ static void __init late_iommu_features_init(struct amd_iommu *iommu)
 	features = readq(iommu->mmio_base + MMIO_EXT_FEATURES);
 	features2 = readq(iommu->mmio_base + MMIO_EXT_FEATURES2);
 
+	/* Cache the MMIO values if IVHD parsing did not save them */
+	if (!iommu->features) {
+		iommu->features = features;
+		iommu->features2 = features2;
+	}
+
 	if (!amd_iommu_efr) {
 		amd_iommu_efr = features;
 		amd_iommu_efr2 = features2;
-- 
2.43.0

