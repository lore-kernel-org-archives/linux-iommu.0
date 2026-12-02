Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220065;
	b=S3IJbUpF19LBhpo37UixnoxMQ62CnWU0awGWj9cHsleGW33+NPj0kqj2p7oGYxF+RGvW
	 dODwNWhreTlifh1AyIJmV/Evj4tC3i8+OTcC+o0U1VTEqZNPclo+yVD1xaw8k7SCEVmZP
	 cRoh6EhzMhpCyGNCdKA9RqXMSMeZPDNFJoD+kmSrYF3Q4mzCypVNh8Y/TQxpEf+UgQIY8
	 Ym+lJo7XSzlY5PCMyyoSCtTf6UPDpQKQeZdg9hiqi6DRdPBBZ/vX06XAA7z03HHD7BcGW
	 +yY8giR4DXhaCOsNHGCxQ8n6AZSUX5Fz0yB5IRrKKg8KaVBxSL4IEtEbMt7yJUGNZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220065;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eLw0yBXGBIB1iDsTbIelmsoUF05VZSqFZMkfxX44WoU=;
	b=UWSBXC+KMV3BVbzOiNrYCHLg1slnD1smsCDNG/SFtQHlJDrqGQEPHzWAq5247DqFl+Gj
	 2pQmIXWlLYTtLZCdM/sKLofAn7LWK2iXVU1UFp84jBropriA7zAP+fjxjAfRgTpht6mV3
	 s8GWj+iJncxJfhxBdlLa/ehzJKT86/bICwf9s2LdtZ2vdzb/JbpEW+Njott/BvvqLDiJg
	 tpFm0WEYahBA2Fr+zxxhs6DmQA/Lw9iXghCSYcgiVKHUSAvlAlWZ3OuvztDezK0AFxtN/
	 RpZwZdEMVNppCp2kG/X86xqTc1HwDyqcGKenFfjhPwanYVWeox/X9mPn0UOV1c8YaVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="o5NLle/M";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 425A3606A323
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 14:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425A3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=o5NLle/M
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C55411570;
	Wed,  2 Dec 2026 06:00:58 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1A44C3F7D8;
	Wed,  2 Dec 2026 06:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796220061; bh=5+pev01pM+1VzPLyOyEVSN6Vc5JoSakPW9eGmB3DmdE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=o5NLle/M3qoUtP2y9BglU15y7nKUSJF2L7jNfNojJnKsPcZRSymOS287QXxUyiKKF
	 Tw60KpP2VJ66iK9kQHeHYDlJSLFNoZmv+ZuQp+SX1PjCfEgvo3iy9XinAnng+KE7v4
	 HAKnlIuMCweZzMFIzjbjbz1RTg1Ks1yJZY4wg3I0=
Message-ID: <6ffb6f55-c224-4c1f-941d-48b518a19c0b@arm.com>
Date: Wed, 2 Dec 2026 14:00:49 +0000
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
Subject: Re: [PATCH v2 0/2] iommu/ipmmu-vmsa: Keep shared micro-TLBs enabled
 while in use
To: Koichiro Den <den@valinux.co.jp>, "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: Will Deacon <will@kernel.org>, Magnus Damm <damm+renesas@opensource.se>,
 Jason Gunthorpe <jgg@ziepe.ca>, Lu Baolu <baolu.lu@linux.intel.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Marek Vasut <marek.vasut@mailbox.org>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, iommu@lists.linux.dev,
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261105024910.1879230-1-den@valinux.co.jp>
 <aw_TgBABUBI3r-GE@z790sl>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <aw_TgBABUBI3r-GE@z790sl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/12/2026 1:24 pm, Koichiro Den wrote:
> On Thu, Nov 05, 2026 at 11:49:08AM +0900, Koichiro Den wrote:
>> Hi,
>>
>> Removing one PCI function can disable the micro-TLB still used by other
>> functions, causing their DMA to bypass the IOMMU. This series leaves
>> shared micro-TLBs unchanged on device release and cleans them up when
>> their domain's context is destroyed.
>>
>> v2 was retested in the same manner as v1 (with the Linux PCI endpoint
>> framework exposing two functions to an R-Car S4 Spider host, by removing
>> an unused function that shares a micro-TLB with the remaining function.)
> 
> Hi Joerg, Robin,
> 
> If it looks fine, could you please queue this on renesas/ipmmu for 7.5-rc1?

Ah, indeed I had looked and thought "yeah, that looks pretty neat now", 
but it probably helps if I transmit that thought beyond the inside of my 
head...

Reviewed-by: Robin Murphy <robin.murphy@arm.com>

> 
> Best regards,
> Koichiro Den
> 
>>
>> Best regards,
>> Koichiro Den
>> ---
>> v1->v2 changes:
>>    - Move micro-TLB cleanup from device release to context destruction,
>>      drop per-device reference counting. (Robin)
>>    - Drop v1 patch 2, as it is no longer needed.
>>
>> v1: https://lore.kernel.org/r/20261104162251.1749998-1-den@valinux.co.jp/
>>
>>
>> Koichiro Den (2):
>>    iommu/ipmmu-vmsa: Propagate errors from iommu_fwspec_add_ids()
>>    iommu/ipmmu-vmsa: Keep shared micro-TLBs enabled while in use
>>
>>   drivers/iommu/ipmmu-vmsa.c | 42 ++++++++++++++++----------------------
>>   1 file changed, 18 insertions(+), 24 deletions(-)
>>
>>
>> base-commit: 528280c12a26c9da2449c42c5ab4a5c4fe6dbb9c
>> -- 
>> 2.54.0
>>

