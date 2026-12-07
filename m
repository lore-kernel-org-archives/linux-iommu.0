Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629190;
	b=xrd9S71OOE2OYeyEWP5S/6+FxHc/m4ZN1jZRDuHpEThm6xnLjsd3/+uHF0Ltb3z4SZPb
	 t7FD3ozWbEsDO4uMcWSkiiN8OlDEtqp/xV38YJPeX3hNp5+hmY05bDdwNS//TSfzJrEaF
	 pl6OpYSgMwNnoTSXpB0e8M1MWAMCH2pBbyYHi3rOFVsATFSudxwZI8BFXKEyCdsuTBDA8
	 rlDQncFRRmTvgX/Io6JxpPEfI4IXLPoAJ8G1vXYsl95FJ57rTfAhSJz8/VQUYephZEA9x
	 zLOeZ6CSK89OkH0uzRuRy22kwDhM1Ej0Okd6hAx1NS5/YMtmmSHfCG0j+LSKDxRAGdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629190;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kel+mfvNQllV+eZZX2rMV2FIBrfJAzCOTykkJFVBt/s=;
	b=li7TAlUAQ3g6NFHeEOeFE33H/B6BfEB4fT21GJU5Ua2Om98r9TsX193jZr564o1VfJ53
	 GtVIv9b0Vf3bC1fB0PAqFyuQwVSITj+k57MwF58FzyBjQt/htsgMeRz4K3ClSIMLWEN7S
	 0/gT9QjIemWolMMfwZBXku7/St178Mp45sHMqATz8DY4ZzrS72BdEbmWtMIN//MTG6w5h
	 XFajawctFtZJ2o243fIQV1r9hNKhkTj0gApMsMWccvsHCvNmb7YEK821KPy6epTjTFyaO
	 LURgYcA41w+xidbM0a+JKSqbAzartGeUN/IK8tvtQfSkW9nOLaKXQJ5cjvq/G7hzbfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32C81606A31D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 07:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 8391E246041;
	Mon,  7 Dec 2026 08:39:48 +0100 (CET)
Date: Mon, 7 Dec 2026 08:39:47 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Elkin Cruz <elkin@google.com>, 
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>, Runyu Xiao <runyu.xiao@seu.edu.cn>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/7] iommu/vt-d: Set up scalable mode context entries for
 DMA aliases
Message-ID: <axZiiaVsQr4TJRRH@8bytes.org>
References: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
 <20261207063418.2193300-3-baolu.lu@linux.intel.com>
 <6daefcdf-7b16-480c-b650-70ab3d0bc45f@linux.intel.com>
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
In-Reply-To: <6daefcdf-7b16-480c-b650-70ab3d0bc45f@linux.intel.com>

Hi Baolu,

On Mon, Dec 07, 2026 at 03:26:06PM +0800, Baolu Lu wrote:
> Sashiko reported two issues regarding this change:
> 
> https://sashiko.dev/#/patchset/20261207063418.2193300-1-baolu.lu%40linux.intel.com
> 
> Both of these are known issues that should be addressed in separate
> patches. For instance, a potential fix is currently under discussion
> here:
> 
> https://lore.kernel.org/r/20261204113040.11660-1-catoipan@163.com

Might wanna re-send with this fix included?

-Joerg
