Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030779;
	b=wxh2XCG7hkq7F6qUr4ElalRGRLkBFWKbo+ZfTunG+fvgQ8nMN0OkFDB984TENNWYPS3b
	 xFfTqGPvyFES44yI1RPrr/CTKPGMOQtHbZD8cMz5ZSGCF1XysGMICFW9d4gioFdO6RbDJ
	 XHq/vcvK52XTzJzmT44Hjd8DpKhbQfijp9JkFK16/F6++MpKls/PnclboNukr12OJEySZ
	 Qm4A8vjheJE3ayuAIxHlSNoXyR/ozDRbR8vfFEhLt12hOh1Ilyej0EohMrKvEs22TFQM2
	 rbOTNtk4dyiOc6x0q3RcWfzvEWjGJNAkCRt0A63x8lgd2fAEA9kDIgOXCoJBR31OX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030779;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=srSHfeUkix5ksjk36iP0sHFBg51wV9DcYAwT4YlHiZs=;
	b=er37v9qiQXfxTM8Nm0OorhBaNivX9CjNAKW+ggFsSywiLTnKEVgzi8tYbxpwKxYUz12a
	 qj17leMsbtHeB29quL00emLS46d/OWZOqTCYTjBUYBoWWa8TcvBSIXgLtNoONmPQkjMaa
	 +YtosriibwCfBuKt1du4PtcgzuwbHLX0berHcCABdOPjVGMCU8J6UelX7dDzsBMiiawgQ
	 rMJawF5foFsoXgsols83DbHKn5X7of3LjgMEGTHPPzl0yiriZzn7EwjfBAr6llRyjb2Z4
	 suCfQl74aLqKhmHGwoRERroq/4CmSk9syBxyTY0ClZxtr4fgBesjUt7Z+Fxci8NtQ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71BFF606A320;
	Mon, 30 Nov 2026 09:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BFF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id EC81B24567E;
	Mon, 30 Nov 2026 10:26:16 +0100 (CET)
Date: Mon, 30 Nov 2026 10:26:15 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Vasant Hegde <vasant.hegde@amd.com>, Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	David Woodhouse <dwmw2@infradead.org>, Lu Baolu <baolu.lu@linux.intel.com>, 
	Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>, 
	Eric Auger <eric.auger@redhat.com>, Joerg Roedel <jroedel@suse.de>, 
	Srinath Mannam <srinath.mannam@broadcom.com>, Oza Pawandeep <quic_poza@quicinc.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Alex Williamson <alex@shazbot.org>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, devicetree@vger.kernel.org, kvm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: Re: [PATCH v8 0/4] of_iommu: add support for "iommu-ranges"
Message-ID: <aw1BCgwz4xF4rMaJ@8bytes.org>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
 <d0e76f09-a360-4c1d-bfab-c5658f2a69e0@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d0e76f09-a360-4c1d-bfab-c5658f2a69e0@kernel.org>

On Fri, Nov 27, 2026 at 03:39:12PM +0000, Bryan O'Donoghue wrote:
> What's up this series. A number of other series are predicated on it and
> therefore are stuck.

Needs reviews and/or acks from either Will or Robin.

-Joerg
