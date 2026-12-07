Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631402;
	b=aIBT+CXaop4tLVHyhxNZLgHRBotevXoKkZBZqAQ1repzDNsbcAxJyb+fgZP8WGgHZOLs
	 IUWW7A5UGsUY6bzNPYntjy8lQMJpUH+8hvs5Nda1VsEsGuH8w302JbQeEjwylUW9jFW/j
	 PqOCmPLweTiMFcrnWbWCpvrDlxyEaXZtVzi5vcnyu6D7BFJUVJR9Tw4w/dE57qCOKpYmc
	 dcPTTN4UICPSQ0McE3K17sJdHtKJErMa9cf3QTH5JmbVGqPA+0FhEuDrCbCPzJQkpjD22
	 KOt4D6mI6xcU4Rr5U69M1JH4YGCS7fpgxIPSmxCyyH+pJxmjDIxPUKW0+0LJwznl94Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631402;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F+5c03/P9Gdmav4HXtZdXYSkRNEtPVw0Grk6DfkJTe4=;
	b=yne3lrebLtD4js3SEMKHvyWwEN/0xUjst01UEbH0aqBORZ4nshhUwT3NUvVDQOxCkj4a
	 Fhnq4LTgfHeLR2SDdTL6zZru3gOsrE9DL19YRcgR/Xy5DV11mH1mJxT7Rpg8usYj0pi4K
	 2clLf9bciJ4rLM0wB+Afm1baR38SDhreoJWe3eNCX8t0wRsvM3ovmtOxzAoGFpb+XOICy
	 P0WzbZ2mpPozgqLVZP3vXPBRWMa1JKB3SXYIZFaHWyI9iHkCMQSoOobalb0la4QyKhA3p
	 uMzozSu+NnE2NVvveINZ+2fzTzWwaorA6YBxo7oxybMSksfjjIALdnwJDraZXQ4Nw8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D3F6606A31D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 08:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 1B140246017;
	Mon,  7 Dec 2026 09:16:40 +0100 (CET)
Date: Mon, 7 Dec 2026 09:16:38 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Elkin Cruz <elkin@google.com>, 
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>, Runyu Xiao <runyu.xiao@seu.edu.cn>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/7] iommu/vt-d: Set up scalable mode context entries for
 DMA aliases
Message-ID: <axZrNOie95viMVPz@8bytes.org>
References: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
 <20261207063418.2193300-3-baolu.lu@linux.intel.com>
 <6daefcdf-7b16-480c-b650-70ab3d0bc45f@linux.intel.com>
 <axZiiaVsQr4TJRRH@8bytes.org>
 <c1f6ecef-1fae-473e-ba98-584409bfc32a@linux.intel.com>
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
In-Reply-To: <c1f6ecef-1fae-473e-ba98-584409bfc32a@linux.intel.com>

On Mon, Dec 07, 2026 at 03:43:07PM +0800, Baolu Lu wrote:
> Not needed. This is a pre-existing issue, and we still need some time to
> discuss it before merging.

Alright, these changes are now applied. Please send me the fix as soon as it is
ready.

-Joerg
