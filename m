Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755005;
	b=FQ5HXCRXrr3jdznaN4pn52Tvg2Qq9kEiDHVlz4aYIiJ0pHy3Z8tEeBxjH5hesy60GZeN
	 yVfZXhFdxH7MgpOMbXqiBYERuh6fXpuRwh8DBJVS/ZH6HwhdnoOzYpEt49tgiEdSqSxgx
	 zfkQU0rhf84JcBC9GPW0WvQX9/nQ1v00o7pAAna5xmPu9OEWXLzf+UK+OLkwJ4kYb2HsL
	 939a5idqLBkaploe3ao5MLnfrx1HsEhVWlY9gXyjNzXJ0unFF4vLRSpQYYOokEHiV0u+2
	 5QabxczXaY+BAQy8s1aqcgwxw+251KmOpod6jKmJuan7uin09qKPycMk3CZVT3KwCRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755005;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PeB0vvUc4UklwMYL5vpkPYaFayqVuVLE+ghhBKnHy9c=;
	b=k+Nx8bdIoA4SKdpVyMJG3PqmiuyOSYPL8a7oDeqxJVC+YQDMXE6PfkUs1+x+iPhAsetw
	 Qe6dtkXIFTmnDN3toPCYv48tSWzlspmynELHEEAOtFafdbYHxV8J1eihTBiKyu12jsMjo
	 2fWYt6STppSyuguEAyI9vBxDvau6Wbx5toIWN8xP28qkZwjYxAZ8s5F0fkZ38S/QJWjVj
	 IyYT+XfWp5/9J5ZUfQN1EOAcByBgrympV/yvQi5A/owvJK95si56pjMdCI10mbHIIVDUJ
	 0X0Rd4VLr8Iq7LDII9V55faCmW8vTu9Lb+gL4QE1qpqlUI8HvoEwBGRSVV06XTO9WXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JEYqkEnF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.3
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011003.outbound.protection.outlook.com [40.93.194.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AAC606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 18:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5AAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JEYqkEnF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VcXEqK3jkatUb3182AyQOVnVv5Tz/VBeWjFyu1OMHNqdqY45ihMDkY2kresPHlbHH59vAyhW3Lnkt6MLn9SKzU/jhX37990NWlAeG13+y6PCIMDpH4l0hb+S1IWFmhDcqQO8khTaNKecza/pQYUgq9tI3S58YlkJgzQNTG4U5rK/GONufcZ8G/ciT0sUcjsLcu4UytcERUEF5FS3JlVKzm+KwK4CYCuHakSTrmEdqO2LXULQYCbxn0Z0uOU9mga9iFSrBaW2M32iRy0ULnz0cxJND21mm2hlRYCNEf0lazLhvzp3HFmlO4i5ks+78ilQxZUeTqtbHVtgBswbGiX/7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PeB0vvUc4UklwMYL5vpkPYaFayqVuVLE+ghhBKnHy9c=;
 b=KdDL/i2C3RkS5g9/u3SoegKpk/TuR6YtqkSUbNyvoeUq9gWT2lFvr5fzMmaBQx6SrzNKZRT6QP3+Z+QkvUN8+udHGKyYQKrcq6MM2qWC50biQUoOPjJ/sho3++ZS8JPpsX8UopGg17lbl6ZbLq6EabhZRGpIOIFK1pv17aVJsmFRXnDrxXzOe347qMfkUDWzi0eS9YRh59rlXzBekW8ffaD2yQ/IhZNl5YmkDsjelCx8cLOQ9XwQMLF3fmmQnWyt3ZpTlz0XYazrV/2o72emIlMmWA/VMpVKEYjhHAPejOG1GFOBOl1RHzUh50Wj9IlySvKEVzCqr9I122/Lj3ekRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=gmail.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PeB0vvUc4UklwMYL5vpkPYaFayqVuVLE+ghhBKnHy9c=;
 b=JEYqkEnFBfdWH3BmXirWNLSTTzyfGOCdDuQlaKVdP8+3xs+zQPO9MUxSWD7TZW+53NNOtvsj/TTZ+Ysx80i7w0PqBu3oNgOZJ6v55ICLEvHVoddcXrgChRpoYxXbdY4tyCUB7N1vOSPtGuftnVmD4VtcZ2kNqbLsj6NGmWE70q1Fgz+Aflc2Am4Ih77X/yMmpqiVP1cgsoCQs0if6rpNDkfQ6CEVQwa8vqXlTA5FEvVMDQ6G/yf3Kfrnc/h5dJSK7r1AOdCi22MgqlM0Suizyw3cR07LvUl9dI2EyzGVMixxDQ3aD3U3VJn7yu7M//YZxnsiNeizR2R55SwIbYSl1Q==
Received: from DS7PR06CA0048.namprd06.prod.outlook.com (2603:10b6:8:54::24) by
 SN7PR12MB6791.namprd12.prod.outlook.com (2603:10b6:806:268::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 18:36:34 +0000
Received: from DSM2EPF0000000D.namprd02.prod.outlook.com
 (2603:10b6:8:54:cafe::6f) by DS7PR06CA0048.outlook.office365.com
 (2603:10b6:8:54::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 18:36:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DSM2EPF0000000D.mail.protection.outlook.com (10.167.23.7) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 18:36:34 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:36:09 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:36:09 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 10:36:08 -0800
Date: Tue, 8 Dec 2026 10:36:05 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Qihang <q.h.hack.winter@gmail.com>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, "Joerg
 Roedel" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Baolu Lu
	<baolu.lu@linux.intel.com>, <iommu@lists.linux.dev>
Subject: Re: [PATCH] iommufd: Validate hw_queue dependency against concurrent
 destroy
Message-ID: <axhOFX2YDUjcNZdi@nvidia.com>
References: <179559231210.4471.14931493215349444982@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <179559231210.4471.14931493215349444982@gmail.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000D:EE_|SN7PR12MB6791:EE_
X-MS-Office365-Filtering-Correlation-Id: fe53c126-7f2d-466b-86bc-08df555a2fd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|10067099003|56012099006|261102123227099003|261021135927099003|261021121427099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	cLZGnTo05iVW3bPe6q7cjP/eaQVj/b8zXuLTQ5FF7nqb9vqF9pXbKqguu+80RQzIbSCZrSnydOEudvKM/AnRf0l85u0uMhjp7XxGqWVD8Q0JhNo+a0VvPQWz1E4n1YuV6Vnhn0ecOs7J9001aVINUmXMCWClREAWc3Qf6JjDskcOH5L/8fzTgo6FbVkmlcnOZw0CczezoJ3/ZHTBOwTVqXVR8KrGOrJ/91KVCbFfRpgIah4RYKWLsAJQAaLqo5aaljnj/mHycG3qcqAk7IzAENLZ7UO11y7qKQdgbBonUckc5Dmq9ACSEEggt29uBdYL0V0rX2oe4ddLQ8MCET+3scSSPd5eSxQ3wKo9jrp85LjXlcvjjIin60vcPxSCS8TuZQav90qSX3IlXvGBlvkJXGf8Q/7YvVNfoHVaysYlPyfsBiBJpCv/GWWv1HRhXb5rS2wr4GNlWcrzxoj4G9RVgmn+SjxJ8mve3Rdq6563dZ3gQaaKQeItvzy9C/xr+H82nHIi93+2snmhGtf5XUOpIdpv5t4zk/ad9aPA2AIx3XC2xUTgkKheS9zXmJMt1Cj/EUsaRjJUuXnGQ4hrgPZ+AwUfUTuxJrJI2sAAhw7hS3ueFuGn0QalxrVM5Yh3WDr3MH+fXD2I1WRTwgWlMOeTUs+49RyN005XdkPkeX02VQw56ZQFeLMdM5d0bbjEp+2ULbXmWnHL8+rJ9m7xH0Ll4Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(10067099003)(56012099006)(261102123227099003)(261021135927099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XyXLUszBy01oMuBb3UW+klLruhtAZn07es/XCWxHCi0kTdziJNYLsVGiBHoy1qdpU96CK/feqvi8rkEw8O4uukfHVLTCrlHMFZIfgp0m8nYqEtsdajE5NYH7tFAZgFMT7mCH/Se+SpiaZywECdUMoeVrSSebyHejSLITTOgxjg727ULF9DRRqeK4EOdjiibKU3S9xKNAN5T/HYyVX/DH0gchour9KICm+ndzM2MHUCjvTe3dso1WIFx8TwhpawlGbupD198wQLrFQvZx5qRJ6r/rC8ZiLPva4z6vAlY9BVRchYL2Gu4yGTgVL0bKNCgnpGT59NSovRZ2bkueMzs8UNGTs6+hnPgzRIqsWSoTC9uj2X/8E5DW6cODgUSOqADoMen/FoGEXRhh+A1DAx9qQzhsPRJH2WgigI5cZ/zux67rsdx9z90WZfwg2OQ0Ffdg
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:36:34.6552
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe53c126-7f2d-466b-86bc-08df555a2fd5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF0000000D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6791

On Tue, Nov 24, 2026 at 05:03:22PM +0800, Qihang wrote:
[...]
> + * Hold the driver lock protecting @depended from lookup until
> + * iommufd_hw_queue_depend() returns. A queue that has not yet been
> + * published or has already been removed yields -EBUSY. Call

Given that it's either not-yet published or already removed, it
seems -ENOENT fits better than -EBUSY.

Otherwise,

Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>
