Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495690;
	b=rgpQAR/ZDR71M5GaWeozs4K6xdABEvSm8VSZ3qfle+unyfz9rgSZREDNiHMGLQrS7hFM
	 9ccnhaxFymQKRFgloDHoA72UOfP1N2jtAKpLFk+4zWB9lvvVL+V8x+zkbO3JTpu5a54RI
	 YorTfcj+XuJV+6bnjPjR12ytsGCs43egR4XXgz50qez5fSPgPLX4jGH48mNh9B0VWx77P
	 DVrLuHdD2kh6vBj773kfC5nUgShw3+UmrmA4f084HWF6cPNpKvSmLJyrCmLSDGrWVSpeC
	 Y3XvJOzhgQlGVxA3OrrXkgkHKbJ4AuubS0oKHPABPOiuo1NEPJocSCnHERTI1ruye9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495690;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=O+xZl29VsTMQVNjLHsh2Dhfpr0dFcN110ggsL+BBFa0=;
	b=Sjl3PkElxiR6cB8+KU6EdGP7i0NdvFIS2Z259EgRIjEcbsBFmLyikuNbopm6gz3Wa5XP
	 1VDADn4T+EnRW5KoASnp5zPGjPYlnoFcG+yyrcATOYS2JFIaSFqDPnmkEby6XpEyHiq9H
	 Dgo19eQ1XmVz/RxLjYlDsbs4pG1WZKFYVykX1uJytTvmLD7W2Zgs3xaY3ubSeIGl+35Rj
	 5o+QLYKIO4ZuVMIW/35km76MELi2J3dgAGHH1eyM6iu0wQW2ToaXqt/2KUT8/t4tjTbXt
	 3XEZMxW7jotSs+oPqE1Fv1ocXpgVPSntni2Fov6CtFq8/m8OxjOdN3W1J4shsn0Fetw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V8hJ6vbD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF411606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 08:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF411606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V8hJ6vbD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797495689; x=1829031689;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=O+xZl29VsTMQVNjLHsh2Dhfpr0dFcN110ggsL+BBFa0=;
  b=V8hJ6vbDxBZQHTTy1aZCg4eVxYdKJH8EoDC7+136tb5DPAWO8TpfBKKz
   KLi8+EAZXzOOywxdA3ciusJn4WmC9FqeS5sr+9wxJSDcABTVSN6pqnsym
   aZzqivzmFBP7hkYIMiA9WYthJbU54oBXnr54T2zrUPlKa3ewXwmg66k1w
   V9m+aL47BJvj/l3BNrWu43/SnnuQrxRcc5SCR9SVEp624Le7iKRXCj4F+
   V855Ol5Gtz9aOPg7YJx5/1GwPRyOkFOTzFR/1dBtOqGE3S7UfsbPc++BD
   l2OKRRIEt17Ld4qXZh6cz1GG6Sh9xBepNXEs7qBs5qKI/twnz+gb0jhU5
   Q==;
X-CSE-ConnectionGUID: QDgSdTVySn+CtTQudsyWzQ==
X-CSE-MsgGUID: aDW5fvjrRpqWNzhZDX7DEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6471402"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6471402"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 00:21:29 -0800
X-CSE-ConnectionGUID: uarsBoxrQI20jg+L+XiihA==
X-CSE-MsgGUID: gTaFk3vMRAGx34BokXjTRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17702790"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 00:21:28 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 00:21:27 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 00:21:27 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.71) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 00:21:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TZDo0Mfq+taEfmmZ7UOLvcI460OG3LIeE895DQ6JnJyP79VffdsR1GfQKgbSMuoq3jnOBAAr+LQo+Uq1uXsheWieKm7I4ISYm0yJDXQ9QYvqwiJNS2pkBXWLG0ob/duNIhp+gLryMdvSNyiVCOw4YutmPD8AIQ+4MIdIzqK6FzgkuIWhwQwQoScHSUpgm4pu9s8GVnyhY7umoeMnXMmhHgFFNQPwn7XDczpLvGBwNkq1gZSfBPO0nX7HmynCGfqTyqRPu0OOiDMQsM4mNXaIRTeAlCvz6Isiov2WjtgZn3vtWcmFGbQ2hn2IfIQit+DZ8JNJ6sOr76OKc7yMBU7F3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O+xZl29VsTMQVNjLHsh2Dhfpr0dFcN110ggsL+BBFa0=;
 b=nzbyxjedBfnzTOPAmat0nLL3/kqX9JhoLzKCp4YfJ5B7voErKptf56dcCpi/I9/cncEEwhKo6BUPPoGneYFZQdT1OHWdE3thT9KMn+XzVfTZnPQxan9wYGDPcabGznZda7gB33+hSZGyBkSgyQyKZK3JwDjFx+D1go9ZmGn1PH8AZopbJ6c+52gA5i5wmgkAXY2e8MMZnvfPOJ1Vn1mM1+ZW5kIrBTI33KwqMP6zUzUBrfHqV+RgF7BoBjyrNhpd2ItTJVizepuFxBFNJHN+XPpDA0mto1FsiB9xXjZXi3lRJNOXnmH4YVZwZ68Kvpf0K/4NR/JLkpKFP2DjhcOBuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA0PR11MB4527.namprd11.prod.outlook.com (2603:10b6:806:72::17)
 by IA3PR11MB308894.namprd11.prod.outlook.com (2603:10b6:208:61f::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Thu, 17 Dec
 2026 08:21:19 +0000
Received: from SA0PR11MB4527.namprd11.prod.outlook.com
 ([fe80::1058:e1d:9694:c2fe]) by SA0PR11MB4527.namprd11.prod.outlook.com
 ([fe80::1058:e1d:9694:c2fe%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 08:21:19 +0000
Message-ID: <b5cbd142-e0ac-4f2b-9531-e673c96c46cf@intel.com>
Date: Thu, 17 Dec 2026 16:29:41 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/vt-d: Do not set the PD flag in the IQE recovery
 wait descriptor
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>, <dwmw2@infradead.org>,
	<baolu.lu@linux.intel.com>, <joro@8bytes.org>, <will@kernel.org>,
	<robin.murphy@arm.com>
CC: <iommu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261216080911.3588346-1-guanghuifeng@linux.alibaba.com>
Content-Language: en-US
From: Yi Liu <yi.l.liu@intel.com>
In-Reply-To: <20261216080911.3588346-1-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2PR04CA0199.apcprd04.prod.outlook.com
 (2603:1096:4:187::13) To SA0PR11MB4527.namprd11.prod.outlook.com
 (2603:10b6:806:72::17)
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
X-MS-TrafficTypeDiagnostic: SA0PR11MB4527:EE_|IA3PR11MB308894:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d9465e3-975f-4287-c636-08df5c16ba53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|42112799006|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: jd8R5gqj/VDPizipayr1UQINwoVDHusEMbMiMxl2j6l6KwVbYvctSwlwpeYfgGGycxAdLVoOlqbaU1mo6/ye6aS5tgjN1W679nFKuwXVWuXG4D+WoT81bhxjuheA5ddxouB155Wn4vt0NqdNfQG7Tp4ItDSGVnaBIQR8BGxL8H0V9QtkHI5smHtkjSEW878yXjX53AzaFmR8AYdcXoutbUgoe6I5H7egT+/HF5KYajRxNxdyHdhJ2JT/DBWoSnlCAndYTvKOetEHeeM7fGkjLnrvnOie6hgJ4XEJsBKJah3TqtP1zL4+uBEQL+3l4iSDzb8Y2Gmdc0mBezD3jJnE0P7xgskFPnjZgDD10yPRToBxhs3PFSvNJnRhWssfAsD6hvUl9k++IgPbjcGE6cEyru88OkQx70+AnVMfIaYNXxzQ4HK3nJuMxbWllu1qgGvaJA1wW4ugIZvR6q/rNM75zV7Wbqe+ffKXSuFPRe7de6eO26VoYM8x/sspSmibsWi0xiAdHLG2HOp5BxJwRDOVkg4rlABuO5W5x2KbnUefFc1GGQnZZrm03l8oiRgumi2/y6xAYq+fcwxTBPrdf/gwCHbiIBUe9IZMq5Br97fnqMz3dIbAo1H906jZXkY4N76sY9X+AYXe3TwPtk7RhTeTkApUcFko5dI4Z1TcYde5nZ8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA0PR11MB4527.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFJNZUZLWm1nblhnRGFHUmtubHVUSTFCdzB5OUg0Q1M2eEgzU1dsQkI5Uy9Y?=
 =?utf-8?B?VmkwRkwwbkYvZ3VNRmp1c0k1NjNSVXkrQ0tzMkdrR09vUnFGNmdhbC96OVlk?=
 =?utf-8?B?S3M1V0hTNWFPcTBXNUlWNmhQbm51ZVZSbkJVV1ZidTB1bDlaemZTYXM1WC9n?=
 =?utf-8?B?TllRdUVlbVd1UXIyWGhDMGl3eGw3YnlHVEk5dDgwMlBTNkxBWDB5UHdrdUl1?=
 =?utf-8?B?UU5Ua0hDdng4bkV5blozeFM1Rzk0YmdVUXNDRkkvdldqME8vOWp6elM2YVpM?=
 =?utf-8?B?UG81b01LSDdOTHVLTk5jRU5vTVlSRHdvTHhoa0dCdzBhWkpxTmozdUdNZ2hB?=
 =?utf-8?B?ZFpEYWRzNjFCcysxem9zdk9uYVRZS1BReXdURFd5K1piWURPTE5mZVdXaG5k?=
 =?utf-8?B?NHp3UWg4SVRNSXdRZ0pOQW5ZQysrL0hlaXdjc3RxNHQrWE9DRStHaGhObVM1?=
 =?utf-8?B?V3VLd29EeFlOK0NmTjBkZ2V6K0RsTTYrVGRIeHc0U3JJNXppZHM1d3Bub21P?=
 =?utf-8?B?ZmJnSWtXSVFtOXNaaVUvV1dUVzlzUXJaTmZrc1BmeFUyMThDNFgrRnlVTG5D?=
 =?utf-8?B?QjkzYVVZUEZnYXJOVi9UVFc0VUkvTWQxVHROM2xhMHJnUmVHOEtId3Zrbk9s?=
 =?utf-8?B?RGxuU0M3UjVqKzVTU004Z2dsZDROZm53MnF0M2M4TGhUbkQ3U3g5cEhlQnJu?=
 =?utf-8?B?ZVdnemRsd1RMRW1BMm9Rb2ZHdzJBTmpKMktueGcrcElWNEZlVGlrMXZLOGlG?=
 =?utf-8?B?cVU3Tk1qNnFLTXFSRmtLbUc4T09sRGc0VmdIdDlkbWI4cHA1SncyM0UzR0gy?=
 =?utf-8?B?TG9oTXhnUkJReGtObkFQZjB0QnRkWGY4L1Mzc1ZKTVl3bEJ2a01zNFJBL3lC?=
 =?utf-8?B?V0ZkTFFBSWRzVm1NR0l1c2N2YnhzT2x1T3E5UDB1ZmdBUnNScTlFRWQvNXhL?=
 =?utf-8?B?czRnU2dZMTJ1Vm4zc0YrYlpYNXlqSUpyc01iSHBYRThWTTV6Z3l2cVBUM2VT?=
 =?utf-8?B?aEdZTndGZ3lXZWdOQ09NUzUrZ3BJR01PSjh3aXVKSkhwQ3pOM1FKcUtQbGYw?=
 =?utf-8?B?dkhVYklYcW9YaVhtSk1UdmF0ZExwNEVQVjU0Z29rYjN2QVQrdmN3RXdEUXVB?=
 =?utf-8?B?RE1EN2V5b1hjMEZ1bSs1a3cxSEZqM2Q5ODY4anBYOTZsZ3AvbWw5alNkL0Rr?=
 =?utf-8?B?d1lzV0R1N3VKVDdlWWpSeTk0TWRCN1dTdm1hcWZQaHZCdVFCL2xkNy91dVV1?=
 =?utf-8?B?VFJyaC9qTi9vcXgwd3U5MHRYTkIzQm1BeVJhZEhnKzVGVTc1MzM1WDB4bEJW?=
 =?utf-8?B?VjBmWDdxUlkrWUtOUUVoUzRWK0IxUkJyQmhVbE9ZRm5NVkhvdTFCOFJDL2xs?=
 =?utf-8?B?elF5U3NrN2IwVjE3dFpvQVhIcXZDSzJHbThGRG5GRFZUdGZFRTFIeHNiQmJF?=
 =?utf-8?B?Tno0a2xRUTNUa1dMNFIzSVhoMlNOakQ5QnhaM2JNRHJFWGVPYTU0alY2QWhj?=
 =?utf-8?B?VEpLM0ZNMUJ6eXYvK3QrNlZGendoK0NtdDhyMUVEbWNVbWFqMnV6Tjd1Z2lr?=
 =?utf-8?B?aGZlN1ErcHlWSjVpOG4vOGdQRmF1aGlVckdlbU9VSVhZbTZXUEU4K0RkdkVy?=
 =?utf-8?B?bklJbzh6eHI2N29sYWs0Ui9wVGNETUhkQVFsZVN1ZjQ4ak91SWs1a2YyZEVJ?=
 =?utf-8?B?TnAyamMrT2FhRmt5MTNQejl0Uys1WitLeFU4K29CK2pzaWZLTTd4bkhwQ29N?=
 =?utf-8?B?NDhiY1lyVFRkb05ENzNvakRCNWZNb3NOWTB0RkNRWmpTek1QVXhTR0tSRlVv?=
 =?utf-8?B?WmJEL0RyTmlxaXRwd05OdmZOTktpTGFrc2tBOXVYVnFxeUI1elJpUWY1NkZw?=
 =?utf-8?B?b2drOTBzM21lUm53dmR3Kzl4Qjg5MFhmNURJenJDSGpiSWx2bTVLaTVhL0p1?=
 =?utf-8?B?bnpBK3pHalJ5Z2hLOVpnRktxN1hWT3I3UGVqOXZuaTZmOWNPQmRKMzJZL1dD?=
 =?utf-8?B?V21sdnFuakNvTmtzTDZLdy9abnRuSFhGMGZPVjEyczF1b3pyaEtVcE5mamY1?=
 =?utf-8?B?Sm1nazV0UEZYcFRvQmFUUE02R0FFK3JmRG9LK1dxdzdHVldGdmI0WFZrT2JY?=
 =?utf-8?B?VEo4OStKUlVJL3dWRWVuc1RESGs5ZWw4N1NSTnVUUDBDb1VObnFqeU5saXN1?=
 =?utf-8?B?eTV2SWdHNFhsNS9kV1A5WDd4QmpPMWdWcnFMaG5CL1k1cDdyK3k2TWpVRXFy?=
 =?utf-8?B?Y0ZiR212bDloS0tycTNWUFBoV0tGQXdHc2R4U2MxdlgyY3lEbnkreEVvZEJy?=
 =?utf-8?B?ZXlDc1oyUnhqdnV3YVAvZWRvTUdrUkZsVC9pMFE1R1JLcEM3SExHZz09?=
X-Exchange-RoutingPolicyChecked: AHQeEYwr8XDpwPAiAJ3CiE0HaVPKkGql3lLOqyHMdAthq20WdF+8gouN2Xwc3M21SCGR3QRlyM4dmQ8cJKxLKu8oDnIo+4xKNT/Dp4tid3Pi/h3wvR2V+atA7biUxDpQ3oiE8Iju2vh8iF3cvnthzPGezD8yOk3B4zi9DhXGemDJ/875sOwI4/NtPf9ENX0R64p8cwKGy2bDNwTRrUmULzbJmC/IYJ8Qe86VrXVR4k2O6klx+eTqrx6gOBOWBqfYKGyga1YmihkrVf4v0u6sPkZNvH66HjtTs4O97d0FYfbxpUCL0PAtA3tJmSEt7lgKP20AUtQhFBKOInJYz00mKA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d9465e3-975f-4287-c636-08df5c16ba53
X-MS-Exchange-CrossTenant-AuthSource: SA0PR11MB4527.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:21:19.7984
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XA56HtwQg/4q9Q++U5wRdMaNyult6LXYl8VEP239jKtI/jeBYG0zGS3ib9iRaq3ub99uxc43xz/UkPYVpjGwAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB308894
X-OriginatorOrg: intel.com

On 12/16/26 16:09, Guanghui Feng wrote:
> qi_drain_remaining_descs() unconditionally sets the PD flag in the
> wait descriptor used to recover from an Invalidation Queue Error
> (IQE). When ECAP.PDS=0 the PD field is reserved (VT-d Rev 5.0,
> section 6.5.2.9) and software must program reserved fields as zero
> (section 6.5.2). On implementations that validate reserved fields,
> the recovery wait descriptor triggers a second IQE (IQEI=4); the
> recovery poll then times out after 10 seconds with FSTS.IQE still
> set, leaving the invalidation queue permanently stalled.
> 
> Recovery only needs the fence and the status write to confirm that
> the hardware consumed the batch. The nop descriptors have already
> overwritten the original batch, including any dev_tlb_inv_dsc, so
> the drain sequence cannot be preserved, and section 6.5.2.9 says to
> set PD only if Page Request draining is required. The normal wait
> descriptor path already gates PD on ecap_pds(). Drop the flag from
> the recovery wait descriptor.

a nit. maybe more simpler words for this paragraph. The goal of recovery
is to let hardware skip the failed batch properly and roll up the error
to upper level caller of qi_submit_sync(). So the recovery wait
descriptor does not need any flag other than FN and SW. So drop PD flag.

another nit is about the subject, may use "Drop" rather than "Do not set".

Overall, this patch LGTM.

Reviewed-by: Yi Liu <yi.l.liu@intel.com>

> 
> Fixes: 754d07b940c4 ("iommu/vt-d: Fix IQE handling to cover all descriptors in submission range")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
> ---
>   drivers/iommu/intel/dmar.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/intel/dmar.c b/drivers/iommu/intel/dmar.c
> index 6377ba97a9ea..e42fc02625b2 100644
> --- a/drivers/iommu/intel/dmar.c
> +++ b/drivers/iommu/intel/dmar.c
> @@ -1355,8 +1355,8 @@ static int qi_drain_remaining_descs(struct intel_iommu *iommu, int head,
>   
>   	nop_desc.qw0 = QI_IWD_FENCE | QI_IWD_TYPE;
>   
> -	wait_desc.qw0 = QI_IWD_STATUS_DATA(QI_DONE) | QI_IWD_PRQ_DRAIN |
> -			QI_IWD_STATUS_WRITE | QI_IWD_FENCE | QI_IWD_TYPE;
> +	wait_desc.qw0 = QI_IWD_STATUS_DATA(QI_DONE) | QI_IWD_STATUS_WRITE |
> +			QI_IWD_FENCE | QI_IWD_TYPE;
>   	wait_desc.qw1 = virt_to_phys(&qi->desc_status[wait_index]);
>   
>   	while (head != wait_index) {
> 
> base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c

