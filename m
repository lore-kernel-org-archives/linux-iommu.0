Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955889;
	b=xsJAlA35mkGJYyU5Fgb+OL8DxjEQFxc9pADEsj1wI/zlAGahVTxrlpvJHvVQBkDqYrUO
	 fWlt3P+vBPW9wsBrGudeVP4QyB8jg605Zn7pDPaI/ehmgd46j1dcOCCwWBXzFKXKa8sFM
	 XPlkfGjpKMHzTlVQcYGGeaQDnv9t3lDTmtSldQCl/y9E6i1kw+rC5iAxl2ujs98d/Yues
	 YZv5VCkFILV6xyUDZrJ+DZR2IjwnsTv8x4Pg1w9v+DcO7G6NPqknKnbGfHTXa1VFxucJg
	 nH91KtMmKve140LwoocaqgFuH2cWGjemZhosHFtlgiULqcsQcdx7/KZ3AAbUydIDffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=owghEgMwGGOacQVpONSoDhq6nX4pnmuEs7VG3yFyjWc=;
	b=D4JTzBbf9rPOe71Z0oie6zIRRUgrPQvtHYHNNhjHACGRFGxznbmPRR5WHP6vwoaAmaYI
	 iW9y1FG7UBlCMhZiDd3t/3C7KUS3di7Dh9/Y6jG25DH+klxBadOMnr8FWJIbvtLUHpPJ8
	 4syPp+NCPMUgOQmEnPKvnV56xHchnnJtQxr4/4vV+NEWCXAGw5XRYOHZFML+sJHYqK0GB
	 +YcNm4a3V6JTnuv0JykO+ybCQ8+sleLsgNDpKB2pA7THBoZ0xOd/oZ5p+dROXjJvIaiQh
	 eWGU9Ck8Tvl2DZpmpvRE1Z6xzyuw6LxJWIMgUiqqvi4gqrYZusd2Hh6IVDOYCzCUdyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YibKq1h5;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88096606A31D;
	Fri, 11 Dec 2026 02:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88096606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YibKq1h5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796955889; x=1828491889;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=owghEgMwGGOacQVpONSoDhq6nX4pnmuEs7VG3yFyjWc=;
  b=YibKq1h5Xt2n51kBh/JDiGv+tEYxK8qaG6Z5GaM0i+XydT6Gr5MoYHPG
   hg8ql4vr+QvS3QFr51BZgMbxTkU1J2f+EqONcO8HiH75eVGzQgyHY3My9
   mIsXJMcIVhlKLqdPhEk6JOcxKPl73PDdrcw9JMlVvi5Q3V7958R3dCEn8
   xDGR7d9CGgQ9vlvNKTp+SjkMWxSaVU4BiE5susLs3rli8TRoUxT2Fhwd1
   12quxFXD1FuIubZ6YHtpedi0LYEaieGBjdrLiY5AO4Jgf1jTogiB2tZGt
   RYH1oAfwciFqkikpVKJZrifXgd4TsEkt4J4afOL07LWMhIWUV4E255tfz
   g==;
X-CSE-ConnectionGUID: emygmyDCSSuuL6J0PLOgfQ==
X-CSE-MsgGUID: nKz2pMBZTcysBbPZ6pVFTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6019740"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6019740"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:24:48 -0800
X-CSE-ConnectionGUID: DjxJc63wT+uJ3SG3CsjIFQ==
X-CSE-MsgGUID: NZsDqUOqQLWPRM+vU/mB4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15925191"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa001.fm.intel.com with ESMTP; 10 Dec 2026 18:24:38 -0800
From: Kris Pan <kris.pan@intel.com>
To: florian.bezdeka@siemens.com
Cc: baolu.lu@linux.intel.com,
	bhelgaas@google.com,
	bigeasy@linutronix.de,
	bp@alien8.de,
	clrkwllms@kernel.org,
	corbet@lwn.net,
	dave.hansen@linux.intel.com,
	davem@davemloft.net,
	decui@microsoft.com,
	dwmw2@infradead.org,
	edumazet@kernel.org,
	frederic@kernel.org,
	haiyangz@microsoft.com,
	hpa@zytor.com,
	iommu@lists.linux.dev,
	jan.kiszka@siemens.com,
	john.ogness@linutronix.de,
	joro@8bytes.org,
	juri.lelli@redhat.com,
	kris.pan@intel.com,
	kuba@kernel.org,
	linux-doc@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	longman@redhat.com,
	lpieralisi@kernel.org,
	maz@kernel.org,
	mingo@redhat.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	peterz@infradead.org,
	radu@rendec.net,
	robin.murphy@arm.com,
	steve.wahl@hpe.com,
	suravee.suthikulpanit@amd.com,
	tglx@kernel.org,
	tj@kernel.org,
	vasant.hegde@amd.com,
	vincent.guittot@linaro.org,
	wei.liu@kernel.org,
	will@kernel.org,
	x86@kernel.org
Subject: Re: [RFC PATCH 00/10] genirq/cpuset: Evict unmanaged IRQs from runtime-isolated CPUs
Date: Fri, 11 Dec 2026 10:21:49 +0800
Message-ID: <20261211022149.3041103-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6335f0ae6c267abd28a5446f6a3b2d482206b496.camel@siemens.com>
References: <20261130033709.2704805-1-kris.pan@intel.com> <6335f0ae6c267abd28a5446f6a3b2d482206b496.camel@siemens.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Florian,

Thanks for the LPC / RTL summary and the stmmac pointer!

Just a quick heads-up: this [00/10] thread was an accidental WIP
posting that I retracted.  The cleaner Phase-1 RFC was posted earlier
this week [1] (sorry for missing you, John, and Sebastian on Cc), and
Thomas just outlined a 9-step plan to rework the genirq / vector
foundation from scratch [2], which should address initial placement and
driver affinity hints centrally in the core.

I am reworking the series along [2] now and will make sure the three of
you are Cc'd on the next posting -- and please feel free to Cc me on
your /proc/irq timing RFC as well.

[1] https://lore.kernel.org/r/20261208064413.1613273-1-kris.pan@intel.com
[2] https://lore.kernel.org/r/87mrqei5u8.ffs@fw13

Thanks,
Kris
