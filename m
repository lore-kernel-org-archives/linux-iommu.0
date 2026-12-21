Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797895772;
	b=TnfRRuRu64mSki7YWz0xzXnxr5RaCUXc2h2WCuggAvb0ruB+Va67HaHuHPAagqVgH1kX
	 Z6FPFVqjLi829pqxAOvvmf3yc2i0+HQXCesIwaaQ8KeCbMhUKI4HeEy320FQelZWJpMJ/
	 2O+S4KYO+lMslssw/nEQ1FIqxZSF8JJBzFLl+YKL+by6ORLyxvyLcPlEBhNVVksNpKxLV
	 2AVByiVkZ93/Oh1wo/w9vV8hYCAlhhoHLqrgFFIXUwVyBIGR5GEPmAlWV+qGthCWAgNW7
	 6qeurDsQ5Ocoj/GMEk79qcUqZuyM0y4UB5rEQLp8yVjftuV5c1ggvdplanM11kqACbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895772;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Content-Type:Content-Disposition:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=OVzSV95NY6zfM3KfK62d2xla1uZl4q8wpjO3zHfVzds=;
	b=Co/JK3ybVSjLUtNPDJHIfejASYoA8uXijj91qnTVAsufTfHBAKcF6UkqHaFH0BhoYKgm
	 KQYqaBsRTzZMlsvD20Pgh5+iSijLVieh+E0unkpgQ/KGGOXgNe79uXTOCfMneb5uB8NF4
	 0VVz8+Szd29tQstVxjVL3erqUMAgYyw2vCReMJw9iGxlZ+QTRJjpATMwxEd24pyNde/Ed
	 IsQFNFHqdQiu9982/hbZ4FqKVEOzFEDtXJvrXc0KDMFbRrqqvIFyuTPzhknm3l4TBgWre
	 samoDMSMM7/scNSl9keg6TZgLVKZvCCUif9XrX3nVxF4D0/f7TRl+dmRpdqMRSKLBEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O7m8M1o5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.11
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012011.outbound.protection.outlook.com [52.101.53.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F8F606A333
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 23:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F8F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O7m8M1o5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KKM+9P7nrWkYbLWXeEYBuLadVP0ygcPCPweIzfMKkf536eYj7LDgkVzTlO4zfiEta9qTWlolQO2dkD5wjCsPeYQCiq7MJXgA4k2n3Qlqd9dDBxtajenyqrBqb+oO1ui4Dinbp/ffGSlWcraYLNuzCSjYDcO554eByTdH0XrWALoViI7Pb2PpOXvA/NKJzV2Ika2hmVKCtgWqSC0yRpnqnHTiWmPVmH9k9RYkqJhiWYafbfoOaxm4EFP8I59k5XhtA92oGhBTSwjo+UjO4pXOabej1sYUJJxsw5EnHhELBQUL6oZXDfOnw0oaI55hygmESVAaW/e6ZdqavTarGwP25w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OVzSV95NY6zfM3KfK62d2xla1uZl4q8wpjO3zHfVzds=;
 b=g8Dq15dcpdV4eiWcpMUNx9e+jvb3ecqnyqRoCehtNLYwEyFJT6VI6rBBFslwv/9JVP+5RQfNbGR/sLbveaOjGxBm4xJjKtewfHK1DRQPm9S/15AhXx36jSLpM55sHNYYa05NNULf/ujXa95u/gpb0I5APAdV0RftTrFS3F+1dRSJ8myg3WW1WLsj1bss2Nmi4KiU6A0uEO1vfX55Z9Bp+vhgH11CAmQ2KZFj49udufK3dq3V0WKWY6dKwvHkEo8DmKFtHkvcjcyQP07M/8n1WxaH2e4nVe9xpXd8a4oUAzLfLCBQ6ZUg+gjDOU88iUlFfYJzTNkm0FHGkOuuotRqhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OVzSV95NY6zfM3KfK62d2xla1uZl4q8wpjO3zHfVzds=;
 b=O7m8M1o5zJq5CxD7qOhzbKoGOpudddkKYcw0mGT9WtCdu571flsGz9FDki25x5jIjyweuJ3Gz0eyNGMbtZLSUHK0w+Y4ndehS/FX/BHoOYSsAC7suje8/8T3eV2Y6c9zgO3n/Hg9fYpOiFPX01ZD8KwKXht1fy8tblO25HyynIVQL06T4J8SMQx3UUTAdVh8hknpp3QGEK1Od6Xf33KE1VS19bmNB3gTHFCc/26DN50eEzy7/ZQ999lLyoXlioveGcqWmAWscJagRGLsakC/FupZUKq3C5OvUCSNcXjc1m2Q7dWWR5PxpPom6kOfysj5h6VhYJBiO0jY7H0gmmHA3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MN0PR12MB6029.namprd12.prod.outlook.com
 (2603:10b6:208:3cf::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:29:27 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:29:26 +0000
Date: Mon, 21 Dec 2026 19:29:25 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: iommu@lists.linux.dev, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, Kevin Tian <kevin.tian@intel.com>
Subject: [GIT PULL] Please pull IOMMUFD subsystem changes
Message-ID: <20261221232925.GA401290@nvidia.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="wglVKoCw3o7XRVSK"
Content-Disposition: inline
X-ClientProxiedBy: YT1PR01CA0115.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2c::24) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MN0PR12MB6029:EE_
X-MS-Office365-Filtering-Correlation-Id: c579249b-0e6f-4518-e570-08df5fba40b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|10067099003|261009223027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|6133799003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	WJ6OVFS50aGInULXWZFS1POOC/UyVebrdclDAte1Q4cEt7q1040r77peafQfVuIEAO0B2BXn4JLUjFxXHxvS8r6YMbxgZdTTKNt5AgMdPr9+sTujdYmMdKwm6ofYN1Pf/Ipg7AWEehqpQXAwwdezWgkOTW6nb95BQYvvTXovRco41t2Wf1KdDCDgYJUt2s9NVpX8wUivxxtfg0MyK4MMnxhEewJJxQMnomSpw083DIz76KDPJRbmcId+66cE2K3zBXPhzFnJxe2EQKCD3Rf8XiP/CmIBnNTVK3Ei9BMLhTnCp4uh9j+rOvrFde9ftXCgy3BiTYqzoMxBHMoEZ9K2IroBUJ6g60UiSWswgc7lhBvJPXYsA+uv8qsDeGRZvVpYmcoWylbfn1Ev6Ghfin1N6MyOgQeIHQTbkpCt9GnvMiHbiujds8+wsfQUzpKh+cikK+F50S7f8O9vkTPc1jrdnHMYkePKrxYTHEyETrtAF3A/kcmLuT1rEsCsStGJgC5M7TYew6S9ptx/2ODtXy3OMLv3yc+RJCmD0P7tjhBHybVPw/X7Wds9rmNGRvuR99Gzb1jeKe8JZWeasAGChfNEmctwsXJG+GJVM5Bmi8NqFHvNJECV1U/0vikSysuIQpBgwyrf6oQgNJbAkzeqPrzwdc9iCpYTivP5k8crptIuyrE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(10067099003)(261009223027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(6133799003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BfdwuKlXE1RDNwLhU7gU4skkGN4T4KfDaHlCj/BDr6HRjYf83dR+8jgJXA6H?=
 =?us-ascii?Q?ILd5UMvcHAUq3Qcfr2uMW0Edl5SqyJWt4YOtGjh0lS/fXuunzVKuJDEWjloZ?=
 =?us-ascii?Q?Wq6sP+mEQUmJejTotwVxiT/8rj3WeYyMYFzhiWaf5DwLqbyirtJ3nO2dA2XX?=
 =?us-ascii?Q?2eqosI/Crnzz31G1uMYwUtW06p6cHud322ISUo3U74f2UAjO4oL34Qud89dk?=
 =?us-ascii?Q?Yw47Dw3S5KV7SFl/cMCpiGq4GhzYc29EAngZiSynvAVkYWiyZ4QqinRRmGFT?=
 =?us-ascii?Q?KJ0EueYL+3zon/jiVSTzVaKj1NEblAkwzS48kKnZVTzRe6vEud1sYtkvy7EB?=
 =?us-ascii?Q?mjb/+uYHyVZfyCyu7Dj8O+7zjRauvbsZnIGQMYzp4Xh3EH0UwpKqzFYRtd/O?=
 =?us-ascii?Q?kzGwtzIf6vDG+Uu3rYKFFqEswwsA6yVckniks+I/wKIzlglfD7JMFZI+u1Zs?=
 =?us-ascii?Q?7W0JHEmM28pOTLr/bg4RQn4SMqkGaEu+CdRecrHsDbbvUqskU7nrfq1javiE?=
 =?us-ascii?Q?z2aVrPq2xqy1jWK/9Ik9/qJYYETzOmsRq+K1L8S41k5vzjJEaBHCQZ6W+C8R?=
 =?us-ascii?Q?WT5zGrYrNZU++Hz3qbtda1NE5r7BfTKJ0hIAGdCkoYUsBnAs/HuTHVXqvyhq?=
 =?us-ascii?Q?EI/ABPcWJ+DLtq4FHiGcO5BAfyq773bhFzMzXsEonGx9aOhPLJaRXGy1JazA?=
 =?us-ascii?Q?Q47JoXdVH5Nuvyi4iIaFVQ7z+XAq9RXqiJm4FKwlR/kdXjhEv+AizLs+Fw6a?=
 =?us-ascii?Q?RX5TTnio1imftnv0DeIvBKbIRHRX1r9xy+cTBHUAzRfBLOFJ42gAlwU9XZEi?=
 =?us-ascii?Q?IFWtBTOefgRpz0kG53/oVMXTSZ1oUrDCVmFZ9ha3eLm2IKfTKqbV18+41NSP?=
 =?us-ascii?Q?U9+xyxL/Lct1R1KCEuH8asnnf4tSMiO5PUhBnrO1EqafeTgFrcLMBOyVJu22?=
 =?us-ascii?Q?AhV4JIF4nejLt1Z61qJOU6dV+rh2tSdW8p96858Djc6FHZadoeSp8PX/4Pev?=
 =?us-ascii?Q?7OI6F5khYahtt715Oy8wdca+kfUhENKaJxx7WmjTO1ZJij/rS+KtMwFtk7ST?=
 =?us-ascii?Q?GuxjD4FftXbPU5iUJU43x/l5689uBBVey2Gy3aLkEnzb9ZrM/pkeNo2kgfI2?=
 =?us-ascii?Q?PNUK7cnAViI9DrZAoKIXbXQTkzqf6E29HWc2veS/X4R3j/HYn7M32LhhL9cI?=
 =?us-ascii?Q?XoGoeC/2HKw7NEA+3PdgR+Illcv2vW3m7ZJvz9247e7Oq3UYVFIZimC/gc+y?=
 =?us-ascii?Q?NIpe9bcb01nzYj59RQnUPc3JgMo//zzVpuqhHlagKiOYgrlqQESLaYbrLKRm?=
 =?us-ascii?Q?gcK8ZZaINbLaQpdqGCLVgWqS2EzZ3NwEZsG2AEc7hwuPAyenMECYyYzfQXET?=
 =?us-ascii?Q?9aYZgdvAixYWd3ZbRAr3hwoPSjH3KrqqexspKfRtVOc6curkgWbVX96LACZQ?=
 =?us-ascii?Q?JLO6KI+CevobICu6WyiSskL9mgJfY02cd+DsEHkvuf9+SYGUkseqcgM5icqC?=
 =?us-ascii?Q?8iKL1RJNmO/j0wID9Ql5+keaAW9NTtovnnMh72BUDMbPp1dI+7TpkfoqBPgu?=
 =?us-ascii?Q?KiDKPOCLgN3vNrvn+2mHGKvP31G5eSnp/8QMPpEIfbm7v2p6ncFdrMPyPb8d?=
 =?us-ascii?Q?prvcnAMfVGDtoDNJJoW5kif6nKadNpdcpyoVgy+BaHWc7+qffazLTmBTAqBY?=
 =?us-ascii?Q?2n7m1vIY2EspQP7cwznlP8mNa69fZgs8JlRNZrlYGDjenw0S?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c579249b-0e6f-4518-e570-08df5fba40b3
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:29:26.4739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vQcQxfObjNd8xoiF00putEd1rNrA2m0OcOv0bPBKGfk/Lcsj47TGqExrzXzw4VF/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6029

--wglVKoCw3o7XRVSK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Linus,

One small feature and a bunch of tool found buglets and selftest fixes
for corner cases. There are still more tool found patches I didn't get
to and will have to conclude in January.

Thanks,
Jason

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git tags/for-li=
nus-iommufd

for you to fetch changes up to d12d3eb3f966ae074e5bf9acc104650920ba6811:

  iommufd: Validate hw_queue dependency against concurrent destroy (2026-12=
-09 12:04:11 -0400)

----------------------------------------------------------------
iommufd v7.5 merge window pull request

One small feature this cycle, plus another round of bug fixes, probably
mostly found by AI review and some syzkaller:

- Two new ioctls that let a VMM avoid IOVAs that a PCIe switch could
  misroute as peer-to-peer traffic instead of sending them to the IOMMU.
  IOMMU_GET_RECOMMENDED_RESERVATIONS reports the host bridge MMIO windows
  for a device, and IOMMU_IOAS_RESERVE_IOVAS lets userspace feed the
  ranges it chooses to honor back into an IOAS. Both are opt-in and
  advisory, so nothing changes for existing userspace. This adds a small
  iommu_for_each_pci_mmio_window() iterator in the IOMMU core, which is
  also now used by the DMA API path.

- Fix several user triggerable use after free problems: the group's attach
  handle kept a dangling pointer to an unbound device, mmap() could pin an
  object that was not finished being created, and a hw_queue dependency
  could be taken on an object that was being concurrently destroyed.

- Fix a reference cycle leak when IOMMU_IOAS_MAP_FILE is given the
  iommufd file itself. Only files that memfd_pin_folios() can actually
  pin are accepted now, using a new mm/gup helper.

- Fix pinned_vm accounting in IOMMU_IOAS_CHANGE_PROCESS for processes
  with CAP_IPC_LOCK, which could leave the old mm charged forever and
  underflow the new one.

- Fix error unwind in the page batch code, correct the copy to and from
  folios in batch_rw(), avoid an unsigned wrap at the top of the address
  space, account the hw_queue page array to memcg, and fix the order of
  allocation in iommu_fwspec_init().

- Several fixes for the selftests: a UAF in the PASID check, leaked
  PASIDs on teardown, clearing the wrong slot on HW queue destroy, and
  32-bit build and format problems.

----------------------------------------------------------------
Guanghui Feng (3):
      iommu: Add iommu_for_each_pci_mmio_window() iterator
      iommufd: Add IOMMU_GET_RECOMMENDED_RESERVATIONS ioctl
      iommufd: Add IOMMU_IOAS_RESERVE_IOVAS ioctl

James Widner (1):
      iommufd: Avoid unsigned wrap at the top of the address space

Jiahao Xu (2):
      mm/gup: add file_is_memfd_compatible() helper
      iommufd: only hold references to files memfd_pin_folios() can pin

Peiyang He (3):
      iommufd/selftest: Fix leaked PASIDs on device teardown
      iommufd/selftest: Fix wrong slot cleared on mock HW queue destroy
      iommufd/selftest: Fix UAF in iommufd_test_pasid_check_hwpt

Peng Hao (2):
      iommufd: Move pinned_vm with the pages in IOMMU_IOAS_CHANGE_PROCESS
      iommufd/selftest: Select IOMMU_IOPF

Qihang (3):
      iommufd: Unmap the failing batch before releasing its pins
      iommufd: Keep group state in the attach handle
      iommufd: Validate hw_queue dependency against concurrent destroy

Sasha Levin (2):
      iommufd/selftest: print size_t with %zu
      iommufd/selftest: fix the unmap-all length on 32-bit architectures

Tal Zussman (2):
      iommu: allocate the fwspec before dev->iommu in iommu_fwspec_init()
      iommufd: copy to and from folios in batch_rw()

Tao Cui (1):
      iommufd: Account the hw_queue page array to memcg

YanXin Li (1):
      iommufd: reject mmap() of not-yet-finalized objects with iommufd_try_=
inc_users()

 drivers/iommu/dma-iommu.c                     | 22 +++++---
 drivers/iommu/iommu-priv.h                    | 17 +++++++
 drivers/iommu/iommu.c                         | 45 +++++++++++++++--
 drivers/iommu/iommufd/Kconfig                 |  1 +
 drivers/iommu/iommufd/device.c                | 71 +++++++++++++++++++++++=
++-
 drivers/iommu/iommufd/driver.c                | 30 ++++++++---
 drivers/iommu/iommufd/eventq.c                | 14 +++--
 drivers/iommu/iommufd/io_pagetable.c          | 19 ++++++-
 drivers/iommu/iommufd/ioas.c                  | 72 +++++++++++++++++++++--=
---
 drivers/iommu/iommufd/iommufd_private.h       | 11 +++-
 drivers/iommu/iommufd/main.c                  |  9 +++-
 drivers/iommu/iommufd/pages.c                 | 68 ++++++++++++++++-------=
--
 drivers/iommu/iommufd/selftest.c              | 45 +++++++++++++----
 drivers/iommu/iommufd/viommu.c                |  3 +-
 include/linux/iommufd.h                       | 12 +++--
 include/linux/mm.h                            |  1 +
 include/uapi/linux/iommufd.h                  | 73 +++++++++++++++++++++++=
++++
 mm/gup.c                                      | 23 ++++++++-
 tools/testing/selftests/iommu/iommufd.c       |  4 +-
 tools/testing/selftests/iommu/iommufd_utils.h | 12 ++---
 20 files changed, 457 insertions(+), 95 deletions(-)

--=20
Jason

--wglVKoCw3o7XRVSK
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRRRCHOFoQz/8F5bUaFwuHvBreFYQUCaym2VAAKCRCFwuHvBreF
YT9sAP0YApSFtJW0Ql8+MwVOx8J/h1jGsl4TNHlGq9wZGiVHJgD/Q0U+EYyQr3O3
cjTogd+ycj0dEUbScDE+5qo42K1o/wk=
=G14a
-----END PGP SIGNATURE-----

--wglVKoCw3o7XRVSK--
