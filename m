Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378790;
	b=MDuWwOAxpsGtxUSSlI3olc0RJmiQxirp97Ya92vhHn8ghccg7Ia0PFOYYiXnrRrUCt5Q
	 e/itNLaTak1+rXOhZBUVX+KB6TRUCJAKlLT9hLHBfAc2BBgrCt/xo05T1xN3VkoxNdFZG
	 zkhr8NNBEraZEiAz87O7tpXgLlF+wFZeMGvWQ2sDe4ik4xvJvBBdodYCQoPWPFKFV9Zuo
	 jGAW9tyM38R89mrLvJ/F1/DquzuOJY37ZJ69OXqMeyzeEHODtLLYA3K8cmpn69cyruiA8
	 9ltheKXZOmIFX8mKy3tp/ETqODCX62tDxJoyiGDxBz60mIuAP7At/MKqJ6MLBHCbXxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378790;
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
	bh=HqfM9lAkrGD49d9d4qQ3aGZPJHMJ2GaF3NtGiqk5UWM=;
	b=b0+IbcozovhPGzgk1fRndK5Eabfl81lNC9RPldb4dCmm4+l1NAZPo678DZxi2Eohx8w0
	 anXfCWaOGbqvGeHEcxiEDE7eh4zsVE6aFfAb871dMk5nlU8s3FHKBW4jpIjewf5CobWys
	 wtsX8K28fUwL5jHYrybiw+Pnz9j1WO6kwMBwnUz+YapoqOKOJI58mznX2vhikEdBHTeYk
	 abhwwziYiNZf23vSRA8PuTVs5JuFcoSiQpMnaWM4RZ5lHVpzpFRDTOF0b1YmSoZNjF2Av
	 QrNM+S6up0vC1AdNaZdKlOkeKrYy+wJ69NvPayiywCx7OVCx+tfjyhULLuRYZI9o2DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="gD/PzZK9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.30
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010030.outbound.protection.outlook.com [52.101.46.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF1A606A32C
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF1A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gD/PzZK9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sMdjBHxCKWyQz4ASuuJcTyDZaMuf0fGWvJJGezYnW/Z6ZLaswy+fC1cTT/i7ZkQCy0+Ua7jaAaq+VuJlvhsOm6Tk8M2ZOzNNgLSYRu4+6rP5RSFxym6Ib6/3MpETu2pAqiSGI8WK3Sz703Mzb9vuZHjryGZXeNtnPjRn+xUvkrjgmZuboTebYcbVG6JGcyIKAEc8Byhyk1gpnVS/dZs3ueECgQVT4jgA2qulNhgYj+/fUYaakYzxLtewx45q9TZ6ox1jnF8GPziPPIvwHjWK4hCi7KA5ErHX+cLrmtXGe1dCbcrRU5NbUqKcqMrqr4vrP+WpqoYlzO2TysnJlptqEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HqfM9lAkrGD49d9d4qQ3aGZPJHMJ2GaF3NtGiqk5UWM=;
 b=Skl9M84BE21R2vZgrS8ZBeNFdZoUbE0BH4uv9wRglhHR3j4uXWlxOn5t0VXIiRTZIEC68C1LEq3Y4U+t4xtsp1ObWNINvpYpf2KbCDeiInIWOj6lNE958yVgtebl7tAEL5nrqGvEoB7GSjlhkmQbiPovb9y7Vna4+y94eA1OyAi+ZWD/QHIQeigD1ZGOBv/rCSLy1icP4aOj0kWu/6xmtmoe85faODNARckgByEEkOYlT5jF9/DekGINt27+5k8r6rE4pDxZPqCXfW+0oIx13ypkH4YYbpgryVrJZmb5nLWyE+JtK6sccGRPSz96N48D9WRfG0draWNy8x0KXsioig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HqfM9lAkrGD49d9d4qQ3aGZPJHMJ2GaF3NtGiqk5UWM=;
 b=gD/PzZK9p1kIX9Hf0WM1Rs9w7MRw+0vJW9YKST5tfnm5ZVf/6Yw+bc96enrfaqoXmG+ZpKAeJW7hdVHnhkzZyVceHRPG5FPufLDtoZeD8w8Np+CYV2AheLMhG0QKLjwA81zDD0Ahdf4SdGf0Y4DJDt84cFWcGXY9/QiWG6YAmNc=
Received: from PH0PR07CA0029.namprd07.prod.outlook.com (2603:10b6:510:5::34)
 by BL1PR12MB5994.namprd12.prod.outlook.com (2603:10b6:208:39a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:06:24 +0000
Received: from SJ5PEPF000001CF.namprd05.prod.outlook.com
 (2603:10b6:510:5:cafe::a0) by PH0PR07CA0029.outlook.office365.com
 (2603:10b6:510:5::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:06:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CF.mail.protection.outlook.com (10.167.242.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:06:24 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:06:22 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 36/38] iommu/amd: Drain the PPR log before removing a device from the IOPF queue
Date: Fri, 4 Dec 2026 09:56:34 +0000
Message-ID: <20261204095636.335222-37-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CF:EE_|BL1PR12MB5994:EE_
X-MS-Office365-Filtering-Correlation-Id: b8c5a94c-bc96-4d64-4424-08df51ee40cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	z+PDzqCkRv3cUXw/AkIlc9dneoe/4PGFfji5OamTpVbWtco/LcI+vYzXetdY05P14vHlTJXB0DjquEwrk/FdCBJ8QbTViqSaBnc9m7Ao4euTSnRT14bz840sTw0m8Uu2qDsaphJDDUjmenfNF4MSrBfD77KpzUo9CzhARqg6xIBqTHQdQ8aWGLM40jaChbzXu2MGSMqdZRzKB5U3LSwPz9a/Tl9j/tfmaL6f4SDDldtffaYCzppmCcV2m5Kwy5hh3dUED1OIOYTzim1tm6a75gdcbqwJz/d1MgIR1JaD+SKgwqD3Dlwemsg54ZXuIWRbjeynGyQ7QOA49qpe4y4gAVKZekoOs5Jv6gM6Al9iKQdbVa+Xm75mxmFT3HdqNDTpaQG9GLBvOKRjBnOCzJ+nJZUfP3VnXNdLFevEC/FVgLD9omaXcR42BkH+0FqURwzgOvFW16N7Nt9f0Ji6OEey31ipXvD9De5bleJzwetb0ooXkakmAlpBRxO/LnEbGnBIOxDhLJVcyEIhhyX8jAYBXXsg9bfjsT/l/pLdWOVQKPycWSNOEhfcQNDmo8iXcRHpGzd2xumtIkTeZf9MufvDnwcyk7T8rNcQpvY07qM94DVM+qmJj075AsPNg7Y4DQDNXQTAK3b7+XEEMKWwsDLyhnxhtk9t5igwbyTqNnxwungeTqTMPXPbe+igJ/hyQN+w3lI+uahuBXaqVBsPPLYBHw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IK2kLKqSNhejZkzzvEXk7Ppi+7V/0SbGz2KMOrIZ9/zLHoYwDUEIDz0XnBC9+UCDNzvrairkCpNRDEDajVa+Afsihgx1SJ5jB4qcg9D8MldKEmQUmox5kweaDx3hCF9uKPp924o9C7E8fZY4Gokpyc91KhpDy6QB5q/f5c90WNj6dathFga0gT/q12jct0g7wVHvVs2EV26TjrKesRO07usfE9NtnkqqmDS6HXOfkJEmhbYKQnUgXeuEp0H3H4uMnwsIH6jWT5OB9xUWLH7juMXeDeCCoqmoDofdeti21kXRt5lIkShtDDvuMmH5KsmSSXRWYzc1nwAG++j6dghH9R5zNNI1KzJw7plCvQH6vEjHGeOz7mX4ChwvZYbpdoo/unL9Z8taV8UZY4r8FPZvyJmW7k2WB8c+oatC1m81MUAHP+vOhz0fCFVnTBVWueSM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:06:24.0028
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b8c5a94c-bc96-4d64-4424-08df51ee40cb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5994

detach_device() flushes the software fault queue and removes the
device from the IOPF queue before it clears the DTE. The DTE is what
enables PPR, so the IOMMU can still log a page request after
fault_param is gone. iommu_report_device_fault() warns when it finds
a handler and no fault parameter.

Clear and invalidate the DTE first. A device on the IOPF queue then
drains the PPR log and is removed from the queue. Disable the PCI
capabilities after that, for every device, so PRI stays enabled
until the logged requests have been answered.

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index d2f31a29a704..7203672f36cb 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -2408,25 +2408,25 @@ static void detach_device(struct device *dev)
 	if (WARN_ON(!dev_data->domain))
 		goto out;
 
-	/* Remove IOPF handler */
+	/* Clear DTE and flush the entry */
+	spin_lock_irqsave(&domain->lock, flags);
+	dev_update_dte(dev_data, false);
+	amd_iommu_domain_flush_all(domain);
+	list_del(&dev_data->list);
+	spin_unlock_irqrestore(&domain->lock, flags);
+
+	/*
+	 * Stop new page requests, then finish the ones already logged.
+	 * Disable the PCI capabilities only after that, for every device.
+	 */
 	if (dev_data->ppr) {
-		iopf_queue_flush_dev(dev);
+		amd_iommu_drain_ppr_log(dev_data);
 		amd_iommu_iopf_remove_device(iommu, dev_data);
 	}
 
 	if (dev_is_pci(dev))
 		pdev_disable_caps(to_pci_dev(dev));
 
-	spin_lock_irqsave(&domain->lock, flags);
-
-	/* Clear DTE and flush the entry */
-	dev_update_dte(dev_data, false);
-
-	/* Flush IOTLB and wait for the flushes to finish */
-	amd_iommu_domain_flush_all(domain);
-	list_del(&dev_data->list);
-	spin_unlock_irqrestore(&domain->lock, flags);
-
 	/*
 	 * GCR3[0] belongs to the paging domain w/ v2 page table.
 	 * A device without PASID has no other entries, so the
-- 
2.31.1

