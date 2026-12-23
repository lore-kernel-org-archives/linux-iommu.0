Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.178.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798023571;
	b=NX7vlqodyrrJrDzzoYp0zZ+q+Juxt4iCKrlRE/JSRWaTKhiH1T6zn340cskI8FNYGcvz
	 szR6U+YiwrbUcIVB2V7RgFdAajkF3ZvOqGpUzMPmLQv7jXN2R+oQtUof30YVdgxViaMQg
	 DRJOE4rs+ZwF17HHMUmzKgUPi+Z1656hz6ag4UZXCPeDCR5MLvsSPncb5ttxae5hgNfT2
	 ekGHIZf3aXCp4sErK5z4gpNTg7XhvyjV12y6wMOuvrIzX8y01BZ1awiiVpdeUChyV+G7Z
	 7g3EFyYZqFa+pNfq9TANs9AIHUWqWmc4eE9Pe2q/vL7+90hbA5uULaVmzQUfereWaLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yqaZwiv1966HsXQL40qkX3fbolBO9bsPxD1Oto8QltU=;
	b=lgbhk5hQIe4cFF5rYUe0PSf51oupLBBpQMlTFLfn0tPySzp2YJdO2IkwiwsCDIM0F46h
	 MaEUQDAhDmBXTUpTMkiv1Zetox6REsTzJ5xf0S3G5PNXWyUEX3GI5bXkuq1WMkmJOwoNP
	 sMCKws/+D7m2tgC4e77CvjTnlYAt2NWZTPsjoKbIwJ28qhmhl98fimAQw5CDTxBUJjnBc
	 PFupDqEDwHG96/Ki9MX+OWLL6YLDVW5gxC2FghcsQweaUPK1vtXSUmYumkPuEvkaaIedG
	 maS0oZD7JCtuczSr74Ran1ocWH+smc3zNR5BLmqsu/X4zvs97JQZt6f5p+66mpMXpbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=piGbZUIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.178.238
Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4983E606A31A
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 10:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4983E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=piGbZUIM
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN8T5lG3172362;
	Wed, 23 Dec 2026 10:58:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=yqaZwiv19
	66HsXQL40qkX3fbolBO9bsPxD1Oto8QltU=; b=piGbZUIMjXN5e5CLQlIgzyYP7
	eEXpAhsQZZZZw5522QVZxkCaLg0p02AiDQE5hSamAX7ew2piwxmteh38gQb2Wl/p
	u8hMdmLAjwtSRjEU8BEEYMNAfL+XH/SC6/XzPmMkrQIbCHsCMLDolnKUngIZd7Ci
	iN23AU19Oq3oJWVrE1aNfgzZlmQppi0ReZWjJ+qIoqBBg0Zo/rXkM2xKf1pL4n9A
	vwjX0ZGoBrqapec1FSoak6bkW1vkM70NqSwIJ0WxsMoJxxUULIgjdcNfFsB4EMA5
	nn/voQd+pRq0JZ5ml6rJHea3IvkzLbP+326aTvs3MwuBn7c/aBAv3JPKDWJTw==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11021111.outbound.protection.outlook.com [52.101.62.111])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jnf4ympfw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 10:58:50 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qrH2iuh3oNps2u6E7hpTsLjWDTpK9Z2ehlFHR/ieXkSQkxeQtOa7R+A1JjkoW9VuRBw1MhxqfBxtNryhLC5Mtl6icHUB6p3HilKLBUi9GLYuVgOEKH6jpQJ03uCnbkWqGdEWEldg8lB5wzvfvK71bKKeU+FEk+PWyaoAQxIdLG0PLj0k1Kt0huowEkKHwjs8jPE5pLiJtw4WtfdX3+CvghbEFUUQFUDQHeBzxzeveloX1KxAcYTxOPz/2AVT+JhRRveVwvxAF2eNYa2STINneUqOo0KnYw00MWsTN0wCNIz4OAthsjpbU2kuQyk5Z0dvesVWU1iPQQXYxegkAmXxJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yqaZwiv1966HsXQL40qkX3fbolBO9bsPxD1Oto8QltU=;
 b=L9AnYKoVMIYy5NdqffZ4PXxXnyoEDq/N/l23Je3r7mqpx2J635OjZCEhEQWzEeceht/I5om/m9+rTpCIZeb2hDyryhRhydaqJTNszQnjYcrskFE2kzM5jUXvurFy1hVUJAV7xE4qfbuCqKSYNPhfNzA2CrHQu9YMB9CTgCZlz9ummTIYkDjke2hY+IrUa3rua6ytGvAqxyJ3N5oUaxjkSFFKUgYgh5AyeYax9H1dJaHcy0cJmrcpo4dv0eUgGp+y2XMLt2+Zl7LUoFvK4bs1b5278Ad5W7cjsXTpE9BYy0LJb5Kbh+PGzQKUOw5fNIhSJUwQcW2C1XVOk5kyRjicAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA3PR11MB9085.namprd11.prod.outlook.com (2603:10b6:208:574::6)
 by DS0PR11MB6327.namprd11.prod.outlook.com (2603:10b6:8:d1::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 10:58:42 +0000
Received: from IA3PR11MB9085.namprd11.prod.outlook.com
 ([fe80::1be4:e0b:936f:78df]) by IA3PR11MB9085.namprd11.prod.outlook.com
 ([fe80::1be4:e0b:936f:78df%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 10:58:42 +0000
From: "Bogdan Codres (Wind River)" <bogdan.codres@windriver.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev
Cc: x86@kernel.org, Thomas Gleixner <tglx@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Bogdan Codres <bogdan.codres@windriver.com>
Subject: [PATCH] iommu/irq_remapping: Do not enable virtual wire A on a non-BSP CPU
Date: Wed, 23 Dec 2026 12:58:08 +0200
Message-ID: <20261223105808.826663-1-bogdan.codres@windriver.com>
X-Mailer: git-send-email 2.51.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR5P281CA0013.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f2::6) To IA3PR11MB9085.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9085:EE_|DS0PR11MB6327:EE_
X-MS-Office365-Filtering-Correlation-Id: 59992e3e-4bb0-4bf8-b71c-08df60e3b4d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|7416014|376014|1800799024|366016|23010399003|18002099003|38350700014|10067099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|261021135927099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|261028144727099003|6133799003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Aym/hNBT2kssg+iD8kcNIfB0wTdaHRHsgBrjvxZyIVRW4/9MTL12E05NnAHZQxBkbYKK6UwaIvrYugdj64A0gAW8eI6w7wXhjGtzrsgIJZHZs8qAb4THgpOyAW/GEyI69kZb4xOZs1CpMiWA9SzOXJwbq4bCB7yqOeCkDJ0RFGelBu1Hks2TY1roZ2a8jbkDo5xZeIdhptv7wiffkIuWIJl+wEWdGGLKKcqeNlrHgld4nAjrh/zufXJc+HWFsyR5HLP8zpef9UrRwtjOp66fgvr2Adcudqjgwab6hDzF3Sjp/FLUsvxa5xLjk6KRHfsE376Fovi/JM0bO7gSLsBwuHHV5kZ7D3Ap/pwLjXQ3BfxvYm7eXAsIcXTuy0uXVzeRPuPZ1H69ddIQmTiBYON6Fw8vpVvTPS/a0WKZgJSEDdPYLt3uFn83UTkcyYMFqZCRB80+IivGyhnT9/La6MpI9RE6o6XsbrEXndQJNAS8An6YXIhWJHB8lTNv30ykIRBvxiB+yJu8pUWH+FLk6AyKG/KZGNraD7q8b+N1Mp8lIp219GgyW7GMhznUs7ZLemhp+ZjGQrEvaoB+YxIkqbs9lhoPlUjCMZAZobJBsLZMFs51WJ7CFzUNZIasK74DlpdIAsIUUNDecWsYJnUp2luRDRoforURm5/WVAae9hzqOP3HMs13KvXZOm/UKiB9S4jMRvpj9eVhvxU9Cg8wj1fjZXE733CJhbLn/dZ5mNWG7Lc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9085.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(261021135927099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(261028144727099003)(6133799003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+Tc/UFbZyEgqrFZ7Bus7HwpRNLoyvOO5wq5tfbZYmheDI5aLEfaMwSY3yE08?=
 =?us-ascii?Q?cPu1BaaGntr65qUJGQ9zvbde9e4ySY69xVoTjSnlyGPPzu6jMXH3iWXu0P/e?=
 =?us-ascii?Q?UNwSOPTopDmqLJstQY54rx+0aElKgj5S0Ij4d0OYhW+Q+vcXd/+vAZ2tX2MS?=
 =?us-ascii?Q?tM4o7TdEyXedVVfuLyXcXJYccAvq9z2hiAampjQup92C2vF2X1W6fMSWwyW7?=
 =?us-ascii?Q?w/00Q8C1PiDVwzhdq8AeYGHl569Qhtz7j15Tv9d8uSefyYOUSpiPXpOdZwW4?=
 =?us-ascii?Q?H4trsYo9f7PTo/2uRhuVU2zEiNfNIPptV6XRjSAazOXTW8v49tfK6uwHSPuW?=
 =?us-ascii?Q?bffzXUiQgics/Wkq87VjKRMX/hZZwGvL2bHgmwUyyyDk+/qHPEJ4e8hB3Dxd?=
 =?us-ascii?Q?u6i8Aux70E4fXMwtzc5vvKWoppMZJ37KQ02siOCmqc/hVUmoYr2NM57VcNIV?=
 =?us-ascii?Q?i8fSWjLzeOjAlKHj2Unnybw2rPdwZ7+idhHtXpNAUwEzA6VrrQjJ/LnFndnI?=
 =?us-ascii?Q?brwkIoEtlGx1pxlguPnq5K65mFN3ZUdxQCxjDlhB8N8xYQOPtMgwKhZ+OLIn?=
 =?us-ascii?Q?8geSsxAwa/JGEhVG+GnhyI9A7x3Cq57D69ZmTMjS0VswwjYssyvcFSJDBc3g?=
 =?us-ascii?Q?xC0UaHpiKPXoAV+V8xCp4Svtc4s6f45biGw+dJzW16gw0Uhlc4OR50z/4MJU?=
 =?us-ascii?Q?FW7wAkSGiIDv+e6jtkh1gH3/Oaht5xwxPgd5IK/DbgXeCLMWmxlYMUEY/bwy?=
 =?us-ascii?Q?ufjKBevhcBiaUSyYCCLkuI1MxR/cJ/3wAmEX8fP8VTo3cJgtFP7Drfmq+a8M?=
 =?us-ascii?Q?kK560QijYteoPoqTyGr4jt2GjxO7957fJVdlDJAhMjWoBjTHX7bqXMeJC3DU?=
 =?us-ascii?Q?yjecMja5F/x51mmEJqWZ3LXtgIoQRqboqtBZPeNZ2VOzJh9StKIE5J8cTtjH?=
 =?us-ascii?Q?FGyPL/CkmtRGyJ3lldUltqHqr70J/sTReEVnqSfGVrQF/WNFEB83neARaSts?=
 =?us-ascii?Q?40oLKTC9ZUDa4u4fS1JDgUfAWlsq6oyh7b9lN7Mc+mMo3Frj/xmE2n6gfObb?=
 =?us-ascii?Q?U91gKVP/90cwRqowI4yb3blecRcmKnWwTsr9kSb5dOSGTi0dmtDTmYZPQAlc?=
 =?us-ascii?Q?YNwV/dGgonyS2KLB0nM1zIkFSmwizmNhHdfzfXfk0eHLCZ9gh/pmf0rL1miW?=
 =?us-ascii?Q?5xw8D9lMofTEcXHu9qOJ7ezbQCuzJRqSetKhoiOm7/iSSK/l7VOTopRaGxob?=
 =?us-ascii?Q?k0h1ks4RFx7/d1vBX5D796CMUn0wuXSUOA+FI+w50xcbORNrn8v7JayZZ28L?=
 =?us-ascii?Q?5e2hVpG4vUyOQfcI73BbtmNcHp215FVwCMPF3v02E+84dMNJziO712vRu0HK?=
 =?us-ascii?Q?YBeNprOVc8RxTDzwPSCeK0lBLiSTdVfrP+8D4XDZltCctusVu+x7y7Zlsa9d?=
 =?us-ascii?Q?CNSM6qzd0RqYmeP22KSCW5605c/98uyK/B8ZmOFoRo8lY3luu++FmykbiPTq?=
 =?us-ascii?Q?JOqkTpUj5xBziYum46A2ElKIve6KwUv2eNmY0V0rFeimzAB0/kcdvFD8WAVq?=
 =?us-ascii?Q?IKAngJIorLIiLq6FQKXC+1hW21Y0matYkmuI/Dan0KgaOV3iyaHcVkwjCOlc?=
 =?us-ascii?Q?uriFmAPPZt+RjFy7gPyJi+QhqM7MKZ8ULr/9llG/znLgPw5wun5xutg6+ENm?=
 =?us-ascii?Q?bkOk1HrgDgNbbek5KjPUcUEublEdgEc3sJjsq78xDoW42IQ0ontLqvrAzeRx?=
 =?us-ascii?Q?UKpcw/EgpEJeGVjEcx8scfSXo4lkqKI=3D?=
X-Exchange-RoutingPolicyChecked:
	msmBHWO51OVIhx0bbYkAtGBr3QeMX+Rdg7iUsnnmFIQgCHyeAUsgQAcxCsESir+bgDKOfiKSqZK4P7ZCTykm6Ne8AsSdlOoR/Q7lobF1O9rJq5yYbwKUroTe3l6wSm4sPIKfIeNlt/UXTWRVHSA0bliZc5KOPx5dWAp7qtX1m8MGLt0zS8Qceqd2MGtnXxMymaG9BE9mThbQN1+nxLTCunk7eNgQfHXg3kN6L4JESSIy5An4y7/RRF4NyVbmSXBoTSLW7zZ25w1B3wWf0NFpjPRsbkeh10os8kUb8vovWnuHspUhI5+TWpQN2/03Ud0Mmf3tmQRBtIgigu6A3pUJNw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59992e3e-4bb0-4bf8-b71c-08df60e3b4d5
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9085.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 10:58:42.0539
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3yN3OIYJBS1zVQWc0VdUFsauj1P+p0Zxakm4F8RskI4u75eny2g2skDzHil6Kp+rAiPQoPFdgTtVCzak+1CCQnhJrUzBZa5lW5WwApkqBhw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6327
X-Proofpoint-ORIG-GUID: j6zfPkfzHQSEHNP27cP7UwV3Jro4jp-q
X-Authority-Analysis: v=2.4 cv=a8KlZkSF c=1 sm=1 tr=0 ts=6b2ba96a cx=c_pps
 a=pLVGl/zQNnluPJXkQhez9g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=t7CeM3EgAAAA:8
 a=NahMRrZenAmoI8LnKyUA:9 a=O8hF6Hzn-FEA:10 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: j6zfPkfzHQSEHNP27cP7UwV3Jro4jp-q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXxrJqeicNhaHM
 Ixoy4OcBcloOJRlInpEsc/rJc8NFPhH4RWAOC9HYswdtsTojwZOxGQYAyTc5cQtB8ze4kjvdVoq
 ozQwvYC+YscYMptdWw4WsEZnd1DrW+G7nAUsGzSY1m2tc6CoMQsK8OJGBRkrSnvPQ788cFb1pEl
 3pjJAWG9D/wiKCqR0tKDhPIAEwiCyh6NlvXwX+uA50U/+SPoLNtBJ7Zj3cggJlywTCJkXgNWp87
 mCSLVGvsuO6DkMeZ1AmxRHRkn56s7AUqwavHV8pNE367GtRLWA7lUJ1AwYHWZnsvBCnXrTV3VUH
 KqNfOs6eMB48naPfskEYjJJsXHuuEuxB0m3kH72dlyk++HGlGmKg2VPS2T6tnvh3J93jw6pmrVT
 jcuPWUnw2RyesXMaQkGaYdFxKe/YLSTshSdPAfDNO89cL5pxJ/BZbFOYg29rxh6Vta3RQ1bu9YP
 23rfI+VhAIenMeMT+Mw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX6F93faTIXnPc
 PnFPEols63QZYjsznrdTLpNSHNGrGhKQUxzbVV4vhIwj78NuseWdFD8FhCnfzBEjuxyfjUnaqxX
 nf+pgAGfF/ZaIBaqLV99w46OTJ6ww4E4Wg3dBxz0pOuAzNSfQD3U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 clxscore=1011 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230041

From: Bogdan Codres <bogdan.codres@windriver.com>

When interrupt remapping is enabled, the crash, reboot and kexec paths
reach irq_remapping_restore_boot_irq_mode() through
restore_boot_irq_mode(). It calls disconnect_bsp_APIC(0), which
software-enables the local APIC of the calling CPU and unmasks LINT0 as
ExtINT (virtual wire A), so that the 8259A is wired to the CPU.

That is only meaningful on the BSP. The hook runs on whichever CPU
crashed, and nothing makes sure it is the BSP. After a crash on a
non-BSP CPU, the kdump kernel is entered on that CPU with its local
APIC enabled and LINT0 open to the 8259A, before the capture kernel has
initialised the 8259A or its own local APIC.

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

The 8259A had pending requests (IRR=0413) when the crash happened. Once
virtual wire A delivers one of them as IRQ14, vector 0x3e stays in the
local APIC ISR. It is in the same priority class as the timer vector
0x30 used by check_timer(), which then never sees a tick. The capture
kernel enables interrupts before setup_local_APIC() can clear the ISR.
No vmcore is saved.

Do not call disconnect_bsp_APIC() on a CPU that is not the BSP. The BSP
is identified with the BSP flag in MSR_IA32_APICBASE, the same flag
check_for_real_bsp() uses, so this also holds when the crashing kernel
is itself a kexec'ed kernel that was booted on a CPU other than CPU 0.
If the MSR cannot be read, keep the previous behaviour. Virtual wire B
in native_restore_boot_irq_mode() already uses the local APIC ID of the
calling CPU and is not touched.

Testing: on a Dell PowerEdge R760 with the 6.18.59 PREEMPT_RT kernel,
crashing (sysrq-c) on logical CPU 64 made the capture kernel panic in 8
out of 8 attempts in one IRQ layout. With this patch applied to 6.18.59,
the same crash saved a vmcore 3 out of 3 times in that layout, and once
in the other layout, which also saved a vmcore without the patch.
Crashes on CPUs 0, 1, 16, 65 and 127, a kexec and a reboot behaved as
before. Skipping the restore on non-BSP CPUs with an ftrace redirect gave
the same result before this patch was written (4 out of 4). The patch
was compile tested, but not booted, on current master (v7.5-rc1+).

Assisted-By: Kiro (claude-opus-5.5)

Signed-off-by: Bogdan Codres <bogdan.codres@windriver.com>
---

Hi,

A kdump capture kernel panics very early on a Dell PowerEdge R760 when
the first kernel crashed on logical CPU 64, the SMT sibling of the BSP.
The patch above fixes it for me. I would like a review of the approach
and an answer to the questions at the end.

Setup
-----
- Dell PowerEdge R760, Intel Xeon Gold 6428N (Sapphire Rapids), BIOS
  2.9.4, 128 logical CPUs, x2APIC enabled by the BIOS, VT-d interrupt
  remapping enabled (intel_iommu=on).
- Kernel 6.18.59, PREEMPT_RT config, with vendor patches. None of them
  touches arch/x86/kernel/apic/, i8259.c or the Intel IR code.
- Capture kernel command line: reset_devices nr_cpus=1 irqpoll ...,
  loaded with kexec -p.
- Logical CPU 0 has APIC ID 0 and CPU 64 has APIC ID 1.

Reproducer
----------
  taskset -c 0  sh -c 'echo c > /proc/sysrq-trigger'  # vmcore saved
  taskset -c 64 sh -c 'echo c > /proc/sysrq-trigger'  # capture panic

Crashes on CPU 64 made the capture kernel panic in 8 of 8 runs while 47
IRQs were affined to CPU 64. Which IRQs land on CPU 64 differs from boot
to boot (47 or 50). With 50 IRQs the crash on CPU 64 saved a vmcore in
3 of 3 runs. The failure is also timing dependent: adding console
output in the crash path made some runs pass. Crashes on CPUs 0, 1, 16,
65 and 127 saved a vmcore, but I ran each non-BSP CPU other than 64
only once without the patch, so I cannot claim they are not affected.

Capture kernel log of a failing run
-----------------------------------
[    0.018188] CPU topo: Boot CPU APIC ID not the first enumerated APIC ID: 1 != 0
[    0.064688] spurious 8259A interrupt: IRQ15.
[    0.075538] spurious 8259A interrupt: IRQ14.
[    0.075549] APIC: Stale ISR: 00000000,...,40000000,00000000
[    0.078284] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
[    0.109059] Kernel panic - not syncing: timer doesn't work through
               Interrupt-remapped IO-APIC
  panic_if_irq_remap -> setup_IO_APIC -> apic_intr_mode_init ->
  x86_late_time_init -> start_kernel

Every failing boot printed "spurious 8259A interrupt" lines and no
passing boot did.

Analysis
--------
Vector 0x3e is still in service in the capture kernel. Legacy IRQ n
uses vector 0x30 + n, so this is ISA IRQ14. The IO-APIC timer is on
vector 0x30, in the same priority class (3), so the local APIC never
delivers it. timer_irq_works() fails and check_timer() panics because
interrupt remapping is on.

I read the state in the first kernel with a module that redirects
restore_boot_irq_mode() with ftrace. It is the same on CPU 0 and CPU 64:

  before the restore: SPIV=0xff (APIC software disabled by
                      crash_smp_send_stop()), LINT0 masked, 8259A
                      IMR=0xffff IRR=0x0413, no vector in service
  after the restore:  SPIV=0x10f (APIC enabled), LINT0=0x700 (ExtINT,
                      unmasked), LINT1=0x400

With interrupt remapping, the restore step is
irq_remapping_restore_boot_irq_mode(), which calls
disconnect_bsp_APIC(0). That enables the local APIC of the calling CPU
and opens LINT0 to the 8259A (virtual wire A). This is only right on the
BSP, and the hook runs on whichever CPU crashed.

The capture kernel then starts on a CPU whose local APIC is enabled and
whose LINT0 accepts 8259A interrupts. It enables interrupts in
start_kernel() before late_time_init() reaches setup_local_APIC(), and
before the 8259A and the IO-APIC are initialised. A latched legacy
request is delivered as IRQ14 and is acknowledged at the 8259A, not at
the local APIC, so the ISR bit stays set. apic_clear_isr() reports it
as still set ("APIC: Stale ISR").

Fix and testing
---------------
The patch calls disconnect_bsp_APIC(0) only when the BSP flag
(MSR_IA32_APICBASE bit 8) is set on the calling CPU, which is the test
check_for_real_bsp() uses. The test is not "CPU 0", so it also holds
when the crashing kernel is itself a capture kernel booted on another
CPU. If the MSR cannot be read, the old behaviour is kept.

- With an ftrace redirect that skipped the restore on a non-BSP CPU:
  4 of 4 crashes on CPU 64 saved a vmcore, against 8 of 8 panics.
- With the patch itself on 6.18.59: in 3 of 3 crashes on CPU 64 with 47
  IRQs on that CPU the capture kernel booted (the vmcore was confirmed
  in 2, only the saved dmesg in the third), and 1 of 1 saved a vmcore
  with 50 IRQs. Crashes on
  CPUs 0, 1, 16, 65 and 127, a kexec (systemctl kexec) and a reboot
  behaved as before, with no spurious 8259A, stale ISR or timer panic.
- On current master (v7.5-rc1+) the patch applies, passes
  checkpatch --strict and builds with W=1 for CONFIG_IRQ_REMAP with
  Intel and AMD IOMMU enabled. I did not boot it on master.

Questions
---------
- Is skipping the restore on a non-BSP CPU acceptable, or do you prefer
  the check in native_machine_crash_shutdown()? I left
  native_restore_boot_irq_mode() alone: virtual wire B already uses the
  APIC ID of the calling CPU, but it still calls disconnect_bsp_APIC(),
  which enables the local APIC of a non-BSP CPU.
- I do not know why CPU 64 fails and the other non-BSP CPUs did not, nor
  why the IRQ layout matters. The pending 8259A requests suggest it
  depends on what is latched at the time of the crash. If you would
  rather have the capture kernel also be robust against interrupts
  taken before setup_local_APIC(), I can look at that separately.
- Should this have a Fixes: tag? The virtual wire A code comes from
  7c6d9f9785d1, and 339b2ae0cd5d added the restore call to the crash
  path.

I can test further patches on this hardware.

Thanks,
Bogdan Codres

 drivers/iommu/irq_remapping.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/irq_remapping.c b/drivers/iommu/irq_remapping.c
index 41bf65e4ea88..b600ee94faf9 100644
--- a/drivers/iommu/irq_remapping.c
+++ b/drivers/iommu/irq_remapping.c
@@ -10,6 +10,7 @@
 
 #include <asm/hw_irq.h>
 #include <asm/irq_remapping.h>
+#include <asm/msr.h>
 #include <asm/processor.h>
 #include <asm/x86_init.h>
 #include <asm/apic.h>
@@ -29,6 +30,27 @@ bool enable_posted_msi __ro_after_init;
 static int disable_irq_remap;
 static struct irq_remap_ops *remap_ops;
 
+/*
+ * Virtual wire A software-enables the local APIC of the calling CPU again and
+ * unmasks LINT0 as ExtINT, which only makes sense on the BSP. The restore
+ * hook is called on whichever CPU crashed, right before the jump into the
+ * kdump kernel. Entering that kernel on any other CPU with the local APIC
+ * enabled and LINT0 open lets legacy and device interrupts hit it before it
+ * has initialised the 8259A and its local APIC. A non-BSP CPU is better left
+ * the way lapic_shutdown() left it; the kdump kernel sets up its own local
+ * APIC.
+ */
+static bool irq_remapping_cpu_is_bsp(void)
+{
+	u64 apicbase;
+
+	/* If the BSP flag cannot be read, keep the old behaviour */
+	if (rdmsrq_safe(MSR_IA32_APICBASE, &apicbase))
+		return true;
+
+	return apicbase & MSR_IA32_APICBASE_BSP;
+}
+
 static void irq_remapping_restore_boot_irq_mode(void)
 {
 	/*
@@ -38,7 +60,8 @@ static void irq_remapping_restore_boot_irq_mode(void)
 	 * As this gets called during crash dump, keep this simple for
 	 * now.
 	 */
-	if (boot_cpu_has(X86_FEATURE_APIC) || apic_from_smp_config())
+	if ((boot_cpu_has(X86_FEATURE_APIC) || apic_from_smp_config()) &&
+	    irq_remapping_cpu_is_bsp())
 		disconnect_bsp_APIC(0);
 }
 
-- 
2.51.0

