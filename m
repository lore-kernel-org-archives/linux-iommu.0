Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378515;
	b=tOkpdRSuOIQ3TjCxGpyn9z4eAjO5g1WJWeSvugnnwXV2JyoRKH5jLYevQY0HzyUhGAnB
	 pw+LehIKnOs1qo0nh20avz0aw8FZjpo7gxHvSt/QZH8VLzbag7p1n630Me12V3ZP8NisG
	 DonRkJETsuyvHTKbZqROn/YagdT3Uo9VxOqc1up3wkn7svjKImkuuQ3oqRAt42SW8VPVE
	 nwFC/P8G4pMxlooHWeYvcEiqjEDU7w1O/w5lVETLDW4taJcsFRpQFxE4GQByL0zRtzb7I
	 uyUSkeyvdzyeAsTXkRKsAtlFb+noCYoQikeQt3l4JHZeXDio6+po5j2pnHrLKoh7exw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378515;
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
	bh=zN1t6C9K+E93v2zTp5x82Ef8xi/gy4e7WW0z5joqC8o=;
	b=JB3r/vWyUIOVbwEqbhxjmNDrgrZaBkyJFPLPtOFXzWdVsV3jg3ziS3QS97BPjjon7HI7
	 rDJLjz1D9hdP9VsF7xs+DQoefQsC1/nW+FV+psJnfT90mvCSFm5BHjOuKGHMeCGH//OkX
	 ddcblogV8aXq2VB5KvgNko4XOOuBd3JGJp/oWAQpkG4IeFaf2z6PG5pqPns6JWLI1jWnf
	 ZkI3kioDsY8O2G73Gdu2olAVSGLeDpT/Ru8Gi1W4eke4cAvSI9x4qDgr7PfzmWecJqgaF
	 F4APsvuNu5x0C5tahdPsMojPfG/8qNJjUJ7JXic42jlnDbvixhCGUEU0GFKt8mSycdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dwzSQH+p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.63
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012063.outbound.protection.outlook.com [52.101.48.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF3C606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF3C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dwzSQH+p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bobq9wly2OdjZ+NHzI5Hx+iEtmUezFyNpZek59tHmMWwe+h4ncnS7mSUQGZO/BW4SNH89NprTo6lNpByvm9QP4bcc+SbvcU6D/Gd1K3c21hu4r8oCrT+LgzuLzC222MXlYPNDSkkGbBL6jA9YBHP/eQGaFqdGbEKvknGMke+OCCHP+RvWj+5Zb4zH7bm/ehcb+eMooa5pM521E0iqPzmqZZxdkR2QhnUIAD7w1QrV217XADbKuv9fF0YgEXO4ntgoBE/9FwFWLgHGCiaPOHDvErcg80AdhfD5ZJICoyD3KNvg3NjpdPEga3DFWvtuzYAhdXBdbYIk4k+txMLUxRxGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zN1t6C9K+E93v2zTp5x82Ef8xi/gy4e7WW0z5joqC8o=;
 b=WN8ylr8AKYhwpFRlbeA97hKactpgIlDtedqI9MYzQKzlIICgK48MeheT8uLrDjveqO1ZI46GF4nvUk7YPzhXekSMA/1kIwA3WZ4/aczDtwUKKS1blfv3DI2B/W5HMCWQa/aAZDnEFEhqI1zdVFtjhU95akKvfgqFwiio5Y+wxDR/wYO+FYOgpedreI9oCnzs9mtT68CmmQy1JNq19L+lQ3TxH6smsa3+3WxwRR4elnxaIWxqvycuQmBU1+NZWpfQz3XPSvCoxMGv+NV2LN0CTj76isBeB4pJtBKr7ItPREgeoTYFi8DSICH3QFoSILOrpABzCk+YdN2Zt18QFt290g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zN1t6C9K+E93v2zTp5x82Ef8xi/gy4e7WW0z5joqC8o=;
 b=dwzSQH+pnldyP/ZvpvE52vIlwM6eWSuWpEdciIve6gN3XnCps60Idt0uuSqqF5uKHbBqcg8fhtfdRltgJncvIkE+SdL07ksOqD0RcLA16LcgR3txsgkQqpOab9RzFmqCQMrvpORESnr7/SIUUzWiNHyW1IV0Jt2q1KWEtStxaSw=
Received: from CH2PR14CA0045.namprd14.prod.outlook.com (2603:10b6:610:56::25)
 by CY8PR12MB7586.namprd12.prod.outlook.com (2603:10b6:930:99::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:01:50 +0000
Received: from CH2PEPF00016D4C.namprd02.prod.outlook.com
 (2603:10b6:610:56:cafe::84) by CH2PR14CA0045.outlook.office365.com
 (2603:10b6:610:56::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Fri, 4
 Dec 2026 10:01:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4C.mail.protection.outlook.com (10.167.244.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:01:50 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:01:26 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 18/38] iommu/amd: Log raw event log
Date: Fri, 4 Dec 2026 09:56:16 +0000
Message-ID: <20261204095636.335222-19-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4C:EE_|CY8PR12MB7586:EE_
X-MS-Office365-Filtering-Correlation-Id: a5a7c767-430a-40dc-709c-08df51ed9db9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261022113327099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	j9XZ7PWZSDcvZpAhmfJ5qepFyPUHY6aSXMcx7TqCryzbaSj5QhRJ9DYHOCXtFbkaQen30zJBZcVvuN6AoRWBns69YIrm/yD+Y0zjS4SYHTO4yaT87BR4b8pK1Q1mEbAq4f9K9EnBd30648S2466wTBYEW6dqOjgRFNkcIdpk6CiWmE/LiT6pD3UU1/3+Qdbo2mTUXMjAZEKIHX6xqEkFEwM7heK75K5R9YAqhtNt+XS9JbFaA2UejBxrIlrGJ9W/s8ce7MHZmFOFkAZDSDUJouKnb3LzaxL8tltceQkK6PMJcF4w/arih7n5j4QjjA3+g0aWl/gk8DRiu+6T8Zktq7ffgunJanldqwwz6y1A9PZcsOddZ7enMJaW65D+IRPE/J6OXoSqn4Odei0eC87PzSIC9vSOrpFwznt43sIqlJ2wcyv9Dgl6/sAEjRjp/54vEsgQl1+ZsQCxmlAuK2Gnk8aAbr11SsfcjKhRuTpyzArt41Ykl+xsWBuCPGaV5tP020RZwx+K0QZUOmX2mt/j9ZDi0M0oKiBGYnMnmV4nIiB5h4hOBECr+URbav/gNyprFHrUN1lFllIUfpca1OTaeUcw53TyKa68H8MOCxELnsZn1Axd/+dYmipRFbBjJvGz8HpCLnEdkORmvZWpLX91JZOh1Jf0UYo80uIZOJu3hsAew0zbsxpJ0Txpmybd3aO/rEAJKh8RfOVSVW2X/ib1ug==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022113327099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DQnwVykGLGoruJlHxGFMJP5ryRlY6g7zS5OK7ZezdQnMTKmuWCyPM2ZBFuVWVaa55WCzbkVdXDafsEKz1r5kA9e5MDwoafstE8GT7o5pxv3sWYThC641mtt0F50h/jcHg0DnpHFkl8tz7R8fy5UkAEAxW13qwz1SOhWMoFPZc/YCUYaOJo+nxL3/D7OgCm5lFD+8nwBU0VbKMxKkG5Xn3OLXtTbekEtvfei23tovOwmacSBgIDCn0PzdF4DIpNTEhNPKOvntzmZ1Au/H/H0qUTlZreLxxGNq4t+jrXq3hAMcpumBkJ1no/TqpMsswBqMfsk7pugVO78GcHVRyG8+2yDNmGnjXe86mopdr7K0RLuXVuEvQoqfxJAXv4/ikHzmYFh3990yRgNlbR5BS53tgyOJk9W6JfYxnTVAN0AS/6wGqDj9CFJjrFYDPqpgTjN1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:01:50.4641
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a5a7c767-430a-40dc-709c-08df51ed9db9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7586

Log the raw event entry unconditionally before processing/decoding the
event. This is useful for debugging especially when decoded log doesn't
decode all the fields like newly introduced fields.

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index b35001199d58..0cfaed36ce32 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -939,6 +939,9 @@ static void iommu_print_event(struct amd_iommu *iommu, void *__evt)
 		goto retry;
 	}
 
+	dev_err_ratelimited(dev, "Raw event: evt[0]=0x%08x, evt[1]=0x%08x, evt[2]=0x%08x, evt[3]=0x%08x\n",
+			    event[0], event[1], event[2], event[3]);
+
 	if (type == EVENT_TYPE_IO_FAULT) {
 		amd_iommu_report_page_fault(iommu, devid, pasid, address, flags);
 		goto out;
-- 
2.31.1

