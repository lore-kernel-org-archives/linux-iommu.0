Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234407;
	b=XaQnQpkOPFMDJXLn+CJX5NXxPnQ5qMm4EVXCHFJ9TfoizU6EdLppUGx0RqbM55fIB9o4
	 2WNBXqczMEmihh46C//jq8xg48kP83DyJdjvwUvuqIjLiPaLMynsi3uL5blDYz61J8XcX
	 1iMHrxnT2KA4iZDJgrivsIEtHw7BoNa5Z4TKcfI4aKJ6+x+hLkBYSsLl8w7MO1k8DnVWR
	 kNKIkGdop4z1ODRq4qQoNpRkjnzwIZxP4wfwPwPNJ6IljFXPI+K9ZjbPaJXOD2J2L0fAT
	 DonGzR72laMfXgAPWbHZ1Wd4uuS6C51P5LvwJEB7vnxAzg/m1Wg9/D1oy6o4BOpHfng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234407;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cZTjuR3C0hr/1ELxHVMlm82TnvHCOAcK+LLNgwGQjGk=;
	b=fI+tFpYM3UvG9SA6OsYyWqWfY0hSxqLLgR8sKU9rc0mdXIgmuBMo17/sdcNGHpow+xBP
	 V6db+dJ8xxENeoLSDTvE/cPEUbZd/uHnQ5SR1/gAsDh5EVyOX5La6mgufg4GtTNSlAUah
	 c+hTTGf/QmPXrY0Hoap++f7MYDtsNyx916Zti2VscAcetlNhPLSE4rfo4n0dKZsXfqLXI
	 Soo7GvTZO54AkXYwOI8ku2jjIAvQ+1Ge49TTtCI0/+kawZatBAF6LbhhMxwxiP2FgNBXQ
	 KHJfV1XFMdbRQFnDLRuPWcy+TU1489ufE5X2vTA0bBNsryXX1wNYnWl/9MsToCb8nxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HLISSC2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013029.outbound.protection.outlook.com [40.93.196.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0390E606A33B
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 18:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0390E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HLISSC2y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CebUPYA1GrhzSXizU9lihbgRC8tXT8kgIBsaNtC5c01H7Dcw54jnAre+Uu9RzHLw9r2zmLbL7f7lqox2Xa4ZG1W5W1Mo7HNqotyR6y60ZEFhvLaHFdSOCq2hcx4AQfaTh5TpC/Mjuayid0PWbVhmf4byvVr5nid5JussWDq3VZ14laxVfBX1aR9eaSVUAgFEbWNT7C/PkwqE1AkEuDKvLZ+g/imUqp/w8V65Y+yIdPK55ARaLafijV12Zk/xTrpQn8iv59DjmvwvFkk53q1J0mrf9m4WWbgXnXBUVvCDKS/qouH/R1tX2vxhZf9OCoIbfNEgm6ZsVcFFOwhky/yqGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cZTjuR3C0hr/1ELxHVMlm82TnvHCOAcK+LLNgwGQjGk=;
 b=Y+Iw237vNn+zxk/gIfc3lyIAoN6h8655OI1bEk4CJDRQdc0eBPqtc8jYWb6CS01Ic0SBJgQeCP345g1pRdz5qDx0yATFmP6HQAa8do9wktuO7LlglMDozvwvfUbFw7xsVxpEMI2LF5nuJerleFms7AHl3G09QkKolWBoLutpPjgo7xry0Rq5Laa8OjZcMIJ04Wpa7JkwPkGGh96cCUlbpD6A6nSTqHGmJF/cJD3+ZDatLEiXbQkSdyA/f5rSRcE7vAFRDBacJG2cw0knDbKbSE5p0iOJiEWkPLgDxW7RdjHkRk0OPMNEVuNlO4M+7/4PcVEaDunp8RUNd+KyuSejqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cZTjuR3C0hr/1ELxHVMlm82TnvHCOAcK+LLNgwGQjGk=;
 b=HLISSC2ylPK0T0OaYoHLEVlBhw76Ho+DFw3GkvWz2QNSiCKnmclryVQd3dIyJ1QfsLBNrk78vSPAAAiscJ2aYOLrq0LqZbrfo6kglKp4WrwRyvP1K5bwr8qwpXdjrKF8vA3Iq6dq6p2OVo6K9QIO0UmlCcwTOp8xBZtoMo3OUO8zRnKOWdPKOowmnthSRQ5EQ4fdzZzsrGpzXR2vj91X0zp0uAAXA51SZUabVBsyOcuVm7GjggTEZQMl77qxe/F+W0vuskatxIECph4RKlUUUfQ3L1T6G9f3l2Wx4zPNF8iy36OHD1ELLKOwlze8FxZctvvLrb2Qjv2JoPQL6hCS0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SJ2PR12MB8979.namprd12.prod.outlook.com
 (2603:10b6:a03:548::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:00:00 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:00:00 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 3/5] irqchip/riscv-imsic: Add MSI address list
From: Jason Gunthorpe <jgg@nvidia.com>
To: Andrew Jones <andrew.jones@linux.dev>
Cc: linux-riscv@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca, 
 jgg@nvidia.com, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
 pjw@kernel.org, palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, 
 kevin.tian@intel.com, fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
In-Reply-To: <20261022154603.1374754-4-andrew.jones@linux.dev>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <20261022154603.1374754-4-andrew.jones@linux.dev>
Date: Wed, 02 Dec 2026 13:59:56 -0400
Message-Id: <179623439658.978469.1721057549250097357.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4PR01CA0250.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10f::22) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SJ2PR12MB8979:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c7e51af-17c9-43a2-1214-08df509e154a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	qHbyCXitYi9oX6XfSn+yfvSek0DIYx9jEklQvQ2P9RgKQoi4mdGmNhvc484gEV+ydSbtP0aTcqBES5HoAZnjDZFCvnpCLD4JCHPy/szE5z1am+QHQKTO0BGqUdrefEnvIu9H4rNjJxps9mUcTkmmj6xlJ631mxzkJQa/HkNCNGzrnaJxcdMS4xNOdoH6fnev1etAHwVXAod/GLnYeloSGk7b+Xr1/a6Ilnf3C+m5nYFBMH8g27ApCmx4PCxCukJ6v7CFErkF5xPMgAniD8X+YVFydpj4GLbkLzJAGt2I3yEeqvQb7dA4pzRDkQk2OKIGOBKDm7YKuzLk8hja2q9bUEKZXL2hib45bzv4B7GvHkfEBBB/+cFtgxIhidcoHn6JKPAC1SvwPhxVkLZwTPpmkNljlWf0ClSsa6SvHqceSnoPMFZtdAuopBLPbfKMjqDq+hzQuvWjzMXYTCFTeW5qPchGpRigOdoTmw99jcx4HqJ9jpJkH3HuMDHeNpbCH9+YC4WBGnY902BQgcDjdTAQ0Uk3u+FqjzEzoWBHKtGTCqsi9VyKLa/I7fPPQNiivP/QDe/QspBHOHs5qmsoBmj+8pKJtr1z5mxMms/8GnNQlkbH05+OkEuReUCCv3+AD7nacjtx0J8PYgKA1YOND9kRBxJiynxuwbupOUcjHex2q+c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?STE3UnNzSEZWMERoVFhkUGtEdEYxSkJ0S3JkS0NpMC9hTGcyM2Vvc3lhRHdM?=
 =?utf-8?B?SGxHazVJS1ptYlR4YmZ5bUpiMm94aTFjaFYrUUZjWUpma2tuR2R0dHJGclpQ?=
 =?utf-8?B?NGt4YXpoMEVwcitiVGhUZlZIcUJnakVpTFA1TEdwb1JHK2NLcldFY3pVdmhC?=
 =?utf-8?B?SUdMZE5kOEpMVjkrUUVBVjM1M3k4c2V3MkMzdHA2MkhHYWlYajltNHdNZy9S?=
 =?utf-8?B?YXJMTjYxdDc3NTNPSWYxYnRBWC80bzhTYW1QbzlBR2tmRVE1YXhMUXJqZDVX?=
 =?utf-8?B?czRZNXBIU1kvRisxZnYrTDBnZ3ZGbFhINUxRMnMyZ2EvbzlkUDZFeGZJcmpz?=
 =?utf-8?B?aXNXb3lHSlQ5ZWlueDEwOVduVW91WjRKYnhJSXg5eENpRkpDdFJFU0pJeG92?=
 =?utf-8?B?cTJqVWlaUW5BM1pvamRKbGR5aEtFSnp2WnphOW53OGxjdTdIdEExNDMwUDha?=
 =?utf-8?B?RDJSNFpISGtvY3VvUmY5TytieU1YQWVPMDI2QW5xeGp1d0lBVXlERktOd25w?=
 =?utf-8?B?VEFOMWNGVU1uOXZ4RWpmSU9DZWlYbUpXNG9ka1ZVT3pJZ3pGNG0zVFROT3h6?=
 =?utf-8?B?ZEVjWXRaNUR5RkVtWXM3OHBSVDJzY3BwMHZ4TUFRNEVrTVQxUjFkcStLYlVp?=
 =?utf-8?B?LzRtRS81WndtSncvYUxiNEV6RldVbGlGWGpPR1FBdDEzb1lXVS9uMkMxMlAr?=
 =?utf-8?B?Y3oyOEJtc01HOHZlSGxUbzdjNzluOU85UzNybVhjWUM1Vjk0VEpOREN1TUo1?=
 =?utf-8?B?dVlTTklZUG1Xc2svcmhiQ0MwdUxlTWpxVFJPejdRMWJFWnM3eERCLzg3QUhG?=
 =?utf-8?B?NXZUM1V5RFJBSmZUUFV1c0hqWUJDL1RVZ2QzR0x6SnNubUFsNXhqY3hDbHA0?=
 =?utf-8?B?TlBhNGkrMkdVODE5cDB6clhSZ2MyT2dLRFhjdEZBOWlkZUdWVlBxUjBWdnAw?=
 =?utf-8?B?cE05K05aUDV1VEs5Y0cwb0dOWFlsQUpHSERnSm5RWkk4OWRzM3k2TE1xbHk1?=
 =?utf-8?B?VkV5RWdSWkQyaE9iM2piSFJYNXFPNGlwV1VxbWFwYjhOcURVcCs0c1BnRW0w?=
 =?utf-8?B?MXVUV2g0QS93OUwvbW02QXU2RXlzVExIblpDNWVhQ0srakt3c1pqcDkwdU1u?=
 =?utf-8?B?dDAvYjNBK3BzN0o5QnpwMGJpc2dKQTBzSFI4eEdSRTlJODJvOWNqV2g0SjRH?=
 =?utf-8?B?KzRxa0N3aWpQS1BkSldHUXdIWTVMaHhmYVFJRTE4UTZvSkgzV1B2STRTWUgy?=
 =?utf-8?B?N3ZvUGZPQW5pSVNSKzVCalhPOFBxUE81Z2U2UE9MTktvVXR4dngyVVRTZ0ov?=
 =?utf-8?B?a0tCaTRnSjNxbzZqbjBhb3dXQ1M2Nm4xMGFJUnk5K3YzZzRnZTE1cGNleTJU?=
 =?utf-8?B?aEZMV1dHSkt2TDRreEN3bDJIZ3h3QisyY2FmNmgyT1h0b0NxaEttbVRWN01L?=
 =?utf-8?B?WVZaOUpFY0ltdmx4Y0V3NmRmdWxqQXd0K1NMbmI3bkxvK09ONitGQkw5VEFF?=
 =?utf-8?B?K1dqZGtOZWlrcjVOZUJaWGVSTWFQVFNQVFk2TFE0YjNpY0d0Yk9Sdkhod21M?=
 =?utf-8?B?aHZsV3dSQWlGR2V5eEoxTmw2a2JSYklVbktlZys5WXFjQnp6blNZZmlFUmda?=
 =?utf-8?B?RkRwNUVYQzRRT1lhWjYrSlppU3JpUkd3M1BNS1hlMWlJS0Z6NXJJbjFST3pW?=
 =?utf-8?B?R3VMcUpBeUJwdG9LYVo3YUpZdmk0bGx4SStqM1R5SFZ0dGJSQWpKTlZkZk9H?=
 =?utf-8?B?cjhCc3ZuVWtzU1ZveTdaMzV5ZS9MSFoxY2twSzMvb1YwbE1DbnN6OEV0T1dm?=
 =?utf-8?B?ck9vU2FxV0FMeEl4VitlWjhNdDVURWlqVGJJUmFtT3haY01DeER6R2Zjejdt?=
 =?utf-8?B?WmhqTUhMVnphMTg4S01EMklUWWZKdjRVSEtTN0k2U2xNeHhEZWhkajRvYlNn?=
 =?utf-8?B?VWIvVkE4c3owSVFsMkNMaG5wYy9jV0ZOV0lEZUk1TTU5R3J4N2RWTzZKL3Bk?=
 =?utf-8?B?TW9zYkR0enpDM08xQ2x3VS9ZTnpBZ3MwTGR2YWFNeXc3VitVUkxZMmFXRTly?=
 =?utf-8?B?QmNlS3k0dnFvenRkYW03Mko2cHc1NWlrVzEvczYrU1NnSGczaGUwc2M3Q2l6?=
 =?utf-8?B?aEswc01HZ1J5dkduTDIzYXYveVJoREJ0UmxNRmV2Y1ZYaEkzWEY1VGNlQUc1?=
 =?utf-8?B?bFEyTVVJdEQ5QWhKVFVuYzk2dnZvVlpDUkkvNUt3TlJUNDVEWUZkWFpkV1hv?=
 =?utf-8?B?SW5kOW04c2x4OTdQWHlBT2xKS1R2NEIvazFBVG5Kd3J0L280N0FvNks4bGRT?=
 =?utf-8?Q?68Vt/lGYLcjcA9Zc7b?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c7e51af-17c9-43a2-1214-08df509e154a
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:00:00.2803
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r5800dXkK7bjQn3EN1AAhbmWGasw0T2z5tNL+zfVG+isPRFfoB0EG2utf8IPehxa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8979

> Upcoming RISC-V IOMMU interrupt remapping needs to map every possible
> host IMSIC target into one contiguous MSI IOVA range. MSI message
> composition then uses the target CPU's position within that range.
> 
> Build an IMSIC physical address array indexed by logical CPU.
> Require every possible CPU to have an initialized IMSIC page before
> publishing the array. This preserves physical address zero as a valid
> target and guarantees the array has num_possible_cpus() entries.
> 
> The array size and each target's index can therefore be derived
> directly, without storing duplicate count or per-CPU index metadata.
> 
> Signed-off-by: Andrew Jones <andrew.jones@oss.qualcomm.com>
> Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
> Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
> Acked-by: Thomas Gleixner <tglx@kernel.org>
> Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
> Reviewed-by: Anup Patel <anup@brainfault.org>
> Acked-by: Anup Patel <anup@brainfault.org>
> ---
>  drivers/irqchip/irq-riscv-imsic-state.c | 32 +++++++++++++++++++++++++
>  drivers/irqchip/irq-riscv-imsic-state.h |  3 +++
>  2 files changed, 35 insertions(+)

Not sure what to make of the Sashiko comments, but the overall notion
seems OK

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

> diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
> index 960c71d6295ba8..e12392c170e6d7 100644
> --- a/drivers/irqchip/irq-riscv-imsic-state.c
> +++ b/drivers/irqchip/irq-riscv-imsic-state.c
> @@ -688,6 +688,31 @@ static int __init imsic_get_mmio_resource(struct fwnode_handle *fwnode,
>  	return of_address_to_resource(to_of_node(fwnode), index, res);
>  }
>  
> +static int __init imsic_init_msi_pa_list(void)
> +{
> +	struct imsic_global_config *global = &imsic->global;
> +	phys_addr_t *msi_pa_list;
> +	unsigned int cpu;
> +
> +	msi_pa_list = kcalloc(num_possible_cpus(), sizeof(*msi_pa_list), GFP_KERNEL);
> +	if (!msi_pa_list)
> +		return -ENOMEM;

This is kzalloc_objs() these days right?

-- 
Jason
