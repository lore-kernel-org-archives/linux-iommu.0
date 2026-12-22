Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904190;
	b=KBFaAcx0f+iU8CheaiuzeLl6wmuXV220tZzaFeQNeG9GTXO9DFTr6kmg3BZZI/SZXSKU
	 6/W+O0wgM/VN4gy10D1FHaqJm6MoQIxYuMuBAjxhb5rJFCluZbr46/CvDd0VVEBSR1HSd
	 MAoBIpwYd2OLzvGy1rfVyiNa13xi6wxnZThlrJ+dk2qHX6rPbiF3V7v1Y0KrF0jHvcvZJ
	 5YlAqRzQEkxWz7acdPbGmdN7R3GXsgKe/6NgPhZdEpvROKaXZl3Y08fzMr9IAhKsWjKkK
	 YE7SCSyrgF8yjYHA2VymRawDfSQcXL/ErWvxsJn0podbDfnGMnMbUTulW/pc9Ap/RRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904190;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+tVDGcLiEEPE0njmLh/ANBr7gPoXOm4u82WMyWuOlw4=;
	b=xatCrw+R6DXwv0866UqzEsq2Vrj6yj/GXhCFYXjzcuJteGRaxM4+eFgKX5xnNT+aF1le
	 nPoYSogsKsEIagB+IRtxkdJ/JopBUeiFo0v8NIPj9u4VKgMTXLNO69dLbeidOpRsOCpUC
	 3U4HTJibbvLsYi1uBm7VieIl6jXc+zX59xYWHT0ddMzPcCrdJy5InSMO41Vs0Ml1DKhnE
	 ZIiAmPxW0CafA1oG+Euir/r4vW0OrTAEVGndhUyf0S7B6NNFGBPtpi10ej+9hCgQJ/VX2
	 S4nnUfGVwnRrDMFuOkyv63Jt75tzh4OJcAhO70eJHhK48G1fB6zPezqjdNJE4GiOE1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGqwDDLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDEE606A68B;
	Tue, 22 Dec 2026 01:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGqwDDLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669101F000DA;
	Tue, 22 Dec 2026 01:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904189;
	bh=+tVDGcLiEEPE0njmLh/ANBr7gPoXOm4u82WMyWuOlw4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=WGqwDDLp7wrANLH/LdWSb45MgNc+xR4XIDvoSK65SWjE4F5PW0Tpi2G11H4xfX8Do
	 bjT9g3hjaXr1JP1fScPF5tXew3raA0/GiXyYgrK7BPBviQhT3Qi38QqLkZeOqUNsb9
	 g3kDsmgyHkdtc8cnNGh3cXG6zzu8UC+dmTH83SMHyIj5FruKhTyiMgWNU/agR7F7Uj
	 eBblOzN2FmyYAcK8TZXZq3mDS5yjcwDkHIfYF2weVRkvo46UpKwMqcXXVkHHD13sFc
	 AUmtQJZDgnjid2zVStXWV+yLZqKovWBxgj2GGfUXr3jC59LohbEZrkNcScA0pAPqjX
	 16+bS61bk+Z/w==
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 15/18] iommufd: Implement ioctl to mark HWPT for
 preservation
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, YiFei Zhu <zhuyifei@google.com>, 
 Pranjal Shrivastava <praan@google.com>, Robin Murphy <robin.murphy@arm.com>, 
 Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
 Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
 Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-16-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-16-skhawaja@google.com>
Date: Mon, 21 Dec 2026 20:49:44 -0500
Message-Id: <179790418427.2593083.17210689100992872994.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=706; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=6K3sxgs9c2WaaCjHLcivBL53FYwux0oibDHfPR5sV3k=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKdc6j7kVXoei4LxWGr9Q7IOMBj1CLlj7n+p+i
 JvevXX91QOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynXOgAKCRC7dyhM23N6
 3vdpEACQaN0oVutNNk5JV5L1miBwLdtwu+1qFM89sgGMJ7wu+CG9GuHGtR5CIzrriUDgUjN/oZy
 Z/plx1p9gEen50NRyNs/izogsb1pUuKcfZykuudHRqmNAGUGO0P5MZ0ypEOCNSurTHZKYu1LF7E
 10SRJ0Qma4C8tlbB/NKG2u+gNswkFmatiPWSj1I5uIagehZzNncWX8/4P9yK8T3ccM8sj58U131
 EJmwfK0MU+eP4cw/ZBOAUOqKkBs7Yl1iqGSsRgTxHTviqFH8SWevw2Ww0ioqANsMjyMf1cLjTiW
 0XLXn+WICkYgE/ljUWK+KazyEo4rDRGdEs/Y9Lg85FZQjZpsXkpKpgf9cKecnaoQ5Me8we9E3nw
 5c+Idp39UcJjNjwwsV+n7DS6JYX2wNJBIVqGC2NsVmiayb/bEf4cll/z9qzWkC1c7l1cm+QxuQ6
 s/0M79r85pDxVyKdLtfVxSkskWM3Osna8BjAoU9bQVFIRPaAidiEN/PLkEonSh1zXiTcThAaoJf
 SjEsKBpIT22lTCPz0AXen1j2BZc0cYhJ6fa6jxb1WDlF0pLE+J+kYBH+CmL4bIV7iT7xESvVlIJ
 1QbqA1OLcBA0r0HHu67lMBzAAk0r6ATruNRg/qlbrwoJxOtrbV8jkbnATclya3w344tG86kAvMd
 CqlTP4wV5TZJS7g==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 01:16:45 +0000, Samiullah Khawaja <skhawaja@google.com> wrote:
> Userspace provides a token to mark the HWPT for preservation. Note that
> this token is not the LUO token that is used to preserve the iommufd.
> Once all the required HWPT are marked for preservation, the user can
> preserve the iommufd into LUO. The iommufd will preserve the HWPTs that
> are marked for preservation.
> 
> The marked HWPTs are tracked using a new XArray mark protected by a new
> liveupdate mutex. This mutex will also be used during iommufd
> preservation to protect against any race with the mark preserve ioctl.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

