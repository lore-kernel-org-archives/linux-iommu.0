Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316861;
	b=PZap4vJbKHPMhPEAKzR6BV2yo23BXhs8oPspxEHWG9/Atdy2GnquQzkS6CqijFB7dXIs
	 /OzfFnD147irtMAeh+rrwWgUAwMNWjlw4JbNeBeuXw41n2XMuOVJ6AWivHhBsSAl+kQX6
	 PIaySzfTJkBO9BecsxlbcV6D2GyX+ep2rfGp8a17eyXaFbqJUan7elmLzWrZuvZoX5aOv
	 UcXjALkpYyzkaSqfM8y8KNqTwmFjthQ8QSVwsLeqVW32OjIjbyhUrZP52EDvCjBBmXHqZ
	 lK1JhPU3zS2U1WyhFAX2PEmexr9da55v/oZ2DJWfsapDvA6lI1CTcWnEuHoMAICf3fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316861;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=tkZh1oPlJHppSSxDA5cf5hPnVBaqF8pbTh2OjbPeaIM=;
	b=AL8tgzjGusr/38Q8sKakDrRwuY8mb1RAjPxUl/2bDuju8BW0BrbcHkpt2dETZIKrBl0y
	 SDYp+vkrsa/Qe64DHNEMmqekXmWPvTP/5+lP96/BQYoEGEb91FNoSiS+g+iMu2LRe/ynQ
	 k6M5zn0aaBZbaNAi+lyPp9veNXWcy6ZncqhYvaglW3QuRFqa4y8dGRkdStU1OTGqfuYPL
	 Ux2FNtyNrTWy/qAxaQN32dCUdNKiuT0T1HJ8v/qJ3El7KjtRmyXY65SHs9Pz+W7g+vPqp
	 CIv32seRX+XKag5JHf43XYgd9PNbQcHJ3jvysHQgKU8tDrNxTF9n60Zefhu+P7Tofbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=l7R6ZBI3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.6
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013006.outbound.protection.outlook.com [40.107.201.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B0F606A32F
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 16:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B0F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=l7R6ZBI3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tyI93+ExaeKF+W5jtFlyr1iXZ7Onw9LpQy4J7gdyrDgNNjsvQmXdpVmkpYZo5lhnIDNfGCunvg9oKN29FMwFpVwc0IhRfPpcgKur17BT47XxNQ2WRuz6YFpC7MCUi+noZHpxsB82sL2E/VPVfkU4y6kLkf2o6kP1pwA/5PrQqeyl6Llw8JZjUk53QxGc2xK5P5us53Gz4MtBugsb7++ktrp8UoUQRwxkDIBHFyTGYUj4+sOaqC6fxYwl7jZFHe8Urhz4HGVP9z0lR4kWm0GMXTaaKHubBEgsqQwY91UhYXdcLoTHn2Ito33hqRnaUo+RQodhmoTaxErltp1Dyq7Hhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tkZh1oPlJHppSSxDA5cf5hPnVBaqF8pbTh2OjbPeaIM=;
 b=SDzKPimHZUr971zlPRnbXs74hfy9ou5Bs9+XJir18yrjpmRHaOvwIWKg2h2w49FM8L+gi5RmjMdsA8QhzTL+Iu61RmgqGkxNx27X5vonbOzdr2+x8KyE10uO4hOJMFKc4GQd65sHNqvgO2lvEnacnJThOK5zXxHX0U3MzadqAQGx0GIcydDBH1EeLMvG1sBzkUPsLGaYPFKnfeOvumHJC9sd14NZKMRzzhs4sfkoIKh2hiBOWvnesok2M75Y9amRHPj6NxMNyVBIEPTUlkxKAX3yn+yazuL5NvoGnQKDYrZK1mFkeO+SWVkrXK/8sOBS4+cuLff2Eq3GnDcRBVB5bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tkZh1oPlJHppSSxDA5cf5hPnVBaqF8pbTh2OjbPeaIM=;
 b=l7R6ZBI3RgTG2SUBFmhgIMz2T/h2NdUGkI2zVMvunrCHimFlGF0Q8X21IntXNjDkqQdorvy7P0a+d+kqXhkDp8z8LPWBDf1+/zJFuTvyK6jxfUXj3PsFfqHcsRKpTgZQe6C2ny2gQXvQkE2SgA/62zU19PxBjTCKE7yrWsvsphs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by DS7PR12MB8201.namprd12.prod.outlook.com (2603:10b6:8:ef::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Thu, 3 Dec
 2026 16:54:18 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 16:54:17 +0000
Message-ID: <e7630262-81ee-4f3f-9dcb-4d049ae4555e@amd.com>
Date: Thu, 3 Dec 2026 22:24:12 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] iommu/amd: Fix init teardown and IOMMU interrupt
 setup
To: iommu@lists.linux.dev, joro@8bytes.org
Cc: will@kernel.org, robin.murphy@arm.com, suravee.suthikulpanit@amd.com
References: <20261127112710.208885-1-vasant.hegde@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261127112710.208885-1-vasant.hegde@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0069.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::13) To BL4PR12MB9505.namprd12.prod.outlook.com
 (2603:10b6:208:591::16)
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|DS7PR12MB8201:EE_
X-MS-Office365-Filtering-Correlation-Id: 54f3b950-5b53-4c97-9a5f-08df515e11ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261102123227099003|56012099006|10067099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	APVCeQv97nJ34hAtRWNkTCwBrQxvJhzSLYBCaLXihf14i7i5K4VxP+BpdzHVsfS13Soi4vm12pN7lak/3SqdbIfkPMHbO7WIxOcCHNAu3bzGudLo1huCFT1JDRzBMYxIuGH/QC1GbqlfG7TYyFif7oXzYHGs3oO0tzZ/NS6G0GiSGpkHfCQB3ZPuMBvaP/B9RP95sDFdjvnxdwwRDF9YkDV6zR55hmesXcv/S/3wiWZgmJ+awi5CPEycaK+pn/RXNaVbnJpqgPa28HiLP23O5c1AWWdD93uw4DRuiKLd1P75MZI+BhyO7Ih+OLFwd5AJHE9ezyAhuIbc3XdbEpi6S+uXdNl8fb357FCxz7trqxLj91bbMF3LLTiidMArh7rO/Hz+G0VzWO26AOpLZGRpLSHD7SNtml9krMLxo7tEBiYMnzAWVVIxQAbBgzrTTQ01efpRfzA/rhSsKnhNygBSkGDqHp0+FdW0Hml3EQRBz5EhpBD6q4+sevjtcl8Y2Rqtt1sQPjzZ8ePkZMedIYJR2KyqzVTYd0e53BGZQRkKtFZWOVzoRYRRQyaqN3L2LMsB/R1mPp8Wd0BgOe0bQza72jqMdfUclpGpuYRWQdjWWP9dv+3n9LNNH0R6E+Knj/fRkKDU3zzEvfVwneGTo9fV1E+ylOeYGq32x1xB+uYCZcw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261102123227099003)(56012099006)(10067099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?KzM1R1lOZndRcnlScUt3R0V6b3lwVUJ3dEVJNHQxaTdyeW5nb2lNQUl5MnRq?=
 =?utf-8?B?dzVTeFNGelJDOTIwZURSZ2JZeUZsTEZlSWt0NFJjb2VDb0MyMm12TFBDbFRw?=
 =?utf-8?B?eWRSSzZWL0JycWhCUU5KV0VVUDJFYWhaVWx1UkRKTGZTWFRucUlnOXpaMkJE?=
 =?utf-8?B?WWNmR0FQQ1AyTDUxdzFCbGhCem00SEVzbVg4R25QM1I4TWlQQUw1QzBmN1pF?=
 =?utf-8?B?cmFOKzF1WTRZd2lXUWN1cExjOURxTjZQcFRsK0pqS1BOdXhWYS9uUVk1eXJ0?=
 =?utf-8?B?VUFCVTVwcGNjK25YZVZsRStieXNkWGtjUDl3ZXRUb0liOHN1a01RVk5jNSt0?=
 =?utf-8?B?WnNZbGlwWCtBNjY4aW12alRramUyYmJRYzRxeEJac09FZFoveXJGK0Y1Qldh?=
 =?utf-8?B?dGxsWTlXQlFLK1dzSWgxaWtGV3RPNUswY3pwRTdPZjd1NkZ4TEo2WWRFSWgr?=
 =?utf-8?B?eGp2elcxZ0V1b3RzNmRWUzNza0lhRXpVb29oWmFpY1FDSGd0b3RvSHpTMUt0?=
 =?utf-8?B?SUJnNjN3NTBuTllKSzJNMk91NFovR0FFVG1lUjdSeFJRNndKS3NNWkF3OWcz?=
 =?utf-8?B?RlY2QTVYME1MUS9JMmxramx6cXMxUldOZTJTY0tnQTcwZU5LYVZSYXBDNnow?=
 =?utf-8?B?N1h4eWszejVyNURNWHFkT1R1bVFqSHh4YU5Ta3NRVitvOW5QWG5JMEk3QU9C?=
 =?utf-8?B?N0V6dDhOdkU2cWVDWXpBQ09wcXpxSXVUOGs5dnYvbHVkclN5MUhQVmNrQ21y?=
 =?utf-8?B?UmU3NlUrR3cvc0g1bThZbzE5VFhzSUlxbmt2bEJwTDh4aVFkY3BBcUsvVmRI?=
 =?utf-8?B?cURFS3Fka2xEaGdmOFEwWFFrelFGYnRMUGt4S2VPWlFyWGMwSzBrbzY5UjUy?=
 =?utf-8?B?UWlEbmpsWDZMYmN6OXpTTk9BemFXbHR4cDByVEVMeVpPTVlhSUgyamlDaC9G?=
 =?utf-8?B?R3VhbjVkTFhMZE93V2FOU0xmZ29BZjJZNTQwNDdTajBJbEJDWit0MXFlSFFt?=
 =?utf-8?B?cGUzeElWTE5xNzRKWjZlMSsvVmR1WTV6S3RwVklKb2ZBVXQ4MFBKT3hSTWxO?=
 =?utf-8?B?eFFES2Y3SXF0cjBHeUVpV0Jpb1d3K1VrMk9PSU40SURBWnF6YnVwdndFVWZz?=
 =?utf-8?B?WW1STmR2K3dCM21zMHV5Tlh1ZVVJdlJsMk9Uc1hwelNsVHFHeUJNU1V5cFox?=
 =?utf-8?B?UHEvWUt1dWxxblZBM3RXbE9xMGg5d2s5TnhJU0t2WFJqNUtITWxwNDBZMWtm?=
 =?utf-8?B?M01vTTZYOXhmc09BbkdxeUtGN0tVaHcvelp0czhPUXJIZnlzZjl5THdOVE54?=
 =?utf-8?B?NDhHWjVlNUFYbXRIL2NLdjRPVXA3Qk8wakFuamZaUDBpeVRaUFU3aDZrTCtv?=
 =?utf-8?B?T1hMOG1ieHlmZFlzZjN3SXhtT1pJaktjbFpCSW9Qam14M0VPZjRvc0thZFVa?=
 =?utf-8?B?V2FPUyt1MEZxWkFLOUw1WmNzd1JRSkNpd29pZmFvSDUrYTZiOW9QZTFRd0s1?=
 =?utf-8?B?L1VTMi9nSHpKNWhkczRpeXhLSExlei83Y3RBTHVGeVJzWWY5K0pQemxxZTRO?=
 =?utf-8?B?dWR3ZUU5dVg3amJFSkpXdlBmY1lxSnpMSkxjdWhqU3ByRkdNREdxZDBOVTZx?=
 =?utf-8?B?QTBML1ZIdzBWRSs5SElSN3AwcDJ0djYrNEdvN0RqT2xOd0hPOGJRQVFPdUhj?=
 =?utf-8?B?aE43dTRLT2IzRm1QNlJSWUpRY3Vha1BhOGpGQmNOS080VTloSXhndlQ5bDJB?=
 =?utf-8?B?TEVnSEdRZ0taQm1xZlNsU20zV1RTTFozaDJsa0pvRTd5MXB3SmVkYzdpbjRv?=
 =?utf-8?B?ZHdLWUZSbXhWR2FHQVNxbVlEOTRtcGsrS092OElWMXhNcFg5OVNyTUgyOGlV?=
 =?utf-8?B?M2NVaUMxVmM5N2ZWbUV5RGVvT3BmbGpPekZKc0w5ekZkNE96elRhSjdwMUs4?=
 =?utf-8?B?UGxwY0NzaDY5UURCTlpRRnk4UVh2RG1BTmJ4a3A4R0ljc0NGZGVrVFp6c1R5?=
 =?utf-8?B?UnpZTFg5M0p5bnVQMnJnZnRZbkRLbVorOUVmbWIvTDZKbStqazBKRDIvY0ZS?=
 =?utf-8?B?ZVJGUjNrVG9TSnIvQkFPei9jY3V2VmY0bHNlSTMxOW9CUTFRM3hISk1WaHFq?=
 =?utf-8?B?Q1BDVDd0cG9aSnN5c3RSVExIUmsrK3N0amJZbEFRR21Rby94M3h1UjlaRzRi?=
 =?utf-8?B?WmMxMmw4Nk94THZ3MG5ZeENiRUZQeVc3cUpMYUM4MWRWc1RsMFE1OXB5SW1j?=
 =?utf-8?B?c01MY3FWcXRSQ3FSeEs5cmxiaGpYWEZjR081WDdXZE9JdFFTeHlJTHNWdFJQ?=
 =?utf-8?B?ZFNlOVpzMjM2MXBZcGZtbkd0RkhKczV6TzZZWEJOeHdRYXdja3VaUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54f3b950-5b53-4c97-9a5f-08df515e11ca
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:54:17.8912
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PYNCrg/bsWQ0aHxp9fcEsdpvzqIJ1OWU7UtAeiHCzA65rYpQ3pDGgGOXqfbA3Jajwi512TpPvzEpPZo76KW9cg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8201

On 11/27/2026 4:57 PM, Vasant Hegde wrote:
> Init failure tears the IOMMUs down in an order the hardware and the
> protection-domain IDA cannot survive, and interrupt setup can select
> XT mode or drop the shared INTCAPXT domain while IRQs are still mapped.
> 
> - free_dma_resources() destroyed the protection-domain IDA before the
>   group default domains were freed, so ida_free() warned for every
>   domain released during init failure. Destroy the IDA after the
>   domains have released their IDs.
> 
> - The failure path disabled the IOMMUs and then unregistered them.
>   Clearing a DTE queues a completion wait, and the command processor
>   was already off, so every wait timed out. Unregister first, while
>   the IOMMUs still accept commands, then disable the hardware.
> 
> - The INTCAPXT irq domain is shared by every IOMMU and by the event,
>   PPR, and GA interrupts. Removing it when one request failed tripped
>   the revmap warning and left iommu_irqdomain pointing at a freed
>   domain. Free only the failed IRQ, and remove the domain once its

Applied this series.

-Vasant

