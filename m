Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263439;
	b=lwfGsKTkeRrkUCSHwwoZUcL3S9fHQzproGuGOJb8fwihYIswp6YrtZF4UNarFSdIMmot
	 EJumN8VRTGqswrO6ITmKK29CXkLHz5cxgR1Ccxs2/aZzE7/6/VzDtE+kkZ4TTOONc22Jp
	 qybBvVk9P2Igx9jtkyHeZORvioyLnZu9IhHqnVEJtL9Q+EF57XQYzilAbrmByWr556jft
	 a99xslfA9NrIENKn5z4NQYGKJujb/CARjD5RF0+5GhW7TLQvuUW5IbShxT3HNbLsrD95f
	 vDFw2/0TkFoySw28vvrSahZl3IthO6pDYg7D6kAGsioqRP4Bu6S0I+KI7g1U1/bxCnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263439;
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
	bh=CfsDK1JoFuwiqPh16pAESrikz+/8yQEdnZiyXfeBDwo=;
	b=OA4XHdR8XQpVUve/tWnMnJ9xKHcbwK7zfyLzKxvoUnXNTsok8tv+K3Tw7pVbmccoAd5+
	 Ih6+t1QYOOwoqs/GgiJGLBUYWVe+rqIYR+nKSkfrMcPJlN1wFdfilyL5/7vE5M986Q9h0
	 iDcw+gncMSvjB+LKoxIoP0UBBJwFzPA46X3yPfbS2jE0450K0U7HG4CP9pv0Pj/c3g8ub
	 M+p9P2NQD5+osKadNM2eGD2ZNQfBARdytZRMpw1nDpM3DZhRKoN3xSQleaTDiIkerbLSc
	 MzhoQRdA3rNxMAgTQF5pgsQegsBE4OwL5WrRP2oME5Cc2Q/o1ON2qQBSM1Lddy+VGEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Zh255sm3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.13
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012013.outbound.protection.outlook.com [40.107.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C8C606A31D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 15:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Zh255sm3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KKi7Yr0ZtRN9qKFXC8P4vLYAkmqEf/aPc2w83EhCuOCjA4SRUgZOfhSog/fg2zA3BUybV4NoqvVTDuJEDx5vgZCcrbPNBotncoSJ8YFQW9Aqkv9OK+FAQsEKjUOASBJ1brf5uVglzzea1hzmJUKCv5eAxZMHkQWxP4kiJIx3rcP9c3vx89kOYbXshvGiPsvo9SZnB6m9VtgyTNWIV7N23Y1CM6Hw1FlkNOrDkUYSkh9p4+6XkoObSZKuKbrhzasJIqdMDqiqg0RXNjn9LIIeJDr1jZZBz63GYMCwmCIN/3M5s4A06s4XQMUYDeICTShc0CxP0WIW6l8JH1RCREjuKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CfsDK1JoFuwiqPh16pAESrikz+/8yQEdnZiyXfeBDwo=;
 b=pipOX4NwNBbkjXWeNNKNJbp5RFHL8Yrzr/PCPuwNgQf/5kJTaAeMhrFVwvvD+f6ORsLDTJCWdUEW7U1urVJabzvLNi2IxToAqdjwO0/jeGxr7z9BVf8ihL0zBYi/CEewikkkkc6ewCgVrX7EDfKpjj6Rr83k9KCGpEQy0Jsub0zpYB6btyzOkJGWWTTL2TQFsXsBl+VUXof0UOOK4sCfj8qw3aPeyxArO7nCaaKQbQv4OgAfw1ZXq2cHecG4Zo1JX62Bw2DQJA7sdPVcKxwrHGrs2H1eycDzutOjCBY63mgqzv8D6pjjQ24xUmx7Jv0bdnG1WLtXix3qtBbVpTCrXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CfsDK1JoFuwiqPh16pAESrikz+/8yQEdnZiyXfeBDwo=;
 b=Zh255sm3RbUuNf3kzRF1ixgNKe2B4NhldlualXm3y8WrmOdVUVtu53v+T4YioxtR/zFQQBDe01Qd1j4uG6K1lRmAbGTk221zScyukFQiWf8qLWwtyuB+U7CnidWBoN3IWt3rFKTXv0tFfWitIUuUyImZVqridSTXtGjey9Thnro=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB6837.namprd12.prod.outlook.com (2603:10b6:806:267::10)
 by MW6PR12MB8663.namprd12.prod.outlook.com (2603:10b6:303:240::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:50:32 +0000
Received: from SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0]) by SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0%6]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 15:50:32 +0000
Date: Mon, 14 Dec 2026 15:50:17 +0000
From: Ankit Soni <Ankit.Soni@amd.com>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>, Pranjal Shrivastava <praan@google.com>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vipin Sharma <vipinsh@google.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Subject: Re: [PATCH v9 09/18] iommu: Add APIs to get iommu and device
 restored state
Message-ID: <bew2dfdcxqmebhvyr5debtvhk7o6pmownuabkvb7lxq7ym3xiy@yiiybx6qpr7p>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-10-skhawaja@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214011648.1324877-10-skhawaja@google.com>
X-ClientProxiedBy: MA5PR01CA0176.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a9::16) To SN7PR12MB6837.namprd12.prod.outlook.com
 (2603:10b6:806:267::10)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB6837:EE_|MW6PR12MB8663:EE_
X-MS-Office365-Filtering-Correlation-Id: 03a0ce7b-c03e-451d-7711-08df59f9fbcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|261009223327099003|6133799003|18002099003|22082099003|261028144727099003|261102123227099003|261026121527099003|261026130827099003|261026140227099003|261102130727099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003|261021121427099003|261021130227099003|261021123027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jjnm5KjHsHVoVkeEflkvX7HE2GHSRwBq8sX59AT9YgW5Y3f1YqxdoXLIXPc+YptR4QGoiAes2GrMYg1VvJoQc6vC958GXl2cCbwFbt0tr5ql08Ej+rA+RoKU+eGbM7fMbJt0abc7N9YHAeE1OL7DeCpkdwbOuhjbALnwQu7/QVmySIfbjk/lxF7rXk23PZsvMVyGocf4kDM3dLm8jHkyChB90ArRNLiOSgg997jY0z1dDg2804WguwzGwdFyModGQ+3dV9pqFNw0wJ9TH2C9mUg6NeX5uhqV7dFdO4G0C/ffY8D67ZaKdVaGT7zYdS5UHDHtnF0QAxAcmuvwO+CDjigcCsNV6Gft2Hve6dTsvz0U3aCnEfiXCUeQjLjhOPmprXkCecXx7Rj9ufzIciUc7wQSaliYdCGd69vJr8K4dOgZRP2D64xSyfMejOvV6EaVNcCFwXOcteeVEB0vPYlxJkI8ft7bGxST/O8zrvm8GwucHeRHk7Hl+xv+3O0lpJHh6ZAJ6CcvBcFVcm21m/16zD9v3oMr4MdWSaM1tdGM/cNkawItExrNmT0QJcW46UAbXjkOnzVDCZ+VMVLROAgzlxMEsFJKnWKd1SO+vLAoWETgqwI5/7hzEikTktVJPrFjUW6Xp9RtKttHgHjX8eqFh2ScyjpPcltc9Vkj543ltT8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB6837.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009223327099003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026130827099003)(261026140227099003)(261102130727099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021121427099003)(261021130227099003)(261021123027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7/Cb3AMgpGCGEfTMbDAb6on4rtkGRrHNY9arOc1NpTIpJV8R+xUwfChuYnAM?=
 =?us-ascii?Q?CqCIEDL3wTftK4QvzJSGrlC+2PUxyNrP6f8HwMpA18/8rIqgdvBzrTfuEpA5?=
 =?us-ascii?Q?hbh4q8x+y1pxapkLYA3V57NKA4t35K1AvG+qzP8B3GT7H7bdhIdbvJ5XKOj7?=
 =?us-ascii?Q?N4/l5+TvNXgww6Fe6j7NPQZ0MEAQ7JH3yfH53ayQaq0N11YRjkeXXLMjffVi?=
 =?us-ascii?Q?m4feaBIWypk/RLpszp6NMzSgnJSl07Q24aWlkPVg2qek/nxoVu1q9Zr8C06U?=
 =?us-ascii?Q?SG9D965e70JBAHhMbEFUaS4ktdZBVj/6mFEwK9foO0z7d6P3V524gnQNElrO?=
 =?us-ascii?Q?rFJmYBl0xzB0rkDZHGMDRcMvNLPgVnSaGNdE++jdYiKB0jo3OyXUzHrNiPTZ?=
 =?us-ascii?Q?YA7cD+BWnXzI4eYID5ldLhIMH4VDLJ+VDpjZyjNnPVcdghbCuQed9t71Cz9u?=
 =?us-ascii?Q?ZcQ0hJnIf3a4nZuFIcaDN+qLAC2uyBNiObDgtXD53mvYrOJUloyGucLgmN6V?=
 =?us-ascii?Q?lCoFx2gaTWU1Qt7vp1BjgcZ9JBiDPzcSyioMU7RctBJg5qp6oslB4vKCvBc5?=
 =?us-ascii?Q?0nPTeGHFXbYUui651IkZ3Yn8vK0qRQR9WUlPqkOyDolPXAIt+CjsjL0o23Pd?=
 =?us-ascii?Q?bCXP50II+YWm0XzYlnfvnbrHTwi+TxqCsW4HAxCu89YjmLbLbfgCtd4O2Vlc?=
 =?us-ascii?Q?Yw3rpjj5nnsgL4BCThpElpTJfCflRosQ7Q53n6LC8bEfPcwk1AExLGgz3DbU?=
 =?us-ascii?Q?PVZ6O9tn/jDPJXJcU2AjVC8JktBT1I0Jnuvdxbewgg5fHMP2T6uu6f8tNP3m?=
 =?us-ascii?Q?FCR2zyPAn8MtmQaai7L+YkgqYCgDjPEeZD334pNvaWcrKeUB/1/7O6+xE6IK?=
 =?us-ascii?Q?U+q2ZywyP5JuW5qQ223KRFg2TV64YgFbEtfnIiLqLCQVb6YUPeaEeRkTHzuU?=
 =?us-ascii?Q?e4ier22ofUQJcONM1ZWF2c9/gp6XdWqqaPhyogtjscB9l5ATSmAT7AgGRjJI?=
 =?us-ascii?Q?Qlf07Dk7X+8qOXICUqmvIUPDWYFwQkzPwkuv3y/nuGlJRqOVwDOt23IMl7hm?=
 =?us-ascii?Q?buzpimZKn+lxlbVUIFOML8eyxZid0vGbs6IZmFLLIsj9HG2knlXmJDoTlLjE?=
 =?us-ascii?Q?jYhN3grbu3kECVmBLIWM8tuMd7XIVB/21oZbVUDFrgBKjXCjqYQwFX9Ibosq?=
 =?us-ascii?Q?Jsco0LePYehhNI/+BwEoJ9YIbjnpPEjcInj59h+VOEtoDR6VybewYNQB+Ovl?=
 =?us-ascii?Q?wRkJLIN2BSO08geIUAb8S8/iS0pGwrcwaAoF8t0OUdwX5dCSd4S8AFvgOFVN?=
 =?us-ascii?Q?c0r57HOIPwSeQXP0sFPKb9+pUb09OguNe4hIamHGuLU7Bkg2nDdWh9khpim5?=
 =?us-ascii?Q?O3ufOonTgVNpJ7bauLcAALLV6YXb7Rj/JUpdEJ2Q2GAl9OQ58z6woYIhOoCv?=
 =?us-ascii?Q?VAYfh6kMGjGHlXezUl89fBSWi25hSJi88wS/rmWDKtglual4ewzXVnoOhRrJ?=
 =?us-ascii?Q?Eosr1VTzbEDK9o7WAMN6Ch7dZl1kJibsus2DFTrz3G28K0MjVqjPiZqkaLBO?=
 =?us-ascii?Q?XFBRAa2v7OHv0BXQO6dnYYU0hE13RloPcWv7HUGTRUYlmJnHeCF7CChGnHRd?=
 =?us-ascii?Q?Ghtbu6UiBDwAzMsij8vzBhVAgV6vU3RBe51sobhST+sGZYDc11Mn2UTxDqN5?=
 =?us-ascii?Q?MBPfZPlqJyEK07/9+3AfDFVVECHmS4VMVkYpGczOH7raqx0N1kPk1kXWSwh3?=
 =?us-ascii?Q?EAB9prIf0g=3D=3D?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03a0ce7b-c03e-451d-7711-08df59f9fbcb
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB6837.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:50:32.0477
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aOv8/DqtDUM0T3eh3OwSAyUncm8jIh3XB5MakHaK+XVPpq7dv2QOE+TAB1zxmOGntanoTyhYaIM22C6/yGayyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8663

On Mon, Dec 14, 2026 at 01:16:39AM +0000, Samiullah Khawaja wrote:
> The restored state of the device, domain and IOMMU needs to be fetched
> during boot in the next kernel. Add APIs that can be used to fetch the
> restored state of a device, domain and IOMMU.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Pranjal Shrivastava <praan@google.com>
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>

Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>

> ---
>  drivers/iommu/liveupdate.c       | 70 +++++++++++++++++++++++++++++++
>  include/linux/iommu-liveupdate.h | 72 ++++++++++++++++++++++++++++++++
>  2 files changed, 142 insertions(+)
> 
> diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
> index 07edd32dfaf3..22a42f5abe96 100644
> --- a/drivers/iommu/liveupdate.c
> +++ b/drivers/iommu/liveupdate.c
> @@ -313,6 +313,76 @@ static int iommu_liveupdate_flb_get_incoming(struct iommu_flb_obj **flb_objp)
>  	return 0;
>  }
>  
> +/**
> + * iommu_for_each_restored_device() - Iterate on restored devices
> + * @fn: Iterator function to call for each restored device
> + * @arg: Argument to pass to iterator function
> + *
> + * Return: 0 on success, or an error.
> + */
> +int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn,
> +				   void *arg)
> +{
> +	struct iommu_device_ser *device_ser;
> +	struct iommu_flb_obj *flb_obj;
> +	struct kho_block_set_it it;
> +	int ret;
> +
> +	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
> +	if (ret)
> +		return ret;
> +
> +	iommu_ser_set_for_each(&flb_obj->device_set, it, device_ser) {
> +		ret = fn(device_ser, arg);
> +		if (ret)
> +			break;
> +	}
> +
> +	liveupdate_flb_put_incoming(&iommu_flb);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(iommu_for_each_restored_device);
> +
> +/**
> + * iommu_get_restored_state() - Get restored state of an IOMMU HW
> + * @token: Token used to preserve this IOMMU HW
> + * @type: IOMMU type in preserved state
> + *
> + * Gets the preserved state of an IOMMU HW using token and the IOMMU type, and
> + * marks it as restored.
> + *
> + * Return: struct iommu_hw_ser on success, NULL if no preserved state found.
> + */
> +struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type)
> +{
> +	struct iommu_hw_ser *iommu_ser;
> +	struct iommu_flb_obj *flb_obj;
> +	struct kho_block_set_it it;
> +	int ret;
> +
> +	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
> +	if (ret)
> +		return NULL;
> +
> +	mutex_lock(&flb_obj->lock);
> +	iommu_ser_set_for_each(&flb_obj->iommu_set, it, iommu_ser) {
> +		if (iommu_ser->token == token && iommu_ser->type == type) {
> +			iommu_ser->hdr.flags |= IOMMU_SER_FLAG_INCOMING;
> +			break;
> +		}
> +	}
> +	mutex_unlock(&flb_obj->lock);
> +
> +	/*
> +	 * The incoming FLB data is only freed when the live update session
> +	 * finishes, and iommufd does not allow its preserved files to finish,
> +	 * so the returned state stays valid after the reference is dropped.
> +	 */
> +	liveupdate_flb_put_incoming(&iommu_flb);
> +	return iommu_ser;
> +}
> +EXPORT_SYMBOL_GPL(iommu_get_restored_state);
> +
>  /*
>   * The driver of every preserved IOMMU must restore its state. The IOMMU
>   * drivers are initialized before the late initcalls, so preserved IOMMU state
> diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
> index 55af22d6c218..e79c92245e9c 100644
> --- a/include/linux/iommu-liveupdate.h
> +++ b/include/linux/iommu-liveupdate.h
> @@ -13,6 +13,16 @@
>  #include <linux/liveupdate.h>
>  #include <linux/kho/abi/iommu.h>
>  
> +/**
> + * typedef iommu_restored_device_iter_fn - Callback for iterating restored devices
> + * @ser: Pointer to serialized device state
> + * @arg: User-defined context argument
> + *
> + * Return: 0 to continue iteration, or a negative error code to abort.
> + */
> +typedef int (*iommu_restored_device_iter_fn)(struct iommu_device_ser *ser,
> +					     void *arg);
> +
>  #ifdef CONFIG_IOMMU_LIVEUPDATE
>  int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler);
>  void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler);
> @@ -37,6 +47,47 @@ static inline struct iommu_device_ser *dev_iommu_preserved_state(struct device *
>  	return NULL;
>  }
>  
> +/**
> + * iommu_domain_restored_state() - Get restored state of an IOMMU domain
> + * @domain: Pointer to struct iommu_domain to get restored state of.
> + *
> + * Return: Pointer to restored state on success, NULL on error.
> + */
> +static inline struct iommu_domain_ser *
> +iommu_domain_restored_state(struct iommu_domain *domain)
> +{
> +	struct iommu_domain_ser *ser;
> +
> +	ser = READ_ONCE(domain->domain_ser);
> +	if (ser && (READ_ONCE(ser->hdr.flags) & IOMMU_SER_FLAG_INCOMING))
> +		return ser;
> +
> +	return NULL;
> +}
> +
> +/**
> + * dev_iommu_restored_state() - Get restored state of a device
> + * @dev: Target device
> + *
> + * Return: Restored state pointer or NULL.
> + */
> +static inline struct iommu_device_ser *dev_iommu_restored_state(struct device *dev)
> +{
> +	struct iommu_device_ser *ser;
> +
> +	if (!dev->iommu)
> +		return NULL;
> +
> +	ser = READ_ONCE(dev->iommu->device_ser);
> +	if (ser && (READ_ONCE(ser->hdr.flags) & IOMMU_SER_FLAG_INCOMING))
> +		return ser;
> +
> +	return NULL;
> +}
> +
> +int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn,
> +				   void *arg);
> +struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type);
>  int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser);
>  void iommu_unpreserve_domain(struct iommu_domain *domain);
>  int iommu_preserve_device(struct iommu_domain *domain,
> @@ -68,6 +119,27 @@ static inline struct iommu_device_ser *dev_iommu_preserved_state(struct device *
>  	return NULL;
>  }
>  
> +static inline struct iommu_device_ser *dev_iommu_restored_state(struct device *dev)
> +{
> +	return NULL;
> +}
> +
> +static inline struct iommu_domain_ser *
> +iommu_domain_restored_state(struct iommu_domain *domain)
> +{
> +	return NULL;
> +}
> +
> +static inline int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn, void *arg)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type)
> +{
> +	return NULL;
> +}
> +
>  static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser)
>  {
>  	return -EOPNOTSUPP;
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
