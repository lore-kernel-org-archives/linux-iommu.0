Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798053981;
	b=iYT4Rh2Ogl0V9K4ihEZj3k+PyNpy8s9Zd3e6ypR8txCtePL2RX3ef//hXDhZYM32ac76
	 Oqlw1UH0c+gNBchQeEGC3zbyVbqYtIPHq0lGgTB71kp5e+YYqEO6kgQe9HKb2JvGbDMV3
	 iaueEwHdB0jzjgD3OwhnrJFMFK8SbyofKy47P0JzY3cehcCAg3beL3P1vqAr9j1bU6Mxv
	 qgY30HNC7prHcFpYh0i8pcD+JZr70K7fGWnZDV0PkzTQWFWglg1Pkh/ZddjqZC19DM74w
	 /J5TQ70XsSyMexbWIvbVbiWXQHOIU74k/HWCKD6vvOnu8Oq7GFr0HE6IBw4iP2GpqLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053981;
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
	bh=EHIH6gYbG0y1OYMiRqkOnAHYiOJO9gkpyAMzEc0GhbE=;
	b=ZBRAa9ee1gE1KjnOx8L6ZOwkSG3UNOzMlgq/NcaBKBVbItvodSjS/vBs4QYd3J4+ridN
	 mCLNurvqKWX0gnQ6gsn4+aNKNBkAx4JeJSRExn7n3Dq8pVDKg/qOBLem9T/V+in24NSYX
	 hcnHyGDDqtc9WF39rd6OcJK5dmPrbnj6ZN+sx8o9w/OeI8WoaC+Fed4Q0Tqg2frtCaNHg
	 ILyqAtbyyvgI06QZuRskxpk9WhBHoFbh1mN3qkd6JWpDjtfrmQLpSvzAdZX3P5ErzTb2B
	 Yu0n+uCgqE2/IKPMtKZ7dr0if1ue5fSuFXNCFdrGhVsT2jiySRWaM3/712VlAu7D4LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=egIwWeq4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5CA606A31A
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 19:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=egIwWeq4
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJNHCj261324;
	Wed, 23 Dec 2026 11:25:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=EHIH6gYbG0y1OYMiRqkOnAHYiOJO9gkpyAMzEc0GhbE=; b=
	egIwWeq4n3XEm6AnP/H83twwUmwgr/B6ESSRGP077MAMJBqoHIXeMCDWhCxVpbDY
	vyx7tcDIKtXZcIU0obsl476ZsC4AtPGa1pH+oIfLFfts1CQ9F5sPQOUeXBGycCMd
	LGA9WS/erwIba2hnLF/KEU78i47SWfEtNvUj5TN049pl9SsNVPk1XYJyI+RcuNLj
	p1ek3TXG/XN+J2iSC79fp5+kdyiwik1M2B+1r1+Uz+N+RvHks6/Vf8QsIVxnm5i0
	9z58yNTMUJ2owbSQelPIY7LktFNeuwt8EJLD8r64kA5glQdkUoTD5oPoDehqxbSO
	SQ+r2aj4GUADhSFpkE0G7Q==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020097.outbound.protection.outlook.com [52.101.201.97])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jntajmt5s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 11:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ycwa71NLYsUVuyaawk7o9c4EpVdojSHfWfiRhhfyhKpJ11czUFCS38U3Z7092tK7PD/VwDaGecJ4iN2qlZTnN6ahaCj0i/RJ3UPcNqiWy/WvObGRcYOh/qWkSXq4SgIHWhCj7vpyVvDtP4eNAOYGNFwqfcikOmyBcY/EO0nmCtRC/COOD+MHxFvieeOxTibt+MlTcfrjEk+gpNR5TFxCEHrdV9G4z6H3/JunPQQX47tGWwr6kpJRUwkX+LIonNWWZMAS3D/z9PyyekuFlB/wlQLTymjSwYdaveOTh93u2tqP6/4D9E0ffepf+XSFh6QS9kCTnI2sK/Nlt1dbEOBYkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EHIH6gYbG0y1OYMiRqkOnAHYiOJO9gkpyAMzEc0GhbE=;
 b=vpNCOEIUx3Mv1QXTXq6mF8MNI902vMK5nrexyXhBogysmkpHvJ4deqfp5CmmeWyxXVhmA/2rwpI1XrziGF9s/w85LjUAmU/LFU39WPZFq0Ixccf/HZFQfmF66QFsl7cEX9+o1p+twzA9LMwhB7nc+p4X8NiB0ZwOes9olhmgFjiiM5blV3jPS6QL4Tyqf9YNi7oZwSc4MSOqjaXM4yFief8uRb+FuGy/ZhvMmdltd1KkzAFcV9HbMGiVQQkct6kdRmOdV33Dh3cS18z47NGHPDiRoYrCWfaaqQsyuyeshSt7sWjE2LqL2CTq27M8GRrXCFai4lWDe1GYeAo+z3qztw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA3PR11MB9085.namprd11.prod.outlook.com (2603:10b6:208:574::6)
 by SA1PR11MB7063.namprd11.prod.outlook.com (2603:10b6:806:2b5::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 19:25:34 +0000
Received: from IA3PR11MB9085.namprd11.prod.outlook.com
 ([fe80::1be4:e0b:936f:78df]) by IA3PR11MB9085.namprd11.prod.outlook.com
 ([fe80::1be4:e0b:936f:78df%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 19:25:33 +0000
From: "Bogdan Codres (Wind River)" <bogdan.codres@windriver.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
        Borislav Petkov <bp@alien8.de>,
        Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev,
        Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Bogdan Codres <bogdan.codres@windriver.com>
Subject: [PATCH v2] x86/apic: Do not re-enable the local APIC of a non-BSP CPU in disconnect_bsp_APIC()
Date: Wed, 23 Dec 2026 21:25:11 +0200
Message-ID: <20261223192511.878663-1-bogdan.codres@windriver.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261223105808.826663-1-bogdan.codres@windriver.com>
References: <20261223105808.826663-1-bogdan.codres@windriver.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0087.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9b::6) To IA3PR11MB9085.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9085:EE_|SA1PR11MB7063:EE_
X-MS-Office365-Filtering-Correlation-Id: d39337a0-19e4-431a-efbc-08df612a838f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|52116014|7416014|366016|5023799004|11063799006|56012099006|38350700014|18002099003|22082099003|6133799003|10067099003|3023799007|261021123027099003|261009223027099003|261022075727099003|261021135927099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261022115727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	0hLb7XJ+N+brZhh5rR3tArqfBYyogfrGQAB5cv8aD4jhQINIslOIkqntuJyuY9bosfBFRDgXbYXrSmdbsFAzD9gcl+Tmtj3pXS6l0WQ5RMBhob3HKTQ6cXUARUHoDYXmV1Uz8aiT60viEXaULtVN7wMatOfeHl5JSkKW/RW1mM1d8UTjX57TMXjZ91H7qN0t903pAQ6pAswS0NcwO6fndkfIqA3g2U6bW8Lu3VObLPpy2Q4O3gVZZKFV5q4y4q1GOO5rl6wZ7ULmqCxHxetFUcSIf3KwAzde6dKUf4xAgDLtQ00rmGjD1zGngCU4BJkWwfQynOzWXXpHSTr/4UlBTBYKLTLFtsCJ7NcJ9f4FqyBcWloDpP1t6euoBS13wZZlm50DJJworVPFm6nfVFAVlssk5V4UHW4da/laVbJDFbRInAXlz9lZDdxuMVyufexu0TKk6QiQByXM/RPIR6TbcfdzUBD9tGJMMxs2mU7c67pXpHijWtYjOsRLgwq0+KQr/tXP7PblwBBRCdJNOfKd5ILVnxIEUw3xBCIU4KuRrj+50KVWHZ3ICyt58+aFP0lwtBXFAC17cyk98Wd/7pepdZPj868rOF8kZDzfuefAu+mOcw93llhC2UG8lQ+M3m7S8KYTWwy3jNPBTBBC6DzEa5r/gghPWDNldmK5A0FET5yZuReEiKM51FKmZwFi2gKBj9x7ycG2vMAVeJkLquA+WR334WEVz3kQZq4OpjWCJ6Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9085.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(52116014)(7416014)(366016)(5023799004)(11063799006)(56012099006)(38350700014)(18002099003)(22082099003)(6133799003)(10067099003)(3023799007)(261021123027099003)(261009223027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022115727099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zns4C4wNiIaNwMSim1WF+iKKjfujHfaPOr7jXpNQAzbNkbaOEAUmA1jROax5?=
 =?us-ascii?Q?fmLqcmdtMq3s3ng72htsLhgjAA75MTtZDuDTjXt8X8/IgaiobE6H2GR0eV4+?=
 =?us-ascii?Q?xZwQKcwujaYC2feWwUTeESiOzuO9lmdbjuJGFQI6VX5KXXZNCyEvDwiBQPlh?=
 =?us-ascii?Q?zznAeAuzrUvleBxwAStsMe3G6dm9vc8hvW+XDDp9M1ZFH8agFWKSG1Z02ClO?=
 =?us-ascii?Q?vP8KoXmn1ejKZKmoVxECJbWAy0Xd3HiCwMnVLprkWVZHKE724GZk9dbAAYuY?=
 =?us-ascii?Q?3FpJdSFijWvVV1BJBwSwafVrQUpSyXXb+D1suNHSOVO8fyWJ0BFsOZ1TDMoI?=
 =?us-ascii?Q?3BjvxKXcvw3VXrkwlg1omPsKXe/D44F82nUO3lIf9g2CTy4Rc0mOGpebztp3?=
 =?us-ascii?Q?JfWmLMoaQcCmnEo/1dBXow41jZKRk+anRe+bFB2vavFn+CXszzs2hyhoi+tt?=
 =?us-ascii?Q?xiVUCx86YCUgs0P1KXkIpv+cBoj+FuW3PHhaG9dLM/TfLycTc2hQxSY7nbH/?=
 =?us-ascii?Q?h7EosjDSm+CL3cbUKkwgsF/nK6nVJQLNCzMVo2bHX3D9QCjilcs7WdxRQJbY?=
 =?us-ascii?Q?UcN33Rv6R7NCJZUh6GMD4T1AFPKdPaM3MtUYhIEov09mz694YknGfz/m9TPw?=
 =?us-ascii?Q?eyzt02xnlUvoubRN6W2sO7pEZVPMNnuMfgzBmF1HmPzFvd00Bt6HCLx9SHPO?=
 =?us-ascii?Q?UOZMWWtartVbON5rhvLF3pIf6oJg8Q1PZfPIeCEI4aUMe0vU4jaPx8hb8Lwq?=
 =?us-ascii?Q?l0bYmgYAIjqFb2M48kXiCfFhW2p7LmV40IHyH9JTFY4tuvA0QQSHA1Gn6pd+?=
 =?us-ascii?Q?womztuZWLRhbnhu4xw3gWYeNQZ0ET16eqn+chcLWKcAaX5q+OL4D0j0ZZn3S?=
 =?us-ascii?Q?TfMDnlO09/3bTySx2ZqvTT3XVp8XZl4+DISgcfCBq3A0DRFxCM9XHWc92WlB?=
 =?us-ascii?Q?bhVa16i0GV7KHMCx6c63k2msGmoqlFObQ9FbfWkE7HiDX0vw3aiuufvbhcoW?=
 =?us-ascii?Q?nyweOyEnbKcgNI52GmBpPcapzN0dGL2fHzIxWOsg4SzRIY/r+dYqW4VdAM+A?=
 =?us-ascii?Q?/d/eyza0lNf4Prx7RMIowzKibU4mCFPyqxvyhgGaIto8L2pHlH/RryFQE2uq?=
 =?us-ascii?Q?NaeGAWzxMAcWIPJQfTQ2kciQxbKWRr1XFHacK4ShNkoGTQGK/z2344wb+cch?=
 =?us-ascii?Q?GUBtNqORAelXyQLIMoLbtTugLEw8iEJZZrlxGiRZqGyW+6C20WULAV3o6c2A?=
 =?us-ascii?Q?V7lb2ZQeBPneY/skjoOoQ6X3fuDPoHCW8b31DJZXPdsRuiar5bnrkpQZIhET?=
 =?us-ascii?Q?tkWO/QdZfsbLLAg8wuZiUGreua6iWHWpReoEUH7YG+WqrboMValQvyis3wex?=
 =?us-ascii?Q?ys1al5XtzTqii4s9OSDVn16u612ENqxDtkMaSE7Bix97RsfFdK4xn5fYSRxD?=
 =?us-ascii?Q?tqGiofjaPOAwFxxDSj4fQPzQTjafQ4rM789boMiC1gjGVWUyIiBlCd/VMSF+?=
 =?us-ascii?Q?idRdQunOgELF8EC9whuffqrrxp0QfF4s632q5wtnuMMxgqkB2a3ZQVjH/bRJ?=
 =?us-ascii?Q?MYbSnfKDUavltzZmgy4O/7IbAKoqW9Z+K/t8GzS4UsZoAM4WVM5SYMKwETCs?=
 =?us-ascii?Q?Qv+IAQi0JvhxQ6qLJygAODpOtUr0Rn9iddkxftfSh2O0YFBDQa4SxWmGKcS7?=
 =?us-ascii?Q?D311ob8HbclQYTdZzJMbQNqQVk+K9MIuRSG3B36Ic+0AtPlESi8EfCMvbqDs?=
 =?us-ascii?Q?Hp204Cuf6m5NPFszAMJV7S/b+r01CB8=3D?=
X-Exchange-RoutingPolicyChecked:
	Qq3WNzG9GnwWskDMABQ6sPNM9xLHbZquxk7QztIVReGxbjuVzFl2fdoo46Alet57Odgjt4n8J58YICbEwAOrvgcJ0wH0YAa0MdLzulkiYfAFLWuJ76j3K6wrVm5Y7cTLQ13FXRGqzec4ozeGPSmARV+rghAtniufMtcUphD3eIZA2XO20XjsVBc+y7Ad5UuUTYgeHRDRSs40oE4nj/2OvPo27kujeJUxHFqh5J+eUKaq2L0CRNUhQwn74w4cPkc2k7R6Sf7KIb9jhcL4NRE+0adwmrEre8bCDmq2EeZYRwpXRilJElwGPqfjZZJ2iIPG23O5zEXK5zBbwAk/a9hyhw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d39337a0-19e4-431a-efbc-08df612a838f
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9085.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 19:25:33.6473
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: subPUKUo0x1wlE3b4REU0VITo8so55hhoFwxaUR/9NaG1JywaOg1g5x71D7OwolUZ37xDj7kzGGw4iFjabI0FWq+LHjgicNc7bMhcmSDoa0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB7063
X-Proofpoint-GUID: w4NMpAa9HH5YH1AcZr3IS9BTVGzuihVB
X-Proofpoint-ORIG-GUID: w4NMpAa9HH5YH1AcZr3IS9BTVGzuihVB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX+oic61u3GNsj
 qkOEmJXetJD66EkjEB900AU2kVs+M87emfwjjzwHNxRTNf8ElUGaC48QZbjhbsRk5yJ4JhrSXr7
 eDhxeAcShZwMBdxx93eh/HuWOTY979BITfac5HT5g+FGv5O9VrPNoZea8DMQ2J/yHps+1ck1jbz
 kp+cr6vHaFbRD6Kmtah8qutm2a/QbknuxJ2oVcC0Z8FPRVtnjmRIVWlXXyJRBAJrSqtZMhjvu/l
 kzAnjqWmlfAbb7jHGbnylc0Utvxv/7A8U4zOtpNoZMxv0x7zie63lBLvIMlDawQHkHptB/HnSGt
 xcixQMXq5ZPcGOcvDBjUhrbe0dOFkj9P7G+O2ruZq6/Br5y/Mtm3DBPPQhz7GhEew8MIdiiSAnE
 8MX5uJSN7aN4xr6ntGaUM4z96hoZ6vDxpdItC+hej8TBIAiDO9M9cYc6mHwMANRrrFGCtjPWRte
 SWDW8kWQOS6DN73GezQ==
X-Authority-Analysis: v=2.4 cv=e9aT2qp/ c=1 sm=1 tr=0 ts=6b2c2031 cx=c_pps
 a=dY44fPPHiqsl/jBMM45sDQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=JKIiRFO0q7IyjfY-:21 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22
 a=t7CeM3EgAAAA:8 a=K-yzFZfYM8xirUHMvtYA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX0g5Weiy2ua0Z
 /raIZBGcStHfa+6GdWt+cLT37JQRW5lwCZk7uFABMHgxY1X/0MVxBl2w+GKHZqCWyh55lC0B3H6
 NNK/nGu1uxdcfuRIh372R7mu0SnAgxYioPNQJ6pdUPFivDJdeEAR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230075

From: Bogdan Codres <bogdan.codres@windriver.com>

disconnect_bsp_APIC() is called by restore_boot_irq_mode() in the crash,
reboot and kexec paths, either from native_restore_boot_irq_mode() or,
with interrupt remapping, from irq_remapping_restore_boot_irq_mode(). It
runs on whichever CPU runs that path. It software-enables the local APIC
again and sets up LINT0 and LINT1 for virtual wire mode, which only
makes sense on the BSP.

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

Do nothing in disconnect_bsp_APIC() on a CPU which is not the BSP, and
leave its local APIC as lapic_shutdown() left it. The BSP is identified
with the BSP flag in MSR_IA32_APICBASE, the flag check_for_real_bsp()
uses, so this also holds when the crashing kernel is itself a kexec'ed
kernel booted on a CPU other than CPU 0. If the CPU has no such MSR or
it cannot be read, keep the previous behaviour. The 32-bit PIC mode
(IMCR) path is not changed, as it does not depend on the CPU.

This does not change crashes on the BSP itself. There the local APIC
has to stay enabled for virtual wire mode.

Testing: on a Dell PowerEdge R760 with a 6.18.59 PREEMPT_RT kernel, a
crash (sysrq-c) on logical CPU 64 made the capture kernel panic in 8 out
of 8 attempts in one IRQ layout before this change. Skipping the restore
on non-BSP CPUs with an ftrace redirect saved a vmcore in 4 out of 4
attempts on the same kernel. With this patch applied to 6.18.59 the
capture kernel booted and saved its dump in 4 out of 4 crashes on CPU 64,
and also in crashes on CPUs 0, 1, 16, 65 and 127. A kexec and a reboot
worked. In the vmcore of one of the CPU 64 runs, that CPU held 15 device
interrupt vectors in the range 0x30-0x3f. The IRQ layout of the kernel
used for these runs differs from the one that failed, and the kernel
without the patch was not run on it. The patch was only compile tested on
current master (v7.5-rc1+), for x86_64 and i386, and not tested on AMD
hardware or in a virtual machine.

Fixes: 7c6d9f9785d1 ("x86, x2apic: use virtual wire A mode in disable_IO_APIC() with interrupt-remapping")
Assisted-by: Kiro:claude-sonnet-5.5
Signed-off-by: Bogdan Codres <bogdan.codres@windriver.com>
---

Changes in v2 (v1: <20261223105808.826663-1-bogdan.codres@windriver.com>):
- The check is now in disconnect_bsp_APIC() instead of the interrupt
  remapping hook, so native_restore_boot_irq_mode() is covered too and
  the BSP test is no longer in drivers/iommu/. The 32-bit PIC mode
  (IMCR) path is not changed. The subject changes from "iommu/irq_remapping"
  to "x86/apic" and the recipients with it.
- The explanation in the commit message was wrong in v1. The stale ISR
  vector does not come from an 8259A request delivered over LINT0. In
  the vmcores of the failing crashes the vectors left in the ISR (0x31,
  0x3b, 0x3e on CPU 64) belong to Intel ice queue interrupts. They are
  device MSIs taken as fixed interrupts once the local APIC is enabled
  again, in a range that the capture kernel has mapped to the 8259A.
  Thanks to the automated review of v1 for pointing this out.
- Added Fixes: 7c6d9f9785d1 and the Testing paragraph.

Open questions:
- On the BSP the local APIC has to stay enabled for virtual wire mode.
  vector_configure_legacy() releases the unused legacy vectors there, so
  a crash on the BSP could in principle hit the same problem if a device
  vector in 0x30-0x3f fires early. I did not see it in 8 crashes on
  CPU 0. Would you rather have this handled in the capture kernel, for
  example by acknowledging the local APIC from mask_and_ack_8259A() when
  it is enabled?
- A kernel without this patch was not run on the image used for the
  tests of v2, as the IRQ layout changed with it. The numbers above come
  from the earlier image and from the vmcore described in the commit
  message. I can run more tests on this hardware.

 arch/x86/kernel/apic/apic.c | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/apic/apic.c b/arch/x86/kernel/apic/apic.c
index a2e9010e6412..5b824bcd864e 100644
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
+ * APIC is disabled. It only makes sense on the BSP, so this does nothing on
+ * any other CPU.
  */
 void disconnect_bsp_APIC(int virt_wire_setup)
 {
@@ -2281,6 +2299,19 @@ void disconnect_bsp_APIC(int virt_wire_setup)
 	}
 #endif
 
+	/*
+	 * This is called on whichever CPU runs the crash, reboot or kexec
+	 * path. Do not software-enable the local APIC of a CPU which is not
+	 * the BSP. The devices of the old kernel may still raise interrupts,
+	 * and the next kernel, entered on this CPU, would take them before it
+	 * has set up its local APIC. The vectors 0x30-0x3f are handled as
+	 * legacy 8259A interrupts at that point, which never EOI the local
+	 * APIC, so a vector in that range stays in service and blocks the
+	 * timer vector 0x30.
+	 */
+	if (!apic_cpu_is_bsp())
+		return;
+
 	/* Go back to Virtual Wire compatibility mode */
 
 	/* For the spurious interrupt use vector F, and enable it */
-- 
2.51.0

