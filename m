Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796111656;
	b=XKxPJmJyzCFX9rFfepIBuJvBpIIcqKVDLbWlM755QDC0KAPf2WkT1FvvKfXm0XxqWEb6
	 Nt46h3FgUxPZ3xQn+yrVQdt+k1bdrn7C5rGOdJwb/jQY3VbBJAG2jLcF5yE9ImtrFUIP4
	 z91MWM23+1o0gzixtr+jJTNx7zFL1ogtcpMF7Uk9O6Wf36LPDtO17AtK4ByhXALoaoT3R
	 T0Xzp09N2mKFul97EBzaYvWS9ZBiLIPTzS2ohhJafQFJX6J30nj1LoSbHEp/Yn9OlOD9X
	 lNp6PMB8dv/titPvLTs3oFK/qwzvvlDjxg+wuenE9aGoCx9C6kA3h87hFaW3NdHbSdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111656;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zj6gITHv5rW6HOded9l9khVZuOARxUg2ZOAZd0i61lw=;
	b=hhz+3nxL/KOJ4solML1mVWIOsKiwhMYSYVM05CiBBhXGsBdERybdbub6b9Az+aQDZxg0
	 PsBZ20wk5fWXYqtndaWwMgyOhBmKzFj7+RFWrCHOEmd6mydz/hRRX0g8DMRygkCB4YQa3
	 yLE5xCbqgbxGZR9enBZIy5qbZT8h+sM0e9FBUjDH0n3L0NrReEe8Y9ZJ2J5iZHVsNJYnd
	 mhaJDfn/YYmnQEH74Cnw9rwoY3ByI772zznxZCQNdRcDWjwXyERv47GtCboBXuVYqCG/x
	 uZmn+Ro4HqKuOf13XozryZoCJqU1YIAkfzkD49KleCAd9vEy32f7WPpIHa0NwNRPr/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=mc9DxOL1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.61
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012061.outbound.protection.outlook.com [52.103.66.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07BB606A331
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 07:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07BB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=mc9DxOL1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZjpD3nhVSWT8kgv5amCFwAFrcMgYWAMqf3znrq+SJ12pkeuAkSKGJEqnNTxfkwun2l+UMSWBAWimLkqFFLQ7XiVKll0GHRisIbPjaRBvYY6YQZ3WTnw1DlDeN2VjiEnepHFTZkDc/qanuizWxAfGbOoQ1XOCQXv+xeG0zQoJ0OCz8wuQ5ZV4Fjk7cJTj70xr+rEO1YIpRTlpl0BTuoMaaELctVrPUwl8f1fFjW1EqlMJMJJRQaRaAJmu3bO9YzPD1DnmfLEDOgZwbSSw4Yd89fsjoARa7CZOh9KVFOMoDDYBvu0K/DblqmbQelfvNsKkW+M6ndrl0QuExzIlZ+JUVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zj6gITHv5rW6HOded9l9khVZuOARxUg2ZOAZd0i61lw=;
 b=Lb5+nOpokwtM9LFuYwC4SntiudmPZJvvVymVHpNHFmXvmLObj5xWyl55U9wTBbAa0omtpBB95bSrGYa0QUhRyhw2V8x8tQRDdr6IysE6bkUw4+0Ur31SRzDZfkrZVrKfOot9W4jCiq4vDcTt3jl+J0ivfk90BkzPvtjNWldtORZT0wt8r7+DncIro2VsYUFieelNQghWtQATT3YPpBtyV2sOuarx3OaptdZSeOWrm7fs/VCAHM3GsWF8XVOQAwsUWBKd6SON8MgWIHVkwULLkFUpzaR/0AO6sEs1t9CHm3bv9UHo9/t4ac3rgBlPr8cOuuDFKZkC4oWLkaiy7h6kuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zj6gITHv5rW6HOded9l9khVZuOARxUg2ZOAZd0i61lw=;
 b=mc9DxOL1D+dzZoI/Bc/3nqVrFcoI7TSTe1Zluox6DQLwZQJ3YXsX7sEwIVpAujKmyQF7PimdWk/yS7FGR0Gxrd2ASZH0AzZ/m5yTTRbDRZeOQnawgiLvcbb7xLR4P3SDA5bR88+gzYhQ2A/gdeiXc2ACLMcnrIEoelUBvWOEpphVB0YGZ9G7zR6tYd5xSlh+NVMB/nTMIKjOOvqNskb+tSGxokkkTx/CVEBU/F+XCUU9XM5ZgbPSF8EodVqFHZm7R+1EHNeKZvuplURz5PIvbxLun4jXOqz9Zy8PrJvKPx9Vujizd/RUWDvpzaKKEXZKAm953q4ENAbrcfLACmbGiw==
Received: from JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 (2603:1096:990:49::9) by JH0PR01MB5987.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Tue, 1 Dec 2026 07:54:09 +0000
Received: from JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 ([fe80::1d17:30a3:e2ff:4f45]) by JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 ([fe80::1d17:30a3:e2ff:4f45%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:54:09 +0000
From: Wei Wang <wei.w.wang@hotmail.com>
To: vasant.hegde@amd.com,
	joro@8bytes.org,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com,
	artem.anisimov.255@gmail.com
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wei Wang <wei.w.wang@hotmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iommu/amd: Skip the southbridge IOAPIC PCI class check in guests
Date: Tue,  1 Dec 2026 15:53:41 +0800
Message-ID:
 <JH0PR01MB5779C0E82E9178AFBBDD11D0DC4D2@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
X-Mailer: git-send-email 2.51.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P301CA0028.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2b1::10) To JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 (2603:1096:990:49::9)
X-Microsoft-Original-Message-ID:
 <20261201075341.1580689-1-wei.w.wang@hotmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: JH0PR01MB5779:EE_|JH0PR01MB5987:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6c1fd913-2270-49de-a6ca-fc69f13b23ed
request-id: f6d9bc2e-8d29-4196-192f-08df4f8047ba
X-MS-Office365-Filtering-Correlation-Id: f6d9bc2e-8d29-4196-192f-08df4f8047ba
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|5062599005|15080799012|8060799015|55001999006|260925184616899003|5072599009|12121999013|37011999003|23021999003|19101099003|51005399006|4140399003|25010399006|19110799012|19061999003|4302099013|440099028|3412199025|10035399007|1602099012|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?bJx6ib8y/W7K3LBxRSwZdhj01pjM43ypdE+xruBtby2yoQsEbrA1IR2HUJcj?=
 =?us-ascii?Q?Zalr/2ShXoFJYuKwXSOyKfSgWgfiyt19/H32JChOvo1YJVWeKFkrXBpt009E?=
 =?us-ascii?Q?p9UC8CcWlv80Kp+y9QxXHu/UPBL7aBlzUSrxXcEYTxTaqAha1WPJFil8+HUQ?=
 =?us-ascii?Q?ewC9PHx93Tf/fod9eZJixMKjJwNqvYhXfc9nS1CVRIWuNfjnBgVsa7XUssxd?=
 =?us-ascii?Q?S0DKpqgpsu4Z9tUMjRqdwQg0uZkoasCx+5zcWu1zsw4gK4vS1RlMX/br9zaN?=
 =?us-ascii?Q?fm+NYC1nia6TDF0UE4DgyCAOG7TNG5S7zRC9gdQvcyyGBzh2L1RHqVu37/cx?=
 =?us-ascii?Q?yRCxAs4n8ZDMq2IZ8Q0ND9x1/ZMXhHNzgcJXQHxCXZMWbhRcijtHGOh7oWxo?=
 =?us-ascii?Q?Rc6kuoeofhYSDBHcsTh3QfwoUrGVY2Gll9N4rzbPmw0YFzqpGzW2y1E7Ajb0?=
 =?us-ascii?Q?oXOlmwrzGBhqXzyLeTnDE3A2f8J6z/Iqpnw62Ocb0xFHhyf1VoOE6qYVLZgk?=
 =?us-ascii?Q?OH53AYaRRIOYw7zTLKDrcTOKNVf970P3QVxKJ6DxFXelAoKDno/ewyKE7AWf?=
 =?us-ascii?Q?KpHTDS2kwy7Yea3FpoOPqW+xve3x1MEPBxJfaWAHDJF8gq61OBgeBsJyL2UX?=
 =?us-ascii?Q?qlLxO3VzuVEcoZKjjeYzAJ+En6THnVWtmT3LXCpKhNaxJ6Y7EPoSjZT41ptQ?=
 =?us-ascii?Q?IYufoGKnGy3aXVUXMF+T7PMXBI3H78NtJWLJj0X3bRMfD+Xj+JzDveVvwgPL?=
 =?us-ascii?Q?VaEud+2tpHIcEUR3PbUOKzNwjdg+Z+ou0XvgPkfrYFzsPCHkqwNr3F4QTS3g?=
 =?us-ascii?Q?3XWwW94ErTE+hi8gtIGxJQEWmARi96gqBq3KqolO36BpoYpaHlqns5C4RxEQ?=
 =?us-ascii?Q?JSWEZ7pbHrRIReE3q1d8/C09gJkzXRWv78qz5/VNnKCY/H8vd85bceqVXLzI?=
 =?us-ascii?Q?Ez8B3lbXYzKAT/qUDsIjuabvBJ/yrlFwXb0I9GPGG72fPiv+8nChjD/k4+4b?=
 =?us-ascii?Q?Gp+7v+AbXmJaY0MuFQW+OTCy5P8xf96Gi79vc7dqyUVtbZ+hMFHl2PLqaHYr?=
 =?us-ascii?Q?RAoa8Tj+n8OW/UtbpxcIyndbYMadYavTMiMDsXD9NCLjjxWmZ8ENaChVr0Ni?=
 =?us-ascii?Q?zQnSIFnQhoHlR1rW0JYaEwxc4wPa6qO+2bRI60eqgcV/Y12hYVL2+H4poJKr?=
 =?us-ascii?Q?c0y2SD6/voP4K89h?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nvUeqpKrnzvjTf47Vo7uoS/824WwE8P5jTEroixBpf54j5TuvxTXmWV4gS5a?=
 =?us-ascii?Q?CzxbFt7arrL8zJ7k7Ip+YMoaWFAoB4XsgK3x8Gcaf6/zaZvMGmeFbfnOck69?=
 =?us-ascii?Q?YKU+Aeg2RwwqkKIqlvLmOP1IccolElqFFVNbIxxWJ+H+6jFZ5EcNnvtw2731?=
 =?us-ascii?Q?g+kNE1sJZCeJV8iNZ2+izDz7955noZ/7OwkAFKPL9RNy2r/KdgkC9B1Qii3u?=
 =?us-ascii?Q?TpOrS0gcTx9ra6OjDs4SbpHeD723KCDoIKiC0I8QaUa1lDLR6Miw1eqYDEGq?=
 =?us-ascii?Q?fV3LjBNcjj1t+u9epaDZYLGZ9f5/CBs2/YYUN4V5XpPmK/QrAPCSkIpZ/3Wq?=
 =?us-ascii?Q?+P8rFcxpUWcqH9Y1N6jRONpznFVXndHWbilwP086KOYfcPweCN3TGNwdHu0M?=
 =?us-ascii?Q?t5a8D0WtOuTRowoaX1XHW/0jMz9MJwtMxs0efrzo0Wf1sS3XTJbYYlHfeS8h?=
 =?us-ascii?Q?0auJQg2IkFG1BRBtwk5w1rn1k5Y/1fouFT7uP64BedCWzeBOeQPICDnl47jL?=
 =?us-ascii?Q?VhzoCusKHnFbDD+X+9Q3Oe+dokpRzgAG7emXZc3H5C6PAsj2GtuHJgiLxqFU?=
 =?us-ascii?Q?5/czXizBAC24U9PQzBDiBqrVPlEmUn+YOVUEbtoheqDHmQFMdv6hYV3F04L8?=
 =?us-ascii?Q?b88J+4bq6p5yX18S8rS0kiuj/hpmwjLfuqjDhVKCgGzE0HWZabEhjNSqgO/M?=
 =?us-ascii?Q?vjKUyQH6lIvET+brI93DYUUKjrnKl1DfWnkan1lciWCyzN+cHtt54XWCHBbs?=
 =?us-ascii?Q?FcU/KYs/mZp5ZcmQGoKk9oUxBh9cSLuhv4FUTFtYWZmrJ5rRk9FPICvl342p?=
 =?us-ascii?Q?Y7umoLHBi0HwBHk+9gRFt+qkUfgsgDmxcfY08GKBVMHC9Ba/9AprVwfzIjYo?=
 =?us-ascii?Q?pOTk1nexFBYWpmvnJGcrgMmJo7t613WyVIFlszaxp9Xj1miK8sO+UuiYZUEM?=
 =?us-ascii?Q?kFGphIVpJv5nxpEK9bZOPvvlekPk2EI6mcc5Ipl0dhmPS6TG/7W3436AGrY2?=
 =?us-ascii?Q?sbP8jr6WV8xH2iCCSHq8G0kcxKydD4rfq2wUDzPxT/03hjEHHwpMVmhIawtw?=
 =?us-ascii?Q?c1wEgT39/aQfPHiCJAcEieSsTydWRhGseRcx/GeSJ6Lnm/18tdpS2hZMxvFQ?=
 =?us-ascii?Q?chLxBukvoViPrAgUTu9YsL/80jYBmnKACk8tt9LfTCDB+O+yNiKiC0BKO7sD?=
 =?us-ascii?Q?gKFIcSYjoRu+2os5Z3QnXlr59XlV1fCQoKC0SALayBkgL3M759tWntGDpdLz?=
 =?us-ascii?Q?0jZG8OgP9HaximcyqcGU1NN1/CZD9HnuzpyXBCGJbib16syvjjbWCVlxJsw+?=
 =?us-ascii?Q?P1O0EIvqDn2OrkBmqVcKxcH6ClwXlkcV6nUnQzGVrPpRDsglezBm0dw+KsX/?=
 =?us-ascii?Q?zzTboKfesOCZOUlyPtsW05DpPeEq?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: f6d9bc2e-8d29-4196-192f-08df4f8047ba
X-MS-Exchange-CrossTenant-AuthSource: JH0PR01MB5779.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:54:09.6334
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR01MB5987

Linux 7.3 hangs during boot in a VMware ESXi 7.0U3 guest with the virtual
IOMMU enabled. IVRS reports 00:14.0 as the source ID for the southbridge
IOAPIC, but reading the PCI class at that address returns 0xffff. The PCI
class check therefore rejects a valid mapping, causing Linux to disable
interrupt remapping.

On bare metal, the PCI class provides a sanity check that the source ID
corresponds to a southbridge function. In a VM, the VMM typically supplies
both the IVRS mapping and the source ID used by the emulated IOAPIC. That
ID need not correspond to a guest-visible PCI function.

Skip the PCI class check when the CPU advertises a hypervisor. The driver
still requires a source-ID mapping for each IOAPIC. With the check skipped,
the guest boots with interrupt remapping enabled.

Fixes: 16f52863b2ec ("iommu/amd: Dynamically verify Southbridge IOAPIC via PCI config space")
Reported-by: Artem Anisimov <artem.anisimov.255@gmail.com>
Closes: https://lore.kernel.org/r/d5646630-9f56-4b29-b0e5-56f5052f9f75@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Wei Wang <wei.w.wang@hotmail.com>
---
 drivers/iommu/amd/init.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 69f38ca8ff87..a7f7e9e7e96c 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -3208,6 +3208,14 @@ static bool __init check_sb_ioapic(int devid)
 	u8 devfn = devid & 0xff;
 	u16 val;
 
+	/*
+	 * A virtual IOAPIC may use a source ID with no corresponding PCI
+	 * function. Skip the PCI class check in guests and accept the source
+	 * ID from IVRS.
+	 */
+	if (boot_cpu_has(X86_FEATURE_HYPERVISOR))
+		return true;
+
 	val = read_pci_config_16(bus, PCI_SLOT(devfn), PCI_FUNC(devfn),
 				 PCI_CLASS_DEVICE);
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.51.0

