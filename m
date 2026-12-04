Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378276;
	b=co5hgg8wWP1creGX3nLsgPEGd0Kmb6jXhdX6ZU5gKb2aX4+6qOrbtPcVHtz3xG3DAtCY
	 WBKOl/La4wYNf8ejOHr37J4d90/AmRnLnhwH5x1lGrzz6KBRU4HepSXYvUQi0sdY1Lb58
	 U8jYqpnMf46lTTY30IZkm9zXLJkviuzGawagv2JkrkmvYdpitYpE9x7qBshSh7ZMOiyI2
	 d9Vbsn5nlS98cKmUYG/9y43j1u3Ooub3lC14ogjXOPkuFCZKYRsE5kg1F4OY+LHc7I8/T
	 dUlvgxz7Vt3Rrb1A1NmQJbF/yPE9nJ7xhk9X+uiQSdAZ0Ga0N72IU/OO5jK5X93VomQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378276;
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
	bh=2/uWOzkdQO4ADffgi+nBD6HgFbRTJkEserzqrPS2ocA=;
	b=1bYfX+S2l35i2AOaZ9PvN5imZkmgVZrehTWa4untgmFlWl0kgZsGLSWhrseD8y9ZcaNe
	 kaEpqlRUGGl1r2BwD5FiLQGtu4/MpT2KSNwXKKLQqNFaNQ2PUI4T4/m2o5ut/yv9NtYKf
	 uhoqLpZrg60H4zDXSyturAg9WkWsz9hn7iTYf9S5OvJNa22VSHVPCWTYVaH4AGEKWHweF
	 65sJQoVGb5VWNy7YCBJgAL9J/Jy/HjcgLxgQgmD7qVf0MR3yzaedeFJnMoD2sXcWw+NbJ
	 J15rDIhi8gQxo0nTfiOwiJxU57DFjyJXMGrk4/dTENCmoA1pklk45wpLRUm86BXar4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EtUBrCMj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.20
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013020.outbound.protection.outlook.com [40.93.201.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C05F606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C05F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EtUBrCMj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e4H+pr/zUkErHeho2A2796x6fF+ALqGF9sOZ5bkZOHSxoQh+UhDwi/9gfpaqp/Pt7RdDECxIruIY+WROvS65q0qc3cxq1bjTTMjNdSB0lyk2d3ApV/ewQvVzgTRvZVJLNQ/e7lJOK38sSjkPL5q62CaK66SPmhS7NaJRZ564sR95+cOkQ9X6aCzBln9gi7z1DtwrJYSzFdDF1o9Bd+9MvUZTFtYjYPylRXsGCwtT8KGTlu0KUJgBMIFE0mPgyoN/NxPjej+kDz4kGASyPx26I0X5+N/oBisOxeI+3Awlee9rKAir0N/zY2mmGk0AMkn4XFWtg/LBciOaYFsx6StFDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/uWOzkdQO4ADffgi+nBD6HgFbRTJkEserzqrPS2ocA=;
 b=Xb6ivvGYNGuE2fQH3K/N/HLP4TL+C4youPR2ORL/961RcDX7xWavfg2aEg+cTkQllBbhVpKkKuFMVbTSVeniNZfT8ik1Ey7eZusUA9EJoCQ5KjLAXEUs8DQ4QN+MfgnANe+UEet8KosoaoMVLvo+PqJqKY4ZWibiq6rMJXkKrGee0NpJOO+iiiyH+0OvR0vs/1+mnBaPNDtPlI3RDASodDPoJikYg/+dfRHXiDJkhyQ5JsJdFuOKui6PpwguV8EUJ5tKe2iOyHclH5iAl232+4aKIFSZoiqIFbAb8U3PfAAMl/XUloUniB0myxJAXZU19FdrzdFZ7QN7KgJgEOAYbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/uWOzkdQO4ADffgi+nBD6HgFbRTJkEserzqrPS2ocA=;
 b=EtUBrCMjCMOk8//bVJYkTiMGe4ccDq8mJL+6hJ4IujnQgPhKrZhPHDMJUhysi8cgSn0G+Qm68W+CuuTnM+gkUlJGtBP6dVUyVTxPMkcZ3GxcFjMu0f5cJ3H9DCXrA98FcJAn28ilL4HRQxPIT2Vtt2hRsoD8lp3f13FYPkjXaHY=
Received: from CH0PR03CA0296.namprd03.prod.outlook.com (2603:10b6:610:e6::31)
 by CH3PR12MB8212.namprd12.prod.outlook.com (2603:10b6:610:120::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:57:49 +0000
Received: from CH2PEPF00016D47.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::14) by CH0PR03CA0296.outlook.office365.com
 (2603:10b6:610:e6::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:57:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D47.mail.protection.outlook.com (10.167.244.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 09:57:49 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 03:57:47 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 04/38] iommu/amd: Do not clear unobserved log overflow status bits
Date: Fri, 4 Dec 2026 09:56:02 +0000
Message-ID: <20261204095636.335222-5-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D47:EE_|CH3PR12MB8212:EE_
X-MS-Office365-Filtering-Correlation-Id: fcd2e0a3-3be0-44ab-ad80-08df51ed0e04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|261026121527099003|10067099003|56012099006|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Uv6Ar/3aG2llGUT3OPCHmtdItVrHjQDlaMsmRmQx7J0FJ7qyAqEQ4BF9OdRKu+e8dhsV64YVG0FwXgn1wGgNRJiQ60a0OvIfBBSvORBVJlEkYS7rtukgFiOjIGRKtkEGpVcA1KYfJ/y5GQzQ+MluVfIzReXvvm3dT7DqgZC0QCcKRmREgG8y9eWPQz7hKQ+Yk20w2JVAC1hXnQsc3r6MAwh+HTtNq8EQixv2KNfMSeQZiPKZD6CZnuj9hb3MIiuwVbxragcbStOdDvA/PYUgn+2H8iDYhJFXnpj2DJTd+29KnMhEAoiw2ULZ2z0TysbG4wENoT8WkGwqcvNKcIR/ziQhKSIxx6KmwuefIH5H2O3cChol4mUfYDRAaBbGNins89gzDhg71Cx5yPu/5zZQC+ZTCWNmKGzwKUdAtXBprN4L6iGhsV/AN0KfoatrgYXJRWWzP1TzZa+xcLqje1F4NG9/nBaxk8p8Cvrn3/a4i1IXcEo6tkHC5Yhoh9MnCmSByAFSBbnXZvtDt46X/vd3wKjaKRX8jNZs6cXFl0Q7MBBD8Iq8ilM17F1NuHNObqiB2AmRRDNyFc+86tohmed2PL8zD5azh05Rk+x1cCAuvywbFvSYbNyFoOCAmw8MQncOYZhNNvhmmCJnK0xgw7dznDcvx5Raf2slKPyqd9nczSfMgenN52vxOyYh6EuZD2WDcaZpGn334eYSERAFUv9rBA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(261026121527099003)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	c7nS9nHv/c3hggJwnMWn7z30kaYuarLirEC8DuDzQem6eM7fzfbckq5ZRTt0qhq+afXNXZPo8TbEcXDeS+9K5kQMHcXn9LZQjZ55uJBywoELTJ5KE8VKCQms0CpkZMIxP8pdhBNqvqCw7xKj8FnHBPufJgqJPPf2m0+2BnPBxUESYRhJXQK9K5aPafL8Ep9CSOWFbrn7PiQsgmVKuwry8nLjsYukhNn+eOME9QF7S13t1iAspPx/uxolImIdOkqluwuFrJkLxagDrBxnDR+p/zcHjMNrFduXG113L+5ksuzooFfvERc69wgF/D8yN+gbTq2HZPwLuc0CYYykAQiDgLwcsVoHusyZk0jWqvLBXqQUmUPnHOUmGGMUPGI90EObCt/9FXedb+48zfN0H/LnBTzeMivqo0JJ6WHm+FqRjfzg3d9NN3pO2ZeH1M9QWmtM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:57:49.3634
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fcd2e0a3-3be0-44ab-ad80-08df51ed0e04
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D47.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8212

From: Guanghui Feng <guanghuifeng@linux.alibaba.com>

amd_iommu_handle_irq() clears the interrupt status with an unconditional
writel(mask, MMIO_STATUS_OFFSET), where mask is int_mask | overflow_mask.
If hardware sets a log overflow bit after the status register is sampled
at the top of the loop but before that write, the write clears the
freshly-set bit while the stale sampled status does not contain it, so
overflow_handler() is skipped for an overflow that really happened.

This is fatal for the GA log: GALOverflow generates no interrupt of its
own (MMIO Offset 2020h bit 9), amd_iommu_restart_ga_log() is the only
recovery path, and per spec section 2.7.4 logging stays halted until
GALogEn is toggled -- a bare W1C of GALOverflow is not part of that
recovery.  The GA log then stays halted, GAInt never re-asserts and the
GA log interrupt line goes permanently silent, losing all AVIC
non-running vCPU wakeups on that IOMMU.

Clear only the bits observed this round by writing status & mask.  An
overflow bit set concurrently is then left asserted and is re-observed by
the existing ERBT1312 status read-back at the bottom of the loop, which
re-enters the loop and runs overflow_handler().

The unconditional write has cleared an overflow bit since commit
5ce97f4ec5e0 ("iommu/amd: Recover from event log overflow"); commit
af47b0a24058 ("iommu/amd: Handle GALog overflows") and commit
274c2218b8b2 ("iommu/amd: Handle PPR log overflow") later added the GA
and PPR overflow bits to the same write.

Fixes: 5ce97f4ec5e0 ("iommu/amd: Recover from event log overflow")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 61b3191136e4..3b087c777121 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1117,8 +1117,18 @@ static void amd_iommu_handle_irq(void *data, const char *evt_type,
 	u32 mask = int_mask | overflow_mask;
 
 	while (status & mask) {
-		/* Enable interrupt sources again */
-		writel(mask, iommu->mmio_base + MMIO_STATUS_OFFSET);
+		/*
+		 * Clear only the status bits observed in this round.  The log
+		 * overflow bits are RW1C; clearing one unconditionally here
+		 * would drop an overflow that hardware set between the readl()
+		 * above and this write, without ever running overflow_handler().
+		 * Leaving such a bit asserted lets the existing ERBT1312
+		 * read-back below re-observe it and re-enter the loop so
+		 * overflow_handler() runs.  This matters most for the GA log,
+		 * whose GALOverflow bit generates no interrupt of its own, so a
+		 * dropped overflow can otherwise halt GA logging permanently.
+		 */
+		writel(status & mask, iommu->mmio_base + MMIO_STATUS_OFFSET);
 
 		if (int_handler) {
 			pr_devel("Processing IOMMU (ivhd%d) %s Log\n",
-- 
2.31.1

