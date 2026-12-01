Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102173;
	b=Kwqz5W2zL1oTgJfJ7hLM+mKdOu/l0qPDPB+HB27PZG/YFtMRqQupxXE2vN+fOP4mip+6
	 WqAq6CBXKZpvOP3K8MW3uhCkVvziqN3A265un1xdim+Rp0kpTYQLZ/Gzg0mUF9c9mdF4V
	 zd2xTj7KkRyiVGK3uzXZKTlWwD+LOJgKfqZHaQdqy/xuoYUC8/bbLAn/gC1KSrUtJpwo7
	 8h73WOwvxLZgCCu5exzEgqzsV1+Io87af2wAe+Z9+K8L/L3vJJaI+llWjF8nsiHlRaaTP
	 IAwVnUz64uyK6KSmqvyFcOQhUU0vUYyS9kMr6WUVrVlPi4tptZNIa2SSMx8tx7Cr62w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102173;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zlJhOKPAYgVLHCzOReLjjL1tbTThNjMu5bxd++2+fw4=;
	b=VsxZ6d8s6QZN0UH62p475E8iplZ4W6UT16IM1PvsYjcE/f9DQwydMkXpzrLuf4FFFc4B
	 CBmMymSHzlAMv7p0hVqC5BAhOq7JscsOragvmRYvuGA29J/Nb+6a7dRU80TL/iBhILezK
	 SxUHeGtmdZP54YbgVZ7T6kfX1CEze0yB128drIyVa3L2uxwwOQq2Xm/CLBMpD0WA0hYsb
	 lJkWwwUWYAX7cQ/IqmwP6EXK52/fc9jQqHDg/e1h7awR9tZCL2H1J2sxEuDKvmadr7Hju
	 Cpz7slzTdFhAa+PK03aStUCd7JEuM7S7VHzvo/I8h/S6CQr/92CB1qtKjNqfNd0kxYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbpWHBdi;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB10606A31A;
	Tue,  1 Dec 2026 05:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbpWHBdi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796102172; x=1827638172;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zlJhOKPAYgVLHCzOReLjjL1tbTThNjMu5bxd++2+fw4=;
  b=lbpWHBdixVp/kpU4ePB2KwWobp8jGFksOandrQ5xuHdV01RBzTY9y9WH
   Nq43ft6JT9E6LwKhhQnPn/Beuy+wsYhx+1z24fYeGDSBXvgfqWfja/3nt
   B/0GoPihG/95USdctun6ZwEzVQbUUw4XEO3mmHZUe9EpbLOnxCRVAfRzY
   TOgELdZQIAQSt4N9JFTzCNNnNwXrTKk4x4ily6TmwSHCS80rJwYakX9w7
   fc5ffSyzD5TZnZqUhcqQ+dxJallNCOAjB+xUICPu/CCpCeSZ9SFdAfJFN
   B5erlLZjFi5pchr0MOFHBNny68t8Z+w7BTTT0ZmAv5ZBJmNYD6O+wyKTT
   w==;
X-CSE-ConnectionGUID: /BWKHkVBQyqSt0dNJsF/2Q==
X-CSE-MsgGUID: X3fSEKVAS9GRlX9fiMZS8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4851430"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4851430"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:16:11 -0800
X-CSE-ConnectionGUID: pmjLvzsdT3K4XyDcC4g4CA==
X-CSE-MsgGUID: G3QvItfaRlCwAVlCcJjwhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13722840"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 21:16:02 -0800
From: Kris Pan <kris.pan@intel.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Marc Zyngier <maz@kernel.org>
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
	joro@8bytes.org,
	juri.lelli@redhat.com,
	kuba@kernel.org,
	linux-doc@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	longman@redhat.com,
	lpieralisi@kernel.org,
	mingo@redhat.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	peterz@infradead.org,
	radu@rendec.net,
	robin.murphy@arm.com,
	steve.wahl@hpe.com,
	suravee.suthikulpanit@amd.com,
	tj@kernel.org,
	vasant.hegde@amd.com,
	vincent.guittot@linaro.org,
	wei.liu@kernel.org,
	will@kernel.org,
	x86@kernel.org
Subject: Re: [RFC PATCH 00/10] genirq/cpuset: Evict unmanaged IRQs from runtime-isolated CPUs
Date: Tue,  1 Dec 2026 13:13:10 +0800
Message-ID: <20261201051310.3791344-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130033709.2704805-1-kris.pan@intel.com>
References: <20261130033709.2704805-1-kris.pan@intel.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please ignore this series.

It is an early work-in-progress version; please do not spend time
reviewing it.

Sorry for the noise,
Kris
