Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796772716;
	b=hZsise2+H+nd/QFLf+MnyzEMBnBfRkMstKF8pL1Eal+TxaU5A7s3XIVRP1jnMg9XoZQ5
	 /uDFIJPKIlQe9Np5y+2qh0qjvzdmJWyKhmxyQa44QIqtydYaIJYVbb/C+UM6AzOKLBSGB
	 LybxziXcfKfgMYf/BLAbT4THpjv56vMYtqGP8Edob08vZ+o5ADzy+v8gWKN2wHXrEZ0Ru
	 7XgJ0gj2joQtHJdPpS31oE5Kv4LdyQBsHkcpStwyKqbeF9LeRsgpwh+8W3qLPZwxtTY7r
	 8cV3df5/qFA/AtZ9P1iC3inN2l7Avy202Lwhb8A6SuBhcj28G0zFTOCMlnPOngWVmTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772716;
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
	bh=3ssjZ9LfH5yQUQzzEB7Koz+N7KQJEh5WPbSFqE0Pl9c=;
	b=NhYfFI0PPQNC6p6J5QWp4nH0fMPdndaQ+yyeU67oP0ipomYXa8m3qxkEya/eA9mK5r6G
	 u1UgosS3DJAnyPEFIb0sdK5HPiU8y1Vcu3oqM/rZjmFVLzl1nrsELuaHL5XzkdR+9yd4B
	 h7cZl7kVJRYrsoM94HncrfKuYLK4DjM8GmG2VI2bEyJFfhP8Q6RBee0prkI+Ny3be4A+h
	 haEvjAP7ZZOp81IpxbelIwjZbrAlsjIzroLmoZAL/+r7Gb6ua/nV+6U6g7hqFqkF/BwCN
	 l0rGEcGDFS7AgZsCVtXD4eWzVb6QuCH8RHFm3qD3u4AGM0ws0PMfx2lYtlSCNsiBReA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nkFmB2Wo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.70
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013070.outbound.protection.outlook.com [40.93.196.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0BA606A336
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 23:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F0BA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nkFmB2Wo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j5W2RSe1DIws0BklnTedd72z23HMHrqs03C2dQMsXwN7zpykl4tgOx92pTsbBPp+GG9PvFiv/3lVmGmKDpyh408DuMJVeYdbjq6nBh+EHTm/4VvtkUZQZf4Y5E+wOqzd6sjqmTzjxZSUfGgh1WqimwZ7bty+N1A2AQ1eBngezGw70ppVqdGVEfD5dPTKQfkE9vWTNpYbs4+i38V1UfiYccKqJl761yya6GzZvvqWuSTGVXqlFnCe7njtzmbEyfHGDAzg5DdB9NMGkErPVZpEzpgOrwHCQvZgcG5RnSafQXYm2z8+iQX7OTr4MQDmFh5q1NqZJNVa7rpIK89LawvW5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ssjZ9LfH5yQUQzzEB7Koz+N7KQJEh5WPbSFqE0Pl9c=;
 b=S5ij5Rbu/yKx/1U7HIwP/WJIqbTKASg0v0KW9eH6Qx9XP7I1w8bvkLXNiI1xC/GL7jr312J3vMHodh5Dhe+GT6Gf/fyY/qYgCUUzx3e8yHbg06aCAm62SQ8YNFEgexgh4+zI/zetCn3NtMlHTzy4F2zPw8XAftZK8uJyX1thLKKasFZI4ugU9IrVtl3MnF5nepAFeh9CYtF0AUhZ9eZdoBgnsPS+9NBkKMUbNyyBEcQGUWFPkmPYJdI0QqFN5Jf7R20c+2AgVG9W9t2cQ9UMBvFazJ9YMtxs7wPEmfJTjtxd8ugP9KfXwAhSE1Cy9/PiGh/u6IeIJEs/VgjIg9Rh4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ssjZ9LfH5yQUQzzEB7Koz+N7KQJEh5WPbSFqE0Pl9c=;
 b=nkFmB2WoVuwOsYI8rQXc84C91uSqgB7/gGuK7jYcG/dir39cFrAnchc3rF3NOoKJulWTvfwPi1AU3099ZHw0XGJZC15MTFJDUYd51KJ2NvNbLytXZpAn7nLwB5kGZpJokzPY+Kz6xayjKcJc8yYh+xUAlfqC0o7Uq31IXH31P+7Lud1Ix1xrpVgzfEb/dsUqX99uBSUJjk28YLB4W3cNOXtlLewnVOn/y+x/A5VlJZpDG0ZFLLA2K2kf61FLZBSgRWNU6KgySD2pJne1eFPW3CHMc7jvHH+AYAnioy6sFBjjhdxTUMi38qkeHKRiblt2FBPNGpzn0r9PLpA9W9q13A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH7PR12MB6719.namprd12.prod.outlook.com
 (2603:10b6:510:1b2::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 23:31:50 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 23:31:50 +0000
Date: Tue, 8 Dec 2026 19:31:49 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Jack Pham <jack.pham@oss.qualcomm.com>,
	Udipto Goswami <udipto.goswami@oss.qualcomm.com>,
	Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Peter Chen <peter.chen@oss.qualcomm.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3] iommu: Hold group references across bus_iommu_probe()
Message-ID: <20261208233149.GI139675@nvidia.com>
References: <20261130071606.290149-1-peter.chen@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130071606.290149-1-peter.chen@kernel.org>
X-ClientProxiedBy: YT4P288CA0095.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::29) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH7PR12MB6719:EE_
X-MS-Office365-Filtering-Correlation-Id: 9708a094-2ef1-4da2-8799-08df55836f09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|366016|376014|261026140227099003|10067099003|56012099006|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261028144727099003|261026121527099003|261022105027099003|18002099003|22082099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	ALC+910Kx/gBKUM+0oSfeZ502JZLCdfCpFEtwySvZ453zXuVxFbfncAxMp0YNKKM+cNCVfKt0kEblkVL3QSfVYauoqSuXRwtHVUJEWHbX7pcSEWnYK6FbqOdVvonRPa+f5ZF5GoG0VrdosmjtI64FEAVSJ9c7jJG6I9XAZcJC8Dh8cjMZdCnjbdxoWNzQmNNpUsOG4O2Xogoacgm0xioFUw+sIb3kepMwyrpLN3s9/998lkkJwKw96TMlF/6lvZvcAkh4T7pGGhnL15gdjCe3YYdCcuG0QHpOfhBN6oFhHDKikqxc86+vc5kAIVajmEOa67ONEvJ16t1Ln63omdM7U6k9j/nGIDsVU3P4Tdx0JEKTJI5LKFlTIO3qMVwbtsG+jMuSGe6pfCUWNKQQCMDsHKz9vvs8Z+TPSiaMPxih6SWp0JSHfH9biSraDDd04on5obAZ9gN4i68+brOcoa7gc6qC/TBgzTxPjuN+rhxJCvOAb8gv6JSnpyFYAen6tt10+YIuV5nunGsyMyeE7vfNcBWwEUmJmyNPZAmxBXkRKjuiGOPAAcTp1bVWfYY6kUlv6r5QS3ikJKA6y+LTT/3bEclAsDbumFFnw9tLxCy1rfFWgVvGDmFaWqdlq43HPROfpQxo2srbctTKmYXMZC96OOJ63k+L2yydEi4MX3/Kls=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(366016)(376014)(261026140227099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026121527099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/pcC/BUPDVW42pUDQ8Qx21d+V3MUW8j1mQJA4C0VoX6VGTjOApo69c+j6p6n?=
 =?us-ascii?Q?cDyZBWqfsdfjAanoWxhNqXYNif/u38rsXPB/ltvjWjXM9xZ0AKwHbcdw+LME?=
 =?us-ascii?Q?mh7xoM/kxiPa9a6EXJ4L9n/xxBqwRcIxBafEAeO2r1sj2UKejvzLEjARiNE9?=
 =?us-ascii?Q?tvE8DCHnnarAW8uG9OvHTzWx6/3zvp3ZrbamYPvXlK33DBSWGlCW5ahiVdif?=
 =?us-ascii?Q?PmJBD6Jj5MaaDYzEXa4mV9LBtiBWm++kIgQcwaDaO3ufcnn59KdvJx5/SxG1?=
 =?us-ascii?Q?NRbuQX8kQ0N1VwpzQXR+13qxjjw5oahjfQJ6xzKT5uF292UzCWPVIdMF7uOY?=
 =?us-ascii?Q?mf/EUUO8mwC3uhAxW1/zmMWq+Zcu6U4lYy6mBnJdJvVsjeCTX249v7lSRIEb?=
 =?us-ascii?Q?Gp4YtmbeoUD08/RdPWfZyYshMPxCUd4N0BAz5BwHzEIQn1IFO9lhX+PgoVdv?=
 =?us-ascii?Q?yWip9VO1iqzV1YQK0rwgFxxK6xWVy/5tAMGW1ZREE6lTkTga9xAQzv+7sxVO?=
 =?us-ascii?Q?i2EdENc7u4RtHD3Tk3JuUt3MQ78psBdYFpcsRzpDK8TkoY2awSC5XZjC2L6j?=
 =?us-ascii?Q?NhG/AGoRRa420MSoA2JIth7sazVffSvDIMqTr54Rh1WkHS9CIbdWnXGH2YZX?=
 =?us-ascii?Q?JWPkipESuLN5ns3rVkD+OzrutK0a1eD57Bt1hntuFDXpczcflNFUBK2/P4Ub?=
 =?us-ascii?Q?l2F/hPVw32zI30UXwYOscW/2rverc9pkNz+/sMQMF9mjHlHxZoIhT4z0pbOj?=
 =?us-ascii?Q?rrls7G/XfzmmKDEPNeeytWVUGIHIn17GoJ7hPj1OE3+Wm1K55b3afFovNrUO?=
 =?us-ascii?Q?adEExwqb62FyUtpK7YBLcFkI0dfJhta8ae+QmyLSDD0ymBuMFi3W9aWJBIzq?=
 =?us-ascii?Q?Be4qeQN8QwogKe7iKHAnZqTzE4srTO+Zqs5xxl4npznzprIER/ImuMgqXcQQ?=
 =?us-ascii?Q?ZoTsdYgqntV8FDBbvpuhcs/U+4iuBvJbmGNcVq7kvKgfZD8ccz6mvIisg01a?=
 =?us-ascii?Q?1yBqOe22SkrWE1yWVvfoP+9FKrMC0oBBLguWlRUw4QhQW2sZSzprqf35e/Zj?=
 =?us-ascii?Q?c++RUEt1ayDoGi7FuojhEmZnQVVZvZlpP7uvIFyc+D/fN9BO+VyXzZ2Z2cUB?=
 =?us-ascii?Q?VBBuwyVZuaXU/AIX2E5ufPO8CkBu+CQgdpRLiKmU0DsBJiZXF6YkYDKT2yhM?=
 =?us-ascii?Q?g5N+gMMz8H5mbY2cuj0g+woPzt7I3A6b3VqNd6CyqJ9a1+l+JrA6UAmh1x1l?=
 =?us-ascii?Q?KbFB+ukOnjvrntY9l2zb0G3yhdx9rKGI19DdA6Lop+zxFBaXFk5XtW6zL7gX?=
 =?us-ascii?Q?ccaWy2aTW4fKsWcUl7OXTNqGGKZsNyAmzrQSbJ+EVG8hd/rLeSOciVYaA1w/?=
 =?us-ascii?Q?7kY03nOAhMzFnO5MTh2BUuxs+x3DF2qaj3kqUxPvKvJNZXcaOghXTE9+QMWR?=
 =?us-ascii?Q?l1VD18vYgbc4+sBxcMNQDVs2P1pF4zjw7qUK4Acxbi6ZM1M18SPfJSBvWn1Q?=
 =?us-ascii?Q?rNPWZePdwgxMZiYCXhzwaw239U+zSki95tEZLwGZRRPb2OTNFDdN+2vpGTIB?=
 =?us-ascii?Q?wufzcORkb5W1eOe9TnN/JOUK7sAm+RNz5VwMaSnSjRShunGaFF81PQDkj3Xr?=
 =?us-ascii?Q?tBBigvIfa5EMDkCEh8zi/6/EM4A3Ryq8Rbhp60Yb4BRCr+4pTjRc5PYeVpVa?=
 =?us-ascii?Q?42XmiUo/mx3EOcNHgZkSKQD7sa39Dpy9jjM+f6/FgvdoUu8A?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9708a094-2ef1-4da2-8799-08df55836f09
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:31:50.2938
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kyan3XsJTpuq5nD7ENfQUsQb1XWnHLUuJWMLFNJlvFbD30b/JezzfvAdUzoIZI6v
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6719

On Sun, Nov 29, 2026 at 11:16:06PM -0800, Peter Chen wrote:
> From: Peter Chen <peter.chen@oss.qualcomm.com>
> 
> bus_iommu_probe() collects the groups that are linked through
> group->entry, but the list does not hold a reference on them. Only the
> member devices do. A device of such a group may be released while the
> bus walk is still in progress. If the last iommu_group_put() then frees
> the group while it is still linked on the list, the second loop of
> bus_iommu_probe() walks and unlinks freed memory.
> 
> This is the "iommu_bus_notifier() being triggered during
> bus_iommu_probe()" case that commit da33e87bd2bf ("iommu: Handle yet
> another race around registration") left open.
> 
> It was hit with a downstream Qualcomm device driver. The core is
> a child node of the glue node, and the child references the SMMU:
> 
> 	parent@ax00000 {			/* glue */
> 		...
> 		child@ax00000 {		/* core */
> 			compatible = "xxx,xxx";
> 			iommus = <&apps_smmu 0x40 0x0>;
> 		};
> 	};
> 
> The parent populates the child, and if the child is not bound yet, it
> depopulates it again, the same as upstream dwc3_imx8mp_probe() does.
> The child's probe defers because the SMMU has not registered yet. At
> the same time the SMMU driver probes from the deferred probe work and
> registers, and its bus walk picks up the child that is about to be
> removed:
> 
>   glue                                SMMU (deferred_probe_work)
>   of_platform_populate()
>     device_add(T)
>     T's probe -> -EPROBE_DEFER
>                                       iommu_device_register()
>                                         bus_iommu_probe()
>                                           __iommu_probe_device(T)
>                                             allocates group X,
>                                             queues X on group_list
>   of_platform_depopulate()
>     platform_device_unregister(T)
>       iommu_bus_notifier()
>         __iommu_group_remove_device(T)
>           iommu_group_put(X) -> kfree(X)
>                                         list_del_init(&X->entry)
>                                           <- use-after-free
> 
> The kernel dump is like below:
>   list_del corruption. next->prev should be ffffff8064a984e8,
>                        but was 0000000000000000. (next=ffffff8064a9a6e8)
>   kernel BUG at lib/list_debug.c:67!
>   Call trace:
>    __list_del_entry_valid_or_report+0x148/0x14c (P)
>    iommu_device_register+0x1d8/0x268
>    arm_smmu_device_probe+0x588/0x624 [arm_smmu]
>    platform_probe+0x74/0xb8
>    ...
>    deferred_probe_work_func+0xa4/0xf4
> 
> where next points at ->entry (offset 232) of a freed kmalloc-512 object,
> the released iommu_group of the depopulated device. That was seen
> on an Android 6.18-based kernel, but the code involved is unchanged in
> mainline.
> 
> Take a group reference when a group is added to the list, and drop it
> once bus_iommu_probe() is done with the group. With the group kept
> alive, a group that has lost all of its devices in the meantime can
> simply be skipped: there is nothing left to attach a default domain to.
> 
> Also drain the list on the error paths. Returning early used to leave
> the remaining groups linked to the dead on-stack list head, so
> list_empty(&group->entry) stays false for them and a later
> bus_iommu_probe() would never queue them for default domain setup again.
> 
> Fixes: 41df6dcc0a3f ("iommu: Keep a list of allocated groups in __iommu_probe_device()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Peter Chen <peter.chen@oss.qualcomm.com>
> ---
> Changes in v3:
> - Describe the real-world scenario (glue driver populating and
>   depopulating a child whose probe defers on the SMMU) in the commit
>   message. (Jason)
> - Add a comment in iommu_group_list_put() explaining why group->entry
>   is reset under group->mutex. (Jason)
> - v2: https://lore.kernel.org/all/20261112110747.1903321-1-peter.chen@oss.qualcomm.com/
> 
> Changes in v2:
> - Replace the step list with a race diagram in the commit message.
> - Add Cc: stable.
> - Rebase on v7.4-rc1, no code change.
> - Delete the LLM Assisted-by tag.
> - v1: https://lore.kernel.org/all/20260929070737.3798358-1-peter.chen@oss.qualcomm.com/
> ---
>  drivers/iommu/iommu.c | 46 +++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 42 insertions(+), 4 deletions(-)

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

Jason
