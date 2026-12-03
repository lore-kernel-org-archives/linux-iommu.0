Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295490;
	b=RXGMKdcdMb2HjluIVx6OBGAdRqmO1HnMc5+gh30NkfwEkBnBL+t2vl2aSgR+8l6f9JsY
	 gIAQkfV9AGaIYGQRcFxedRkK0aZszIYaBAxi28Eux8xoiXC0iWPlDK2+gslsn2gJ5h+G1
	 q8YpLg69GwaZgmD9WpuS62rH028szBEuzPxx5tLRIHOc8QTIefRcctJshPg5O/1M1QEJZ
	 MCMOHzzXlgXmCJkUwnJYOSH+ZG8IWQmifXEm/K6UcM+w1v+9AWdj4zTskJMpCvMQtOTRp
	 0YjViCvLQl5cBDxH6VgW4+YnGdPFjweBbCsmoOGIXNxd4TSSLvgQ0njd7usu8J091DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295490;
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
	bh=Y/jRcL6qWebA1INQix3siBJOUuLY+sM086XF8OXfztE=;
	b=i7fEcPiYJYQ2N3GBkGlc+HxWan3X2DAxK9GDUVCDeVzug6wDyUBGJlKFW0Bzsq4qlvGP
	 CQA6oCHzaQLtWkiU3NPjOgtWMtJSh5877yFbQe7NLCNlD3+PRPdo2wfbLJ44dNE/XXDhj
	 jhgkdIh3WIYJ/NhaRlqHXiTME88wCACaH7tx6m4QpUd3mOw5YkxiyokBea0/NklV5Pp/6
	 Z09RCcM9brtUu5u9GJeJZ3gzHCQjzVuXKUxVRcChY3Kl9SKCcpGop0jCs/mkDeuqQfvTX
	 P6KGFMZA8b/UskbE43ll+1x0/EtUHj3ELuAVzj2Exmg77cPo6SaYxW1dhkv6Vmql1aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zjS8M1DU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011038.outbound.protection.outlook.com [40.93.194.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE43606A32F
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 10:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE43606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zjS8M1DU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z6t+f8auu9F7biJizGYd3JZSmi/hRndbswEn6L++yZJrKM0S2VKtPK5k4kIy+kkDiZkINl14rNpw0HC2Nly/iqegfKbTgyfeGpQsN39jfsAz443scWsPcyrSXbvUF0K7ILtsMaDoCzOA0ybRNIpkn2/Gl5lfRuUNIqiChqi0zul+mk0F8m2vky7k/KxEwI5v5dj+jmzdPD0aoBS8blZ5VnScE/yMGazeW/UV2HpVWFl00ZgzPzpWcRKyI0mTT3+s58WAXs8kRNIEuPxNXOSeqd17ISnbayiJjRajvdk9fFXIPsyrw5Ue/JEQoc+bFwEX5oQbPPHk7WesicipZ6B0hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y/jRcL6qWebA1INQix3siBJOUuLY+sM086XF8OXfztE=;
 b=o181Q3QD+okVQswvo5yEaFqbo3ecmdcUa4INCyldvU+oZshxJI/HEmvAgFsGSF+fGHUdNmnuSMN1GpL2q38xSp0oj41pJfg6Vi7LlkFnpLHBNoEi1XMAeMu3Oy89d2pMxSur1ZV5aQY3llYbXUzewvtVn5N0/2QkCIsyAM1hsjlS2RfPegptlgwTRsAWoIVmsHKq1pyJD28xIyYLXbIRrJOtGCznia9kbXbpmKGUMuJD+PkZOwgaoZkQ4h4SpqyHDfPu2+W0a2cNfW1o6naD6kmYyhuVUw10jZLp+uZ2KEUvTXGcdKLQBF4wAtIV/ifzi22e9qnZDHsfmW+atp3bVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y/jRcL6qWebA1INQix3siBJOUuLY+sM086XF8OXfztE=;
 b=zjS8M1DUlva6LZ1afYQ6f2xvlUjH+9YLvZB7Gs9wIjwcgixFfCMSECkUGxffCA9ygJ94oOR+K6lCjH5RezMQH0vR/WYDlgwhfzCADcNN4Wnd69KMtc1t1u1mnOSj1DEFEM9yRVMf9dDuhSk8mO5g2T8ZteC6Qk/Scoxgg0FaY6E=
Received: from DM6PR02CA0207.namprd02.prod.outlook.com (2603:10b6:5:1f4::49)
 by DS0PR12MB7772.namprd12.prod.outlook.com (2603:10b6:8:138::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 10:58:02 +0000
Received: from DS2PEPF00006E20.namprd05.prod.outlook.com
 (2603:10b6:5:1f4:cafe::71) by DM6PR02CA0207.outlook.office365.com
 (2603:10b6:5:1f4::49) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 10:58:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00006E20.mail.protection.outlook.com (10.167.23.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 10:58:02 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 04:57:55 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<peterz@infradead.org>, <mingo@redhat.com>, <acme@kernel.org>,
	<namhyung@kernel.org>, <mark.rutland@arm.com>,
	<alexander.shishkin@linux.intel.com>, <jolsa@kernel.org>,
	<irogers@google.com>, <adrian.hunter@intel.com>, <james.clark@linaro.org>
CC: <x86@kernel.org>, <dave.hansen@linux.intel.com>, <tglx@kernel.org>,
	<bp@alien8.de>, <hpa@zytor.com>, <iommu@lists.linux.dev>, <joro@8bytes.org>,
	<suravee.suthikulpanit@amd.com>, <sandipan.das@amd.com>, <ctshao@google.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Jia-yi Chen <jychen@google.com>
Subject: [PATCH] x86/events/amd/iommu: Count IOMMU events by counter delta
Date: Thu, 3 Dec 2026 10:57:25 +0000
Message-ID: <20261203105725.315334-1-vasant.hegde@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E20:EE_|DS0PR12MB7772:EE_
X-MS-Office365-Filtering-Correlation-Id: cce53eb3-6909-4aeb-04f1-08df512c4cff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|7416014|1800799024|18002099003|921020|10067099003|56012099006|11063799006|261026140227099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	MeKkT7P8AXxgKFH/pjSqRzDVXXpj7l43KZ1kC4Qw6Kzi7cJPhzuVl28HmysII1LiZTFE/EwwOvAMeANnhMgjGWMTcxy8zhmzD++KNCVApjaMESUTXsru+yipO6A61rb19kb73mxjdHxk/5k1zdMTP/mrBhr4KE2H/lnR63HqVdQWuMX4boaX0NzSSEYyia6jN59ASlntVfNirIq8zWOxOHT9MrCGBd08Rjxh0gBx6a3H9w8njkuNKeJJf/GQTUSH9L5cLqKQ0KcvuIOucru0JuPwjADiOTAdGsyi91RDZ6i1mm81qU2Xq/bAcYF+6a/w223BqiUzv+a8w7kZ12e0CM6Ih20Fg7psd4vWiVeQHMO3di1bbllb8e383iilKRDgiujEASS0Oi2EN2POJqHxI7SELqmepz5CSNZBfHR/idVBgNsCqM+33PGpTrQve5u3shSy47crqIibu5o1ewtPMbm53j+VTVnpEGy9QdXndIpLL7373X1uOXy+bsH9ZJKy5OEJce02bEYHLuUia2ap6MA5QaRM/jGm4SaTcoXVfOmXWh0j+8TwmcS1W6Ouvc/0EBi8c3sG7PEp1CLDWQ0ZmqI9GPEYYwFVTk9MZB15kfOSibLHT625DRXG7s1AO9avjUWIRIlGx9ZjALXh5SffdrfEzzRhgXR+8AHf8eN13H3Kts0BUyJP+oMirTJSdUw3LtrLm/l5+lVZ0f8bv6e4EJLWMVAjqRwjHBBkKWcnKLzzGZnU4b8csw8UJiVg85cK
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(7416014)(1800799024)(18002099003)(921020)(10067099003)(56012099006)(11063799006)(261026140227099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jen1gZTsQscCBWqwMhF5AbD7LeWgx9++CirvfD++oj1038UQB8jayoLs/1KG4vu4UW/axkNNes9J8Zk7odI1vvRQYxJ+2nRXYoYTUVAtt4yv5wiD0bZ1kECcvFWxTdkMFBnok+37Pk9Ejyq7Hxe1k85bzCVtMtxttuT7xQoTAmvy4EVuQlIVi7lMU32El0uI3tjUI6cXCQfeUZVFQ9YJJTe0lz89BN78RshZmlHqMBX6iaWA/z5XA5n3CLLY2GelQay1knZHC5G3LRyMfcUsTboAqA0LebJW/KYbEOR5UWugfonBZgLg4e3ZBd+Rmc4TJppPJIKCnW1BamLdZ+6NE19mWN5JaypVAN1otcpf+qE3jg+Do74s/7XwjKeUKjLmg4/JDF/DfdCgDszU+V9ViHO7tMXnfjJhyvn89S4UOFiGBWftR71gxt5W10bmsqSj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:58:02.1329
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cce53eb3-6909-4aeb-04f1-08df512c4cff
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E20.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7772

perf_iommu_read() adds the raw 48-bit counter into event->count. The
register is not cleared on read, and it starts at zero only when the
event is started, so a later read adds those counts again. perf stat -I
reads the event more than once.

Remember the last value in hw.prev_count and add only the delta,
including a 48-bit wrap. On PERF_EF_RELOAD, prev_count is set to the
zero written to the counter. Otherwise it is read from the counter at
start.

Fixes: e10de314287c ("x86/events/amd/iommu: Fix invalid Perf result due to IOMMU PMC power-gating")
Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Reported-by: Jia-yi Chen <jychen@google.com>
Tested-by: Jia-yi Chen <jychen@google.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 arch/x86/events/amd/iommu.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/arch/x86/events/amd/iommu.c b/arch/x86/events/amd/iommu.c
index b4ed454a0636..2c9d8e8713c5 100644
--- a/arch/x86/events/amd/iommu.c
+++ b/arch/x86/events/amd/iommu.c
@@ -317,6 +317,8 @@ static void perf_iommu_disable_event(struct perf_event *event)
 static void perf_iommu_start(struct perf_event *event, int flags)
 {
 	struct hw_perf_event *hwc = &event->hw;
+	struct amd_iommu *iommu = perf_event_2_iommu(event);
+	u64 count = 0;
 
 	if (WARN_ON_ONCE(!(hwc->state & PERF_HES_STOPPED)))
 		return;
@@ -332,38 +334,41 @@ static void perf_iommu_start(struct perf_event *event, int flags)
 	perf_iommu_enable_event(event);
 
 	if (flags & PERF_EF_RELOAD) {
-		u64 count = 0;
-		struct amd_iommu *iommu = perf_event_2_iommu(event);
-
 		/*
-		 * Since the IOMMU PMU only support counting mode,
-		 * the counter always start with value zero.
+		 * Counting mode only. Start from zero so the following
+		 * reads add only what this event collects.
 		 */
 		amd_iommu_pc_set_reg(iommu, hwc->iommu_bank, hwc->iommu_cntr,
 				     IOMMU_PC_COUNTER_REG, &count);
+	} else if (amd_iommu_pc_get_reg(iommu, hwc->iommu_bank, hwc->iommu_cntr,
+					IOMMU_PC_COUNTER_REG, &count)) {
+		count = 0;
 	}
 
+	local64_set(&hwc->prev_count, count & GENMASK_ULL(47, 0));
+
 	perf_event_update_userpage(event);
 }
 
 static void perf_iommu_read(struct perf_event *event)
 {
-	u64 count;
 	struct hw_perf_event *hwc = &event->hw;
 	struct amd_iommu *iommu = perf_event_2_iommu(event);
+	u64 prev, new, delta;
 
+again:
+	prev = local64_read(&hwc->prev_count);
 	if (amd_iommu_pc_get_reg(iommu, hwc->iommu_bank, hwc->iommu_cntr,
-				 IOMMU_PC_COUNTER_REG, &count))
+				 IOMMU_PC_COUNTER_REG, &new))
 		return;
 
-	/* IOMMU pc counter register is only 48 bits */
-	count &= GENMASK_ULL(47, 0);
+	/* The counter is 48 bits and wraps. */
+	new &= GENMASK_ULL(47, 0);
+	if (local64_cmpxchg(&hwc->prev_count, prev, new) != prev)
+		goto again;
 
-	/*
-	 * Since the counter always start with value zero,
-	 * simply just accumulate the count for the event.
-	 */
-	local64_add(count, &event->count);
+	delta = (new - prev) & GENMASK_ULL(47, 0);
+	local64_add(delta, &event->count);
 }
 
 static void perf_iommu_stop(struct perf_event *event, int flags)
-- 
2.31.1

