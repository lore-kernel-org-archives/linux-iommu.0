Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726293;
	b=E/mkdgCFeAuBKlNZFeBCSo3ZximUK8iFlI7eJaFPl25iPnaIpM2XmX93/Eaf16GTzLJr
	 K5GfXdJhhyn62InG/BR566TdmpGOSqLwySo2plq9RQuYi2amrUjLgLaXZMP3Sid7p7BYs
	 b66gseTKTZz6zLWfSYwbE7Yu/eh/un001CVJ8ZTq0IJvYlpy0z/KGBYf9spX8q8rVcxpi
	 8GDBvhuL+jnIkk74KMzadrkbtfW2/VTjvszDf5OFOIeU9YP1N/ollEOi2pIMJXIizEVgw
	 W+NgAW29IHxhmC9szaHA+WZKMrkxD38KidvsQMCL6Sq6/lFJejAGdTMW0kdtwhMey1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726293;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=AceylFuez4B18TmA4TJdSO7wETP+3M3tDbuVx5euHbU=;
	b=45gmLUTW0riOkluXqFeR2FAGN1RS73od3aEuro6zbthsrBMersLq03TJoaYSyB8w3zYW
	 kRM85GWO2y1PJ0ryyXAwrN14Nm4qBjIozcqiySSxZ6NJ1wfjqsLLEi1lbVbsdOlw4XK8S
	 ETvpMNwPHdohqDKtGeSoyBqohTJdxovylD5UxBTeL6WkUz4Fgc2Wx1TISUJ2ynzY81mcx
	 uj+dcHLx8jnS5scSCeWHvc3n3Vz5Udulv1cPCG175AU5+AI2FoAU5GYmql9OZQNVdwHl7
	 FpAezKev9q/HMq2rKDT9iug7Z8sGp3DRazZLh2rBx50q6/SZkSF+O+PkSzftxr4a7NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="GhK/WwDs";
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A696606A32D;
	Tue,  8 Dec 2026 10:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A696606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GhK/WwDs
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261208103805euoutp024986b5e94e9f5a7bfc8f0c0a73956ef7~vQQl3wKZe2534025340euoutp02S;
	Tue,  8 Dec 2026 10:38:05 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261208103805euoutp024986b5e94e9f5a7bfc8f0c0a73956ef7~vQQl3wKZe2534025340euoutp02S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796726285;
	bh=AceylFuez4B18TmA4TJdSO7wETP+3M3tDbuVx5euHbU=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=GhK/WwDs7KLC51wDe6mtDNcNxAHnlvBadzAc43PNIEHMkzs36SRn2ZbS1lYM/MTpa
	 SwiZExndDVCgpkSn+jdOmMAH7AtTM65LpdyeSj104Tcu5mS/FgAEM8fZzQsQuIhlec
	 GKkkQAGAJmTvsgBTKEU9uNAfqky8IJjZlCkAddVQ=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261208103804eucas1p1fc011014526369da246585c4adb8b522~vQQlhefIK2523425234eucas1p1-;
	Tue,  8 Dec 2026 10:38:04 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261208103803eusmtip236c0da9d43ae7d910faa4e726168d50e~vQQjz8SJ82613026130eusmtip2c;
	Tue,  8 Dec 2026 10:38:02 +0000 (GMT)
Message-ID: <397762e6-7cb9-4aa7-bc7b-62274c757376@samsung.com>
Date: Tue, 8 Dec 2026 11:38:02 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
To: Wandun <chenwandun1@gmail.com>, robh@kernel.org
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
	bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
	saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
	pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
	ruanjinjie@huawei.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	kexec@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	baoquan.he@linux.dev, rppt@kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261208103804eucas1p1fc011014526369da246585c4adb8b522
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0
X-EPHeader: CA
X-CMS-RootMailID: 20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
	<20261208024932.2843062-8-chenwandun1@gmail.com>
	<CGME20261208025933eucas1p1bb64459bc4f28e1d4ab21279f6c40ab0@eucas1p1.samsung.com>
	<06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>

On 08.12.2026 03:59, Wandun wrote:
> On 12/8/26 10:49, Wandun Chen wrote:
>> From: Wandun Chen <chenwandun@lixiang.com>
>>
>> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
>> kdump can omit them from the vmcore.
>>
>> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
>> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
>> ELF headers do not pay the cost of splitting memblock.memory entries
>> at NODUMP boundaries.
>>
>> Mark the regions from an early initcall, after iomem resource
>> registration, KASAN initialization, and arm64 pKVM setup have
>> completed. This addresses the boot-time issues reported in [1].
>>
>> The main reason to use early_initcall() instead of any other initcalls
>> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
>> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
>> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
>> as early as possible in the initcall sequence.
> Hi Rob, Marek,
>
> This patch was reworked since the version you reviewed: the marking
> now runs from an early_initcall instead of unflatten_device_tree().
> I dropped your Reviewed-by and Acked-by accordingly, could you take
> another look when you get a chance?

It's fine from of_reserved_mem perspective.

Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

