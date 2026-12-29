Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510353;
	b=4dC1uQSf40bzhrTYSuU4FBspyfxLEDLZXAc7vd7Yfg6Q1D8ctZlarNK87FXq69ZGIReD
	 rw0W5UC7WsC4O0/ARTIp6Xu/SMk18lcspSorn+vXaafrwBHQp0BrDze2MiWmVD4ZD225a
	 KMCL3Kvd/VDihOf80vuZkgpE3+ateLzbs0tkwXpntr40XURC1FiyfElJDH+RJi+qkuQ8a
	 PKAUTcSTAbZe4+LdEAz8LKB6QUP0Tllv2r7rl3gOOhmxrwWekUIvcJ4ycDQSKLt++T5YP
	 qFk6i+t4Tw2/nNd9zkoLqVBsjyaqDCVO9m+seR8EFybIsdpGJrM3PJRGj6DdNFB9E8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
	b=CvD5bD8sc2pa7oUeoqzYEe6fsppJANJFrSaYi4FW789VGUV+2PRQl+7ryX4pfLy5gJkO
	 DfdXjG6C6taY8KvtEXajSMerfTVxDYECvlFKtCXIUOcluL6i1fkrb7d2BW5JF/N/OF9FB
	 ZlvGXXgLq0skf4AMMRk9xRWsju4jGjx+yAlBSifySAe34svsDe6WOe9ML3aCehUY9r9ZH
	 3WOrUPxEfLcgol2GHhOUaCjJsz+qXSArx5UwrILFLsz0CRVg+GhOSUAgGxhbQxihl6Kwx
	 m7H3g57YeA3KdYq8kc07qv6dfGIdJnlqHoMSjcQD0fFn/lyH9wFu3kqr3uFybdzenlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INI8FX1e;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B88606A335
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 02:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B88606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INI8FX1e
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92446832f5cso48086346d6.3
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 18:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510352; x=1799115152; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
        b=INI8FX1eBIq6D5st5QvV2EjyUv/KxzuJUuIrgPfb49TMQCnna93HynuEzDjxK3R75Z
         sZ8jMz7qu5mJJsH2cqICP79pK1VhwRY2GYOwTHg0bR4qzWcEUETVWiAVBtIQhpUFNFbl
         y7dEOQjS35ZCB+mJLQI3KodDe0CkuFZzrrY5ox5JjFm4itIrHJ94HrGKpyBSrqDELxtU
         olL1/+iKKhmH3dHKlB0xJEyZtqdMPvcICeK/S/Nwoz8BWl+okepvWmVbG/NboIklbFo7
         7OLVsOi/z9Snxfl45dCt7Rwlsh09FL043kIi4j6wKQjuDBDjE6Hz8InaTg9Xo3aQq5Vk
         Wj0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510352; x=1799115152;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
        b=GkwpuqfDijp5VGEyg7Z4bmBZQ3TOBa2nepWNfIFtU3wqgXHWa05/oIgGrUY0B2pqLT
         cur3TuP2eHIC0NIBKj963Mj/CsFz2OebAlO16zzGqlhrwsjswDQEA5jM4bZoMXutJNwh
         QD1+2AsuHqcKtni0GbyYwVG1yChsaC7jRWCtlL1CHWKX2e3v5JO56GZAb1fYuL+QSJvT
         0l+VWVboHtLCDnx8HHD0FuWGSxX3vQQNDh9X+oZKC/51QvxkgMPyGeanTRk6gPqX8UBB
         0Z+dppH19dOYoSdr7OXIpHE+5YtxKQE8VbE6e4TYbMK8/uJ919uKK9Wn7+H4YppLnjo3
         FNKg==
X-Gm-Message-State: AB4q+uFG7yFm5JTGhg/Uc9eAEkoSC9iAr22rf9dn7/wWxRbLPj/BFUq5
	Pl5HDmEaYSjr3aV3asi2/xUto7wetFhNBP29snY262J4IE052tffu+JC
X-Gm-Gg: AZFdTZf1+RJ4Xv6pEJOoUmkpcrCFHIlftLs2glBgfwqyUGv2eWQDZumkXO5/+pna0HZ
	C9R1ZVWtR0PQ+Le4IeKoR4HmsSkAto7D5npckiogw8HcSszdrc9hMsFejtsMZuxb91nj+xnbfc5
	UhOFlIGIZsLOdAfKF2FwBWSrbPPXJL/vcRLq77HVQvypdkr4X2Q2anG7e7HxzfNOe4W+D3vnAbe
	PyFHRlFOk27rIEPagXOaBq5p62WEZm7Go2H6UKzlqxX2zU1VoV4ava+sX3l3TzcF7ib26d7inTa
	sZ9cSyXfj43PZTpXdGiwoivZ9f/dX7b6qx9XqRO3ToOfSWAGsnL3ZbPWCPjMSl7XgN12lJstu7r
	Z9ywuCJYG4Lp7qd1fhRdu/4ZIRfQC6yVbI9/8Na1Te+wXNugrPCR0jV6dU94ONHvmPfps9mDJSb
	Vo5yIZi5nWAlQRh7IZBVado7pNLHHtBeu7ejL4Nw87HIAS8wzE9Xh6TO9hos1b0HsiX0Yl5fhy8
	UoFrFoQM+fBlpuiaBUROny6VODXhYmGURlU1gPdKDGQlQ76FEHSZ063vrc2/IoIHKhGPhdJbiAI
	Vs7YiWYKN91VBOXWzsNxAIpgQ41y3pOSihtwFMzO3AzqmishhyeBR9v8l0KAyAbY0g7oiYtE7e7
	B9Y1Y9iyt4ILu0fNBeCH/d/Lx+CPj6ZLbhcep/KmQmlBmYCEdNPorj3+5kYcTRoPpUHjtdUEatA
	==
X-Received: by 2002:a05:6214:62d:b0:924:9f27:42ed with SMTP id 6a1803df08f44-9249fe40d01mr396165566d6.31.1798510352053;
        Mon, 28 Dec 2026 18:12:32 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm249407716d6.10.2026.12.28.18.12.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 18:12:31 -0800 (PST)
Message-ID: <15c89220-6e89-4877-bacd-621053ff8cf4@gmail.com>
Date: Mon, 28 Dec 2026 21:12:30 -0500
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
Subject: Re: [PATCH] iommu/mediatek: Hold a reference to the cached groups
To: mattcabrices@gmail.com, Yong Wu <yong.wu@mediatek.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261226-iommu-mediatek-group-ref-v1-1-d00195c7bf8f@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261226-iommu-mediatek-group-ref-v1-1-d00195c7bf8f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 11:01 PM, Matt Cabrices via B4 Relay wrote:
> From: Matt Cabrices <mattcabrices@gmail.com>

[...]
> Take a reference for m4u_group[], and drop it when the IOMMU is removed.[...]

Can repro on a Moto Pad (2026) MT6835 using a port kernel
(7.4 + MT6835 patches + out of tree decoder + generic KASAN). 

Without the patch the decoder probe fails once and removes its port
devices which frees their groups. The next modprobe gives the observed
behavior, slab use after free in iommu_group_ref_get() from
mtk_iommu_device_group(). With the patch load/unload works, resume/sus-
pend, no KASAN report or warnings.

Tested-by: Haipeng Lin <jimmie.lin@gmail.com>

[...]
> 	group = data->m4u_group[groupid];
> 	if (!group) {
> 		group = iommu_group_alloc();
> +		/* m4u_group keeps a reference of its own: the devices may go and come back */
>  		if (!IS_ERR(group))
> -			data->m4u_group[groupid] = group;
> +			data->m4u_group[groupid] = iommu_group_ref_get(group);
> 	} else {
> 		iommu_group_ref_get(group);
> 	}
[...]

nit: I think the iommu_group_ref_get() is self-explanatory here since
its symmetrical with the else { below to increment the counter for
the cached copy inside data->m4u_group, so the comment could be dropped.

Best,
Haipeng
