Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515041;
	b=AGcbMRu52klaEN9RjXeCUAw+0fnU9r9a5LQx+iU6r6lXeUTm69EanKjCPGs2zHhDlQBs
	 QnUi0VJOfBPuVlMgBW9gJAGef+Tmx7BV6G9FGEGurDzxRo8th5975iRIqHTVBI2cghvJq
	 k4nlAakXxJYBMsj+xnzD8ykvjDxzETh1tJnEInwjG8lHnX5imHhb64USxrlpHSz01BLwt
	 6b8l1vgJ+DRlm1QTX9xsbUdjTh56eNMio6eyxawahMfqXgKiTidVTmCbVxd426bQOWk9V
	 ER0fQiSv5so4FN6qrjL7qvCcsxAkQixhl4Zd33vbXjdEyLXux6jrbVcFA3hYvSKIZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515041;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SCExbZqJ2pi+xXvsEPrzJl07l5eYEmrP1JL8bV6qOCA=;
	b=1IySZRr24+8fJwOy7HOcJGeEZPMJRtFsij5pPT43eEndh4LQlMHp0wwPypGYbaSnhbZT
	 VTs/eTPkQJLu5wuDWbzlYYZUlp/jYhlfGsDRpRF8QzZF7UkELnaOMYjo9Us3vt7fmbKPh
	 EzuPnOfZZs+TTggSQrCbZJVROteZVoW+gNITs2rP4xsfE4nx15t4FoU2td8qt4RYuRREb
	 s9fqXGUtuTbMy7sAvzXenEqZ6dZSwVm4Ph5Pa9H8Fue/8h0D9YYt6rJkYkKX2XgySz1It
	 HzqCDBbEp2mjlyac2D+sQ0D6T5eA6vKW/5jaCVf4rArjCjPoN40aWrdQPmnnYI003Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wHrTqVYS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="MWfw/eBE";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B02606A329;
	Thu, 17 Dec 2026 13:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B02606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wHrTqVYS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MWfw/eBE
Date: Thu, 17 Dec 2026 14:43:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797515037;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SCExbZqJ2pi+xXvsEPrzJl07l5eYEmrP1JL8bV6qOCA=;
	b=wHrTqVYSTdu8rrkXW88LAESx5ABUMjPVm/3gm1wQRQCmHb3MT1l4VFTV6rdm1alpTUAqIA
	0bXdYTiMn4ulwK3oC0gxqHTP5OiQhhiobbWPGqYRTJhWo7zc+wijN92407ILaqtqhJ2b6n
	RCFs83CRykg1P3jwk+UOMCGoxCG4e8ZhUoQiiii5zU63KS33rwjdO52we49wTkRFC2MKCM
	pBTFbRLxtDEp7UMLl8C34teVMNus6h8suCmluK4jseIy2OdjT8/PMc1fjDsWxXpHoVHTaC
	+I9VHa6bJxat1H7y3NPsn3e70KkO2JeyiQ+BUnTQsLMMpv1mxXorM5ZEsJmuEQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797515037;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SCExbZqJ2pi+xXvsEPrzJl07l5eYEmrP1JL8bV6qOCA=;
	b=MWfw/eBEyJo4DgF0AnRfdbepQ3rK/47TqvmuLbAZ3xyZ+46msSrQv7+6OmJ0u0tfpNSVNy
	WLrYB67ktyOQQgCg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Sasha Levin <sashal@kernel.org>
Cc: David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, Dan Carpenter <error27@gmail.com>,
	Ethan Zhao <haifeng.zhao@linux.intel.com>, iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/vt-d: Make device_rbtree_lock a raw spinlock
Message-ID: <20261217134356._9VAT6hV@linutronix.de>
References: <20261217130414.2741342-1-sashal@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217130414.2741342-1-sashal@kernel.org>

On 2026-12-17 08:04:14 [-0500], Sasha Levin wrote:
> Found with slockdep.
> 
> Fixes: 80a9b50c0b9e ("iommu/vt-d: Improve ITE fault handling if target device isn't present")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
