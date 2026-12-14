Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235952;
	b=WJutzOwJ7Tn/u+9OnsV1yC7nmCQjAxVe30Y+ipnzkxA0qqotCT5zeIORKkDQY6StcsP/
	 3Z94jO6ORE5QsQ7GmasKezmvBslbixbipjQL5lDvqXcB/vY/dzuZZmcF0ooXwTJBhKnn9
	 SiUpCOuTvLTcm4Tm4/NQI5Z1rEPXBCLY5BQm0qzTw/EjMC9bqh7WAf1vBtQ92NWU0fOBU
	 UQN1XvOH3+hHuOw3NutNGsjCSwLqRSrY/s9yJJjF/30zqW9LoATs4QeiIIikJggOrUs6j
	 eX+CFU2QFhqeoqTwIjn5TFGuBCTcicKa/VXVqIdZvh4NFeYX3EDTZ334ozUJr8eIopw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235952;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=m/XDm52njTeBzUuRWa10rlwEN6aUg0UNqhWtpavYjrk=;
	b=jCa1yXIKH/cgyEpBPKPWaCYnwRou2jTzZYIlOUlGp3w9LoqvR+xEeZk7htRrLknUCoHZ
	 Mh8smifLcOjjaAeeezNRDZVnGow8PEFsLsNY7qigbV3SZ5o8GKlQEKyLRVw++qp3Rr+9Q
	 RbCwWhAhzNZdmmq/eWRNNad64vHdUVVd+qcg/8GhR+oiFAlWTJMjnUsN90of/5d88HbyY
	 D+Y+l31vgp8yWAGO+cCfgDsJ5VxVUv2z4K7qvkAvvExbMX3sx08Prfn6LUEYG2EkzmxGp
	 qHb3F0aH4KfyG7EDbGc58A5gZtvRMfTqzWqBuyb6XeqFAE0Babqn3vG0SGumerAeASQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E2tbUeXQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012067.outbound.protection.outlook.com [40.107.200.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A502606A31D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 08:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A502606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E2tbUeXQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qd2RdShz8d/+/2aWw+XxuZloUXQHx/cNqBJW0/Od24n0wLdw2+NbTq1xqy5hRTgsj8cHtuovo4RTWJ5bueyM17mPml88aIv9EAd52TWb9C/dBAK895rbMI1TLAQFTPG20I6II2xedpX38ChvKUnr7CPVq4GeGGDaGlgj4oQq9XvwvUrullp/TOWugSHCHYMZaSObXomZBQh2CqbJvN27oCdPfcipKHrVL07h0x0fYkfiAsxxTVyC8SAS7tHO838zJqG7UNZ8xmprEXJd8VX+I/izT9vPms1uH2ccQy9nkuNFCc2nHBz4lVEE2u7x/Q1rt+Uki/hFLRyqe7/e8WvvfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m/XDm52njTeBzUuRWa10rlwEN6aUg0UNqhWtpavYjrk=;
 b=eCZniCD6B3MmIdxve53udwN0JVtfb2Q/ZOb3bVX4dP+onrVJbyP7zYlcaCzW0NdKqtjyvBc0po/t9gACRJV6pyDtzZfDHbaGRmIlxPJXSthdjQt7U1T/4uA9ge31PZ+ewbM+ky5YqyshNH65IGvSHkHcs2gOi6juKgOojO6wNO91f6kNx6FH1OWljghru5P9j7Y2cbVxPp7c5bg54qeeK0EIvotJV5H7a8NEBYH6pzoFSM1uZvlLjIlY2/s93qhRhi7hH3TF+V/cMRhiEkX76OCHUCliMfjYexJMaAPWbvdy6XcwczDSU5hFoDhVdf0bEEDnBm9DoJ0WkI9ht8gQfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m/XDm52njTeBzUuRWa10rlwEN6aUg0UNqhWtpavYjrk=;
 b=E2tbUeXQg0APz0BUu6gOGwNWSxgk2U+dPqFq0U34rE79E+tg3o6V3HVBJ9oXm84Dzv593fXF0pfMw/pybVoni851rabDYxgalWmBOzGX07nRCO7LkLnenltZ9YEmkRg8QhDTZs/tJZ0uOb5fGctd+re27xz0jYYPE5fB+0Gnwwo=
Received: from SJ0PR13CA0192.namprd13.prod.outlook.com (2603:10b6:a03:2c3::17)
 by DM4PR12MB7504.namprd12.prod.outlook.com (2603:10b6:8:110::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 08:12:27 +0000
Received: from MWH0EPF000D894C.namprd05.prod.outlook.com
 (2603:10b6:a03:2c3:cafe::18) by SJ0PR13CA0192.outlook.office365.com
 (2603:10b6:a03:2c3::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.3 via Frontend Transport; Mon, 14
 Dec 2026 08:12:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000D894C.mail.protection.outlook.com (10.167.249.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 08:12:26 +0000
Received: from clikserv.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 02:12:26 -0600
From: Juan Martinez <juan.martinez@amd.com>
To: <joro@8bytes.org>
CC: <will@kernel.org>, <iommu@lists.linux.dev>, Juan Martinez
	<juan.martinez@amd.com>
Subject: [PATCH] iommu/amd: Reduce GALOG timeout from 20s to 100ms
Date: Mon, 14 Dec 2026 02:12:20 -0600
Message-ID: <20261214081220.1418468-1-juan.martinez@amd.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894C:EE_|DM4PR12MB7504:EE_
X-MS-Office365-Filtering-Correlation-Id: 755bddd8-3279-41e6-a25d-08df59b9fdaf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|82310400026|23010399003|56012099006|11063799006|6133799003|18002099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	87YglbRO3LfjguvKktX4Lygv08C3OLQo7PA3Lvh6WlYsvRaEeZ39gEJa1UR4WvgvrcFEhjGD0zV1mDJyU24BvuYGEr2tGF2WEtQV4Ai2rFgKEMEdG5s2o1jVdPF8V+EbBvsa8AI59u+v/P5HGzhAmOnYhFbJ6OYmVC81IQmXATYO3DeRYZNdJ1VoY/Py65h5maPcxUAcDp6tmoIup9jVHQCO9GIXXJQYvkyBOWXsBxTUEpTbEPzEtHNvZWAyMkBSZ9xDvhIq5c7XC2IisGToWiyQEof5cdBP0aH4xMFhaEvvQOmP9Myy9nZVq1A1VJHjBW5W9jQv32aIRJ90koRzX9vg40X0bqgkYcv8Pwzq6SIP3sIjkJrG+nYwp8E0bqU8AOAK85eK+jbYlLThc6aS2wlFO5N2Eyr61SPRUN7CV/r7HbAGG2PpJOjRWE/UggvvnNpQEjju3Cc8M0fMmsWx4RtG4llVOIbILr8+xI+EWbwbsvQuY01PaYZ2oc1APbFi3VAuJWMUU/E7bJ5PGQlqEh05SQCZXV+KyxsDPEbFzD2SVkcFqTpJ7hDUVz+bLSjGd06MrsC2D2cra9e0qVY4i5Z43YR6/RMT8D1PZ1PJKo9BzBzWyTJKxga/DNvnCsKV13sZ/AG1kOQgRPQObJUCy+Kxe2Xe+Is1T9Qy+XsMqyW67cAKWDyckJP3Y3dWBmhKj6teMNq764XUf4frgjaEgg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(82310400026)(23010399003)(56012099006)(11063799006)(6133799003)(18002099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xbGpwd8M2TDbl/Ge+CIa8vxdfaaj/ATumew+bNEfqqiPpG5lqZGyX0tSQn2A3ZFuydrXL+Y6yMqpZvz88i0RBjFVcdWATdPbW0n7Kz200MZGpiAjM33cjnlvCOkBs0CEokUwS65liZ+vGsALYk/pIT5xchUY7EKrwQqGQqpfIW5sjEplwo57h/eYirbWw/scx99Ri4JY+ex0iTDw9YuFjtrjw0dasd95iXEEdxAySiWqLEDRThukJYpyKYjzMknJf7xdizqTrya+Y6lBzwCKs9DRPr8hnkkC1VNsQmNJznbzHCsai/0H1xKJg0877WELhJhGyIi7EjIm47P7H2SzdH1DrBStt7E8wzlk4+IR1EIZXVSfV+hLtV7R3hnewAgnQifMSQ6lfNn1vXL7Nqv1PEJywaFHRTL5rRmqfqrj3kHybTbkqznLZ5qSKOZ6u7w4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:12:26.9092
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 755bddd8-3279-41e6-a25d-08df59b9fdaf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D894C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7504

The GALOG (Guest Address Log) timeout in iommu_ga_log_enable() and
enable_iommus_vapic() currently uses MMIO_STATUS_TIMEOUT, which results
in a 20-second wait (2,000,000 iterations × 10μs delay). This excessive
timeout was introduced in commit 42bb5aa043382f when the author
attempted to create a ~2ms timeout but failed to account for an existing
udelay(10) call. The actual timeout became 20 seconds.

This 20-second stall during S4 resume can cause cascading failures:
the IOMMU fails to re-enable GALOG, stalls for 20s, then bails out with
a WARN. Downstream components (GPU/display) may timeout during this
window, resulting in blank displays or system hangs on resume from S4.

Hardware specification indicates GALOG should respond within microseconds
to 14ms. Reduce the timeout to 100ms (7× safety margin over the 14ms
specification) to:
1. Fail fast when hardware misbehaves rather than stalling 20s
2. Prevent cascading failures in GPU/display drivers
3. Still provide ample time for correctly functioning hardware

This fixes intermittent S4 resume failures with blank displays on
Splinter-Phoenix platforms with IOMMU Dynamic Power Gating enabled.

Fixes: 42bb5aa043382f ("iommu/amd: Add support for GA log")
Signed-off-by: Juan Martinez <juan.martinez@amd.com>
---
 drivers/iommu/amd/init.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index c5cd92edada06..bdc54bd488b40 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -898,6 +898,7 @@ static int iommu_ga_log_enable(struct amd_iommu *iommu)
 {
 	u32 status, i;
 	u64 entry;
+	const u32 GALOG_TIMEOUT = 10000;
 
 	if (!iommu->ga_log)
 		return -EINVAL;
@@ -916,14 +917,14 @@ static int iommu_ga_log_enable(struct amd_iommu *iommu)
 	iommu_feature_enable(iommu, CONTROL_GAINT_EN);
 	iommu_feature_enable(iommu, CONTROL_GALOG_EN);
 
-	for (i = 0; i < MMIO_STATUS_TIMEOUT; ++i) {
+	for (i = 0; i < GALOG_TIMEOUT; ++i) {
 		status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
 		if (status & (MMIO_STATUS_GALOG_RUN_MASK))
 			break;
 		udelay(10);
 	}
 
-	if (WARN_ON(i >= MMIO_STATUS_TIMEOUT))
+	if (WARN_ON(i >= GALOG_TIMEOUT))
 		return -EINVAL;
 
 	return 0;
@@ -2831,6 +2832,7 @@ static void enable_iommus_vapic(void)
 #ifdef CONFIG_IRQ_REMAP
 	u32 status, i;
 	struct amd_iommu *iommu;
+	const u32 GALOG_TIMEOUT = 10000;
 
 	for_each_iommu(iommu) {
 		/*
@@ -2848,14 +2850,14 @@ static void enable_iommus_vapic(void)
 		 * Need to set and poll check the GALOGRun bit to zero before
 		 * we can set/ modify GA Log registers safely.
 		 */
-		for (i = 0; i < MMIO_STATUS_TIMEOUT; ++i) {
+		for (i = 0; i < GALOG_TIMEOUT; ++i) {
 			status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
 			if (!(status & MMIO_STATUS_GALOG_RUN_MASK))
 				break;
 			udelay(10);
 		}
 
-		if (WARN_ON(i >= MMIO_STATUS_TIMEOUT))
+		if (WARN_ON(i >= GALOG_TIMEOUT))
 			return;
 	}
 
-- 
2.34.1

