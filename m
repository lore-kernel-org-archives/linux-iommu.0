Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821008;
	b=cz2LHu+53URMMMP63CcYp4XlSvkGX1N26hrYPI1q0D3fXBr4134bR0pDRy+FpvdRnusT
	 wyPqXzh8vNvBlx8+UzRYcns67R6nafCeK7C4C+WnTw9py0QzRuaAlO/jU+Kx+jbY4ovQH
	 RjJTAn3MqOgiPiJS5Jry7yoeWrkoJ1oNpzXG34OsF//deM9IDCNK9FihM5po+LpnByGr8
	 8zEODV24Xr6wR7AB/dWYZjJd9+doLKeQt+HtGyzQbfHXEiLoABqahuormxNN2zORiqRty
	 ZV4gRVa8XmK7h26LvAy4iwM/ZwUW6q74+m1AdFa+tJPC6Ee5ZulPv7cUOQ9YMsLd6dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821008;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=WaK8J1qw0j+OHwwCYKIG7dsdn9k3UDvelVHMwD50wok=;
	b=Blzo55zwOlbXFYZC72j5fCGbUcBH6LQ2o6C8EJy1AVjKo2DukDYBQf5dI4G3BBIyEsv9
	 2LD6oTwBYv5oZfZafL1ptriVcNTi4qnkCkl6gj/x8vWEDlYuELkp/XkamPAXsdUxK4eGM
	 lHASMgz5HmOkJR8iqVpkgCGyFvFAsntd6WCFay4dBmjZOxHJfa6BbCoGQZkL2M+mjmQ2z
	 kMeRkIUDxDUF6DYKUg2gly5fK/Z+vQ+KHW9iC5OdNtkdldJ3TI7PvH3QLutZn5cF6NR5H
	 q82M58YI2XC7IfeM+wlKFN088O3dNibGXlW9Ohi7r2VruhmvOAv0vkaV5Xf1uJCsdRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J5NjkxuK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.20
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010020.outbound.protection.outlook.com [52.101.85.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BAF606A682
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 12:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4BAF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J5NjkxuK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M0ZEYsgwBMSmV/yACIcT4CN5DxJtkVp8HcTQazAVxMsN8wlm/O+NnY/0cfUg1ELDxomHKZUpNtcYuybdsppt5Pey/x8002nKqHma9hFveJINfnz+FQdRfO3bo3i74xa3lMupwjgLcxdqFhYEo8mjBposy2nxRnc26mg62akDIe/+RJiN1xW437NQWXi4hUK1wPmNEGoFIW+hqNmgDfHohBbi7KCM2K7zcwAgRJSdpcIfgXTNDHd6YKvchGbqkIy6Rskk1V78WUu3ESwZ6SDoKloTSAzi5uFcCoDStrHccvv54BKYDxx/qUnxQ/W7hnXcKm+sZTgmoOdcCrDzocEekg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WaK8J1qw0j+OHwwCYKIG7dsdn9k3UDvelVHMwD50wok=;
 b=NnjOZaCs2Ym0IiWqEPX2wzMR3yfv4qQmZffloMeTFrpz9u3WegM4DtEY6ylFXyyYgF6IGyaN4c7USRA/0DBJ/NsXD4LbjLET//paQJF3nnFdf+M0SVVGhNXtnhnW1WjbLeIMu2tPwQR1u+gRITpNhuvUwl3qCJuXI87ln34lttoZXlDAnpHeg1NwocItIP0KMnI+ynRI6LRlK7pJof+l9X9xNQNT30O07yyiLTGkD/WRQODacgCOTISvZi0aLqDqTvaJEz7DxYxhMkpWbaPxSSD05xqSR+IIGp7BtpqwoXJ5SK1DF7Fz6i4jmiM1QoTba4Jt2Pbn2An7LXndzlyEMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WaK8J1qw0j+OHwwCYKIG7dsdn9k3UDvelVHMwD50wok=;
 b=J5NjkxuKlyB6M9RUbxTdfxJh3x5CJM6ZKD3ZvDnbBqHz7ZToQeMdUvLCibCNch4cPsYCby095blmSE9QoaW+pA+lprpinigTHrH2/QoIg1kfn74vw5c7qp6kLhbyWqoN2I4r6lNBUYMrzV52XYIAnD5/S6yVc75BJRmTUiazLnzkpK35r5roplVgAtrLCBLvkcSolERVK7g9OgDwfQggcEf7/Mk7LepSnsHWsfl8FeAvag8c0mw0buB86fvVK9JliEzlyrVOzFaz+aPiTI3FFFFXnOemgj5cTutpxUHa1CqscUKlwDDO+Qdkm29nKT8v5k+b0MZ1GGCVlj7ZR/WUtw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA3PR12MB861212.namprd12.prod.outlook.com
 (2603:10b6:208:628::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:56:44 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:56:44 +0000
Date: Wed, 9 Dec 2026 08:56:43 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	"alex@shazbot.org" <alex@shazbot.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"joro@8bytes.org" <joro@8bytes.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"robin.murphy@arm.com" <robin.murphy@arm.com>,
	"will@kernel.org" <will@kernel.org>
Subject: Re: [PATCH v7 0/3] iommufd: Recommended reservations query and
 opt-in IOAS reservation
Message-ID: <20261209125643.GJ139675@nvidia.com>
References: <179502940167.3851267.4719665473088413793.b4-review@b4>
 <20261119070905.1336240-1-guanghuifeng@linux.alibaba.com>
 <CO1PR11MB483588AF817EADB42F514D398C552@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB483588AF817EADB42F514D398C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-ClientProxiedBy: YT4PR01CA0338.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fc::9) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA3PR12MB861212:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c77aaaf-7b58-41f5-a8fb-08df55f3e09a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|56012099006|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Lj3BhVEuLxmkEQMlVQUwnHOQmReYO2WeTE2s8SQF8iY68lmRMSyx04agzb0ujfcsDGlPmR5tdUq0PrIZpSegFsYtF1Bws4ANxGzzDZAxkUOlU0bKEGVRsuR2xhqe27D5pg4yl8WHnAw9/QkRsc8x6OmchSFDsz/ld/vcxCipV66nlLRKYuyMMPdINz4fvViVSmURxjOuwZ1nAsHFFbCw3qkGANzPG8zSAxF1pGSsmaeKRkeXIyOCWAG/K40Yoveh/r0yxgLEVHmX1xG32yDjvj+oVXeZ51a0OLu0hZP+QYSfVqHywnJPPF38Ee4nhhaaiw8GzfI4fwWLV7nlzqETgJcLvRqrIDbSHyvTTkj9UTOYQXPnvfcfVyANNFIRwG/M06qYW3H+5okeuWQKefCxSOMmmGaBqVP3rmgVGrnYFmIdJtkY6aMf+Y5+IBmUjPy6aJXbMj6dOESvDRPEvoo7RxEVY8cHuweRJT4Z5SrgTiBLuEe9IqqfqAl/MmwASM3ON7W+iFj1UbSrO7uQ6KK5I3kXb9VbbVmgxVgjD8tW5u7fFDJHh40sboDw9ItiPKC4TGhjc6p0K2JTF9iUlrqqI0L34yMHqhaw1qE4XLuJZezvlsKHubtTFwaWqJn5IKRJ6O3Yj//J83Zv5XtlR1KM0NAojx7vNuv2f/3VLARw7mA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5o4Oq++ibOVCHmLlP/B9AP8TPBZL0musUNi09zn3xiy6fT0+sNKV58C7byTS?=
 =?us-ascii?Q?fZMRm+qWMpd1vemZ4cP1kiTwnLHrsRI+HNo/PaghAsExVTjbdgRhavqvn/IW?=
 =?us-ascii?Q?BjMAL9bVSNH8ZWuAi4QXCWsUH1M9TJB2/X7T5w3bagM4OHrxkt24FzEqk612?=
 =?us-ascii?Q?LYGIR8rNZZ/cbSGLVgwgopmkLs5hOU20y6vgJvLjNEV1Ane5NpRyaFuqvZ3q?=
 =?us-ascii?Q?f+Um/OZbGU2WJ1yQ04KhHDXV/NBY9X+aoC+rwdS2vJ4IxCGTj7LBuSckPcHu?=
 =?us-ascii?Q?Sbi7Bp9t/kOaioIYRpM7jWqjBAIZhYHQqzGCVkhb8HuJZzFWaONDR48+arSQ?=
 =?us-ascii?Q?UEyYAnLw+QFsb7iSyogMLd16BuDyV7B+ulUmSOQ/qboTDaJoCdMJCttSD7OK?=
 =?us-ascii?Q?VjZt4UTvPAjsLgyx6565UdcWVK1j0dQG2Cg7vNVp3EoOSwwUp8iSzehDQP+X?=
 =?us-ascii?Q?K1nW+Mi04dx+E5TTiL+sP1oixEVNbxK6GB2y6Unm3AmmYIIGhnjDS5Oh7xSV?=
 =?us-ascii?Q?L7/N8Sr5vKE/u5fM5RJKVGHK9nnl7TtH8ZlKi0OW8zeWh83zUgvhOtTmfqfD?=
 =?us-ascii?Q?FwttbGXQeH5pmND/DQppL8+80WPD2PJ1hbOl7dz6AIlGj/30avH+o6Tye9it?=
 =?us-ascii?Q?qkD+8T2Nrflj68gRbNl7qnE8+cUs3GVKeedHzFstXDIvQYXQamA0GnwpggU/?=
 =?us-ascii?Q?+4vAsuI5X6ZdN2IRggdYm7yYk8JdHWN2ggeZX7TrTOYAVLaMU+R+QPIgXGme?=
 =?us-ascii?Q?TfiWtGUMgwvi9LFQ8cSQa6scw4ELeFZwltR+30fdA3zqVWqkzthHXAghooir?=
 =?us-ascii?Q?o/TUVyQi3aIeOaNGr9siJCffU3FIu7iUZZKxldBGPTwGbCay9KNnr6DNkyJ5?=
 =?us-ascii?Q?jyjTHKhkQqWfpmuEuZJLlg61L6dAjpuL45cUtarKwEqFnOe7kEQiDDHUdh5Q?=
 =?us-ascii?Q?w+JBEHv7qxBWjjOSyP7PD7Z0gMOplKjIACgX+9pvRK3zpqJ8/aTHhBxlny5O?=
 =?us-ascii?Q?ncdxT4ptY77C94WQKl9tpbsxQH9mhNAfkOfwuCcvp8CSq9t4RHl9vnWZElJ3?=
 =?us-ascii?Q?c1OnU3l4MuK7CJArxYH/f8aviH/ox5Lv0FS6O6J/sji5LznHnTWsQKvHYvv7?=
 =?us-ascii?Q?erkS5hXK9CyrkB/1GLoP5Ul3VxDL5VT0PIb3bhNM2L6YAiC2QUG29YVdepFB?=
 =?us-ascii?Q?1P8mEykBRUYFdgtJ4IDhMZsCviNeMB0LLydV7o7VL6Rrmqug558vXKpfbnw2?=
 =?us-ascii?Q?LwhSnQl4i3JZiAXwLmRkhFx0k3+BN+FSDmZ04QuEJj09ClBAaU73ujsQQzih?=
 =?us-ascii?Q?8bxobr/un9ZtfHGuuadv/g9nzuGAIBL2i/Dy0qSy6QnxhkIrYT41zb3HWoQy?=
 =?us-ascii?Q?q4q0CACAd6UhofhvjfyWumZslJ6NGIIg0obYwwAJuhr4bq3q0e8d11WdAkFC?=
 =?us-ascii?Q?Zdfr8+kyZsC9h9LE4epKpk7SXZc68ARUiE9E+Giten6NCxGnfuGKL8RjCr/S?=
 =?us-ascii?Q?kFX9FCnJTRwl6oTYYPC5hAd8vKIDeCTItBwSG52QFkvX2h3rrojxx6Z3A7zT?=
 =?us-ascii?Q?0NBhToYTIFT+kMwZYPDZt+9hEFxm3oIepIRLmxbRmr4jABeXRXK41caeGvhh?=
 =?us-ascii?Q?T+wayDDQhaJVuLENvQjBcisRqyzC8/Jy45aEtw0oQLSw75lXhLySpm3muJwU?=
 =?us-ascii?Q?iapD7tVLPzszPFUIq+409061qUssHZgR9d0pV74MoVhG9Kqo?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c77aaaf-7b58-41f5-a8fb-08df55f3e09a
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:56:44.4428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C4bF5pXqFShoC+dJZQ3CSJliziG1VaWKRTSvyWhqrKauGEMFt/er43x9SBHJGaH+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB861212

On Wed, Dec 09, 2026 at 08:01:08AM +0000, Tian, Kevin wrote:

> not sure why patch3 is necessary. If userspace learns this info, it could
> manage to avoid recommended reserved ranges on its own and always
> set IOMMU_IOAS_MAP_FIXED_IOVA.
> 
> It's required only when the userspace wants the kernel to allocate
> IOVA while in the meantime expecting it to honor those extra ranges.
> but I'm not sure this is so important to justify the change.

I generally hope people use the kernel allocator, and given we already
have the reservation mechanism in selftests it seems OK to me.

Telling people to write their own allocators makes it much harder to
use..

Jason
