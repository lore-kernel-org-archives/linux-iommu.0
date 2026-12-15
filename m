Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313861;
	b=lUfrriZptq45pKxdyNy2YjHdQn8fbWBpM3UlEF6uy9IcaOwnCKivyiJfpb+kBT68MGkr
	 yjOg7UqF6r/ftY4YJuSaaMGSlQuz5rjFPP6t7+mWMtWT+JhXGhh3f7Cg2mMQ/aQRkCR7n
	 P3twEKebZDxmzJPJbE7uoYX92qqf+1uW3Gdq/ihnim39Cw/ShVT1EkwSDiQFPtrmZRVqA
	 BUEuY3Owq57lX0Jdr8/PYGmNQEkYlt/JtIh7fMj5NV5Q5wfjPQxQRZzTaopQBnWqUL0bS
	 oF1+qlbA1ecXAo7qKI5vQ1hLWDNcdHq7sIWJB3knsqPT1VnU0MAgP+z9X+ao1ogfZ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313861;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8DKL9ih2nSn+RUDBDiUSg3U78Z/LSBVwNQbCu6OjV7Y=;
	b=zKH6DXtR6rvM06lP3G6BsV5WRR0RnrVg8z5uWVIpRndilnj/1fnmwBUzPS/x9iSExh5l
	 wdGo8AHXxfFbYQwGXLtHkRp5ge6rsMLTuf8hBaYdLmvKo/RZpckF4iMSdZD4VMdbZar+a
	 z5Dp+BZlOdludz+HGh4E2bY5wju4DlZuL/njB9KF4Ety5qGpsWcov30BTx7qe/igII6xS
	 TMmRg1UgfJnTezdaEjfHlbz/KCGA/8wBWdQERXCIgQqR1Pahhl9sX5FUxI06R4Ype24b+
	 k800KFqRYLXaBIu6iJr6J0END+Y18wZhSgCa+z8vbiA6O4Vc1fDK/qWbE37AXlR2B7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XRny0dhV;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BE3606A31D;
	Tue, 15 Dec 2026 05:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21BE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XRny0dhV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797313861; x=1828849861;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=87VigT/GNyOw1tKAyQT2idsptoh/WrpLjq5MJWTRDAk=;
  b=XRny0dhVo4tGHWJlrGdxznuAFmyybBOXTXzvoxMmaeo150AH0nCjUnog
   /KcIpAh63FAlliS7YXkePFW7NDiLjZ5us7qQR1QBXiPVMU6kHlKw3s7B+
   /TIzKyodZB8IQzmGk9+X/kB2ZuheQCbfADoaB+iJZ7Y5i5GUeGSBKScBk
   Dz3Z6MVyAa2KhYW27Wn+WbJhhbXqAQeTn4M5wt0zQCR9Y8nylNUpJDAHa
   YPHqzi8uhL6CTXj6MHa0gpkGYGcMlLUQ78VTwXeLvPDibKAwRan8jd2Br
   YBHPbbOmHW0QQyC7r2O03LYDZlgoF3cZCO9BS3ROgPYIhFSVmebyPnLKj
   Q==;
X-CSE-ConnectionGUID: 5MtWa3U/R5iL+IL0dMg11w==
X-CSE-MsgGUID: rWfp+LyWS2eVU/OVjzwwTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="632108"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="632108"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 21:51:00 -0800
X-CSE-ConnectionGUID: xrgI8Lo5RS6ZrasRsuiWhw==
X-CSE-MsgGUID: 5UyK6YccRI+RcNVH5mHB4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="17331285"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 21:50:58 -0800
Message-ID: <dc196d17-01dd-4aa1-b208-aa616b9d1dbd@linux.intel.com>
Date: Tue, 15 Dec 2026 13:50:55 +0800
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
Cc: baolu.lu@linux.intel.com, Robin Murphy <robin.murphy@arm.com>,
 iommu@lists.linux.dev, David Woodhouse <dwmw2@infradead.org>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>,
 regressions@lists.linux.dev, Jerry Snitselaar <jsnitsel@redhat.com>
Subject: Re: iommu/vt-d: data corruption, AHCI gets IOVAs inside its RMRR (HP
 Gen8)
To: Pe3k <pe3cek@gmail.com>
References: <CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxiqhvKrjD2nQeg@mail.gmail.com>
 <3304e166-c2e6-4bda-bc75-46ca73f836e1@linux.intel.com>
 <CAGvcwsDMECLevqiy5iY2LOpPAoFknYVp+bJ+HDX8YemdzeUJCA@mail.gmail.com>
 <CAGvcwsBkQbYmHpMGHT3oRYKZDs+5VBJRFK9YJOGDJxh9WCtmZw@mail.gmail.com>
 <84d6edb4-b85c-405d-b22c-693d4ea5451a@arm.com>
 <CAGvcwsDGF5ZO+NFigkYcMemr5OmfeSkgvFFMdnSiX_R1sb19TA@mail.gmail.com>
 <4cf3ea0f-2aea-4d55-a460-2b16d9f20464@arm.com>
 <4cdfd100-0c5e-41ce-ac5f-7c5407bc506a@linux.intel.com>
 <CAGvcwsAJM6BzDRsekD+xyYM_cTBykNOq4r9WzGHNMkJrBbq7xg@mail.gmail.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <CAGvcwsAJM6BzDRsekD+xyYM_cTBykNOq4r9WzGHNMkJrBbq7xg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/2026 3:21 PM, Pe3k wrote:
> Hi Baolu, Robin,
> 
> Thanks, both.
> 
> Yes, that is the case on the Gen8. Slot 00:1f has only two functions,
> 00:1f.0 (ISA bridge [8086:1c54]) and 00:1f.2 (AHCI [8086:1c02]). Both
> are conventional PCI endpoints on bus 0 (no PCIe capability, so no ACS),
> and they are the only members of IOMMU group 10:
> 
>    pci 0000:00:1f.0: [8086:1c54] type 00 class 0x060100 conventional PCI endpoint
>    pci 0000:00:1f.2: [8086:1c02] type 00 class 0x010601 conventional PCI endpoint
>    pci 0000:00:1f.0: Adding to iommu group 10
>    pci 0000:00:1f.2: Adding to iommu group 10
> 
> The RMRRs at 0xf1f7e000-0xf1f94fff list 00:1f.2 in their device scope,
> but not 00:1f.0.
> 
> Baolu, I would prefer that you post the patch, as you know the driver
> and its conventions much better than I do. I will test it on the spare
> Gen8 with the same setup as before (v7.4-rc4 or whatever base you
> prefer, translated default domain, 6 parallel copies, iommu:map trace
> on the RMRR range) and report back with a Tested-by.

Sure. v1 posted:

https://lore.kernel.org/linux-iommu/20261215053623.1221286-1-baolu.lu@linux.intel.com/

> 
> Thanks,
> Peter

Thanks,
baolu
