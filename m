Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903676;
	b=u4w8jmpZdT5805awiETl29ylmBsIAha/tYufShuEVSX0qvt+VeLFjkKDH6gfYRtuD0ZG
	 e+xMl3h7kA9KhRRqljVGjN6FA4qEoFpCuHmmyt1vXOwcjT1m3T6n3fV3jUtSTHba3h2l/
	 rLq9hc7CF/WU0jzg2mhA+3itkmkdumkxe18C2q8IvnZyh7AfiMOXmK/buixovNA08aKRZ
	 +kPqfy+bhBm+Q2tCwEto01IYV0SMJjM1Mh0x+hpGHbPsjdpQ7eohtdLNkOd79OWPNA4/8
	 2U/tQQ67rVy4FszD7Oa9oAXbv6HZdDQDz/sCsUvQsjPGWMlfLT/5+DPkf78S+fFFK3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903676;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sVi520QV3aIoU169hi+B1+7p5OHS0ayRlHSLD3/U1Ao=;
	b=CiopihN55IyEdC0Ir4pLyX4+2zwEkOkTBm5x7ncVY1EIHVCfjBLGvDNzMNVrox3qXrRl
	 piObp4MKdkhOh+c8+OscGMgO/xE8V2gXq2D3XSZsbh4RiFZjO4pN29M3owNA4cbL1kXFK
	 rKUAW6pnwQ0FxBDhKn2qnkuWxcxbAc4d7n5OmsoCX6zZTvvdCEbCDw4Jw1yjuZPlYMUBB
	 O68F9SCnsAIVwUgWkMaDYNC4SjUa78tn4+72eJLYS4d71zAQIUlVmsta/f00M5yQZ0LpZ
	 MtKBJbWZq76RIJmNciL43uSI4ZyRkTMsCDI1Skd6lqk+sVgw4LaHTcnW+6mAYxd2whQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MP24vKZj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4F9606A31A;
	Tue, 22 Dec 2026 01:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MP24vKZj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64BD61F000D9;
	Tue, 22 Dec 2026 01:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903675;
	bh=sVi520QV3aIoU169hi+B1+7p5OHS0ayRlHSLD3/U1Ao=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=MP24vKZjp8fT4KkkxucnxavyTVVw3p/4tJx6tpgA/iEKoqoS8MpIoPGwXMQBmUI7V
	 0L7l619jtJos9mZrGYtglPS25oJ7Kv3rODaBL4Gd17mfZJeTvc8Vt6ZVJ6QsHgpG0k
	 5myIQITDlcmAiqdNou6+AZx22euDCfwtJmJRV7dxZrjyY7ipRjCFKscV0C89/DmIl8
	 wIoT+vM/80Glx5PBF8KHX2tsK2cO3gu/bicEWH0X9mK4n+bDTnRVcL7vgoLKCBBkW2
	 FTiSInz+HBkkhGi/IwRdyAUrPJyOnmFd08JAK0iezQd/1Hni+iT//D49L0tO16al2b
	 /pJHhAw0ppdAA==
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
Subject: Re: [PATCH v9 05/18] iommu: Implement IOMMU domain preservation
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, 
 Pranjal Shrivastava <praan@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vipin Sharma <vipinsh@google.com>, Nicolin Chen <nicolinc@nvidia.com>, 
 John Starks <dev@jstarks.net>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-6-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-6-skhawaja@google.com>
Date: Mon, 21 Dec 2026 20:41:08 -0500
Message-Id: <179790366835.2593083.5095876102253247818.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=nde7TMex9d3k/UtgfQZEDZ+402MZrd65GNJibrF5mvs=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKdU3RN+vPV9isPwvnn2MMTSZn3lwnq0IBY+lr
 HJk9HtvLMOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynVNwAKCRC7dyhM23N6
 3gs1D/9c2gd9I8eYUTL6D12Yr5gX7H9TvvKiU7y5XJidC6jXHFcqk8LVn2oVCAFIpP2WbeVhDwj
 jrFFHjNBmgylbm2ER9AJcgD3/w3hO/ZZjran2GIexpdCnT2q6VpAUMWMWOza0jP1tEBB13P5jdL
 rZjqqTGqBMUcugeVDEB4rol6hOoUZbKv2+LOVdKt86Z4XMde4hcNYl8MfHoqEI7raKYRVv3cX/L
 qws22QdhtUUEotKIxTPFBC2e/oiya4cYpAqGLIoGaQ+uefGSzwEQQoEIPEA1IcG3NM9CY4IxW5Z
 kK/rVpAxSlFeNdVUCbMxCDphjGEAbl9FFaXLyqcOv0fIrn8P9BRi8gC5T9vtwyVJmcXy/RVqkQw
 AQ3rwM6AT9ok0dXRIZgsUX22H/49FhCjX5gVmvtQlYvkorT+QgHx3D0K4nCT0f5eDOQsofIG3K8
 KAHeqq1cP89zABqLY+Tl8OHy7zpd5YgNjvE8WrWoEr9XSc/DmIBSoVPgCoAogNruRUildF12zc3
 71OE0OMFrR0cDot6qQFn/JbomiQ24fTIF9W7A7C+nazBPpNFtkRBA9Ygc/w19G27OGMdl0SuoV8
 0AA+5HokG+rnzFyqVq/DxQBE86OVscJze8y/1p+Zi6gLZMcayNiE/7AYOT2F4UE2Azgj7uEp3c4
 0QUTuVvxKNYhqsg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 01:16:35 +0000, Samiullah Khawaja <skhawaja@google.com> wrote:
> Add IOMMU domain preserve and unpreserve APIs that can be used to
> preserve an IOMMU domain across liveupdate. These APIs use the iommupt
> preserve and unpreserve ops of the domain to perform the respective live
> update operations.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

