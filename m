Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049844;
	b=IyT+wPjMneRrWTiMpOnIWm0oEqh/6EKq8MVK6QYwq4PTKx0LfzFxOWcAwk5nsS/q7gq3
	 13t6sUnXqd4vUIpdqwfWpo3iWWLrxKp6quNaVsR3VEMR2d9LZ1nkFrcKEbZXKwAc9FcKk
	 /nMkt3imFa/XzvY94jGQv6pzB5BHQ9OMj/fnlPMZGwm5/YPNuZoxDRZTNvGx380kUuL3S
	 ZqxK/eZrp88Sesa+ACDdWVddb1PFdYMXm9PSxX8D3nU/KEHjeS07Bx5sUno6gF5iAiAG0
	 GkHEECJcr+FRcN45cY07eD+3AIIYkENKB+HU9K5h+JC+tYooijSRnTXiETmFZ0vtmlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049844;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=cL604787hcJzyJ9U58UmBecIdqdrUn8BBBo7JDuU+Ho=;
	b=D0vU8SY+TFZriNoxyKephoEinoLlzN/3u3F/WWI9X2/ypW9UFu/rCF87di86BU9JajU5
	 yIzkstIP30K1SE7++6WqWe5uenPuYnSdXMVXnVgDi2JLUJUlOxsP888Trq/XMrwBuQaAR
	 FgLzCYryurkqMnh4wTMNcNrgpsQkrPHO02d8GNPMd9R3pU6Xbkx5osfBYkDEY8sKM9q1T
	 N60QnvrDyOOCJVOW/KzkyecTSXUdYn9pbycoji5QdJK/bJv92BlBk0PcbTzL7nniBFjBO
	 GCEwdelj6wMLqN6INJpt66wyI7hjuLC69k5V7BfgriMB+r852kefKeFDYDTYlGCBnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VEzsrorQ;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A073606A325
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 14:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A073606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VEzsrorQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=cL604787hcJzyJ9U58UmBecIdqdrUn8BBBo7JDuU+Ho=; b=V
	EzsrorQRtzJWcQ1AVc+Wu4XTAEZQtB/5ZO00aL8jbRZjvGstmQbj/mDXZqe8umZE
	wNU6NoGeh/I0COKX4DUmMhsdLUj7JFaDsb4Nkz/ZXs4HXdDupOJkDLIn+TsZffB4
	qgGGqks3Q37rJ/FL3+rSvzQyxrK1Xxcm2636ZXen/w=
Received: from fuwh1120$163.com ( [240e:604:311:b4ab:9dd3:e750:4b30:8b2f] )
 by ajax-webmail-wmsvr-40-106 (Coremail) ; Mon, 30 Nov 2026 22:43:23 +0800
 (CST)
Date: Mon, 30 Nov 2026 22:43:23 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: =?UTF-8?Q?J=C3=B6rg_R=C3=B6del?= <joro@8bytes.org>
Cc: will@kernel.org, robin.murphy@arm.com, jroedel@suse.de,
	iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/pamu: Free slab caches in pamu_domain_init()
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <aw1Gcg-Rt9ML6oah@8bytes.org>
References: <20261126085926.3866382-1-fuwh1120@163.com>
 <aw1Gcg-Rt9ML6oah@8bytes.org>
X-NTES-SC: AL_Qu2SBPyftkAr5SaQY+kfmUwSj+s8WsO0vf4i245fO5B+jCDp9T8yQ1JTD3Hv8u2dMg6viz6ceRtS1dRYeIdyQ4QNn2o/MGO5DX8r8XHtmvyfog==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-ID: <5896ef05.a8d1.1a22ce919ad.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:aigvCgCnx3qMiw1rwv14AA--.4194W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7gwkw2sNi4xYMgAA3O
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMS0zMCAxNzo0OToyNywgIkrDtnJnIFLDtmRlbCIgPGpvcm9AOGJ5dGVz
Lm9yZz4gd3JvdGU6Cj4KPlRoaXMgbG9va3MgbGlrZSBpdCBkZXNlcnZlcyBhIGNvbW1vbiBmYWls
dXJlIHBhdGggdG8gZ2V0IHJpZCBvZiB0aGUKPmR1cGxpY2F0aW9uLgo+Cj4tSm9lcmcKClRoYW5r
cyBmb3IgdGhlIGZlZWRiYWNrISBTaW5jZSB0aGUgcGF0Y2ggaGFzIGJlZW4gYXBwbGllZCwgc2hv
dWxkCkkgcmVzZW5kIGFuIGltcHJvdmVkIHZlcnNpb24gc29vbiwgb3Igd2FpdCB1bnRpbCB0aGlz
IHBhdGNoIGlzIG1lcmdlZAppbnRvIHRoZSBtYWlubGluZSBiZWZvcmUgc3VibWl0dGluZyBpdD8=

