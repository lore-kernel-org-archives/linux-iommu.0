Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320313;
	b=klCjzc6DygBa+Y2CYoSkTB1nJvrGxtSMS6okZRv0asAaiqM94YFdJXhTTekHo9pC2j7n
	 3eP5xCuXrV6kZ1Et45ed2Be7/npNBQ2ZnWUgggWQff+Aqh0eP983XkUwKO7N/3hJYB57j
	 GGsJurQCW5JelCfcRlt5SIS4z9DMWMHPpHD95Y97EHkOMLtcGBiafsxWbBjyIg4CsCHA1
	 DrQZnRxWE5/4lCKFlbZLYLHUtXK7BGCuCBxbXvTVf+7Xs9/Phg+g3YRZ28aq8mrcj+Dqf
	 cIgM8SGnaGlQiqri04Cx0zeyvroR5dHfEoNNS1HlTFmz8tLDpmb2y7eosTPNamTdd1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320313;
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
	bh=TyPpW0BIaH3TeW/2/s1HrWMWRDK0ycmSSZQq3dIJYu4=;
	b=oK3u1fU8DDak8hkk/T8UF2KsYuL6IhzQGGm6fDP1IOHk3MfGlo/S8ZtywCauTR51mdxR
	 IiXnOM9mAb0QCdx3hU9yAh5AuYTHpRM8YDhLepOUS5UGh0I045mtG8sLoIr9DpnbIeNxR
	 sCdTqkwbJRVkqyHZCTdZAGMZ1iYz2sr2JRwkH9llJaMy4fpI/KzVVg5G2nrgg0bT/2FIz
	 KulZszGcQSbd+xTGCtwBDfZvX3AJPKxBAwnUMjsCH4yu5disOhYnzKPfFF6J23H4S1flx
	 EJN/il8cq5ApNbsLfAzE1Cg5ucgj2GdM8LjM+Bc2TqiDZnPA37DsTY3sijz5ft5iahA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nTeOnD9Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.44
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012044.outbound.protection.outlook.com [52.101.43.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF259606A698
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 17:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF259606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nTeOnD9Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N15TSszAqsOuay4hj5oYKSoJJcAHeNRC3M09O3TR6szy+BW/gTnAxrubz5Dtmwl81JhLN1D7I6q+yxZxEza/71EIhIqYcxwcqu4SpSTbYJQ0rhw6jhQWIVnpUooM9CJJpKH0zy66mHk1kFpSdnBoB7uoCyftzMThggcdSxeMd3Q8w1biluXzpuERODyjnJpIwTv54hj3uhW1UEjZF4xMBrpvKYGaV08cS66NfaAUfCQRtslsSJvBAnaOwzvAOCNqtGgPLod4Sw9B2DpO+byYKPyat4bPsabrKVgdn88X7cbX+FTl1qVwk+46hdcM5QxPvJRPmDRVl0kn0VU0DLyd1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TyPpW0BIaH3TeW/2/s1HrWMWRDK0ycmSSZQq3dIJYu4=;
 b=s7Wdvjf2JgOEs1aH/C9PdOCmHy2BPd3mEcXz9r17fsVS4QPF7XctsEPbUArgOkS/9vxEjh+q9OMQpdpJA6tTwuDWYTOYg7i99ZNrJXqjzJiJTXMfE3t7Eb6rDyPFWGV/zHG56cfh5Csc+uGOpCxDNTgJP9rs5w9nIH8gPDC45SFfWOkyKMa2o/8+J2HwuBm/mX4pRKVnqOJVVSg0qO1dPD9pIP3I7oslSdiyWPCM2F/cLtledrlMJ1/oX4CgMXziDWsrBI62a6q3UmXGIV4imAkUuQO09jBgOhQmNAqOakipczF7INw12oJoCagnf7K5aB1iL+VlY/VgyIqRltI14A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TyPpW0BIaH3TeW/2/s1HrWMWRDK0ycmSSZQq3dIJYu4=;
 b=nTeOnD9Z4Ba2dfxVgnEnDmYgEShU9PUupxKjr1RbolOucjbbJKotsVWBHDXKOaSDCQsCZf/9/MShV/TZMuPmasSyFiO2rZvpa1CjpQ1sEzKFQWR2IJQkgIa+Lds86aQbXLpobol0zgvw4L0SD1dcfd5yUPRQ5P33GMO3zfFZJVMJfxo+gW3mRhOpWddVv5oxNe/VlToy7X6+7c15xTsMaCSx8i2ZMqAYPZfXuEAAbxWb0Sm0KxzeO06uu7CKd7RcD1DxBWK+RFF40RmqdbWg6DdZ9QYtbBTPmIvM39HwO05hpMtXwHh3+8NGFi4uDoaZKbyZHfS4b7zcOFhZqsM4lQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DM6PR12MB4042.namprd12.prod.outlook.com
 (2603:10b6:5:215::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:51:46 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:51:46 +0000
Date: Thu, 3 Dec 2026 13:51:44 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Andrew Jones <andrew.jones@linux.dev>
Cc: linux-riscv@lists.infradead.org, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev,
	joro@8bytes.org, will@kernel.org, robin.murphy@arm.com,
	pjw@kernel.org, palmer@dabbelt.com, anup@brainfault.org,
	tglx@kernel.org, kevin.tian@intel.com, fangyu.yu@linux.alibaba.com,
	nutty.liu@hotmail.com
Subject: Re: [PATCH v7 3/5] irqchip/riscv-imsic: Add MSI address list
Message-ID: <20261203175144.GM868208@nvidia.com>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <20261022154603.1374754-4-andrew.jones@linux.dev>
 <179623439658.978469.1721057549250097357.b4-review@b4>
 <axGhqIlxUZxYnclH@orel>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axGhqIlxUZxYnclH@orel>
X-ClientProxiedBy: SJ0PR05CA0120.namprd05.prod.outlook.com
 (2603:10b6:a03:334::35) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DM6PR12MB4042:EE_
X-MS-Office365-Filtering-Correlation-Id: c8ca1377-0c5a-49eb-a450-08df5166196d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|22082099003|10067099003|56012099006|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261026121527099003|261009223027099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	g+U9+9Kr1QlOi1YWztifkag47rNF5Enmjirei+hyYBhvcNBTMRRa46/fwBlV0AH16++lT1kMyhd4XXlYDMtLqoAkXzVcJxtKYdinKbFPfiCXimm/ar+E85s2tm1efJlpfMgUWbOK4wP6LfKVxF6MbWDpGwJi6/VHZqWzcZOpvoVNzIOTVD+CL8qlmIa/xUT9Mtyd6NFiG/aTeCTddXQHfto5miMWRtgQk+kBSjaqyB8f0maoK14wA45PzDvSIbJw4qHzp1I4MIuk0NuA3PC9c3wrr1R1Sk0MhTt8HZK+7iUKZsdTOUHZTw6+x9rT7SuaVkFeZsQqbnqhvEA1hOPH/QPLzW98P0n4OAcm0MGVepDiKYKO8oKuhb1auy7Y3JbbufwOkjUuvkZxEuyCLF3dnktTIgTYj22ubvPS3qRFOArG/uS0nO5WQWHarUyYWYab5uXGVV3/U68XW8WxYp/9A+sLixJtcoO0qURAKyWOxUYct5gZC25huhB0AG7oBWWgg04Hwf+UFCvzWC23Pl9IV3xHLKnNBmBpD6vX6vPH4ys1g/kOJZ287m19xIsK2CC/Eh+fiQe07M+TajQMXXNZTcPYRQ6SFI9VXZq/JgJvtIqfBs0c5YzekpPO49Pn3mYTlZ8VJfuk1K9AkLJ14vJYVQOc0dKwgC3pmSryIVvz19Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026121527099003)(261009223027099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VBTs5he6jbjeCGp3d5hWQ53m5XlCWzcA/EtSd8KYfngSJAuREt/09RSlFlZi?=
 =?us-ascii?Q?MUB9UsnfG8oFPwutVbXsJdnfl0XAHGgl04Rno2PqiWHMcswHzbiuni68j85+?=
 =?us-ascii?Q?5P1aZ/JMGbIvAo5pBfX6zt61Fl1QVnchomggf/woBhxfEU6N6OsHBS9RO5QW?=
 =?us-ascii?Q?3qeBnl8pLtlbiNvEREH8h9BFJvDXPBX5F7cDiaFNKES0llXpc6GBiAWIuB6a?=
 =?us-ascii?Q?9+u6LJONFK5cBrOlNXKg0zONVKRJYdDsKvSdyxxQa3+X2S1dKaiETq5bs1Sx?=
 =?us-ascii?Q?0+DXck6ehzlRJ1dcN2tjTjq0mL9ATN2j2OdsPoQHwA6StG+PVnuubYbCKQZL?=
 =?us-ascii?Q?35+QM/ywpuF6MPDZmYsmdOEZ6Bg+EsPfSeMMMcr0dJoABF3v5+xbjRqbIlLj?=
 =?us-ascii?Q?w8qJ/rbKMHhBi4P+h7Wgnr9Yscy7Q0NFLEDpyBZxWMqhztMWbzbDMdjxXmuG?=
 =?us-ascii?Q?UmtNx3x9Xdw+Nuu4OzWCMaTY4krw1NBAAYB4bjRjWmI37eZO0B6hdXCMsypo?=
 =?us-ascii?Q?xewYphg+jUIMD96qhsJqdRyeiAFvUvFcEtRSBzWvgWQDUeiydJ4qlk1FU9DX?=
 =?us-ascii?Q?67smtJOK2lYZP8/1JRkYbmKgGAhrcd+1L8iw1HTz+Ndy1IWq9Fq4NvmTqZ+X?=
 =?us-ascii?Q?jr3T0T5/OAsiKYtMjk1r5tBj83o+ofWsf1QY9udRlYtixxWL5JKJTzYRHrvR?=
 =?us-ascii?Q?vx1cyCssGbD8ewFdOoCRWBo6VMhrbC7LdA8AftnlCVX5rDbdh+wRVWCdQGcd?=
 =?us-ascii?Q?rIFBrxV9tnX/nRetGVhp0KpK3HjAb8Yq5Rm9Lzw9aHZj3MlFsWPANmqrLZm4?=
 =?us-ascii?Q?lxVoN9OxSoMDRFiwZriGhG1qUIEoAqKzYhFFIriYb6Cd759J0j+SZXz4w/Ha?=
 =?us-ascii?Q?qHNhGj0ZL/0D7HGt+6/vjwAdCdyYN3YHxVM+3HLKIqwLrWL2uWxdXOEmaUwl?=
 =?us-ascii?Q?NIuHR1Fmvwq+rHfg0n2Zkr1jeY03hngG5oVhbMwdOp4WiWAa8BanQql3h4jy?=
 =?us-ascii?Q?S8jF+Pt3924Uyjii8HgM7g2lDdyjXdTWTVfy0sRKC3x1zd1b2q9lpCOeBby3?=
 =?us-ascii?Q?HpdI5qvZui17Dk/4oXjcQ6ooYmqQoxYWHJxmmOkITV5cH9ZbRPuPIx7Vdc6i?=
 =?us-ascii?Q?PoPIOcq5VJzWh33ZHNt1UmA5uB0/DrtMK8rKhHUPeVytxl8ff9n5kZfLbnat?=
 =?us-ascii?Q?x2r4Fy4rSLM0C2RLy1zD+PcHzK7ND4vsKOzSoLoJ10dGriB/1dzX7q3U3IyF?=
 =?us-ascii?Q?uuvhHgELSCUvfyuy9rrrxkB+ZRWY7YAgvNKfKUrhVqrt0RGT1rWelKzCG2Qf?=
 =?us-ascii?Q?8Vq5XGMrJ6UVbcLt7XkI+ocaALcmXFkAGfXu1Z/QcG4nfOJ6BBGPr5RaC+9x?=
 =?us-ascii?Q?3feg+XXIDaOIxpcNzcvFBXlaVfeHh2I5DTjZX9dY8MI5bxcW7mw5LOHPytYT?=
 =?us-ascii?Q?X0ixFz2yYOMAHKzBPrCMiG/0ti/c9JaI9/LVCG7GGrOn9IJgcIobnKIhojf8?=
 =?us-ascii?Q?4PrL/1/Gb5QoOAAkd/zwfY5tHiZDsabcIHyhujAMaGmkDxggNKA1mlGEekCO?=
 =?us-ascii?Q?Bi28ydR1N0QfdyL0J9+c3jrexH+DBHbNuLqhauKiP2OKpsnW7k+axLEqxZZx?=
 =?us-ascii?Q?Pn3IapTRKTNyNSo0T/3NVlrDBli0d7Hx7nN9J8xIYW292On+jva9bm5rSFf1?=
 =?us-ascii?Q?gnhoLn3jVEeU83mZTTyS8mnYI+Gj74C5g66Zbd/s5yvR3iSf?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8ca1377-0c5a-49eb-a450-08df5166196d
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:51:46.5978
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GHo677jVrojFEbmUuk6/tOn+eSu8DaRq3wISjol4ZOEZD3QzG5DJhX856t0qIgIl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4042

On Thu, Dec 03, 2026 at 06:07:49PM +0100, Andrew Jones wrote:
> On Wed, Dec 02, 2026 at 01:59:56PM -0400, Jason Gunthorpe wrote:
> > > Upcoming RISC-V IOMMU interrupt remapping needs to map every possible
> > > host IMSIC target into one contiguous MSI IOVA range. MSI message
> > > composition then uses the target CPU's position within that range.
> > > 
> > > Build an IMSIC physical address array indexed by logical CPU.
> > > Require every possible CPU to have an initialized IMSIC page before
> > > publishing the array. This preserves physical address zero as a valid
> > > target and guarantees the array has num_possible_cpus() entries.
> > > 
> > > The array size and each target's index can therefore be derived
> > > directly, without storing duplicate count or per-CPU index metadata.
> > > 
> > > Signed-off-by: Andrew Jones <andrew.jones@oss.qualcomm.com>
> > > Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
> > > Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
> > > Acked-by: Thomas Gleixner <tglx@kernel.org>
> > > Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
> > > Reviewed-by: Anup Patel <anup@brainfault.org>
> > > Acked-by: Anup Patel <anup@brainfault.org>
> > > ---
> > >  drivers/irqchip/irq-riscv-imsic-state.c | 32 +++++++++++++++++++++++++
> > >  drivers/irqchip/irq-riscv-imsic-state.h |  3 +++
> > >  2 files changed, 35 insertions(+)
> > 
> > Not sure what to make of the Sashiko comments, but the overall notion
> > seems OK
> 
> I couldn't find any Sashiko comments for this version
> (https://sashiko.dev/#/patchset/20261022154603.1374754-1-andrew.jones%40linux.dev)

Hmm, I don't know, b4 review showed them..

I can't seem to make it go back to investigate what it was showing,
but I also can't find anything online.

Jason
