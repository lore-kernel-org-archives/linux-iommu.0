Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023341;
	b=ZpX7F8SFEY66pJ7RZn+zcPbvR41mlqh9eCwDwPkg4JRjNClULclmH1zJXbBLarDadDrD
	 cz190Byil9m29ooZDzFr6DQEI/s4NPavEGdbtYAbu3D7IHAxC0TdiuxT4+Xk9CmI6ZSsZ
	 oPLvxGg59y/VZ4qJdJYZu8cfTVemzR4ZcfHXb1r4qkAnnLze0H0y53RFi696qt7szTPzP
	 BR38+wP+cbnvV/ToMJ7HFT00xtr+3RKVvtJnpDh9yKs2gyXqtiBPC+6wAgmbeXCjUfvE8
	 FdRZL0zhJmbZF8I4JD6++OrvYqJLNgJB9WB7H5xG5QmRqZOu6umEkzPGPrtPAfR7WMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023341;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4/Wl7IzcnEAx2qftgGJV6b7+k3lM2/Ac6EuhW62YMNk=;
	b=F5SX0zGIz1OJ2T/X+lAo5e4Zv4d5RAOrx3gZquBKrxpRMZ/INkIpzju6qbbLtF6FZfXN
	 ymstaluSOVHSr6RMuywvw7v9ApqPnOduqZgqrldX5oC2VUYwUgrH0B1kQyaG9eh6UwLDA
	 8okTUHP5XLwjKW+PekrEQKkVvRKNL25ocOMLKe1BRtethsaD3FeOfmrvrLQJoPVOg/laJ
	 NSo1SyFnp89nDzTuyy9ocUzvUZnxU7LqQxXwWgdxE/4t/LP++BXddGejkM6qgWDtRRs7U
	 bitX2CtMqG3SEDWK0cNncBYbgsK4btVDUN8hDI4NwtKJ+hnpjY5Q1qVwfh65I3yxRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nYQJ08qM;
	arc=none smtp.remote-ip=91.218.175.106
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2D4606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 10:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2D4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nYQJ08qM
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ZJgifuNngrQC5X79srT0ZUul/j+mawSQcNA/CAAWW2I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798023338; v=1; x=1798628138;
 b=nYQJ08qMixatYW54O+qc++0JghWSpWsIGnG4H5FlLaXTqPK+92LmcJ6oqCQO93Gm+wiqghsi
 xqrtV5UKhgdfoCd5QGtgmVUHVTR0fUjOfrlMYSLheN5Y3hv/wArRjR28VyRyafuxpLjjRdL/ehR
 o3inuszE48GbSuGWHbXdO27E=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b7fa573a684096ab;
	Wed, 23 Dec 2026 10:55:36 +0000
X-Mizu-Trace-ID: b7fa573a684096ab
X-Migadu-Flow: FLOW_OUT
Message-ID: <50128aec-c46a-4637-b8a5-75d6fa438c6c@linux.dev>
Date: Wed, 23 Dec 2026 18:55:31 +0800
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
Cc: cui.tao@linux.dev, linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 loongarch@lists.linux.dev
Subject: Re: [PATCH 2/5] iommu/loongarch: Add paging domain support
To: Bibo Mao <maobibo@loongson.cn>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>
References: <20261222120057.2134283-1-maobibo@loongson.cn>
 <20261222120057.2134283-3-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261222120057.2134283-3-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi, Bibo,

> +static void iommu_translate_enable(struct loongarch_iommu *iommu)
> +{
> +     u32 val;
> +
> +     /* Disable */

Nit: Enable?

> +     list_del(&dev_data->list);
> +     info->dev_cnt--;
> +
> +     /* Remove device from IOMMU HW */
> +     loongarch_iommu_update_devtable(dev_data, 0);
> +     dev_data->iommu_info = NULL;
> +     loongarch_iommu_unbind_dev(dev_data);

I noticed that we release the device table slot here but keep
the domain ID until loongarch_iommu_domain_free().

Given the limit of 16 domain IDs per IOMMU, would it be worth
releasing the ID when the last device behind this IOMMU is
detached from the domain? Or is there a reason to keep it
around?

> +     info->id = loongarch_alloc_domain_id(iommu);
> +     if (info->id == -1) {
> +             kfree(dom_info);
> +             kfree(info);
> +             return NULL;
> +     }

I wonder if two devices behind the same IOMMU could miss the
initial lookup when attaching to the same domain concurrently.

If one caller takes the last available ID and adds its entry,
the other could fail before reaching the second lookup, even
though it could reuse the existing entry.

Unless I'm missing something, IOMMUFD doesn't serialize such
attachments across different groups when an HWPT is explicitly
specified.

Would it make sense to move the ID allocation into the !found
branch under domain->lock? This would also avoid unnecessary
ID allocations.

> +     info = loongarch_attach_iommu(ldomain, iommu);
> +     if (!info) {
> +             loongarch_iommu_unbind_dev(dev_data);
> +             pci_err(pdev, "domain attach iommu failed\n");
> +             return -ENOMEM;
> +     }

Running out of domain IDs is reported as -ENOMEM here, while
loongarch_iommu_bind_dev() returns -ENOENT when the device
table is full.

Would -ENOSPC be more appropriate in both cases, as documented
for attach_dev() in struct iommu_domain_ops?

Thanks,
Tao
