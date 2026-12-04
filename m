Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378440;
	b=QwAj8lw6ahw29xQF2D1qzn0FuDsFU4tAW+tWPPH7bHR622B8nLI51Gbspb8rWC+CQ6Jy
	 GgkbR8wGFOKhlvi1SfGGM2L/QqsnUsC5EV0tPkQoDDIFrLEkFSlljuFmpPp3j7dqdK0o6
	 eFPyiKdGVW6kwdcQA/z75EnRGqIytWGcc0ur3BTSILV8BPyXSdec7iEJnYXR5P8OnGI6Q
	 puxyJEgUCGxcOybkQz6sSoIKWGZSJxu8cpAKzBxKN4QShDoGPU3jpzBpn+cLMSjMzuN88
	 WoumIBtvKpb7UZAn5pcUoK3lO5wNYUn6k76apoVJAA1+BhmNMT/X0ZxtzYz4CJm1SnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378440;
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
	bh=mcjgYLkclCOruWJ4+6McedHFRSJKL05woztClnUDRAw=;
	b=IWdfQs+jD0JalLIawEv51tCVz3UsxxSr0p+HmqpGTrK6FwAj8f8jvHcH/GVW2hyQLUG0
	 zOC5SlPu1lfMD8HAbYmexkLR5s2r94iTBg9pdLKL9DJVEz7zjyQaMxE9th8o4iUY0Q2hK
	 quU21m4TVOpiH3JmDZot/TLGrY6n/seljnMHQjnZ7oYTuxhBjpYjAe9LmFzHI2dcJFAAT
	 P6UwhSSKVCleOA0agd4O1zzqI1N9Kp8KEhTjZLMWRiFXvAAG+LFZ6Mg2nPCMsQvV7n3JB
	 p+QuCCR+twzDJvAuf6S2FhzFSa2mOuw+fTssn9oA5PELcYtwrlhsJyazKWUB4F9/iqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="2/tRWtDu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.16
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010016.outbound.protection.outlook.com [52.101.46.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D1E606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D1E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2/tRWtDu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SadfuJemzJY4QbLoycgNQhdpOrf6FXIui4V7DR2YG79lsDvKf3oY4Jl7IwBDpVDH9uOQG7clQeEBGkWsO/6Rxazx/VHNJ/STNXZx9g80b15zkNkcPWlEr3wNM5RO5VpmshDaWfKe64uLRmEgsawzAJRBcN278E/MdDroSpuozLamkOWcDNr7yJvdxr/rVo9c6xGV6497rnLcBZVYbEh2k6gF3bri0RKgQAbHtQI0kdED4AqoUAut5HC32TSB0QU3QArL+QT3dFi0pm+AWasTG5v7leF78aidWpqs4aYFKqRrNcuo1H/pIwpe8/09JNNw+cD4eo326cavS/Z0XCrTvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mcjgYLkclCOruWJ4+6McedHFRSJKL05woztClnUDRAw=;
 b=yaiG8IYXnfvSIlub28LPkTuERaHqQIR5bio+MUuniOM4RUTRRsLNh5ThZsfwnYQbW2WOZ+Crp9zdfbVfLTzOqD4uTVyqCSSzrHZpC6HE7I6mlRXFmOBmSo//InLqJVkkDtN9uXZ42dYJRuviWuFd+dY55P+e7pwUgeN0ldEW5TNzvswbIADaDkah0+zfzJfYVUQ772LgE2Wqw5Zwz2qOSuacFz0QGipn6cOukiAYFVMtOt0uFmm9NbzOEYgAcFLUQ6KfLyRYlgPQvZyjZzrtsfDt0r8zVIWE4+0VZCCB9L67PJjYSxeKerAWDr0CellMqxZBu3ROfboa01yW6sns7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mcjgYLkclCOruWJ4+6McedHFRSJKL05woztClnUDRAw=;
 b=2/tRWtDu2i7+JfNmZVv39raaVHhz7wUXtmTn/r5rBEM8yQEgn6EmbVRxEHxTKO4P3TF/d8BhrHN1WXT2JPARZW+P1Sr5uv0B0RgiY1cEbyr+3ALCgFerQJP03X8BZEzsNuWb0Gt8hFCfW2xUa/5KCdSSPgH0CXXj1seUtReqHsY=
Received: from CH2PR08CA0028.namprd08.prod.outlook.com (2603:10b6:610:5a::38)
 by IA1PR12MB6211.namprd12.prod.outlook.com (2603:10b6:208:3e5::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 10:00:33 +0000
Received: from CH2PEPF00016D4E.namprd02.prod.outlook.com
 (2603:10b6:610:5a:cafe::8d) by CH2PR08CA0028.outlook.office365.com
 (2603:10b6:610:5a::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Fri, 4
 Dec 2026 10:00:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4E.mail.protection.outlook.com (10.167.244.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:00:31 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:00:28 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 15/38] iommu/amd: Drop the iommu_dev_data allocation for alias devices
Date: Fri, 4 Dec 2026 09:56:13 +0000
Message-ID: <20261204095636.335222-16-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4E:EE_|IA1PR12MB6211:EE_
X-MS-Office365-Filtering-Correlation-Id: 71390b50-4319-4c06-649d-08df51ed6eb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|22082099003|18002099003|11063799006|261026140227099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	dpt5LblW0zB5XVf83dhfhQ3ScQWaCexpXgI5J4ujK2byMvD1eGl30WPzpEJ79AZPZR8SffSpzHm67gfpXfQapuHlNykWafheIGL5sviPElhJxiRhf15hzJvZ4QYANwoPEGEb1TGzB/Fd0ZT5oMAWCMxcv1C97ExkG9wnJYmMmk96G8OwHKBObaaKWjenZs3dDKNpxbrSxc1mA2oC9WvR8szEL/qxRO/Uw/D6dGruNj8quby6rKQZdo+4ATLcpvjJzjluJWrdgu3bFKHGuzxETBjdY8tHcSsW8RvqqmI+t6GGMV00vxAQCkZOYpi1RFimR9mO/ASw7Fmgl4B0TTsbQziVjX+SH9ZuftSpQRin6ziWixlQ78xF6r00eOE1zPoJ7tR0RRiatAa2EuS458C0rt42rqloMc3/9zRM3IBM5b3ZfFErgl9Do4pt9bvRdWXZT8+yp/gdfPoedbNrTrAV9bCO1aMSU33j/v3w/3Fn0CHTviBFDnF81dJ411RGgstwtT71tk8flivlIHpqpsegOQQo4phLhgSYp2JvR76lju8Wyq3vFoR6pt1id6JczmjDbqvhQG0h8kkZafJiMbf/1PPVFJez9WapRtg8ufrUd3oweW2FcAAWqZbtrOJhRkp0rSmJzZqjnh21nuBtY1Ft286IMmy6N3yoYnyRfSbQr8dFtfh9mrGPScHMQ8NAkpJjm9N4qudzqpHw6t6mYxJS1Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(22082099003)(18002099003)(11063799006)(261026140227099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jcM6XK4uE1JvhHv2p82lEHsGkUu9fa2O3DtxBBxxoDnhHNS2RI8X73GncUo50wA+MUj0h8HW1JBr0Kl+cTczrpHTDhnEXNrw5LxzpBqjZ8w44XL81C0aXveFlGENyhHHZ9D2TWNpmjGMaCTjHBv1eVo5/tNgCbiPWHbOcIYC1bSVVATyYI8ianAXHYvqslTbAMRfKS9LnqbHJ7Nn5ERCKHizTtyP/CaQM7Z3fZppPcTzknG8bys44DCZQ1DZNw92824w406ZZbKwWWJAx/YaICf4A+hHZPRtuVR8wOS4Z6rbEtutSWmR4kA5W3VLbkczTIQ3jf1/q6R/+B13v7khLjLaESKpEa1zQuBFjefFRAcx8KnQcME8ptNLbc8OQ/EnQ4hWCYC+oTc72Zfua0kcwu5SFs7g5eMj5K1YOyw1pFzhmA9xorKEtHqc1KUF2c4N
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:00:31.6005
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71390b50-4319-4c06-649d-08df51ed6eb4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6211

A DMA alias is simply another DeviceID for a device the driver already
tracks. The alias dev_data object is never attached to a domain and is
never freed, so it serves no purpose beyond carrying a deviceID.

Now that the DTE helpers address a slot directly by DeviceID,
get_dte256()/update_dte256() can read the source entry and write the
alias entry using their DeviceIDs alone. Drop the dev_data lookup and
the alias allocation.

No functional change intended.

Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 27 ++++-----------------------
 1 file changed, 4 insertions(+), 23 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 4c88c4aa2d24..3bf211107528 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -82,7 +82,6 @@ static void amd_iommu_change_top(struct pt_iommu *iommu_table,
 
 static void iommu_flush_dte_sync(struct amd_iommu *iommu, u16 devid);
 
-static struct iommu_dev_data *find_dev_data(struct amd_iommu *iommu, u16 devid);
 static bool amd_iommu_enforce_cache_coherency(struct iommu_domain *domain);
 static int amd_iommu_set_dirty_tracking(struct iommu_domain *domain,
 					bool enable);
@@ -412,10 +411,8 @@ static int clone_alias(struct pci_dev *pdev_origin, u16 alias, void *data)
 {
 	struct dev_table_entry new;
 	struct amd_iommu *iommu;
-	struct iommu_dev_data *dev_data, *alias_data;
 	struct pci_dev *pdev = data;
 	u16 devid = pci_dev_id(pdev);
-	int ret = 0;
 
 	if (devid == alias)
 		return 0;
@@ -424,27 +421,11 @@ static int clone_alias(struct pci_dev *pdev_origin, u16 alias, void *data)
 	if (!iommu)
 		return 0;
 
-	/* Copy the data from pdev */
-	dev_data = dev_iommu_priv_get(&pdev->dev);
-	if (!dev_data) {
-		pr_err("%s : Failed to get dev_data for 0x%x\n", __func__, devid);
-		ret = -EINVAL;
-		goto out;
-	}
-	get_dte256(iommu, dev_data->devid, &new);
-
-	/* Setup alias */
-	alias_data = find_dev_data(iommu, alias);
-	if (!alias_data) {
-		pr_err("%s : Failed to get alias dev_data for 0x%x\n", __func__, alias);
-		ret = -EINVAL;
-		goto out;
-	}
-	update_dte256(iommu, alias_data->devid, &new);
-
+	get_dte256(iommu, devid, &new);
+	update_dte256(iommu, alias, &new);
 	amd_iommu_set_rlookup_table(iommu, alias);
-out:
-	return ret;
+
+	return 0;
 }
 
 static void clone_aliases(struct amd_iommu *iommu, struct device *dev)
-- 
2.31.1

