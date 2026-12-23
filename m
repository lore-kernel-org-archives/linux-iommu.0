Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798067106;
	b=3K9rE70mxOCbEiV1I+BAYpAceenPn01Ee9AItBCkXLDyHq6Y1QB0apnTMrC0f1EodM72
	 djAZPm70epQGEsdDw1FPVG0HEKE6/dIAyF+bbunKM1R09ahRhO3j9Hv2HTIgRA9G/RFoG
	 /6N0Zbw4ByRpV4tR0WiwYoCBXSa0fNAOvzSSrB/24HaVb6HaMSoblYzeEcVqAR307qqmz
	 HVgaErVPcwywpk37KH1UhHBD6xYRdjEVE0i0r4o3nvjB820LJHNmn/BpL+Z4RCuGYF21c
	 nenzqM9BFkRYPsWO+5zRMiKKFmzntvg43aWQgPOkJhL0XkqPzYiZgWnqqCds/Wojl0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ndKf5bKIZZrlEyr/8AipM3c3CDv9eL3twOiMbV9z0EM=;
	b=W05XNDodnG2ba4dxtR/WuAmVwwp43ZD03Q7+7iCwWPhUXuea/1dSyEMeUye7Qi7xoh5j
	 WaDcF/eI+b2SbEmlbafVltupNBVmwr7U86jWpH/OH1tKRvqNOL6cpLSjS30+l+j+BzrSj
	 DE0cKdjfTOJq/zff8tr1M+yMj+E5GaWaMRjc90GKgND8Jz6K1fJeyeOo2AbvgX/C6NRPi
	 1SixJ4gD9oZinPXRngS6LnPDSDJUvndnSSRnjkhvaILChmgcZ1yD+kzrjEg+KnKq1/bxL
	 gcWmEg8awKOJtoak6KkBUwQyPfRuxatbpLB3csmXBpk6RYYYW9WYbbmEznJy/TA5qJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=Hs8fOlBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD88606A31F
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 23:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=Hs8fOlBd
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNMvclH633620;
	Wed, 23 Dec 2026 15:04:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=ndKf5bKIZZrlEyr/8AipM3c3CDv9eL3twOiMbV9z0EM=; b=
	Hs8fOlBdDUlxBHVbFArNF5fuFWe7NCKnIya8+N4bFQqWGJ3qffUWKY52Z0uUEXO8
	XUxIdM0hTsFvEWHxjWpsxlncId5qt98ZJ4TPbHNKmj6fQOlcLb+X5ijb1WSO7o/X
	4/BGQrx/zLT3B4iEOFL6hhZXqmzHmJUsYj0/lvjxKUCW7qzhuhJ/KLvAVvL/Zdt4
	U48lHccCFviOFrH1xoIRudmuTf4DCD8TZMVXu+46hB1FW8rXV7umQtqwKIxA0T2N
	q75c3qbSZH9baPkhoUH2oBUC9DV3lhTN0hHOpn3l8dcxCpJZ73BNILs4B82gjKUc
	fTmS+qWwBO9ByVBYd0dkJQ==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11021133.outbound.protection.outlook.com [52.101.62.133])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jntajn07h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 15:04:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JNudw64xRASFAFvFv8wfzP2IhjCRiJ1gqaeLYE0NO3kT1YUchUn+nkwutUTFbzGzJu5Gq1xwaK2A3fX7xKVGIi2k5Ba6ojd+Vzy6LfOVZQjs0M9Lm8J9tkRPPbTexWofVprFw2tsjMeWpAR8NEaz0zZihEK9v+vy5h1i4P49ENp1ssDJberrOjn4Ofk2PvEi//lM1ONgnEdEo019c3U4ZqQsveFIZ+i6rTIJsZ3ICB4IuuAMlI3+4tu7LJC+drp6tlL19j0nDE3rL1X7FVKvpTrvPpOEH2Ggw1ExzjDN9LpPrp51JQmph0BPm3GkKGN16AJcp6CUQB+nasfJmDT//A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ndKf5bKIZZrlEyr/8AipM3c3CDv9eL3twOiMbV9z0EM=;
 b=WSRlM1QIuMT7csasoWBUl4kzaiw8OhSCX1Er7kY4KCbRI/kkQg1qC/7v5DC+p9nQPyLZ7wSJWOEbqmjwMXAIW7H+aesF1POlRCAgm8QRary3Dc3IwRTinhNsd3Dyea1Jc3eR3zBVlf5esZVmoOw62bFsxPcJYkdHLo5HGA4KeCtpGhwZRLWSS2z3Y7m7vOrc4bzit9zEX7Yd5TxXCTRl0qoU14pZmwdC3PW3Jq8OmbQ9oSvT532EXM2++jILlBaKhZlPHCLOJmjivMGrLKAojI61JHlMRm6pC4Rf3H9SCrC1uJdVfsORSvmua4WOuqB4b/EHzgmte0Z5k8WIvI8gKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from PH3PPF4B53DB4B3.namprd11.prod.outlook.com
 (2603:10b6:518:1::d1d) by SJ2PR11MB7503.namprd11.prod.outlook.com
 (2603:10b6:a03:4cb::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 23:04:27 +0000
Received: from PH3PPF4B53DB4B3.namprd11.prod.outlook.com
 ([fe80::ebac:1089:5b76:b8f4]) by PH3PPF4B53DB4B3.namprd11.prod.outlook.com
 ([fe80::ebac:1089:5b76:b8f4%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 23:04:26 +0000
From: "Bogdan Codres (Wind River)" <bogdan.codres@windriver.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
        Borislav Petkov <bp@alien8.de>,
        Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev,
        Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Bogdan Codres <bogdan.codres@windriver.com>
Subject: [PATCH v3] x86/apic: Do not use virtual wire A on a non-BSP CPU in disconnect_bsp_APIC()
Date: Thu, 24 Dec 2026 01:04:04 +0200
Message-ID: <20261223230405.894532-1-bogdan.codres@windriver.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261223192511.878663-1-bogdan.codres@windriver.com>
References: <20261223192511.878663-1-bogdan.codres@windriver.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0234.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b2::18) To IA3PR11MB9085.namprd11.prod.outlook.com
 (2603:10b6:208:574::6)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PPF4B53DB4B3:EE_|SJ2PR11MB7503:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ea7e298-9c9e-4e1c-bfc8-08df61491680
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|52116014|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261021135927099003|261026121527099003|261021123027099003|10067099003|261009223027099003|3023799007|261022075727099003|261022105027099003|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	P/rIITG23geHSQITNwVVQ6y8vReKH5iEFU2lB07nHTncmjHkDuNTQdqeseapxJORotJTxj2ETacJERoDPW5OLXgqk8GxQCqI69Sc8n7RFrswr5awEd5JjDPCQjVyW34vJdBx1bmJT1VXOQpDMAbNZztewQMPDhrA1tdsaFqDDGP7sIEa4EoIBpq+lis3DHqNLxxnbZ3dNIltQJ2CrI/8TZqCbR7FUveBmrwyKYhdlIOV3zgfp4VuEvWhPjx1aBSWkTo2bUHZ2ompgfwtCqw5+aiHQ0Sxqsxv1CPDNIjx9O/GDuDiKARNeAauXQpz5q9dynR3Pjco52CwN0KkqivYmgXRJlawRTIAkFK5f28ByQfkMbtBXr8wyO2C2ai1v9dAWTxrQ9X3fK3TZFgDeg1fI0/gFDgy/ZqeNsEFqaVmeiXqFvrplGcAkUXRy8yG6Q2U2nqxGAQZdiYedHPtZ4wYTFbjhzfPi31sEVJhWQ1p2oOy8RZNx7K8Azqix+l/cP02c/5VwWtFC+fU1FE9lvfpUB2art2u1JLvD6Oxc0e7YemVESdFJJQRoZ3Q5EfgX0vEXcR3c+Guj0S6JeyzBvin4VyE4D/KVtbNz2BS2C0AjV4s42685sRoIphIo0TsijsulZCT2InWfisSJZYchSsXofDJn4Z3RGmdtpn7YJ4ClefJmxlDDJu49YzrzeXrEk2zvYkJw6dM3CPO5eDv63pPG9o6O2vA/eDKCRWXpoOK0u4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF4B53DB4B3.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(52116014)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261021135927099003)(261026121527099003)(261021123027099003)(10067099003)(261009223027099003)(3023799007)(261022075727099003)(261022105027099003)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qgUhi56BxxBdLKU4w7HNXbSBPzsdgle/P1I3B/YQFJ5Jr5xXI7W0Cgxjev4C?=
 =?us-ascii?Q?dxl7zcMimcW0h/D2Hwqd4SYJOOddSrxbbx9LfXYOstgM18dhUPNRUE5YBVc8?=
 =?us-ascii?Q?hKQYMAozhNsyTkiIbz3Q+KgYw46Pm5ApbTo0/lp0Ek2CI0H6lfzm5BT+REoQ?=
 =?us-ascii?Q?eCqHf29sJsl/ikFtX5pNozisiiDRRuHgueLKHyOD/WQIrXClPwVIopPYO0qE?=
 =?us-ascii?Q?2Wa0oaKX4lQlgTWdpkH/c7hLzaFaYV2FRWSF/7cxTIsHrryVK62QWpM71RqA?=
 =?us-ascii?Q?EVXUl24ndlxcIxuj6qwGCs+1+0fabpsZHiFy2HOPjQO7SDsqJJj4Ipl0Q5nn?=
 =?us-ascii?Q?r66wqXP01cvfkbC+jVmeBjUxQiJuYpp5mvSX02Kj2XkBzVCoaDvDlaiGVvvq?=
 =?us-ascii?Q?KotzW6ozRkKGPEcxIOBSRHZaM9szKtMFedLxHyC1nMMa3qcVBLLJJI+WU9v5?=
 =?us-ascii?Q?rVWvKFlVEVcUr4/raVB62Be+UTAaIsUf6YGkjla72l2xZyIaKEAJnMSm92gv?=
 =?us-ascii?Q?TCN+TkKdbuHNACm/TgXGR0YvdJXPKBz5Rlcq63mYIt2F4EvDJS0IdvXb3c4U?=
 =?us-ascii?Q?v+n1UevC1obKzHlJuf94Bzwth3HWbnDXi2t6gwQx7DtH1O3vdaYCb/hhp55/?=
 =?us-ascii?Q?JpNHE5EkQKqYBpNQSqztAa8aoBu7Iq+AMgmkiMK9tKuHelNRWPW+tQ/cA1+I?=
 =?us-ascii?Q?0xBmi1o3XI9unADH1NsA1EUxG8JA9GIANoidL+uZ7IKw34i1X77WFlrV6+jc?=
 =?us-ascii?Q?2R8u/yf5BSENOWAL3RgJXA1lcJM4dXKWtLY19lEUFyejCV5DZNKUnT7IyFfQ?=
 =?us-ascii?Q?ftGb99a2DTwA5NLSN2pAAFgFolQGt07aTT3/peMXjebnnm5IMw6cTDKdYSlH?=
 =?us-ascii?Q?//qZDbhWrNUuDJ9rpsM0EIuw1h4o0Re1L3LF8wE6Jq5xNRMj/c/SlmX3KDBi?=
 =?us-ascii?Q?N8LWQU6XzeYUWK9lBZS7600mIgrHIOdEqGGc7JglxtmaojGLIOElY4hy9vWP?=
 =?us-ascii?Q?b61bA3NOuV87riw6NhYIhxn7L1o8vr0sut4rHVqpD0vbrCbABuL96YJjapa0?=
 =?us-ascii?Q?GHobfq7i60wBLkw0ghV76nrLxNgel/SZN1/e1EeQ5y26Xm45XgbxM6L7ZPO0?=
 =?us-ascii?Q?+W0MLDK9oyqrU74YO3ph+i32OG+W+0ppbi4aL7QidKhERhuDwQaovKGACJkj?=
 =?us-ascii?Q?NNHBcnq2lOTbZTmnjBmMW4Sg1MOWveOyj4zpisw9DmcFXV0QOWcGHGMOWBwO?=
 =?us-ascii?Q?KM3Cvo61w3IdAoJhhuB5nILK7I/JXU0JrBenSftQx2zHDTF+Rwpl2hZwA5Ba?=
 =?us-ascii?Q?G7gQCKFnTS4TpfMYDxRcL+lckCYGk6N6QK3fOgSIQVca2If5NZz7c4ZlkkN/?=
 =?us-ascii?Q?WgVkl3tBNbWIxKf1oJkQ13ZcXZy3QGvRTtXz4mAbkg9fIT6EeS2MZTA439p+?=
 =?us-ascii?Q?nndPvJMbY3BTxzrraD7ZzYjcLfyO+P4DtF+ilgq87eLkY3brkgeesNLGClnY?=
 =?us-ascii?Q?IorsHPxuT8uWKQxoZ2tJROT36Q0iI9oA03VGxYK2SDOp1lDqo6IJPcCrtb3m?=
 =?us-ascii?Q?PeEMutArlFGQpy2n4eL8SblOLtVK4Ui0FUA1Ppt8dcQ/jzQLKIoBQdLLEwl7?=
 =?us-ascii?Q?khs1kZU43qmcQVX9hUHAQCudPwr0y9w5GzIhLsaRwcvnYWXcrfyedJ8UJaRQ?=
 =?us-ascii?Q?gjUezAXBb28OdtYQN083cQV9DOJMmrm36iwJo/Cv/0mIey6mkQblHxAXF4PZ?=
 =?us-ascii?Q?wgLIwlh1++J6DW6H4JCeS6CMw/uPX1w=3D?=
X-Exchange-RoutingPolicyChecked:
	ah9cTltZh1qdyGTMq0T+95nHbD8E+sOkw24mUJuLnXzxft0TpRw+5bDbIZR8pAeUD60G/Q3xizJT10yFFHg2RgDikeu4PK7HVY2WELzvQsTmlkLxTN2Yz/UtRLq3wbbvboWo6By0GME2/gyrr36L/4IHKZj7Be23I3rfe1jmX9U/mPNfAuxG4onZx3y8wzDxF25k7DFQNWaO9ScdeBBFcoXtCJ2Xi/OfmfY9WE2s3osMkDEx+ObWVabtjJ6kkISs411Jq7obqz9jb9a1hYC3SWo187EoD+9a/2v5GMzWfve1rWoRLAQR3pnHw5wqpOfIePNcMMqcLzz3fYDGbG7Djw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ea7e298-9c9e-4e1c-bfc8-08df61491680
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9085.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 23:04:26.6961
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6zp6nZUTLJn6WuvHWkx8O+0jxhz/UWhUkNsYKjzilRZ/qP05TcabEyyaoHzOsuQlE7scArDQDSJbdBIx3tysNnRSXt95Q2e1x9jmqnIWf94=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7503
X-Proofpoint-GUID: SkTRgNG32fvAsUp6OYBcdXV4iW1U5vUQ
X-Proofpoint-ORIG-GUID: SkTRgNG32fvAsUp6OYBcdXV4iW1U5vUQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4OSBTYWx0ZWRfX9XM74oY/hkpi
 oZZYBmsalYgmrwYYiwaXmzVg5ok2n7HLVCxE1/zVxtik7EMFasOFvDtsQd+IeRvamqxTuTVI1FQ
 NT2IWcYhaKZbeLAdMgdrMLl3F2cR2NjU6muzFIXIt29t+vk1H4tzJF4R8mDo7e/M9JlM2tGkNl2
 U5JKHeVRfAkVfFiOOwYO/T5sAalyX8ZUlhr//2hqdpdJS9Ko4Gg6cU/ztPWeKOOl2ay4H+KpYFN
 yRDbUB2+R3zqXdDGYMtpx1SDctwszRNaugUqADkJpgXZcy4z9surNMiMXmwN9lOk4BVyAlBax1v
 Fu8m0FWkjZf4DcKXfWXYHQNZ/JxdZvUCqGaWQH89R5hqiHxva1Gpwy+HaLJZUVIREYZMENj91Yk
 2are+0qe8BOPmcihVt2xoWxO92TSFvHbH4zpoMCYgxfcE95a0GmUv8U631Zrm1i6SVu32L718ZD
 J7YvKs0MG+gtOtpIUjg==
X-Authority-Analysis: v=2.4 cv=e9aT2qp/ c=1 sm=1 tr=0 ts=6b2c5380 cx=c_pps
 a=0TjXLQglyxsLlDBGQ9rQow==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8
 a=j26eCRmKJGjmFgG98XAA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4OSBTYWx0ZWRfX1op5NPd0WHGv
 oV5JydH1g2n4PPoIvT+nMXcnX63fjEy56msumP7y9aEXztg85C3NMbiG8FqsMfwM8Mg5Geqk46P
 QSC82hTIiVYK4Aq3trSq9ffat8fwJX3BdaIu7Plbi+hRWDwLeEjR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230089

From: Bogdan Codres <bogdan.codres@windriver.com>

disconnect_bsp_APIC() is called by restore_boot_irq_mode() in the crash,
reboot and kexec paths, either from native_restore_boot_irq_mode() or,
with interrupt remapping, from irq_remapping_restore_boot_irq_mode(). It
runs on whichever CPU runs that path. For virtual wire A, which wires
the 8259A to LINT0 and is what the interrupt remapping case and the
native case without an IO-APIC pin for the 8259A use, it software-enables
the local APIC again and unmasks LINT0 as ExtINT. That only makes sense
on the BSP.

After a crash on a CPU which is not the BSP, the kdump kernel is entered
on that CPU with its local APIC enabled. The devices of the crashed
kernel are still running, and with interrupt remapping the capture
kernel inherits the old remapping table, so their MSIs are delivered to
the capture kernel as fixed interrupts before it has set up the local
APIC. Vectors 0x30-0x3f are mapped to the legacy 8259A at that point.
Its handler, mask_and_ack_8259A(), only acknowledges the 8259A and never
the local APIC. A device vector in that range therefore stays in the
ISR, and it blocks the timer vector 0x30 which check_timer() uses.

On a Dell PowerEdge R760 (Sapphire Rapids, x2APIC, VT-d interrupt
remapping, kdump command line "reset_devices nr_cpus=1 irqpoll") this
makes the capture kernel panic when the crash happens on logical CPU 64,
the SMT sibling of the BSP (APIC ID 1, the capture kernel reports "Boot
CPU APIC ID not the first enumerated APIC ID: 1 != 0"):

  spurious 8259A interrupt: IRQ15
  spurious 8259A interrupt: IRQ14
  APIC: Stale ISR: ...
  ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
  Kernel panic - not syncing: timer doesn't work through
  Interrupt-remapped IO-APIC

The vectors left in the ISR (0x31, 0x3b, 0x3e) belong to Intel ice
network queue interrupts which the crashed kernel had on that CPU.
Whether a crash on CPU 64 fails depends on which device vectors that CPU
holds in the range 0x30-0x3f and on timing.

Do nothing in disconnect_bsp_APIC() on a CPU which is not the BSP when
virtual wire A is requested, and leave its local APIC as lapic_shutdown()
left it. Virtual wire B, which routes the 8259A through the IO-APIC to
the calling CPU, needs the local APIC of that CPU enabled to take the
ExtINT, so it is not changed.

The BSP is identified with the BSP flag in MSR_IA32_APICBASE, the flag
check_for_real_bsp() uses, so this also holds when the crashing kernel
is itself a kexec'ed kernel booted on a CPU other than CPU 0. If the CPU
has no such MSR or it cannot be read, keep the previous behaviour. The
32-bit PIC mode (IMCR) path is not changed, as it does not depend on the
CPU.

This does not change crashes on the BSP itself. There the local APIC
has to stay enabled for virtual wire mode.

Testing: on a Dell PowerEdge R760 with a 6.18.59 PREEMPT_RT kernel, a
crash (sysrq-c) on logical CPU 64 made the capture kernel panic in 8 out
of 8 attempts in one IRQ layout before this change. Skipping the restore
on non-BSP CPUs with an ftrace redirect saved a vmcore in 4 out of 4
attempts on the same kernel. With the previous version of this patch
applied to 6.18.59 the capture kernel booted and saved its dump in 4 out
of 4 crashes on CPU 64, and also in crashes on CPUs 0, 1, 16, 65 and 127.
A kexec and a reboot worked. This machine uses interrupt remapping, so
it only runs the virtual wire A path, which is the same in this version.
In the vmcore of one of the CPU 64 runs, that CPU held 15 device
interrupt vectors in the range 0x30-0x3f. The IRQ layout of the kernel
used for these runs differs from the one that failed, and the kernel
without the patch was not run on it. The patch was only compile tested on
current master (v7.5-rc1+), for x86_64 and i386. The virtual wire B path
and AMD hardware were not tested, and neither was a virtual machine.

Fixes: 650927ef8ab1 ("[PATCH] kexec: x86: resture apic virtual wire mode on shutdown")
Fixes: 208fb93162d5 ("[PATCH] kexec: x86_64: restore apic virtual wire mode on shutdown")
Assisted-by: Kiro:claude-sonnet-5.5
Signed-off-by: Bogdan Codres <bogdan.codres@windriver.com>
---

Changes in v3 (v2: <20261223192511.878663-1-bogdan.codres@windriver.com>):
- The early return in disconnect_bsp_APIC() now only applies to virtual
  wire A (virt_wire_setup == 0). Virtual wire B routes the 8259A through
  the IO-APIC to the calling CPU and needs its local APIC enabled to
  take the ExtINT, so it keeps working on any CPU. v2 would have broken
  that on systems without interrupt remapping. The behaviour on the
  system I tested, which uses interrupt remapping and so virtual wire A,
  is the same as in v2.
- Fixes: now points to 650927ef8ab1 and 208fb93162d5, which introduced
  the virtual wire code in disconnect_bsp_APIC(). 7c6d9f9785d1 only
  switched the interrupt remapping case to virtual wire A.
- Subject and commit message adjusted for the above.

Changes in v2 (v1: <20261223105808.826663-1-bogdan.codres@windriver.com>):
- The check moved from the interrupt remapping hook into
  disconnect_bsp_APIC(), so the BSP test is not in drivers/iommu/.
- Corrected the explanation: the stale ISR vector comes from device MSIs
  taken as fixed interrupts, not from an 8259A request delivered over
  LINT0.

Open questions:
- On the BSP the local APIC has to stay enabled for virtual wire mode.
  vector_configure_legacy() releases the unused legacy vectors there, so
  a crash on the BSP could in principle hit the same problem if a device
  vector in 0x30-0x3f fires early. I did not see it in 8 crashes on
  CPU 0. Would you rather have this handled in the capture kernel, for
  example by acknowledging the local APIC from mask_and_ack_8259A() when
  it is enabled?
- Without interrupt remapping (virtual wire B) a crash on a non-BSP CPU
  still enables the local APIC of that CPU, so it can in principle see
  the same problem. I have not tested that case.

 arch/x86/kernel/apic/apic.c | 38 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/apic/apic.c b/arch/x86/kernel/apic/apic.c
index a2e9010e6412..b0969c8e5714 100644
--- a/arch/x86/kernel/apic/apic.c
+++ b/arch/x86/kernel/apic/apic.c
@@ -2256,12 +2256,30 @@ static void __init connect_bsp_APIC(void)
 #endif
 }
 
+/*
+ * Check the BSP flag in MSR_IA32_APICBASE of the calling CPU. If the CPU has
+ * no such MSR or it cannot be read, assume that this is the BSP.
+ */
+static bool apic_cpu_is_bsp(void)
+{
+	u64 apicbase;
+
+	if (boot_cpu_data.x86 < 6)
+		return true;
+
+	if (rdmsrq_safe(MSR_IA32_APICBASE, &apicbase))
+		return true;
+
+	return apicbase & MSR_IA32_APICBASE_BSP;
+}
+
 /**
  * disconnect_bsp_APIC - detach the APIC from the interrupt system
  * @virt_wire_setup:	indicates, whether virtual wire mode is selected
  *
  * Virtual wire mode is necessary to deliver legacy interrupts even when the
- * APIC is disabled.
+ * APIC is disabled. Virtual wire A connects the 8259A to LINT0, which only
+ * makes sense on the BSP, so this does nothing on any other CPU in that case.
  */
 void disconnect_bsp_APIC(int virt_wire_setup)
 {
@@ -2281,6 +2299,24 @@ void disconnect_bsp_APIC(int virt_wire_setup)
 	}
 #endif
 
+	/*
+	 * This is called on whichever CPU runs the crash, reboot or kexec
+	 * path. Virtual wire A wires the 8259A to LINT0 of the BSP. Do not
+	 * software-enable the local APIC of a CPU which is not the BSP for it.
+	 * The devices of the old kernel may still raise interrupts, and the
+	 * next kernel, entered on this CPU, would take them before it has set
+	 * up its local APIC. The vectors 0x30-0x3f are handled as legacy 8259A
+	 * interrupts at that point, which never EOI the local APIC, so a
+	 * vector in that range stays in service and blocks the timer vector
+	 * 0x30.
+	 *
+	 * Virtual wire B routes the 8259A through the IO-APIC to the calling
+	 * CPU, which needs its local APIC enabled to take the ExtINT. Keep that
+	 * working on any CPU.
+	 */
+	if (!virt_wire_setup && !apic_cpu_is_bsp())
+		return;
+
 	/* Go back to Virtual Wire compatibility mode */
 
 	/* For the spurious interrupt use vector F, and enable it */
-- 
2.51.0

