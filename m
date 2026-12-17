Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797501331;
	b=rsyVOw18FpwRWl14k8YrkmHyIfGQmukg22m2M0oXNXCX+kLYXW7WUswa+/MpINYN5NmO
	 HLw67qmlGCCtxlBNkJ+3fQl9LbBnd08vd3zJri/jRwji0NSVf1Frx51drT05wrQ8B5msp
	 mR9wpkzINbzJEX8SVo4bFJYkhsKVcUgXrWYN8qVkUurUdhivJkJFlssKCON4I2/4yZWXp
	 QpRZRihRyD76N5yW26Z5cdjOiSPXC0e+ABQ+BazNR5/vS9h1xD/2p5cp3Y6TNd62JGkJH
	 gLzbAHmXKl6sacu5QIJNW5UDiQs1ryiPVob7YhF/k+O+QbARaFE8NLm28YH1Y4M4OSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501331;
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
	bh=WxyLyljytNqOtQrH2XXl0C5UbWNBvtIG30NFeqMsXKo=;
	b=OZxhDzioptrP6RDpEAGAFyUB9VXF5HAk6mRvO/1YRgUHyIpkDxSxeSxrsXbaf8DZgvVE
	 HMPAB3EjjD3cU8IMvNkRBPIMe9BqSB9qj5eahZTNocHEKhrE9a3LCPWmRaZrXK27RBfb1
	 9l5hTzzKTpk2oAUqGu064MH65CV2d+pWFRkp1ecnKPaYBm8sN6D9NZ1mYFx72nGXQaJOi
	 N39WJYgwq/+FMRRqtwXQrC3VNUn9rC1dWS8wcipEzbVsulfKbBifuL0d8huoAhwv+T03O
	 nrCCbdR+hBWKd41DgYl3K6Cm8PiEmPUFRrp5MbQ9AdjH8dNfaU9B8eRq1OnckTUB11Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mW3gAxEM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.56
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010056.outbound.protection.outlook.com [52.101.85.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EEA606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 09:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mW3gAxEM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k8483vvavQbObBqzacRmaehHjdaXeN6T5S/f7fxMxY7JtoXGprJA9/UuI+e9WcHs8rmiF4VHt7WiMEY/OcGRoynN9v4WProCO1M4xjvyNjDcP//eP60YFVRpexyb+Ub0r1XHbJJeKwAx7zZxWDCNsZzTj/cqR+G6GfBdkSb6rOPPkotlgtqNh0Sk+8B8w4o7/5KbynMQI/PwdYExaLDHsEYJZOqQxGSgvlVPpPiwi6QeLEwMlzitjFrcW8yrcnFdvNEps7ohaGbJrAFn5pDgfWuqIkmofjM+WPl2VVYcm8a6lwJ3jKjifeqsaSI4jzgUVCr1u4aC+EPdCzZY4p9amg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WxyLyljytNqOtQrH2XXl0C5UbWNBvtIG30NFeqMsXKo=;
 b=RJ+WlXYX693exFsrC2xm/up6LhTRUkXxrJRkDZkZMLw6usif1Htl1StcLhmPN2iO/yaoVlU5zVCBU9pkWqXXxmKAMh0EUBszw6vR8C/l1666ldePupw61VBgV0n8qIIFNJuK3d9lejU0DR0aSehZrOXBG3IoMSawAyG2yDAH6JhV8pWcdXOq8Kbe9AlhpPq9tN67Kruy9CbE1WJKimrRTV7BmHizH11WhqNwtyJKxgCWNxOflZm19DVz76cHLeSiqJXLZuqKPg4UAm+LoWMqNJfzjUJOfhdAEKNFhMC1p6JAexBcZezQWJyuutLLpZ2JFQ7PWwpI5jTbTxA2aKClcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WxyLyljytNqOtQrH2XXl0C5UbWNBvtIG30NFeqMsXKo=;
 b=mW3gAxEMPK1+7oZULeabG2CAsyAlduQy2jPB2steoIFh2jOSNhWBRb0gT9pZstDZ5/89Z8B0soY50r6Ah7if3fGfStz1C53WgaPZkNxpAJzJErXmafBEKUcAdPmNT5OKIgHr6Bu97psp+sWAt378LqILDg1/g6uYJ6oDR/3o5Pc=
Received: from CH2PR11CA0017.namprd11.prod.outlook.com (2603:10b6:610:54::27)
 by DM4PR12MB6566.namprd12.prod.outlook.com (2603:10b6:8:8d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 09:55:23 +0000
Received: from LV8PEPF00000059.namprd02.prod.outlook.com
 (2603:10b6:610:54:cafe::4a) by CH2PR11CA0017.outlook.office365.com
 (2603:10b6:610:54::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 09:55:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF00000059.mail.protection.outlook.com (10.167.245.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 09:55:23 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 03:55:20 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <iommu@lists.linux.dev>, <joro@8bytes.org>
CC: <will@kernel.org>, <robin.murphy@arm.com>,
	<suravee.suthikulpanit@amd.com>, Vasant Hegde <vasant.hegde@amd.com>, "kernel
 test robot" <lkp@intel.com>
Subject: [PATCH] iommu/amd: Fix __rcu annotation on GA log notifier pointer
Date: Thu, 17 Dec 2026 09:54:55 +0000
Message-ID: <20261217095455.140439-1-vasant.hegde@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000059:EE_|DM4PR12MB6566:EE_
X-MS-Office365-Filtering-Correlation-Id: 01691242-1509-4d15-a26b-08df5c23de5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	oQIX/s6oVgC8SZVmSmq135m/ZBWApm3Cr1OieLNJrQ7k1ysacrBlH4MdQhXMoEaFh9T/Q1vsVaX9k1HnlpCax/bAhYgBODWx+uvXFkH+2hLYitqfTu5pvBdIzJGkw3nK6ggmiN5UW+Y0D1DG/XN3s82RrRGioP3E9W5qQCqjBOwBah2GQqNP8upN9S9F8NtCisveeqjKYjbQpKwBUnl+4pqh0AJNB/OWTHN4HPnAX5mCDSnyEQuBK1Out4vPFhTQiqvdRr2OQU9D4WmVOu0jNKJ5dVrsuNn2lBR7g+6UiPcCjByAXtImDE/uFHuREslxn4T32ING+NUxv9JdwQXSO1mEtNIWJujEwb5drqav71zt92GqwrXynsoi9mQIFLbUPc6WZvEeD4W4HkiVDNYRtEWGEFiSLtj5UY5XjHGA5c1iSjUdQtqZsteAzvUWInsQyVmgdxKhKdw1gJOrabmfHfV1pAxUsa+dcqVED1XGonm17IdL9OYqWXRLfsoarf0ZZLZVzKfw6eEfrCI6hqTPvGtHPjgYLvw16ugAss0N3K0/3zKHHLxplCQXdCiFv8W/o44trLr4orDXskRR1w5QYrFX0FEWKaNGs7yAGn15ezomrpMbJB4OKKV3W+ajf+Hm6+ptZPjD1JkT128Ys3L0xg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ch5X2HRnEwSZqUUBDbUr62TYwTKIB53xCgVGp2msG5qbjKo7oAcr9kyKqVR4eCDWEslbk7X0JWdXwU7gBIuRr5g0GxUBS8A8WzI8bn895UH1l6Gbange5zYGM8Z2sToLYax6Rk9ra/OLLXVJ37CJK+S41hmAZe9qqkvLlR8aiX8bbwC9oRamRiSdeHDIBcwO/UUPMj0O440DCJ/62qYecMDyMXBFLOcbWpK1VMUMZhDS40L2Vr+KtrS1FTNJ+1TL5A0vfSK0xTz0mIzugGz9NoklJr5LTphpk1shxAFk/2KzBTsDh3o8u6ntc1ZvLcB1KymVxaqaklRs3EBRyQiO8eUBgLt7NwdWqRIfKCZjyUdI6K3y0/h8WsWnzikQPjkiXIGYMoXnXn8ezZ5bYx/sgNY1zEsZXSxA++jubdn71A1jvfbQ9pwHwGpEi/ABpABW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:55:23.3600
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01691242-1509-4d15-a26b-08df5c23de5a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000059.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6566

Commit 7b97eb55d71c ("iommu/amd: RCU-protect iommu_ga_log_notifier")
declares the notifier as 'static int (__rcu *iommu_ga_log_notifier)(u32)'.
sparse treats that __rcu as applying to the function type, not the pointer,
so rcu_dereference() returns a type with different modifiers. Assigning it to
the plain 'int (*notifier)(u32)' local triggers:

sparse: incorrect type in assignment (different modifiers)

Name the function type with a typedef and put __rcu after it, the same
placement the kernel uses for RCU pointers (e.g. 'struct foo __rcu *p').

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261217063026.k4XRpJWO-lkp@intel.com/
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b..db34ab6af13d 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1012,7 +1012,8 @@ static void iommu_poll_events(struct amd_iommu *iommu)
 }
 
 #ifdef CONFIG_IRQ_REMAP
-static int (__rcu *iommu_ga_log_notifier)(u32 ga_tag);
+typedef int (iommu_ga_log_notifier_t)(u32 ga_tag);
+static iommu_ga_log_notifier_t __rcu *iommu_ga_log_notifier;
 
 int amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
 {
@@ -1053,7 +1054,7 @@ static void iommu_poll_ga_log(struct amd_iommu *iommu)
 		/* Handle GA entry */
 		switch (GA_REQ_TYPE(log_entry)) {
 		case GA_GUEST_NR: {
-			int (*notifier)(u32 ga_tag);
+			iommu_ga_log_notifier_t *notifier;
 
 			rcu_read_lock();
 			notifier = rcu_dereference(iommu_ga_log_notifier);
-- 
2.31.1

