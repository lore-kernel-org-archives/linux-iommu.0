Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796128411;
	b=jDnvl/sW8EImO4j9yAGfk4q0F6lB206wsfSP5plPJfW81ow9j/LVWmo/uTZCtPqwvC1u
	 OBx/z74MdxGm/S4JWOi3bp+UexYQlYeEF1FEZHpRG/A5kQskzF+DbSwwgtNapGGKUcrr9
	 SRaxga/BX5icWnaI0Hqd4p4//bw+A5k6k3wHLbnQUJMHUDzYthSle8nRE+qlIDN1HlGC6
	 3gV1M426FZvhKRdzBonRyuuWDoBWLYzqmikbfP9MKcdSnJ82UYVU4xqdruGINu7/l0rUX
	 SPo1DSFeGyRjZn5RXxuV3PiWw27sQ5ZF4O2F+Hf56vScBa88qKW+SLwzT+nGWat3SWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128411;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:CC:Subject:Content-Language:
	 To:References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kCW/RHmtY1hDqsFBQXEu9fF6HXUhXIZz0pLBxMkjpHY=;
	b=aQ2On5lOPLtH42njaceqpZAzK3AHI03Fl7L6YX0hi/LXb8tzsg511YZ/ZN1F2wUCJfWl
	 4A0TLpXJ4Ft8Rmgzh9pL2lmFwjOljSCddx9uzV95+l85tEdw5xb7Pwan0+TJ0gUtnPW5v
	 X++BgzC3BGGRVN7O7PuntBLmBQGjYU9SvHgoaq4eelOw+y38qVUgflEv24ZxaPinZ2gGB
	 lU2vz5WBw55jKeW9i8x0urNttqJR/rQ9MHJUCN3N4lQJoZZOj1ZNu1kNpKMLwF44gRpaL
	 97Hz0InYYtl3pljbnclx/jsG/fSZ+QGxi0X5w2bYqrYrILbI8zI/S0iRGn8iOW3KwqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="TDE/mlC6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.38
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010038.outbound.protection.outlook.com [40.93.198.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D964F606A31A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 12:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D964F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TDE/mlC6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R14xTF49RlLJQ8DyimEFtJp6yf/nkZKed1rrz2ULUMKC2MGzg5yp98LsO7dr3x0TNo/umxonAcTcixQqnvVu4/Hm+3BEWt4HRkFrYXO8IWzSJEuweRdyiTuoOLWiaeXou82clLIz6e8qisC/eXLzCxVagsSqWRHhCIaTfG8ESfmmUJlM6tQ/BPz+LinjX1MaO/3TGw3FQQ1ggQ+24X1ic7m/kkndWihIjQiRFh0rtSv1ETL7Umz9OE5WMrHjN/bEoxudMeqH4b78MZWVW/2rm0lK2Sy1NZAwtskNenKaguWI7Ye0BMc/frH4X5rvnOsBKFO8TbiLKS+Gy+TSQCDNqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kCW/RHmtY1hDqsFBQXEu9fF6HXUhXIZz0pLBxMkjpHY=;
 b=BOwVT/KUTCIQYSoHFVDFWok+5rH77t2gZ0lg/q0HlBTAFuoNsej3J7gpgPjSqtlR75OPRtW0+gZHOTLs8ng6y44U/QdgSKzYPif45U1DUxpR9PAkXOaCQp5nldKGKigbARZPI0Vc8P8uDXyBxD/lPsaZjEDdwzdK/bQk48WThFVQPpropLfu0kGPWzZLTwStdi5yfTPYO/lde/6gMUotemjVRZ0nz8XimYTGrLAJIcANlExdFod4Umkig85k+RBc0DSt/shIoJtL2/8wQdRwbkL4ymVb0q3MKwYW7NLCh1DR76PE8KVm35aokE/gKgVZL+Guy0GUm8KlevUUGF/6bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kCW/RHmtY1hDqsFBQXEu9fF6HXUhXIZz0pLBxMkjpHY=;
 b=TDE/mlC6v3jEmZoJPDAJFhPM9WVEeGnSQ4TupMaq2gpF313PCRsH/C4XrS8km5Gm6YCBQus1Nmw8W3G4ZDbMIYmnG5mVbLQvwyH7ELG1GF36Gd+/Ufn1sKL8wj5ueCLfflqIyPNTjJtPrAaUHydXrsbCJVXGa4LMc1mUDW3sZl4=
Received: from PH7P223CA0010.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:338::19)
 by IA1PR12MB8494.namprd12.prod.outlook.com (2603:10b6:208:44c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:33:20 +0000
Received: from BY1PEPF0001AE19.namprd04.prod.outlook.com
 (2603:10b6:510:338:cafe::a9) by PH7P223CA0010.outlook.office365.com
 (2603:10b6:510:338::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 12:33:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE19.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 12:33:20 +0000
Received: from [192.168.1.3] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 06:33:16 -0600
Message-ID: <a2c6dd93-c337-4966-bfc7-1762e4aae454@amd.com>
Date: Tue, 1 Dec 2026 18:03:14 +0530
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <sarunkod@amd.com>, Baoquan He <bhe@redhat.com>, Jerry Snitselaar
	<jsnitsel@redhat.com>
Subject: Re: [PATCH v5 2/3] iommu/amd: Do not convert IVMD exclusion range to
 unity range
Content-Language: en-US
To: Vasant Hegde <vasant.hegde@amd.com>, "Joerg Roedel (AMD)"
	<joro@8bytes.org>, Adrian Huang <ahuang12@lenovo.com>, Joerg Roedel
	<jroedel@suse.de>, Robin Murphy <robin.murphy@arm.com>, Suravee Suthikulpanit
	<suravee.suthikulpanit@amd.com>, Will Deacon <will@kernel.org>,
	<iommu@lists.linux.dev>
References: <20261127100414.6980-1-sarunkod@amd.com>
 <20261127100414.6980-3-sarunkod@amd.com>
 <7f3cc0b4-075e-48b4-b36e-012a5423025c@amd.com>
 <b1df112b-5e97-498d-b0e5-1264ae45ef7c@amd.com>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <b1df112b-5e97-498d-b0e5-1264ae45ef7c@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE19:EE_|IA1PR12MB8494:EE_
X-MS-Office365-Filtering-Correlation-Id: 9981df08-ffec-485b-b6cd-08df4fa7485a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|10067099003|11063799006|56012099006|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|4143699003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	uPJG6Gd4h3qc3HtFdcyj735mSpm6dxUCU1mXFnizVpJzqaRd7Hz01MgifKEwoI+0kkbqQBXsulMcIbk9sBuaPzCxACiGd+O7ReQ/GVFzTc4ygZSOscR4XAhvO2d291rUegDviE5y3LGyp3+98ORyd+mp2W9fY9q8gNmj54dQZ99nxiw1Ar7kEtc/ZexNyEI05rIrjz2CTLvXDIsJQRjqdhwQ93K0ohjCA/8n5Y8oA1WsuNy9v6+iXL2Ihtf1sG3HfXDSjI+xQIjihQhC4oQbGLSL5RtcnS8xvEzuRuVq2SO4NpoYke4xgpxtxkK9PHpF+TxoQNS26SiqR1pnStolKlRG1F6mCXE/Rkoc+bOsY0YuuovRo+VbPRMdZhgaT6K120WlsdytHpPOHr4H+3KK0a+bqKx1duIS69DjoW75BPaNCtV40Qtc2KQBDOgsfAufxwkYOoflHfW+SEP00tCRRqDuEjbjAAPddFGk4y02NfWuM45HLqftL8PzSquHt2RKDg/BFfthwiY8VT1g2WGYwprIdQv5aj2/e3aWzsQ0gujZpvm33YpCv6FkFHsFN3d+egiLWAA0EP94oxtvtG8C8xTjto6cYecoGtKZsnLn/YIUptYMTopOhYgEzddehqxOucMqm5R8unF0yAFGqZaKxNfalU3wT5JD9i2JtzeeYpG9C/GZFZRKcELfq7N8/yD8heioaCNWtgwu8Ke8mWY5+A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(4143699003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iI8gzW2WvaKRB09MfGBRo11nayUjapw6/iszGivB2G/eHXBlH4VJ9xbfpKREHXOQFvmJ7YKugIL/6B35XMCwyZfGYbsnutcIYSSFMJWOFANbIx2u1nrBo+yxwiof2euvNC5jNxLTH0U1qBK/zJp8qsxN62daVPcA+WuztTMAAVFg8HH6DKIR+Ho0dSfPHKin5kla9LRoVZNPSINPn5YgcJmc4u3aROApYbJPZo1esaJJ39VK+Ea1+zOPY96yh6bwvLheYXjgdivQEGA2eaAIEKB7xSY7x89qQL3j2xk6QFPYXeAgtNbPhYXVYk/rBdmwf8oH/O1RSmut29JdZ+O2FgVY8+Pv25pr/q9hYNAhiT1P9c1Qq0a8bTjq3rPn0bOi0H/rxTYTD+8uxpbhWGku8c5tiPhfR8XV4o6qe//AdNnrg+dmPDheMIDTuJaX+NCV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:33:20.1207
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9981df08-ffec-485b-b6cd-08df4fa7485a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE19.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8494



On 12/1/2026 5:31 PM, Sairaj Kodilkar wrote:
> 
> 
> On 12/1/2026 2:20 PM, Vasant Hegde wrote:
>> Hi All,
>>
>>
>> On 11/27/2026 3:34 PM, Sairaj Kodilkar wrote:
>>> From: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
>>>
>>> Original problem was there could be multiple IVMD exclusion entries
>>> conflicting over a single exclusion range supported in older Linux
>>> kernel. The fix was first introduced in commit 387caf0b759a ("iommu/amd:
>>> Treat per-device exclusion ranges as r/w unity-mapped regions") and in
>>> commit 0bbe4ced53e3 ("iommu/amd: Fix the overwritten field in IVMD header")
>>> , where IVMD exclusions are converted to separate unity_map_entry objects
>>> in pci_seg->unity_map so amd_iommu_get_resv_regions() treated every such
>>> entry as IOMMU_RESV_DIRECT with R/W.
>>>
>>> The driver no longer programs the exclusion base/limit registers and
>>> relies on the kernel to keep the IOVA ranges named by exclusion IVMDs
>>> unmapped. Stop forcing exclusion entries to RW-unity. Store the raw
>>> IVMD flags in struct unity_map_entry instead of a pre-shifted
>>> protection value, and derive the reserved region from those flags.
>>> Exclusion entries are now reported as IOMMU_RESV_RESERVED with no
>>> read/write permission.
>>>
>>> Reject unity entries that grant neither IR nor IW with a FW_BUG
>>> message, and entries with unknown flag bits. Warn about invalid flag
>>> combinations.
>>>
>>> Fixes: 0bbe4ced53e3 ("iommu/amd: Fix the overwritten field in IVMD header")
>>> Cc: Baoquan He <bhe@redhat.com>
>>> Cc: Adrian Huang <ahuang12@lenovo.com>
>>> Cc: Jerry Snitselaar <jsnitsel@redhat.com>
>>> Signed-off-by: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
>>> Signed-off-by: Sairaj Kodilkar <sarunkod@amd.com>
>>> Reviewed-by: Adrian Huang <ahuang12@lenovo.com>
>>> ---
>>>  drivers/iommu/amd/amd_iommu_types.h | 12 ++++++----
>>>  drivers/iommu/amd/init.c            | 36 ++++++++++++++++-------------
>>>  drivers/iommu/amd/iommu.c           | 24 +++++++++++++++++--
>>>  3 files changed, 49 insertions(+), 23 deletions(-)
>>>
>>> diff --git a/drivers/iommu/amd/amd_iommu_types.h b/drivers/iommu/amd/amd_iommu_types.h
>>> index d1602144c160..0f4c3c65188c 100644
>>> --- a/drivers/iommu/amd/amd_iommu_types.h
>>> +++ b/drivers/iommu/amd/amd_iommu_types.h
>>> @@ -371,9 +371,11 @@
>>>  /* DTE[128:179] | DTE[184:191] */
>>>  #define DTE_DATA2_INTR_MASK	~GENMASK_ULL(55, 52)
>>>  
>>> -#define IOMMU_PROT_MASK 0x03
>>> -#define IOMMU_PROT_IR 0x01
>>> -#define IOMMU_PROT_IW 0x02
>>> +#define IVMD_FLAG_UNITY_MAP	BIT(0)
>>> +#define IVMD_FLAG_IR		BIT(1)
>>> +#define IVMD_FLAG_IW		BIT(2)
>>> +#define IVMD_FLAG_EXCL_RANGE	BIT(3)
>>> +#define IVMD_FLAG_MASK		GENMASK_U32(3, 0)
>>>  
>>>  /* IOMMU capabilities */
>>>  #define IOMMU_CAP_IOTLB   24
>>> @@ -890,8 +892,8 @@ struct unity_map_entry {
>>>  	/* end address to unity map (including) */
>>>  	u64 address_end;
>>>  
>>> -	/* required protection */
>>> -	int prot;
>>> +	/* IVMD flags for the entry */
>>> +	u8 flags;
>>>  };
>>>  
>>>  /*
>>> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
>>> index f8cf37a471f8..6d92fb5c81a7 100644
>>> --- a/drivers/iommu/amd/init.c
>>> +++ b/drivers/iommu/amd/init.c
>>> @@ -70,11 +70,6 @@
>>>  #define IVHD_FLAG_RESPASSPW_EN_MASK     0x04
>>>  #define IVHD_FLAG_ISOC_EN_MASK          0x08
>>>  
>>> -#define IVMD_FLAG_EXCL_RANGE            0x08
>>> -#define IVMD_FLAG_IW                    0x04
>>> -#define IVMD_FLAG_IR                    0x02
>>> -#define IVMD_FLAG_UNITY_MAP             0x01
>>> -
>>>  #define ACPI_DEVFLAG_INITPASS           0x01
>>>  #define ACPI_DEVFLAG_EXTINT             0x02
>>>  #define ACPI_DEVFLAG_NMI                0x04
>>> @@ -2742,6 +2737,25 @@ static int __init init_unity_map_range(struct ivmd_header *m,
>>>  	struct amd_iommu_pci_seg *pci_seg;
>>>  	char *s;
>>>  
>>> +	if (m->flags & ~IVMD_FLAG_MASK) {
>>> +		pr_err(FW_BUG "IVMD type %#x devid %#x range %#llx+%#llx: Unknown flags\n",
>>> +		       m->type, m->devid, m->range_start, m->range_length);
>>> +		return -EINVAL;
>>
>> We should print the actual flags here.
>>
>>> +	}
>>> +
>>> +	if ((m->flags & IVMD_FLAG_UNITY_MAP) &&
>>> +	    !(m->flags & (IVMD_FLAG_IR | IVMD_FLAG_IW))) {
>>> +		pr_err(FW_BUG "IVMD type %#x devid %#x range %#llx+%#llx: Unity set without IR/IW, ignoring\n",
>>> +		       m->type, m->devid, m->range_start, m->range_length);
>>> +		return -EINVAL;
>>> +	}
>>> +
>>> +	if ((m->flags & IVMD_FLAG_EXCL_RANGE) &&
>>> +	    (m->flags & (IVMD_FLAG_UNITY_MAP | IVMD_FLAG_IR | IVMD_FLAG_IW))) {
>>> +		pr_err(FW_BUG "IVMD type %#x devid %#x range %#llx+%#llx: Invalid IVMD flag combination %#x\n",
>>> +		       m->type, m->devid, m->range_start, m->range_length, m->flags);
>>> +	}
>>
>> May be I was not clear last time. Spec doesn't stop adding other flags, but it
>> says all other flags are ignored. So above error message is not valid. Please drop.
>>
>>
>>> +
>>>  	pci_seg = get_pci_segment(m->pci_seg, ivrs_base);
>>>  	if (pci_seg == NULL)
>>>  		return -ENOMEM;
>>> @@ -2771,17 +2785,7 @@ static int __init init_unity_map_range(struct ivmd_header *m,
>>>  	}
>>>  	e->address_start = PAGE_ALIGN(m->range_start);
>>>  	e->address_end = e->address_start + PAGE_ALIGN(m->range_length);
>>> -	e->prot = m->flags >> 1;
>>> -
>>> -	/*
>>> -	 * Treat per-device exclusion ranges as r/w unity-mapped regions
>>> -	 * since some buggy BIOSes might lead to the overwritten exclusion
>>> -	 * range (exclusion_start and exclusion_length members). This
>>> -	 * happens when there are multiple exclusion ranges (IVMD entries)
>>> -	 * defined in ACPI table.
>>> -	 */
>>> -	if (m->flags & IVMD_FLAG_EXCL_RANGE)
>>> -		e->prot = (IVMD_FLAG_IW | IVMD_FLAG_IR) >> 1;
>>> +	e->flags = m->flags;
>>>  
>>>  	DUMP_printk("%s devid_start: %04x:%02x:%02x.%x devid_end: "
>>>  		    "%04x:%02x:%02x.%x range_start: %016llx range_end: %016llx"
>>> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
>>> index 41ee4ad1dcf8..a417bfce0c89 100644
>>> --- a/drivers/iommu/amd/iommu.c
>>> +++ b/drivers/iommu/amd/iommu.c
>>> @@ -3153,10 +3153,30 @@ static void amd_iommu_get_resv_regions(struct device *dev,
>>>  
>>>  		type   = IOMMU_RESV_DIRECT;
>>>  		length = entry->address_end - entry->address_start;
>>> -		if (entry->prot & IOMMU_PROT_IR)
>>> +		if (entry->flags & IVMD_FLAG_IR)
>>>  			prot |= IOMMU_READ;
>>> -		if (entry->prot & IOMMU_PROT_IW)
>>> +		if (entry->flags & IVMD_FLAG_IW)
>>>  			prot |= IOMMU_WRITE;
>>> +		if (entry->flags & IVMD_FLAG_EXCL_RANGE) {
>>> +			/*
>>> +			 * Each IOMMU has only one exclusion base/limit
>>> +			 * register pair (MMIO 0x0020/0x0028). Older kernels
>>> +			 * programmed that pair with the exclusion range,
>>> +			 * which assumed at most one range per IOMMU. Some
>>> +			 * buggy BIOSes list several exclusion IVMD entries for
>>> +			 * the same IOMMU. Writing them all to the single
>>> +			 * register overwrites the earlier ranges, so they
>>> +			 * were lost.
>>> +			 *
>>> +			 * Reporting each range as a reserved region removes
>>> +			 * the one-range limit. The IOMMU core keeps these
>>> +			 * IOVAs out of allocation and never maps them, so any
>>> +			 * number of exclusion ranges is supported without
>>> +			 * touching the register.
>>> +			 */
>>> +			type = IOMMU_RESV_RESERVED;
>>> +			prot = 0;
>>
>> Last time, I didn't realize that this flag causes us to skip populating the page
>> table.
>>
>> Below comment is generated using AI:
>>
>> The spec describes the exclusion range register (MMIO 0020h) like this:
>> "Device accesses that target addresses in the exclusion range are
>> neither translated nor access checked". So an exclusion IVMD asks for
>> untranslated access to that range, which in a paging domain means a
>> read/write identity mapping. That is what 387caf0b759a ("iommu/amd:
>> Treat per-device exclusion ranges as r/w unity-mapped regions") emulated.
>>
>> IOMMU_RESV_RESERVED does the opposite. The range is left out of the
>> IOVA allocator and never mapped, so a device in a DMA domain that
>> accesses it now gets an IO_PAGE_FAULT. 387caf0b759a fixed exactly that
>> for the Broadcom RAID controllers, whose disks were not detected.
>>
>> The spec does define a "never map" IVMD, but it uses different flags.
>> The text above Table 111 says: "If IR = 0b and IW = 0b in the IVMD flags
>> field, then the memory range is not to be mapped into the peripheral
>> device address space". It is not ExclusionRange.
>>
>> So the comment's claim that any number of exclusion ranges "is
>> supported" does not seem right. The ranges are no longer clobbered, but
>> the access they ask for is now blocked instead of granted.
>>
>> --
>>
>> May be we should use IOMMU_RESV_DIRECT_RELAXABLE so that we can handle handle
>> both buggy BIOS (See commit 387caf0b759a) and ability to passthrough device.
>>
>> Is that fine? Anyone sees issue with this?
> 
> AI reported same thing in review for me. But I was not sure about this
> issue, I confused P2P DMAs with the exclusion range DMA accesses.
> 
> This makes sense and we should use IOMMU_RESV_DIRECT_RELAXABLE flag

Hi Vasant,

After looking at the VFIO/IOMMUFD kernel code, I dont think we can use
IOMMU_RESV_DIRECT_RELAXABLE. The VFIO (vfio_iommu_resv_exclude()) and
IOMMUFD (iopt_table_enforce_dev_resv_regions()) driver do not reserve
the IOVAs of direct relaxable region, because of which guest can change
the mappings of exclusion region as vfio_iommu_iova_dma_valid() returns
true for it.

I am not sure whats the best approach here, maybe we can introduce a new
flag IOMMU_RESV_DIRECT_EXCL.

Thanks
Sairaj
> 
> Thanks
> Sairaj
> 
>>
>> -Vasant
>>
> 

